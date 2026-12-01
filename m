Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.225.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796101433;
	b=GHnTydLYFqVIKf5dcfB6nXF4V5ee6TO1dhk91YFVGnSHRxM8OKhct/zL13KWxSxE0+O/
	 aHUWcZbBOV9Cl3Yy3pKmaGQ1q+g8dG5M8WzXuQosTAx5DDTVzkSIo31gZnCmwfxv4e6td
	 Pn30Ryd/PUJylsjZt4J++fl9k39+szZB1oOQ8g3v7wQIMwtMLsRX4hBTXT/Cn+rWSfYFH
	 kO4nK2325e7YHnRFNjpSHrt9DdU9hpV5P26z1i4SQ4h6eUjDzKTT4P2jiPmSMUm8zJQa+
	 9Io+AqDMoJ4+oY/Gx9WsTXbemDg0XD6A+ZhkNKNuIq8d26a9YYhxEaqiRR8JwG/iCLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101433;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=u2qXY0sx9elGm3wpyq9YRzR0X3TGWKcLBLt+bfhdyDI=;
	b=Fa8HJyXpXoHgHTpGgqmtAkUjRRr38SntNCyON0DEaPVlIUA2Txku5JBlZGKzEpMcsI+Z
	 ZaF0a7dJ65e0kFgbSJO9LNrZZSayG60fIV0pOb1xTSiMlR8RiyzawbMplzpE7FXFwKuz8
	 LI2e2vBLGMZaqI1z6wdykS12keq2Bw62QvfRUigFsx3oKeXcYuef32Kra8EFUsJf+Wou2
	 hn/GfLJn7OX7jtBZrJvH7Rs45tXWdGbGWdTILGeTmBUR+DUS9YCEm6ZMlTWNK5pJRI4or
	 rE04uD+N1Gtbw3YJwbWBVEIMDdrGPQ2UtJgMg6AfabMDdlTHshWqcr98rN4kvEFu5xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.225.136
Received: from PNYPR01CU001.outbound.protection.outlook.com (mail-centralindiaazon11020136.outbound.protection.outlook.com [52.101.225.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BE6606A31A;
	Tue,  1 Dec 2026 05:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JQgD2HjIaxD1VBGiCvlQNKUFGDNOgw99fKSoIMcsGJD/Q96xPErFclv87pOFeudTNJAlBxDGnI34yyGfKP7J5ZuP+aGVn1eQihcdpgzhFm/FUenRQ0gp9WX1oagderGj29vGhtk5MlofD0zRqS/v3o41UmXmJMPeiCpRSOmSX01gq2oMY1e+r6NiPWJLUFgGiyiZeZH27fpdJOXMg/XsBTCEN1a7i1/vNmvHJ1OEgwVatomDUx0Kzh1dz38YXPx64fFh2fMUePQXQ7tfcbPxy3B++Tf/0nO58pdaOy/ZhzLL/tgKeCg0b9dw9srOlCMtKHdBFQYrPR/BX3mkjF8GcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u2qXY0sx9elGm3wpyq9YRzR0X3TGWKcLBLt+bfhdyDI=;
 b=oNwe4iVrpNucz9H89ncGZBH49HMgiB4iJy56nzt2BFtpXChRT0Gw71nB9/fVQ7bLMvvvfw9hT15TsBk80yPJVLDlpT8ExDuWQMCxfdL7YbGUbWcgWRz0gSgRblc5AVVqUXAD9OtzmeM1E3NogO5mZINsa8uDDd8qo9V1P5WJYDTcE81+J2ZNtmTX4UVZmhtz4qG7sgeS+ZlzYtIoYgRFA7x7q9tmxZBv5T7gYGfSK7PZlW3T4fk2xwD7PlfAkiBlMqn7UZ+3NiYK/Npfq8qxiCviJt5HIHplhlOLqU2W/pXaRcYRUI3oEu/6gayus5jNyedGLD1qD+d4qY5IKUhWRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Received: from MA0P287MB2178.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:11e::14)
 by PN2P287MB1342.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:1af::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 05:03:48 +0000
Received: from MA0P287MB2178.INDP287.PROD.OUTLOOK.COM
 ([fe80::f8da:c075:cde1:e167]) by MA0P287MB2178.INDP287.PROD.OUTLOOK.COM
 ([fe80::f8da:c075:cde1:e167%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 05:03:48 +0000
From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
To: Kennedy Cheskaki <kkituyi@hotmail.com>
CC: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, Tarang Raval <tarang.raval@siliconsignals.io>
Subject: Re: [PATCH 6/6] media: i2c: Add Himax HM2051 camera sensor driver
Thread-Topic: [PATCH 6/6] media: i2c: Add Himax HM2051 camera sensor driver
Thread-Index: AQHdgLLjAVQO4/5UIU205Veu7OQ9L7dHoI7K
Date: Tue, 1 Dec 2026 05:03:48 +0000
Message-ID:
 <MA0P287MB2178D157B3B18CC9A967EAC4884D2@MA0P287MB2178.INDP287.PROD.OUTLOOK.COM>
References: <20261130100835.12189-1-kkituyi@hotmail.com>
 <PA1P192MB326066D4E2A55F925936C1F6B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
In-Reply-To:
 <PA1P192MB326066D4E2A55F925936C1F6B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0P287MB2178:EE_|PN2P287MB1342:EE_
x-ms-office365-filtering-correlation-id: b9cc22c2-fa39-4b13-3ec1-08df4f687bc3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261021135927099003|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261022115727099003|38070700021;
x-microsoft-antispam-message-info:
 smosgMLjg9DJ5TMz61Q+GCJmkGkKPWF4mD9H+ebCrqTASTueGWJKMqwixTLV6tpKNrB8mWXUsVqDXpV+pELQQ2va3CXBaJ3nzfBhpu14KocU7HWyfmatJJV3B0MfLlKa+G9u+OoYwGf2W4kktQ3QtbY/WrawJkFc0e7Y68G5n76aAjMjKZUsqmpEC8nFwI3S2bKKc2qX7rqy7sxz82MKLTU5w8UO4Sdqg1it7A/KfddzjZ+v11V5IapdqOPN34lj1v/zkJyQc9foZ/6WjXLw9Q1MJhr60PCmN+kpuWmfcVkdJXwDMutCfjtj6Vcx4vIhtacvnt8nPDEFGMIOPv5bMMcEy6/ZL3QNqXZ87t0TvlTZczImrVlKret/ko6jTROLQq79GCaIPzXkZea67icaKtjnlWcg2W3nm8XTKZJVovhsxq4sHvKBuqmGKENKXVh2FPDNdpAz2hvd/aVQU0BkkXCqCNQ8epTXcuOOlW8VefHRWhqX23GvcKvZMldTqrHeG3PX2Q2Mk0FuAkPaLlREjxuETT2kMJSt4ev5VcronDJFQk62lwu0r3pQI0srz0T+ByA5fc6JEddpWqMtP/ytdoyf5ZXmHBNzlz7ZZjB/Ey4KxK4LJnGbk4N+7iWNJsyrg6K5Lm9XG3c79627P9fZhqajrg16g2dNfjdPD61of03WBy/1nptfVcpdAVHFeX3387FzCz3zRisMnGd3ErHJZlGzmCqKyWv4Vey+AbktWgo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0P287MB2178.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261021135927099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022115727099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ycoVBTgcP2mR2VPI9ad/8MV0YqrQ0/SSYHrFDt8E7iaWRPjHggXiBQ/N8m?=
 =?iso-8859-1?Q?hCJLTCLCL+kwV2s9qBIBYhNLJFPOojEfxpecpRx9SRxaM9HMTnJMD43Hwb?=
 =?iso-8859-1?Q?IIBYcqcUrlv4kycnKB1XHzqSPzSFWG9ReunBfxwi5PcQ6fmnlyk8R81U0O?=
 =?iso-8859-1?Q?bsQV3Rt/Rbe+X+1nBBP71J3ImzZ1QalXw2c49KgffBRhs+c6cwbfb7b0Ky?=
 =?iso-8859-1?Q?r/KNYVisimfo+e/NkAQhSqJhG1lykG3v+puwFNmP5pNp17Yp9WnsGIKun+?=
 =?iso-8859-1?Q?rWmg5MVI3F/dEY4uZhVtVejpiV0+6yYgy4QfCnee1dngT9SjBSwmXx8DtT?=
 =?iso-8859-1?Q?tdxhiAuD4+6M9P0kRadXUBCLDfgp74botSJN9a9cJtf387P/yoUFfRlaRG?=
 =?iso-8859-1?Q?/4Ke5i8i7m1/HG4memwYkvPiGKebt5sq4GUWodaezop6pPMm6VD4K2MSpk?=
 =?iso-8859-1?Q?osHTRTIPqDdevP26c1xZqvj4GaZCgOP2VmHGmPLso4YW37w5VJVjF+v/nh?=
 =?iso-8859-1?Q?VmiwDndhNzkJ/Vb6odVM/2VW3iv1AS7LUBcYrpY60gDWqrhxTz4+JbbSdJ?=
 =?iso-8859-1?Q?RdovU8oI9k8Fr3wShvjo3Zg6ds9h3r31U3wKEtAcOpMlgpKUrCA0h3mbF2?=
 =?iso-8859-1?Q?TP3P1rt7vPi0UgzP/VEl3Omdsj2p6+QKr5poy0nLZt+eCOLC/fUu9ZyooI?=
 =?iso-8859-1?Q?idpm8v5n1Md26h0fG6X1Z3Ikp9O24ndl0HUJ8jaXovjBYY1j5lnlzVaVtc?=
 =?iso-8859-1?Q?iWnX1ktr2PJl7a4H+mZgx8NgjOegeJjMdFCmamT+gnaqJs/SchWe19Dbnb?=
 =?iso-8859-1?Q?fggy1aB2CzwXHMhle63hGsvVdAieT8u9CtHPmIFggHkhBnFKWIOjSNE/ew?=
 =?iso-8859-1?Q?cr1kPos7fVYUOfuzEgDuAED2cQuRl+qMrrv6KRlRuS3+dRk5CauaVhaDY3?=
 =?iso-8859-1?Q?KH/hLhW7xMLHJaV1N3HyDhfBhr9bK8hsbwr98wDm7bgVoPLa+jEDm4H/lW?=
 =?iso-8859-1?Q?mi9S84JQ8ySq7za1/2j3ry0ip7UAlQwUpHHBr82WzJ05+Cs/kx2AQgtTEN?=
 =?iso-8859-1?Q?22jutulHbgWIM3JSJNOYV+tf0ua7tFoPHPgI58QuoKXwIWEsCKY4VNNje9?=
 =?iso-8859-1?Q?0SaQrE3Qp8HIZxM+VztKlFgTCoR9nWtI5M5w5dnASEVNTAEkwuBRV9KxMT?=
 =?iso-8859-1?Q?eAjw2IhLIljm0GmR+kc5WU5Rct+o2ukeILYkTbma6X0GZ1AjWqGgOx1TYx?=
 =?iso-8859-1?Q?YIvlwz11kT81Y36ADA1Zalih7JMqh4rmYbiwqBErpTRs2BLUlyakAIzoJO?=
 =?iso-8859-1?Q?h9VcHnZ5YBk5KWIZ313rxt1FyFKPcfgQKc6HpqyDhqHIIDRM5+A5eJvdoj?=
 =?iso-8859-1?Q?gt/F1g4EeOF0sKhLyo9JyxmuwaZaSRV/Ba2cn+GTPmPvsSL9/2oBEJD1qV?=
 =?iso-8859-1?Q?xv8rqnxgl7mgwBCu0kCmW0bmQvi17bDu0dU7AcFFRiSV8/QrysepwAHkfy?=
 =?iso-8859-1?Q?4D7f0Jf/Tzgw11zho4XtRC6dpKy+Kuu2ZcliPj0Xm0vgXDxFNiVjcKdsHD?=
 =?iso-8859-1?Q?42byDkeLuKHn+7h188dSXU5QPxoeC9VFrnFJ/0A/BrswB2Xa49KReM5Hvc?=
 =?iso-8859-1?Q?uXjsWCgChZJLJL64GjBK4hloogDiXaR1cV+Boah5ylqq1ieEmWEqiwUlqL?=
 =?iso-8859-1?Q?5RXhvCZLbG8hHeMPJ5ypHo+sPfc7XQzk9kNSH+Y77VvFpCC7+SQme8Kr7K?=
 =?iso-8859-1?Q?KcjllqJpyqAqPstlPNF0QecEtQNjouvf+prdvMsSR72/JLpnCfUAsgudfC?=
 =?iso-8859-1?Q?lrDKYXfRcvCurjBuhmdMDxD7C2dVJZU=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0P287MB2178.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b9cc22c2-fa39-4b13-3ec1-08df4f687bc3
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:03:48.1262
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: o9uEE7f9BF6VKg1UCFTaDfJWzSiM+z8bPIjO90X3vw0ar4eMYI4bbOXo+hXEcbDdabp8uNP91vNl4oCxFHnBNqHsOrEj4b2sQ5pl/sCzEshBs1E3lXwb43qGTByvQE4g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2P287MB1342

Hi Kennedy,=0A=
=0A=
>Add V4L2 subdevice driver for the Himax HM2051 2MP CMOS image sensor=0A=
>(ACPI HID HIMX2051), supporting 1616x1216 and 1296x736 at 30 fps.=0A=
>Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>=0A=
>---=0A=
> drivers/media/i2c/hm2051.c        | 614 ++++++++++++++++++++++++++++++=0A=
> drivers/media/i2c/hm2051_tables.h | 304 +++++++++++++++=0A=
> 2 files changed, 918 insertions(+)=0A=
> create mode 100644 drivers/media/i2c/hm2051.c=0A=
> create mode 100644 drivers/media/i2c/hm2051_tables.h=0A=
>=0A=
>diff --git a/drivers/media/i2c/hm2051.c b/drivers/media/i2c/hm2051.c=0A=
>new file mode 100644=0A=
>index 0000000..9ce0995=0A=
>--- /dev/null=0A=
>+++ b/drivers/media/i2c/hm2051.c=0A=
>@@ -0,0 +1,614 @@=0A=
>+// SPDX-License-Identifier: GPL-2.0=0A=
>+/*=0A=
>+ * Himax HM2051 CMOS image sensor V4L2 subdevice driver=0A=
>+ * Register tables and mode parameters extracted from Intel Unicam Window=
s driver.=0A=
>+ */=0A=
>+=0A=
>+#include <linux/acpi.h>=0A=
>+#include <linux/clk.h>=0A=
>+#include <linux/delay.h>=0A=
>+#include <linux/gpio/consumer.h>=0A=
>+#include <linux/i2c.h>=0A=
>+#include <linux/module.h>=0A=
>+#include <linux/pm_runtime.h>=0A=
>+#include <media/v4l2-ctrls.h>=0A=
>+#include <media/v4l2-device.h>=0A=
>+#include <media/v4l2-fwnode.h>=0A=
>+#include <media/v4l2-subdev.h>=0A=
>+=0A=
>+#include "hm2051_tables.h"=0A=
>+=0A=
=0A=
You can keep the register tables in the same file.=0A=
=0A=
>+#define HM2051_CHIP_ID_H_REG		0x0001=0A=
>+#define HM2051_CHIP_ID_L_REG		0x0002=0A=
>+#define HM2051_CHIP_ID			0x2051=0A=
>+=0A=
>+#define HM2051_REG_EXPOSURE_H		0x0015=0A=
>+#define HM2051_REG_EXPOSURE_L		0x0016=0A=
>+#define HM2051_REG_GAIN			0x0018=0A=
>+#define HM2051_REG_CMU_UPDATE		0x0000=0A=
>+=0A=
>+#define HM2051_EXPOSURE_MIN		1=0A=
>+#define HM2051_EXPOSURE_MAX		0x1fff=0A=
>+#define HM2051_EXPOSURE_DEFAULT		4000=0A=
>+=0A=
>+#define HM2051_GAIN_MIN			0=0A=
>+#define HM2051_GAIN_MAX			0xff=0A=
>+#define HM2051_GAIN_DEFAULT		200=0A=
>+=0A=
>+#define HM2051_PIXEL_RATE		48000000ULL=0A=
>+#define HM2051_LINK_FREQ		240000000ULL=0A=
>+=0A=
>+#define HM2051_NATIVE_WIDTH		1616=0A=
>+#define HM2051_NATIVE_HEIGHT		1216=0A=
>+=0A=
>+struct hm2051_mode {=0A=
>+	u32 width;=0A=
>+	u32 height;=0A=
>+	u32 fps;=0A=
>+	u32 hts;=0A=
>+	u32 vts;=0A=
>+	const struct hm2051_reg *regs;=0A=
>+	unsigned int num_regs;=0A=
>+};=0A=
>+=0A=
>+static const struct hm2051_mode supported_modes[] =3D {=0A=
>+	{=0A=
>+		.width =3D 1616,=0A=
>+		.height =3D 1216,=0A=
>+		.fps =3D 30,=0A=
>+		.hts =3D 1800,=0A=
>+		.vts =3D 1260,=0A=
>+		.regs =3D hm2051_1616x1216_regs,=0A=
>+		.num_regs =3D ARRAY_SIZE(hm2051_1616x1216_regs),=0A=
>+	},=0A=
>+	{=0A=
>+		.width =3D 1296,=0A=
>+		.height =3D 736,=0A=
>+		.fps =3D 30,=0A=
>+		.hts =3D 1800,=0A=
>+		.vts =3D 800,=0A=
>+		.regs =3D hm2051_1296x736_regs,=0A=
>+		.num_regs =3D ARRAY_SIZE(hm2051_1296x736_regs),=0A=
>+	},=0A=
>+};=0A=
>+=0A=
>+static const s64 link_freq_menu_items[] =3D {=0A=
>+	HM2051_LINK_FREQ,=0A=
>+};=0A=
>+=0A=
>+struct hm2051 {=0A=
>+	struct v4l2_subdev sd;=0A=
>+	struct media_pad pad;=0A=
>+	struct v4l2_ctrl_handler ctrl_handler;=0A=
>+	struct clk *xvclk;=0A=
>+	struct gpio_desc *reset_gpio;=0A=
>+	struct gpio_desc *powerdown_gpio;=0A=
>+	struct v4l2_ctrl *pixel_rate;=0A=
>+	struct v4l2_ctrl *link_freq;=0A=
>+	struct v4l2_ctrl *hblank;=0A=
>+	struct v4l2_ctrl *vblank;=0A=
>+	struct v4l2_ctrl *exposure;=0A=
>+	struct v4l2_ctrl *gain;=0A=
>+	const struct hm2051_mode *cur_mode;=0A=
>+	struct mutex lock;=0A=
>+	bool streaming;=0A=
>+};=0A=
>+=0A=
>+static inline struct hm2051 *to_hm2051(struct v4l2_subdev *sd)=0A=
>+{=0A=
>+	return container_of(sd, struct hm2051, sd);=0A=
>+}=0A=
=0A=
Please use container_of_const() here.=0A=
=0A=
>+=0A=
>+static int hm2051_read_reg(struct i2c_client *client, u16 reg, u8 *val)=
=0A=
>+{=0A=
>+	u8 buf[2] =3D { reg >> 8, reg & 0xff };=0A=
>+	struct i2c_msg msgs[2] =3D {=0A=
>+		{=0A=
>+			.addr =3D client->addr,=0A=
>+			.flags =3D 0,=0A=
>+			.len =3D sizeof(buf),=0A=
>+			.buf =3D buf,=0A=
>+		},=0A=
>+		{=0A=
>+			.addr =3D client->addr,=0A=
>+			.flags =3D I2C_M_RD,=0A=
>+			.len =3D 1,=0A=
>+			.buf =3D val,=0A=
>+		},=0A=
>+	};=0A=
>+	int ret;=0A=
>+=0A=
>+	ret =3D i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));=0A=
>+	if (ret !=3D ARRAY_SIZE(msgs))=0A=
>+		return ret < 0 ? ret : -EIO;=0A=
>+=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_write_reg(struct i2c_client *client, u16 reg, u8 val)=
=0A=
>+{=0A=
>+	u8 buf[3] =3D { reg >> 8, reg & 0xff, val };=0A=
>+	int ret;=0A=
>+=0A=
>+	ret =3D i2c_master_send(client, buf, sizeof(buf));=0A=
>+	if (ret !=3D sizeof(buf))=0A=
>+		return ret < 0 ? ret : -EIO;=0A=
>+=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_write_regs(struct i2c_client *client,=0A=
>+			     const struct hm2051_reg *regs, unsigned int len)=0A=
>+{=0A=
>+	unsigned int i;=0A=
>+	int ret;=0A=
>+=0A=
>+	for (i =3D 0; i < len; i++) {=0A=
>+		if (regs[i].reg =3D=3D HM2051_REG_DELAY) {=0A=
>+			msleep(regs[i].val);=0A=
>+			continue;=0A=
>+		}=0A=
>+		ret =3D hm2051_write_reg(client, regs[i].reg, regs[i].val);=0A=
>+		if (ret)=0A=
>+			return ret;=0A=
>+	}=0A=
>+=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
=0A=
Use the CCI interface for register read and write operations=0A=
=0A=
>+static int hm2051_power_on(struct hm2051 *hm2051)=0A=
>+{=0A=
>+	int ret;=0A=
>+=0A=
>+	ret =3D clk_prepare_enable(hm2051->xvclk);=0A=
>+	if (ret)=0A=
>+		return ret;=0A=
>+=0A=
>+	gpiod_set_value_cansleep(hm2051->powerdown_gpio, 0);=0A=
>+	gpiod_set_value_cansleep(hm2051->reset_gpio, 0);=0A=
>+	usleep_range(5000, 10000);=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static void hm2051_power_off(struct hm2051 *hm2051)=0A=
>+{=0A=
>+	gpiod_set_value_cansleep(hm2051->reset_gpio, 1);=0A=
>+	gpiod_set_value_cansleep(hm2051->powerdown_gpio, 1);=0A=
>+	clk_disable_unprepare(hm2051->xvclk);=0A=
>+}=0A=
>+=0A=
>+static int hm2051_identify(struct i2c_client *client)=0A=
>+{=0A=
>+	u8 id_h =3D 0, id_l =3D 0;=0A=
>+	u16 id;=0A=
>+	int ret;=0A=
>+=0A=
>+	ret =3D hm2051_read_reg(client, HM2051_CHIP_ID_H_REG, &id_h);=0A=
>+	if (ret)=0A=
>+		return ret;=0A=
>+=0A=
>+	ret =3D hm2051_read_reg(client, HM2051_CHIP_ID_L_REG, &id_l);=0A=
>+	if (ret)=0A=
>+		return ret;=0A=
>+=0A=
>+	id =3D ((u16)id_h << 8) | id_l;=0A=
>+	if (id !=3D HM2051_CHIP_ID) {=0A=
>+		dev_err(&client->dev, "chip id mismatch: 0x%04x (expected 0x%04x)\n",=
=0A=
>+			id, HM2051_CHIP_ID);=0A=
>+		return -ENODEV;=0A=
>+	}=0A=
>+=0A=
>+	dev_info(&client->dev, "found HM2051 sensor (chip id 0x%04x)\n", id);=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_set_ctrl(struct v4l2_ctrl *ctrl)=0A=
>+{=0A=
>+	struct hm2051 *hm2051 =3D container_of(ctrl->handler, struct hm2051,=0A=
>+					     ctrl_handler);=0A=
>+	struct i2c_client *client =3D v4l2_get_subdevdata(&hm2051->sd);=0A=
>+	int ret =3D 0;=0A=
>+=0A=
>+	if (pm_runtime_get_if_in_use(&client->dev) <=3D 0)=0A=
>+		return 0;=0A=
>+=0A=
>+	switch (ctrl->id) {=0A=
>+	case V4L2_CID_EXPOSURE:=0A=
>+		ret =3D hm2051_write_reg(client, HM2051_REG_EXPOSURE_H,=0A=
>+				       (ctrl->val >> 8) & 0xff);=0A=
>+		if (!ret)=0A=
>+			ret =3D hm2051_write_reg(client, HM2051_REG_EXPOSURE_L,=0A=
>+					       ctrl->val & 0xff);=0A=
>+		if (!ret)=0A=
>+			ret =3D hm2051_write_reg(client, HM2051_REG_CMU_UPDATE, 0x01);=0A=
>+		break;=0A=
>+	case V4L2_CID_ANALOGUE_GAIN:=0A=
>+		ret =3D hm2051_write_reg(client, HM2051_REG_GAIN, ctrl->val & 0xff);=0A=
>+		if (!ret)=0A=
>+			ret =3D hm2051_write_reg(client, HM2051_REG_CMU_UPDATE, 0x01);=0A=
>+		break;=0A=
>+	default:=0A=
>+		ret =3D -EINVAL;=0A=
>+		break;=0A=
>+	}=0A=
>+=0A=
>+	pm_runtime_put(&client->dev);=0A=
>+	return ret;=0A=
>+}=0A=
>+=0A=
>+static const struct v4l2_ctrl_ops hm2051_ctrl_ops =3D {=0A=
>+	.s_ctrl =3D hm2051_set_ctrl,=0A=
>+};=0A=
>+=0A=
>+static int hm2051_init_controls(struct hm2051 *hm2051)=0A=
>+{=0A=
>+	struct v4l2_ctrl_handler *hdl =3D &hm2051->ctrl_handler;=0A=
>+	const struct hm2051_mode *mode =3D hm2051->cur_mode;=0A=
>+	s64 hblank, vblank;=0A=
>+	int ret;=0A=
>+=0A=
>+	ret =3D v4l2_ctrl_handler_init(hdl, 6);=0A=
>+	if (ret)=0A=
>+		return ret;=0A=
>+=0A=
>+	hm2051->pixel_rate =3D v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,=0A=
>+					       V4L2_CID_PIXEL_RATE,=0A=
>+					       HM2051_PIXEL_RATE,=0A=
>+					       HM2051_PIXEL_RATE, 1,=0A=
>+					       HM2051_PIXEL_RATE);=0A=
>+=0A=
>+	hm2051->link_freq =3D v4l2_ctrl_new_int_menu(hdl, &hm2051_ctrl_ops,=0A=
>+						   V4L2_CID_LINK_FREQ,=0A=
>+						   ARRAY_SIZE(link_freq_menu_items) - 1,=0A=
>+						   0, link_freq_menu_items);=0A=
>+	if (hm2051->link_freq)=0A=
>+		hm2051->link_freq->flags |=3D V4L2_CTRL_FLAG_READ_ONLY;=0A=
>+=0A=
>+	hblank =3D mode->hts - mode->width;=0A=
>+	hm2051->hblank =3D v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,=0A=
>+					   V4L2_CID_HBLANK, hblank, hblank, 1,=0A=
>+					   hblank);=0A=
>+	if (hm2051->hblank)=0A=
>+		hm2051->hblank->flags |=3D V4L2_CTRL_FLAG_READ_ONLY;=0A=
>+=0A=
>+	vblank =3D mode->vts - mode->height;=0A=
>+	hm2051->vblank =3D v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,=0A=
>+					   V4L2_CID_VBLANK, vblank, vblank, 1,=0A=
>+					   vblank);=0A=
>+	if (hm2051->vblank)=0A=
>+		hm2051->vblank->flags |=3D V4L2_CTRL_FLAG_READ_ONLY;=0A=
>+=0A=
>+	hm2051->exposure =3D v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,=0A=
>+					     V4L2_CID_EXPOSURE,=0A=
>+					     HM2051_EXPOSURE_MIN,=0A=
>+					     HM2051_EXPOSURE_MAX, 1,=0A=
>+					     HM2051_EXPOSURE_DEFAULT);=0A=
>+=0A=
>+	hm2051->gain =3D v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,=0A=
>+					 V4L2_CID_ANALOGUE_GAIN,=0A=
>+					 HM2051_GAIN_MIN, HM2051_GAIN_MAX, 1,=0A=
>+					 HM2051_GAIN_DEFAULT);=0A=
>+=0A=
>+	if (hdl->error) {=0A=
>+		ret =3D hdl->error;=0A=
>+		v4l2_ctrl_handler_free(hdl);=0A=
>+		return ret;=0A=
>+	}=0A=
>+=0A=
>+	hm2051->sd.ctrl_handler =3D hdl;=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_enum_mbus_code(struct v4l2_subdev *sd,=0A=
>+				 struct v4l2_subdev_state *sd_state,=0A=
>+				 struct v4l2_subdev_mbus_code_enum *code)=0A=
>+{=0A=
>+	if (code->index > 0)=0A=
>+		return -EINVAL;=0A=
>+=0A=
>+	code->code =3D MEDIA_BUS_FMT_SBGGR10_1X10;=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_enum_frame_size(struct v4l2_subdev *sd,=0A=
>+				  struct v4l2_subdev_state *sd_state,=0A=
>+				  struct v4l2_subdev_frame_size_enum *fse)=0A=
>+{=0A=
>+	if (fse->index >=3D ARRAY_SIZE(supported_modes))=0A=
>+		return -EINVAL;=0A=
>+=0A=
>+	if (fse->code !=3D MEDIA_BUS_FMT_SBGGR10_1X10)=0A=
>+		return -EINVAL;=0A=
>+=0A=
>+	fse->min_width =3D supported_modes[fse->index].width;=0A=
>+	fse->max_width =3D fse->min_width;=0A=
>+	fse->min_height =3D supported_modes[fse->index].height;=0A=
>+	fse->max_height =3D fse->min_height;=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_enum_frame_interval(struct v4l2_subdev *sd,=0A=
>+				      struct v4l2_subdev_state *sd_state,=0A=
>+				      struct v4l2_subdev_frame_interval_enum *fie)=0A=
>+{=0A=
>+	unsigned int i;=0A=
>+=0A=
>+	if (fie->index > 0 || fie->code !=3D MEDIA_BUS_FMT_SBGGR10_1X10)=0A=
>+		return -EINVAL;=0A=
>+=0A=
>+	for (i =3D 0; i < ARRAY_SIZE(supported_modes); i++) {=0A=
>+		if (fie->width =3D=3D supported_modes[i].width &&=0A=
>+		    fie->height =3D=3D supported_modes[i].height) {=0A=
>+			fie->interval.numerator =3D 1;=0A=
>+			fie->interval.denominator =3D supported_modes[i].fps;=0A=
>+			return 0;=0A=
>+		}=0A=
>+	}=0A=
>+=0A=
>+	return -EINVAL;=0A=
>+}=0A=
>+=0A=
>+static void hm2051_fill_pad_format(const struct hm2051_mode *mode,=0A=
>+				   struct v4l2_mbus_framefmt *fmt)=0A=
>+{=0A=
>+	fmt->width =3D mode->width;=0A=
>+	fmt->height =3D mode->height;=0A=
>+	fmt->code =3D MEDIA_BUS_FMT_SBGGR10_1X10;=0A=
>+	fmt->field =3D V4L2_FIELD_NONE;=0A=
>+	fmt->colorspace =3D V4L2_COLORSPACE_RAW;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_init_state(struct v4l2_subdev *sd,=0A=
>+			     struct v4l2_subdev_state *sd_state)=0A=
>+{=0A=
>+	struct v4l2_mbus_framefmt *fmt =3D=0A=
>+		v4l2_subdev_state_get_format(sd_state, 0);=0A=
>+=0A=
>+	hm2051_fill_pad_format(&supported_modes[0], fmt);=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_set_pad_format(struct v4l2_subdev *sd,=0A=
>+				 struct v4l2_subdev_state *sd_state,=0A=
>+				 struct v4l2_subdev_format *fmt)=0A=
>+{=0A=
>+	struct hm2051 *hm2051 =3D to_hm2051(sd);=0A=
>+	const struct hm2051_mode *mode;=0A=
>+	struct v4l2_mbus_framefmt *framefmt;=0A=
>+=0A=
>+	mode =3D v4l2_find_nearest_size(supported_modes,=0A=
>+				      ARRAY_SIZE(supported_modes),=0A=
>+				      width, height,=0A=
>+				      fmt->format.width, fmt->format.height);=0A=
>+=0A=
>+	hm2051_fill_pad_format(mode, &fmt->format);=0A=
>+=0A=
>+	framefmt =3D v4l2_subdev_state_get_format(sd_state, 0);=0A=
>+	*framefmt =3D fmt->format;=0A=
>+=0A=
>+	if (fmt->which =3D=3D V4L2_SUBDEV_FORMAT_ACTIVE) {=0A=
>+		mutex_lock(&hm2051->lock);=0A=
>+		hm2051->cur_mode =3D mode;=0A=
>+		mutex_unlock(&hm2051->lock);=0A=
>+	}=0A=
>+=0A=
>+	return 0;=0A=
>+}=0A=
>+=0A=
>+static int hm2051_get_selection(struct v4l2_subdev *sd,=0A=
>+				struct v4l2_subdev_state *sd_state,=0A=
>+				struct v4l2_subdev_selection *sel)=0A=
>+{=0A=
>+	switch (sel->target) {=0A=
>+	case V4L2_SEL_TGT_NATIVE_SIZE:=0A=
>+	case V4L2_SEL_TGT_CROP_BOUNDS:=0A=
>+	case V4L2_SEL_TGT_CROP_DEFAULT:=0A=
>+		sel->r.left =3D 0;=0A=
>+		sel->r.top =3D 0;=0A=
>+		sel->r.width =3D HM2051_NATIVE_WIDTH;=0A=
>+		sel->r.height =3D HM2051_NATIVE_HEIGHT;=0A=
>+		return 0;=0A=
>+	default:=0A=
>+		return -EINVAL;=0A=
>+	}=0A=
>+}=0A=
>+=0A=
>+static int hm2051_s_stream(struct v4l2_subdev *sd, int enable)=0A=
>+{=0A=
>+	struct hm2051 *hm2051 =3D to_hm2051(sd);=0A=
>+	struct i2c_client *client =3D v4l2_get_subdevdata(sd);=0A=
>+	int ret =3D 0;=0A=
>+=0A=
=0A=
Use the enable_streams and disable_streams pad ops.=0A=
=0A=
>+	mutex_lock(&hm2051->lock);=0A=
>+=0A=
>+	if (hm2051->streaming =3D=3D !!enable)=0A=
>+		goto unlock;=0A=
>+=0A=
>+	if (enable) {=0A=
>+		ret =3D pm_runtime_resume_and_get(&client->dev);=0A=
>+		if (ret < 0)=0A=
>+			goto unlock;=0A=
>+=0A=
>+		ret =3D hm2051_write_regs(client, hm2051_init_regs,=0A=
>+					ARRAY_SIZE(hm2051_init_regs));=0A=
>+		if (ret)=0A=
>+			goto err_rpm;=0A=
>+=0A=
>+		ret =3D hm2051_write_regs(client, hm2051->cur_mode->regs,=0A=
>+					hm2051->cur_mode->num_regs);=0A=
>+		if (ret)=0A=
>+			goto err_rpm;=0A=
>+=0A=
>+		ret =3D __v4l2_ctrl_handler_setup(&hm2051->ctrl_handler);=0A=
>+		if (ret)=0A=
>+			goto err_rpm;=0A=
>+=0A=
>+		ret =3D hm2051_write_regs(client, hm2051_stream_on_regs,=0A=
>+					ARRAY_SIZE(hm2051_stream_on_regs));=0A=
>+		if (ret)=0A=
>+			goto err_rpm;=0A=
>+=0A=
>+		hm2051->streaming =3D true;=0A=
>+	} else {=0A=
>+		hm2051_write_regs(client, hm2051_stream_off_regs,=0A=
>+				  ARRAY_SIZE(hm2051_stream_off_regs));=0A=
>+		pm_runtime_put(&client->dev);=0A=
>+		hm2051->streaming =3D false;=0A=
>+	}=0A=
>+=0A=
>+	mutex_unlock(&hm2051->lock);=0A=
>+	return 0;=0A=
>+=0A=
>+err_rpm:=0A=
>+	pm_runtime_put(&client->dev);=0A=
>+unlock:=0A=
>+	mutex_unlock(&hm2051->lock);=0A=
>+	return ret;=0A=
>+}=0A=
>+=0A=
=0A=
Best Regards,=0A=
Elgin=0A=
