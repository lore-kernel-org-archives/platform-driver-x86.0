Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513128;
	b=TwW7+TcP0LsEJMPFRogWwasuWfBlQgdj4HZmjIIq4au6gPMlQNK71GMWt0ZaEM5C8gE9
	 H+MnWpkshOwlaxJodpand0xZqlIR8LkQ0NlF8TRI+RY0sDmsBdqxvq78AcnXMPiIuTKAl
	 cmcNqSIslYZoRyoqIuEirKABiqh0hHtGeVkiPQyk5XW5eMSiJNwuPViSYncQhY0/QeMIC
	 nglzm4DKVJUcFzdXPA8LiL9fUl85PZighiwRMyw/KUjSSih8yo6XIc2qc73/6j79v9L/x
	 YKDbX4oaCEPdiQL9BuqhIXVPP/sJlF502O/cm7bO5wGR0LdsB0viFUNfY3CbqGNWi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513128;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=bfJ2eAIIDpk9SRBdq16Fz9AnD9TPzqezRohzMTiikeU=;
	b=gxeaAbCuQM7Lhg4eP11Y5HqHlAymT5rniql02rvD77Cy1kh8y0U+GBx9Qg3pgsVGgBZX
	 LrVbofCaJNrvrdLJkPdEHEUnzLziGthwqZMqXtkPJvVPaNagqnOblckf1rbiPMUH23hij
	 RkOxMAvqpdTPT66nB6XranVcji55hUAbVirMCm1wDvYxRrfhWaioqippd8KX2V/3S0YTq
	 YK5rjP8vJDUb6S3CAP2lw9/L1ej3um4yWZ9qVEzrD9P2p8PaLhZQG4o6F74HnCaNH2wJH
	 WBGJJPoEDwYIF7o/KmGJ6gztqBe2dyN7rHd8lyCjUz9emTXg+XC28cD2Dbl44M5vDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=j2DeZLEB;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDB7606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 02:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=j2DeZLEB
DKIM2-Signature:  i=1; m=1; t=1798513125;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:n9TiFBrlXEvFkHdsYTYjcb5sXd4d
   YF4KwG6WI4BNxzxQNRLQ9pCItThiUZmghTZQbzpA22CKEZ2TtYjlcE6cYaBhOYOybdEX0RUmpd/
   kLKywPuil7RtamPZ9Ux56smiwaJm7ZjM87TZ1wgfSCJW8evnEwDyJ8OP9Jv4lJx0NfO/ODIvBA5
   hOwbPkdB9v6sDU+hMW0PI8Lc0B95igK4N1NwviZOXcgJXWvd4Ti+xiWdJrSGPZEOYlkchxeybrO
   OT4jFj66ld10hYlbjosRa7Ngr/0786ZadIkNYyADTss+UJxlgVGSaXNkmvovrfP+H/6C9cXDB3Y
   GcmI1TIoagx0eQ==;
Message-Instance:  m=1;
 h=sha256:
   HR46tqeI07LaZeyoIeJIbE0TTU1rWwyhawn5MX16nFg=:
   ZEcnIk7lm1Du1VsD7o3J/fMg3KURy3fk9/YXYRaT92M=,
  sha512:
   g3xKaha52lfOjwposL4U9wktsjv/y43fr+k8sDk/D0q19ayhmXdI4bl8JEOeYc1q4KOcFGX6Rer/y9ttcZRKig==:
   peaToJZj15Q4Yg/eOEp2/+V+HFbpaVn+oUBOAo5/7qT1/WbNvoAU1iBbclGQEItRCIQRYq+bgImul2U8x+gOpQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798513102; x=1799117902; i=w_armin@gmx.de;
	bh=bfJ2eAIIDpk9SRBdq16Fz9AnD9TPzqezRohzMTiikeU=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=j2DeZLEBo1Jc1IqCByPPkmSJi4IctHU7pwO0AupdyJi76UdkO08hYscZ4aeJSHjZ
	 pOqmLH0ZB44JnXUdy0rRqCKN95+hv9wWHjJlE40gGVzGJaYh1mPSnReF0otPqRRVV
	 S7RjIwxW1vKcEMgmNCMG7yDk5T61Ygdc1s4UvFaa8vin5X+z34b0hpfg02D/bM+3I
	 1ZNFWTO61tYAdjqc4WRjtglMya40vfOQ6hvZ/O3A0hnD3Zs5sEsm2S32ZLQcxNKWX
	 B09g0j2IPOufcMIiDTqed1eeBSbs1ZDjyBoDywyw4jFY2XRu8DXsBb4TeQRmMxPFe
	 XZn4uDmul7AuX7lUww==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MDQeK-1xa6Dw1pl0-001P6Q; Tue, 29
 Dec 2026 03:58:22 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH v2 2/2] hwmon: (hp-wmi-sensors) Enable support for autoloading
Date: Tue, 29 Dec 2026 03:57:19 +0100
Message-ID: <20261229025814.443870-3-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229025814.443870-1-W_Armin@gmx.de>
References: <20261229025814.443870-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:sL4j1Pjrl7JTRW06QAQxogstuVnwbuJYoISxxZWRbE7kYUQiWpx
 USCd19ZJuI+AP8hm91tXifGg5TQ3REIIRI5q06831RFL1F+p1KCoLW30X7b58bVkscwaxdM
 4wIhZ7W/iMkF/DVjNA/Ul+2Ne8dFgioxujleHvlL97BSz2OtNIFz1QlSqT2g+sxKSwyq3wT
 UvD9FUaU3CWTcxF3+fNGA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:S6lINFMFOSk=;DH35CHvkJu610HZ8BQSpC8FHVSc
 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

Register the WMI id table with MODULE_DEVICE_TABLE() to that
the driver can be automatically loaded on supported devices.

Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/hwmon/hp-wmi-sensors.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors=
.c
index 3a97b054994f..85f955c42890 100644
=2D-- a/drivers/hwmon/hp-wmi-sensors.c
+++ b/drivers/hwmon/hp-wmi-sensors.c
@@ -2050,6 +2050,7 @@ static const struct wmi_device_id hp_wmi_sensors_id_=
table[] =3D {
 	{ HP_WMI_NUMERIC_SENSOR_GUID, NULL },
 	{},
 };
+MODULE_DEVICE_TABLE(wmi, hp_wmi_sensors_id_table);
=20
 static struct wmi_driver hp_wmi_sensors_driver =3D {
 	.driver   =3D { .name =3D "hp-wmi-sensors" },
=2D-=20
2.98.0

