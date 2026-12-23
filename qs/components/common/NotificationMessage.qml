import QtQuick
import Quickshell.Services.Notifications

QtObject {
    function formatSummary(summary, urgency) {
        var isCritical = urgency === NotificationUrgency.Critical;
        var emoticon = isCritical ? "(OWO)-o" : urgency === NotificationUrgency.Low ? "(-W-)-o" : "(^W^)-o";
        return emoticon + " " + (summary || "Notification");
    }

    function formatBody(body, urgency) {
        var isCritical = urgency === NotificationUrgency.Critical;
        var exclamation = isCritical ? "!!" : urgency === NotificationUrgency.Normal ? "!" : "";
        return (body || "") + exclamation;
    }

}
