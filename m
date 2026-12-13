Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797182129;
	b=SZJhinwUbRu3alBDunfJb3f0rRQrzyxXOE5oUI+v/P4Y+6YKVMrJ8MXBu5JDmYzazR3J
	 CwO3O9Ud6Kqvdk8hIgWvBYGdFYwsoUmIBZZycpvy3DIYDlb9rP2E0mt7wLFLu6LjxuI1F
	 1nEp/yaY0g/3HnEDWjExPpBX7IgU08I5y6s4tlQ2lSTnPlJi3jAlsm/k3m2uVjxIWazwc
	 w4qAYTn6s+Rwm9mmAxAB780/4WiawNjpERAFzAYRkc2N7SJ7SMTilJKSvlRLatjqiel4l
	 IgYIWSKUC6XH5mQ/Lc4V9VrfTLjXrZ5q4RkC84sbraI28z6b3aXmbG8ogPyMm40FrUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182129;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=LOH96vdBZy36PHkAXo80NpoK8rIUg747w4c2FUeRabw=;
	b=iSiLpPlA9VgA3oGsKk+iqaops3IhOVJFPXiCfN1rVjlhdR1RO8TCcQcdbsgoqyVtYaav
	 34To/jri8DOJLY1xISjoeUjxbGj5ZtOHKwbIU90n7RZ7sA/CgaKPuSkqSGjmgOYUwTn9l
	 JMBDCiNRrGviN1mBxQyDxghHowoF/9QtOgrRFQoUSakx94O6iBlyjDZEXAGWh1UTDHYfV
	 fD4I2Mg7b7jxo+bxBCP/2KZIgVPH1W/ynXKMJGydzCb/Hw+tstpOUvjxLvzCE5sTSjlhs
	 jN58OUi5DAge3NkbMtoLdUN0gLQA4Xft0NrBZ/a3CEaRv66U5AZ6X7Yx+onoUgRwYXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=f9hQJbm0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA95F606A685;
	Sun, 13 Dec 2026 17:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA95F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=f9hQJbm0
ARC-Seal: i=1; a=rsa-sha256; t=1797182027; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UNMfLtVTG+3QJ/JKzFlo7VwCrAKUptaQPwVCgXTT4zOezPTRVFXmJWlu1fdqpo+DaeB2S+zi+S3GsIbmmLXdp602vpwr2IMlOQvrXjKEZK9QP7nVZkcpc24BEgnDVpqDEytw4MRNOZCQgeNCyN+7Y7K6Zn0IVA88rnQa2scQjx8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797182027; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LOH96vdBZy36PHkAXo80NpoK8rIUg747w4c2FUeRabw=; 
	b=fEn1ZyqEEb8WaKDqZr0W8Wu3Hhc4T0cQ4cOQXsqDdugYwoAfjsBgGaM42XitKP+g1FIyqbt6F5jcXyQsLTLB1EYOZr7rCV+goPAQT93ZvWcOohjjTSJ66+WHUW26UxNAFLw9aDwzHcbNxa4ejdQcwz10n+ZJer5/m/aaHozSGXM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=f9hQJbm0aO3xiFT7z2VY2NvlOHYZ6YUS6JsKIv0HYkEgAYSAPx0Gk34epkDW37UyxZTIeew0CIq6S1wsPl9JWECysQstwvRr8Mr6rgAefutA2XLYVOPRd3O2AbbK5s8VTJkebWxXKyzMupSApN1AZjp9M+gjVVsk49rDi10H1ejMa6ThzPKrrE5SroY1KnyatuhthLvPlFHOMzT+TtpmE+HzM/V0TYCurU9W8DB1BcS01h2sYlpuuPq/3uTWQD43qU2Ub4PDdVDWspXCjpHfERHW/wXyB8hzl9mvdbT34dHBF7Ts0Y9azZB1tJ1YvAOlubR/+y3spMjfhxuFDbJcNA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=LOH96vdBZy36PHkAXo80NpoK8rIUg747w4c2FUeRabw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797182025894794.7596177860789;
	Sun, 13 Dec 2026 09:13:45 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 14 Dec 2026 01:12:54 +0800
Subject: [PATCH 4/6] platform/x86: lenovo-wmi-other: Expose fan sensors
 without Fan Test Data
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lwmi-fan-pwm-v1-4-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

Currently lwmi_om_hwmon_add() hides every fan channel that lacks
min_rpm/max_rpm from LENOVO_FAN_TEST_DATA unless expose_all_fans=1 is
passed. This avoids exposing dummy or broken fan channels when Fan Test
Data is missing or incomplete, but it also hides working read-only fan
RPM telemetry on laptops where LENOVO_FAN_TEST_DATA is unavailable.

On Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW), LENOVO_CAPABILITY_DATA_00
advertises fan RPM attributes 0x04030001 and 0x04030002 with capability
0x07 (VALID|GET|SET), and GetFeatureValue() returns live RPM values.
However, capdata00 does not advertise Fan Test (0x04050000), the
LENOVO_FAN_TEST_DATA GUID is absent, and SetFeatureValue() for those
attributes is a no-op returning 0. As a result, fan monitoring is hidden
by default and the driver logs:

  fan reporting/tuning is unsupported on this device

Track whether a non-NULL Fan Test Data list (cd_fan_list) was delivered.
Channels absent from a delivered list, or with bogus constraint, stay
hidden by default as before. When cd_fan_list is NULL and
expose_all_fans is not set, probe readable channels via
GetFeatureValue():
- If the probe fails due to an error, hide the channel as before.
- If the probe succeeds, clear LWMI_SUPP_SET and expose read-only
  channels (fanX_input and fanX_div only).

With expose_all_fans they are kept visible; with relax_fan_constraint
they are also tunable.

The GetFeatureValue() probe cannot distinguish a firmware returning 0 as
a stub from a stopped fan, so this relies on capdata00 GET capability
when Fan Test Data is unavailable.

Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Co-developed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Rong Zhang <i@rong.moe>
---
Tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equivalent
v7.3.6 backport across default, relax_fan_constraint=1,
expose_all_fans=1, both parameters together, and sysfs unbind/bind, and
compile-tested with W=1 on review-ilpo-next.
---
Changes in v1:
- Picked from https://msgid.link/20261212-fix-lenovo-wmi-other-ro-fans-v2-2-99106e414897@gmail.com
- Drop dev_dbg() from lwmi_om_fan_probe_ro()'s success path
- Move the fan tuning disabled warning to where it's determined and make
  it per-fan
- Massage commit message and documentation
- Drop my Reviewed-by tag in favor of Co-developed-by

Changes in original v2:
- Rephrase commit message to describe cd_fan_list NULLability instead of
  emptiness, tighten the intro, and drop internal EC register names
  (Rong Zhang)
- Drop " (RO probe)" from the visibility table row label (Rong Zhang)
- Change dev_dbg() failure format to "fan%d read probe failed: %d\n"
  and trim lwmi_om_fan_probe_ro() kernel-doc (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
---
 Documentation/wmi/devices/lenovo-wmi-other.rst |  4 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 93 ++++++++++++++++++++------
 2 files changed, 76 insertions(+), 21 deletions(-)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index 011054d64eac..beb2a0bacad4 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -46,6 +46,10 @@ The following HWMON attributes are implemented:
  - fanX_input: current RPM
  - fanX_target: target RPM (tunable, 0=auto)
 
+When LENOVO_FAN_TEST_DATA is unavailable, only read-only attributes (fanX_div
+and fanX_input) are exposed by default; other attributes remain hidden unless
+both expose_all_fans and relax_fan_constraint are set.
+
 Due to the internal RPM divisor, the current/target RPMs are rounded down to
 its nearest multiple. The divisor itself is not necessary to be a power of two.
 
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index ff8f2a7b6419..af347a5c45cf 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -206,6 +206,7 @@ struct lwmi_om_priv {
 	struct {
 		bool capdata00_collected : 1;
 		bool capdata_fan_collected : 1;
+		bool has_fan_test_data : 1;
 	} fan_flags;
 
 	enum power_supply_charge_behaviour charge_behaviour;
@@ -215,19 +216,27 @@ struct lwmi_om_priv {
 };
 
 /*
- * Visibility of fan channels:
+ * Visibility of fan channels (assuming required GET/SET capability bits):
  *
- * +-------------------+---------+------------------+-----------------------+------------+
- * |                   | default | +expose_all_fans | +relax_fan_constraint | +both      |
- * +-------------------+---------+------------------+-----------------------+------------+
- * | canonical         | RW      | RW               | RW+relaxed            | RW+relaxed |
- * +-------------------+---------+------------------+-----------------------+------------+
- * | -capdata_fan[idx] | N       | RO               | N                     | RW+relaxed |
- * +-------------------+---------+------------------+-----------------------+------------+
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * |                         | default | +expose_all_fans | +relax_fan_constraint | +both      |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | canonical               | RW      | RW               | RW+relaxed            | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | no Fan Test Data list   | RO / N  | RO               | RO / N                | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | missing/invalid cd_fan  | N       | RO               | N                     | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
  *
  * Note:
  * 1. LWMI_ATTR_ID_FAN_RPM[idx].supported is always checked before exposing a channel.
- * 2. -capdata_fan implies -capdata_fan[idx].
+ * 2. When Fan Test Data list is unavailable, readable channels are probed and exposed
+ *    read-only; channels that fail the probe are hidden.
+ * 3. When Fan Test Data list is present, channels absent from it, or with an unusable
+ *    constraint, are treated as dummy fans and hidden by default.
+ * 4. expose_all_fans skips the probe and keeps channels without a usable constraint;
+ *    relax_fan_constraint makes fanX_target tunable, but only for channels kept by
+ *    expose_all_fans.
  */
 static bool expose_all_fans;
 module_param(expose_all_fans, bool, 0444);
@@ -238,8 +247,8 @@ MODULE_PARM_DESC(expose_all_fans,
 static bool relax_fan_constraint;
 module_param(relax_fan_constraint, bool, 0444);
 MODULE_PARM_DESC(relax_fan_constraint,
-	"Do not enforce fan RPM constraint (div/min/max) "
-	"and enables fan tuning when such data is missing. "
+	"Do not enforce fan RPM constraint (div/min/max) from capdata; "
+	"combined with expose_all_fans, this enables fan tuning when such data is missing. "
 	"Enabling this may results in HWMON attributes being out-of-sync, "
 	"and setting a too low RPM stops the fan. Use with caution.");
 
@@ -329,12 +338,6 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 			     priv->fan_info[channel].max_rpm >= 0))
 				return 0644;
 
-			/*
-			 * Reaching here implies expose_all_fans is set.
-			 * See lwmi_om_hwmon_add().
-			 */
-			dev_warn_once(&priv->wdev->dev,
-				      "fan tuning disabled due to missing RPM constraint\n");
 			return 0;
 		case hwmon_fan_div:
 		case hwmon_fan_input:
@@ -510,6 +513,34 @@ static const struct hwmon_chip_info lwmi_om_hwmon_chip_info = {
 	.info = lwmi_om_hwmon_info,
 };
 
+/**
+ * lwmi_om_fan_probe_ro() - Probe a fan channel for read-only reporting
+ * @priv: Driver private data
+ * @channel: Fan channel index (0-based)
+ *
+ * Verify that reading @channel via GetFeatureValue() succeeds before exposing
+ * it read-only when Fan Test Data is unavailable.
+ *
+ * Return: true if the channel can be exposed read-only, false otherwise.
+ */
+static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
+{
+	u32 rpm;
+	int err;
+
+	if (!(priv->fan_info[channel].supported & LWMI_SUPP_GET))
+		return false;
+
+	err = lwmi_om_fan_get_set(priv, channel, &rpm, false);
+	if (err) {
+		dev_dbg(&priv->wdev->dev, "fan%d read probe failed: %d\n",
+			LWMI_FAN_ID(channel), err);
+		return false;
+	}
+
+	return true;
+}
+
 /**
  * lwmi_om_hwmon_add() - Register HWMON device if all info is collected
  * @priv: Driver private data
@@ -536,17 +567,34 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 
 	valid = 0;
 	for (i = 0; i < LWMI_FAN_NR; i++) {
+		bool tunable;
+
 		if (!(priv->fan_info[i].supported & LWMI_SUPP_VALID))
 			continue;
 
-		valid++;
+		if (priv->fan_info[i].min_rpm >= 0 && priv->fan_info[i].max_rpm >= 0) {
+			valid++;
+			continue;
+		}
 
-		if (!expose_all_fans &&
-		    (priv->fan_info[i].min_rpm < 0 || priv->fan_info[i].max_rpm < 0)) {
+		if (expose_all_fans) {
+			tunable = relax_fan_constraint;
+		} else if (!priv->fan_flags.has_fan_test_data && lwmi_om_fan_probe_ro(priv, i)) {
+			priv->fan_info[i].supported &= ~LWMI_SUPP_SET;
+			tunable = false;
+		} else {
 			dev_dbg(&priv->wdev->dev, "missing RPM constraint for fan%d, hiding\n",
 				LWMI_FAN_ID(i));
 			priv->fan_info[i].supported = 0;
-			valid--;
+			continue;
+		}
+
+		valid++;
+
+		if (!tunable) {
+			dev_warn(&priv->wdev->dev,
+				 "fan%d tuning disabled due to missing RPM constraint\n",
+				 LWMI_FAN_ID(i));
 		}
 	}
 
@@ -614,6 +662,7 @@ static void lwmi_om_fan_info_init(struct lwmi_om_priv *priv)
 
 	priv->fan_flags.capdata00_collected = false;
 	priv->fan_flags.capdata_fan_collected = false;
+	priv->fan_flags.has_fan_test_data = false;
 }
 
 /**
@@ -653,6 +702,8 @@ static void lwmi_om_fan_info_collect_cd_fan(struct device *dev, struct cd_list *
 	if (!cd_fan_list)
 		goto out;
 
+	priv->fan_flags.has_fan_test_data = true;
+
 	for (i = 0; i < LWMI_FAN_NR; i++) {
 		err = lwmi_cd_fan_get_data(cd_fan_list, LWMI_FAN_ID(i), &capdata_fan);
 		if (err)

-- 
2.55.0

