Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261793;
	b=N6SujuyfwRdnxKMpEs/liSy5vaZxIwRliFQ7RsKMSZQoF/+67mKsq31hi8+zlEU7I6o0
	 RDY4vpga4PeYllJuuon9LyZ2+uP/AvKZP5XGCbBiUsRzWW/G3NBoW+xS8D6cmT+Gwqps+
	 iWggUznhEpTP3FLC50+7pUpQx/ocYEJMHCHGbZjY1wMIuKF2+cekU9l/ETQxgFzIfnpeZ
	 AAF8rkQmtZ9LRazS/sXIiNwtakQLeEN3R/aUCw0c1R0GGgyY4wQfHC2uXkwJVMx2V5mUa
	 VazIDUjAAo6rjw+RsrGuhq2m3/yA+UVyfMR9kvU39yqWEVEkJG26Bc+xuep0RDbgHwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fy4QqwPVF7fnquJ2vrjqrKxkI7g/oVr2yd6mZpmViAI=;
	b=shoTZNuG9/IUadCSJbBKbRbxcUH6//pWNDo5RtWMlpK5UjScp2XqrLPP6h5xSBq1TgpH
	 cm2PGyQ95PDa69AvhrLd2aCpr179EN78pe39IwIfNseN0nu7LUfiDywmIofLcznylm1Et
	 QNQ7lR8EL0se3cV9vOpT4Y1SbXFeGqhlvYjbm3s7CNJ7FtfHRKPv0OaYhK0KHJew+tJLi
	 aaYTOZbzxHvmpt6SaUCs7Bji3OFXn+wisSpm6J61KYLjVdLemiQ65W5fm2Ki8eFNenkjb
	 raKvGA/mx2cvCqAc3L63WPThWeowDQg6nbWpAR7p5rve/8Es8OCpXDEXd5zIx4RGOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+qfMq68;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68FA606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68FA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+qfMq68
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so182210eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 07:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261792; x=1797866592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fy4QqwPVF7fnquJ2vrjqrKxkI7g/oVr2yd6mZpmViAI=;
        b=t+qfMq68OezmXFQIFYXOwASMoHYZKjlUxIHuY/T4HJY5LEMjf1DawJsFGIBGchAgI4
         Kh7HZMehQ4mqrDBdPMnIy5jS7FmKBC6viKYozIOuP/nf9sZJd6efhyPvWLrdLX6kAIFq
         hUVv/F6kbVSKl5l9sj1oWEo9Ys731Vv3ScT08RkJxsHWty27HdV7OG7elUWDn8eLIty4
         4LbsK8zFeOvCv09e4y2samn7NbZ0dsa+qcrlMIJNTuZXBOH5//SgFgkZMQNo9w+1C02H
         39dF01IfVACCXafxJ07YlNMnu8k7eTCEnyAyaWW+xVG4Y0woA0JOLK4GFr+cL02J4UGB
         5TUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261792; x=1797866592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fy4QqwPVF7fnquJ2vrjqrKxkI7g/oVr2yd6mZpmViAI=;
        b=gKW8TKzEZrKzp2/GPMAOZY+KOzdGNIEBMbp370v1Mq4A+y0lBtiQBu27tjBNObI8UV
         ebMwu62qfDvAHwKq5etidYCl2OlhF8KVCRv4pWAOgzXVvmRi0qXCLnDyYpSr20w3X+LQ
         aev9lQqW3HSg3ALjVffVcePzR0WHuYS1vpCiFUhOMu5iz2XCLw0vEpTW0WBkgp3Qs9pn
         +wiM9VMT2ybyfh5Bn9c62s8DrpW0e7bePIAKDuGcNX/nV0Tur1TuHiOxnAtGID6PUmTL
         hkFA8vBcOtC+G3KQmSX3iDkujJmCWUZOA2yfHGlgrEWm9blx5NHN4FGTMHv9WyBEwauT
         HCYw==
X-Forwarded-Encrypted: i=1; AL+hErE7JrZ2MxyGjhwwfkZLC/ruYrRU3YbQRFJqUShX9X/J6v+2fncLvDHjhhj4aIYeex1RjeEJLmOpv9iB9YNzw6HK/3Nl@vger.kernel.org
X-Gm-Message-State: AB4q+uGf5GtFQeQyyBQNiraHk2hnDh7twKdL66VJH2ZoxfsNMro6j+Ym
	oy+T8VAQ88KgeLsqFqFzdHpkPenQ65kE3lrM9VM8cNaAt7gUdHiwky3A
X-Gm-Gg: AZFdTZeMcDthRn2heJDlnKtJcktS64sEhN9hW6pGUlWhsFK8lIq+gvDJUxVHMtuUeCP
	LhhF2TuDiwiRQNXNRaJcU1eVUIhyVSvfYIYKg18n1FHVUnebs2JoniEvv5LkIsxnxHsarVgfegF
	znHuR7s3l43AU+mdA+db07umzwl119GdkObzF9aC7bIqELvCArpRWS0aOI0Op0vUUs79/l6ajUF
	d9xwmhMrnuq94jdhLHhJXKLhTbycXlrHkMJsOtbHu1caOtSSdTvgF0QQpRBsJo1I1WSrNRv93Xd
	/J734s4cpFk2BJf3b0GaHkdmAUbRzHrWDR6QtD3F4D7r69UoXFrcVUm0sdM4SvzyVy3m5oCNl34
	urGLQGJ/1u//2pMw4yiCNJI8qtdZRh+FoAEbM+08gu320ymQSVRPkpsI3slXc7vh47LcUWKXJWX
	a4F5rogSo3RPQdnztgz41MFdTlnE32kLlYPcZWo/AVMNLUkEz03w4y0sjrcg0LyMRRI/MG8tAHV
	HVuhOOcE6ivdXzRVjw16WzrNLdmzlwRhd1huKlLgMxtm8Zj8NhMOuveZb/1JbcB1nyJ5Gy8zy/w
	VXyNYpTyLw/enz6BJOh7IMYtHoNFVtV7mEKoQil4HHydm+MBxGMigGlM/oNNtapKbOdXlpIpMg=
	=
X-Received: by 2002:a05:7300:dd45:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-38a3705c27cmr231488eec.3.1797261791677;
        Mon, 14 Dec 2026 07:23:11 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:23:11 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v6 4/4] platform/x86: hp-wmi: handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:50 +0530
Message-ID: <20261214152050.31388-5-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152050.31388-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261214152050.31388-1-nonameblank007@gmail.com>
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
index cf39cd99138b..eeaba33ad329 100644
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

