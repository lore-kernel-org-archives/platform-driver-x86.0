Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.104.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908252;
	b=2Lxjk+/UfRqAhq2PXotyduo+XzqjZvOI4O8LD1iGuOebO2vJEGJQjkVFbAtHV+N1pvAa
	 7VVg1DTh3/5O0adFK8jJbr539REWj4BQQ5xAhJH8xlgJJDDRncTV9yTY5g6yGIAcw0DGM
	 tAWjaI0h9YnShKvPIPToyjW+2+/7XMWy+9wmszlwipfZlFvzyHEbNc5lkr0DbB5UmKoR6
	 50BQ7xFWQfIr5/cb1Z7oa+sWBAu1IHx231GM3GXy3Ib6gP81uwAJ5TdU7EMW95XvyhlCn
	 2ilR47oBT6gt7EKXRAzMzDnHWt7QNQAZDDeo49XNuCqPgB+YRyNFiI1LfFCyjaR/wLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908252;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=+KYUj41M8ydfC+OsHZdVNYT4vUJwD0sw7yiMD9ZFxUg=;
	b=q5QWbIEILXEBsJp/X0AThwtVwKkEFhnEWfGEUdL1916THYyS+3nBqyRc3D44v71Homgp
	 lVzJ6VqIAe9ajDKh5hEmdNjEKfiiGBF5YBP65ePbX9uuU/wRN8YY4wEpFnkYXTWEJhzPP
	 MYx0fZcz0WsmWFD8c5L9zH162uWfV6C6VsICvA0kO0Qd8F2bLFp6fsut3yYfBNk62PpTe
	 0d4F3Os+KP0q1lr3fyIRmntGwZGOjDz/vH2DQRwEFImLIWJq+VDF32enZckGusuLB8Qmi
	 dfpKHKhm8go0Fl3xRfTJQlg4X4kX/HXvpZxK4vViBckknjosI/FBNfHqQrNVhco1I/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=Cr7BBn9m;
	arc=none smtp.remote-ip=178.33.104.224
Received: from 16.mo550.mail-out.ovh.net (16.mo550.mail-out.ovh.net [178.33.104.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76683606A687
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76683606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=Cr7BBn9m
Received: from director8.ghost.mail-out.ovh.net (unknown [10.110.0.52])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jlY3j4sdjz600W
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:41 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-tf6cn (unknown [10.110.164.244])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 19487C05B8;
	Thu, 10 Dec 2026 13:10:41 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.105])
	by ghost-submission-7ccd8bbbb6-tf6cn with ESMTPSA
	id VB+ANM6kGmuxlS4A4PxpTw:T3
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:10:41 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-105G0064ad8f287-ec9f-45c6-8dfa-ebb4b6089246,
                    AD663B9FAB5E71DF863D96EEC03FBF91451632FD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v6 2/3] platform/x86: dasharo-acpi: Add fan mode and PWM write support
Date: Thu, 10 Dec 2026 14:10:34 +0100
Message-ID: <20261210131035.1884261-3-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210131035.1884261-1-filip.golas@3mdeb.com>
References: <20261210131035.1884261-1-filip.golas@3mdeb.com>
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
x-ovh-tracer-id: 11876273693846204399
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGRGWkZANpNyEzm/89FFX8xA3djtWW7P+q3N+prSkCWbzVWqRc+m3cHFHvaXu9qdSjfcQrReTUTOastOULab+kUh75cv5FevlNUbJBukJ6NCGGwMJpm4guLLzAOsoWL2RX0t1gID8WgtOLqIDBM9X/1R6RvAuQ4UrzFUji92jbSRtfHp89oGcaj2gEcmn2yufaC9f3Y3+X/9M3dtcDsjshsizBcRKTa3uoRq8gHUxAo6X8Pq4e9Z2rOks2/EKXANCFlnUUGGLvX/E2YnSBps+B/16Pcitepa79L5Y+hbLKwUxjkG8Acgq5IKAYn30GWS/3+gAtGqmTeeiRcVC+NX4T+WsxhYmi87wzb68mRm4RMCldnWh1ge5xstBhTr5P/xN4jvGDvY4K+OX584nvcHhT6N01CDCYtjr5a55XJjNfVQ25KmZ2w460zUNPBUHis8Dp8021G4O6OR3QDEJGoVRNPPUhe/XI6eWjvDjbS6+MjTNGPklAvE5ondAcX3gk+pZksoKmVvbVhfvkuCSDonlQ7g424TR/p0D3PPpyQNp6rZiuTWNIVMErWxRo3A2HI2ZJNZNdMzDJmf743C7hfJex8YT4YECnEOYW9iFCkAh3Ipk9K7Nwft0Ivz4owfAISaJKNWR6mXJ2KHgL5/52dxyaiPc7W7yMYpPnYh9ssVn5DMg
DKIM-Signature: a=rsa-sha256; bh=+KYUj41M8ydfC+OsHZdVNYT4vUJwD0sw7yiMD9ZFxUg=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908241; v=1;
 b=Cr7BBn9mcXBVmIz6a3c4rkMgMLoU1Z097iYb1D9nVxsZ+3zFfrCaOoTqrQ7X5/Uw/RxuaV1m
 L11O4REqH2rcfWHjaoN0dYogVlUDqZieO4T32L+Gzkr1CC6UxJPyln7b2ZHQ7UuhiqK7/QrpXzO
 8qfmidGWuYoF8rhKSnoAq6qNM/yOANtYv64k1Adx1JSCHiCDiCqS2M9q/ZKY0vNcUf/om7posQp
 3/byipFB+Vk3NVWiszd2KAvBcifJ8woMf194ObZsbKQrwbE31N1cwhZ9L49oJgGTqlyEH2ZtKQd
 aEoq5FCUeZ4bOekIffjZFpNBnRKWUp3RvL34zVHnlJY8g==

Allow switching fans between automatic control by the EC and manual
control via pwmN_enable (1=manual, 2=automatic), and setting the duty
cycle via pwmN. The EC refuses duty cycle writes in automatic mode.

Fan mode control is only exposed for fans on which the firmware reports
support for it.

Signed-off-by: Filip Gołaś <filip.golas@3mdeb.com>
---
Changes in v2:
- The capabilities of each feature are packed independently, so channel N
  of DASHARO_FEATURE_FAN_MODE will not necessarily be the fan of PWM channel N
  if the two fans have different capabilities.
  Use dasharo_fan_channel for looking up the fan mode capabilities by
  comparing the group and index.

Changes in v5:
- Remove a useless comment
---
 drivers/platform/x86/dasharo-acpi.c | 145 ++++++++++++++++++++++------
 1 file changed, 118 insertions(+), 27 deletions(-)

diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/dasharo-acpi.c
index 13d97eb43511..9ccbc2f62c66 100644
--- a/drivers/platform/x86/dasharo-acpi.c
+++ b/drivers/platform/x86/dasharo-acpi.c
@@ -15,6 +15,8 @@ enum dasharo_feature {
 	DASHARO_FEATURE_TEMPERATURE = 0,
 	DASHARO_FEATURE_FAN_PWM,
 	DASHARO_FEATURE_FAN_TACH,
+	DASHARO_FEATURE_FAN_POINTS,
+	DASHARO_FEATURE_FAN_MODE,
 	DASHARO_FEATURE_MAX
 };
 
@@ -54,6 +56,16 @@ static const char * const dasharo_group_names[DASHARO_FEATURE_MAX][MAX_GROUPS_PE
 		[DASHARO_FAN_GPU] = "GPU",
 		[DASHARO_FAN_CHASSIS] = "Chassis",
 	},
+	[DASHARO_FEATURE_FAN_MODE] = {
+		[DASHARO_FAN_CPU] = "CPU",
+		[DASHARO_FAN_GPU] = "GPU",
+		[DASHARO_FAN_CHASSIS] = "Chassis",
+	},
+	[DASHARO_FEATURE_FAN_POINTS] = {
+		[DASHARO_FAN_CPU] = "CPU",
+		[DASHARO_FAN_GPU] = "GPU",
+		[DASHARO_FAN_CHASSIS] = "Chassis",
+	},
 };
 
 struct dasharo_capability {
@@ -143,10 +155,45 @@ static int dasharo_read_channel(struct dasharo_data *data, const char *method,
 	return ret;
 }
 
+static int dasharo_write_channel(struct dasharo_data *data, const char *method,
+				 enum dasharo_feature feat, int channel, long value)
+{
+	u64 arg = value;
+	u64 ret;
+	int err;
+
+	err = dasharo_call(data, method, feat, channel, &arg, 1, &ret);
+	if (err)
+		return err;
+
+	/* Non-zero status from the method means the EC refused the write */
+	return ret ? -EPERM : 0;
+}
+
+static int dasharo_fan_channel(const struct dasharo_data *data, enum dasharo_feature feat,
+			       int pwm_channel)
+{
+	const struct dasharo_capability *fan;
+	int i;
+
+	if (pwm_channel >= data->caps_found[DASHARO_FEATURE_FAN_PWM])
+		return -EINVAL;
+
+	fan = &data->capabilities[DASHARO_FEATURE_FAN_PWM][pwm_channel];
+	for (i = 0; i < data->caps_found[feat]; i++) {
+		if (data->capabilities[feat][i].group == fan->group &&
+		    data->capabilities[feat][i].index == fan->index)
+			return i;
+	}
+
+	return -ENODEV;
+}
+
 static int dasharo_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			      u32 attr, int channel, long *val)
 {
 	struct dasharo_data *data = dev_get_drvdata(dev);
+	int mode_ch;
 	long value;
 	int ret;
 
@@ -162,6 +209,16 @@ static int dasharo_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			*val = value;
 		break;
 	case hwmon_pwm:
+		if (attr == hwmon_pwm_enable) {
+			mode_ch = dasharo_fan_channel(data, DASHARO_FEATURE_FAN_MODE, channel);
+			if (mode_ch < 0)
+				return mode_ch;
+			ret = dasharo_read_channel(data, "GFMD", DASHARO_FEATURE_FAN_MODE,
+						   mode_ch, &value);
+			if (!ret)
+				*val = value ? 1 : 2;
+			break;
+		}
 		ret = dasharo_read_channel(data, "GFDC", DASHARO_FEATURE_FAN_PWM, channel, &value);
 		if (!ret)
 			*val = value;
@@ -174,6 +231,35 @@ static int dasharo_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 	return ret;
 }
 
+static int dasharo_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
+			       u32 attr, int channel, long val)
+{
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	int mode_ch;
+
+	if (type != hwmon_pwm)
+		return -EINVAL;
+
+	switch (attr) {
+	case hwmon_pwm_enable:
+		if (val != 1 && val != 2)
+			return -EINVAL;
+		mode_ch = dasharo_fan_channel(data, DASHARO_FEATURE_FAN_MODE, channel);
+		if (mode_ch < 0)
+			return mode_ch;
+		return dasharo_write_channel(data, "SFMD", DASHARO_FEATURE_FAN_MODE,
+					     mode_ch, val == 1);
+	case hwmon_pwm_input:
+		if (val < 0 || val > 255)
+			return -EINVAL;
+		/* Refused by the EC unless in manual mode */
+		return dasharo_write_channel(data, "SFDC", DASHARO_FEATURE_FAN_PWM,
+					     channel, val);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static int dasharo_hwmon_read_string(struct device *dev, enum hwmon_sensor_types type,
 				     u32 attr, int channel, const char **str)
 {
@@ -203,6 +289,7 @@ static umode_t dasharo_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 					u32 attr, int channel)
 {
 	const struct dasharo_data *data = drvdata;
+	bool has_mode;
 
 	switch (type) {
 	case hwmon_temp:
@@ -210,9 +297,12 @@ static umode_t dasharo_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 			return 0444;
 		break;
 	case hwmon_pwm:
-		if (channel < data->caps_found[DASHARO_FEATURE_FAN_PWM])
-			return 0444;
-		break;
+		if (channel >= data->caps_found[DASHARO_FEATURE_FAN_PWM])
+			break;
+		has_mode = dasharo_fan_channel(data, DASHARO_FEATURE_FAN_MODE, channel) >= 0;
+		if (attr == hwmon_pwm_enable)
+			return has_mode ? 0644 : 0;
+		return has_mode ? 0644 : 0444;
 	case hwmon_fan:
 		if (channel < data->caps_found[DASHARO_FEATURE_FAN_TACH])
 			return 0444;
@@ -228,6 +318,7 @@ static const struct hwmon_ops dasharo_hwmon_ops = {
 	.is_visible = dasharo_hwmon_is_visible,
 	.read_string = dasharo_hwmon_read_string,
 	.read = dasharo_hwmon_read,
+	.write = dasharo_hwmon_write,
 };
 
 // Max 24 capabilities per feature
@@ -283,30 +374,30 @@ static const struct hwmon_channel_info * const dasharo_hwmon_info[] = {
 		HWMON_T_INPUT | HWMON_T_LABEL,
 		HWMON_T_INPUT | HWMON_T_LABEL),
 	HWMON_CHANNEL_INFO(pwm,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT,
-		HWMON_PWM_INPUT),
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+		HWMON_PWM_INPUT | HWMON_PWM_ENABLE),
 	NULL
 };
 
-- 
2.56.1

