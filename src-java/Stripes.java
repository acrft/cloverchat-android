package com.alamchat.app;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/**
 * شريط التقدم: خلفية خفيفة، والجزء الممليء أخضر التطبيق بخطوط قطرية فاتحة (زي حلزون الحلاق).
 * الخطوط بترسم بالكود مش صورة، فبتفضل حادة على أي مقاس، وبتتحرك ببطء أثناء التنزيل.
 */
public final class Stripes extends Drawable {

    private static final int GREEN = 0xff18cf79;
    private static final int LIGHT = 0xff8fe9b9;
    private static final int TRACK = 0x3320d887;

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint light = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final RectF rect = new RectF();
    private final float density;
    private float phase = 0f;

    public Stripes(float density) {
        this.density = density <= 0f ? 1f : density;
        fill.setColor(GREEN);
        light.setColor(LIGHT);
        track.setColor(TRACK);
    }

    public void setPhase(float p) {
        phase = p;
        invalidateSelf();
    }

    public float phase() {
        return phase;
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        if (b.width() <= 0 || b.height() <= 0) {
            return;
        }
        float r = b.height() / 2f;
        rect.set(b.left, b.top, b.right, b.bottom);
        c.drawRoundRect(rect, r, r, track);
        float w = b.width() * (getLevel() / 10000f);
        if (w <= 0f) {
            return;
        }
        int save = c.save();
        c.clipRect(b.left, b.top, b.left + w, b.bottom);
        c.drawRoundRect(rect, r, r, fill);
        float band = 9f * density;
        float gap = 7f * density;
        float slant = b.height() * 1.2f;
        path.reset();
        for (float x = b.left - slant + (phase % (band + gap)); x < b.left + w + slant; x += band + gap) {
            path.moveTo(x, b.bottom);
            path.lineTo(x + band, b.bottom);
            path.lineTo(x + band + slant, b.top);
            path.lineTo(x + slant, b.top);
            path.close();
        }
        c.drawPath(path, light);
        c.restoreToCount(save);
    }

    @Override
    public void setAlpha(int alpha) {
    }

    @Override
    public void setColorFilter(ColorFilter cf) {
    }

    @Override
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }

    @Override
    public boolean isStateful() {
        return false;
    }
}
