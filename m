Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621671;
	b=qrUT1vlnwF9YbodHTC1lCxZiYgAZVhiTQhR4MNI7jlFLkzCFBh71c+PJP3ABHtPqSNfw
	 O+yPRUMME4fT1plaOCp6B6cR5Y6tSDuBJQMBrPDUJnNFLYDpqI3I97p0ndM8iqhYJ0WeF
	 lHkYy9LVBKuhFxF/HAOFejSmf+S+mJkLW5Bpr5UxRpc1Z3ZKgJ7GjSQbYifmHdF1yqcNQ
	 Mx+C/tcGxmkgvzQ/XXQi7eRkfkOyXC5JqLj8iYFFPlaWetjFE8fn6uUhM91XstHX74foD
	 wsAG3dWyJqu8RLmWHGKZoz2cYP8Z9TFYU9NiBTz3I1HcQB26Jumi9hX+JxwH8kO13Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621671;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=QWr9e7xwwzOIjycyXAYmQElox3Ri7OadYWSSx5O7eCw=;
	b=C1K1r97tmeiUQrd21le0OU32q/oyHCq27gWfxMJC1HnGTvF1oNgWJFbMC8G65n4m1YpM
	 aYUK6Z3z3r9Csyymb88OSnfMPIZ0WhtqVjNdivoTy6iqeVYh7yms8dtbnSxDPus9h8gak
	 0G4eqV5JAydK84lU1m726wK6kV0vAM8zUdhkEr+py+ySGZIsSo9x4ZbTNB6rLWWBa+u4F
	 33FqZzCY5oZQsFmD3XLlShgPdLPfrISCroh39jlgdqbffjjDE9krDy3zSP8ilwHtAsyj6
	 c0XzhuwcMu/u1rF8JdHaGGo2VL3WK7vcq677Kz7r55QtD/HdQxQl35Xuo4nOYbUDI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nJv1x53Z;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF6C60A3808
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 19:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF6C60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nJv1x53Z
DKIM2-Signature:  i=1; m=1; t=1797621668;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:pddEo5DKAzEoBhqbo1XczZvgSMOL
   nlaZmfhF3AGOM1r2iX1BLg+WALVmRh/k/nPCrpyDVtz96YrwUtbT9xSKSJ6KbY4VzrjLaf5yGh3
   fS2EfGZsCyoNK6p0Nurc0pehFFfyYr5S5jsVhsleDn+NykasAyxhgs0QIuwqnTu/MByvLnEkcLF
   E+gFfoj8Z8A5flLje4wnjzGNmNwdI9Y60I7y98MzDsEtMc5mYXaaFb5yh7wbyrupM3C28b7ImiK
   c+qj5qjKfnFSOwtWArww2EOYUMeR1drnNquO6padJG5/QM9ErnuqEuGKGXTUSuLCKETM6XcB9mY
   YUtgMLufFxlndA==;
Message-Instance:  m=1;
 h=sha256:
   BScAc2ruiGzaG35PSNhzY25nRVHCKA/IwbNkKj+0zVc=:
   pNNNm+4ks2MQkvYQCnl8xkCMjyQbMmQ83V33sR5UGGY=,
  sha512:
   FFVNYL1F2N3TNpvDTysbVBRrNBqvMX6yKzW/mxbotIFZ4edWFrjJ5zsDU+YTkG6OeZKf/zrzv5/Ssqr0G08sqw==:
   agGEZs7LBOgGhZPEP5qme7XLP0ri7W/A8Q/y4/h7Ma85+51e8vaa+W6qwTZFY0Udxeaoz6GCVuzMwNjGAYBL9A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797621664; x=1798226464; i=w_armin@gmx.de;
	bh=QWr9e7xwwzOIjycyXAYmQElox3Ri7OadYWSSx5O7eCw=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=nJv1x53Znk/9KF1BIcqAd5sx4oPdm4Hk3OnrvrBfSvGk+n1vruZ//4M1FMih8q/K
	 Q9xIQBPU6MqTgZKhDJdnEbWcPgMuhE+NFUBfJgak7Xfp+7RioLy4HeSREmeoLDFyN
	 SSLVRyiozEe7YaSoUZY8RlMY5ElNmdLkfF21yhC83s7nViKf4XozCxBdzRbISqd/U
	 5fldyXLhg9jFX3n9pMnQwP1DtSQC0aFoENTh+J6ly7f4V1kyzPk2MYNY8ysC6l1b8
	 kTF3SUvTPcFo4SZXlZIHreG+LvQUESibZxRMitKFVC35OejxWw87xkdybJii78E/O
	 XkKWwZj6iYoyqAk5Rg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N1Obh-1yP4xP0HF5-00tBC5; Fri, 18
 Dec 2026 20:21:04 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: teolyub@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] platform/x86: dell-wmi-aio: Ignore HDMI Input event
Date: Fri, 18 Dec 2026 20:19:30 +0100
Message-ID: <20261218192053.26426-2-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218192053.26426-1-W_Armin@gmx.de>
References: <20261218192053.26426-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:bQSUfhoF0wWFCkoQm9h5By4DKgvi/vXpdyFE79NXbJ0srBKjtAH
 byRdg0fv9xYlxDaSO1GWZkyB+MeqAy2FvF+JKdZb5vu5d932frzUh30UoOHIdnpxBSNq5nt
 2o9Tdbri5elkBXzHKZTyAk9FvWjrNzcaUbkZYDUoYKtrCfe4Ei2cHhx0HyCgFX5kmul/fw/
 E5YG2UIb1D5FUc4pPiKSA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ERqyw/T3tRs=;EkRh72PUD0X++uGiyIyKjlcuKwQ
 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
 Pym+0XuRgiPGD11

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

