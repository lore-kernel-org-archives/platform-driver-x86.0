Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097763;
	b=TCSsI+kzS39RFDQ3CJK1vJFgs/6qjEP4qJ+u7GaZREZ4sjyNqfPA4WpwUepnSLP/ZKKb
	 57BUEji5dQZJR07dGUf5xTkkzG8dQ77P9gm3OHqX1yfTNpQe7NKcg3K19CboOnj69KgQQ
	 gxA7NVPnL/Rq7b5/7KfwI8B6P7b8CRxDvQjA5CqXZBwMYOpPDW3nAur3RXpexVRnerQ6y
	 ukW0Hps+xK9JIHZdxe73YAT6ri1ULo4DER4ZI4l6JquP7a+56+a5YmdWNqEM9gXnO8y4x
	 EANdTf76/TN1Wf0InRyEyU/KcEWr6l+U4FVeCwEsgsLXtZs+U2IQ1X/ovAtQvnu49vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dJungioqbsbbYC+CKKWaGBFaoS0+RKflN7+J3xSIPoA=;
	b=MwMYas8kL1FgD8/8A8tI14YqX9fSofwJmB3y0ThXPxb36ZAEOPJhK06HvWllEJndmPxR
	 Byyxdx6lP7MYhhUTR9vLi1QSSdzi/c8iNSIKdd9HyYbBaI2saSGIcbdCHc6Z8vj/fedKJ
	 OMxQqznWrD+0n1fCWAFIPyeJTSzzM16b3luRvh8Jn8PEe1oquJHdoULh7cyylmQqIsHbR
	 WNvJpkHcyuYeh6MjkktiT4aPKnvuD7wXs7BlkNccQik4FooFZHWB4/Y7FGWPBwr7ZgxR+
	 zdI1+5PvR0l4VWAD3vDxHGolPVoCiGV/qaHDBn/8jYgRnnt3TETz2zlckp5TBHOQKAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVDzR0Ie;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309A6606A33F
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 17:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309A6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVDzR0Ie
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso1992665eec.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097762; x=1797702562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJungioqbsbbYC+CKKWaGBFaoS0+RKflN7+J3xSIPoA=;
        b=XVDzR0Ie4bCdDytQOzDpd7/Ew6tC3L9TmBcmwdg3Hhgut702H1W7QTBOJ7V3/xpp44
         y/XQ2i4aneFeu9t5JpRtkeTlh6q97C3qqXAsFW2fcaEhywtEbS7kDcR3ALL/YcQY+T85
         QKVCB5IKL6/Ex6Zkp1rz7EMNZnM91NuTmudPNQjucCbDFCIZHeHf5c0antDBBXSuaqCD
         jrFPwX2cYj4EYxdtgdO49ZgwpT9pAsTcl9w31zkBep5Fy9BkuK4JKasJysRzvarM2uwv
         ydLm8auaQAhBXeqUl4TVj9mrAKLwF123oXKXA8TZ0QFgzUYSZ9oI0XKPIQrRgqbuphj0
         tmRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097762; x=1797702562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dJungioqbsbbYC+CKKWaGBFaoS0+RKflN7+J3xSIPoA=;
        b=s0EFGliS46jNhjiV6q+m20g24m5WcLVPMQwW6pqoXG6Ghhp5lerr6LfkQQzoD3V1d/
         PplwBk4FNeHKyEy2dq5BSN9ERVRuXxQvd9hEmAi1MPid9xF8xaDgmaTpdQiW/xmuhLxD
         h3GjIeZwDFPJkk3cnIV2skuHFHVSVXDUdX7PboEEJvrJbnF7mdXXrsTD2v8HtWWavy7k
         G4V9B1Yqb5paEGshQUbRM3AeP3R4U83ZIzb9PWnKYSzYRQbYqoI0Ir6oFxg5aYkdM4PL
         s6GTxKBppsbGUBmVR0NLnOMWt34zu/xnEoe9hNFxAp2T36kckWiFDecqsSxBXGjq8Cw4
         NcAw==
X-Forwarded-Encrypted: i=1; AL+hErHL1jJwPW7Sp0nHGwAZR55S4zoNWEt1l9s/yIQwlScEPuG2g0AizOR/O0BIhEg5IZUwktJLZ3T+fC0dVptoHNluT3ze@vger.kernel.org
X-Gm-Message-State: AB4q+uEeKzCApbpKf3zy+k06VH2WNXtEKMPtaB8DohXsiHDz3XA9CEy7
	Ixp+P83LAcXGTD7JY7r391f8a5xmxlYwPOpejvGhk+4LRGTMyC80gWmB
X-Gm-Gg: AZFdTZd2xM3ziuMKqBxsR65DDIC1FPdSMlMAVM2kfVJ/JQV+DMfxJmFwLWdJ7QwiWOJ
	b40/9ofTEOTytZPSybleMhf52L9B5LWWLRFQFnJwe+A7CySjTtYAJOv+fdiQbchmB+glOgl/I60
	9R4h+YYcc4eiyU8SUnsGUDRW7wcdgbJwBwBqxxhJ/faNBcBbkPxldrZN2U3CG0afJZVwgdBYdUV
	rmoLEgE480KMS+Ta+Z9B6XurqjNdBx5dNz3cvTu3Aca2UIbyIpPxif4G3QXYAXnX6NziPV+sH7u
	gmDTnucPZlkiBEwewhQ1/XrCZy2FhIgweIr2B1xu+8y0KPX1745ZNHIppS/s6SoBpzqjHMBkVCG
	Yix1SIaRYvEbc7Nac9t0sCu5knhnjDjhqoBa9wxnOGxOScFgMwtn+1HJhtrwfFGNGe59P6J5uDP
	eQJKCV+lGA3SevNDVsX1b8qltEbdAKo21S/L1imiKZPahNiiDrspFBO19LO5Zw1AVHbzCqRrElR
	qzjwPibBsb5Ctp85LefyLBf1G3oAwZxuqCMB7//zUxi8frHAnwEVf45lqpGzs6IrFgI9trsxJVS
	LAwGTgEFj1TSa4Rhzjdyfirtb6Yl8d9kmLJ7qP6kBwq5CJmp+jsI
X-Received: by 2002:a05:7300:c00c:10b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-389f4945d3cmr2224466eec.23.1797097762245;
        Sat, 12 Dec 2026 09:49:22 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:21 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v5 1/4] platform/x86: hp-wmi: fix platform profile values for Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:18:00 +0530
Message-ID: <20261212174803.19785-2-nonameblank007@gmail.com>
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

Currently Victus 15-fb0xxx (8A3D) takes victus_s_thermal_params,
which causes it to register as incorrect EC layout while cold boot.

- On other hand windows Omen Gaming Hub registers EC offset as 0x95,
- which is set in driver as HP_OMEN_EC_THERMAL_PROFILE_OFFSET.
- So, address it by adding victus_s_ec_thermal_params.

- Also perfcontrol modes as performance (0x01), default (0x00), quiet
(0x03) registers.

For boards like 8A3D not sharing balanced and low-power as 0x00 in GPU
CTGP/PPAB states they can -ENVAL for boot and module loads at incorrect
state, So check for params low_power != balanced to not regress boards
with same readbacks in cold boot or module loads. e.g., 8C78 (0x00/0x01)

Fixes: dcabd63cd12c11 ("platform/x86: hp-wmi: Add Victus 15-fb0xxx support")
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 0069af86800e..4586129a898a 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -125,6 +125,13 @@ static const struct thermal_profile_params victus_s_thermal_params = {
 	.ec_tp_offset	= HP_EC_OFFSET_UNKNOWN,
 };
 
+static const struct thermal_profile_params victus_s_ec_thermal_params = {
+	.performance	= HP_VICTUS_THERMAL_PROFILE_PERFORMANCE,
+	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
+	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
+	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
+};
+
 static const struct thermal_profile_params omen_v1_thermal_params = {
 	.performance	= HP_OMEN_V1_THERMAL_PROFILE_PERFORMANCE,
 	.balanced	= HP_OMEN_V1_THERMAL_PROFILE_DEFAULT,
@@ -168,6 +175,11 @@ static const struct hp_wmi_board_params victus_s_board_params = {
 	.fan_profile		= &victus_s_fan_profile_params,
 };
 
+static const struct hp_wmi_board_params victus_s_ec_board_params = {
+	.thermal_profile	= &victus_s_ec_thermal_params,
+	.fan_profile		= &victus_s_fan_profile_params,
+};
+
 static const struct hp_wmi_board_params omen_v1_board_params = {
 	.thermal_profile	= &omen_v1_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -251,7 +263,7 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8A3D") },
-		.driver_data = (void *)&victus_s_board_params,
+		.driver_data = (void *)&victus_s_ec_board_params,
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8A44") },
@@ -2390,6 +2402,24 @@ static int platform_profile_victus_s_get_ec(enum platform_profile_option *profil
 	if (ret)
 		return ret;
 
+	/*
+	 * Boards like 8A3D, Uses distinct EC thermal profile values
+	 * (0x00, 0x01, 0x03) without sharing balanced/low-power
+	 * via GPU CTGP/PPAB states don't need comparison on them.
+	 */
+	if (params->low_power != params->balanced) {
+		if (tp == params->performance)
+			*profile = PLATFORM_PROFILE_PERFORMANCE;
+		else if (tp == params->balanced)
+			*profile = PLATFORM_PROFILE_BALANCED;
+		else if (tp == params->low_power)
+			*profile = PLATFORM_PROFILE_LOW_POWER;
+		else
+			return -EINVAL;
+
+		return 0;
+	}
+
 	/*
 	 * Boards like 8C78 have tp == 0x0 || tp == 0x1 after cold boot,
 	 * but logically it should have tp == 0x30 || tp == 0x31, as
-- 
2.56.1

