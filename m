Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.12.121.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441660;
	b=M+kLnloSqfvcHpB3/3LDqx4JuIUgeAHjpD7pcaTklMduoxEvLY2iCOlNO24XrSQnald4
	 U/Zw7SouSGYpS9HGb5p41sZ3i3OTkokacayPa5l2UXbPTZ5IoVukhPnO+BSBLCrfw6ip7
	 LskNaPdWKyJiOqXlNjCbBvlxps93HrlfgLWRdEcwCaTq8jXKHCwMm+r9Jadl0D66x8ceP
	 U7Ohg44ZauN2QT04iQ/1D1iiorOHBaiUISiuxxzHHmXt/d0F0rAn/+/IuewV2W7Fb0+P3
	 JFOPOq7EVYG5LbK70lpO16Onvv8g1uyUaHdzyFGZvZts7ToMxmGnWqHlYQhaYJGFp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441660;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LK9G9mzfZTFSSjo9R6tnq7s0Q9ZF4isnjA8Iz2yvppU=;
	b=y4HSglpDYXnhdrHomW0qmeL51mSdfehWSJh9IRcDGUsnbSrPAKoeNnaQmAiph1riVCdi
	 lpkunUA0T25KMIBsEI5DHkfuFyHr2X1ovrbLfI2yDMbxOTBbavpFrzZKsZYqfGGIivVIe
	 m4V/ziFOnsCkxO32PHbVJoY4TA8U8O7qX4Yu6DwaPsMMMx2vYUwMarIB/+4UvLUA9OjV5
	 d4yeJW980YzUGK9a0ubvDrb0GNGunlWBEpky+Xd/CvC1BN35yH2jjXNPn/1h56jnJFPK+
	 owfX4y/MXCdOgKVFROvjsecX9hce9jP/EA8b4CM1vXeVOF/GniO/ZMaQEDeNBeug8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=barrensea.org;
	spf=pass smtp.mailfrom=barrensea.org;
	dkim=pass header.d=barrensea.org header.i=@barrensea.org header.a=rsa-sha256 header.s=mail header.b=gqhrRxag;
	arc=none smtp.remote-ip=198.12.121.168
Received: from mail.barrensea.org (mail.barrensea.org [198.12.121.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00C9606A322;
	Sat,  5 Dec 2026 03:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=barrensea.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=barrensea.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=barrensea.org header.i=@barrensea.org header.a=rsa-sha256 header.s=mail header.b=gqhrRxag
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=barrensea.org;
	s=mail; t=1796441649;
	bh=TK40oV4CM8UiGZ/ldXonJuNb4N0brAz7baw5fGv412M=;
	h=From:To:Cc:Subject:In-Reply-To:References;
	b=gqhrRxag6PX8scBGAnaPZS/mGntI21q2Zh4gaPD5du/uihFebZDcyJJN3xhwjxOd0
	 AXiSc9faCvf8VMTkRwd0k5LTRHzGfl8OWxVfv8m2F7A1W7oA2LVwlPdyNixXb2SyIW
	 8QWb3v4Ri4uNxTmeUm+ECbKefovq89HuEEyXytEcAXvgK/oKSBRxIomorGBs4yYA1X
	 OzneOgPp2+/9cPch5nD4rEORNznFI0jfQrPArS4GI8nhgazeoz6u91K4fl7gMWqZmu
	 dbT3JFkJtTlQGB+o0c0uLyGlsAo0b4HO/88AUH2Os29Fm6lZJ5gL+sV6RxbRSw30Ti
	 HHlngjQweSzEA==
From: Yifei Yao <donplat@barrensea.org>
To: Armin Wolf <W_Armin@gmx.de>
Cc: hansg@kernel.org,  ilpo.jarvinen@linux.intel.com,
  platform-driver-x86@vger.kernel.org,
  linux-kernel@vger.kernel.org,donplat@barrensea.org
Subject: [PATCH v6] uniwill: Add support for MECHREVO WUJIE Series 15 X Pro
In-Reply-To: <75dd6d6b-41b6-4da0-bb50-c82f397901a7@gmx.de>
References: <87mrr1iejp.fsf@barrensea.org>
	<75dd6d6b-41b6-4da0-bb50-c82f397901a7@gmx.de>
Date: Sat, 05 Dec 2026 11:34:07 +0800
Message-ID: <8733scv1sg.fsf_-_@barrensea.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Armin Wolf <W_Armin@gmx.de> writes:

>
> Sorry for taking so long to respond, i totally forgot about this :/
>
> The patch looks good to me now so you can add:
>
> Reviewed-by: Armin Wolf <W_Armin@gmx.de>
>
> Please send a v6 version of the patch with the above tag an rebased on
> top of for-next.=20
>
> Thanks,
> Armin Wolf
Thanks.  I've rebased and attached.


From 583a8058bf5826e68ec6dd03d600fb0d865704f7 Mon Sep 17 00:00:00 2001
From: Donjuanplatinum <donplat@barrensea.org>
Date: Sat, 5 Dec 2026 11:21:24 +0800
Subject: [PATCH] platform/x86: uniwill-laptop: Add support for MECHREVO WUJ=
IE
 Series 15 X Pro

Add support for the MECHREVO WUJIE Series 15 X Pro (WUJIE
Series-X5SP4NAG).

Signed-off-by: Yifei Yao <donplat@barrensea.org>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 23 +++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform=
/x86/uniwill/uniwill-acpi.c
index e2a6a704e942..ca945f94fbe9 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -2797,6 +2797,20 @@ static struct uniwill_device_descriptor mechrevo_yil=
ong15pro_descriptor __initda
 	.kbd_led_max_brightness =3D 4,
 };
=20
+static struct uniwill_device_descriptor mechrevo_wujie15xpro_descriptor __=
initdata =3D {
+	.features =3D UNIWILL_FEATURE_FN_LOCK |
+		    UNIWILL_FEATURE_SUPER_KEY |
+		    UNIWILL_FEATURE_CPU_TEMP |
+		    UNIWILL_FEATURE_PRIMARY_FAN |
+		    UNIWILL_FEATURE_SECONDARY_FAN |
+		    UNIWILL_FEATURE_BATTERY_CHARGE_MODES |
+		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
+		    UNIWILL_FEATURE_AC_AUTO_BOOT |
+		    UNIWILL_FEATURE_USB_POWERSHARE,
+	.kbd_led_single_color =3D false,
+	.kbd_led_max_brightness =3D 4,
+};
+
 static struct uniwill_device_descriptor mechrevo_jiaolong_series_x6xr55xk =
__initdata =3D {
 	.features =3D UNIWILL_FEATURE_FN_LOCK |
 		    UNIWILL_FEATURE_SUPER_KEY |
@@ -3166,6 +3180,15 @@ static const struct dmi_system_id uniwill_dmi_table[=
] __initconst =3D {
 		},
 		.driver_data =3D &machenike_l16p_descriptor,
 	},
+	{
+		.ident =3D "MECHREVO WUJIE Series 15 X Pro",
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE Series-X5SP4NAG"),
+		},
+		.driver_data =3D &mechrevo_wujie15xpro_descriptor,
+	},
+
 	{
 		.ident =3D "MECHREVO Yilong15Pro",
 		.matches =3D {
--=20
2.56.0


--=20
Donjuanplatinum, Yifei Yao <donplat@barrensea.org>
GPG: 1C9E EEE5 4C8E D5A8 3039  1C87 A9F6 8632 D259 40E6
=E6=BB=A1=E5=A0=82=E5=85=AE=E7=BE=8E=E4=BA=BA =E5=BF=BD=E7=8B=AC=E4=B8=8E=
=E4=BD=99=E5=85=AE=E7=9B=AE=E6=88=90
