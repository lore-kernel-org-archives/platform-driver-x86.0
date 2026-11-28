Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880794;
	b=eOQL0Ot0zXtqRX6z9dJ/jdK57FrpnO7P/cusATJHDjwPU6u3NNDHuTdL9jSGoslso+eN
	 k0v6pC0ckpKmBDY4mFSP8o/KQRu9WdHgZlL68nV3km0nk8kFYfEbiJw3Iea7QAubfeR2V
	 QMwtP/eSicP9El5GKSrtmM2wtC3TYAFsw4thRkVg6xQxO0ySQ94DO16HOTGJTB1ldvsYT
	 TfHGCki7y2A09fFcRbJa6/L+6qUQXJh68ywMJih9xoHt/gUAk0mngdQIfOy/i08Zn8lI0
	 1ADfWDUp534q1txS2AMspBf2mzPynJKpUrK4XTezjlaUK8Lr73OU9JbE/IcsfWs9urw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CG6afeTQwc+AP5rW8AmNKeFgs07MuoZueDzfUJn+B6g=;
	b=WrozWwcICQW11BkHHbEM1YkBPO9NePw9puKzXQAhfHHDQveMQfQ7AUVvPpWv+oQkU3e2
	 C3elEY7GRM1vYHSTfK8rVr0VOPE5pAXZbIBPGd8ztY4XepiRiLRy5S4q2kYrMuo/k277d
	 f03p80BWz5n6/5RTean+8rjcM9adIl+Iu6gSkCZFgDS51DnVEPOBdDmJlnu2PLziLSHVN
	 9WvmUZ231vFdQ0+N394LEf0IcDqVIQrlG8KGoqERGRr8KBcmQNPc6Z70Sw6XUR4VZhWH1
	 Q/P8EOAR75Fk4OrOJmp4xbJ7AcYVrgFC42/RHn1VvZ2ccyD0d87bm73Ob6ioWehTvwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lrf9qv9Y;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E92606A31C
	for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 15:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E92606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lrf9qv9Y
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51373ae637so512777966b.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 07:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880792; x=1796485592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CG6afeTQwc+AP5rW8AmNKeFgs07MuoZueDzfUJn+B6g=;
        b=Lrf9qv9YeJuqjZqgd+/e5I4Xj6pEyZ5repnJQcoNEtjErvdv9JmvFnAk2YT4jC6Syh
         rjLBouscOm3vKYgrTJ2NTyEoP/d9cXmgCMyVLKF4pHmGnBLW/o8dRVB8E4nTBSOFRH8u
         WOBYQJjdbZJwHfKnmLo0bX+0hQDnnGXxAmZBYDf14iVwxMdlgA8piYhsEWLOymQ8op4c
         KbCf+QbC0JrJzT7QFy5bvtIuhqZrEIfM9wXirkZpRScklt1mqQtIHHITlDVRQI9W5Kby
         WDgYPy+fRY56ps28kVXPJuhk1tDCmC51sdPaPBHuZpjb4ya3UiTExrRRl3fJQXKO9Ldy
         zqkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880792; x=1796485592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CG6afeTQwc+AP5rW8AmNKeFgs07MuoZueDzfUJn+B6g=;
        b=obAT/nY6zWrqGbLvEnAX+mDR9VrNAEWLQQDW6zie0IPzk8gVeKqrI8zJkWj1WK27se
         CXfbYy5fHEzRZokWjf4mDmX+kqDmhm9wDX8f7U5uOW1NdIshn0OxVwaDqicbQ2JZyfRb
         esq7BWzuAgNrQBvXU94z1TXbXsruZogBnUS4t1aHvA5qXZHLDZtCdjU2kfItWAI75JrK
         SCVRosWE9j2ZCz8kJ0feIVXE02eaeKc7p+04wVqSMNSXEID5pP8Es1wKn5xT94ZQ9fqJ
         Yigc/sDpHMaofbuRj45Aq37viY2pOT0JeNx1zE6YmmUwyfbX0hSqhufwnm14kU68f/nA
         kFHw==
X-Forwarded-Encrypted: i=1; AL+hErFhjjL7Q7/M+8Ai46qnMY4lw928q87AHuRfDII0EWZmsfiJ54uFAiC6/01l91HN4R9EyWEb+sYqqM2e9ZOhLonlLIVi@vger.kernel.org
X-Gm-Message-State: APuU4Z+qyh3JwbEQJ2T0BrSd7LfmUcLrQmvUwP9bYwliiS81/Tmym8w2
	xy72zr5jf+is+TK9nlWvVsuKemEcUl+tqSEGU4FKndenVT+3bmhy7Cc=
X-Gm-Gg: AZFdTZe6Q6yRh0rHPFldz3188i9KKZy0WKh/++ojSyjto+8PmXYkOKwsTp+cDMakVm9
	UaVDkvnK8G2ETRspKdSYrThPcU0OQFPEDxIh89Hw5fT3NUQDbRDRraaec+fWrkBsksQyDjuIu8K
	wBGZe1ZxlWejw2QdloH7GfFVf79v9xoXQ4vooVydYLhBOiuZj9tGdubApEq8h8zNkO55PulS7IG
	6s7rrQ/fa1FFtaSkWLp3+4VI8Xel9yQ8o/8t2QlvcjvHQZ2ejOHEtIvYAmcLYdjaQJhF0CWm0Vk
	QmvG9VYXGWOgPh0nsPXlF404tyhsyPwIbzK3eibzwTpcayfWlYaBZmBOMGySoX++rbdCp+0tc5E
	jnHaOwFNoniXyiATCRDSekPJ78z7dB4/IxSAfoA5Ap5FbtM/Mem6Jye7e0t1RihPAqw5stHJvZW
	1QGOLVxdOSs2+pKkfsXXtHJRhTej7KSw2Aybv7Zd8KUban2wzEkvdeTkIu6xSLDhdAo0BjQwCHg
	x1MFiXOVAkJe5hJuuglwEZDsQVY9mHsxOi5k1xC9XAuOpnED9xnGK7ixWmovG4iMPUhXgSlIyfE
	fCt1RS7QrQu8dLHUFyVTgdZpavSMKjcAeniUfpLPol7JmWZ8CxcM
X-Received: by 2002:a17:907:584:b0:c46:c3ad:e1ca with SMTP id a640c23a62f3a-c513a84dcf9mr1773943966b.9.1795880792354;
        Sat, 28 Nov 2026 07:46:32 -0800 (PST)
Received: from freakx ([146.70.62.85])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85fdsm997816866b.69.2026.11.28.07.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:46:31 -0800 (PST)
From: nima <naseridev@gmail.com>
To: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: nima <naseridev@gmail.com>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: asus-wmi: Read EC fan RPM on ASUS TUF Gaming F15 FX506LH
Date: Sat, 28 Nov 2026 19:16:24 +0330
Message-ID: <20261128154626.224728-1-naseridev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the ASUS TUF Gaming F15 (FX506LH), the WMI fan interface reports
0 RPM for the CPU fan and does not expose the GPU fan speed.

Read both fan speeds directly from the Embedded Controller (EC)
tachometer registers (0x66/0x67 for CPU fan, 0x68/0x69 for GPU fan)
using the standard tachometer period conversion (2156220 / raw).

Add a read-only FAN_TYPE_EC fan type so that pwm*_enable controls
remain hidden, and enable it via a DMI quirk for the FX506LH.

Signed-off-by: nima <naseridev@gmail.com>
---
 drivers/platform/x86/asus-nb-wmi.c | 13 +++++++
 drivers/platform/x86/asus-wmi.c    | 57 +++++++++++++++++++++++++++---
 drivers/platform/x86/asus-wmi.h    |  1 +
 3 files changed, 67 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/asus-nb-wmi.c b/drivers/platform/x86/asus-nb-wmi.c
index 3b0f3346d..a5aa704fb 100644
--- a/drivers/platform/x86/asus-nb-wmi.c
+++ b/drivers/platform/x86/asus-nb-wmi.c
@@ -150,6 +150,10 @@ static struct quirk_entry quirk_asus_ignore_fan = {
 	.wmi_ignore_fan = true,
 };
 
+static struct quirk_entry quirk_asus_ec_fan_rpm = {
+	.ec_fan_rpm = true,
+};
+
 static struct quirk_entry quirk_asus_zenbook_duo_kbd = {
 	.key_wlan_event = ASUS_WMI_KEY_IGNORE,
 };
@@ -167,6 +171,15 @@ static int dmi_matched(const struct dmi_system_id *dmi)
 }
 
 static const struct dmi_system_id asus_quirks[] = {
+	{
+		.callback = dmi_matched,
+		.ident = "ASUSTeK COMPUTER INC. ASUS TUF Gaming F15 FX506LH",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "ASUS TUF Gaming F15 FX506LH"),
+		},
+		.driver_data = &quirk_asus_ec_fan_rpm,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "ASUSTeK COMPUTER INC. Q500A",
diff --git a/drivers/platform/x86/asus-wmi.c b/drivers/platform/x86/asus-wmi.c
index b33ebdb21..ee8001b87 100644
--- a/drivers/platform/x86/asus-wmi.c
+++ b/drivers/platform/x86/asus-wmi.c
@@ -228,10 +228,15 @@ struct asus_rfkill {
 	u32 dev_id;
 };
 
+#define ASUS_EC_FAN1_LO		0x66
+#define ASUS_EC_FAN2_LO		0x68
+#define ASUS_EC_FAN_RPM_FACTOR	2156220
+
 enum fan_type {
 	FAN_TYPE_NONE = 0,
 	FAN_TYPE_AGFN,		/* deprecated on newer platforms */
 	FAN_TYPE_SPEC83,	/* starting in Spec 8.3, use CPU_FAN_CTRL */
+	FAN_TYPE_EC,		/* direct EC tachometer read-only */
 };
 
 struct fan_curve_data {
@@ -3089,6 +3094,25 @@ static ssize_t pwm1_store(struct device *dev,
 	return count;
 }
 
+static int asus_ec_fan_read(u8 reg_lo, int *rpm)
+{
+	u8 lo, hi;
+	u16 raw;
+	int ret;
+
+	ret = ec_read(reg_lo, &lo);
+	if (ret)
+		return ret;
+	ret = ec_read(reg_lo + 1, &hi);
+	if (ret)
+		return ret;
+
+	raw = (u16)lo | ((u16)hi << 8);
+	*rpm = (raw == 0 || raw == 0xffff) ? 0 : ASUS_EC_FAN_RPM_FACTOR / raw;
+
+	return 0;
+}
+
 static ssize_t fan1_input_show(struct device *dev,
 					struct device_attribute *attr,
 					char *buf)
@@ -3119,6 +3143,12 @@ static ssize_t fan1_input_show(struct device *dev,
 		}
 		break;
 
+	case FAN_TYPE_EC:
+		ret = asus_ec_fan_read(ASUS_EC_FAN1_LO, &value);
+		if (ret)
+			return ret;
+		return sysfs_emit(buf, "%d\n", value);
+
 	default:
 		return -ENXIO;
 	}
@@ -3232,6 +3262,13 @@ static ssize_t fan2_input_show(struct device *dev,
 	int value;
 	int ret;
 
+	if (asus->gpu_fan_type == FAN_TYPE_EC) {
+		ret = asus_ec_fan_read(ASUS_EC_FAN2_LO, &value);
+		if (ret)
+			return ret;
+		return sysfs_emit(buf, "%d\n", value);
+	}
+
 	ret = asus_wmi_get_devstate(asus, ASUS_WMI_DEVID_GPU_FAN_CTRL, &value);
 	if (ret < 0)
 		return ret;
@@ -3395,14 +3432,20 @@ static umode_t asus_hwmon_sysfs_is_visible(struct kobject *kobj,
 	if (attr == &dev_attr_pwm1.attr) {
 		if (asus->fan_type != FAN_TYPE_AGFN)
 			return 0;
+	} else if (attr == &dev_attr_pwm1_enable.attr) {
+		if (asus->fan_type == FAN_TYPE_NONE ||
+		    asus->fan_type == FAN_TYPE_EC)
+			return 0;
 	} else if (attr == &dev_attr_fan1_input.attr
-	    || attr == &dev_attr_fan1_label.attr.attr
-	    || attr == &dev_attr_pwm1_enable.attr) {
+	    || attr == &dev_attr_fan1_label.attr.attr) {
 		if (asus->fan_type == FAN_TYPE_NONE)
 			return 0;
+	} else if (attr == &dev_attr_pwm2_enable.attr) {
+		if (asus->gpu_fan_type == FAN_TYPE_NONE ||
+		    asus->gpu_fan_type == FAN_TYPE_EC)
+			return 0;
 	} else if (attr == &dev_attr_fan2_input.attr
-	    || attr == &dev_attr_fan2_label.attr.attr
-	    || attr == &dev_attr_pwm2_enable.attr) {
+	    || attr == &dev_attr_fan2_label.attr.attr) {
 		if (asus->gpu_fan_type == FAN_TYPE_NONE)
 			return 0;
 	} else if (attr == &dev_attr_fan3_input.attr
@@ -3457,6 +3500,12 @@ static int asus_wmi_fan_init(struct asus_wmi *asus)
 	asus->fan_type = FAN_TYPE_NONE;
 	asus->agfn_pwm = -1;
 
+	if (asus->driver->quirks->ec_fan_rpm) {
+		asus->fan_type = FAN_TYPE_EC;
+		asus->gpu_fan_type = FAN_TYPE_EC;
+		return 0;
+	}
+
 	if (asus->driver->quirks->wmi_ignore_fan)
 		asus->fan_type = FAN_TYPE_NONE;
 	else if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_CPU_FAN_CTRL))
diff --git a/drivers/platform/x86/asus-wmi.h b/drivers/platform/x86/asus-wmi.h
index b45f81b38..f275786c7 100644
--- a/drivers/platform/x86/asus-wmi.h
+++ b/drivers/platform/x86/asus-wmi.h
@@ -40,6 +40,7 @@ struct quirk_entry {
 	bool wmi_backlight_set_devstate;
 	bool wmi_force_als_set;
 	bool wmi_ignore_fan;
+	bool ec_fan_rpm;
 	bool filter_i8042_e1_extended_codes;
 	int key_wlan_event;
 	enum asus_wmi_tablet_switch_mode tablet_switch_mode;
-- 
2.56.1

