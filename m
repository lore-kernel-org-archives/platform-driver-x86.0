Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542207;
	b=emWsS7tLPAThmiF1yn8BsVAo1iQWukceZJeYfOVsOsRQwwqiyKKpxs3+5VccyEaYqXca
	 bhz02TSH14TudeHX835TVNQK2pLSct+IDrWD6AMSVGa3tc8QrVKyIT06jkXO/YcIOydVT
	 C3ld8v36JdGXj7OCTBJzduxEwGqrUG/Qn7LJ5eXVVywPoJOTABgjACACGKrDBAZAM1Jy+
	 6xoYdJFKKDC7fmqu0MMe7zKnu1l9U9TfVNqGsM57TAhn4dDbXBDni4i8VLXqZXDLknsYB
	 QQqNNnY/aUAol3mBfX4mcOchnoJkpNTtAZaboXKAMh0+Ay6rXJgN9S4K1X+g7jHoN4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pEb3a7QLQpDrZTQ98so4NmXnWamyjwq+fWMACFaS1fE=;
	b=V8nOuk+3QvHlE/0swLPdknYTWb0Vru0gw6e2sTE8vkamFTblZJiS+X09MlOjxD0cpIfY
	 lpduTaNmIVEEMaeLjjf4vCVjdBPi9InF+2hrv/MtH3NF9gsstglWLDi3+tWrwRjqIgOvh
	 StO6IO0WEPC2wYit7JDmuLMe28xKpEh4vHdbSRKrnji9TaSKvyPvPhw4gSBoiwzqcFV8a
	 FXgIxf5yxQeyJlqpwVp1Du//dBGaoM8H3/o3gajWoVYaq2HR/JeVL8CFP3fphdPaKriPb
	 V8a03uF2JWfXFZ8fMqFME9Qf9mZVnAuBxZaMk/zrA4vAhbVP9tRZpDBX3VfO/PIVGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxNSddCX;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA8F606A689
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 21:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA8F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxNSddCX
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso711607a12.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 13:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542206; x=1798147006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEb3a7QLQpDrZTQ98so4NmXnWamyjwq+fWMACFaS1fE=;
        b=fxNSddCXRsY+QKn31HA7SY1bI9usI5QoPOLCD2Lrp4RBwpV/4VuDJdfkwEKERpp+mB
         JdASanGWLZpjn2yqQ8ldwU6bwhNtKwPgIKAM8/8Gv5a26u2XBPS9wXXWznL92sJzL8mo
         lL1FyD5t/zwxkcfZ693u7RMIVgBDVCt46ERAEDkLdByCIvgGMIGj+C/lJBQsyYASkYA3
         gpoYnHqKXHUpYY1oTV++MLGnKwq9EI0Y6kQeet4Rfd1ll23vRAKxDoioJXyB+caP5qmd
         UTpzJ+Jd7IuaosDd8U6h/Yo3WJGKu150mHt6tkjCA2gXGWhlXA0x5mQqEfDk7o9VTEoE
         Fjwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542206; x=1798147006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEb3a7QLQpDrZTQ98so4NmXnWamyjwq+fWMACFaS1fE=;
        b=mwDbdUhlaOkv+3v2uINGL/EKUrkibWZCuGEUjIFZTsR1bCH6eayZpArsZ7BCFaFHCO
         AQ8KVCfyLAN2n1WGt+GME0fJzlQDj6ZCiaaKHVQ4jCMMo3QmMytfSwV3NdQ4YiLfXGxM
         mnDBgPhz3+UbvoTk8fRuAwLLiDzA7ODFCt70tvGtps8iriDxFeLWSYYQ49OQUutog8f8
         Cc6NbEtIm6Ml1k3mP5UJmaxqxjqmU8/OdP39j4pnlNb3dKA5nRFS18LQZhMfn3sfhlMQ
         MrvFEkUGBmqqvqQw7CbiwSSUuQEib+EwDXyEZzBz+ARYxBJhNWPrF/wEmmz+N3KWgDh/
         YFOQ==
X-Forwarded-Encrypted: i=1; AL+hErE1tVYsX3lrRP/Y/K0SkdOLdJZ89gAqjYQRVs6dR3VwJYgrkLfPNP0GNmR1SWYhuhTWdGqCWJ/EKJB4Mq5ktDqhhqHS@vger.kernel.org
X-Gm-Message-State: AB4q+uGZdwCpdSpWYnMnv5aEnPhFHH3twQPaLlsiVruy82D0fLfQxk8z
	iV5mQD4d1Idb1wj670Br0LMWH4ngTyGWax8azwwbJc751Y6GvG/NwUcg
X-Gm-Gg: AZFdTZeY6UNU8kKsZCMUSwhqaT9RJ/o9h2+535UKcjjS8Sbc+d69DBK729hi4xp3QJA
	yXl/UbCaKlM73gOosaZGPPgCQhrhtitd6LWJihRBcXjHsJo3cEFUWzC3x2tIwuRpyOGJ5iJPlhs
	SI4zJ56D0gxP59+drAlLNgYECffaeAceiaGqAa1GqennHqmsMIHNZdKZjibhHNohLzRiFmrcaW2
	VKuk5A3+ksgqt/HD5pzJl1UcKocty9rn02HnCVDDGYkUmn4LU9vyIqlxn5S7SUeUg20YMmGdpKy
	eNA/ZWzuvJg8TmbAHckxt8qtvKKViOYnu43BvgIso8Hs4D/4fwZsT/b9OapAgOFoVMAmihaKiL/
	991Us1AUcPsbcR/95nPQHHan5IFa4r5omYpY1714wneU2L8GmXGQeEPETKshaKqKkqibb4/RnJ1
	NouB49Zf/n7a1PHg7+dMcsKicz1551knB2uRSHZQU/PyXMnuR0ml3dqAgt15gDT0DvVudxFR5WD
	lAFANgwZ5tjQdTx2hABb4YWpfguzrAnJjuvFuHwaoHrNslkMJNJuLC6EudPf95NzUVCEV7dZG9Y
	uw9bD7A1+sXfF8qEaeixTdnR3CFZICDp9YRRPfrZT69Vk8DyaJqUQ4BPTR+Oxy8IBorsko0e
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr2708156a91.35.1797542206395;
        Thu, 17 Dec 2026 13:16:46 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:13:cd9a:4afa:989b:9f70:8364])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm8729601a91.6.2026.12.17.13.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:46 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2 2/2] platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx (8A3D)
Date: Fri, 18 Dec 2026 02:46:02 +0530
Message-ID: <20261217211602.24441-3-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217211602.24441-1-nonameblank007@gmail.com>
References: <20261025073406.10085-1-nonameblank007@gmail.com>
 <20261217211602.24441-1-nonameblank007@gmail.com>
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

Victus 15-fb0xxx (8A3D) does not support 0x29 query,
Casuing severe CPU power limit after disconnect/connect of charger.

On further investigation the firmware is managing power accordingly to
platform profile state. So, fix this by adding 'no_power_limit_reset' to
victus_s_ec_board_quirks.

Error output:
[ +14.861905] hp_wmi: query 0x29 returned error 0x29
[  +0.000036] hp_wmi: Failed to actualize power limits: 41

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 5fc6820c3cab..982cfae7f255 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -189,6 +189,7 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 
 static const struct hp_wmi_board_quirk_params victus_s_ec_board_quirks = {
 	.fan_speed_auto_reapply	= true,
+	.no_power_limit_reset	= true,
 	.restore_on_resume	= true,
 };
 
-- 
2.56.1

