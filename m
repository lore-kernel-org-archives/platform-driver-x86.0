Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532882;
	b=T34lqfXr0n4IHDwD0ZzeaO3J9Xuj+JGFxRR8RfAbp+SfjA3HEZ6ek9OpiKXw1QMn4iJX
	 csIwYE8ZJDeRa89k7Vc1SnIn7ug+3XqgvaFnlUVy3fowWoFOqgZNuidXzIfbfRxlZk+VF
	 e4zX1LmreDlT73OChdzA0w3GgJ75BYfAuk6cM/p9sqLRVyZMbnRAr7tmuX4wEJGuhLmQy
	 MxVgCTS0Oqs8WLX5ptPbipZBJwMrWIqqzDM6sMVyh7flTLuxGp1Otl+tMqtfqtHhiPQI/
	 xD45WLm2wUghvJD4yrJpMD4rSsqHlxaxsmaOnWDMxVQwo3beOmaEvjLT/UDFx+kjznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532882;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=SWFhNYXVUktPOj+fa/iF0ioaf2TLJ4PM6QPR/KyuEgw=;
	b=swUVvbcBnPvYzOqGZ+1goNJHKe5W/5c6HkJ0z/cKTMlbBFAhjZwDzYThg2BUEAX//gUp
	 8jv00kH8YJvRB9Pkyh8WPU0Nn0yiIB5DXP9vdL7x6fP0YzbeeTVn9lVgdnEeY9ozRvb5K
	 /LS7x2UB0y9rfoMAdfFQXNHxtoxdMsV+654uEXSWaV2PL0yFZS12KBYQSjpjwy6ZxB9wd
	 hzf6p+MwM8+wTjbCy2skoHKrcZFCY3eELPlRTk4RjoMp+14bEkUaq+oPJCQY4QV2wqEBB
	 V8woS8S4nkY2WfoLpqD4YntC+/bSnVYu65jOvUxIvseT3kKb8TAV/N8v22Rw709DUQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b="VvivkR2/";
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCD5606A682
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 08:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCD5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=VvivkR2/
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 2B0262FC019D;
	Tue, 29 Dec 2026 09:27:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798532879;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SWFhNYXVUktPOj+fa/iF0ioaf2TLJ4PM6QPR/KyuEgw=;
	b=VvivkR2/28QekJiNvkUsL5WEpAp9HMcpgbQv1HZWXMgIyPtE/+R9l0Qsh4RVbBgVmcht5Z
	kbsV2MJfpEUq36bDjol0sV15LpBWAHAWqjUYgKKfJqVAP0et+PFdxaE+M5+CN2XIQsZZC8
	Z59WfEyPNJrrVzXBj9vXSgHwYDSh1sY=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Tue, 29 Dec 2026 09:27:24 +0100
Subject: [PATCH v3 3/4] platform/x86/tuxedo: Minor non-functional
 improvements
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
Message-Id: <20261229-nb04-fix-uninit-v3-3-9ab3027b368a@tuxedocomputers.com>
References: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
In-Reply-To: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Aaron Erhardt <aer@tuxedocomputers.com>
X-Mailer: b4 0.16.0

No functional changes, just renaming some types and functions to be more
consistent with other kernel code. In particular, remove uneccessary *_t
suffixes, always use tux_* as prefix and use more concise variable names.

Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
 drivers/platform/x86/tuxedo/nb04/wmi_ab.c   | 222 ++++++++++++++--------------
 drivers/platform/x86/tuxedo/nb04/wmi_util.c |   8 +-
 drivers/platform/x86/tuxedo/nb04/wmi_util.h |  32 ++--
 3 files changed, 129 insertions(+), 133 deletions(-)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
index e7995781dffd..d0ec2f9c192c 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
@@ -22,11 +22,11 @@
 
 #include "wmi_util.h"
 
-static const struct wmi_device_id tuxedo_nb04_wmi_ab_device_ids[] = {
+static const struct wmi_device_id tux_nb04_wmi_ab_device_ids[] = {
 	{ .guid_string = "80C9BAA6-AC48-4538-9234-9F81A55E7C85" },
 	{ }
 };
-MODULE_DEVICE_TABLE(wmi, tuxedo_nb04_wmi_ab_device_ids);
+MODULE_DEVICE_TABLE(wmi, tux_nb04_wmi_ab_device_ids);
 
 enum {
 	LAMP_ARRAY_ATTRIBUTES_REPORT_ID		= 0x01,
@@ -37,7 +37,7 @@ enum {
 	LAMP_ARRAY_CONTROL_REPORT_ID		= 0x06,
 };
 
-static u8 tux_report_descriptor[327] = {
+static u8 tux_report_descriptor[] = {
 	0x05, 0x59,			// Usage Page (Lighting and Illumination)
 	0x09, 0x01,			// Usage (Lamp Array)
 	0xa1, 0x01,			// Collection (Application)
@@ -195,7 +195,7 @@ static u8 tux_report_descriptor[327] = {
 	0xc0				// End Collection
 };
 
-struct tux_kbl_map_entry_t {
+struct tux_kbl_map_entry {
 	u8 code;
 	struct {
 		u32 x;
@@ -204,7 +204,7 @@ struct tux_kbl_map_entry_t {
 	} pos;
 };
 
-static const struct tux_kbl_map_entry_t sirius_16_ansii_kbl_map[] = {
+static const struct tux_kbl_map_entry sirius_16_ansi_kbl_map[] = {
 	{ 0x29, {  25000,  53000, 5000 } },
 	{ 0x3a, {  41700,  53000, 5000 } },
 	{ 0x3b, {  58400,  53000, 5000 } },
@@ -309,7 +309,7 @@ static const struct tux_kbl_map_entry_t sirius_16_ansii_kbl_map[] = {
 	{ 0x58, { 344600, 130500, 6125 } },
 };
 
-static const struct tux_kbl_map_entry_t sirius_16_iso_kbl_map[] = {
+static const struct tux_kbl_map_entry sirius_16_iso_kbl_map[] = {
 	{ 0x29, {  25000,  53000, 5000 } },
 	{ 0x3a, {  41700,  53000, 5000 } },
 	{ 0x3b, {  58400,  53000, 5000 } },
@@ -415,16 +415,16 @@ static const struct tux_kbl_map_entry_t sirius_16_iso_kbl_map[] = {
 	{ 0x58, { 344600, 130500, 6125 } },
 };
 
-struct tux_driver_data_t {
+struct tux_wmi_drv_data {
 	struct hid_device *hdev;
 };
 
-struct tux_hdev_driver_data_t {
+struct tux_hid_drv_data {
 	u8 lamp_count;
-	const struct tux_kbl_map_entry_t *kbl_map;
-	struct mutex driver_lock; // Protects next_lamp_id and next_kbl_set_multiple_keys_in
+	const struct tux_kbl_map_entry *kbl_map;
+	struct mutex driver_lock; // Protects next_lamp_id and next_kbl_set_rgb_keys_in
 	u8 next_lamp_id;
-	union tux_wmi_xx_496in_80out_in_t next_kbl_set_multiple_keys_in;
+	union tux_wmi_xx_496in_80out_in next_kbl_set_rgb_keys_in;
 };
 
 static int tux_ll_start(struct hid_device *hdev)
@@ -451,7 +451,7 @@ static int tux_ll_parse(struct hid_device *hdev)
 				sizeof(tux_report_descriptor));
 }
 
-struct __packed lamp_array_attributes_report_t {
+struct __packed lamp_array_attributes_report {
 	const u8 report_id;
 	u16 lamp_count;
 	u32 bounding_box_width_in_micrometers;
@@ -462,11 +462,11 @@ struct __packed lamp_array_attributes_report_t {
 };
 
 static int handle_lamp_array_attributes_report(struct hid_device *hdev,
-					       struct lamp_array_attributes_report_t *rep)
+					       struct lamp_array_attributes_report *rep)
 {
-	struct tux_hdev_driver_data_t *driver_data = hdev->driver_data;
+	struct tux_hid_drv_data *drv_data = hdev->driver_data;
 
-	rep->lamp_count = driver_data->lamp_count;
+	rep->lamp_count = drv_data->lamp_count;
 
 	// Physical dimensions of the Sirius 16 keyboard
 	rep->bounding_box_width_in_micrometers = 368000;
@@ -483,25 +483,25 @@ static int handle_lamp_array_attributes_report(struct hid_device *hdev,
 	return sizeof(*rep);
 }
 
-struct __packed lamp_attributes_request_report_t {
+struct __packed lamp_attributes_request_report {
 	const u8 report_id;
 	u16 lamp_id;
 };
 
 static int handle_lamp_attributes_request_report(struct hid_device *hdev,
-						 struct lamp_attributes_request_report_t *rep)
+						 struct lamp_attributes_request_report *rep)
 {
-	struct tux_hdev_driver_data_t *driver_data = hdev->driver_data;
+	struct tux_hid_drv_data *drv_data = hdev->driver_data;
 
-	if (rep->lamp_id < driver_data->lamp_count)
-		driver_data->next_lamp_id = rep->lamp_id;
+	if (rep->lamp_id < drv_data->lamp_count)
+		drv_data->next_lamp_id = rep->lamp_id;
 	else
-		driver_data->next_lamp_id = 0;
+		drv_data->next_lamp_id = 0;
 
 	return sizeof(*rep);
 }
 
-struct __packed lamp_attributes_response_report_t {
+struct __packed lamp_attributes_response_report {
 	const u8 report_id;
 	u16 lamp_id;
 	u32 position_x_in_micrometers;
@@ -518,10 +518,10 @@ struct __packed lamp_attributes_response_report_t {
 };
 
 static int handle_lamp_attributes_response_report(struct hid_device *hdev,
-						  struct lamp_attributes_response_report_t *rep)
+						  struct lamp_attributes_response_report *rep)
 {
-	struct tux_hdev_driver_data_t *driver_data = hdev->driver_data;
-	u16 lamp_id = driver_data->next_lamp_id;
+	struct tux_hid_drv_data *drv_data = hdev->driver_data;
+	u16 lamp_id = drv_data->next_lamp_id;
 
 	rep->lamp_id = lamp_id;
 	// Some guessed value for latency microseconds
@@ -537,8 +537,8 @@ static int handle_lamp_attributes_response_report(struct hid_device *hdev,
 	rep->intensity_level_count = 0x1;
 	rep->is_programmable = 1;
 
-	if (driver_data->kbl_map[lamp_id].code <= 0xe8) {
-		rep->input_binding = driver_data->kbl_map[lamp_id].code;
+	if (drv_data->kbl_map[lamp_id].code <= 0xe8) {
+		rep->input_binding = drv_data->kbl_map[lamp_id].code;
 	} else {
 		/*
 		 * Everything bigger than 0xe8 is reserved/undefined, see
@@ -548,18 +548,18 @@ static int handle_lamp_attributes_response_report(struct hid_device *hdev,
 		 */
 		rep->input_binding = 0;
 	}
-	rep->position_x_in_micrometers = driver_data->kbl_map[lamp_id].pos.x;
-	rep->position_y_in_micrometers = driver_data->kbl_map[lamp_id].pos.y;
-	rep->position_z_in_micrometers = driver_data->kbl_map[lamp_id].pos.z;
+	rep->position_x_in_micrometers = drv_data->kbl_map[lamp_id].pos.x;
+	rep->position_y_in_micrometers = drv_data->kbl_map[lamp_id].pos.y;
+	rep->position_z_in_micrometers = drv_data->kbl_map[lamp_id].pos.z;
 
-	driver_data->next_lamp_id = (driver_data->next_lamp_id + 1) % driver_data->lamp_count;
+	drv_data->next_lamp_id = (drv_data->next_lamp_id + 1) % drv_data->lamp_count;
 
 	return sizeof(*rep);
 }
 
 #define LAMP_UPDATE_FLAGS_LAMP_UPDATE_COMPLETE	BIT(0)
 
-struct __packed lamp_rgbi_tuple_t {
+struct __packed lamp_rgbi_tuple {
 	u8 red;
 	u8 green;
 	u8 blue;
@@ -568,22 +568,22 @@ struct __packed lamp_rgbi_tuple_t {
 
 #define LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX	8
 
-struct __packed lamp_multi_update_report_t {
+struct __packed lamp_multi_update_report {
 	const u8 report_id;
 	u8 lamp_count;
 	u8 lamp_update_flags;
 	u16 lamp_id[LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX];
-	struct lamp_rgbi_tuple_t update_channels[LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX];
+	struct lamp_rgbi_tuple update_channels[LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX];
 };
 
 static int handle_lamp_multi_update_report(struct hid_device *hdev,
-					   struct lamp_multi_update_report_t *rep)
+					   struct lamp_multi_update_report *rep)
 {
-	struct tux_hdev_driver_data_t *driver_data = hdev->driver_data;
-	union tux_wmi_xx_496in_80out_in_t *next = &driver_data->next_kbl_set_multiple_keys_in;
-	struct tux_kbl_set_multiple_keys_in_rgb_config_t *rgb_configs_j;
+	struct tux_hid_drv_data *drv_data = hdev->driver_data;
+	union tux_wmi_xx_496in_80out_in *next = &drv_data->next_kbl_set_rgb_keys_in;
+	struct tux_kbl_set_rgb_keys_config *rgb_configs_j;
 	struct wmi_device *wdev = to_wmi_device(hdev->dev.parent);
-	union tux_wmi_xx_496in_80out_out_t out;
+	union tux_wmi_xx_496in_80out_out out;
 	u8 key_id, key_id_j, intensity_i, red_i, green_i, blue_i;
 	int ret;
 
@@ -594,7 +594,7 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
 	}
 
 	for (unsigned int i = 0; i < rep->lamp_count; ++i) {
-		if (rep->lamp_id[i] >= driver_data->lamp_count) {
+		if (rep->lamp_id[i] >= drv_data->lamp_count) {
 			hid_dbg(hdev, "Out of bounds lamp_id in lamp_multi_update_report. Skipping whole report!\n");
 			return sizeof(*rep);
 		}
@@ -607,14 +607,12 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
 		}
 	}
 
-	// Fill kbl_set_multiple_keys_in update buffer
+	// Fill kbl_set_rgb_keys_in update buffer
 	for (unsigned int i = 0; i < rep->lamp_count; ++i) {
-		key_id = driver_data->kbl_map[rep->lamp_id[i]].code;
+		key_id = drv_data->kbl_map[rep->lamp_id[i]].code;
 
-		for (unsigned int j = 0;
-		     j < TUX_KBL_SET_MULTIPLE_KEYS_LIGHTING_SETTINGS_COUNT_MAX;
-		     ++j) {
-			rgb_configs_j = &next->kbl_set_multiple_keys_in.rgb_configs[j];
+		for (unsigned int j = 0; j < TUX_KBL_SET_RGB_KEYS_COUNT_MAX; ++j) {
+			rgb_configs_j = &next->kbl_set_rgb_keys_in.rgb_configs[j];
 			key_id_j = rgb_configs_j->key_id;
 
 			// Search for existing or empty entry
@@ -622,7 +620,7 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
 				continue;
 
 			if (key_id_j == 0x00)
-				next->kbl_set_multiple_keys_in.rgb_configs_cnt =
+				next->kbl_set_rgb_keys_in.rgb_configs_cnt =
 					j + 1;
 			rgb_configs_j->key_id = key_id;
 			/*
@@ -649,7 +647,7 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
 	}
 
 	if (rep->lamp_update_flags & LAMP_UPDATE_FLAGS_LAMP_UPDATE_COMPLETE) {
-		ret = tux_wmi_xx_496in_80out(wdev, TUX_KBL_SET_MULTIPLE_KEYS,
+		ret = tux_wmi_xx_496in_80out(wdev, TUX_KBL_SET_RGB_KEYS,
 					     next, &out);
 		memset(next, 0, sizeof(*next));
 		if (ret)
@@ -659,22 +657,22 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
 	return sizeof(*rep);
 }
 
-struct __packed lamp_range_update_report_t {
+struct __packed lamp_range_update_report {
 	const u8 report_id;
 	u8 lamp_update_flags;
 	u16 lamp_id_start;
 	u16 lamp_id_end;
-	struct lamp_rgbi_tuple_t update_channel;
+	struct lamp_rgbi_tuple update_channel;
 };
 
 static int handle_lamp_range_update_report(struct hid_device *hdev,
-					   struct lamp_range_update_report_t *rep)
+					   struct lamp_range_update_report *rep)
 {
-	struct tux_hdev_driver_data_t *driver_data = hdev->driver_data;
-	struct lamp_multi_update_report_t lamp_multi_update_report = {
+	struct tux_hid_drv_data *drv_data = hdev->driver_data;
+	struct lamp_multi_update_report multi_report = {
 		.report_id = LAMP_MULTI_UPDATE_REPORT_ID,
 	};
-	struct lamp_rgbi_tuple_t *update_channels_j;
+	struct lamp_rgbi_tuple *update_channels_j;
 	int ret;
 
 	// Catch bad reports and fail silently according to "HID Usage Tables v1.7"
@@ -683,7 +681,7 @@ static int handle_lamp_range_update_report(struct hid_device *hdev,
 		return sizeof(*rep);
 	}
 
-	if (rep->lamp_id_end > driver_data->lamp_count - 1) {
+	if (rep->lamp_id_end > drv_data->lamp_count - 1) {
 		hid_dbg(hdev, "Out of bounds lamp_id_end in lamp_range_update_report. Skipping whole report!\n");
 		return sizeof(*rep);
 	}
@@ -696,40 +694,39 @@ static int handle_lamp_range_update_report(struct hid_device *hdev,
 	 */
 	for (unsigned int i = rep->lamp_id_start; i < rep->lamp_id_end + 1;
 	     i = i + LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX) {
-		lamp_multi_update_report.lamp_count =
+		multi_report.lamp_count =
 			min(rep->lamp_id_end + 1 - i,
 			    LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX);
-		lamp_multi_update_report.lamp_update_flags =
+		multi_report.lamp_update_flags =
 			i + LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX >=
 			rep->lamp_id_end + 1 ? rep->lamp_update_flags : 0;
 
-		for (unsigned int j = 0; j < lamp_multi_update_report.lamp_count; ++j) {
-			lamp_multi_update_report.lamp_id[j] = i + j;
-			update_channels_j =
-				&lamp_multi_update_report.update_channels[j];
+		for (unsigned int j = 0; j < multi_report.lamp_count; ++j) {
+			multi_report.lamp_id[j] = i + j;
+			update_channels_j = &multi_report.update_channels[j];
 			update_channels_j->red = rep->update_channel.red;
 			update_channels_j->green = rep->update_channel.green;
 			update_channels_j->blue = rep->update_channel.blue;
 			update_channels_j->intensity = rep->update_channel.intensity;
 		}
 
-		ret = handle_lamp_multi_update_report(hdev, &lamp_multi_update_report);
+		ret = handle_lamp_multi_update_report(hdev, &multi_report);
 		if (ret < 0)
 			return ret;
-		if (ret != sizeof(lamp_multi_update_report))
+		if (ret != sizeof(multi_report))
 			return -EIO;
 	}
 
 	return sizeof(*rep);
 }
 
-struct __packed lamp_array_control_report_t {
+struct __packed lamp_array_control_report {
 	const u8 report_id;
 	u8 autonomous_mode;
 };
 
 static int handle_lamp_array_control_report(struct hid_device *hdev __always_unused,
-					    struct lamp_array_control_report_t *rep)
+					    struct lamp_array_control_report *rep)
 {
 	/*
 	 * The keyboard's firmware doesn't have any built-in controls and the
@@ -746,56 +743,56 @@ static int handle_lamp_array_control_report(struct hid_device *hdev __always_unu
 static int tux_ll_raw_request(struct hid_device *hdev, u8 reportnum, u8 *buf,
 			      size_t len, unsigned char rtype, int reqtype)
 {
-	struct tux_hdev_driver_data_t *driver_data = hdev->driver_data;
+	struct tux_hid_drv_data *drv_data = hdev->driver_data;
 	int ret = -EINVAL;
 
 	if (rtype != HID_FEATURE_REPORT)
 		return -EINVAL;
 
-	guard(mutex)(&driver_data->driver_lock);
+	guard(mutex)(&drv_data->driver_lock);
 
 	switch (reqtype) {
 	case HID_REQ_GET_REPORT:
 		switch (reportnum) {
 		case LAMP_ARRAY_ATTRIBUTES_REPORT_ID:
-			if (len != sizeof(struct lamp_array_attributes_report_t))
+			if (len != sizeof(struct lamp_array_attributes_report))
 				return -EINVAL;
 			ret = handle_lamp_array_attributes_report(hdev,
-				(struct lamp_array_attributes_report_t *)buf);
+				(struct lamp_array_attributes_report *)buf);
 			break;
 		case LAMP_ATTRIBUTES_RESPONSE_REPORT_ID:
-			if (len != sizeof(struct lamp_attributes_response_report_t))
+			if (len != sizeof(struct lamp_attributes_response_report))
 				return -EINVAL;
 			ret = handle_lamp_attributes_response_report(hdev,
-				(struct lamp_attributes_response_report_t *)buf);
+				(struct lamp_attributes_response_report *)buf);
 			break;
 		}
 		break;
 	case HID_REQ_SET_REPORT:
 		switch (reportnum) {
 		case LAMP_ATTRIBUTES_REQUEST_REPORT_ID:
-			if (len != sizeof(struct lamp_attributes_request_report_t))
+			if (len != sizeof(struct lamp_attributes_request_report))
 				return -EINVAL;
 			ret = handle_lamp_attributes_request_report(hdev,
-				(struct lamp_attributes_request_report_t *)buf);
+				(struct lamp_attributes_request_report *)buf);
 			break;
 		case LAMP_MULTI_UPDATE_REPORT_ID:
-			if (len != sizeof(struct lamp_multi_update_report_t))
+			if (len != sizeof(struct lamp_multi_update_report))
 				return -EINVAL;
 			ret = handle_lamp_multi_update_report(hdev,
-				(struct lamp_multi_update_report_t *)buf);
+				(struct lamp_multi_update_report *)buf);
 			break;
 		case LAMP_RANGE_UPDATE_REPORT_ID:
-			if (len != sizeof(struct lamp_range_update_report_t))
+			if (len != sizeof(struct lamp_range_update_report))
 				return -EINVAL;
 			ret = handle_lamp_range_update_report(hdev,
-				(struct lamp_range_update_report_t *)buf);
+				(struct lamp_range_update_report *)buf);
 			break;
 		case LAMP_ARRAY_CONTROL_REPORT_ID:
-			if (len != sizeof(struct lamp_array_control_report_t))
+			if (len != sizeof(struct lamp_array_control_report))
 				return -EINVAL;
 			ret = handle_lamp_array_control_report(hdev,
-				(struct lamp_array_control_report_t *)buf);
+				(struct lamp_array_control_report *)buf);
 			break;
 		}
 		break;
@@ -809,27 +806,27 @@ static int tux_ll_raw_request(struct hid_device *hdev, u8 reportnum, u8 *buf,
 }
 
 static const struct hid_ll_driver tux_ll_driver = {
-	.start = &tux_ll_start,
-	.stop = &tux_ll_stop,
-	.open = &tux_ll_open,
-	.close = &tux_ll_close,
-	.parse = &tux_ll_parse,
-	.raw_request = &tux_ll_raw_request,
+	.start = tux_ll_start,
+	.stop = tux_ll_stop,
+	.open = tux_ll_open,
+	.close = tux_ll_close,
+	.parse = tux_ll_parse,
+	.raw_request = tux_ll_raw_request,
 };
 
 static int tux_hdev_init(struct wmi_device *wdev, struct hid_device *hdev)
 {
-	struct tux_hdev_driver_data_t *driver_data;
-	union tux_wmi_xx_8in_80out_out_t out;
-	union tux_wmi_xx_8in_80out_in_t in = {};
+	struct tux_hid_drv_data *drv_data;
+	union tux_wmi_xx_8in_80out_out out;
+	union tux_wmi_xx_8in_80out_in in = {};
 	u8 keyboard_type;
 	int ret;
 
-	driver_data = devm_kzalloc_obj(&wdev->dev, *driver_data);
-	if (!driver_data)
+	drv_data = devm_kzalloc_obj(&wdev->dev, *drv_data);
+	if (!drv_data)
 		return -ENOMEM;
 
-	ret = devm_mutex_init(&wdev->dev, &driver_data->driver_lock);
+	ret = devm_mutex_init(&wdev->dev, &drv_data->driver_lock);
 	if (ret)
 		return ret;
 
@@ -839,33 +836,32 @@ static int tux_hdev_init(struct wmi_device *wdev, struct hid_device *hdev)
 		return ret;
 
 	keyboard_type = out.get_device_status_out.keyboard_physical_layout;
-	if (keyboard_type == TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ANSII) {
-		driver_data->lamp_count = ARRAY_SIZE(sirius_16_ansii_kbl_map);
-		driver_data->kbl_map = sirius_16_ansii_kbl_map;
+	if (keyboard_type == TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ANSI) {
+		drv_data->lamp_count = ARRAY_SIZE(sirius_16_ansi_kbl_map);
+		drv_data->kbl_map = sirius_16_ansi_kbl_map;
 	} else if (keyboard_type == TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ISO) {
-		driver_data->lamp_count = ARRAY_SIZE(sirius_16_iso_kbl_map);
-		driver_data->kbl_map = sirius_16_iso_kbl_map;
+		drv_data->lamp_count = ARRAY_SIZE(sirius_16_iso_kbl_map);
+		drv_data->kbl_map = sirius_16_iso_kbl_map;
 	} else {
 		return -EINVAL;
 	}
-	driver_data->next_lamp_id = 0;
 
-	hdev->driver_data = driver_data;
+	hdev->driver_data = drv_data;
 
 	return 0;
 }
 
 static int tux_probe(struct wmi_device *wdev, const void *context __always_unused)
 {
-	struct tux_driver_data_t *driver_data;
+	struct tux_wmi_drv_data *drv_data;
 	struct hid_device *hdev;
 	int ret;
 
-	driver_data = devm_kzalloc_obj(&wdev->dev, *driver_data);
-	if (!driver_data)
+	drv_data = devm_kzalloc_obj(&wdev->dev, *drv_data);
+	if (!drv_data)
 		return -ENOMEM;
 
-	dev_set_drvdata(&wdev->dev, driver_data);
+	dev_set_drvdata(&wdev->dev, drv_data);
 
 	dev_dbg(&wdev->dev, "Adding TUXEDO NB04 Virtual LampArray device.\n");
 
@@ -873,7 +869,7 @@ static int tux_probe(struct wmi_device *wdev, const void *context __always_unuse
 	if (IS_ERR(hdev))
 		return PTR_ERR(hdev);
 
-	driver_data->hdev = hdev;
+	drv_data->hdev = hdev;
 
 	strscpy(hdev->name, "TUXEDO NB04 RGB Lighting", sizeof(hdev->name));
 
@@ -898,17 +894,17 @@ static int tux_probe(struct wmi_device *wdev, const void *context __always_unuse
 
 static void tux_remove(struct wmi_device *wdev)
 {
-	struct tux_driver_data_t *driver_data = dev_get_drvdata(&wdev->dev);
+	struct tux_wmi_drv_data *drv_data = dev_get_drvdata(&wdev->dev);
 
-	hid_destroy_device(driver_data->hdev);
+	hid_destroy_device(drv_data->hdev);
 }
 
-static struct wmi_driver tuxedo_nb04_wmi_tux_driver = {
+static struct wmi_driver tux_nb04_wmi_ab_driver = {
 	.driver = {
 		.name = "tuxedo_nb04_wmi_ab",
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 	},
-	.id_table = tuxedo_nb04_wmi_ab_device_ids,
+	.id_table = tux_nb04_wmi_ab_device_ids,
 	.probe = tux_probe,
 	.remove = tux_remove,
 	.no_singleton = true,
@@ -937,20 +933,20 @@ static const struct dmi_system_id tested_devices_dmi_table[] __initconst = {
 	{ }
 };
 
-static int __init tuxedo_nb04_wmi_tux_init(void)
+static int __init tux_nb04_wmi_ab_init(void)
 {
 	if (!dmi_check_system(tested_devices_dmi_table))
 		return -ENODEV;
 
-	return wmi_driver_register(&tuxedo_nb04_wmi_tux_driver);
+	return wmi_driver_register(&tux_nb04_wmi_ab_driver);
 }
-module_init(tuxedo_nb04_wmi_tux_init);
+module_init(tux_nb04_wmi_ab_init);
 
-static void __exit tuxedo_nb04_wmi_tux_exit(void)
+static void __exit tux_nb04_wmi_ab_exit(void)
 {
-	return wmi_driver_unregister(&tuxedo_nb04_wmi_tux_driver);
+	wmi_driver_unregister(&tux_nb04_wmi_ab_driver);
 }
-module_exit(tuxedo_nb04_wmi_tux_exit);
+module_exit(tux_nb04_wmi_ab_exit);
 
 MODULE_DESCRIPTION("Virtual HID LampArray interface for TUXEDO NB04 devices");
 MODULE_AUTHOR("Werner Sembach <wse@tuxedocomputers.com>");
diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_util.c b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
index e894690da1a8..79b404eb0d24 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_util.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
@@ -76,16 +76,16 @@ static int __wmi_method_buffer_out(struct wmi_device *wdev,
 
 int tux_wmi_xx_8in_80out(struct wmi_device *wdev,
 			 enum tux_wmi_xx_8in_80out_methods method,
-			 union tux_wmi_xx_8in_80out_in_t *in,
-			 union tux_wmi_xx_8in_80out_out_t *out)
+			 union tux_wmi_xx_8in_80out_in *in,
+			 union tux_wmi_xx_8in_80out_out *out)
 {
 	return __wmi_method_buffer_out(wdev, method, in->raw, 8, out->raw, 80);
 }
 
 int tux_wmi_xx_496in_80out(struct wmi_device *wdev,
 			   enum tux_wmi_xx_496in_80out_methods method,
-			   union tux_wmi_xx_496in_80out_in_t *in,
-			   union tux_wmi_xx_496in_80out_out_t *out)
+			   union tux_wmi_xx_496in_80out_in *in,
+			   union tux_wmi_xx_496in_80out_out *out)
 {
 	return __wmi_method_buffer_out(wdev, method, in->raw, 496, out->raw, 80);
 }
diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_util.h b/drivers/platform/x86/tuxedo/nb04/wmi_util.h
index c44093fd5093..41f51f100845 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_util.h
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_util.h
@@ -20,7 +20,7 @@
 #define TUX_GET_DEVICE_STATUS_KBL_TYPE_FOUR_ZONE	2
 #define TUX_GET_DEVICE_STATUS_KBL_TYPE_WHITE_ONLY	3
 
-#define TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ANSII	0
+#define TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ANSI	0
 #define TUX_GET_DEVICE_STATUS_KEYBOARD_LAYOUT_ISO	1
 
 #define TUX_GET_DEVICE_STATUS_COLOR_ID_RED		1
@@ -36,7 +36,9 @@
 #define TUX_GET_DEVICE_STATUS_APP_PAGES_KBL		BIT(2)
 #define TUX_GET_DEVICE_STATUS_APP_PAGES_HOTKEYS		BIT(3)
 
-union tux_wmi_xx_8in_80out_in_t {
+#define TUX_KBL_SET_RGB_KEYS_COUNT_MAX			120
+
+union tux_wmi_xx_8in_80out_in {
 	u8 raw[8];
 	struct __packed {
 		u8 device_type;
@@ -44,7 +46,7 @@ union tux_wmi_xx_8in_80out_in_t {
 	} get_device_status_in;
 };
 
-union tux_wmi_xx_8in_80out_out_t {
+union tux_wmi_xx_8in_80out_out {
 	u8 raw[80];
 	struct __packed {
 		u16 return_status;
@@ -69,41 +71,39 @@ enum tux_wmi_xx_8in_80out_methods {
 	TUX_GET_DEVICE_STATUS	= 2,
 };
 
-#define TUX_KBL_SET_MULTIPLE_KEYS_LIGHTING_SETTINGS_COUNT_MAX	120
-
-union tux_wmi_xx_496in_80out_in_t {
+union tux_wmi_xx_496in_80out_in {
 	u8 raw[496];
 	struct __packed {
 		u8 reserved[15];
 		u8 rgb_configs_cnt;
-		struct tux_kbl_set_multiple_keys_in_rgb_config_t {
+		struct tux_kbl_set_rgb_keys_config {
 			u8 key_id;
 			u8 red;
 			u8 green;
 			u8 blue;
-		} rgb_configs[TUX_KBL_SET_MULTIPLE_KEYS_LIGHTING_SETTINGS_COUNT_MAX];
-	}  kbl_set_multiple_keys_in;
+		} rgb_configs[TUX_KBL_SET_RGB_KEYS_COUNT_MAX];
+	}  kbl_set_rgb_keys_in;
 };
 
-union tux_wmi_xx_496in_80out_out_t {
+union tux_wmi_xx_496in_80out_out {
 	u8 raw[80];
 	struct __packed {
 		u8 return_value;
 		u8 reserved[79];
-	} kbl_set_multiple_keys_out;
+	} kbl_set_rgb_keys_out;
 };
 
 enum tux_wmi_xx_496in_80out_methods {
-	TUX_KBL_SET_MULTIPLE_KEYS	= 6,
+	TUX_KBL_SET_RGB_KEYS		= 6,
 };
 
 int tux_wmi_xx_8in_80out(struct wmi_device *wdev,
 			 enum tux_wmi_xx_8in_80out_methods method,
-			 union tux_wmi_xx_8in_80out_in_t *in,
-			 union tux_wmi_xx_8in_80out_out_t *out);
+			 union tux_wmi_xx_8in_80out_in *in,
+			 union tux_wmi_xx_8in_80out_out *out);
 int tux_wmi_xx_496in_80out(struct wmi_device *wdev,
 			   enum tux_wmi_xx_496in_80out_methods method,
-			   union tux_wmi_xx_496in_80out_in_t *in,
-			   union tux_wmi_xx_496in_80out_out_t *out);
+			   union tux_wmi_xx_496in_80out_in *in,
+			   union tux_wmi_xx_496in_80out_out *out);
 
 #endif

-- 
2.43.0

