Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815106;
	b=5AV2RCvsJ5PoJ2tC/STeUlUmazQ31Z4B3VpdiGbJQtO2FrF+LX9BVmLiJTudbl5D2gBv
	 aPU8ZdHW09WAExC17QVyYOWl7pfFaUZFdonvu5zTupqjrGIkL2xEYboOD//P9+eus7W44
	 yvxVc/v63eoSSLOnQ5jfHztcUK1OCAjcoMrfzhP1ZgcwOsaywwWAwHQBhSYK/aFWVHBlD
	 CRW/Hf6zmYspW8/REM9YM2f0Cts7DkHzzRPVU4frKion7SiTfNG0+mEowRIlh4aWDh+SC
	 VU5//fWzbVYGpQTAO/FLD6ZcaMnsJ531QpkHGZ2krQVHSK1nSn7AEPfwdeCvh7zn8sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OWqVbcD/1IJrvnJQvtZ2MQhkFBj81ysYCuqlvWFM2ng=;
	b=c9eBWoh9cf6dmM/57ps6YYrfnsBpML7OlaJnEXxkXxWudxE3f0pIwYFgUn3nrdm/xieI
	 uXoROyYeDV9UrdSguo08xs/6n1rYgwElOIVHv3z7Cph0+lMCTpCbOUgvVd1cukUkPyCDE
	 5N1q/+c5nHTUygcdRwwOskKB8vb03b64HKp2r7RSuc1wK12ERRam3HG+AhvAblUIleVyQ
	 WkTMApyXlqh3cU/MyZgWLlAZ4QzgANS8lklMWTp+7SyFDc4RggGnF0WVNdf8+eAU56JCe
	 mPaiAzBRndqIGzf215cqoASKU7VKJbt15l3PBn/lIJvcInqViHlMQu8TaUN0dyFEvww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8wbf0xN;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D36C606A32F
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 11:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D36C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8wbf0xN
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso253019a12.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 03:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815105; x=1797419905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OWqVbcD/1IJrvnJQvtZ2MQhkFBj81ysYCuqlvWFM2ng=;
        b=I8wbf0xNdGKmIaV16RIv7cruC0FfQAQPgjYxJzW6Xtx9RF0fd0P2M/AY5s9wusyzKk
         kb1YaqPfS6RNvRXBdGp78v4ij4oWr8wDdBRYiyZ/2zPKV5/5/z2kt431uSapMpEo/PPH
         MmBSNt28PHTm0zKEKL9LBrv0wsUh0NdVm+T1ETfp2k5pg3YAYcFiCaz9DVk29clmdyR6
         hxKGfBRR7sdnxGoK+aJEo7d5Kleuo+qzBxfPZJHAKD8qzksmGJWkMBAymmQiPvkOFhFj
         5hS0EolGngEtqe2z3x1516TUTgTbcQ8UxwvsiWbkSMgNsgnGTaDX97EqsKs/s6xhMhSS
         txoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815105; x=1797419905;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWqVbcD/1IJrvnJQvtZ2MQhkFBj81ysYCuqlvWFM2ng=;
        b=vhp76tmTUwyatfe1IDV+1V2qEh98X2MRXPRO27WnOzWLhpFd3zMB5Sr2wGW3Qx2vgi
         Fayljmq7wT8/9RloP5A1yt8w0zCmG/VNloWggPJePkHB3hSLhmHV5JMwZIMseN7uvHIb
         ZyObbrg0Z21KXNgsz6heGGjnfA95S5xAMZn0thqulZc7YNdaHlaYVDf3m5JZ0NlcWA86
         4kM0sX8beTeJ1T5ZAYxH5CMCR1jVe5wIsFpCIf+R08heeG6GITzYuhJbYoe2RFHmJw5x
         MXQh1FWylSAs99TClUWNg6MQgXGa7ibFLSMem5JFHHZ7NQ5+Fj8gDG+pPPSBHqzDpk0A
         nRoQ==
X-Forwarded-Encrypted: i=1; AL+hErFW5bj4/rkP8mMn9dERYxVSs7SJJAM/2EBS4GiGiDurH5fy8G/h+EgVI7oW7czbnmAm5ciwEb7jq8GothcxSyCVzMLV@vger.kernel.org
X-Gm-Message-State: AB4q+uHZwYNwDNFzN1AtAt/BHcQIrUH6sdNHfeZMX8aTiOe3BKg98p5u
	xOb6eFSVBipBSN3hhQ0GXgjql69YlRi9B5uNTy+n0hnxA/Q4iIimY5EKBz0/1UBe
X-Gm-Gg: AZFdTZe/YEsNKxxRooeRn5mBNnGZj1cVbq8zv9BDOunoR9WWcm89QYMzOYTIp9uy4KQ
	g+/WiX13p/+YKl1+VHtL8RrmMc9b0RcGlTWUmzX7vx0XPc/lI8hwLF9QmD2K0wxBA5YIq7Uajre
	F/rpCVwiOOhKZV+SeuYLHvtok41aD2wODQr7Y7sM8zdJhpnQEgUzs6HpTzoJRyIvF1CuVgbQqWP
	g86KNunv8j8IrtyxVt52UU+j4mZZFxxcnMwyEKfYXvbp0w3Y5lfx8kcN7s0qKashDgwOPLtpajo
	4n/dfBdH2329eq92JPHDxxbgi3Uwn07HkVtk7N3UZKOVclmz38HQb6H+/NigSz+PUk2uC0nxMLP
	SHa7K0vohp9iXJnjm7s8nX4P2WxU/JAPP5W9J4zaegAbKoeRS7MsHxUn8lVrNwALzS/RNk89Pvv
	FEmr2xYIvzCg4fcv6wywOv36DoEnSXFHAtBFMX+rOLVRj90PcKfFZz258cO4LU+TUJQc3Q9KK92
	kCVD0Vrx+G+0UOy77mhsmXqPuv3s7K4vbJ0aEqFASGX8QmqxtO6Sx7rpebX1b35IJ2NNh+O//oP
	gaIo0SwBYaWW38FYq7uDfFXhyWk2QOC3EbUc72YQlew5ceMWZnYg1A==
X-Received: by 2002:a17:90b:2cc5:b0:3b3:ffa8:6bc5 with SMTP id 98e67ed59e1d1-3b86f8508camr2831173a91.60.1796815105310;
        Wed, 09 Dec 2026 03:18:25 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb54a48sm1513988b3a.53.2026.12.09.03.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:18:24 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: krishna.chomal108@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yogesh Gaur <yogeshgaur.83@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add thermal profile support for OMEN
 MAX 16-ah1xxx (8E9A)
Date: Wed,  9 Dec 2026 16:47:46 +0530
Message-ID: <20261209111747.564-1-yogeshgaur.83@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Board 8E9A is missing from hp_wmi_feature_boards, so no platform_profile=0D
is registered and the GPU stays capped at about 110 W.=0D
=0D
Add it with the OMEN v1 no-EC thermal profile, like 8D41 and 8D87. Leave=0D
the fan profile unset, as this board's fan table layout is not supported.=0D
=0D
Closes: https://bugs.launchpad.net/bugs/2190872=0D
Assisted-by: LLM=0D
Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>=0D
---=0D
 drivers/platform/x86/hp/hp-wmi.c | 9 +++++++++=0D
 1 file changed, 9 insertions(+)=0D
=0D
diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-=
wmi.c=0D
index 0069af86800e..2a91fff91f1c 100644=0D
--- a/drivers/platform/x86/hp/hp-wmi.c=0D
+++ b/drivers/platform/x86/hp/hp-wmi.c=0D
@@ -183,6 +183,11 @@ static const struct hp_wmi_board_params omen_v1_no_ec_=
board_params =3D {=0D
 	.fan_profile		=3D &victus_s_fan_profile_params,=0D
 };=0D
 =0D
+/* Thermal profile only: the fan table layout is not supported yet */=0D
+static const struct hp_wmi_board_params omen_v1_no_ec_no_fan_board_params =
=3D {=0D
+	.thermal_profile	=3D &omen_v1_no_ec_thermal_params,=0D
+};=0D
+=0D
 static const struct hp_wmi_board_params *active_board_params;=0D
 =0D
 static const struct thermal_profile_params *hp_wmi_thermal_profile(void)=0D
@@ -373,6 +378,10 @@ static const struct dmi_system_id hp_wmi_feature_board=
s[] __initconst =3D {=0D
 		.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E41") },=0D
 		.driver_data =3D (void *)&omen_v1_legacy_board_params,=0D
 	},=0D
+	{=0D
+		.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E9A") },=0D
+		.driver_data =3D (void *)&omen_v1_no_ec_no_fan_board_params,=0D
+	},=0D
 	{=0D
 		.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },=0D
 		.driver_data =3D (void *)&omen_v1_legacy_board_params,=0D
-- =0D
2.53.0=0D
=0D
