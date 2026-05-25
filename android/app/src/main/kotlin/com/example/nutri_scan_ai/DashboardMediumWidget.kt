package com.example.nutri_scan_ai

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.util.Log
import android.widget.RemoteViews
import kotlin.math.roundToInt

class DashboardMediumWidget : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
    ) {
        for (id in appWidgetIds) updateWidget(context, appWidgetManager, id)
    }

    private fun updateWidget(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
    ) {
        try {
            val prefs = context.getSharedPreferences("HomeWidgetPreferences", Context.MODE_PRIVATE)

            // kcal gravado como int pelo Flutter (saveWidgetData<int>)
            val kcalConsumed = prefs.getInt("kcal_consumed", 0).toFloat()
            val kcalGoal     = prefs.getInt("kcal_goal", 2000).coerceAtLeast(1).toFloat()

            // macros gravados como String pelo Flutter (saveWidgetData<String>)
            val proteinG    = prefs.getString("protein_g",     "0")?.toFloatOrNull()   ?: 0f
            val proteinGoal = (prefs.getString("protein_goal_g", "150")?.toFloatOrNull() ?: 150f).coerceAtLeast(1f)
            val carbsG      = prefs.getString("carbs_g",       "0")?.toFloatOrNull()   ?: 0f
            val carbsGoal   = (prefs.getString("carbs_goal_g",  "225")?.toFloatOrNull() ?: 225f).coerceAtLeast(1f)
            val fatG        = prefs.getString("fat_g",         "0")?.toFloatOrNull()   ?: 0f
            val fatGoal     = (prefs.getString("fat_goal_g",    "55")?.toFloatOrNull()  ?: 55f).coerceAtLeast(1f)

            val views = RemoteViews(context.packageName, R.layout.widget_dashboard_medium)

            views.setFloat(R.id.progress_kcal_ring, "setRotation", -90f)

            // Anel de Kcal
            views.setProgressBar(R.id.progress_kcal_ring, 100, percent(kcalConsumed, kcalGoal), false)
            views.setTextViewText(R.id.tv_kcal_consumed,   kcalConsumed.roundToInt().toString())
            views.setTextViewText(R.id.tv_kcal_goal_label, "/ ${kcalGoal.roundToInt()} Meta")

            // Barras de macros
            views.setProgressBar(R.id.progress_protein, 100, percent(proteinG, proteinGoal), false)
            views.setProgressBar(R.id.progress_carbs,   100, percent(carbsG,   carbsGoal),   false)
            views.setProgressBar(R.id.progress_fat,     100, percent(fatG,     fatGoal),      false)

            // Valores "consumido/meta g"
            views.setTextViewText(R.id.tv_protein_values, "${proteinG.roundToInt()}/${proteinGoal.roundToInt()}g")
            views.setTextViewText(R.id.tv_carbs_values,   "${carbsG.roundToInt()}/${carbsGoal.roundToInt()}g")
            views.setTextViewText(R.id.tv_fat_values,     "${fatG.roundToInt()}/${fatGoal.roundToInt()}g")

            views.setOnClickPendingIntent(R.id.widget_root, buildLaunchIntent(context))

            appWidgetManager.updateAppWidget(appWidgetId, views)

            Log.d(TAG, "Widget #$appWidgetId atualizado — kcal=${kcalConsumed.roundToInt()}/${kcalGoal.roundToInt()}")
        } catch (e: Exception) {
            Log.e(TAG, "Erro ao atualizar widget #$appWidgetId", e)
        }
    }

    private fun buildLaunchIntent(context: Context): PendingIntent {
        val intent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
        }
        return PendingIntent.getActivity(
            context, 2, intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private fun percent(value: Float, goal: Float): Int =
        ((value / goal) * 100).roundToInt().coerceIn(0, 100)

    companion object {
        private const val TAG = "DashboardMediumWidget"
    }
}
