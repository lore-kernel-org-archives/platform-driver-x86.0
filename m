Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774909;
	b=ajhhBxWetdIh+qEYcRXjzywL/VhQqhPHqnL5ASPyJXvu2SuWTBg+8Y0mdZiT8P+IHBWO
	 cLMx0+FJ0xoJtVgPLnghBT1OW1kiP9Pp4Rhe01UQ++R6+tLZLLjGFE0cG+nlQ4F6/ziNc
	 5V1bxabA+zEeM0odcGeB9+cS28PmRytOZiCTXUwhTH3WO0APzk/HDh4kA/sW/x0RXWgvR
	 Mx9KAIHYiPHcHlxjX0b/dBNXkBX38NUGeSxQ1Pe+o21Ark2cXGrcb3rWdJvu5mP0jCRc0
	 z61K7ZFgXQYlg55DR6ART6rXYCnOcW5zcsX6R/qkMYbPVH61wqtGnh9I51MZ0KO1PQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774909;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=Bp4L8GAERp3UxTNQAdbfENfilh5KQZx3+Ar2slXu6gg=;
	b=dfBFZ4PCa6xkomresom4DVMPbR3kQiQQKrsvMbifsQbFlGrOURZUlaivCIJd/Co0TYh2
	 pVMroF5r5ipF55gi4lCtZ9iyaH91EXhsKBeuiQSZCRStETyrAqZVurwyzu384g+qEa4NW
	 k/7GWZjj7yTnjmAD2iMrsJHq2hdE9BWAKLABj9Cad8/LdFrV05JurRm7i/HI8zrdhZsQT
	 8EzfKuXU21LHhi80w3OzlqksKSXHZtXmOKew59tTL6D7/gOFiwpgRzIdaT2B6uE5RXKxn
	 dAPgRIoBkdFAdR79bWNqMN6Y5GgPAqOAGY0gUN7t33gEtioMVhTxKcPoUCv/tfdHsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=OwdeRSvV;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B82606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 00:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=OwdeRSvV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796774907;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Bp4L8GAERp3UxTNQAdbfENfilh5KQZx3+Ar2slXu6gg=;
	b=OwdeRSvVNqVr3DsQqDRoFMUgcqvAON99ML9r6Iw/4J+aHG0f2DdcddSmHL1+zNYb8Meeew
	/ONvgPY79NRuN3U+ROSRAtGJx4lrOAU/ObEz0Qlbp5Lb8B3F9JIpFrk5rk0OXW2j6XZYhw
	D2K0DJMlIYz/LKjIAvW/jOjy2SBCH8PLWgcz084EAX4tTVGu7v0DrBJcKbvpzd0c6IMe5m
	3agogxoleJmfllRIgZnfG5gWgvDFRJmBuNmg7Eb3QhefLfXzNSJZ6Mh1gg+1AL95WVVR4q
	n0pyvcVKLjW5DunamXu6aESTuciwC941gy+GGYDiFphkS4BLhEHG7BbvTCoMVg==
X-MC-Rep: binary re single
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012021.outbound.protection.outlook.com [40.107.209.21])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-191-wIjzHm6_Ms6X9V0FbVOsVw-1; Wed,
 9 Dec 2026 00:08:24 +0000
X-MC-Unique: wIjzHm6_Ms6X9V0FbVOsVw-1
X-Mimecast-MFC-AGG-ID: wIjzHm6_Ms6X9V0FbVOsVw_1796774903
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by DS2PR84MB4069.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:8:2b9::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 00:08:21 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:08:21 +0000
From: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>
CC: "hansg@kernel.org" <hansg@kernel.org>, "Rodrigues, Filipe"
	<filipe.rodrigues@hp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 1/3] platform/x86: hp-bioscfg: Don't truncate string values at
 511 characters
Thread-Topic: [PATCH 1/3] platform/x86: hp-bioscfg: Don't truncate string
 values at 511 characters
Thread-Index: Ad2HcWILMl+CKhW8QYaiaki6/btkiQ==
Date: Wed, 9 Dec 2026 00:08:21 +0000
Message-ID: <LV3PR84MB3477B192FBEF8E19FF11E544F1552@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|DS2PR84MB4069:EE_
x-ms-office365-filtering-correlation-id: 0d528a4d-47c4-4983-b989-08df55888908
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261009221227099003|261021121427099003|261009223027099003|3023799007
x-microsoft-antispam-message-info: sNqUhjPOZ6c643PaY+fx6dpNIEkp83LSEXHP1xXMW4ilBhmdz+73+nKHNsp6NaRxxJ/1k4qGY2R9i7Er4bPtkbBDtmdXGFZDTY2oejkKCJo+mWXcjG6WKMfe3WRTn7aeQN2myBNp+hPAgWhd1o2HUmlkXdAL4ObIbDe7EfvolJ/lisLMDrspVRp/NYI8JeTQ+k/jIM6aRG8OvIRuLx5usJwXCZLyo3gvTNknbkIUi82wJkI0Lc1iHrnyYvFuL0t/C/xlr4lTj6M9eixKUlQAP1eNT4CtFMR5EmFr61PrSqRYeDhS32X5LZaFUI2ih9Fn/9rR848PgxbWCkJDtaqpNWfSqK665k2hLKhLZOACpgJwhOnPWJQXavH6habf2cIxwebTKZA8MipZhxt+6pYGoeA/FeXTGuB3aq8gNoBK0WPZVMNoqnU6yKhO9aHXyuQ1in3NOZmIiq/SomN4hbBLOQggPanKxd6qCH+CNqK1EQfoEZxfqBQtATaqY8JDUOAo14Ty8KqqFaj+GF3UL7CQPTDMDkYps340uGVJyW32FFgz+WugsLaXtWT8Fm5tnD+l8Ro4b25Y9bxdpu1/csIRc3QMYE9HVkSPx+AufiR9B8niJj0aAtzX5AGQvv5VujzgR873F63uuez+iQSOVfKRMxzT3ecfK3JxttoKDIM5pvH+xeg8awejLXiJ+0ybWLtRamB/huPhO4xTREU6mjcjE/cNjJHu6Ln8ZetyZie9Arg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261009221227099003)(261021121427099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mbPKbpSuE0yk5GSmJ+gaBTXiZWiaVn9oEGMhvodKDQ3MGCqp9DJd6W4zqxa7?=
 =?us-ascii?Q?4uWbbRRb+ak771z+bnQGxOP+goAgBUwwR0Atfq8DbYskSzqRjj4MGIsyqbLz?=
 =?us-ascii?Q?mvGODTDrpTP/r/KBWJmzBzwaER8lNoQtaRwPN7eO/GMLMnaPR9kcbtS3c2KX?=
 =?us-ascii?Q?tuTcdK0BRqThBNnv0nps9z8CHFlUCUgYYoCQZ00Nh+Ot0hIytLjdVsOOT2UX?=
 =?us-ascii?Q?shF92rnKCOpn3ny5XMBVpYbcc49G6JVSDrmOM9pzqZJxd9YsgLCuX1fLtou1?=
 =?us-ascii?Q?7cf5F9J0GoyvGhuqobDPVR8+dyuavBHUathfUzlQLd+K6/B4WsRo+XYvEJzu?=
 =?us-ascii?Q?YofZeNKPyAWyXPx7YT2H50l6C+JOpP6e5WORaEuF+GdQZSndcbEsnQ3ZefAR?=
 =?us-ascii?Q?18P73XKoJWlzvqOlzFs9i4nIfWGhjVFN6hIFamNfEQTkUp5MMnnEcJnmz9PU?=
 =?us-ascii?Q?W280Om/7RIqzc9xorhWq02qPm/jZADXXlDtWASsv909i/wAiXYY/AXCmLWRb?=
 =?us-ascii?Q?McdMU+nQwWHzjqcaoSf9uC0m2oSL/gd3SMhSwMd34Dwd/kPKlXRrugBk9JH8?=
 =?us-ascii?Q?/rHJUvblP4vSqf4JVBQAZBHZsRLeu4tgvwZonU5Uc2ZohKpOWwKAdMJMnu/J?=
 =?us-ascii?Q?0D9gMdZ1h0liaQjUuiQUQvUBpfW9RX+YAdTe25OgUe9/pw1XrsK/lL/9c0Ys?=
 =?us-ascii?Q?2w5gdXBcfvs8HIhQy16BSMVrGvshWuKy8tAuG0GBkzKBHqcCRAyf9jGTwlGQ?=
 =?us-ascii?Q?hO/o61CnDIxcY4B6ellfeavcE/CTLraVQBDFqooALr2Q5BBoB2N//tnEtegP?=
 =?us-ascii?Q?an5zWLP/YZTFAMyEcK5+QBQC6b5xouXc7KvU7bCCblWxyeE4m16Q7zmwU1XM?=
 =?us-ascii?Q?UmWan8AMp/YcOAkb8DKmZBI2HrCR9EbSSZR3urtaSVaGA54/qs3ENWVjpL1l?=
 =?us-ascii?Q?BH7cmaiRynBmIX8AhZ8CN2Cbq6l8/RO1P433xefwYKxz2llUkCsddEO5O6AZ?=
 =?us-ascii?Q?I3lk5mGLwzmBUDZ2ubeGroHek5a7qz1nHay2cZ65YEqyljx8/aTypxIt3v0V?=
 =?us-ascii?Q?SRy3KxP9wga88kjWui3Krf8yVixgA+ZylEHScYbfCLMwvDGmrEbu2wfi5N8E?=
 =?us-ascii?Q?LjAkf4e/53B8rGaOUlsGV40hqhBsZk+y4alEgwkHgZymKFFqRWxo177xauvI?=
 =?us-ascii?Q?n47EfdTlVPARci+gd0uD5aUbWRoZddfAuiPgZOkldtSJbFbVbeaisv8g9us0?=
 =?us-ascii?Q?V0jOQmZ0TErYvQ+l6ldx3bNkKbgaR549sbI2tjOwt8VX0TT98T7X14ulB3hF?=
 =?us-ascii?Q?8OWH5LNLt7oXThkhSXM1vuNUAqQ3UKXza65l8rBzS9ISTfrNk19pP40buehj?=
 =?us-ascii?Q?L8J3nDVe7OLpwjBXjECO5qVWOpj3yIIaJ07CccY2v2c20G/W7gfSVOnFaPUM?=
 =?us-ascii?Q?1Tx2JF+zo5yas6rvzHebojursXUzhWrDE82oPiOvH31mDHr11dE3xAtY4Ft9?=
 =?us-ascii?Q?Ei3lz5jkQz3qFzT/O5BLp0KeYLRbAiBvpnbGBtKardz3uwHyMww0nApGzktM?=
 =?us-ascii?Q?pwanaV1bglIYLowFdyKdmK0GMeXzpRqgW8PWwHwP9gSarlciJaug1OnTIjHx?=
 =?us-ascii?Q?cbY+mrjcYgyfqqV4eqINZrEN2jHkPTLkVgS3cTMUWjky9aXQ3Cs9IzR9A12U?=
 =?us-ascii?Q?pnspXX8GNph3IJtkE3BbA+UJRH8m/gV4G9ZocsJn7zMbE/0i/wZMh+gMdcHI?=
 =?us-ascii?Q?jIP8Z63YJg=3D=3D?=
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: oET1UljfWdT/tfRi/sawAuBcJI4y6K1FwFxcPz1/L09m4sHeb92si8SV65IRZt2/dAwZoHb0LLolHmtwFls5njsq++cxZlgCMnYTDCNgMdAy7+gN3afqZIB/Evnr+FDeh5Nro20uzcOSFjNky2CF9L4A+zamXcS4HqtAw8D6rsw1GEU3jELwzuZV0SPmCXC04XMlSzTJAfcGKlSi8PKYvi6a9DwnURRYkhTZ+e+vw8Htx33USqLHj/7krmWlohFQVKtfqmLeZ3CmnT1bSfph1oEsUVf5EiSTYttCL9FPHB/sigu8+vXrbOsSotd9nI6tzGQ5PMn0v1NN7ch/YMiS1g==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d528a4d-47c4-4983-b989-08df55888908
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 00:08:21.1743
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 12fpHYS+mmuh5X0EiWOpYdRuW5lceN+T9s5Rl+KOv9usrodDU47WZZJ6U1GtcU3LnDPWwoRM7Brea4TYkL7DIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR84MB4069
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bNFBbxVA9Oe4tWd33luADp6YrB0fs3lr0fVGlNdo-GY_1796774903
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

From: Filipe Rodrigues <filipe.rodrigues@hp.com>

String attribute values are stored in MAX_BUFF_SIZE (512) byte buffers
and hp_get_string_from_buffer() converts them through a 512-byte stack
buffer, so current_value never returns more than 511 characters.

BIOS string settings can be much longer: the HP EpSC certificate
settings hold base64-encoded DER certificates and report a max_length
of several thousand characters. Reading them through sysfs returns a
truncated, unusable value, while WMI on Windows returns the full value.

Give struct string_data its own 4096-byte (sysfs page sized) buffers
for current_value and new_value, and allocate the UTF-8 conversion
buffer in hp_get_string_from_buffer() to match the destination size
instead of using a fixed 512-byte stack array.

Signed-off-by: Filipe Rodrigues <filipe.rodrigues@hp.com>
Signed-off-by: Endrigo Pinheiro <endrigo.pinheiro@hp.com>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 9 +++++++--
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h | 5 +++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platfor=
m/x86/hp/hp-bioscfg/bioscfg.c
index e6b5489aa..1ef0388b6 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -53,7 +53,7 @@ int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_s=
ize, u32 *integer)
=20
 int hp_get_string_from_buffer(u8 **buffer, u32 *buffer_size, char *dst, u3=
2 dst_size)
 {
-=09char utf8_buf[MAX_BUFF_SIZE];
+=09char *utf8_buf;
 =09u16 *src =3D (u16 *)*buffer;
 =09int escaped_len;
 =09u16 orig_size;
@@ -76,8 +76,12 @@ int hp_get_string_from_buffer(u8 **buffer, u32 *buffer_s=
ize, char *dst, u32 dst_
 =09/* size value in u16 chars */
 =09orig_size =3D src_size / sizeof(u16);
=20
+=09utf8_buf =3D kmalloc(dst_size, GFP_KERNEL);
+=09if (!utf8_buf)
+=09=09return -ENOMEM;
+
 =09utf8_len =3D utf16s_to_utf8s(src, orig_size, UTF16_HOST_ENDIAN,
-=09=09=09=09   utf8_buf, sizeof(utf8_buf));
+=09=09=09=09   utf8_buf, dst_size);
=20
 =09escaped_len =3D string_escape_mem(utf8_buf, utf8_len, dst, dst_size - 1=
,
 =09=09=09=09=09ESCAPE_SPACE | ESCAPE_SPECIAL,
@@ -86,6 +90,7 @@ int hp_get_string_from_buffer(u8 **buffer, u32 *buffer_si=
ze, char *dst, u32 dst_
 =09=09escaped_len =3D dst_size - 1;
 =09dst[escaped_len] =3D '\0';
 =09strreplace(dst, '"', '\'');
+=09kfree(utf8_buf);
=20
 =09*buffer +=3D sizeof(u16) + src_size;
 =09*buffer_size -=3D sizeof(u16) + src_size;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platfor=
m/x86/hp/hp-bioscfg/bioscfg.h
index 94619c034..43bd1fc2e 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -19,6 +19,7 @@
 #define DRIVER_NAME=09=09"hp-bioscfg"
=20
 #define MAX_BUFF_SIZE=09=09512
+#define MAX_STRING_VALUE_SIZE=094096
 #define MAX_KEY_MOD_SIZE=09256
 #define MAX_PASSWD_SIZE=09=0964
 #define MAX_PREREQUISITES_SIZE=0920
@@ -132,8 +133,8 @@ struct common_data {
 struct string_data {
 =09struct common_data common;
 =09struct kobject *attr_name_kobj;
-=09u8 current_value[MAX_BUFF_SIZE];
-=09u8 new_value[MAX_BUFF_SIZE];
+=09u8 current_value[MAX_STRING_VALUE_SIZE];
+=09u8 new_value[MAX_STRING_VALUE_SIZE];
 =09u32 min_length;
 =09u32 max_length;
 };
