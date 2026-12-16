Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459786;
	b=VSiHwB+oTipG+BjKEpEv8de9yaiIY1cHP4px/bwWJcGSp02bf5UNbRpYzVpVwUsyVGW7
	 4sdcv9/AQUNr12dt8oLrvTWbg0geonrvwNObfYm31F0FwKSJfvvugZoYcI4NP2vcWczNm
	 1MmoeZmTIxvfsOQ/IApNkv8L41qfRbd2xZMMQA9W/QKmj+y2ErVzexFbwReWPSDsqf9IB
	 uehAzIbvz8A49C/6ja/pFJDquBIiL+ELHcPio1fj3eaJxFbfEvm97fro+5uko1x1c53w2
	 MuEVF48hkuDBRtSIlzA8SUr/k25qAmlEXDIV41ON4U3hMPmPFjwwT29bk53Bl9E5bpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459786;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=Ual410P8Ch673pxEEoRNpHs5NfbLkZEk0Ei1zNrj0Ow=;
	b=hDKC3wNDT+JIBTnDZrOWJBi6KJZ8sMHHVMYTX0OttQ0ClmGKkc4MvdWcNiVyhKqnAF6G
	 svEc/FOuzSi5KV5wxsKXozzW0D5gRmUWZ/oS2l7Y0SiW5UYVOapQA0DrcX6L2p7/G0X1F
	 U2rvkWBFoBBKiOthVNFM2PlvCwoSS4F3WArm2JG4kXZeB9iwmTqiXmMGExTjaEZfjHIzX
	 2h/nOcPA9D5dtj5JH3PL4KUDAagnCSaCLm/fofXeOA1hnmCDZAYTYDJAqCUeuUiK8NoBF
	 /2QznaLZQx0mpFu1R7ysjsu8TN3Hk2UBdXt/ZC5lnA7GpSFvQ3zlt8WjyF+ZyXEI73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=jvPiKVFq;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=oqNoMYnZ;
	arc=none smtp.remote-ip=188.121.53.161
Received: from sxplsmtpa04-15.prod.sxb1.secureserver.net (sxplsmtpa04-15.prod.sxb1.secureserver.net [188.121.53.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10425606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 22:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10425606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=jvPiKVFq;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=oqNoMYnZ
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxOZx02zvb9FZdxOcxJytb; Wed, 16 Dec 2026 22:22:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459772;
	bh=Ual410P8Ch673pxEEoRNpHs5NfbLkZEk0Ei1zNrj0Ow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jvPiKVFqapgeYecj89RWRLOmPqgE1k3I/1SewYKP6A55xCsmiAwq87p6ALx1rY++F
	 lBbasV1PsrTOOAsjRhGiZCBCw2b92lmxnmgUFSyaNnmEA5sRK8QH139J/gWgwBYzCc
	 eo2Fj63vINkORVkvLm0AOT1ot2MToQJASpEbW2jJPlubah1jfsROXGTy6tNv9WTtLt
	 brUTyloDVFN+/3Zcpwpq1yxlc077Oeeox9NRHyZJHxfgrC1NedyyYjTva4G00uf3Hh
	 EFlTjmwKgDzG7AOj10h56jiJ+91YHKt4nxJorizytoatVUxE4IDuabshyuC1ZJbGAu
	 ZPLP5LPCEhxtw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459772;
	bh=Ual410P8Ch673pxEEoRNpHs5NfbLkZEk0Ei1zNrj0Ow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oqNoMYnZ2en5Vv6xBMawTwy0cj7/igcsoWfVCFzPZ9CRcAvZszDFg3DAhEEVMoZGs
	 bLKV8beRI9260pYYz8vn7EMPMfjJnB1p4/9ROJnnRH6lWqZeFwr/KqDZEQFSxaorqI
	 w/wDJYO4xBsbp+MIIAg6WJnsluIiCn08LMdGNjzgMQ6riWdO0IfQgspV9NVwS0Xy9s
	 FAWkq3RiVHVMKyxcS7JMfTrjF8llDcvFbv37lb1ZwDY0DkCTK1lVAWiDQpoNWh/5pw
	 yoT2MR5xcerwJwAf2XRw55hgfmjaDnwbqJksgSfRUTPeglPL/nz9C1i4hhnAUerNla
	 m++jZNjfT8cOQ==
X-CMAE-Analysis: v=2.4 cv=RslQvymK c=1 sm=1 tr=0 ts=6b230f3c
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17 a=t3YNmgBSAAAA:8
 a=FkLaIsqs__r2mKrfHxwA:9 a=ctH_qozkpUrkr3SVbfwb:22
Feedback-ID: 46a7adaaa316a77617db497a60b2cb5a:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH 1/7] platform/x86: acerhdf: Restore polling and apply fan thresholds at load
Date: Wed, 16 Dec 2026 23:22:30 +0100
Message-ID: <20261216222238.58175-2-peter@piie.net>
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
X-CMAE-Envelope: MS4xfDf1i/9CVlaXp+qIUcbgoA8Kshr5jgp6pBpYYUnVoh3P9WiEs4aEtdo2uH40CSa2VHmUBC8E8ZN3AMLKnzwvI9GbK+bn4ru7eB8kfi+vtQYm8sP0ZXxa
 se7PNQjCOIHTfwZ8jDkk/tFkDAh533m2Gi0yCsg38y4d+KbfERyPsy+ex/o2DdvIkOk7UNrmGaAXm0naSjw18nnYs3/YHrXnwuEpOKAqs9rFnIUsN906SO8d
 BAdmLaUBpMU5X1ujXEx7BCB7vM+DSE3JH38OcH0iCns=

When acerhdf is loaded with kernel fan control disabled, it registers
the thermal zone with a zero polling delay. Enabling the zone through
sysfs updates it once but leaves periodic polling disabled. Register
with a nonzero delay regardless of the initial mode and poll once per
second by default. Keep accepting interval= at load time for existing
modprobe configurations.

Apply fanon and fanoff before registering the thermal zone so the core
copies the configured trip point. Make the parameters read-only in
sysfs because writing them there does not update the registered trip.

Assisted-by: Codex (gpt-6.2-sol)
Signed-off-by: Peter Kaestle <peter@piie.net>
---
 drivers/platform/x86/acerhdf.c | 81 +++++++++-------------------------
 1 file changed, 21 insertions(+), 60 deletions(-)

diff --git a/drivers/platform/x86/acerhdf.c b/drivers/platform/x86/acerhdf.c
index 5ce5ad3efe69..f4062b9a43da 100644
--- a/drivers/platform/x86/acerhdf.c
+++ b/drivers/platform/x86/acerhdf.c
@@ -4,7 +4,7 @@
  *           of the aspire one netbook, turns on/off the fan
  *           as soon as the upper/lower threshold is reached.
  *
- * (C) 2009 - Peter Kaestle     peter (a) piie.net
+ * (C) 2009, 2024 - Peter Kaestle     peter (a) piie.net
  *                              https://piie.net
  *     2009 Borislav Petkov	bp (a) alien8.de
  *
@@ -37,7 +37,7 @@
  */
 #undef START_IN_KERNEL_MODE
 
-#define DRV_VER "0.7.0"
+#define DRV_VER "1.0.0"
 
 /*
  * According to the Atom N270 datasheet,
@@ -71,7 +71,7 @@ static int kernelmode = 1;
 static int kernelmode;
 #endif
 
-static unsigned int interval = 10;
+static unsigned int interval = 1;
 static unsigned int fanon = ACERHDF_DEFAULT_TEMP_FANON;
 static unsigned int fanoff = ACERHDF_DEFAULT_TEMP_FANOFF;
 static unsigned int verbose;
@@ -85,9 +85,11 @@ static struct platform_device *acerhdf_dev;
 
 module_param(kernelmode, uint, 0);
 MODULE_PARM_DESC(kernelmode, "Kernel mode fan control on / off");
-module_param(fanon, uint, 0600);
+module_param(interval, uint, 0);
+MODULE_PARM_DESC(interval, "Polling interval in seconds (1-15, default 1)");
+module_param(fanon, uint, 0400);
 MODULE_PARM_DESC(fanon, "Turn the fan on above this temperature");
-module_param(fanoff, uint, 0600);
+module_param(fanoff, uint, 0400);
 MODULE_PARM_DESC(fanoff, "Turn the fan off below this temperature");
 module_param(verbose, uint, 0600);
 MODULE_PARM_DESC(verbose, "Enable verbose dmesg output");
@@ -328,7 +330,7 @@ static void acerhdf_change_fanstate(int state)
 	}
 }
 
-static void acerhdf_check_param(struct thermal_zone_device *thermal)
+static void acerhdf_check_param(void)
 {
 	if (fanon > ACERHDF_MAX_FANON) {
 		pr_err("fanon temperature too high, set to %d\n",
@@ -344,25 +346,8 @@ static void acerhdf_check_param(struct thermal_zone_device *thermal)
 
 	trips[0].temperature = fanon;
 	trips[0].hysteresis  = fanon - fanoff;
-
-	if (kernelmode) {
-		if (interval > ACERHDF_MAX_INTERVAL) {
-			pr_err("interval too high, set to %d\n",
-			       ACERHDF_MAX_INTERVAL);
-			interval = ACERHDF_MAX_INTERVAL;
-		}
-
-		if (verbose)
-			pr_notice("interval changed to: %d\n", interval);
-	}
 }
 
-/*
- * This is the thermal zone callback which does the delayed polling of the fan
- * state. We do check /sysfs-originating settings here in acerhdf_check_param()
- * as late as the polling interval is since we can't do that in the respective
- * accessors of the module parameters.
- */
 static int acerhdf_get_ec_temp(struct thermal_zone_device *thermal, int *t)
 {
 	int temp, err = 0;
@@ -648,39 +633,36 @@ static void acerhdf_unregister_platform(void)
 
 static int __init acerhdf_register_thermal(void)
 {
-	int ret;
+	acerhdf_check_param();
+	interval = clamp_val(interval, 1, ACERHDF_MAX_INTERVAL);
 
 	cl_dev = thermal_cooling_device_register("acerhdf-fan", NULL,
 						 &acerhdf_cooling_ops);
-
 	if (IS_ERR(cl_dev))
-		return -EINVAL;
+		return PTR_ERR(cl_dev);
 
-	thz_dev = thermal_zone_device_register_with_trips("acerhdf", trips, ARRAY_SIZE(trips),
-							  NULL, &acerhdf_dev_ops,
-							  &acerhdf_zone_params, 0,
-							  (kernelmode) ? interval*1000 : 0);
+	thz_dev = thermal_zone_device_register_with_trips("acerhdf", trips,
+							 ARRAY_SIZE(trips), NULL,
+							 &acerhdf_dev_ops,
+							 &acerhdf_zone_params, 0,
+							 interval * 1000);
 	if (IS_ERR(thz_dev))
-		return -EINVAL;
+		return PTR_ERR(thz_dev);
 
 	if (kernelmode)
-		ret = thermal_zone_device_enable(thz_dev);
-	else
-		ret = thermal_zone_device_disable(thz_dev);
-	if (ret)
-		return ret;
+		return thermal_zone_device_enable(thz_dev);
 
-	return 0;
+	return thermal_zone_device_disable(thz_dev);
 }
 
 static void acerhdf_unregister_thermal(void)
 {
-	if (cl_dev) {
+	if (!IS_ERR_OR_NULL(cl_dev)) {
 		thermal_cooling_device_unregister(cl_dev);
 		cl_dev = NULL;
 	}
 
-	if (thz_dev) {
+	if (!IS_ERR_OR_NULL(thz_dev)) {
 		thermal_zone_device_unregister(thz_dev);
 		thz_dev = NULL;
 	}
@@ -748,24 +730,3 @@ MODULE_ALIAS("dmi:*:*Acer*:pnExtensa*5420*:");
 
 module_init(acerhdf_init);
 module_exit(acerhdf_exit);
-
-static int interval_set_uint(const char *val, const struct kernel_param *kp)
-{
-	int ret;
-
-	ret = param_set_uint(val, kp);
-	if (ret)
-		return ret;
-
-	acerhdf_check_param(thz_dev);
-
-	return 0;
-}
-
-static const struct kernel_param_ops interval_ops = {
-	.set = interval_set_uint,
-	.get = param_get_uint,
-};
-
-module_param_cb(interval, &interval_ops, &interval, 0000);
-MODULE_PARM_DESC(interval, "Polling interval of temperature check");
