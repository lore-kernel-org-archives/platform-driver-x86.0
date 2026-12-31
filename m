Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798679305;
	b=umaxSqcfllO2D2rN6FxPfM5gjye+6F4WPQbKG6z8NtHOdCbcPvq2iWuhYYfJSt70C7sG
	 2BXoI2U2F/B0CBAKj+UqYrv/3dESs7+8HY7i+MapU41svUhIdSD88APuXwkmlGXNOvI54
	 3n/jIR49NYZRlrlH9lpqMtYjztsTbXVH0Q2jEGigCx5+/wD44Vnn20xXp/Ev6S8QM0StV
	 B/ZJghH4gogX0OgSJ08bFMFfyHtL2EZR2gmNjYRhYCNa///P7W+WuC0TE5NTNVIn2y+pE
	 IMF2LQyk39Jpo3JZ59rhEjlYt/tZxrAAe0+JXMObUyypsAG90Pn6pAcHh79i7+1sbRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679305;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SejflQcYUcCYWi7EQUc54ItWuz55uJyyocWnrcOcpac=;
	b=goWW0O0GaJAVgcAxvq9VLHqK6kRxlDlztFGMjTpAWCLXzRsxebB1JSK5vC+21q7nHLex
	 ESbnA1YjM5XrJrRa6QjYb+4KQ3aT4Fgv7v+bqbF/hhIwt1CrDQdHXOvdSd7my5aJoZzxm
	 OrGCwsmxaEa8dYTRZL4pKI/5+3c3IJozSf7g2rHZVg8EORB4ZZv03Nefk8HkhBFDhlHuo
	 c45zaQqA3ryYYWQszKxDAjI210J3MJiQ9ZbygRFwYHoxu9oR6tZPj4s3Gaw7AUWlw/xHR
	 Rb1Ckhdl4D4vPqIK4gYS4j3ljceAtnYoyK8gI7UT4BUjMn6Q1VH4DW/6CSCORl3V0yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9aeanBl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E324606A31F;
	Thu, 31 Dec 2026 01:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9aeanBl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798679304;
	b=L/AEDJQXxNylR/mrjVUzmeK7d+xT824Y7G61NVGz3zSYr7DV9SZ59qjFeAAbVewOkB8e
	 HIjvTj0O13VczyGIp8zJrUgGxMDr8ewTgoxPFQr76+kbRwrbeh57sKo9+W7znbNqorPPa
	 9Uzokro1kM5EtpwNCxGP85vUANLuBTrR9D36Yplur7/SJxm8mziKgm+/SZ3JE9gEWvmel
	 ZPNIbeGvzbiy19SGyErj0XBJ6pUXgCwVrErLl42hbX2zR9LcGD5/H5q0XIAYWZ6P6a00w
	 PlmRcWg5sph0PkQpRs0pv3cWwRhznzrh72B19uAjXmbdIjIolBR1Q8Yio2AC38KuKRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798679304;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SejflQcYUcCYWi7EQUc54ItWuz55uJyyocWnrcOcpac=;
	b=nL43bLaKdGPY7Sh3Do6pdSJ8u+eZ5xTqRq4/aUuj9lTdflfGAO6DDzP3v8bAivVvhLah
	 BZ1iv1Q+HqEhYQiPZCa+Za3pm0UtkvuXUUrDDeKw+qhmBaHIwmlHXdnCTab7IloLJlMn4
	 vII3ZmKlo7A8lMmGu78MSkXdnxLRFvNfIy7Koy5+IhLWUJDSBzxRfdrXadFK26TKk5+5S
	 +Zh7il6V7mXYgrQKSJQr2dRidTYZcGKatFzdBKe2qzm4dmMvi2+NFHdTfLgGAzHiNdvtB
	 y/6ePSfthgc1MpV9fbGzqwkuvipuQoKoyVKym9jG9MRCdw8xxIBkAkn2TID+zJgiLbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 257381F000DB;
	Thu, 31 Dec 2026 01:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679304;
	bh=SejflQcYUcCYWi7EQUc54ItWuz55uJyyocWnrcOcpac=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=m9aeanBlPsm6v9gJTYULXpQ5rBo9CRRqij13VmGJ7D+j9AlO11u3cjXZjT/XDf9Jb
	 8xW/mzhZChBl0AVMz77wk5JbfU4eaT8mq92JsNjYnoY0nF5Gd+VFNIyUnFh+pv/lqg
	 DjMyWuDkoljb+yishfbZRuCMSv9mJMvyA+zWR7c8uS1idPDTzyyCKqeZom9t2qcqjo
	 bXzAYJoa7yptaFD5bf2j1u+2jgqTJUC9ZFmX0jx4jXzuXoxg9BAJDrQoPNazZZhQqa
	 iYgwqF9n7O0EQt0GrD2BjZUrB7bUURyCt59DDiE8ysDq1IBYsYniOuX0DSiONNmjQF
	 6SBgWYtiSv92g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8FB758CFB;
	Thu, 31 Dec 2026 01:08:23 +0000 (UTC)
From: Jaroslav Hejtmanek via B4 Relay <devnull+hejtmanek.jaroslav.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 01:08:16 +0000
Subject: [PATCH v2] platform/asus: asus-wmi: Expose Full Speed as max-power
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-asus-wmi-vivo-fullspeed-v2-1-39a808b24b99@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0K6dgytsYor72FY9GeAMUBJB6qGc
 HcBD+DyJe973ywYIyGLWzaLiImYQr+COmTCNaavEcivLFSutFQyB8MTw6sjSJQCVFPb8oDowV+
 tM4WzBeqzWNdDxIree/lR/pgn+0Q3brnNaIjHED/7dZKb9/8lSZCA+nSxWntTIN7rzlB7dKET5
 bIsX/nhxdjQAAAA
X-Change-ID: 20261210-asus-wmi-vivo-fullspeed-d8bca9cb9e65
To: Ahmed Yaseen <yaseen@ghoul.dev>, 
 Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Mario Limonciello <superm1@kernel.org>, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Aime?= <frederic.aime@gmail.com>, 
 David Dietrich <d.dietrich@vortex2d.net>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798679303; l=12955;
 i=hejtmanek.jaroslav@gmail.com; s=20261210; h=from:subject:message-id;
 bh=SgYcLC2BRrNQMTxixiKbrrma6AN+VV8/6kWqX0aW5rY=;
 b=nn4P+mJNh8p+AnSVv1v6FPVZLJYwESkIYkjazJ4CIfre+BtiAxAYqe0c2eUqv1uoO4tzLELfU
 QG29EZ0RGQtD/N0CZWMN/ohLvlQbWRmpEfmf5dW1w2u5BfX2TO7iZnI
X-Developer-Key: i=hejtmanek.jaroslav@gmail.com; a=ed25519;
 pk=p5rgPvgeYNAAuw2frvX16o5zGFzK0FTdr5b0dpzabxs=
X-Endpoint-Received: by B4 Relay for hejtmanek.jaroslav@gmail.com/20261210
 with auth_id=1819
X-Original-From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Reply-To: hejtmanek.jaroslav@gmail.com
Content-Transfer-Encoding: 8bit

From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>

On the ASUS Vivobook 18 M1807HA, selecting Full Speed changes both
the fan curve and the power policy. In an AC firmware test, switching
from Quiet to mode 3 raised the reported sustained power limit from
32 W to 60 W, the same limit as Performance. Exposing the change via
pwm1_enable would let a fan control silently raise power limits.

Offer max-power on the asus-wmi platform profile device when the
Vivo thermal policy device advertises both Full Speed capability
bits used by MyASUS [1]. Some firmware echoes unsupported requests.
Even supported modes can use different numbering on read and write.
Keep the existing device priority and presence check, and skip
devices with additional power-source and charge restrictions [2].

Check support in the common thermal policy writer so reapplying a
policy follows the same rule as selecting one. Update the cached
mode and notify readers only after the WMI call succeeds. Keep
numeric writes to the deprecated attribute limited to modes 0 to 2.

OpenAI Codex helped translate the v1 review into the driver change,
ABI documentation, test harness and commit message.

Link: https://lore.kernel.org/platform-driver-x86/20261218154822.1756868-1-lsobala1@gmail.com/ [1]
Link: https://lore.kernel.org/platform-driver-x86/20261219201532.2864245-1-lsobala1@gmail.com/ [2]
Signed-off-by: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
---
Changes since v1
- Expose Full Speed through the asus-wmi platform profile. Drop the
  pwm1_enable fallback because it also changed CPU power limits.
- Require Vivo DSTS bits 18 and 27. Preserve the presence check and
  skip models with bit 24 set. A mode echo alone is insufficient.
- Preserve the old profile on WMI errors. Document the numeric readout
  and rebase onto drivers/platform/asus.
- v1: https://lore.kernel.org/platform-driver-x86/20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com/

Testing on ASUS Vivobook 18 M1807HA, BIOS 323, on AC
I backported this revision to Arch 7.3.11 and changed only the
asus-wmi provider before graphical login. I checked the firmware
status separately from the driver's cached profile. AMD PMF reported
the following limits in watts via current_power_limits.

  ASUS profile   DSTS(0x00110019)   SPL   FPPT   SPPT   STT_MIN
  balanced          0x2a070000       50     50     40        28
  max-power         0x2a070003       60     60     54        35
  balanced          0x2a070000       50     50     40        28
  performance       0x2a070001       60     60     54        35
  balanced          0x2a070000       50     50     40        28

Mode 3 persisted at 2, 5 and 12 seconds. Performance writes 2 but
reads back as 1 here. Both profiles raised the reported limits to
the same values. Both returns to Balanced restored the baseline.
The fan stayed at 2200 RPM in max-power and 1900 RPM in Performance
as the machine cooled at idle. Temperatures differed between phases,
so this does not compare fan curves at a matched operating point.

The amd-pmf profile stayed balanced. The combined profile showed
custom during both ASUS selections and balanced after each reset.
Is per-provider selection appropriate when amd-pmf lacks max-power?

Staged graphical login succeeded on the Arch backport. An earlier
upstream build froze at login before a manual profile change. Its
journal ended early. The kernel and startup sequence both differed,
so the cause remains open.

W=1 and -Werror builds passed with deprecated attributes on and off.
QEMU with mock firmware passed 15 capability cases and 51 sysfs checks,
including failed writes and profile cycling.

Łukasz, could you check EC profile and power limits on the UX5406SA
when switching balanced -> max-power -> balanced, and note whether
thermald is active?
---
 Documentation/ABI/testing/sysfs-platform-asus-wmi | 10 ++-
 drivers/platform/asus/asus-wmi.c                  | 86 +++++++++++++++++------
 2 files changed, 74 insertions(+), 22 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-platform-asus-wmi b/Documentation/ABI/testing/sysfs-platform-asus-wmi
index f9825c615..c4d71fcc8 100644
--- a/Documentation/ABI/testing/sysfs-platform-asus-wmi
+++ b/Documentation/ABI/testing/sysfs-platform-asus-wmi
@@ -56,7 +56,15 @@ Description:
 		Throttle thermal policy mode:
 			* 0 - default,
 			* 1 - overboost,
-			* 2 - silent
+			* 2 - silent,
+			* 3 - full speed (read-only, on supported systems).
+
+		Select full speed using the max-power profile on the
+		asus-wmi platform profile device. This selects a fan curve
+		and may change power limits. Fan speed varies with temperature.
+
+		This attribute reports the mode selected through the driver.
+		Writes still accept only modes 0 through 2.
 
 What:		/sys/devices/platform/<platform>/keystone
 Date:		Jun 2026
diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index d116b6077..7eca9bbb9 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -99,12 +99,15 @@ module_param(fnlock_default, bool, 0444);
 #define ASUS_THROTTLE_THERMAL_POLICY_DEFAULT	0
 #define ASUS_THROTTLE_THERMAL_POLICY_OVERBOOST	1
 #define ASUS_THROTTLE_THERMAL_POLICY_SILENT	2
+#define ASUS_THROTTLE_THERMAL_POLICY_FULLSPEED	3
 
 #define ASUS_THROTTLE_THERMAL_POLICY_DEFAULT_VIVO	0
 #define ASUS_THROTTLE_THERMAL_POLICY_SILENT_VIVO	1
 #define ASUS_THROTTLE_THERMAL_POLICY_OVERBOOST_VIVO	2
+#define ASUS_THROTTLE_THERMAL_POLICY_FULLSPEED_VIVO	3
 
-#define PLATFORM_PROFILE_MAX 2
+#define ASUS_VIVO_FULLSPEED_MASK	(BIT(18) | BIT(27))
+#define ASUS_VIVO_POWER_RESTRICTED	BIT(24)
 
 #define USB_INTEL_XUSB2PR		0xD0
 #define PCI_DEVICE_ID_INTEL_LYNXPOINT_LP_XHCI	0x9c31
@@ -153,7 +156,7 @@ module_param(fnlock_default, bool, 0444);
 
 static const char * const ashs_ids[] = { "ATK4001", "ATK4002", NULL };
 
-static int throttle_thermal_policy_write(struct asus_wmi *);
+static int throttle_thermal_policy_write(struct asus_wmi *asus, u8 mode);
 
 static const struct dmi_system_id asus_rog_ally_device[] = {
 	{
@@ -315,6 +318,7 @@ struct asus_wmi {
 	bool kbd_rgb_state_available;
 	bool oobe_state_available;
 
+	bool vivo_fullspeed_available;
 	u8 throttle_thermal_policy_mode;
 	u32 throttle_thermal_policy_dev;
 
@@ -3905,7 +3909,8 @@ static ssize_t fan_curve_enable_store(struct device *dev,
 		 * to default mode of operation (does not erase curve data).
 		 */
 		if (asus->throttle_thermal_policy_dev) {
-			err = throttle_thermal_policy_write(asus);
+			err = throttle_thermal_policy_write(asus,
+							    asus->throttle_thermal_policy_mode);
 			if (err)
 				return err;
 		/* Similar is true for laptops with this fan */
@@ -4196,13 +4201,43 @@ bool asus_wmi_custom_fan_curve_is_enabled(void)
 EXPORT_SYMBOL_NS_GPL(asus_wmi_custom_fan_curve_is_enabled, "ASUS_WMI");
 
 /* Throttle thermal policy ****************************************************/
-static int throttle_thermal_policy_write(struct asus_wmi *asus)
+static void throttle_thermal_policy_check_present(struct asus_wmi *asus)
+{
+	u32 dev_id = ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO;
+	u32 status;
+
+	if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY)) {
+		asus->throttle_thermal_policy_dev = ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY;
+		return;
+	}
+
+	if (asus_wmi_get_devstate(asus, dev_id, &status) ||
+	    !(status & ASUS_WMI_DSTS_PRESENCE_BIT))
+		return;
+
+	asus->throttle_thermal_policy_dev = dev_id;
+
+	/*
+	 * MyASUS requires both capability bits for Full Speed. Some ECs
+	 * echo unsupported modes. The low bits can also use a different
+	 * ordering from DEVS, even on Vivo devices. Skip models with
+	 * additional AC and charge restrictions.
+	 */
+	asus->vivo_fullspeed_available =
+		(status & ASUS_VIVO_FULLSPEED_MASK) == ASUS_VIVO_FULLSPEED_MASK &&
+		!(status & ASUS_VIVO_POWER_RESTRICTED);
+}
+
+static int throttle_thermal_policy_write(struct asus_wmi *asus, u8 mode)
 {
 	u8 value;
 	int err;
 
+	if (mode == ASUS_THROTTLE_THERMAL_POLICY_FULLSPEED && !asus->vivo_fullspeed_available)
+		return -EOPNOTSUPP;
+
 	if (asus->throttle_thermal_policy_dev == ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO) {
-		switch (asus->throttle_thermal_policy_mode) {
+		switch (mode) {
 		case ASUS_THROTTLE_THERMAL_POLICY_DEFAULT:
 			value = ASUS_THROTTLE_THERMAL_POLICY_DEFAULT_VIVO;
 			break;
@@ -4212,24 +4247,27 @@ static int throttle_thermal_policy_write(struct asus_wmi *asus)
 		case ASUS_THROTTLE_THERMAL_POLICY_SILENT:
 			value = ASUS_THROTTLE_THERMAL_POLICY_SILENT_VIVO;
 			break;
+		case ASUS_THROTTLE_THERMAL_POLICY_FULLSPEED:
+			value = ASUS_THROTTLE_THERMAL_POLICY_FULLSPEED_VIVO;
+			break;
 		default:
 			return -EINVAL;
 		}
 	} else {
-		value = asus->throttle_thermal_policy_mode;
+		value = mode;
 	}
 
 	/* Some machines do not return an error code as a result, so we ignore it */
 	err = asus_wmi_set_devstate(asus->throttle_thermal_policy_dev, value, NULL);
 
-	sysfs_notify(&asus->platform_device->dev.kobj, NULL,
-			"throttle_thermal_policy");
-
 	if (err) {
 		pr_warn("Failed to set throttle thermal policy: %d\n", err);
 		return err;
 	}
 
+	asus->throttle_thermal_policy_mode = mode;
+	sysfs_notify(&asus->platform_device->dev.kobj, NULL, "throttle_thermal_policy");
+
 	/* Must set to disabled if mode is toggled */
 	if (asus->cpu_fan_curve_available)
 		asus->custom_fan_curves[FAN_CURVE_DEV_CPU].enabled = false;
@@ -4246,8 +4284,7 @@ static int throttle_thermal_policy_set_default(struct asus_wmi *asus)
 	if (!asus->throttle_thermal_policy_dev)
 		return 0;
 
-	asus->throttle_thermal_policy_mode = ASUS_THROTTLE_THERMAL_POLICY_DEFAULT;
-	return throttle_thermal_policy_write(asus);
+	return throttle_thermal_policy_write(asus, ASUS_THROTTLE_THERMAL_POLICY_DEFAULT);
 }
 
 #if IS_ENABLED(CONFIG_ASUS_WMI_DEPRECATED_ATTRS)
@@ -4273,11 +4310,11 @@ static ssize_t throttle_thermal_policy_store(struct device *dev,
 	if (result < 0)
 		return result;
 
-	if (new_mode > PLATFORM_PROFILE_MAX)
+	/* Keep the legacy write ABI limited to modes 0 through 2. */
+	if (new_mode > ASUS_THROTTLE_THERMAL_POLICY_SILENT)
 		return -EINVAL;
 
-	asus->throttle_thermal_policy_mode = new_mode;
-	err = throttle_thermal_policy_write(asus);
+	err = throttle_thermal_policy_write(asus, new_mode);
 	if (err)
 		return err;
 
@@ -4291,7 +4328,8 @@ static ssize_t throttle_thermal_policy_store(struct device *dev,
 }
 
 /*
- * Throttle thermal policy: 0 - default, 1 - overboost, 2 - silent
+ * Throttle thermal policy: 0 - default, 1 - overboost, 2 - silent,
+ * 3 - full speed (selectable only through platform_profile).
  */
 static DEVICE_ATTR_RW(throttle_thermal_policy);
 #endif /* IS_ENABLED(CONFIG_ASUS_WMI_DEPRECATED_ATTRS) */
@@ -4316,6 +4354,9 @@ static int asus_wmi_platform_profile_get(struct device *dev,
 	case ASUS_THROTTLE_THERMAL_POLICY_SILENT:
 		*profile = PLATFORM_PROFILE_QUIET;
 		break;
+	case ASUS_THROTTLE_THERMAL_POLICY_FULLSPEED:
+		*profile = PLATFORM_PROFILE_MAX_POWER;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -4341,19 +4382,25 @@ static int asus_wmi_platform_profile_set(struct device *dev,
 	case PLATFORM_PROFILE_QUIET:
 		tp = ASUS_THROTTLE_THERMAL_POLICY_SILENT;
 		break;
+	case PLATFORM_PROFILE_MAX_POWER:
+		tp = ASUS_THROTTLE_THERMAL_POLICY_FULLSPEED;
+		break;
 	default:
 		return -EOPNOTSUPP;
 	}
 
-	asus->throttle_thermal_policy_mode = tp;
-	return throttle_thermal_policy_write(asus);
+	return throttle_thermal_policy_write(asus, tp);
 }
 
 static int asus_wmi_platform_profile_probe(void *drvdata, unsigned long *choices)
 {
+	struct asus_wmi *asus = drvdata;
+
 	set_bit(PLATFORM_PROFILE_QUIET, choices);
 	set_bit(PLATFORM_PROFILE_BALANCED, choices);
 	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+	if (asus->vivo_fullspeed_available)
+		set_bit(PLATFORM_PROFILE_MAX_POWER, choices);
 
 	return 0;
 }
@@ -5269,10 +5316,7 @@ static int asus_wmi_add(struct platform_device *pdev)
 
 	asus->oobe_state_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_OOBE);
 
-	if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY))
-		asus->throttle_thermal_policy_dev = ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY;
-	else if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO))
-		asus->throttle_thermal_policy_dev = ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO;
+	throttle_thermal_policy_check_present(asus);
 
 	if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_MODE))
 		asus->kbd_rgb_dev = ASUS_WMI_DEVID_TUF_RGB_MODE;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261210-asus-wmi-vivo-fullspeed-d8bca9cb9e65

Best regards,
--  
Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>


