Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864077;
	b=RmpgIhI5KemR8BBY9RWBzn26dDBeGZGA2IGbl7NQ+VuPlgEyCuY1vcPtHCGrz4M/bsya
	 9ZCVTRWw60qB6ODg2j/xMyABsBOryTZZGv7bycR3gHh2TzwPRNtQhHmH0qJ878HmYSz2K
	 pvM8HKNKhJDYxlZc9WpIoBwhjnOYSXaoVoIvHD8T08FeHmq68O1uDDmQoEYzsQmRgOKhH
	 6FZunXv/9BESWbRLGPJaDB4ICpXhTsE7XeEZDvHLm0pOoGDEukx3gXwnBYi72oiiyaaCh
	 QdJmJn3e4RmDCLfU2gd/ifLpmJF6jsRbZleX1l2gFQfHfSqGd8jkxWhL7gFQqAvwoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864077;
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
	b=VLdJcvrf8tpN/Aw0xtNBR8revga3x3jtQm9PUPDj91l3axoK+7TDKz8wpTkMBLjIF1R0
	 DW2rfv5eMuVogSJ2jPvJAIs7uGSdEQ1bOC5ITozZ173B3BeYbiulFSUO6heiOrre+gr6i
	 FpNrEOQUfL84VEtUzFoRiWLhqcHSDf2mzlgsnjVuYVbSIK6FtZc9KGpTPUlNhgrXEQ7aP
	 awMUOn8jYYRWHvNdd/xDc/jh2DFBNtozk6AtR2jXmlG8wA8BVAGWQApIibNDgCEspRSSO
	 Wcwu2kZcG2dBjdcIb65O6DIj24yakb29L0djZI419pW7CsCGN2HvQrjLKSi9csbGQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b="bNjl0/C2";
	arc=none smtp.remote-ip=170.10.133.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.133.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6E0606A334
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 00:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=bNjl0/C2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796864075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Bp4L8GAERp3UxTNQAdbfENfilh5KQZx3+Ar2slXu6gg=;
	b=bNjl0/C2+476Nll88iCaQjV+S4D6eqWTIfYeokWQ+xYdkkX201Nk83G1S39rGcVy5jWYjC
	dAUMBGYN/y0HBPMs2OwrOZ+xLd5R/kNqGVUl/rx2YtZPJx+DPmUKuoMUAbn3rPc0p52JMw
	Z2rHLikuCufnkIFw05IcwUGGzlpYBCz039tx6eo1MYsRQkVM3LXIiF1qs5GnCIHrMU0Y+D
	TtXbcqFgucGGJsXAqtGZBtP9dSzZgBCvMX8euEydF+aIr2vRSVTC1CcMwXfSN0KCM6UYJF
	X208sun1GVXYDvjVf3zK+S3LCwZ+wcUHDr16FUL0kGyLHT0Ix8GL16LwFsYaKA==
X-MC-Rep: binary re single
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010062.outbound.protection.outlook.com
 [40.93.198.62]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-198-KvhJn1_2OPGX_cr2z04EzA-1; Thu, 10 Dec 2026 00:54:33 +0000
X-MC-Unique: KvhJn1_2OPGX_cr2z04EzA-1
X-Mimecast-MFC-AGG-ID: KvhJn1_2OPGX_cr2z04EzA_1796864072
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by CH3PR84MB3521.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1ce::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 00:54:30 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 00:54:30 +0000
From: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>
CC: "hansg@kernel.org" <hansg@kernel.org>, "Rodrigues, Filipe"
	<filipe.rodrigues@hp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
Subject: [PATCH v2 1/3] platform/x86: hp-bioscfg: Don't truncate string values
 at 511 characters
Thread-Topic: [PATCH v2 1/3] platform/x86: hp-bioscfg: Don't truncate string
 values at 511 characters
Thread-Index: Ad2IQQKmLO8Y/9a0QLSSkoXTzIJeVg==
Date: Thu, 10 Dec 2026 00:54:30 +0000
Message-ID: <LV3PR84MB3477B1322907F5C5309E45A2F1542@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|CH3PR84MB3521:EE_
x-ms-office365-filtering-correlation-id: a1a54bf5-10c2-4945-4858-08df565825fb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|56012099006|3023799007|18002099003|10067099003|261026121527099003|261009223027099003|261009221227099003|261021121427099003|261102123227099003|261021123027099003|38070700021
x-microsoft-antispam-message-info: jaEXmoVIgeARph3yHQscq5qOszioQ8mQUzJAKlo//kU0KFLA+N3TIVk4aakBYum4DzOg29YKpMx+1EltsN6uNhyLw/VNNPu3yjNE2HEaK7AGvjoyCcFzWQQ5QnKZwJ3Z58UL1i6fXqYnVnf+ZijxFX+8scQLt/q8i/tiDv8gOiR4GpCPKZqBUVt5ORufHdXvc0kOjFm4qbnsVYxckfGx3Yoev0xusLNFO03Uzqv9ePHCU4F8x13+LsY4QLu9Aj0CpOKjBHttXJFCtmy1p8OfiJqT5plN5cJ2D/xK8O/dKtyZunG4y3kV46REuZHTDQ7OyLJhYSKdyZw686iHbZJNUimxRLFXkLVoWAYAC7pcsuiQmFB1meyJ5AE4Dtt84RW+E/2kVwNri7NQj7geBZnDog1AeRbWkaJjxVNA8pS/gQOqB/Q/tuovz3oPiu0B7i3HIVowhdu70uReq/nrKbQ+aR0hKrP4I9CB9HziaJ47pkKRs7NxyRzypxiDrkIcInCfDi4gjqw90v/c9FFS9YhaNNTeb/3OSq8yu0H2HZLtdKus+dE2CkvQvhTioPXTecNhOCqVlD8m27MfEvc/d3d6nIZcnSFHyun+EpN3ZqgY/LCZuYrNfPLSwzD2HqQTfgT/1HAvWsHtl/a/FET8ldKStUKd4jb0Og441EyHcxJobeHg3yt0MO9Qv//Hb/AvwHubvFw/XCKOWhQW7wafrTbsnApfjCQ1VAki/6/PMhWnU4U=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(56012099006)(3023799007)(18002099003)(10067099003)(261026121527099003)(261009223027099003)(261009221227099003)(261021121427099003)(261102123227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?W3nPa0l2tHQx+7UejvWM7Ngkwc7IZ7M2Gk5dCevAcfV+2PLLkckLqRI32Q9p?=
 =?us-ascii?Q?JDkd9+g1yFspHQOKN36c5/qK4suvZQXHB4B9jKaiQrESiB2F821uj3mVou4Z?=
 =?us-ascii?Q?txt2IUAhuZhz1HBsaJUyeAiUClShB9IaMgWM0VmSHj9II6lbALCpdttTtueQ?=
 =?us-ascii?Q?WVkM75BqyHi8mX9Q0qe/nz71Sz3SyN5RJBSCW1J3XPW82IcsmK2MnDz000zj?=
 =?us-ascii?Q?zjhI1shrLUM8gQGcGwtxHGQJdZ3yz0IWOvbGcJD3aIfMOJoT4vN+Nb6qEqSy?=
 =?us-ascii?Q?5g3hUqKT5hNH1pNyg/j2UD8IzUEZ60t/CaUcBlmCG3svpNwBjXdUjfCQPvnr?=
 =?us-ascii?Q?mm5gDibLIdi+lKFMlELQK/nfx1kHRHgOuAbX3/MAR0Lhi0/4+bbDnt0Vm7Ev?=
 =?us-ascii?Q?9YRTdhALw3kGYfTb42zgbO6IstZKdEK2j29zfuRPkY7vtRNzAm+kiIxH/MM4?=
 =?us-ascii?Q?/0k9GOrArUOajdWgbfOEYbltoCoGvUVQrYVXlCNBCBdx1YfandC5vf9jAX/o?=
 =?us-ascii?Q?3AYY65Cf8KESQcZahwqQ2riq5boqxPI60xEAe1zE67Ej89ONPMARRlohZNRz?=
 =?us-ascii?Q?EG7Q/XYBDelvgM7a4FrLy6XiyxWHpXOxQDrY+W2GDFUym/uIzW0ypK7MOF57?=
 =?us-ascii?Q?siTHotPHwsYCq3wRASQXjvEgu0bbmz5QXnptlQ424kIKKJSm+Xd2q8OtwCPU?=
 =?us-ascii?Q?+viftLyko9eiQNgNQh0/3vdvsJzcA+2V5VTRvnj8zmfTDfkDjvcJrpzTMWrQ?=
 =?us-ascii?Q?UB4KLHB8CeVZN/hFmlZhn5Z7uNdOgpLOT0q1WHlhfXrDmhOHhObSekwiI73E?=
 =?us-ascii?Q?5oEeWOjzsKujVwmZJm6ApGtpFCOQ4WuCiNm158s2z6Sz8nkwZiM+lU1jHByS?=
 =?us-ascii?Q?dPWnpi6iPTzIMcI3LX2Kl6qRRFd1atd65LKRhzqmr0C8IXIaM+x9fK3ewkau?=
 =?us-ascii?Q?VjlKVmlukUDYSKkt4dff7O1jJ3wQH2y010U4nAVtEOjbGJpPVHaFC/FlsceF?=
 =?us-ascii?Q?u8i7Gs4z44zd/AMe9XLzQRmN9IVhclQvfUBJ843Vfz7/j35uMBDATVAHi1wF?=
 =?us-ascii?Q?p5ZpBAQp2lcwh5YhQpQCXqzL+jCP28md/iOBrUwoRfjxxxHSwOjxGuug6ULk?=
 =?us-ascii?Q?3wjK7UDLmrHvi58x7RVKlRX+rUtpGGC/xf3xlwLEOW/JG8O8KmLKuDqG+go6?=
 =?us-ascii?Q?+LlKoy6AdDu6HpvE+Q7toiRb77ArhyQVV4FQtnTpMJM/x3EapBV3Gt6z8fCD?=
 =?us-ascii?Q?u6Uo1Y1FBB3ZuoNiBxlbGVc1Ubw/lHOfUXsrT78lbEuJs4hlsfBDebCY9OwK?=
 =?us-ascii?Q?2+wlowPV7TyppS55bSF10Xq5W7W2mBHXv2es8ZKi6OKO3saah/fU/0qX8XFV?=
 =?us-ascii?Q?fRY8jxXPh0B//62Xr/qA/JcAuwB8pbR+XLH+n8K41k1hBuQbAkDXZTDvsPCO?=
 =?us-ascii?Q?ifCreNwhHId4j+VKelWZsRDIp/ZczmYIkU0FKRj1CDp3PaNaXqW097c85oaM?=
 =?us-ascii?Q?s7E5KcUsHc6looIlsatTa2K8MEVinKJhGy49KcDFfx+K3AEAIkwBb32OMNZ9?=
 =?us-ascii?Q?i/QEb+XSBy0osIf81iICxs1GUieXWAYwmRSCzZjq85TKHpL7SihAsURjqegQ?=
 =?us-ascii?Q?jIQaW9hS3JtUmU7t8lLRcYDhxXf3LqAgbV4MsrZmKSx+CzPL70HBXZ3INswI?=
 =?us-ascii?Q?BHO1Cz/KSMettHes9ZjCzidgj3fFc7Xr0q/ZXIRIVSN6KpWItAHYKmXJ+ahc?=
 =?us-ascii?Q?2nYMr8hTHg=3D=3D?=
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pRIwrf/TzUN2VL/YxfbQmFe/8ArvbzHbI4QQ/neeCnCf1me77Hg4Wc0jyTwBZHR4YOAZ/wOmJBhLWl98BUjmuNFpvAeKuTr4CR1LtDTBKY+JI9ug+ogtc81EeSkmHFMGiB6mX75+QX71JpJqgJvteh4cXJia0CFEjK6BDrv3rVlVFgNL7Anxa6hOJl0W97nIXeDvbai4ApWwINkodVLlCXOze+eezTQw7+snohmW70/6pgtTgtUPOQOLqsSKahIc7luvlAmgKKR7+Z9Dgd5o949/urOAvQ0jKzG6pe9uIICbZqHLkpb5/K6LmpyryihLu2RI1G/8cN5GIGuHldAZIQ==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a1a54bf5-10c2-4945-4858-08df565825fb
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 00:54:30.3430
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VsymGxhEdMCm82XwpdcFikaSs5yNS6fAHvA442lK4LRsG43eeZDwPw9JN3xbeNRhhS/Ju+9ocTyhnmUlbeFdJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR84MB3521
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5y0puw-EkdBU_QbbUmxUjE0ZjEdagSWxYa2TWxfRdw4_1796864072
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
