Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459793;
	b=rF20lsawcI7B6kr4uKWegri8Qx544OfLqbNaN/HaUJi5VN2XtQnk1/FfnTuFmL0VE4td
	 TuQy1noC++Mre2asJU4xXou0U/b1gIuJTAUpbyCcdsq7ZP6Rsk2/WsKy1ay1YIXz2vDNu
	 SXBPYddQeAgfkL5MIJAWXSx2/aAxlTLLouEttndONs1uDkRJcoDqgCZKkeiTfZHy+8gsn
	 9CJh73Mmlxstfb/chnkIaJBKq7nF6t7JJFn8wXusvV62Nz1MflShJlx7mxhdGHF+WidHG
	 hExKyXUYDSmNiBenFkXABmUSM5devHv4E0017ZvFcUBZTYt+c0P1/yweUI1EqJEzqbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459793;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=5vpytF/SI4Kn5RN0P50pN+R3tWSpakpMlml1MgcS6kw=;
	b=BmP4Rsygunlz3HX8E8hICpG5JuyXMj7wMN71QbEp5kS9q2ZVCa/82wcy7FgOUwKpUM2a
	 frpe5VZcS0/CVMJOjOIubbjMdRVVXylKNIIUTpjgSiBCFO6hlyTLfSVGRp8/ZuP65sx5J
	 1I506CapOxK3jw60OwEIraAcfebYh//k8C4nuODhAkNJVHzv1dWtUvYuoD+FgrTmGPJ4W
	 LDxo1q7b4vi3X75Odez66zmu2Cbolg5aagf9r9pC8rHAPecK8JRjqQAcUzsQs9UjhB5I+
	 1bKasGgXLC1bgY9b5ImFa6tvZeeGhpDkyrFJ3ZkFE1eluZ16Yu+3r91buxanpkjC/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=jzwTzeZT;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=iWqKpQaq;
	arc=none smtp.remote-ip=188.121.53.57
Received: from sxplsmtpa04-06.prod.sxb1.secureserver.net (sxplsmtpa04-06.prod.sxb1.secureserver.net [188.121.53.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEC5606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 22:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=jzwTzeZT;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=iWqKpQaq
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxOfxPmi8cIyTdxOjxQcFD; Wed, 16 Dec 2026 22:22:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459779;
	bh=5vpytF/SI4Kn5RN0P50pN+R3tWSpakpMlml1MgcS6kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jzwTzeZTmzmKvBzRBTJW4P3FW9gVVa7VzXtjhAd17zlGmc4vtE/PiZZRThLxVhSir
	 qUw5AlDe4ILLl3jGaI9do3uMEx5E/vtXXlTh+p3oPzUziggAQ8DQU42zNOU+alUM1P
	 dLvKhs6o/0keCv8Wpo5oUK7zUNu3Ho7bwj+Sq0vxC9UqNvV9XiuTzFT7ucF8ib+ZUR
	 i+vERVHNQ387i5H1f+3Dy42Nz2weqGag15KYyq+4xHdn+bNmj9RPJY3SR+LcK6oyLn
	 ahIOVbRV181F5ifwuQYpPuNSGOQeK4nXaaeJC3Ytt3Iv/cDQAgCpJAXZ6b6sz99zTn
	 s/wjCcSkCxruA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459779;
	bh=5vpytF/SI4Kn5RN0P50pN+R3tWSpakpMlml1MgcS6kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iWqKpQaq7L58Dg2aibNghP8kyRU7ZL+iK365ScYGa02p3fhC+mLlNvLFtbx3JZSJ9
	 YUh/bGQ1GqVzZNOtL+n/1YmajKNfqvzH4VXgoEyJBCoOPC7drjGTUR4I2pel2nCk65
	 V9rfvsrrLiC73wx1eRDBinUjvyarab7BIYXVCkxe+ULgJB9MJhk44P4ju7qzRW8XU8
	 eV/X7hQDFwzxLCut/5yeLPShNejblm49X8xmIq6qR3fxeJXOfw4YPICI9Qvts56ywS
	 rZ1/ueGiSoQCK8k8LAI6fwvtU1OsuEzDW6kMObDKWX7M2F762x1H1MTAAmScjz7ZQv
	 PwGJFMlY9U1xQ==
X-CMAE-Analysis: v=2.4 cv=Zb6IpcVA c=1 sm=1 tr=0 ts=6b230f42
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17 a=t3YNmgBSAAAA:8
 a=ThdmqDbbtGM3uMbkIZ0A:9 a=ctH_qozkpUrkr3SVbfwb:22
Feedback-ID: 7e0f8638833f1f224dbbeac1bffc677d:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH 2/7] platform/x86: acerhdf: Handle EC fan write errors
Date: Wed, 16 Dec 2026 23:22:31 +0100
Message-ID: <20261216222238.58175-3-peter@piie.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216222238.58175-1-peter@piie.net>
References: <20261216222238.58175-1-peter@piie.net>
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
X-CMAE-Envelope: MS4xfBwS+DtE2SuOXNJ2aeE0x/uVa+cPc0xFKsjkwKgWcwcrMS2qgnSuOoQSVGL+Hik4m6rimzzTSVfntTjxUWZWu0g8hAFdxGzXZ9VNuzle1gMiZJYr4QsU
 aQcBRl/PArxufTTnJXAX/I90tMu7c1TlOWNXwcQXZpdjDw4GtcioM1KKkdese+FXLQaF26PkUIodkCkct7iOM2VhNlV61l5G+B6bLoiz557Qz+uTVv+SiTYx
 zFzwRSJ7bV8YlYWBOOrgx+5P57du+9M/NVO6sazDdS0=

acerhdf ignores failures from both EC writes used to control the fan.
The thermal core can therefore record a cooling state the hardware
never entered. A failed write can also leave the fan forced off when
the driver reports that firmware has taken over.

Return EC write errors to the cooling, mode-change and suspend callers.
Request AUTO after a failed cooling request, including a partial manual
fan-off command. Keep kernel mode enabled during this fallback so later
governor requests can reach the EC. Clear kernel mode on an explicit
disable after the firmware handoff succeeds.

Assisted-by: Codex (gpt-6.2-sol)
Signed-off-by: Peter Kaestle <peter@piie.net>
---
 drivers/platform/x86/acerhdf.c | 60 +++++++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 19 deletions(-)

diff --git a/drivers/platform/x86/acerhdf.c b/drivers/platform/x86/acerhdf.c
index f4062b9a43da..e3ca3e22bd0d 100644
--- a/drivers/platform/x86/acerhdf.c
+++ b/drivers/platform/x86/acerhdf.c
@@ -4,7 +4,7 @@
  *           of the aspire one netbook, turns on/off the fan
  *           as soon as the upper/lower threshold is reached.
  *
- * (C) 2009, 2024 - Peter Kaestle     peter (a) piie.net
+ * (C) 2009-2026 - Peter Kaestle     peter (a) piie.net
  *                              https://piie.net
  *     2009 Borislav Petkov	bp (a) alien8.de
  *
@@ -37,7 +37,7 @@
  */
 #undef START_IN_KERNEL_MODE
 
-#define DRV_VER "1.0.0"
+#define DRV_VER "1.0.1"
 
 /*
  * According to the Atom N270 datasheet,
@@ -76,7 +76,6 @@ static unsigned int fanon = ACERHDF_DEFAULT_TEMP_FANON;
 static unsigned int fanoff = ACERHDF_DEFAULT_TEMP_FANOFF;
 static unsigned int verbose;
 static unsigned int list_supported;
-static unsigned int fanstate = ACERHDF_FAN_AUTO;
 static char force_bios[16];
 static char force_product[16];
 static struct thermal_zone_device *thz_dev;
@@ -304,9 +303,10 @@ static int acerhdf_get_fanstate(int *state)
 	return 0;
 }
 
-static void acerhdf_change_fanstate(int state)
+static int acerhdf_change_fanstate(int state)
 {
 	unsigned char cmd;
+	int ret;
 
 	if (verbose)
 		pr_notice("fan %s\n", state == ACERHDF_FAN_OFF ? "OFF" : "ON");
@@ -319,15 +319,24 @@ static void acerhdf_change_fanstate(int state)
 
 	cmd = (state == ACERHDF_FAN_OFF) ? ctrl_cfg.cmd.cmd_off
 					 : ctrl_cfg.cmd.cmd_auto;
-	fanstate = state;
-
-	ec_write(ctrl_cfg.fanreg, cmd);
+	ret = ec_write(ctrl_cfg.fanreg, cmd);
+	if (ret)
+		goto err_write;
 
 	if (ctrl_cfg.mcmd_enable && state == ACERHDF_FAN_OFF) {
 		if (verbose)
 			pr_notice("turning off fan manually\n");
-		ec_write(mcmd.mreg, mcmd.moff);
+		ret = ec_write(mcmd.mreg, mcmd.moff);
+		if (ret)
+			goto err_write;
 	}
+
+	return 0;
+
+err_write:
+	pr_err_ratelimited("failed to set fan to %s: %d\n",
+			   state == ACERHDF_FAN_OFF ? "off" : "auto", ret);
+	return ret;
 }
 
 static void acerhdf_check_param(void)
@@ -372,13 +381,20 @@ static bool acerhdf_should_bind(struct thermal_zone_device *thermal,
 	return cdev == cl_dev && trip->type == THERMAL_TRIP_ACTIVE;
 }
 
-static inline void acerhdf_revert_to_bios_mode(void)
+static int acerhdf_revert_to_bios_mode(void)
 {
-	acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
+	int ret;
+
+	ret = acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
+	if (ret)
+		return ret;
+
 	kernelmode = 0;
 
 	pr_notice("kernel mode fan control OFF\n");
+	return 0;
 }
+
 static inline void acerhdf_enable_kernelmode(void)
 {
 	kernelmode = 1;
@@ -396,8 +412,8 @@ static int acerhdf_change_mode(struct thermal_zone_device *thermal,
 			       enum thermal_device_mode mode)
 {
 	if (mode == THERMAL_DEVICE_DISABLED && kernelmode)
-		acerhdf_revert_to_bios_mode();
-	else if (mode == THERMAL_DEVICE_ENABLED && !kernelmode)
+		return acerhdf_revert_to_bios_mode();
+	if (mode == THERMAL_DEVICE_ENABLED && !kernelmode)
 		acerhdf_enable_kernelmode();
 
 	return 0;
@@ -466,16 +482,17 @@ static int acerhdf_set_cur_state(struct thermal_cooling_device *cdev,
 
 	if (state == 0) {
 		if (cur_state == ACERHDF_FAN_AUTO)
-			acerhdf_change_fanstate(ACERHDF_FAN_OFF);
+			err = acerhdf_change_fanstate(ACERHDF_FAN_OFF);
 	} else {
 		if (cur_state == ACERHDF_FAN_OFF)
-			acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
+			err = acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
 	}
-	return 0;
+	if (!err)
+		return 0;
 
 err_out:
-	acerhdf_revert_to_bios_mode();
-	return -EINVAL;
+	acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
+	return err;
 }
 
 /* bind fan callbacks to fan device */
@@ -488,8 +505,13 @@ static const struct thermal_cooling_device_ops acerhdf_cooling_ops = {
 /* suspend / resume functionality */
 static int acerhdf_suspend(struct device *dev)
 {
-	if (kernelmode)
-		acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
+	int ret;
+
+	if (kernelmode) {
+		ret = acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
+		if (ret)
+			return ret;
+	}
 
 	if (verbose)
 		pr_notice("going suspend\n");
