import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;

// Positions and sizes are in pixels of a 260 px screen, measured from the photo of the
// first face, and scaled to the screen at draw time.
const MINT = 0x00FFAA;
const OUTLINE = 0xAAAAAA;
const LEAF = 0x00FF00;

const BIRD_CENTER_Y = -46.0;
const BIRD_SHAPE = [
    [-16.1, -16.4], [-12.9, -17.2], [-9.9, -18.2], [-7.4, -19.0], [-4.4, -19.0],
    [-2.4, -17.8], [-0.9, -15.8], [-0.1, -12.8], [2.6, -9.5], [5.6, -6.0],
    [8.3, -2.0], [10.3, 2.0], [11.9, 6.5], [12.9, 11.0], [14.3, 14.5],
    [16.1, 17.8], [15.3, 19.0], [13.6, 17.5], [11.6, 14.5], [9.6, 12.2],
    [5.6, 9.8], [1.6, 7.8], [-1.4, 6.2], [-4.4, 3.0], [-6.9, -1.0],
    [-8.4, -5.5], [-9.4, -10.0], [-9.9, -13.0], [-11.4, -15.0], [-13.9, -15.8]
] as Array<[Float, Float]>;
// Each band runs from its top edge down to the next band's.
const BIRD_BANDS = [
    [-20.0, 0x00FF00], [-12.0, 0x55AA55], [-6.5, 0x00AA55], [1.5, 0x005555]
] as Array<[Float, Number]>;
const BIRD_FEET = [
    [0.1, 6.8, -0.4, 9.8], [-0.4, 9.8, -5.0, 11.0], [-0.4, 9.8, -2.5, 12.0],
    [-0.4, 9.8, 0.6, 11.6], [-0.4, 9.8, 3.1, 10.8]
] as Array<[Float, Float, Float, Float]>;
// The heart of Mitsuo's 2021 mockup, matched to it as a smooth outline.
const HEART_SHAPE = [
    [0.0, -7.5], [0.7, -7.9], [1.5, -8.4], [2.4, -8.7], [3.4, -8.9], [4.4, -8.9], [5.8, -8.8],
    [7.1, -8.2], [8.2, -7.4], [9.0, -6.3], [9.6, -5.0], [9.8, -3.6], [9.6, -2.2], [9.2, -0.9],
    [8.4, 0.4], [7.5, 1.7], [6.3, 3.1], [4.8, 4.5], [3.2, 6.0], [1.6, 7.6], [0.7, 8.4],
    [0.0, 8.6], [-0.7, 8.4], [-1.6, 7.6], [-3.2, 6.0], [-4.8, 4.5], [-6.3, 3.1], [-7.5, 1.7],
    [-8.4, 0.4], [-9.2, -0.9], [-9.6, -2.2], [-9.8, -3.6], [-9.6, -5.0], [-9.0, -6.3], [-8.2, -7.4],
    [-7.1, -8.2], [-5.8, -8.8], [-4.4, -8.9], [-3.4, -8.9], [-2.4, -8.7], [-1.5, -8.4], [-0.7, -7.9]
] as Array<[Float, Float]>;

class MitsuoWatch2View extends WatchUi.WatchFace {

    private var _asleep as Boolean = false;

    function initialize() {
        WatchFace.initialize();
    }

    function onEnterSleep() as Void {
        _asleep = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() as Void {
        _asleep = false;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        var s = dc.getWidth() / 260.0;
        var cx = dc.getWidth() / 2.0;
        var cy = dc.getHeight() / 2.0;

        if (dc has :setAntiAlias) {
            dc.setAntiAlias(true);
        }
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var settings = System.getDeviceSettings();
        if (_asleep && (settings has :requiresBurnInProtection) && settings.requiresBurnInProtection) {
            drawAlwaysOn(dc, cx, cy, s);
            return;
        }

        drawMarkers(dc, cx, cy, s);
        drawBird(dc, cx, cy + BIRD_CENTER_Y * s, s);
        drawHeartRate(dc, cx, cy, s);
        drawDate(dc, cx, cy, s);
        drawBattery(dc, cx, cy + 47 * s, s);
        drawSteps(dc, cx, cy + 64 * s, s);

        var clock = System.getClockTime();
        var minuteAngle = clock.min / 60.0 * 2 * Math.PI;
        var hourAngle = ((clock.hour % 12) * 60 + clock.min) / 720.0 * 2 * Math.PI;
        drawHand(dc, cx, cy, s, hourAngle, 72);
        drawHand(dc, cx, cy, s, minuteAngle, 100);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(cx, cy, 8.5 * s);
        dc.setColor(0x555555, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(s > 1.4 ? 2 : 1);
        dc.drawCircle(cx, cy, 5 * s);
        dc.setPenWidth(1);
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(cx, cy, 1.5 * s);
    }

    // An AMOLED screen in always-on mode allows only a few lit pixels and none that stay lit
    // for minutes, so it gets the hands alone, as thin lines that start away from the centre.
    private function drawAlwaysOn(dc as Graphics.Dc, cx as Float, cy as Float, s as Float) as Void {
        var clock = System.getClockTime();
        var minuteAngle = clock.min / 60.0 * 2 * Math.PI;
        var hourAngle = ((clock.hour % 12) * 60 + clock.min) / 720.0 * 2 * Math.PI;
        dc.setColor(OUTLINE, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(2);
        dc.drawLine(cx + 16 * s * Math.sin(hourAngle), cy - 16 * s * Math.cos(hourAngle),
                cx + 72 * s * Math.sin(hourAngle), cy - 72 * s * Math.cos(hourAngle));
        dc.drawLine(cx + 16 * s * Math.sin(minuteAngle), cy - 16 * s * Math.cos(minuteAngle),
                cx + 100 * s * Math.sin(minuteAngle), cy - 100 * s * Math.cos(minuteAngle));
        dc.setPenWidth(1);
    }

    private function drawMarkers(dc as Graphics.Dc, cx as Float, cy as Float, s as Float) as Void {
        dc.setColor(MINT, Graphics.COLOR_TRANSPARENT);
        var hours = [1, 2, 4, 5, 7, 8, 10, 11];
        for (var i = 0; i < hours.size(); i++) {
            var a = hours[i] / 12.0 * 2 * Math.PI;
            dc.fillCircle(cx + 109 * s * Math.sin(a), cy - 109 * s * Math.cos(a), 9 * s);
        }
        fillStadium(dc, cx - 8.3 * s, cy - 117 * s, cy - 79 * s, 6 * s);
        fillStadium(dc, cx + 8.3 * s, cy - 117 * s, cy - 79 * s, 6 * s);
        fillStadium(dc, cx, cy + 79 * s, cy + 117 * s, 6 * s);
    }

    private function fillStadium(dc as Graphics.Dc, x as Float, top as Float, bottom as Float, hw as Float) as Void {
        var width = Math.round(2 * hw).toNumber();
        var left = Math.round(x - hw).toNumber();
        var y = Math.round(top).toNumber();
        dc.fillRoundedRectangle(left, y, width, Math.round(bottom).toNumber() - y, width / 2);
    }

    private function drawBird(dc as Graphics.Dc, bx as Float, by as Float, s as Float) as Void {
        var points = new Array<[Float, Float]>[BIRD_SHAPE.size()];
        for (var i = 0; i < BIRD_SHAPE.size(); i++) {
            points[i] = [bx + BIRD_SHAPE[i][0] * s, by + BIRD_SHAPE[i][1] * s];
        }
        var width = 40 * s;
        for (var i = 0; i < BIRD_BANDS.size(); i++) {
            var top = by + BIRD_BANDS[i][0] * s;
            var bottom = (i + 1 < BIRD_BANDS.size()) ? by + BIRD_BANDS[i + 1][0] * s : by + 20 * s;
            dc.setClip(bx - width / 2, top, width, bottom - top + 1);
            dc.setColor(BIRD_BANDS[i][1], Graphics.COLOR_TRANSPARENT);
            dc.fillPolygon(points);
        }
        dc.clearClip();

        dc.setColor(OUTLINE, Graphics.COLOR_TRANSPARENT);
        for (var i = 0; i < points.size(); i++) {
            var next = points[(i + 1) % points.size()];
            dc.drawLine(points[i][0], points[i][1], next[0], next[1]);
        }
        for (var i = 0; i < BIRD_FEET.size(); i++) {
            var f = BIRD_FEET[i];
            dc.drawLine(bx + f[0] * s, by + f[1] * s, bx + f[2] * s, by + f[3] * s);
        }
    }

    private function drawHand(dc as Graphics.Dc, cx as Float, cy as Float, s as Float, angle as Float, length as Number) as Void {
        var sin = Math.sin(angle);
        var cos = Math.cos(angle);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        fillBar(dc, cx, cy, sin, cos, 0.0, 16 * s, 2.8 * s);
        fillBar(dc, cx, cy, sin, cos, 16 * s, length * s, 4.5 * s);
        dc.setColor(MINT, Graphics.COLOR_TRANSPARENT);
        fillBar(dc, cx, cy, sin, cos, 16 * s, length * s, 3 * s);
    }

    // A bar with rounded ends from r0 to r1 along the direction the angle points to.
    private function fillBar(dc as Graphics.Dc, cx as Float, cy as Float, sin as Float, cos as Float,
            r0 as Float, r1 as Float, hw as Float) as Void {
        var x0 = cx + r0 * sin;
        var y0 = cy - r0 * cos;
        var x1 = cx + r1 * sin;
        var y1 = cy - r1 * cos;
        var px = hw * cos;
        var py = hw * sin;
        dc.fillPolygon([[x0 + px, y0 + py], [x1 + px, y1 + py], [x1 - px, y1 - py], [x0 - px, y0 - py]]);
        dc.fillCircle(x0, y0, hw);
        dc.fillCircle(x1, y1, hw);
    }

    private function drawHeartRate(dc as Graphics.Dc, cx as Float, cy as Float, s as Float) as Void {
        var hx = cx - 98 * s;
        var hy = cy + 4.5 * s;
        var points = new Array<[Float, Float]>[HEART_SHAPE.size()];
        for (var i = 0; i < HEART_SHAPE.size(); i++) {
            points[i] = [hx + HEART_SHAPE[i][0] * s, hy + HEART_SHAPE[i][1] * s];
        }
        dc.setColor(LEAF, Graphics.COLOR_TRANSPARENT);
        dc.fillPolygon(points);

        var rate = heartRate();
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx - 85 * s, cy + 5 * s, Graphics.FONT_SMALL, rate == null ? "--" : rate.format("%d"),
                Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    private function heartRate() as Number? {
        var info = Activity.getActivityInfo();
        if (info != null && info.currentHeartRate != null) {
            return info.currentHeartRate;
        }
        if (ActivityMonitor has :getHeartRateHistory) {
            var sample = ActivityMonitor.getHeartRateHistory(1, true).next();
            if (sample != null && sample.heartRate != ActivityMonitor.INVALID_HR_SAMPLE) {
                return sample.heartRate;
            }
        }
        return null;
    }

    private function drawDate(dc as Graphics.Dc, cx as Float, cy as Float, s as Float) as Void {
        var info = Gregorian.info(Time.now(), Time.FORMAT_MEDIUM);
        var text = (info.day_of_week as String).toUpper() + " " + info.day.toString();
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx + 110 * s, cy + 5 * s, Graphics.FONT_SMALL, text,
                Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    private function drawBattery(dc as Graphics.Dc, cx as Float, y as Float, s as Float) as Void {
        var stats = System.getSystemStats();
        var text = stats.battery.format("%d") + "%";
        if (stats has :batteryInDays) {
            text += " " + stats.batteryInDays.format("%d") + "d";
        }
        var font = Graphics.FONT_XTINY;
        var bodyW = 23 * s;
        var bodyH = 12 * s;
        var gap = 4 * s;
        var left = cx - (bodyW + 2 * s + gap + dc.getTextWidthInPixels(text, font)) / 2;

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawRectangle(left, y - bodyH / 2, bodyW, bodyH);
        dc.fillRectangle(left + bodyW, y - 2 * s, 2 * s, 4 * s);
        var filled = Math.ceil(stats.battery / 20.0).toNumber();
        for (var i = 0; i < filled && i < 5; i++) {
            dc.fillRectangle(left + 2 * s + i * 4 * s, y - bodyH / 2 + 2 * s, 3 * s, bodyH - 4 * s);
        }
        dc.drawText(left + bodyW + 2 * s + gap, y, font, text, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    private function drawSteps(dc as Graphics.Dc, cx as Float, y as Float, s as Float) as Void {
        var steps = ActivityMonitor.getInfo().steps;
        var text = steps == null ? "--" : steps.format("%d");
        var font = Graphics.FONT_XTINY;
        var iconW = 9 * s;
        var gap = 4 * s;
        var left = cx - (iconW + gap + dc.getTextWidthInPixels(text, font)) / 2;

        dc.setColor(LEAF, Graphics.COLOR_TRANSPARENT);
        dc.fillEllipse(left + 2 * s, y + 1 * s, 2 * s, 3.5 * s);
        dc.fillEllipse(left + 7 * s, y - 1 * s, 2 * s, 3.5 * s);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(left + iconW + gap, y, font, text, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
    }
}
