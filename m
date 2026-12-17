Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496885;
	b=VTaYZCVmXMQsUIOKglLbDUxH7ANBm/fMwwDxwlK6/fV2VUxP0XZTX7//QNIjOxtcSKnn
	 emnElgywU6+aV1kUYR5/GrwqiALS4ZfyEOL6bh7FY0jTcraaBRRDS5QBj8VKvLgH8ty3K
	 1FjDO4DN6mVkQ2wfJr78do469OHwwQgq/bl77IOvYn5TJl956Xn4nq/ye8qapjLFHbfha
	 FZSiGORCmQCSTY6oI89+YRNg47eUSG1JIjfdXa0IbxG9fmX+ArMQfaefq02yYdJXUx2XJ
	 d6NNVUry2ogxlfEqX2Jd90fqWlVw3LBvX/fl9UxwzoSQgV2ztx20o2d1YV/aIrAF22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496885;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=8hureRPL1/6tY0VWXEZIbSziaBr4mDkCRChWIiGRKuo=;
	b=YBTetthYczmzxoYDesFbSSIp4qQKd5G7heZ0s46XZ8wR1UjTIItfHa4rgH4XqlhtBdAk
	 HdoLrITEVAgTxBLBkIY7K69i0CSSv5srQEvt9q5F+44/RpdC9Q5EQc7nozS8Xt40ORqDu
	 Dm31iSyM47cqjoUvB3ZtcFy7KA0cHXaEcEyFXyOxgwQ1WJgcCURRYUDhpT/kmeI01fvlu
	 +2hWSSy4JQMmyRCbcXKgIL33IhkTYBCPimra0G0VeWGcIplWHf6ywmkTNzMxJCX0ZVi05
	 cfEmU8ftxT2d2aG37NKdSv0TOxcKgVjhUY385ANirvod+0BQBisqS3uWvkXWY5skOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=dgxILZMr;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4823D606A693;
	Thu, 17 Dec 2026 08:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4823D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=dgxILZMr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1797496820;
	bh=8hureRPL1/6tY0VWXEZIbSziaBr4mDkCRChWIiGRKuo=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=dgxILZMrz+jk4JRQ+0nENBck4L1ySs2NPDubKd6eCsxzs9B5wfB2i98VfCSGdIi5/
	 1jeVhkE+M8kbfuzjN+3Hezm/HiX0N2FK+vN8ZgSHJRq3RLyzFj2E/Yf/plNkt63jl1
	 3l2yHdYStkm19FdvPNghRDqVMHgMZ2uucxaAwbVY=
X-QQ-mid: esmtpgz10t1797496813t5495e48f
X-QQ-Originating-IP: MVlkCFbMlovuxU9UxE4Z9rsfTgqnJEPc9fy+QappTF8=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.242])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 16:40:11 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4991742563010065585
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: [PATCH v6 6/6] platform/x86: huawei-wmi: Expose native firmware power profiles
Date: Thu, 17 Dec 2026 16:39:53 +0800
Message-ID: <9301ADE070C6C170+20261217083953.231837-6-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OW1bOZuYfOD9LgniWqK5bKeCr+0bGrukId6Ws4ELYvZKV/r7dzqE73U9
	e/KQ63Cjyy//CcJbalzVnyziU100LuM8qFSZ6EExIE78jlbpNeZQYzwca6VDKjhVYaI9kM6
	QW/55J5jwgIiz0f10NOL0yHpeUbk7mXlVpNDsN5vEcjOTGR90qSrAAyIrB4oaB0mz+bSr1I
	1pnQaAESetW12tomUjK/K1XNXoKOh5370oCbq2Dz+/GZmC4QlvBL8E8sqhI2UHiMEheAIHv
	Z2Nwbxi2hFsP8JO0Rqx38WaFHyYx8lMlpbG29TrFauN4ptSL7Cfirfm+9tLqjdhwL+5Xitb
	tXEHbKfmDCeCuWh7LRjfyHnzFsrqdTEyvLT9uvftK98mPSK0T/yao/UYcdCeo94MIIL7WqY
	p4uWvsjMghlCb27o9JOOkzzIGazhjf/fmqWHEFU2t1HtD8Bs+foELSgtBk/rEI+843uPG/j
	lElircJJzdnAGV1gWgJiNa4mjBDW2BPcdpM9hzfA6qtdJhB4KOQR3MCAop2RKxG8Klnu3Yw
	k0oIYPnP42rM4cmzG+yl30Be5LjZ9bLDEvqfPtMADi8aOu7nQBNGYOOi6TWFLvbXJMVocIb
	4UlSB4hBRIyuFzPDohnhtPl/uXd2Tctwt6/lHxDTBDBTLFpTnbBPTs0hpNDyOTlj4ec9382
	MbzcXrdOQLjdmYeMi9dvVtPw1dY/6A94qSaNUD0j+nhNWLRi8eCkBge7jVZx6gKrFRl44ov
	FtxYnOii6lUx8uaAXLjGV9B4otuFRjhZUCXwY/T2nzfLla3Ry7J2uA3sChpLprrRWfC+8vm
	wDvCkr+iDZ7gWP8l2NXMGSOR+k0keGgvd4xpSUG7RS5EO3m1eruTy0Wr4dTurqCteXuRs/j
	r/6j6bBpsRihnQMhT9eevI9I3h5d5jK3lK3za0oQ0Mx4X2kSC0z+IEB+2dQ7hHnb6aw0P0o
	1yafgaWun2dWQlWWNDBrgQsHzxZm29sZphIf/yCdT3kq+iFxA8m8WQFi1pCqCwzduirhpUs
	uodf9HO8ofOh9Tkzv39GlbpzlFc/08LOsGGbhkaj93AEyAQQ7dDtwdqVpvILOAvvVVQ22ke
	1I/eH9Lwgsi
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Expose balanced and performance through platform_profile on machines
with GTUB and STUB. Read the initial mode at probe. Map HUNTER (3) to
performance on reads and request only modes 0 and 1.

On CREM-WXX9 the EC can deliver duplicate or out-of-order mode events
and can drop Turbo during s2idle without an event. Read GTUB under the
command mutex on 0x2a0, 0x2a1, 0x2a5, 0x2a6 and resume. Notify outside
the mutex. Keep the method device pinned while handling a mode event.

CREF-XX refuses even redundant writes on battery. Check apparent
duplicates against GTUB before skipping STUB. This also preserves an
active HUNTER mode. When STUB returns a nonzero status on both attempts
and the system reports no external supply, return -EBUSY.

After a failed event or resume sample, notify once and retry on the
next read or write. Keep a successful sample even if STUB then fails.
If a reader recovers the cache or a write fails after a new sample,
the next successful event or resume must still notify other readers.
Keep normal cached reads and ordinary transitions free of extra GTUB
calls.

OpenAI Codex helped with the code, changelog and QEMU tests.
Claude assisted Eren with the test scripts, the event and resume changes
and his report. Eren ran the tests and verified the results on hardware.

Co-developed-by: Eren Özen <erenozen@protonmail.com>
Signed-off-by: Eren Özen <erenozen@protonmail.com>
Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/Kconfig      |   1 +
 drivers/platform/x86/huawei-wmi.c | 236 ++++++++++++++++++++++++++++++
 2 files changed, 237 insertions(+)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index bd72bc156..bf31b51ee 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -22,6 +22,7 @@ config HUAWEI_WMI
 	depends on ACPI_EC
 	depends on ACPI_WMI
 	depends on INPUT
+	select ACPI_PLATFORM_PROFILE
 	select INPUT_SPARSEKMAP
 	select LEDS_CLASS
 	select NEW_LEDS
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 07aef9370..b1906b5fc 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -17,6 +17,8 @@
 #include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
+#include <linux/platform_profile.h>
+#include <linux/pm.h>
 #include <linux/power_supply.h>
 #include <linux/sysfs.h>
 #include <linux/wmi.h>
@@ -44,6 +46,8 @@ enum {
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
 	KBD_BACKLIGHT_GET		= 0x00000602, /* \GLIV */
 	KBD_BACKLIGHT_SET		= 0x00000702, /* \SLIV */
+	POWER_MODE_GET			= 0x00000e04, /* \GTUB */
+	POWER_MODE_SET			= 0x00000f04, /* \STUB */
 };
 
 /* The EC stores the keyboard backlight level doubled: off/low/high = 0/2/4. */
@@ -72,6 +76,12 @@ struct huawei_wmi_debug {
 	u64 arg;
 };
 
+enum hwmi_profile_state {
+	HWMI_PROFILE_SYNCED,		/* Suppress duplicate events. */
+	HWMI_PROFILE_STALE,		/* Read the firmware before using the cache. */
+	HWMI_PROFILE_NOTIFY_PENDING,	/* Valid cache, but other listeners need an update. */
+};
+
 struct huawei_wmi {
 	struct wmi_device *wdev;
 	bool battery_available;
@@ -84,6 +94,9 @@ struct huawei_wmi {
 	struct device *dev;
 
 	struct mutex wmi_lock;
+	struct device *profile_dev;
+	enum platform_profile_option cached_profile;
+	enum hwmi_profile_state profile_state;
 };
 
 /* The existing platform device owns the system-wide userspace paths. */
@@ -91,6 +104,10 @@ static struct platform_device *huawei_pdev;
 
 static BLOCKING_NOTIFIER_HEAD(huawei_wmi_keycode_chain);
 
+/* Pins the method driver's profile state while a hotkey is being handled. */
+static DEFINE_MUTEX(huawei_profile_event_lock);
+static struct huawei_wmi *huawei_profile_owner;
+
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY,    0x282, { KEY_BRIGHTNESSUP } },
@@ -226,6 +243,199 @@ static int huawei_wmi_cmd(struct huawei_wmi *huawei, u64 arg, u8 *buf, size_t bu
 	return -ENODEV;
 }
 
+/* Native firmware profiles: no RAPL writes and no periodic enforcement. */
+
+enum {
+	HWMI_MODE_SMART		= 0,
+	HWMI_MODE_PERFORMANCE	= 1,
+	HWMI_MODE_HUNTER	= 3,
+};
+
+static int huawei_wmi_read_profile(struct huawei_wmi *huawei, enum platform_profile_option *profile)
+{
+	u8 state;
+	int len;
+
+	len = huawei_wmi_cmd(huawei, POWER_MODE_GET, &state, sizeof(state));
+	if (len < 0)
+		return len;
+	if (!len)
+		return -ENODATA;
+
+	switch (state) {
+	case HWMI_MODE_SMART:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		return 0;
+	case HWMI_MODE_PERFORMANCE:
+	case HWMI_MODE_HUNTER:
+		/* DRA-XX can report HUNTER. Never request it through STUB. */
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		return 0;
+	default:
+		return -ENODATA;
+	}
+}
+
+static int huawei_wmi_profile_get(struct device *dev, enum platform_profile_option *profile)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	int err;
+
+	guard(mutex)(&huawei->wmi_lock);
+	if (huawei->profile_state == HWMI_PROFILE_STALE) {
+		err = huawei_wmi_read_profile(huawei, &huawei->cached_profile);
+		if (err)
+			return err;
+		huawei->profile_state = HWMI_PROFILE_NOTIFY_PENDING;
+	}
+
+	*profile = huawei->cached_profile;
+	return 0;
+}
+
+static int huawei_wmi_profile_set(struct device *dev,
+				  enum platform_profile_option profile)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	union hwmi_arg arg = { .cmd = POWER_MODE_SET };
+	int err = 0;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_BALANCED:
+		arg.args[2] = HWMI_MODE_SMART;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		arg.args[2] = HWMI_MODE_PERFORMANCE;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	scoped_guard(mutex, &huawei->wmi_lock) {
+		/*
+		 * CREF-XX rejects even redundant writes on battery. Check
+		 * apparent duplicates and any request made with a stale cache.
+		 */
+		if (huawei->profile_state == HWMI_PROFILE_STALE ||
+		    profile == huawei->cached_profile) {
+			err = huawei_wmi_read_profile(huawei, &huawei->cached_profile);
+			if (err)
+				return err;
+			/* Keep the new sample even if STUB fails. */
+			huawei->profile_state = HWMI_PROFILE_NOTIFY_PENDING;
+		}
+
+		if (profile != huawei->cached_profile)
+			err = huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
+
+		/* The core notifies on success, including a no-op. */
+		if (!err) {
+			huawei->cached_profile = profile;
+			huawei->profile_state = HWMI_PROFILE_SYNCED;
+		}
+	}
+
+	if (err == -ENODEV && power_supply_is_system_supplied() == 0)
+		return -EBUSY;
+
+	return err;
+}
+
+static bool huawei_wmi_has_profile_method(char *path)
+{
+	acpi_object_type type;
+	acpi_handle handle;
+
+	return ACPI_SUCCESS(acpi_get_handle(NULL, path, &handle)) &&
+	       ACPI_SUCCESS(acpi_get_type(handle, &type)) &&
+	       type == ACPI_TYPE_METHOD;
+}
+
+static int huawei_wmi_profile_probe(void *drvdata, unsigned long *choices)
+{
+	struct huawei_wmi *huawei = drvdata;
+
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	guard(mutex)(&huawei->wmi_lock);
+	return huawei_wmi_read_profile(huawei, &huawei->cached_profile);
+}
+
+static const struct platform_profile_ops huawei_profile_ops = {
+	.probe = huawei_wmi_profile_probe,
+	.profile_get = huawei_wmi_profile_get,
+	.profile_set = huawei_wmi_profile_set,
+};
+
+/*
+ * Only suppress a repeated mode when listeners have already been notified.
+ * A sysfs read or a failed write may have refreshed the cache privately.
+ * Return false if no profile has been sampled yet. Otherwise the event
+ * is handled, even if the read fails or the mode stays the same.
+ */
+static bool huawei_wmi_profile_sync(struct huawei_wmi *huawei)
+{
+	enum platform_profile_option profile;
+	struct device *dev;
+	int err;
+
+	scoped_guard(mutex, &huawei->wmi_lock) {
+		if (huawei->cached_profile == PLATFORM_PROFILE_LAST)
+			return false;
+		err = huawei_wmi_read_profile(huawei, &profile);
+		if (err) {
+			dev_warn_ratelimited(huawei->dev,
+					     "Cannot read firmware profile: %d\n", err);
+			if (huawei->profile_state == HWMI_PROFILE_STALE)
+				return true;
+			huawei->profile_state = HWMI_PROFILE_STALE;
+		} else {
+			if (huawei->profile_state == HWMI_PROFILE_SYNCED &&
+			    profile == huawei->cached_profile)
+				return true;
+			huawei->cached_profile = profile;
+			huawei->profile_state = HWMI_PROFILE_SYNCED;
+		}
+		dev = huawei->profile_dev;
+	}
+	if (dev)
+		platform_profile_notify(dev);
+	return true;
+}
+
+static void huawei_wmi_profile_setup(struct huawei_wmi *huawei)
+{
+	struct device *dev;
+
+	if (!huawei_wmi_has_profile_method("\\GTUB") ||
+	    !huawei_wmi_has_profile_method("\\STUB"))
+		return;
+
+	dev = platform_profile_register(huawei->dev, "huawei-wmi", huawei,
+					&huawei_profile_ops);
+	if (IS_ERR(dev)) {
+		scoped_guard(mutex, &huawei->wmi_lock)
+			huawei->cached_profile = PLATFORM_PROFILE_LAST;
+		dev_warn(huawei->dev, "Native platform profiles unavailable: %pe\n", dev);
+		return;
+	}
+	scoped_guard(mutex, &huawei->wmi_lock)
+		huawei->profile_dev = dev;
+	/* Publish changes captured between the initial sample and registration. */
+	platform_profile_notify(dev);
+}
+
+/* Call after detaching the method device from the hotkey handler. */
+static void huawei_wmi_profile_exit(struct huawei_wmi *huawei)
+{
+	if (!huawei->profile_dev)
+		return;
+	platform_profile_remove(huawei->profile_dev);
+	huawei->profile_dev = NULL;
+	huawei->cached_profile = PLATFORM_PROFILE_LAST;
+}
+
 /* LEDs */
 
 static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
@@ -997,6 +1207,14 @@ static void huawei_wmi_input_notify(struct wmi_device *wdev, const struct wmi_bu
 		code = keycode.code;
 	}
 
+	/* A delayed mode event may describe an earlier switch. */
+	if (code == 0x2a0 || code == 0x2a1 || code == 0x2a5 || code == 0x2a6) {
+		guard(mutex)(&huawei_profile_event_lock);
+
+		if (huawei_profile_owner && huawei_wmi_profile_sync(huawei_profile_owner))
+			return;
+	}
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
@@ -1071,6 +1289,7 @@ static int huawei_wmi_method_probe(struct wmi_device *wdev, const void *context)
 	huawei->wdev = wdev;
 	huawei->dev = dev;
 	mutex_init(&huawei->wmi_lock);
+	huawei->cached_profile = PLATFORM_PROFILE_LAST;
 
 	dev_set_drvdata(&wdev->dev, huawei);
 	platform_set_drvdata(huawei_pdev, huawei);
@@ -1079,6 +1298,9 @@ static int huawei_wmi_method_probe(struct wmi_device *wdev, const void *context)
 	huawei_wmi_fn_lock_setup(dev);
 	huawei_wmi_battery_setup(dev);
 	huawei_wmi_debugfs_setup(dev);
+	scoped_guard(mutex, &huawei_profile_event_lock)
+		huawei_profile_owner = huawei;
+	huawei_wmi_profile_setup(huawei);
 	return 0;
 }
 
@@ -1086,12 +1308,24 @@ static void huawei_wmi_method_remove(struct wmi_device *wdev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(&wdev->dev);
 
+	scoped_guard(mutex, &huawei_profile_event_lock)
+		huawei_profile_owner = NULL;
+	huawei_wmi_profile_exit(huawei);
 	huawei_wmi_debugfs_exit(huawei->dev);
 	huawei_wmi_battery_exit(huawei->dev);
 	huawei_wmi_fn_lock_exit(huawei->dev);
 	platform_set_drvdata(huawei_pdev, NULL);
 }
 
+/* CREM-WXX9 can leave Turbo during s2idle without a WMI event. */
+static int huawei_wmi_resume(struct device *dev)
+{
+	huawei_wmi_profile_sync(dev_get_drvdata(dev));
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(huawei_wmi_pm, NULL, huawei_wmi_resume);
+
 static const struct wmi_device_id huawei_wmi_method_ids[] = {
 	{ HWMI_METHOD_GUID },
 	{}
@@ -1100,6 +1334,7 @@ MODULE_DEVICE_TABLE(wmi, huawei_wmi_method_ids);
 
 static struct wmi_driver huawei_wmi_method_driver = {
 	.driver.name = "huawei-wmi-method",
+	.driver.pm = pm_sleep_ptr(&huawei_wmi_pm),
 	.id_table = huawei_wmi_method_ids,
 	.probe = huawei_wmi_method_probe,
 	.remove = huawei_wmi_method_remove,
@@ -1120,6 +1355,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	if (err)
 		goto err_unregister_keyblock;
 
+	/* Receive profile changes from the time the method driver takes its first sample. */
 	err = wmi_driver_register(&huawei_wmi_method_driver);
 	if (err)
 		goto err_unregister_events;
-- 
2.55.0

