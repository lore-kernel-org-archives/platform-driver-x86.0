Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097774;
	b=WEKywIP89YmIk4riE5nzBcKvfqQIJtLUDzcm8/XD27FAQiAJAVdhEfP/xilWXomI9lAD
	 3Nscrjb1sz3d1zjBIxyRIZ6tIEb9fiFQEsxG+VQOEUuhd7nA3Q/SD16zm6osKhKKh26nH
	 2fzkrnzJN/MTCcJHFbESjvMKT2Ll9jYd/6wDwWYE+MPrLia3OFq5Bkydd+fFys+Stx9hc
	 pP00mNtpo8STB0QyAt7glYJAwaO5YOQxsOIdBW2axpBGl5tW8xz27laW6Ht7EnstmK+dj
	 0r/kxOSeSTD3BapRNI10jWVA6dzwwIE49C85VYbf34kxdKJ9dyMDHDWGMlU28zN6Edw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YoDYmNLvs0v/3P9eXa4uxNzZOxDwtSv9HloxCfqSWkw=;
	b=QpQMCA5Y1EnBmR0+4JDvZtotaW7/fpuhQTpaU2Sdnr+WWj4Zljci6POXTWF2QCXzGcdW
	 XhzCgjupIpQlp72ERap2VAuB0dPywKE4kim60fNBJSI+MoJHEXGXn6yU3c4n4w0hWpSg+
	 dGmhbHG+RxMpuVVFfgcFOuxuB/uDO46rj+VaQjdzKsjgUGpt4y+WXIyhlheM2oIPLX627
	 0lBkbajgNRohSkmwJpkYsFoXtQYXGfbQVvw1ajll56uN2GB5LVhhfuDtU+TB4NMPwiFX5
	 E4ebbH+Do7TK+gXjiTy/ACkFqyimfHERHi8w1eNb3tO11ooR8hfJdOa2Pu+4SCAtzRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kxw1f/sW";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4A1606A327
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 17:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4A1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxw1f/sW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so4914097eec.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097773; x=1797702573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YoDYmNLvs0v/3P9eXa4uxNzZOxDwtSv9HloxCfqSWkw=;
        b=kxw1f/sWdOxdA4dYmfE1c1fxRpCiARja77h6WbWvCLk2BMvUVaWBNMAKPfxAOW/lmo
         zXEup12eBdIiOsI8F6hweNoMSZAkIhURo0ZmnmtQp4DsrukkKLNC42aOvRMWKNBJOSDQ
         2gWLqREvWPiaPPmcrybouhJu/PrM8hFGx+KBRo9yTZwRHXeQO7bbjUmE5RczG3QlfXzP
         OiI2hfLabxX+6gZ0g9lSSq2YAMvdRUCzuyxITFJBU9IeLRUiiX+95GdDfJNZrKdu249I
         qOtzOd6CVfLtLiugOg73PWKGb0Lg2CZT7fb0WRi8v6HhUaqcHE5gpOF4p7Ah8t+K5F0L
         XMog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097773; x=1797702573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YoDYmNLvs0v/3P9eXa4uxNzZOxDwtSv9HloxCfqSWkw=;
        b=24yCuiakhxIBlbgXahc//pjd9orvlVgHAUrfJutD3qHR7t2AxC/NqsABKCOErjn0RW
         jxta3eQntoAX/BideAgFEj80NPV8GHuv7qJSzMn+t0qWnweJmh0WmxIfXqaYKBR12GKj
         EKKuQRIztUO5vmU0lSvkkGmaZgRL2aO0dZPAJPQ2NTGfJQNnz4/V0ti1t+xbEhVFPhK/
         lELi0jL/zQTIZHa/9dvwf7BuWedkjtBDhAfjTCaNTzEQJiYnmDrV6pu41DoYitgfi1Zu
         rxGT8lprmdOGsTXGPnB0NicbWQ7wzIblvK+wzgCHZSGAQ4IZqW+3un87quUoc8zjT1lc
         9yAg==
X-Forwarded-Encrypted: i=1; AL+hErGv1Kevt6E/oW/R4RAwUw4TgHfEGA8mbGn9AnV7/ZansVPOEF4dDmdX7v5rfrnAhal/YOms8qrFT7sHSSGFIRktmUUB@vger.kernel.org
X-Gm-Message-State: AB4q+uHZEIxd1Yt72qt0BsN/CYNICEAmixASSIpgq5HV7X/LocFg17HC
	+ROxvrmZ9SmAlkG1PVA5JIIEdgqIjnC3IGYUVzd3g2MUIiiMEF9A5+uH
X-Gm-Gg: AZFdTZe3fwRWpvt/dYWIYmTxyG5C/A9AWf1T3Oq/a7kxjKHxdTx4f8r+r9Ig1VbqrbT
	tcqsmf8Km8cqM7jYLMCKpFEB3IkK6WRA+z9hfRWTcOvWJxVQqZGbOdOWrqpraiXc1kUOPJlx7Ap
	xeGxHF9cCJFg3BIu+TcEsqxExDJqjKlW0BqjHw3ev1RWd5yuwY+ThZRXsjJyMAYGrLVW6ICr4uF
	62/GgiFce3rK8aENeKcGZkCcr2ZWRASS1sDAsZhUtv1Jxm8K2pQvx4QWcQYxq0qjyygyKW0ccP+
	PLSlimUZM9mgLKrK8LKEv1lq1Ea1tRtvBgWHyBRDObMklMdQ/XgNYRoLt2WMLpZaBUtyhfVSt9g
	/bxPXMag+cPwoBqKmpS+un89dUk2HI7y38+WBma2/qz1RWU9aSdYefEkkTf5I8ETwDkqSu5dfyP
	GjUIpBxeavmMX3PajctkPoZQEuxseXk1zZFi/kU6JM7zXU0QEJBY1Q9/btStzRyVEYEXgvAvF48
	SJmPOVpjUMOdbk+5b4ltAFz6kBar3bHM2w4lqVaSUMjIY8QtvF4N61yB2XF8foX+V7E6pMZ8xFI
	9rqYtOFJwqjC1jp4hg2kHKJHolST1UCXj11EjsKgcLxWqFx2nR2Y
X-Received: by 2002:a05:7300:be14:b0:386:8bd2:da2c with SMTP id 5a478bee46e88-389fc7ffa3cmr1465125eec.2.1797097773413;
        Sat, 12 Dec 2026 09:49:33 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:32 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v5 4/4] platform/x86: hp-wmi: handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:18:03 +0530
Message-ID: <20261212174803.19785-5-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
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

Victus 15-fb00xxx (8A3D) model when put in s2idle state, It dosn't
handle restoration of pre-suspend active platform profile readback on
resume.

The EC offset: 0x95 reads back 0x00 (balanced) while platform_profile
reports pre-suspended state, e.g., 0x01 (performance)

This breaks platform_profile to unregister by -ENVAL via
platform_profile_victus_s_get_ec() being called by thermal_profile() in
state of 0x00 readback of EC offset 0x95 when GPU CTGP/PPAB values are
mismatched for pre-suspended profile.

Fix this by flag in thermal_profile_params, set true for affected board
params (victus_s_ec_thermal_params) and in hp_wmi_resume_handler() call
helper with !IS_ERR_OR_NULL(platform_profile_device) for safer check to
not run on error or stale value by thermal_profile_setup() failing early
and leaves active_platform_profile uninitialized and reactivate profile
via platform_profile_victus_s_set_ec().

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
Tested-by: Radhey Kalra <radheykalra901@gmail.com>
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 73da6a1a37c2..7777e9ddbb7e 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -116,6 +116,7 @@ struct thermal_profile_params {
 	u8 balanced;
 	u8 low_power;
 	u8 ec_tp_offset;
+	bool restore_on_resume;
 };
 
 static const struct thermal_profile_params victus_s_thermal_params = {
@@ -130,6 +131,7 @@ static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
 	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
 	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
+	.restore_on_resume = true,
 };
 
 static const struct thermal_profile_params omen_v1_thermal_params = {
@@ -212,6 +214,13 @@ static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
 	return active_board_params->thermal_profile;
 }
 
+static bool hp_wmi_thermal_profile_restore_on_resume(void)
+{
+	const struct thermal_profile_params *params = hp_wmi_thermal_profile();
+
+	return params && params->restore_on_resume;
+}
+
 /* DMI board names of devices that should use the omen specific path for
  * thermal profiles.
  * This was obtained by taking a look in the windows omen command center
@@ -2923,6 +2932,16 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_sw_state(HPWMI_WWAN),
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
+	if (!IS_ERR_OR_NULL(platform_profile_device) &&
+	    hp_wmi_thermal_profile_restore_on_resume()) {
+		int err;
+
+		guard(mutex)(&active_platform_profile_lock);
+		err = platform_profile_victus_s_set_ec(active_platform_profile);
+		if (err < 0)
+			dev_warn(device, "Failed to restore platform profile (%d)\n", err);
+	}
+
 	return 0;
 }
 
-- 
2.56.1

