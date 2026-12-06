Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596541;
	b=mNWbA7isZQJosvrHTI98pTsyiYmFAFB2O9WpZBlyuXRiLsc802wrXwsJlfErFhaLwhii
	 W9ZRAwXLPggN2C1wFsTYGU1A3pYe4HsczG3SA8BVhvkjZ7SBrFYW7ZfZhZ3sMnZm7eM5S
	 dZA0OecnEEDqVB77hcNExvtiKE4DutmXkFhjHV4gW9lg3KIVu5OeBKVNrirCsH8dcreQs
	 okvoe0n6xGKk6+wUUXuVAW2zHqSRKzjGHN1Fzid/FvnayTseewaoG2O1KhkR9QxATRZ9v
	 XjLgpjqtl/DCPXJwzP+I4cJdRgz1hZK4jwCJg4/ODpUuJ4odJbtGrWBkECZuREhmJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=y+o3Zhj7hzuqlWL1JdKRDnu/qLWoWAlET1VRhzABxSs=;
	b=H0m/C7vl7wfmdVMqUVJ5meKgA0arNbP71pKMOhFoidDHMIm90oCseb13IcEkmAuVFSw8
	 LapmUFPcyReUlyyO0kAa/LQON28PQEVRkRZmCPxigh2y+d+vwKlmA8lf5MY3WayhS6WgJ
	 HUMRsmUjRtvOtWEGTOFKT+e/Z8tHR+qlTfbRev9WeC2653lhdtEuS6xhkNV1Jnc9zq3VA
	 GHKPjsVypqwtEZ9xOyqnWoDaap6nACjF/5xtF5k03LfnbBGSijWQNfIyLKL/YuNPiYArt
	 yDhVMW/R1+hhhxVVFJPPoTHwKkFpM7nddzH+mR1k+o4BQX3CDkbJ6vT5sjMrDEZpoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyFYQyna;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90FD606A322
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 22:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyFYQyna
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3265265c88.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 14:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596540; x=1797201340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+o3Zhj7hzuqlWL1JdKRDnu/qLWoWAlET1VRhzABxSs=;
        b=XyFYQynaqsrpzlheot4cjRX2k1runywGLZNh0ZRyNvGUVGnWIXBWGUbUgKWMLte299
         PSjkymalek0j9GS2boejS5AdGmHBa1FjyP3+aGbSK5SiDR0BZs6p2rS+LVy+75LZodAR
         KVu3kMCeIywsI6YksFnm2HyAKSRhL4Q0XnPiVCKiHbgdwYzbNNPKsr0kgCGsGVkPNQA7
         hursh7QxqBtSRt/v+aW26YLSnOv2VSaOsec8TPKdQwVa32FXwlEjbHH296U4Kd0HHn/4
         q+wm9lvQA2ejn+haByfMiR6GkY0nmJ5YD2uz781iqhbKi1vUMvrNmfPMQZOGRol7uxXV
         ySDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596540; x=1797201340;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+o3Zhj7hzuqlWL1JdKRDnu/qLWoWAlET1VRhzABxSs=;
        b=QukqBBb4++rGnreW8hrMzkXc0KgXjuiRilazeQdrqSjsujy81DqeQTrbNHOVW7zemt
         4uRbaZe2dZDqrvbYgeVWU1lTwcVPnGdZ6aREn+AkTTaxrhH1V3pBwLNhwPXT2kQ0HlZL
         aSGgji2StFRCPiFRBDRlF80JOWDCKck847+ZnkqgJhvGi/DdZwCaXstrI/8qq8K0VuWC
         U0WyYwLmiPnIHAJXu34OKgwu+LTjNjAml+aBfKCJhlZy9PYcxb2LKS662orZuoxHW9EC
         U8D0zoKmmCpvAvz4pDrYRXjWgvujgS410NMpDyHA+hv7Wa9ttqxtodXhxaoWUUSiNuf8
         hNfA==
X-Forwarded-Encrypted: i=1; AL+hErGRjSd8UfVwfAOCia3adF5Eg72hl5YYILlqLpuRecf4NHIxegcNwz7OkiV7NJiBcs24UsOObRPUUZ8UGTympbOSvoBQ@vger.kernel.org
X-Gm-Message-State: APuU4Z88WTSlyAlM7YFHwfL2q2tFYjywcnkeK6381kYFz9+fbUdybf0h
	iM5MCQc9QzMEiVs1mBfocqYLMRk7IfCM62EfTsmgzZRELHufT8EE+Mak
X-Gm-Gg: AZFdTZfFQezrsw/Y5H3tLZy/h1DzgmQzK50Abzb2E6yUzxsj8+TQHrmkJVGpqx28mQ8
	GycUaHHmMIFCVc29xY1DlqnZ88WxyfhSU9wkDVAQ1zAtwf7kv7PizgAYT2rlSDd5lM9LY0KaoJd
	GpRFacIlMl/xXUj0aTgUI22PTc14IMjDmmHKVuYdSue50KBvoYyJ3O7LJCVk4q4OY+QqcDDzdSN
	VaUh/zHPKlDWwtoMwlcSr7quQljLNF4atBMPaoDdofUv8zFfPbUraAy7kPg0QhH5zSVu64Xw1Wa
	q8ZYYnnaBnTwoFyPJjOdcfgJuGZ7XLPVHf+X7NxNKPSyl/KAwFb7V3fYzYruquzAGMbC8DzAMUb
	igRsCit/qNtyG9fizAG+F1FxsZNVrLH4tJuvEhoIsVYIJPObbF6uAyaAkUDzJtSkAUt6/4dh1ai
	56kfMuSg3dU4boP1XCacxC5R/SVlYwWRXbjMBHTo74/LScrBoUo9qVEAqXBRn3Kcs5QLXP8GBB3
	vMu0TmYa2lDWiB3NnPxtUcSjX6FEbCobBJcZQ5QNEvlYiKuah9S0TD7Tm7J05XHElta6BjL9Pod
	BR8hydso2fHs4/YdjFV+3AL/XSVwlH6ncd5RhbV4g17F4c9n9gkm5c/oO8dJpQ02rM3a1D/hMM7
	r6p2FuJcr
X-Received: by 2002:a05:701b:270f:b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1b5d71055f0mr8084215c88.8.1796596539679;
        Sun, 06 Dec 2026 14:35:39 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm30148454c88.5.2026.12.06.14.35.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:39 -0800 (PST)
Message-ID: <21917de9-b641-43ba-aa49-5bb0e66d0792@gmail.com>
Date: Sun, 6 Dec 2026 14:35:38 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v5 2/4] platform/x86: bitland-mifs-wmi: Describe optional
 controls with feature flags
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Language: en-US
In-Reply-To: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I need to hide the GPU mode, RGB keyboard mode and fan-boost controls
on HPT. Use a separate feature bit for each control so models can
expose the controls they support. I enabled all three bits for the
existing models to keep their attributes and permissions unchanged.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 43 ++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 417574b39bb66119678c2eb322bc19bd0dff0878..a0665b6b224725f9400b7c2847f33dcf564b78da 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -102,9 +102,20 @@ struct bitland_hwmon_config {
 
 static const struct bitland_hwmon_config default_hwmon_config;
 
+enum bitland_feature {
+	BITLAND_FEATURE_GPU_MODE = BIT(0),
+	BITLAND_FEATURE_RGB_MODE = BIT(1),
+	BITLAND_FEATURE_FAN_BOOST = BIT(2),
+};
+
+#define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
+				  BITLAND_FEATURE_RGB_MODE | \
+				  BITLAND_FEATURE_FAN_BOOST)
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	u32 supported_features;
 	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
@@ -121,6 +132,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
 static const struct bitland_mifs_quirks default_quirks = {
 	.profile_entries = default_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 };
 
 static const struct bitland_profile_entry tm2107_profile_entries[] = {
@@ -132,6 +144,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2107_quirks = {
 	.profile_entries = tm2107_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.return_code_at_end = true,
 	.skip_ac_type_check = true,
 };
@@ -145,6 +158,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2135_quirks = {
 	.profile_entries = tm2135_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -161,6 +175,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2309_quirks = {
 	.profile_entries = tm2309_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -175,6 +190,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2424_quirks = {
 	.profile_entries = tm2424_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -876,7 +892,32 @@ static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(laptop);
+
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int n)
+{
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
+	u32 features = data->quirks->supported_features;
+
+	if (attr == &dev_attr_gpu_mode.attr && !(features & BITLAND_FEATURE_GPU_MODE))
+		return 0;
+	if (attr == &dev_attr_kb_mode.attr && !(features & BITLAND_FEATURE_RGB_MODE))
+		return 0;
+	if (attr == &dev_attr_fan_boost.attr && !(features & BITLAND_FEATURE_FAN_BOOST))
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group laptop_group = {
+	.attrs_const = laptop_attrs,
+	.is_visible_const = laptop_attr_is_visible,
+};
+
+static const struct attribute_group *laptop_groups[] = {
+	&laptop_group,
+	NULL
+};
 
 static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
