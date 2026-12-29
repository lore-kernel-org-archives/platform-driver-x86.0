Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532882;
	b=UGNk5NMaf9q5Mf6c8I6o9nmAOIsGswh5FQWtT7JJlAwzcyBsdeybmDWtoqr6l8/KgkqO
	 IyzHmoVlCcKBtyvRMlqPIYYdIgd6MjyE/f3ffHzF3CFZYWN/NYB638F66wMTd8RSLWel+
	 Cx9U1hFOhxBn58066CzNnHyjqFeNrZBVEBt5appIt9rrgVG0p4XzdETaBVK/Gg3p+IeNo
	 Em8tPjmVsTG5NH+aBUXjIn0fTn4ShRVUSP65EHtwXGuXbC31dcTHoqwMHdxuadHDgwSYC
	 3v0BuqkP0c7x9Ll28UOPN3fYj1nuHyyamBf9JK1h4YV3inKeziz0P/2XgKxdnT6cVdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532882;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=X/gUDiR40XdivGN9NB6m/OLpkCBpB0/diap4rHkBJHU=;
	b=f2zIl2EElPFZ0B7hqipITCxVxepnpuva4nP0q7e3nHMEWgzyrb2hLbkYC9pp76HrEOEC
	 Cu1DzE37fKVyvNsQ9hvdACBw8UOuGwEVDfqipSBv+v1jBBInFV7vNCL8gk77VcQ7nuMi0
	 hSJWsfA+jG0S1ZHoUmCzCmNuehXs/wxNgDLzTp5lhU4w9HDg6VSXlrLuc8LMdRijxHSu4
	 YanH8SjxvLmFx+f90ooI+HhOTNf3FQw+TYwS9AR9/2/JYqyXYiO9NlJMmoFPsDaSq9JnK
	 nu+C8B19g6dIa3sHKW2IZGEdHEm1llcwz5aK24RAptcbL8kkJS+HNKz5CAY8E45oMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=hnVFrTqN;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7E4606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 08:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=hnVFrTqN
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id E40962FC019C;
	Tue, 29 Dec 2026 09:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798532879;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X/gUDiR40XdivGN9NB6m/OLpkCBpB0/diap4rHkBJHU=;
	b=hnVFrTqNwygK0lJhClrd/m+5qO+sVrtZVGSZ4RXYlBq2QJ2n2T6Ca3kURk63YyzBwZLojI
	v1zvOvo9b9S/hF4HAdr3EgO/awTY1n6/mg5wZW6vHiigGPRBSYF8J5DGpCYFqpsjZWdm57
	ynBOAYYksbHhCboKu9A6LwRe0S3kxaw=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Tue, 29 Dec 2026 09:27:23 +0100
Subject: [PATCH v3 2/4] platform/x86/tuxedo: Add locking around raw_request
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
Message-Id: <20261229-nb04-fix-uninit-v3-2-9ab3027b368a@tuxedocomputers.com>
References: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
In-Reply-To: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Aaron Erhardt <aer@tuxedocomputers.com>, 
 sashiko-bot <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

Calls to hid_hw_raw_request() are not serialized by the HID core, so a
hid_ll_driver has to serialize requests itself. Multiple calls to
tux_ll_raw_request() might race around modifying the
next_kbl_set_multiple_keys_in buffer in
handle_lamp_multi_update_report() or next_lamp_id
handle_lamp_attributes_re[quest|sponse]_report().

Add locking in tux_ll_raw_request to prevent any data races.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-8255806f-02ef-467d-8998-6a2f638dcf00
Fixes: cfd84b3f419b ("platform/x86/tuxedo: Add virtual LampArray for TUXEDO NB04 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
 drivers/platform/x86/tuxedo/nb04/wmi_ab.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
index 2075df204422..e7995781dffd 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
@@ -12,10 +12,12 @@
  * Copyright (C) 2026 Aaron Erhardt <aer@tuxedocomputers.com>
  */
 
+#include <linux/cleanup.h>
 #include <linux/dmi.h>
 #include <linux/hid.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/wmi.h>
 
 #include "wmi_util.h"
@@ -420,6 +422,7 @@ struct tux_driver_data_t {
 struct tux_hdev_driver_data_t {
 	u8 lamp_count;
 	const struct tux_kbl_map_entry_t *kbl_map;
+	struct mutex driver_lock; // Protects next_lamp_id and next_kbl_set_multiple_keys_in
 	u8 next_lamp_id;
 	union tux_wmi_xx_496in_80out_in_t next_kbl_set_multiple_keys_in;
 };
@@ -743,11 +746,14 @@ static int handle_lamp_array_control_report(struct hid_device *hdev __always_unu
 static int tux_ll_raw_request(struct hid_device *hdev, u8 reportnum, u8 *buf,
 			      size_t len, unsigned char rtype, int reqtype)
 {
+	struct tux_hdev_driver_data_t *driver_data = hdev->driver_data;
 	int ret = -EINVAL;
 
 	if (rtype != HID_FEATURE_REPORT)
 		return -EINVAL;
 
+	guard(mutex)(&driver_data->driver_lock);
+
 	switch (reqtype) {
 	case HID_REQ_GET_REPORT:
 		switch (reportnum) {
@@ -823,6 +829,10 @@ static int tux_hdev_init(struct wmi_device *wdev, struct hid_device *hdev)
 	if (!driver_data)
 		return -ENOMEM;
 
+	ret = devm_mutex_init(&wdev->dev, &driver_data->driver_lock);
+	if (ret)
+		return ret;
+
 	in.get_device_status_in.device_type = TUX_GET_DEVICE_STATUS_DEVICE_ID_KEYBOARD;
 	ret = tux_wmi_xx_8in_80out(wdev, TUX_GET_DEVICE_STATUS, &in, &out);
 	if (ret)

-- 
2.43.0

