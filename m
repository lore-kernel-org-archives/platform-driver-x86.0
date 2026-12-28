Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491289;
	b=FXczfICqchTR+21ePdFvI9Bj6p0BPPBVkjhebvqyGSgyiQisDJGcAU9QvDY12qbHu+TA
	 4/cD4LhLiIWN/XqlX5JNmkx7cjNBvZf90s8PJI5jHLLd02y3EBhnGE7rHNSWscXvj5AE7
	 GFyVMuasJeZXumJ54ylKtWHSaIcRnac+pH+745l6lXaGxG26dmpMSWht0ZI9MLn9z9WOI
	 TuCS/qYV3QxdiE9Wyu/LEH24qVDpPbdri+K+QfUkpfYHbb1IO4e/5azPvRYqzol7jEJwr
	 xkvzkNBs1o1CsGsbbv3IoddiO/8rYBb3U91wHFyQhesmRLP95QOf6LmWdXQ/Q7hP07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491289;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=WiD5oEythhaiCgt0GwpZqh9ZTIyLUHa/hKzQkUhSpfA=;
	b=jCXJ9eOAUgyOKT/zJJDZR+b7PZwe6TnpyYKyImPXirBsmQVJLlUrq19lgt+DSWHuwm5k
	 LiqQOrzfIrSVCXVOJ12r/SOdBF84WeCgMrwKPePTdJMfUzDYCMy6qmZU5LQ0eblrxOLj4
	 GHrRaSvRzEMfS++xDKTSULf69e+GuqrtruKgpC3yIuiVlaPo3krBGBK1XxbRmXBT1BFNY
	 lq79/lN2z5NTDN7PlTfl11+14aBXl6P+JET3VJKoDFWL0xecQ8SnSUaEBzOyZwrmIxE6E
	 YhmgQujcr5eV5DnS+JrXPhZP+IFLHcZrcZudQRwO/Onmg+/XUyRkFxqAU03PjDUYofQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GwJ+5ML9;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5A6606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 20:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GwJ+5ML9
DKIM2-Signature:  i=1; m=1; t=1798491286;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:hf0zfFXUfIHtCb4FRsm21krEoI8o
   25TkUIJ1EcQ5Oyywuv8g/JrvVfPyKwlX2iLReKHzyrRxKoZ9qlJfPdVsw7YTwWXzyFNJMX8zGlX
   2RSYABVSMtdqHOBRv1JZHJcRaJUKYucUzKqS+n4z0sbBxrBxoB2Lw0cnmkldRpcVWuQMyBvsg8G
   uXWU3vEItbM9kWsUwwe6lQRz1VSsPpiJ14HvJDk6xEc0p40/ZFSJ28DzDrgySat8g30HhGiYRWu
   vNiURMQMogLdrI/x84nG9lfwS/wKDM8swQE3BLlNm2Noe7uiBHl/kMb7RHGWeNX39q1BvaK37kn
   Pz9g8D7kz/AFZg==;
Message-Instance:  m=1;
 h=sha256:
   fsd3jl6hCcWAiodSe7VFKccGHhMlMRFqZ1Z+oMx8jBE=:
   UO763EISzNlIL08cwnLd1vbTsNdC5bKkCs0PXOhVlzY=,
  sha512:
   eVy+TsLyvHs+PLHru0fPUC7iOToco2EFHv0H7Tx6YbNb9ZooO/xsbjL9KkEO2VGdJ6u66zN5hKscRFQlL9K6vw==:
   /KlS8Z8XFNPZsW9qyT036SvmS27S6Z19U8se7Y1GTbmOb7MteqZ7HQh2Gj7UrwysQxB/M3C+nYXKhQMzkUho9A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798491264; x=1799096064; i=w_armin@gmx.de;
	bh=WiD5oEythhaiCgt0GwpZqh9ZTIyLUHa/hKzQkUhSpfA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=GwJ+5ML9ADurpMZfW71svBGUDtoFqYxkwx4fBbkBWbEEi7vZYM8UajyeyzvcpUDU
	 Zegk0XlMHO4Xp7+4c9lfQyCb0sHOzhq8X9Yo4f3wFXG/YgzNpDm+MdgJYgP9FLFPk
	 UPdvPuqostfpCA5gDQkmZprXGtFZfxpek0EFoGwv7eOW6H+m6slj1SptyBhe1JBy8
	 EI75roCbuTbB8XcgBxujb+GokvGDySvBcWB9M6B/lTS/tK0i93OynzsVDNqNIcaOK
	 tn3FEjxy8S8NjwofUxlbXDEA8lOTZWLtuwytmaryX7nhHgK3W8ajaZlCByEWuLIm0
	 CNUmHHLDUCNuCt+oUQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MxDp4-1yWgTA1TE8-00w2g6; Mon, 28
 Dec 2026 21:54:24 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH 2/2] hwmon: (hp-wmi-sensors) Enable support for autoloading
Date: Mon, 28 Dec 2026 21:52:15 +0100
Message-ID: <20261228205418.10433-3-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228205418.10433-1-W_Armin@gmx.de>
References: <20261228205418.10433-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:6xuXMDRBUkOYz/spbJ6Uf30Ka1ZZF0JKl8gURE3Po+MgkwgupIE
 LyJt2SrL6fX3yFdIP6wxi4n9NJCXwNjDbEJ800+o6XaWFENg8+OUjbog8vgG2kgmfce0vG6
 m3bWehzi+SNOMYx3vyRKDu4pqQDN0Um8q540MQHWT4iGjnC1HlGp/ziXhU52uhECWSlSfKp
 li3yGTVukdmAqthAqgMpg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:lZGLjOQevXY=;Y12SG9nkH/cqO0NVgOGOdjmt93e
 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

Register the WMI id table with MODULE_DEVICE_TABLE() to that
the driver can be automatically loaded on supported devices.

Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/hwmon/hp-wmi-sensors.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors=
.c
index 7e0fe4e52ed4..082390e687b4 100644
=2D-- a/drivers/hwmon/hp-wmi-sensors.c
+++ b/drivers/hwmon/hp-wmi-sensors.c
@@ -2047,6 +2047,7 @@ static const struct wmi_device_id hp_wmi_sensors_id_=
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

