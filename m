Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532882;
	b=5ksJVggixuLBwK3vgqJTgAxTyleq2zmWOg74yRWivF2wzhi58X0MjLKlX/GtbU5Y2sjc
	 wcuwfPBB1xhO0DjrFSeNmiZlHqAS75FoU1UnpFHlWnrzNicD39irMvtwV8Wdhe/NuMT55
	 fp5T66Xg6Pw58Dyx1iyiIi+xdYySxje2t1mrl+dug5SLICp5hK1I4QHDzSW7Pop69ovbi
	 IMTqTPNr5lVXmQUCX7NgyoEVjnhcVqCh6CR7AwQf7gMFImlZZnge7C8qGQonFnGxRFa3J
	 +AW+MahTIOgTiZty1CGNmzdwJxDqQCjuSNRXYIms7N0UT7AzA1cnRBjaS8yb9Sng3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532882;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=enTgG2vb/888LMUARInYUQlxSNoOh+aJ2VcP3Ngl5bw=;
	b=gL31RGZcWMcUDbPwCP1chDcNqViPUS2rOlC+taSWpU1+XSwlrgaTTrYLLMhAF7dqmal8
	 LeDlEpxs30c9+V4eKLk6HmhxGr4Jks/LV+EZt4/amuJSUUo9rcxErDvzgekbu2gAH4qNw
	 8bxqCZIyOxPwRAD+rDdFuFhv6kxKw/LvtWneQY3mANw2VqUOnjn4vIOYjaFIqT7+3+i73
	 tRQEy++6c6AG8+UyKd/UPaYze9+MNl18LLWNjfIB6cp/eSHdquVLJ4YsNltbhI/UjnoN0
	 940jLEHtJh6uUfuJqdILtQvxwbft7c/TclUwIc/iqvZdyfu6AnIKcvTr+rsB9KDPdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=m39Iu3+H;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B90F606A330
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 08:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B90F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=m39Iu3+H
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 736C72FC0061;
	Tue, 29 Dec 2026 09:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798532878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=enTgG2vb/888LMUARInYUQlxSNoOh+aJ2VcP3Ngl5bw=;
	b=m39Iu3+H+fqEFBrF9hlTY78HUWI+V1/6lC098GIWxScB5b7ebQbq7b5/T6fe79AvclFavc
	TNWKbtqifLdvuY1LKe53HhXU4YTPzyEECu5rbzqVtbdeJDpT0JGPtYTyNAH3VgfZBQNcgp
	IU6YwMgs3VGgfOkBz5DIBcN8VnJbUQo=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Tue, 29 Dec 2026 09:27:22 +0100
Subject: [PATCH v3 1/4] platform/x86/tuxedo: Fix null-pointer dereference
 of driver_data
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
Message-Id: <20261229-nb04-fix-uninit-v3-1-9ab3027b368a@tuxedocomputers.com>
References: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
In-Reply-To: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Aaron Erhardt <aer@tuxedocomputers.com>, 
 sashiko-bot <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

The methods of tux_ll_driver are not guaranteed to be called in a
certain order, yet tux_ll_raw_request() expects driver_data to be a
valid pointer set by tux_ll_start(). However, if tux_ll_raw_request()
runs before that (e.g. through a BPF program calling
hid_bpf_hw_request()), it dereferences a null-pointer.

Initialize driver_data before calling hid_add_device() to make sure all
accesses to driver_data are valid. Also, bind driver_data to the
lifetime of the wmi_device.

Also, initialize the input buffer in tux_hdev_init() to avoid sending
garbadge to the wmi device.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-979183af-c96d-4ed8-93e7-1bdf898653b7
Fixes: cfd84b3f419b ("platform/x86/tuxedo: Add virtual LampArray for TUXEDO NB04 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
 drivers/platform/x86/tuxedo/nb04/wmi_ab.c | 99 ++++++++++++++++---------------
 1 file changed, 52 insertions(+), 47 deletions(-)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
index 969198f43f30..2075df204422 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
@@ -426,37 +426,7 @@ struct tux_hdev_driver_data_t {
 
 static int tux_ll_start(struct hid_device *hdev)
 {
-	struct wmi_device *wdev = to_wmi_device(hdev->dev.parent);
-	struct tux_hdev_driver_data_t *driver_data;
-	union tux_wmi_xx_8in_80out_out_t out;
-	union tux_wmi_xx_8in_80out_in_t in;
-	u8 keyboard_type;
-	int ret;
-
-	driver_data = devm_kzalloc_obj(&hdev->dev, *driver_data);
-	if (!driver_data)
-		return -ENOMEM;
-
-	in.get_device_status_in.device_type = TUX_GET_DEVICE_STATUS_DEVICE_ID_KEYBOARD;
-	ret = tux_wmi_xx_8in_80out(wdev, TUX_GET_DEVICE_STATUS, &in, &out);
-	if (ret)
-		return ret;
-
-	keyboard_type = out.get_device_status_out.keyboard_physical_layout;
-	if (keyboard_type == TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ANSII) {
-		driver_data->lamp_count = ARRAY_SIZE(sirius_16_ansii_kbl_map);
-		driver_data->kbl_map = sirius_16_ansii_kbl_map;
-	} else if (keyboard_type == TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ISO) {
-		driver_data->lamp_count = ARRAY_SIZE(sirius_16_iso_kbl_map);
-		driver_data->kbl_map = sirius_16_iso_kbl_map;
-	} else {
-		return -EINVAL;
-	}
-	driver_data->next_lamp_id = 0;
-
-	hdev->driver_data = driver_data;
-
-	return ret;
+	return 0;
 }
 
 static void tux_ll_stop(struct hid_device *hdev __always_unused)
@@ -841,18 +811,59 @@ static const struct hid_ll_driver tux_ll_driver = {
 	.raw_request = &tux_ll_raw_request,
 };
 
-static int tux_virt_lamparray_add_device(struct wmi_device *wdev,
-					 struct hid_device **hdev_out)
+static int tux_hdev_init(struct wmi_device *wdev, struct hid_device *hdev)
+{
+	struct tux_hdev_driver_data_t *driver_data;
+	union tux_wmi_xx_8in_80out_out_t out;
+	union tux_wmi_xx_8in_80out_in_t in = {};
+	u8 keyboard_type;
+	int ret;
+
+	driver_data = devm_kzalloc_obj(&wdev->dev, *driver_data);
+	if (!driver_data)
+		return -ENOMEM;
+
+	in.get_device_status_in.device_type = TUX_GET_DEVICE_STATUS_DEVICE_ID_KEYBOARD;
+	ret = tux_wmi_xx_8in_80out(wdev, TUX_GET_DEVICE_STATUS, &in, &out);
+	if (ret)
+		return ret;
+
+	keyboard_type = out.get_device_status_out.keyboard_physical_layout;
+	if (keyboard_type == TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ANSII) {
+		driver_data->lamp_count = ARRAY_SIZE(sirius_16_ansii_kbl_map);
+		driver_data->kbl_map = sirius_16_ansii_kbl_map;
+	} else if (keyboard_type == TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ISO) {
+		driver_data->lamp_count = ARRAY_SIZE(sirius_16_iso_kbl_map);
+		driver_data->kbl_map = sirius_16_iso_kbl_map;
+	} else {
+		return -EINVAL;
+	}
+	driver_data->next_lamp_id = 0;
+
+	hdev->driver_data = driver_data;
+
+	return 0;
+}
+
+static int tux_probe(struct wmi_device *wdev, const void *context __always_unused)
 {
+	struct tux_driver_data_t *driver_data;
 	struct hid_device *hdev;
 	int ret;
 
+	driver_data = devm_kzalloc_obj(&wdev->dev, *driver_data);
+	if (!driver_data)
+		return -ENOMEM;
+
+	dev_set_drvdata(&wdev->dev, driver_data);
+
 	dev_dbg(&wdev->dev, "Adding TUXEDO NB04 Virtual LampArray device.\n");
 
 	hdev = hid_allocate_device();
 	if (IS_ERR(hdev))
 		return PTR_ERR(hdev);
-	*hdev_out = hdev;
+
+	driver_data->hdev = hdev;
 
 	strscpy(hdev->name, "TUXEDO NB04 RGB Lighting", sizeof(hdev->name));
 
@@ -862,23 +873,17 @@ static int tux_virt_lamparray_add_device(struct wmi_device *wdev,
 	hdev->product = 0x0400;
 	hdev->dev.parent = &wdev->dev;
 
+	ret = tux_hdev_init(wdev, hdev);
+	if (ret) {
+		hid_destroy_device(hdev);
+		return ret;
+	}
+
 	ret = hid_add_device(hdev);
 	if (ret)
 		hid_destroy_device(hdev);
-	return ret;
-}
 
-static int tux_probe(struct wmi_device *wdev, const void *context __always_unused)
-{
-	struct tux_driver_data_t *driver_data;
-
-	driver_data = devm_kzalloc_obj(&wdev->dev, *driver_data);
-	if (!driver_data)
-		return -ENOMEM;
-
-	dev_set_drvdata(&wdev->dev, driver_data);
-
-	return tux_virt_lamparray_add_device(wdev, &driver_data->hdev);
+	return ret;
 }
 
 static void tux_remove(struct wmi_device *wdev)

-- 
2.43.0

