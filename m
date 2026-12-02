Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169834;
	b=BLhcbEzhrkpjfE8oKqZ7AZQELBGoE8qZZyl9DI8IDeWa33khxzCjes41ljngwopeTniM
	 IOMNN4CePgTw+OmK6Eo+eTuPjPcEtqioXW2jECm/WMHwO/X9OdTx1uuhLuJkifjRiipgz
	 uDsrwYhgoxKM3CIHwx+5tT8EU91ua+Ba0K4QEH+io/MOXE/OvEp208HY3ti+QbMT8iNZp
	 KquO/orrUVIWV3eZocDGOYJ4dYxREm71g1p1+BUXop+ZsY/ah7jR+Fp+U/2FP5K06y/DK
	 1LgqRaSJ1YfwFJFIOHCcFqVfC/iJYxYaP55nhsCANwWElLPE2IK0r+PlRk3lavRnUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R0DL0qvSoTHQxu0EMKZtl0c3Ah0VO0hg4q0i1xIc7WM=;
	b=2gsWzLLnTWPok0lNytYuVtME6uVjeRE4rYbYrN52yrSTRUCWPgqhISu3PltCyvy4nzeJ
	 rGnDiNrlVzbMkKlqgDkzHRtMkLfeXX4mFmc1B6viTGBevaPcH1CKTf/UT74iB7HPXgrdl
	 0ume2Hu+BBzX9HXQRZr+Au/xiyW+UiwzsXfQ0LgdwSCrIF2gnUEQkwQkms0CyJmNW8dsx
	 MAE9kEVkSNoqXsLkWq5dFJGakrmGIJeNPVXCGMZEz1bcNMfRuCwsrgctIbT5sXpYeNoPY
	 ikZo0/p8OHUB3F2iyXLx6I3WxAMXhd/mSnar4SmYhkM4DA3JbAFf0lIAWfpIxgNFaHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N3OTF6ko;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0BC606A31A;
	Wed,  2 Dec 2026 00:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N3OTF6ko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796169833; x=1827705833;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=R0DL0qvSoTHQxu0EMKZtl0c3Ah0VO0hg4q0i1xIc7WM=;
  b=N3OTF6koLXweVpRa/ZNU2G093gWh8rkarX59R3GVUd/HQ9TnpCI+U1iN
   +8sZFPPBfXgC2D1Df4TBJl7A6TxAQeYuTOfrlZ/aAur3dSdbJKDsoifEw
   EE8uWzuALIq3Q4BVgU8MwUknLHdxzThRJx6hII4qBfpGXJQh0YedqRl08
   IUTYhzYijmUfiZwmY38ulpSYKZ0Tp0xHWPi8oEL68KWT0wj3Qu9SSV/jC
   lGzUSjvi1bn9wJzeKS37GxLHuNsXt2pB9/GjpjXSp1UfOFtuakVH7xALj
   ZMclmkQSKExP6CuvlZuvdPLwTGb8g4E1JTYphtqxmuq+qyWUI3jf37JTb
   w==;
X-CSE-ConnectionGUID: 3UFUA+idSYiVLNxzEzJ0vA==
X-CSE-MsgGUID: +UlpM0+xQ+W89ltEOiDFnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4967185"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4967185"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 16:03:53 -0800
X-CSE-ConnectionGUID: plFs1BQHTFGMPYfCmbsvzA==
X-CSE-MsgGUID: lINrivTLSIGoH2+WNvX8LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13157959"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 16:03:53 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: ilpo.jarvinen@linux.intel.com,
	david.e.box@linux.intel.com,
	linux-kernel@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	rodrigo.vivi@intel.com,
	michael.j.ruhl@intel.com,
	ayaz.siddiqui@intel.com,
	syed.abdul.muqthyar.ahmed@intel.com,
	intel-xe@lists.freedesktop.org,
	hansg@kernel.org
Subject: [PATCH v4 1/1] platform/x86/intel/pmt: Notify userspace when crashlogs complete
Date: Tue,  1 Dec 2026 16:03:49 -0800
Message-ID: <3caea6f79f46dad364f6c4c1d91298e3a0f9d97e.1796164100.git.david.e.box@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796164100.git.david.e.box@linux.intel.com>
References: <cover.1796164100.git.david.e.box@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

A crashlog may already be complete when the driver binds, or it may
complete asynchronously after a manual trigger. Userspace currently has to
poll the status attributes to find out when data is ready.

Emit a KOBJ_CHANGE uevent on the crashlog<x> device carrying
INTEL_PMT_CRASHLOG_COMPLETE:

  - at probe, set to 1 if a completed crashlog is present
  - after a manual trigger, set to 1 when the capture completes, or 0
    if it has not completed within 5 seconds of polling

Successfully writing 0 to trigger, clearing, rearming or disabling the
crashlog while the trigger poll is running ends it without an event.

Trigger completion is polled every 100 ms from a delayed work item on
the freezable workqueue, so the device is not accessed during suspend.
The probe-time check runs in probe, in the same control_mutex section
that enables triggers for the entry, so a trigger cannot be accepted
before it. Its status read may go through the parent's read_reg()
callback, which client drivers may call from probe.

Manual triggers are rejected with -EBUSY until probe has set up the
entry. The work items are disabled and drained on removal.

Document the uevent in the sysfs-class-intel_pmt ABI file.

Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V4 changes:
  - Run the probe-time check from probe again, in the control_mutex
    section that enables triggers for the entry, as in v2. The struct
    pmt_callbacks contract added by commit ce0567d217b1
    ("platform/x86/intel/pmt: Introduce a callback for discovery data")
    makes this safe, and it removes the control_mutex/parent lock
    inversion reported by sashiko on v3. This drops the pending_work
    item, the triggered flag and the separate loop enabling triggers
    after all entries are created.
  - Dropped Michael's Tested-by, since the probe path changed from the
    version he tested.
  - Rebased onto linux-next, which has that commit and
    commit 9202f1ae4590 ("platform/x86/intel/pmt: Use the pre-populated
    header info for crashlog"), merged through drm-xe-next.
  - ABI: Date December 2026 and KernelVersion 7.6, since the dependency
    reaches mainline in the 7.5 merge window.
  - ABI and commit message: only a successful write of 0 to trigger, of
    clear or rearm, or disabling ends the poll, and the window is 5
    seconds of polling (sashiko).
  - Commit message: drop the note that the probe-time event is the first
    point at which userspace can read the attributes. That follows from
    the attributes being created after KOBJ_ADD, which is better fixed
    in the class driver (sashiko).
  - Comments: name pmt_crashlog_end_poll() as what ends a poll cycle,
    and say why the uevent work does not need to be freezable.

V3 changes:
  - Run the probe-time check from a work item queued at the end of
    probe instead of from probe, so a read_reg() callback is never
    called from a synchronous probe that may run under the parent's
    lock (reported and tested by Michael on CRI).
  - Queue the probe-time check on the freezable workqueue, like the
    poll (sashiko).
  - Enable triggers once probe has created every entry, rather than per
    entry, so abort_probe never waits on a work item blocked on its
    caller's lock.
  - If a trigger is accepted before the probe-time check runs, the
    check skips its notification. The trigger's poll reports the
    capture, so it is not also reported as found at probe.
  - Disabling the crashlog while the trigger poll runs ends the poll
    without an event, like clear and rearm (sashiko).
  - ABI: note that events may be merged, list writing 0 to trigger and
    disabling as ending the poll, and update Date and KernelVersion.
  - Rebased onto review-ilpo-next. The patch also applies cleanly to
    for-next.

V2 changes:
  - Replaced the two uevent variables with a single
    INTEL_PMT_CRASHLOG_COMPLETE. INTEL_PMT_CRASHLOG_EVENT=3DPRESENT and
    COMPLETE=3D1 were both fixed and carried no information beyond the
    event itself.
  - Emit COMPLETE=3D0 when a manual trigger does not complete within the
    poll window, so userspace is not left waiting.
  - Reject manual triggers until probe has finished setting up the
    entry. This closes a window where a trigger during
    intel_pmt_dev_create() could queue work against a device freed by
    its error path (reported by sashiko on v1).
  - Dropped the cancel_*_sync() calls on the intel_pmt_dev_create()
    failure and skip paths. They ran after the device was already
    freed, but with triggers now rejected until setup completes no work
    can be pending there.
  - End the trigger poll without an event when the log is cleared or
    rearmed while it is running.
  - Cancel a stale poll only after the new trigger has been written, so
    a failed trigger leaves the previous poll in place.
  - Run the probe-time check under control_mutex, in the same critical
    section that enables triggers.
  - Run the poll on the freezable workqueue so it does not read the
    device during suspend.
  - Rebased onto review-ilpo-next and adapted to the crashlog register
    helpers now returning errors (Michal's additions). A failed status
    read counts as not complete.
  - Rewrote the ABI

 .../ABI/testing/sysfs-class-intel_pmt         |  35 ++++
 drivers/platform/x86/intel/pmt/crashlog.c     | 149 +++++++++++++++++-
 2 files changed, 178 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-intel_pmt b/Documentatio=
n/ABI/testing/sysfs-class-intel_pmt
index ed4c886a21b1..d41194f4098a 100644
--- a/Documentation/ABI/testing/sysfs-class-intel_pmt
+++ b/Documentation/ABI/testing/sysfs-class-intel_pmt
@@ -66,6 +66,41 @@ Description:
 		can be determined from an XML file of specified GUID for the
 		parent device.
=20
+What:		/sys/class/intel_pmt/crashlog<x>
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	David Box <david.e.box@linux.intel.com>
+Description:
+		The driver emits a KOBJ_CHANGE uevent for the crashlog<x>
+		device with the following environment variable:
+
+		INTEL_PMT_CRASHLOG_COMPLETE
+			The crashlog complete status at the end of a check:
+			1 if set, 0 if not. It reports the status only, not
+			what caused the crashlog to be captured.
+
+		The event is currently sent when a completed crashlog is
+		found at probe, and after a write of 1 to trigger. It
+		returns 1 when the crashlog completes, or 0 for trigger if
+		it has not completed within the poll time. A successful
+		write of 0 to trigger, of clear or rearm, or disabling the
+		crashlog while polling ends the poll without an event.
+
+		The status may have changed by the time the event is
+		received, the same crashlog may be reported more than
+		once, and events sent in quick succession may be merged
+		into one carrying the latest status. Consumers should read
+		the status attributes before acting. Consumers that start
+		after the device was probed should check the complete
+		status of existing devices, for example when handling a
+		coldplug add event, since an event emitted before the
+		uevent listener starts is not replayed.
+
+		Other KOBJ_CHANGE events may be added in the future with
+		different variables. Consumers should match on
+		INTEL_PMT_CRASHLOG_COMPLETE and ignore variables they do not
+		recognize.
+
 What:		/sys/class/intel_pmt/crashlog<x>/crashlog
 Date:		October 2020
 KernelVersion:	5.10
diff --git a/drivers/platform/x86/intel/pmt/crashlog.c b/drivers/platform/x=
86/intel/pmt/crashlog.c
index e2af09732dd6..1c902bbaeaa8 100644
--- a/drivers/platform/x86/intel/pmt/crashlog.c
+++ b/drivers/platform/x86/intel/pmt/crashlog.c
@@ -13,13 +13,16 @@
 #include <linux/intel_vsec.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/kobject.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/printk.h>
 #include <linux/slab.h>
+#include <linux/sysfs.h>
 #include <linux/uaccess.h>
 #include <linux/overflow.h>
+#include <linux/workqueue.h>
=20
 #include "class.h"
=20
@@ -115,6 +118,12 @@ struct crashlog_entry {
 	struct intel_pmt_entry		entry;
 	struct mutex			control_mutex;
 	const struct crashlog_info	*info;
+	struct work_struct		uevent_work;
+	struct delayed_work		uevent_poll_work;
+	u8				uevent_poll_tries;
+	bool				uevent_polling;
+	bool				uevent_complete;
+	bool				trigger_ready;
 };
=20
 struct pmt_crashlog_priv {
@@ -122,6 +131,9 @@ struct pmt_crashlog_priv {
 	struct crashlog_entry	entry[];
 };
=20
+#define PMT_CRASHLOG_UEVENT_POLL_MS		100
+#define PMT_CRASHLOG_UEVENT_POLL_MAX_TRIES	50
+
 /*
  * I/O
  */
@@ -271,6 +283,84 @@ static int pmt_crashlog_set_rearm(struct crashlog_entr=
y *crashlog)
 	return pmt_crashlog_rmw(crashlog, crashlog->info->control.rearm, true);
 }
=20
+/*
+ * Runs on the system workqueue: unlike the trigger poll it does not touch=
 the
+ * device, so it does not need to be held off during suspend.
+ */
+static void pmt_crashlog_uevent_fn(struct work_struct *work)
+{
+	struct crashlog_entry *crashlog =3D
+		container_of(work, struct crashlog_entry, uevent_work);
+	char *envp[] =3D {
+		READ_ONCE(crashlog->uevent_complete) ?
+			"INTEL_PMT_CRASHLOG_COMPLETE=3D1" :
+			"INTEL_PMT_CRASHLOG_COMPLETE=3D0",
+		NULL,
+	};
+
+	kobject_uevent_env(crashlog->entry.kobj, KOBJ_CHANGE, envp);
+}
+
+static void pmt_crashlog_uevent_poll_fn(struct work_struct *work)
+{
+	struct crashlog_entry *crashlog =3D
+		container_of(to_delayed_work(work), struct crashlog_entry,
+			     uevent_poll_work);
+	bool complete;
+	int ret;
+
+	guard(mutex)(&crashlog->control_mutex);
+
+	/* The cycle was ended by pmt_crashlog_end_poll() */
+	if (!crashlog->uevent_polling)
+		return;
+
+	/* A newer trigger_store() re-armed us. That cycle owns the notification =
*/
+	if (delayed_work_pending(&crashlog->uevent_poll_work))
+		return;
+
+	ret =3D pmt_crashlog_complete(crashlog, &complete);
+	if (!ret && complete) {
+		crashlog->uevent_polling =3D false;
+		WRITE_ONCE(crashlog->uevent_complete, true);
+		schedule_work(&crashlog->uevent_work);
+		return;
+	}
+
+	if (++crashlog->uevent_poll_tries < PMT_CRASHLOG_UEVENT_POLL_MAX_TRIES) {
+		queue_delayed_work(system_freezable_wq, &crashlog->uevent_poll_work,
+				   msecs_to_jiffies(PMT_CRASHLOG_UEVENT_POLL_MS));
+		return;
+	}
+
+	/* Trigger did not complete within the poll window */
+	crashlog->uevent_polling =3D false;
+	WRITE_ONCE(crashlog->uevent_complete, false);
+	schedule_work(&crashlog->uevent_work);
+}
+
+static void pmt_crashlog_end_poll(struct crashlog_entry *crashlog)
+{
+	lockdep_assert_held(&crashlog->control_mutex);
+
+	crashlog->uevent_polling =3D false;
+	cancel_delayed_work(&crashlog->uevent_poll_work);
+}
+
+static void pmt_crashlog_notify_pending(struct crashlog_entry *crashlog)
+{
+	bool complete;
+	int ret;
+
+	lockdep_assert_held(&crashlog->control_mutex);
+
+	ret =3D pmt_crashlog_complete(crashlog, &complete);
+	if (!ret && complete) {
+		WRITE_ONCE(crashlog->uevent_complete, true);
+		schedule_work(&crashlog->uevent_work);
+	}
+}
+
 /*
  * sysfs
  */
@@ -309,8 +399,12 @@ clear_store(struct device *dev, struct device_attribut=
e *attr,
 	guard(mutex)(&crashlog->control_mutex);
=20
 	ret =3D pmt_crashlog_set_clear(crashlog);
+	if (ret)
+		return ret;
=20
-	return ret ?: count;
+	pmt_crashlog_end_poll(crashlog);
+
+	return count;
 }
 static DEVICE_ATTR_RW(clear);
=20
@@ -399,8 +493,13 @@ enable_store(struct device *dev, struct device_attribu=
te *attr,
 	guard(mutex)(&crashlog->control_mutex);
=20
 	ret =3D pmt_crashlog_set_disable(crashlog, !enabled);
+	if (ret)
+		return ret;
=20
-	return ret ?: count;
+	if (!enabled)
+		pmt_crashlog_end_poll(crashlog);
+
+	return count;
 }
 static DEVICE_ATTR_RW(enable);
=20
@@ -454,8 +553,12 @@ rearm_store(struct device *dev, struct device_attribut=
e *attr, const char *buf,
 	guard(mutex)(&crashlog->control_mutex);
=20
 	ret =3D pmt_crashlog_set_rearm(crashlog);
+	if (ret)
+		return ret;
=20
-	return ret ?: count;
+	pmt_crashlog_end_poll(crashlog);
+
+	return count;
 }
 static DEVICE_ATTR_RW(rearm);
=20
@@ -502,9 +605,17 @@ trigger_store(struct device *dev, struct device_attrib=
ute *attr,
=20
 	if (!trigger) {
 		ret =3D pmt_crashlog_set_clear(crashlog);
-		return ret ?: count;
+		if (ret)
+			return ret;
+
+		pmt_crashlog_end_poll(crashlog);
+		return count;
 	}
=20
+	/* reject triggers until probe has finished setting up this entry */
+	if (!crashlog->trigger_ready)
+		return -EBUSY;
+
 	/* we cannot trigger a new crash if one is still pending */
 	ret =3D pmt_crashlog_complete(crashlog, &complete);
 	if (ret)
@@ -513,8 +624,21 @@ trigger_store(struct device *dev, struct device_attrib=
ute *attr,
 		return -EEXIST;
=20
 	ret =3D pmt_crashlog_set_execute(crashlog);
+	if (ret)
+		return ret;
=20
-	return ret ?: count;
+	/*
+	 * Use non-sync since uevent_poll_fn() takes this same mutex, so
+	 * cancel_delayed_work_sync() here could deadlock against it.
+	 */
+	cancel_delayed_work(&crashlog->uevent_poll_work);
+
+	crashlog->uevent_polling =3D true;
+	crashlog->uevent_poll_tries =3D 0;
+	queue_delayed_work(system_freezable_wq, &crashlog->uevent_poll_work,
+			   msecs_to_jiffies(PMT_CRASHLOG_UEVENT_POLL_MS));
+
+	return count;
 }
 static DEVICE_ATTR_RW(trigger);
=20
@@ -640,6 +764,8 @@ static void pmt_crashlog_remove(struct auxiliary_device=
 *auxdev)
 	for (i =3D 0; i < priv->num_entries; i++) {
 		struct crashlog_entry *crashlog =3D &priv->entry[i];
=20
+		disable_delayed_work_sync(&crashlog->uevent_poll_work);
+		disable_work_sync(&crashlog->uevent_work);
 		intel_pmt_dev_destroy(&crashlog->entry, &pmt_crashlog_ns);
 		mutex_destroy(&crashlog->control_mutex);
 	}
@@ -661,7 +787,13 @@ static int pmt_crashlog_probe(struct auxiliary_device =
*auxdev,
 	auxiliary_set_drvdata(auxdev, priv);
=20
 	for (i =3D 0; i < intel_vsec_dev->num_resources; i++) {
-		struct intel_pmt_entry *entry =3D &priv->entry[priv->num_entries].entry;
+		struct crashlog_entry *crashlog =3D &priv->entry[priv->num_entries];
+		struct intel_pmt_entry *entry =3D &crashlog->entry;
+
+		/* trigger_store() rejects triggers until trigger_ready is set below */
+		INIT_WORK(&crashlog->uevent_work, pmt_crashlog_uevent_fn);
+		INIT_DELAYED_WORK(&crashlog->uevent_poll_work,
+				  pmt_crashlog_uevent_poll_fn);
=20
 		ret =3D intel_pmt_dev_create(entry, &pmt_crashlog_ns, intel_vsec_dev, i);
 		if (ret < 0)
@@ -670,6 +802,11 @@ static int pmt_crashlog_probe(struct auxiliary_device =
*auxdev,
 			continue;
=20
 		priv->num_entries++;
+
+		scoped_guard(mutex, &crashlog->control_mutex) {
+			crashlog->trigger_ready =3D true;
+			pmt_crashlog_notify_pending(crashlog);
+		}
 	}
=20
 	return 0;
--=20
2.53.0

