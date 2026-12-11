Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032132;
	b=fmwE9Bl/HGQwjg7swie+k7m1Ruy1OpCDFTloP4QCnTj/yUYWz6E+lon3cBiwA9UfRKLc
	 MmA2xInT1+nuF6VK12p3MdWekUAlxAgMyRwBA7zxT4shrI42I5srKSMMe3/mRvp2fyGAG
	 Hz2izKWPpjE+ub3GkqU34BQ36XXJ+Wdyw5dubkD+pOvhwCsfsEtDRAKIm2hLufmymmQ+n
	 C1gWX51PU/X3frMkUShkeHjPhPWClEEyBv8tv70NWBKP6M7hLHO3x4v0bUv0wj4xGJsno
	 9/zAQ6GojYHZmpFkn1U22nBGt9FLF1TYFkUtNxhHyywBmsq60vuxp/XflH/PDS3EqMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032132;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=QWr9e7xwwzOIjycyXAYmQElox3Ri7OadYWSSx5O7eCw=;
	b=zErOqi9aitQXzaIKCsZHxJvm8Jy5ss62xx57/mk7I8lsVI/QRSZT6oxxyJ19pDI4w2Yc
	 iK/2Xp2qQ2XfceQc/zMTqYA9/MpUu3tBdaCGJoxB233GgIDvUfplOfANSlEPWsozmlImI
	 zbYRKX/rWUVEa3l1ey5zSgTW1pGWpTQ0zZNiZh7mW1jz97OXMC5JL88ho1tOsXU/x6/5/
	 KEBS/+xVZmCO2zkICJlCNeUf2h1jDjxZ2P9CMmWMGVAdr5LImuaFTxxz0KCHDNXHhij3T
	 QMwzR10jvxFWj2fa8EwPTU4kdFD9JBa45KUxTj9lJk6o5AwIV2i1obj4/vWrcyB7thw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cXRrALaX;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E202606A334
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 23:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E202606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cXRrALaX
DKIM2-Signature:  i=1; m=1; t=1797032129;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:qq9SYhD9TB7IJhhfXpaBlzvHJQ/k
   PDOU0FEV5huDZzGeLNSXMGIra2nkJDL8iYlnATYUSYX/BwUbzaCVLKB6+pebmXm3/ALcpsXNw1G
   ph5Z1p4Fu/IBjdUv/QCdnGJMhQyhb8p+/tme4cDs/yU+nwg2vLr8EAY6Hb7nGCDeblZ7X6ERqyP
   xpMpAPoOxeDtRfEsMUWKDugBg5SK4rWIdsPjAXjQFHuCWrNKyT69o0IoGIbV0bqK2ocqwu1PpMt
   8fw1IEq6+GBAIta6OWeZ7+cXpif4MASqESzmFTN+lgWvrE3+R9VgPBWu3LmNLb4UMW7eTP3OTW+
   ssn0ILeW2TjxHw==;
Message-Instance:  m=1;
 h=sha256:
   kGGgmJeD2uBFU94heZip1FS4Mv7pcYRGJ2m1uQZwSRw=:
   pNNNm+4ks2MQkvYQCnl8xkCMjyQbMmQ83V33sR5UGGY=,
  sha512:
   ru1CtZy0HDnytYsIW763JsGTN2lWKre6t1o70X0Rp299NnDV8PH5EADe1gqttOHriM7+0cLN+JGFIfg3YxQbRA==:
   agGEZs7LBOgGhZPEP5qme7XLP0ri7W/A8Q/y4/h7Ma85+51e8vaa+W6qwTZFY0Udxeaoz6GCVuzMwNjGAYBL9A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797032122; x=1797636922; i=w_armin@gmx.de;
	bh=QWr9e7xwwzOIjycyXAYmQElox3Ri7OadYWSSx5O7eCw=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=cXRrALaX9/HrvgGoYadsljZm41odmlVlKyu+FTxcIGqRAwON4EQlFJoQOBZpa+AO
	 QUgr7PfjE+kf5eevCgqJrKs22UloQYMUlkXz46ChYklOHGXNcnWVYl7gXF3X6aaSn
	 W2S3n9GA6tO+IQ37NWQ0dC4YTOTrLiQL56Q3cfqKCj+yDioZb+LLorRpmYhulkioS
	 e4KEyYOzPKz6XAqyd7DdAIlUXbm8NGryVQhP0GXAw9oM9SFPBwnE9JSeGyHlFbYIq
	 JsCIu5OtTH9yJZAlIDYE5AhArGi3Xa8sk6cLx2vajv9LI8Wsk20j2pzO12pQbq59D
	 1EpiB4RtXb3agnXy2g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M6Udt-1xVqc42Bb7-006ssD; Sat, 12
 Dec 2026 00:35:21 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: teolyub@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] platform/x86: dell-wmi-aio: Ignore HDMI Input event
Date: Sat, 12 Dec 2026 00:33:28 +0100
Message-ID: <20261211233511.988410-2-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211233511.988410-1-W_Armin@gmx.de>
References: <20261211233511.988410-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:fgW16mOT00T7lI4/RCmYoPbF1uyNE8Va/id0/n6IhHEXa/6VQeL
 e8VKDPOG3M2FgnvYiKGhtkc3aseXZkBihEbagAeiVb4uZa74eXZMqw8I31sqGpkXgDjXOL6
 L6+VZydxZAB2jbsuhq0x+TSfulsWRpuSeIl6q069GBKlP7z/9L0FGoQKxT9eWOPOEyjKDO/
 YQEWVs/fptkSp63d8vwhQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:1J5FeggtxWk=;0SoDxjG1DpIHJNLxjpEumtzhzDl
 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

Event 0xDDF2 is used to signal that the HDMI input was enabled.
Ignore this event since the feature seems to work fine without
any userspace interaction required.

Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/platform/x86/dell/dell-wmi-aio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/dell/dell-wmi-aio.c b/drivers/platform/x=
86/dell/dell-wmi-aio.c
index cea50ccac7ea..277fccb0acca 100644
=2D-- a/drivers/platform/x86/dell/dell-wmi-aio.c
+++ b/drivers/platform/x86/dell/dell-wmi-aio.c
@@ -53,6 +53,7 @@ static const struct key_entry dell_wmi_aio_keymap[] =3D =
{
 	{ KE_KEY, 0xe006, { KEY_BRIGHTNESSUP } },
 	{ KE_KEY, 0xe005, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY, 0xe00b, { KEY_SWITCHVIDEOMODE } },
+	{ KE_IGNORE, 0xddf2, { KEY_UNKNOWN } }, /* HDMI Input enabled */
 	{ KE_END, 0 }
 };
=20
=2D-=20
2.56.1

