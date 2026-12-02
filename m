Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184257;
	b=Y/7eCp+DtuTvsKvo242nWeAGmqYfeeBWRCg0fnZ5rS5t2/kLcFTzPUjqUU6FYKlE8Vai
	 FRV1u3DRxu/fHr2O/1BSkXOm6m/PjdKWPCUAsjLCoATOWj4OEo5URSASeCv8t9mc+pM8c
	 7XeeHx74je7Bt0CiwSLGp210PLFBVmk0DrmQNGpOMGsATGrm8q9MjtyjAySaULBrwQ/B5
	 L90AjyoU/4oEOpLAnc/h2NMytv61ZRKWKnpI4JaHrI7pWv2gg7HW3sTUx3xnTDUAY/+VN
	 sYt5QDcZpsQ2Xgm35NeGGFTs075KlEHeVD8c5eC9Hc2DWFfdlxWGcM9uGKpI0cBZlKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RITX6UPw5PaEE2A3QH0QirzK1M8GZNaPrW1OsW6ekUo=;
	b=iJNgJFVOn3fYk+HGQQCIFyqn4zM0SSLUF9sWEn2PV268s+tS97Xk/jzwU85IHdchlVs0
	 p04VNvwMxyqoDtrJEBAzPr9r7GGR5Q2GTULtDbIjn9RFQLutTXQip3i3iOS6nGgVSVcSb
	 joOBWYDkfZNIy83L2uvNv4GPcZlF1OEP0/esjh0+AA1GKC/y2+ne9062ONE7nmTr6Vrnq
	 ZujMfPxPjajikrmhuyMR6tDsFjuL+QE4gKX5mh/NL2KsNiHDAQCmsftqlCUBBRTGAzvRB
	 YZkS70A17yPNDZKNvHJw4K3GK8u1vFBbYetdXyAyv8u+0x70pzDtUtyiybNQaazj7ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UP7zN+C0;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB3C606A331
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 04:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB3C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UP7zN+C0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so7122834eec.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 20:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184256; x=1796789056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RITX6UPw5PaEE2A3QH0QirzK1M8GZNaPrW1OsW6ekUo=;
        b=UP7zN+C0QlcEuix+Dcrs2QdNH3nzxV6ZpvlVHw/EB+RCoOz2X/pKnrlq8jhLBzYIGE
         E1WH2MTvmIzcRkq4pc7givCXzGmWX4VkzRuP9Ax12X+mlB6oMQZqO+HZJ1JwD7tZVQTp
         BCk7FJmTfPqqjbAKNxKJbxwcoOR8oVd7xEvmGfDn3QXc1IZWwWYfNS++D/2jjxASMS8o
         /mlyIh6a6zyD2b543vCAUskiYja0OmfekIQTml8velOwYbzvKWyVY1GsfoZTc57basdp
         CfGLhWq5nWGSUcFT55DSkG6COgdGqcp8g0NTGPbQIhvvCUfq7bA9Enir0RakQ+ln3f1j
         BCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184256; x=1796789056;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RITX6UPw5PaEE2A3QH0QirzK1M8GZNaPrW1OsW6ekUo=;
        b=JLCsAkutZDljaF4sjZ+6HWinJw1NCen7xhO2S4Y9PHELadNkYqM5XhiCYqP2guF7JY
         F5QyQN5bPY0NN6D3KUcUx9nt+vlILtSshp/RlmP5UjNb8CjoICGNwJAVppl8BPE8e55o
         10iAkCJYBTyjK254A35tHQeKRzxSLrKp02yCwhMqA+fA3SRPN7H2CpLjjclBjY0gcOqW
         TuqHKgb8IO1r6Tugcg8Uju20SaM4Gj6DlDq0Hr2s5a4hVcwe/ynhlgJzJKmiC9w73T6E
         i287YP2GhCXQSEDnf3gmjFr1oFHu1GQLyP4CEaBwbukbvP3RrFHTgdYMZRPEe1AEw63i
         5TXA==
X-Forwarded-Encrypted: i=1; AL+hErEMDmvPXNsSZLSlFktI8jH9hddd7fgizuPzfIqf16kMTfz3E74rQX58Gl73q56BrPwSN4SEe1Es2+CUHCPIh2CxM1U6@vger.kernel.org
X-Gm-Message-State: APuU4Z8au3GZ/ddsbBccZNfCDlsDxKwvFBk1vWrLBUzTaOscGp8OPWPT
	fuY7/i05QTQHMPgeFeU8CcHSIoK5E4KI5+wK7zBg+QQBE8/cqWUU14Iw
X-Gm-Gg: AZFdTZfUhgrXU6lOJboajUmKHFpFQhQEBRkmOzw62avAez6eaapzOd84Go8CFIsKHRv
	AFiMCZ3U0TwjyZJXBNop5awWWD8UgfnJYnIkQIe8p3p4s7pFjQ2/okI9U6iFQQbD0qvis6Yl31T
	ENesqIAHSCz0ZFlLolVPN6/g+vYpaWJiGYDcDMSk+Tkhs6xoOnI28Cjc1+zCS3eTjXxPkZ30nBX
	Qf7MdczanMmaSNqKXU17x13APuB4YaWEPIW1RUHM0BRjYTPemsmMcIvpfNYrGwNsrl8ffzZbRg3
	usI9VLy6mHciMaop4dwWT4bsibXb0wsvAbm8il8gcedx5d9sUfF1Qqi4Z0rij+44J3jHTVUjpdC
	Yari2uYSaf7Js/rwn72Bp4Gev3nZk57aszBBhBr0QfAn7AS+3hYGlVhaU+NVnlLTNS36fGODjnu
	QarxYNSuP1ktdnW1xn4u0kNBC0A/ie8fNQSWXlvxJQB28UHB38A8ehi984c/Ln+UWDtABYgqzZJ
	KQ6se4uyP48S9z2ho+AlD0pJmn4P3ksRoTFKW8+KgQ2fAwAGq/U9jX6b7HPdEDG8hRLhCkrB+zG
	SuYSrXHIhM+rTWd3uWuAjYYBsFdEZlFvAxDGvSZHV4gfShQkQnck8sbZS+r2YKxVYYS3HUN/15R
	NnIQ87SIh
X-Received: by 2002:a05:7301:550e:b0:386:e952:3455 with SMTP id 5a478bee46e88-386e952358cmr17403013eec.34.1796184255642;
        Tue, 01 Dec 2026 20:04:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm140149050eec.10.2026.12.01.20.04.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:04:15 -0800 (PST)
Message-ID: <b0118628-c048-4e01-ad84-5e081977adb2@gmail.com>
Date: Tue, 1 Dec 2026 20:04:14 -0800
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
Subject: [PATCH v4 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Language: en-US
In-Reply-To: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

My WUJIE15 PRO HPT uses performance (0), balanced (1) and low-power (2),
which differ from the default mapping.

USB-C is its only external power input. I use the ACPI adapter's _PSR to
check power because the USB-C supply's cached ONLINE value can be stale
after unplugging during suspend. Failed or invalid queries return an error.

HPT reports two fans, in Fan 2/Fan 1 order, and no CPU temperature. I hide
the unsupported GPU mode, keyboard RGB mode and fan-boost controls, while
keeping keyboard backlight brightness available.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 9fa77e667a1a8ec7e152555fd47a56711e484095..88b35afe02a3ce65d53433387e23b848e4e64d29 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -101,6 +101,9 @@ struct bitland_hwmon_config {
 };
 
 static const struct bitland_hwmon_config default_hwmon_config;
+static const struct bitland_hwmon_config hpt_hwmon_config;
+
+static int bitland_hpt_check_performance_capability(void);
 
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
@@ -151,6 +154,20 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static const struct bitland_profile_entry hpt_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,   0x02 },
+	{ PLATFORM_PROFILE_BALANCED,    0x01 },
+	{ PLATFORM_PROFILE_PERFORMANCE, 0x00 },
+};
+
+static const struct bitland_mifs_quirks hpt_quirks = {
+	.profile_entries = hpt_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(hpt_profile_entries),
+	.check_performance_capability = bitland_hpt_check_performance_capability,
+	.hwmon = &hpt_hwmon_config,
+	.disable_extra_controls = true,
+};
+
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 	{
 		.matches = {
@@ -166,6 +183,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 		},
 		.driver_data = (void *)&tm2424_quirks,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "WUJIE15 PRO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE15 Series-HPT"),
+		},
+		.driver_data = (void *)&hpt_quirks,
+	},
 	{}
 };
 
@@ -355,6 +380,25 @@ static int laptop_profile_get(struct device *dev,
 	return -EINVAL;
 }
 
+static int bitland_hpt_check_performance_capability(void)
+{
+	struct acpi_device *adapter;
+	unsigned long long online;
+	acpi_status status;
+
+	adapter = acpi_dev_get_first_match_dev("ACPI0003", NULL, -1);
+	if (!adapter)
+		return -ENODEV;
+
+	/* USB-C ONLINE may be stale on resume; _PSR reads current EC state. */
+	status = acpi_evaluate_integer(adapter->handle, "_PSR", NULL, &online);
+	acpi_dev_put(adapter);
+	if (ACPI_FAILURE(status) || online > 1)
+		return -EIO;
+
+	return online ? 0 : -EOPNOTSUPP;
+}
+
 static int bitland_pp_check_capability(struct bitland_mifs_wmi_data *data)
 {
 	struct bitland_mifs_input input = {
@@ -572,6 +616,9 @@ static const char * const default_fan_labels[] = {
 	"SYS", /* 2 */
 };
 
+/* The HPT firmware returns Fan 2 before Fan 1. */
+static const char * const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
+
 static const struct bitland_hwmon_config *
 bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
 {
@@ -642,6 +689,12 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
 	NULL
 };
 
+static const struct hwmon_channel_info *hpt_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL),
+	NULL
+};
+
 static const struct hwmon_ops laptop_hwmon_ops = {
 	.visible = 0444,
 	.read = laptop_hwmon_read,
@@ -653,12 +706,23 @@ static const struct hwmon_chip_info laptop_chip_info = {
 	.info = laptop_hwmon_info,
 };
 
+static const struct hwmon_chip_info hpt_chip_info = {
+	.ops = &laptop_hwmon_ops,
+	.info = hpt_hwmon_info,
+};
+
 static const struct bitland_hwmon_config default_hwmon_config = {
 	.chip_info = &laptop_chip_info,
 	.fan_labels = default_fan_labels,
 	.num_fans = ARRAY_SIZE(default_fan_labels),
 };
 
+static const struct bitland_hwmon_config hpt_hwmon_config = {
+	.chip_info = &hpt_chip_info,
+	.fan_labels = hpt_fan_labels,
+	.num_fans = ARRAY_SIZE(hpt_fan_labels),
+};
+
 static int laptop_kbd_led_set(struct led_classdev *led_cdev,
 			      enum led_brightness value)
 {
