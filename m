Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325014;
	b=qgGZjnAb2n9qkAyDJZ9X2ww+nj89KFrXXFzwFOtNH7jPATWf4A+YMalXXHW6S7WLWdTR
	 1C3Fml4X072rryq3AueIAudzHRTL5tD7qg1rPYnweCw7Nr51fXwECS/nx44z+Db397yZc
	 avQXkckfq48RgcjZGsa1ap9w/hWdCB7MdE4/vIwK7V9D14CAAb6VBc/D+aO8NqHo2WDY+
	 mq84DLUFYFS/UDXcWKQvFoUDwgh9TobEDqS6jO18VfTKGRGNt4PbBtMqqowMGAy+hKfHG
	 epcpwMueqBRJb/9BHdWiLbY1RT/aN2a0zTIUdl3fiyaF702+I8J5ixTm/FLrQkucURw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Received:Received:MIME-Version:Received:In-Reply-To:
	 References:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
	b=bQ4W0IfERdd9wgADX8t1lzydtAbekvdEbmn+KkRrygLfDcj1pMQ6L2h5nwI4Abg/pY9J
	 A+TnjfbPPnmRS7Y2p/tnX3J/l92Um9CJWkqkKJXe1rxKo4H5YXgbLMFNmodROZJE75jmT
	 6l/Xp9xpdP7klOWaqT8xnEDTjaSHVOfaiLT/mnyi1R3nxlLarAM5j9zaMF3fRwTMBVYTx
	 8nam2/QcvHEiyWqYGRWm8P33hCed24n5hu3vTuPu0tz0t7hMcfwt0ceAcIQWsiV3IJ/v7
	 XIeEITPSNex6Ifd19rdq0m6lhYlKhaivpMMEWCDiULk5NSnEIZT+Z4Wi+TRSZnXXGSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H/PDFufT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E7F60A260C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 19:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E7F60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/PDFufT
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da7d18f2fso232647d50.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 11:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325013; cv=none;
        d=google.com; s=arc-20260327;
        b=g98cYLFGHeegPjkhs2sxsc6GsM1djbpUecWyoDJWkebQBS1+kr0t9upV+r4tlwrMsn
         vDovLhSmaLxlMT3ObdBhKQnqQ5SpV8nadbnbdGxrvbWcWV4knl46ahxMAKuBuSMkONpU
         e+DWUCtRktdri/BamuVh+dWODt+CxN+hGharzLhwKXa+TNgwqL8NkkHLAuH7+2013rx9
         QmlgRZwWCGYIRXFC2CLhh28VqsKuspa37ULPjyfON+wRbRl9eYWBwlnyG66OzyK6XBMQ
         4L/O+mBi7S8P/NNmXNDBAT5wPRb44xCTh7WNm3Ph9oXydA+k+fETVRFqr8N5f0TPyQ0z
         H2aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        fh=iHC06hVhu/Y627NYs6TrGWqkWqrw9eJoJYhDRxgrzAM=;
        b=lXrK3xZ7q5mNu0c9HNDshEVV2IZYGDojQNg7nIgkVf4w/5HzXzUEB+GwO0PcgLH0Ze
         jyz2vdIDwl5d4IKnxIpUwMQFhWA98yuIKHODOSq1z+7dmEwWPFdRGt/XtiYUULR/Vwd/
         44voGeotTyQCywgNJtf/s3suicK/qnvtjS+eLvc4zHdxQIGt0FOR8XCmFAv7AcXSeP1r
         z38ZLv3/1aYvI9snexyuLfEa84TgUg3Rg5nHcfxQeumcWJeECJbRjPZbroE8uuncBGRW
         Ggs/hNIdROFS5XSX/W7ljudZstUHGx4xvFRieC6pwlItEhzZtiqo9LsbBsJTJgMskmex
         ofEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325013; x=1796929813; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        b=H/PDFufT1dhURyLEYArv61Gr1xSA5xfDm7eDRN/eGXeFwVGKR//eF1xXnl3MU3D0oG
         OiwJ0EdlikspFm18Gw38Bg2P4/nI5XNm9rfq6G0ngvddDR+RGNpi5AZxEs6CAlhESOfx
         AS+kbGoK9306ETqLIMLSZSf48dZ3nM3HfgphfDl+yeEhetnzOqGCTEVFabzle2IZLV2b
         dgFEBnSEf//Hflbv3PJiGDXAkBAN96wNALxAQwcAGhC6b6WXCFZoacazxfNaUXuU2q+s
         E7eCG/glenJNcPKzkQe7JTyLle6tDlsJsjNPRtCAcg0zUniaFUqgPUhk/h7d0s8o2aR7
         J2xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325013; x=1796929813;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        b=aEWl385xoryXddEdvFSxn96dyIIrwN2K8AfjDXRWiP3IDEXfOTvlH1LmuM0246unoL
         sfaGoXpG+l8QAq9t68gCDa6JS63Ej3WGq7DGx/QVYmYBa1anocRVjgNkEauf2U86dxMk
         7LhKkM3PAyZ+LXF5Xz6B7+nTM8SR/9HxleFHA/cnV449C3j+Qiq5Co0dBvB2h41gh3v0
         gPPOV3yXakZH2UuC/GlDNeZW1lHRPvTK0ooATdebDzJWdyEMa8WxtVjFHDFcc43U92BX
         EIGBXRKD1IO7IvXA53aWeqoQdT76qO+9dK8h5gCp9OV5fWq4iUr4eS2BfCmfrKTkGIv4
         g5Bg==
X-Forwarded-Encrypted: i=1; AL+hErFMIEdqxVR82bSFcaCobQPy8VSkXyi1KDaU+0VLcI46gEn/Oze68Fhg6bPODz98axM2wrlKy7HbnBSEI4X8ZzFw+zqj@vger.kernel.org
X-Gm-Message-State: APuU4Z8DiLYdetYQXBP/2GUPjHDxenuv8cQ8lMhkbJikDolDDTHjWfjS
	Tz7TD9qLOlyOHQeaB+ri1siwsNvOynaIo7koA75M+wdm3cpv2/yhs9leiC1stcxTYK+5f1Pn/O1
	CFzEySxdu++kighKL1KIPMnNMJ5AEuog=
X-Gm-Gg: AZFdTZdN6ynJTFeR/MHsMep9mcHn/MTWTmuxFsYCxaQOh84jnMYp20mwQvgchga8PD0
	YTKqdfX5wb9fC+3ss2rOI36s0bplx7Cm8f2lGjl1vum4zwxYwA/Gidfr70mpdrP76/HZjqTmKMI
	/6W/6e8iNmwVh4qNLDVKxsuqDxHlnogpwPKfLhw2ss6AA1MsP+89Ypzadx5DJFHjsns1j2uKELq
	KSs+L8WsctCMxy1UDkW65GoXGgmfnb7132q2CuWCt0Xs/6nQ99jee38nD1WrGNnqyfi/deVy0A/
	hP8l3E0/UUufcwzhBEhazqC7tTXzSMgU6hTNuWsUd/n9lQArHLakD++CSl/LnUDuWSligLdSMXn
	iPGmscX62RK02cEM1WDuqHlJMUYvKQ81CJs0gBfY0GxYP/8rgJ7zxFxd3Nki7QXfV9Q==
X-Received: by 2002:a05:690e:11ca:b0:67c:2350:f9f with SMTP id
 956f58d0204a3-67ecdfa56e4mr1474470d50.45.1796325012531; Thu, 03 Dec 2026
 11:10:12 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:10:11 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:09:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:08:53 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:08:36 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 3 Dec 2026 11:08:26 -0800
In-Reply-To: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
References: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
From: Lee Youngjoon <getfeus@gmail.com>
Date: Thu, 3 Dec 2026 11:10:11 -0800
X-Gm-Features: Aa3M54oiaATvQDoz29A7hI8avY5KyJ1ZJVzH27SLnSz7SxjmEAoWMnaYqIxKnuo
Message-ID: <CA+m4KrBPvmBFxqrER6+wBPXvfUqAjUVxOVQJ=TVgpVwVrgn21Q@mail.gmail.com>
Subject: [PATCH v4 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The EC IRQ thread dispatches both connector and USB events through a
blocking notifier. Waiting in the connector callback holds up the IRQ
thread that would deliver the USB event. The first USB event also
completes every port's wait, and those completions are never rearmed.

Schedule the existing two-second fallback on a freezable workqueue and
return from the notifier. Track each connector independently. A USB
update cancels only the matching fallback. A newer connector change
moves its deadline even if the older worker is already running.

Serialize mode updates and acknowledgments from the two paths. Stop
notifications and drain per-port work before unregistering UCSI.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 99 ++++++++++++---------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 22ffc13c4..3ed39c90e 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -8,9 +8,10 @@
 #include <drm/bridge/aux-bridge.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/bitops.h>
-#include <linux/completion.h>
 #include <linux/container_of.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/platform_data/huawei-gaokun-ec.h>
@@ -19,13 +20,15 @@
 #include <linux/usb/typec_altmode.h>
 #include <linux/usb/typec_dp.h>
 #include <linux/usb/typec_mux.h>
-#include <linux/workqueue_types.h>
+#include <linux/workqueue.h>

 #include "ucsi.h"

 #define EC_EVENT_UCSI	0x21
 #define EC_EVENT_USB	0x22

+#define USB_EVENT_TIMEOUT	(2 * HZ)
+
 #define GAOKUN_CCX_MASK		GENMASK(1, 0)
 #define GAOKUN_MUX_MASK		GENMASK(3, 2)

@@ -80,7 +83,9 @@ struct gaokun_ucsi_reg {
 } __packed;

 struct gaokun_ucsi_port {
-	struct completion usb_ack;
+	struct delayed_work usb_fallback;
+	unsigned long usb_fallback_deadline;
+	bool usb_fallback_pending;
 	spinlock_t lock; /* serializing port resource access */

 	struct gaokun_ucsi *ucsi;
@@ -105,6 +110,7 @@ struct gaokun_ucsi {
 	struct gaokun_ucsi_port *ports;
 	struct device *dev;
 	struct delayed_work work;
+	struct mutex usb_lock; /* serialize EC mode and PAN operations */
 	struct notifier_block nb;
 	u16 version;
 	u8 num_ports;
@@ -329,56 +335,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
 }

-static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
+static void gaokun_ucsi_usb_event(struct gaokun_ucsi *uec)
 {
+	struct gaokun_ucsi_port *port;
 	int num;

-	if (!uec->ucsi->connector) { /* slow to register */
-		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
+	guard(mutex)(&uec->usb_lock);
+	if (!READ_ONCE(uec->ucsi->connector))
 		return;
-	}

-	num = gaokun_ucsi_refresh(uec, expected);
-	if (!num && expected == GAOKUN_UCSI_ANY_PORT)
+	num = gaokun_ucsi_refresh(uec, GAOKUN_UCSI_ANY_PORT);
+	if (!num)
 		gaokun_ec_ucsi_write_pan_ack(uec->ec, 0);
-	else if (num > 0)
-		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
+	if (num <= 0)
+		return;
+
+	port = &uec->ports[num - 1];
+	gaokun_ucsi_handle_usb_mode(port);
+	port->usb_fallback_pending = false;
+	cancel_delayed_work(&port->usb_fallback);
 }

-/*
- * When inserting, 2 UCSI events(connector change) are followed by USB events.
- * If we received one USB event, that means USB events are not blocked, so we
- * can complelte for all ports, and we should signal all events.
- */
-static void gaokun_ucsi_complete_usb_ack(struct gaokun_ucsi *uec)
+static void gaokun_ucsi_usb_fallback(struct work_struct *work)
 {
-	struct gaokun_ucsi_port *port;
-	int idx = 0;
+	struct gaokun_ucsi_port *port =
+		container_of(to_delayed_work(work), struct gaokun_ucsi_port, usb_fallback);
+	struct gaokun_ucsi *uec = port->ucsi;
+	unsigned long now;

-	while (idx < uec->num_ports) {
-		port = &uec->ports[idx++];
-		if (!completion_done(&port->usb_ack))
-			complete_all(&port->usb_ack);
+	guard(mutex)(&uec->usb_lock);
+	if (!port->usb_fallback_pending || !READ_ONCE(uec->ucsi->connector))
+		return;
+
+	/* A newer connector notification may have moved the deadline. */
+	now = jiffies;
+	if (time_before(now, port->usb_fallback_deadline)) {
+		mod_delayed_work(system_freezable_wq, &port->usb_fallback,
+				 port->usb_fallback_deadline - now);
+		return;
 	}
+
+	port->usb_fallback_pending = false;
+	if (gaokun_ucsi_refresh(uec, port->idx) > 0)
+		gaokun_ucsi_handle_usb_mode(port);
 }

-/*
- * USB event is necessary for enabling altmode, the event should follow
- * UCSI event, if not after timeout(this notify may be disabled somehow),
- * then force to enable altmode.
- */
-static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
+static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec,
unsigned int num)
 {
 	struct gaokun_ucsi_port *port;

-	if (idx < 0 || idx >= uec->num_ports)
+	if (!num || num > uec->num_ports || !READ_ONCE(uec->ucsi->connector))
 		return;

-	port = &uec->ports[idx];
-	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
-		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
-		gaokun_ucsi_usb_notify_ind(uec, idx);
-	}
+	guard(mutex)(&uec->usb_lock);
+	port = &uec->ports[num - 1];
+	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
+	port->usb_fallback_pending = true;
+	mod_delayed_work(system_freezable_wq, &port->usb_fallback, USB_EVENT_TIMEOUT);
 }

 static int gaokun_ucsi_notify(struct notifier_block *nb,
@@ -390,8 +403,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -401,7 +413,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -436,7 +448,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -522,6 +534,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -547,10 +560,14 @@ static void gaokun_ucsi_remove(struct
auxiliary_device *adev)
 	int i;

 	disable_delayed_work_sync(&uec->work);
-	if (uec->registered) {
+	if (uec->registered)
 		gaokun_ec_unregister_notify(uec->ec, &uec->nb);
+
+	for (i = 0; i < uec->num_ports; i++)
+		disable_delayed_work_sync(&uec->ports[i].usb_fallback);
+
+	if (uec->registered)
 		ucsi_unregister(uec->ucsi);
-	}

 	for (i = 0; i < uec->num_ports; ++i)
 		typec_mux_put(uec->ports[i].typec_mux);
-- 
2.53.0
