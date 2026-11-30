Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033341;
	b=hZe3rwiRsXXJ9fziST/aXiM0MxbQd5htnTzJqzTpd7rPZYfQJBzkV0wFNpebNHcd4rRl
	 2pKz2y+IMYLwZLA1nQ+kYdd96Y7NcjUw2HXQ9joV8WfctI5mMyCXHzwD1dC+im81cwcx4
	 YBNZV3WYWKPbdIDtuJa99dKvVYIbsr8mHF58R5PXIaMr1A0VotCCb6tegJaTT6A8V1SWl
	 8sIsv/Cc9U2+v7B5ETQbmcyBpBwmSSpyT9ZIwZ7/QhPOnpOMdHG2wMrfusJ/xIERBNyEW
	 wRZHTNuDMxwafv/Db1P3mbohNKTX2K0QPspnXXI//IRflCw+IBd5Bv7XyoKoCvcpl5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033341;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cL1eby0dPMr+7gtLHIG7jl3E4XC6NiNNZQWIU3Mco1E=;
	b=1k3zV09/ha23QSZTDFI2ATcml9zIn0VmSQlyuyScSa1Bi4IGBfHwBUMr5E5FvcRK36KB
	 ZE/jb1oa7wHYF2B5yDL74s5FAHmwpqetHZ9ARIMMe4t7QJ8LDIjxULTLf/S0t1C+l6yDW
	 GTy0iaKWVlmhLbUfYDql6Ur3K5CPNgt8cU5ibiG3M07P7deLQbbmBStfNykoUVq+GR9y0
	 iMyeCRFZoT4DJXhcdPVpquyaBgHPJAck7sTN2Yv6WV0/ZyZLhLzMY1Pabejmft/d6aQpW
	 5kwX8zjUSaqr7U7iUsa+GtubJetOaqM4gUSe288LTrd4bapX5AM9TGR2YrIzVEULr7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=dfMGUPEw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.80
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013080.outbound.protection.outlook.com [52.103.51.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B79606A32C;
	Mon, 30 Nov 2026 10:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B79606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=dfMGUPEw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fmlaMpzogS8qkaLoyxc/ARwSOrdz9uEe0YUyBiu8AH4WZfgr0vcRABhoixlQE5i1DnsFGlx2l3wSQ6teC+/E88b+2Hy2MR8ZxwnEYvuzAvB65V/Fw6Go27TER+6RfA4NiijsXHNE6B/tpyrrc9Rj6IiVUP0nlAz8OZLHSgs0LfbSzuidERC5awjeRfIHH7DFolX6y+Th49wg76V6MI/JRGcM9XUp2WSrHDRdxbCJI6jl3np2vAwEQOBWq5k+h/TnuT6C58oB7QqviMWSXm5KTAnwQsmyEb3wT0hgAb7N4eioCaSCGsOP2UcwIZVKvJSVBpq16+FMG4fjR9qiWSFAqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cL1eby0dPMr+7gtLHIG7jl3E4XC6NiNNZQWIU3Mco1E=;
 b=p5KRiFn66bfFbbHf2sxrqIPSVbjtErkbZUK/t8mKsnfcZmxAzzzd67dQA1Yh5pZr6qY++tDWKrsVOtwBrcK+3O8nECywDcFcISRa2j4qrYsA79mDxFP1j1G5aK1vOasMcfWBfxRZXOyeiACncysFThVBBcELPWOVHwneXevwftpg3SC0R/UfBv1FTU/3apy6NlrTv8JhTqX8qDN4m9xnDVCDFt+e/DhP3aH/tG9FY4CqjBqIHFMUBx5QRCa0YqgfDrN67fqTAptDOzxr5B0dq7C/qZnHCYcA8wybhCsEd8nMfWFj3cffS103Yl/l0U3EIkrFZ2Gev7hEQc3N0jrQzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cL1eby0dPMr+7gtLHIG7jl3E4XC6NiNNZQWIU3Mco1E=;
 b=dfMGUPEwE0G8QFLqV3H4NeeciIQ9eOAqJPMqcUb15nNfGEyZwE1H2pe6g4zkIPv/e6OqE86WvltPjhFuuAgogksAcCduFLh1wYBHk5UHUVC/o1CY2M8Mg9jHEJOt4ZBcSuabZLroTN7bduD0UzgPQGCZ1cDUemgDiCmR/Yrc7Xe0xGIjxy4fWGYk1Ddr7jxmQAiyerD97q4Os5eYpRpA4K28+uZV33yY1uO0Y2eF+t2CASqHeZQviN39vf5yKNJQqstLUDGTxyMkdVdkw2f1opye/ACuUDsbr+0kRZmulCrjDWuXLwuQQs61wgdCWu6L7aauB5gu+EoIYTxdBjvT+w==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by VI0P192MB3472.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov 2026
 10:08:58 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:08:58 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: linux-media@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH 6/6] media: i2c: Add Himax HM2051 camera sensor driver
Date: Mon, 30 Nov 2026 13:08:35 +0300
Message-ID:
 <PA1P192MB326066D4E2A55F925936C1F6B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130100835.12189-1-kkituyi@hotmail.com>
References: <20261130100835.12189-1-kkituyi@hotmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JNAP275CA0050.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:4e::10)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261130100835.12189-4-kkituyi@hotmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|VI0P192MB3472:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8f8e7f11-ab60-4f77-8299-044f5cac4059
request-id: 486bdf79-93bf-421b-6f7f-08df4ec9f28d
X-MS-Office365-Filtering-Correlation-Id: 486bdf79-93bf-421b-6f7f-08df4ec9f28d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|4140399003|25010399006|260925184616899003|19110799012|12121999013|24021099003|8060799015|5072599009|23021999003|15080799012|25031999004|41001999006|51005399006|12091999003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?N7SAodoSHoEclLQvHZRafBVAhAzq9f5Co6uOfzVEGIlV34H8q5JCtghEpXDG?=
 =?us-ascii?Q?/PgVeWsUYXMqpuHlm7YsErQjmTeQt5gMMTioOtquLhXvmip6zLXnsBbSMyHy?=
 =?us-ascii?Q?T3igeqLvpedSyt9r96yrI+w+edHR4sz4fyA3WaXapSIWp914bHLNqMSWPE3q?=
 =?us-ascii?Q?hFckwR5DEJ+P4pqG9YSFNxsFaQmB+gPnX6JZ4c09WulC6bJMp6V9s57bdLU7?=
 =?us-ascii?Q?7k9fhpd9SMKYVVPDBmM6twE+e/6bP58Qd3tEPnHbyqMZG1b2GflT9lwieDKA?=
 =?us-ascii?Q?uMAO1hCTdjN8CP4G6QXPvRmx1nsr/JlcbOg1LNBujpFXIO3093efg/ytmWpB?=
 =?us-ascii?Q?r/6ucyggntVh4M6eCjky6cu/donBVssAcB1BYTzkyxfj2yD6zjKF8A0izm0a?=
 =?us-ascii?Q?LNgnAxJ44WzFx6trVF2W5/IHr3uchx0gKAyiyrmkvkopmZk//NxcEjLlvnX1?=
 =?us-ascii?Q?mQvoKk+EEuG0ddoO6iVuXVyFteNcqW8nT8KkV+G4mCIq8nJTRAlKvAmhyvkS?=
 =?us-ascii?Q?yXwogxYlWNk898oorAjdEvaH9ePyG/9BIwK/yO5Ah47Hq6tATRY//3Ai+FWe?=
 =?us-ascii?Q?tToMftQ2z4exSGQiNhMLV4iwp51WzHOuZ7uKkni7hHepbgnWcZ3iCyfsVOCm?=
 =?us-ascii?Q?fi+SdA0L+S1+COQCnFdAR+XZYOBPB3izbXuqNg61OiEkFHaIXpt9kRMRBOid?=
 =?us-ascii?Q?f75QjHfX3c6yoxLs5+E/zmg2sodFui6E6KawXpdXk7A9SwEtjB2cw8jnhTo2?=
 =?us-ascii?Q?JTDtvOa2J8T95xbngDr37eyV1mAFblEqsWv02oeP3FIE3sO+wz/iHSN8d5t5?=
 =?us-ascii?Q?UbwwUmvaX3YeqRAJuiCUfdYCD5ig/ej+mRsxV5OpgNwqSq3AnicZK6nTAv3F?=
 =?us-ascii?Q?vILCyPiF1Pp0dsvgRDFsKcW/ttIuMXsAUSRyW92zAN27i0zPxLJDNPkfYFST?=
 =?us-ascii?Q?WBVB5eAxtAZn1nGS8cX7JcmM6e/W6IsOfsEiuLJ8uCDnYNZaWmIw1M6dfa6y?=
 =?us-ascii?Q?aUs95TG8aLwZt3SabK8YcfwFZvzKGPwvtJlCHjmECQn6olgLJDnaae3/V1fr?=
 =?us-ascii?Q?wzCEo/9343PQs7LvGZzgHzvAWuOl4zTh5ODAs1EZdktlE9zAbzo=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YW4alsfYg2SN/2vEhB35YT20uZH4LYLV6iG+tDIKov9YsbR1o46owc5yEVcX?=
 =?us-ascii?Q?yzv922sJUb3ryTH/ZdrgTtk1eXIsHOmVxZa2ur5nnt/B1NEVcfocmORsjtIW?=
 =?us-ascii?Q?5+AmB3CJSUPZZyXs2fOgwKzErDGePS1iM4k7od/fH5yd00Ubmm0I8RDHNeMS?=
 =?us-ascii?Q?OzoRbviMU5Xyi9xgbdYWaPVeSeCQY72s6ebFyu+12CeBaaXUUyFdr7R7Idg+?=
 =?us-ascii?Q?J0OwUDdAejKaqIdOQ9Bi6Dr2sPpMjAOTqJINXKYq5Ip8zthkH61CSnFXAsO2?=
 =?us-ascii?Q?Pap5TQ8wviWkHodII9Epc7iVJihcrZQ6mFiUPqivGFRGJ2a/QqYkap6ADuOJ?=
 =?us-ascii?Q?QBb6mio4pxjs6+/e9bv71bNJWqeRQ7FvALRu7BSJixFEsPf3xWXVP1d7aS8g?=
 =?us-ascii?Q?DdZ0uEwp0EZ0LkDT5Aghq6EKznG2HuIU8J+LUa2rrCb+dwn+TdtyBKvzrTry?=
 =?us-ascii?Q?mVbpwtmeReNCz5OUcBwzJzXSAZmTUKkI04SjjbYGCC8JHLYAG0m0Azb8LcI5?=
 =?us-ascii?Q?31BacWZEiNf3jOaSZaNNAR1IKGmsL6IZVGxGwRTSDWoA06jIjsGbCiDwqJoJ?=
 =?us-ascii?Q?Ka3TD15IHk2vEnaAve97wqvBd26nscBlIZY6uz7wS2J2JkYxSU+BBhZ8JQ9F?=
 =?us-ascii?Q?3AV31wVMWO6ptLpC2sYWG3P+S7kyEyKbYslw8OBcOUnZ8xj4CAIC6FM6PBht?=
 =?us-ascii?Q?c/hdyG5PJ4T0BqmTjRdr0HC+v64FeEJhZ2JaDJj1R6xkfOX+ihoMIP/yrHRt?=
 =?us-ascii?Q?wIjfEkrZrnIhIRHcP6j83IAvFGoeU884+8MsyGE+SjLbgvRbDEDm7X2a4o6l?=
 =?us-ascii?Q?26mMblVe2GsKuX7Y0f/bWh3ZxGL4Wgv8oWTN2DV8uskSUHAg2sU4LN1fR1Px?=
 =?us-ascii?Q?w9qQltYI8HfO69t4I68QeUgsWODJ9AjSm81xZiS/T5GYLm39A8zA+bPGA6+X?=
 =?us-ascii?Q?busB6bh7JeSDV78czy8xu0Iiht19PGwA2T8Zd/FAumAqT3u5EkndNKwtSVaY?=
 =?us-ascii?Q?BBr3x65gnh9l2yVpahXzz2uGE4UG7FMWUyKVgReiN1D7TrnAOt7TZcu8UKMK?=
 =?us-ascii?Q?K2vWzW/YHjxzvcE3I4+AfGOnvi6/WL+07eRrLi3BRlTn1QEE0FXaUNrVm4jC?=
 =?us-ascii?Q?fp1QNWitGa7oYh1ya3gRWckS3GhmLq3IPgtj09yhdVdklJblC2vtfyt6mdzx?=
 =?us-ascii?Q?firPzPc64m6DVFH/21s6OTXuzEtMhnYccPpHcIEU5CnegKzjZkIn7cJ3ogt/?=
 =?us-ascii?Q?H41ydiEfVXb1tdCCRYvEr9Z9jc9GXYB7L87MO8yTK7/tPitpWuDW53fAwny8?=
 =?us-ascii?Q?cjABC65sm2OFckMd0f14mDjznxTwCUda8IXiEtIggdellFYoAI/RqZc1wJa5?=
 =?us-ascii?Q?28aZP0tHMyrK4KQyWsCkus26AOIM?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 486bdf79-93bf-421b-6f7f-08df4ec9f28d
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:08:57.9362
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P192MB3472

Add V4L2 subdevice driver for the Himax HM2051 2MP CMOS image sensor
(ACPI HID HIMX2051), supporting 1616x1216 and 1296x736 at 30 fps.
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/media/i2c/hm2051.c        | 614 ++++++++++++++++++++++++++++++
 drivers/media/i2c/hm2051_tables.h | 304 +++++++++++++++
 2 files changed, 918 insertions(+)
 create mode 100644 drivers/media/i2c/hm2051.c
 create mode 100644 drivers/media/i2c/hm2051_tables.h

diff --git a/drivers/media/i2c/hm2051.c b/drivers/media/i2c/hm2051.c
new file mode 100644
index 0000000..9ce0995
--- /dev/null
+++ b/drivers/media/i2c/hm2051.c
@@ -0,0 +1,614 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Himax HM2051 CMOS image sensor V4L2 subdevice driver
+ * Register tables and mode parameters extracted from Intel Unicam Windows driver.
+ */
+
+#include <linux/acpi.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/pm_runtime.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-device.h>
+#include <media/v4l2-fwnode.h>
+#include <media/v4l2-subdev.h>
+
+#include "hm2051_tables.h"
+
+#define HM2051_CHIP_ID_H_REG		0x0001
+#define HM2051_CHIP_ID_L_REG		0x0002
+#define HM2051_CHIP_ID			0x2051
+
+#define HM2051_REG_EXPOSURE_H		0x0015
+#define HM2051_REG_EXPOSURE_L		0x0016
+#define HM2051_REG_GAIN			0x0018
+#define HM2051_REG_CMU_UPDATE		0x0000
+
+#define HM2051_EXPOSURE_MIN		1
+#define HM2051_EXPOSURE_MAX		0x1fff
+#define HM2051_EXPOSURE_DEFAULT		4000
+
+#define HM2051_GAIN_MIN			0
+#define HM2051_GAIN_MAX			0xff
+#define HM2051_GAIN_DEFAULT		200
+
+#define HM2051_PIXEL_RATE		48000000ULL
+#define HM2051_LINK_FREQ		240000000ULL
+
+#define HM2051_NATIVE_WIDTH		1616
+#define HM2051_NATIVE_HEIGHT		1216
+
+struct hm2051_mode {
+	u32 width;
+	u32 height;
+	u32 fps;
+	u32 hts;
+	u32 vts;
+	const struct hm2051_reg *regs;
+	unsigned int num_regs;
+};
+
+static const struct hm2051_mode supported_modes[] = {
+	{
+		.width = 1616,
+		.height = 1216,
+		.fps = 30,
+		.hts = 1800,
+		.vts = 1260,
+		.regs = hm2051_1616x1216_regs,
+		.num_regs = ARRAY_SIZE(hm2051_1616x1216_regs),
+	},
+	{
+		.width = 1296,
+		.height = 736,
+		.fps = 30,
+		.hts = 1800,
+		.vts = 800,
+		.regs = hm2051_1296x736_regs,
+		.num_regs = ARRAY_SIZE(hm2051_1296x736_regs),
+	},
+};
+
+static const s64 link_freq_menu_items[] = {
+	HM2051_LINK_FREQ,
+};
+
+struct hm2051 {
+	struct v4l2_subdev sd;
+	struct media_pad pad;
+	struct v4l2_ctrl_handler ctrl_handler;
+	struct clk *xvclk;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *powerdown_gpio;
+	struct v4l2_ctrl *pixel_rate;
+	struct v4l2_ctrl *link_freq;
+	struct v4l2_ctrl *hblank;
+	struct v4l2_ctrl *vblank;
+	struct v4l2_ctrl *exposure;
+	struct v4l2_ctrl *gain;
+	const struct hm2051_mode *cur_mode;
+	struct mutex lock;
+	bool streaming;
+};
+
+static inline struct hm2051 *to_hm2051(struct v4l2_subdev *sd)
+{
+	return container_of(sd, struct hm2051, sd);
+}
+
+static int hm2051_read_reg(struct i2c_client *client, u16 reg, u8 *val)
+{
+	u8 buf[2] = { reg >> 8, reg & 0xff };
+	struct i2c_msg msgs[2] = {
+		{
+			.addr = client->addr,
+			.flags = 0,
+			.len = sizeof(buf),
+			.buf = buf,
+		},
+		{
+			.addr = client->addr,
+			.flags = I2C_M_RD,
+			.len = 1,
+			.buf = val,
+		},
+	};
+	int ret;
+
+	ret = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
+	if (ret != ARRAY_SIZE(msgs))
+		return ret < 0 ? ret : -EIO;
+
+	return 0;
+}
+
+static int hm2051_write_reg(struct i2c_client *client, u16 reg, u8 val)
+{
+	u8 buf[3] = { reg >> 8, reg & 0xff, val };
+	int ret;
+
+	ret = i2c_master_send(client, buf, sizeof(buf));
+	if (ret != sizeof(buf))
+		return ret < 0 ? ret : -EIO;
+
+	return 0;
+}
+
+static int hm2051_write_regs(struct i2c_client *client,
+			     const struct hm2051_reg *regs, unsigned int len)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < len; i++) {
+		if (regs[i].reg == HM2051_REG_DELAY) {
+			msleep(regs[i].val);
+			continue;
+		}
+		ret = hm2051_write_reg(client, regs[i].reg, regs[i].val);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int hm2051_power_on(struct hm2051 *hm2051)
+{
+	int ret;
+
+	ret = clk_prepare_enable(hm2051->xvclk);
+	if (ret)
+		return ret;
+
+	gpiod_set_value_cansleep(hm2051->powerdown_gpio, 0);
+	gpiod_set_value_cansleep(hm2051->reset_gpio, 0);
+	usleep_range(5000, 10000);
+	return 0;
+}
+
+static void hm2051_power_off(struct hm2051 *hm2051)
+{
+	gpiod_set_value_cansleep(hm2051->reset_gpio, 1);
+	gpiod_set_value_cansleep(hm2051->powerdown_gpio, 1);
+	clk_disable_unprepare(hm2051->xvclk);
+}
+
+static int hm2051_identify(struct i2c_client *client)
+{
+	u8 id_h = 0, id_l = 0;
+	u16 id;
+	int ret;
+
+	ret = hm2051_read_reg(client, HM2051_CHIP_ID_H_REG, &id_h);
+	if (ret)
+		return ret;
+
+	ret = hm2051_read_reg(client, HM2051_CHIP_ID_L_REG, &id_l);
+	if (ret)
+		return ret;
+
+	id = ((u16)id_h << 8) | id_l;
+	if (id != HM2051_CHIP_ID) {
+		dev_err(&client->dev, "chip id mismatch: 0x%04x (expected 0x%04x)\n",
+			id, HM2051_CHIP_ID);
+		return -ENODEV;
+	}
+
+	dev_info(&client->dev, "found HM2051 sensor (chip id 0x%04x)\n", id);
+	return 0;
+}
+
+static int hm2051_set_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct hm2051 *hm2051 = container_of(ctrl->handler, struct hm2051,
+					     ctrl_handler);
+	struct i2c_client *client = v4l2_get_subdevdata(&hm2051->sd);
+	int ret = 0;
+
+	if (pm_runtime_get_if_in_use(&client->dev) <= 0)
+		return 0;
+
+	switch (ctrl->id) {
+	case V4L2_CID_EXPOSURE:
+		ret = hm2051_write_reg(client, HM2051_REG_EXPOSURE_H,
+				       (ctrl->val >> 8) & 0xff);
+		if (!ret)
+			ret = hm2051_write_reg(client, HM2051_REG_EXPOSURE_L,
+					       ctrl->val & 0xff);
+		if (!ret)
+			ret = hm2051_write_reg(client, HM2051_REG_CMU_UPDATE, 0x01);
+		break;
+	case V4L2_CID_ANALOGUE_GAIN:
+		ret = hm2051_write_reg(client, HM2051_REG_GAIN, ctrl->val & 0xff);
+		if (!ret)
+			ret = hm2051_write_reg(client, HM2051_REG_CMU_UPDATE, 0x01);
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	pm_runtime_put(&client->dev);
+	return ret;
+}
+
+static const struct v4l2_ctrl_ops hm2051_ctrl_ops = {
+	.s_ctrl = hm2051_set_ctrl,
+};
+
+static int hm2051_init_controls(struct hm2051 *hm2051)
+{
+	struct v4l2_ctrl_handler *hdl = &hm2051->ctrl_handler;
+	const struct hm2051_mode *mode = hm2051->cur_mode;
+	s64 hblank, vblank;
+	int ret;
+
+	ret = v4l2_ctrl_handler_init(hdl, 6);
+	if (ret)
+		return ret;
+
+	hm2051->pixel_rate = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
+					       V4L2_CID_PIXEL_RATE,
+					       HM2051_PIXEL_RATE,
+					       HM2051_PIXEL_RATE, 1,
+					       HM2051_PIXEL_RATE);
+
+	hm2051->link_freq = v4l2_ctrl_new_int_menu(hdl, &hm2051_ctrl_ops,
+						   V4L2_CID_LINK_FREQ,
+						   ARRAY_SIZE(link_freq_menu_items) - 1,
+						   0, link_freq_menu_items);
+	if (hm2051->link_freq)
+		hm2051->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
+	hblank = mode->hts - mode->width;
+	hm2051->hblank = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
+					   V4L2_CID_HBLANK, hblank, hblank, 1,
+					   hblank);
+	if (hm2051->hblank)
+		hm2051->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
+	vblank = mode->vts - mode->height;
+	hm2051->vblank = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
+					   V4L2_CID_VBLANK, vblank, vblank, 1,
+					   vblank);
+	if (hm2051->vblank)
+		hm2051->vblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
+	hm2051->exposure = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
+					     V4L2_CID_EXPOSURE,
+					     HM2051_EXPOSURE_MIN,
+					     HM2051_EXPOSURE_MAX, 1,
+					     HM2051_EXPOSURE_DEFAULT);
+
+	hm2051->gain = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
+					 V4L2_CID_ANALOGUE_GAIN,
+					 HM2051_GAIN_MIN, HM2051_GAIN_MAX, 1,
+					 HM2051_GAIN_DEFAULT);
+
+	if (hdl->error) {
+		ret = hdl->error;
+		v4l2_ctrl_handler_free(hdl);
+		return ret;
+	}
+
+	hm2051->sd.ctrl_handler = hdl;
+	return 0;
+}
+
+static int hm2051_enum_mbus_code(struct v4l2_subdev *sd,
+				 struct v4l2_subdev_state *sd_state,
+				 struct v4l2_subdev_mbus_code_enum *code)
+{
+	if (code->index > 0)
+		return -EINVAL;
+
+	code->code = MEDIA_BUS_FMT_SBGGR10_1X10;
+	return 0;
+}
+
+static int hm2051_enum_frame_size(struct v4l2_subdev *sd,
+				  struct v4l2_subdev_state *sd_state,
+				  struct v4l2_subdev_frame_size_enum *fse)
+{
+	if (fse->index >= ARRAY_SIZE(supported_modes))
+		return -EINVAL;
+
+	if (fse->code != MEDIA_BUS_FMT_SBGGR10_1X10)
+		return -EINVAL;
+
+	fse->min_width = supported_modes[fse->index].width;
+	fse->max_width = fse->min_width;
+	fse->min_height = supported_modes[fse->index].height;
+	fse->max_height = fse->min_height;
+	return 0;
+}
+
+static int hm2051_enum_frame_interval(struct v4l2_subdev *sd,
+				      struct v4l2_subdev_state *sd_state,
+				      struct v4l2_subdev_frame_interval_enum *fie)
+{
+	unsigned int i;
+
+	if (fie->index > 0 || fie->code != MEDIA_BUS_FMT_SBGGR10_1X10)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(supported_modes); i++) {
+		if (fie->width == supported_modes[i].width &&
+		    fie->height == supported_modes[i].height) {
+			fie->interval.numerator = 1;
+			fie->interval.denominator = supported_modes[i].fps;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+
+static void hm2051_fill_pad_format(const struct hm2051_mode *mode,
+				   struct v4l2_mbus_framefmt *fmt)
+{
+	fmt->width = mode->width;
+	fmt->height = mode->height;
+	fmt->code = MEDIA_BUS_FMT_SBGGR10_1X10;
+	fmt->field = V4L2_FIELD_NONE;
+	fmt->colorspace = V4L2_COLORSPACE_RAW;
+}
+
+static int hm2051_init_state(struct v4l2_subdev *sd,
+			     struct v4l2_subdev_state *sd_state)
+{
+	struct v4l2_mbus_framefmt *fmt =
+		v4l2_subdev_state_get_format(sd_state, 0);
+
+	hm2051_fill_pad_format(&supported_modes[0], fmt);
+	return 0;
+}
+
+static int hm2051_set_pad_format(struct v4l2_subdev *sd,
+				 struct v4l2_subdev_state *sd_state,
+				 struct v4l2_subdev_format *fmt)
+{
+	struct hm2051 *hm2051 = to_hm2051(sd);
+	const struct hm2051_mode *mode;
+	struct v4l2_mbus_framefmt *framefmt;
+
+	mode = v4l2_find_nearest_size(supported_modes,
+				      ARRAY_SIZE(supported_modes),
+				      width, height,
+				      fmt->format.width, fmt->format.height);
+
+	hm2051_fill_pad_format(mode, &fmt->format);
+
+	framefmt = v4l2_subdev_state_get_format(sd_state, 0);
+	*framefmt = fmt->format;
+
+	if (fmt->which == V4L2_SUBDEV_FORMAT_ACTIVE) {
+		mutex_lock(&hm2051->lock);
+		hm2051->cur_mode = mode;
+		mutex_unlock(&hm2051->lock);
+	}
+
+	return 0;
+}
+
+static int hm2051_get_selection(struct v4l2_subdev *sd,
+				struct v4l2_subdev_state *sd_state,
+				struct v4l2_subdev_selection *sel)
+{
+	switch (sel->target) {
+	case V4L2_SEL_TGT_NATIVE_SIZE:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+		sel->r.left = 0;
+		sel->r.top = 0;
+		sel->r.width = HM2051_NATIVE_WIDTH;
+		sel->r.height = HM2051_NATIVE_HEIGHT;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int hm2051_s_stream(struct v4l2_subdev *sd, int enable)
+{
+	struct hm2051 *hm2051 = to_hm2051(sd);
+	struct i2c_client *client = v4l2_get_subdevdata(sd);
+	int ret = 0;
+
+	mutex_lock(&hm2051->lock);
+
+	if (hm2051->streaming == !!enable)
+		goto unlock;
+
+	if (enable) {
+		ret = pm_runtime_resume_and_get(&client->dev);
+		if (ret < 0)
+			goto unlock;
+
+		ret = hm2051_write_regs(client, hm2051_init_regs,
+					ARRAY_SIZE(hm2051_init_regs));
+		if (ret)
+			goto err_rpm;
+
+		ret = hm2051_write_regs(client, hm2051->cur_mode->regs,
+					hm2051->cur_mode->num_regs);
+		if (ret)
+			goto err_rpm;
+
+		ret = __v4l2_ctrl_handler_setup(&hm2051->ctrl_handler);
+		if (ret)
+			goto err_rpm;
+
+		ret = hm2051_write_regs(client, hm2051_stream_on_regs,
+					ARRAY_SIZE(hm2051_stream_on_regs));
+		if (ret)
+			goto err_rpm;
+
+		hm2051->streaming = true;
+	} else {
+		hm2051_write_regs(client, hm2051_stream_off_regs,
+				  ARRAY_SIZE(hm2051_stream_off_regs));
+		pm_runtime_put(&client->dev);
+		hm2051->streaming = false;
+	}
+
+	mutex_unlock(&hm2051->lock);
+	return 0;
+
+err_rpm:
+	pm_runtime_put(&client->dev);
+unlock:
+	mutex_unlock(&hm2051->lock);
+	return ret;
+}
+
+static const struct v4l2_subdev_video_ops hm2051_video_ops = {
+	.s_stream = hm2051_s_stream,
+};
+
+static const struct v4l2_subdev_pad_ops hm2051_pad_ops = {
+	.enum_mbus_code = hm2051_enum_mbus_code,
+	.enum_frame_size = hm2051_enum_frame_size,
+	.enum_frame_interval = hm2051_enum_frame_interval,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = hm2051_set_pad_format,
+	.get_selection = hm2051_get_selection,
+};
+
+static const struct v4l2_subdev_ops hm2051_subdev_ops = {
+	.video = &hm2051_video_ops,
+	.pad = &hm2051_pad_ops,
+};
+
+static const struct v4l2_subdev_internal_ops hm2051_internal_ops = {
+	.init_state = hm2051_init_state,
+};
+
+static int hm2051_probe(struct i2c_client *client)
+{
+	struct hm2051 *hm2051;
+	int ret;
+
+	hm2051 = devm_kzalloc(&client->dev, sizeof(*hm2051), GFP_KERNEL);
+	if (!hm2051)
+		return -ENOMEM;
+
+	mutex_init(&hm2051->lock);
+	hm2051->cur_mode = &supported_modes[0];
+
+	hm2051->xvclk = devm_clk_get(&client->dev, "xvclk");
+	if (IS_ERR(hm2051->xvclk)) {
+		ret = dev_err_probe(&client->dev, PTR_ERR(hm2051->xvclk),
+				    "failed to get xvclk\n");
+		goto err_mutex;
+	}
+
+	hm2051->reset_gpio = devm_gpiod_get_optional(&client->dev, "reset",
+						     GPIOD_OUT_HIGH);
+	if (IS_ERR(hm2051->reset_gpio)) {
+		ret = PTR_ERR(hm2051->reset_gpio);
+		goto err_mutex;
+	}
+
+	hm2051->powerdown_gpio = devm_gpiod_get_optional(&client->dev, "powerdown",
+							 GPIOD_OUT_HIGH);
+	if (IS_ERR(hm2051->powerdown_gpio)) {
+		ret = PTR_ERR(hm2051->powerdown_gpio);
+		goto err_mutex;
+	}
+
+	v4l2_i2c_subdev_init(&hm2051->sd, client, &hm2051_subdev_ops);
+	hm2051->sd.internal_ops = &hm2051_internal_ops;
+	hm2051->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
+	hm2051->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
+
+	hm2051->pad.flags = MEDIA_PAD_FL_SOURCE;
+	ret = media_entity_pads_init(&hm2051->sd.entity, 1, &hm2051->pad);
+	if (ret)
+		goto err_mutex;
+
+	ret = hm2051_init_controls(hm2051);
+	if (ret)
+		goto err_media;
+
+	ret = hm2051_power_on(hm2051);
+	if (ret)
+		goto err_media;
+
+	pm_runtime_set_active(&client->dev);
+	pm_runtime_enable(&client->dev);
+
+	ret = hm2051_identify(client);
+	if (ret) {
+		hm2051_power_off(hm2051);
+		goto err_rpm;
+	}
+
+	hm2051->sd.state_lock = hm2051->ctrl_handler.lock;
+	ret = v4l2_subdev_init_finalize(&hm2051->sd);
+	if (ret)
+		goto err_rpm;
+
+	ret = v4l2_async_register_subdev_sensor(&hm2051->sd);
+	if (ret)
+		goto err_subdev_cleanup;
+
+	pm_runtime_idle(&client->dev);
+	return 0;
+
+err_subdev_cleanup:
+	v4l2_subdev_cleanup(&hm2051->sd);
+err_rpm:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_set_suspended(&client->dev);
+	v4l2_ctrl_handler_free(&hm2051->ctrl_handler);
+err_media:
+	media_entity_cleanup(&hm2051->sd.entity);
+err_mutex:
+	mutex_destroy(&hm2051->lock);
+	return ret;
+}
+
+static void hm2051_remove(struct i2c_client *client)
+{
+	struct v4l2_subdev *sd = i2c_get_clientdata(client);
+	struct hm2051 *hm2051 = to_hm2051(sd);
+
+	v4l2_async_unregister_subdev(sd);
+	v4l2_subdev_cleanup(sd);
+	media_entity_cleanup(&sd->entity);
+	v4l2_ctrl_handler_free(&hm2051->ctrl_handler);
+	pm_runtime_disable(&client->dev);
+	pm_runtime_set_suspended(&client->dev);
+	mutex_destroy(&hm2051->lock);
+}
+
+static const struct acpi_device_id hm2051_acpi_ids[] = {
+	{ "HIMX2051" },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, hm2051_acpi_ids);
+
+static const struct i2c_device_id hm2051_id_table[] = {
+	{ "hm2051" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, hm2051_id_table);
+
+static struct i2c_driver hm2051_i2c_driver = {
+	.driver = {
+		.name = "hm2051",
+		.acpi_match_table = hm2051_acpi_ids,
+	},
+	.probe = hm2051_probe,
+	.remove = hm2051_remove,
+	.id_table = hm2051_id_table,
+};
+module_i2c_driver(hm2051_i2c_driver);
+
+MODULE_DESCRIPTION("Himax HM2051 CMOS image sensor driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/media/i2c/hm2051_tables.h b/drivers/media/i2c/hm2051_tables.h
new file mode 100644
index 0000000..4945daa
--- /dev/null
+++ b/drivers/media/i2c/hm2051_tables.h
@@ -0,0 +1,304 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __HM2051_TABLES_H__
+#define __HM2051_TABLES_H__
+
+#include <linux/types.h>
+
+#define HM2051_REG_DELAY	0xffff
+
+struct hm2051_reg {
+	u16 reg;
+	u16 val;
+};
+
+static const struct hm2051_reg hm2051_init_regs[] = {
+	{ 0x0022, 0x00 },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ 0x0005, 0x02 },
+	{ HM2051_REG_DELAY, 0x0064 },
+	{ 0x0026, 0x08 },
+	{ 0x002a, 0x52 },
+	{ 0x0006, 0x00 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x13 },
+	{ 0x002b, 0x00 },
+	{ 0x002c, 0x06 },
+	{ 0x0040, 0x00 },
+	{ 0x0044, 0x03 },
+	{ 0x0045, 0x63 },
+	{ 0x0046, 0x5f },
+	{ 0x0049, 0xc0 },
+	{ 0x004b, 0x03 },
+	{ 0x0070, 0x2f },
+	{ 0x0072, 0xfb },
+	{ 0x0073, 0x77 },
+	{ 0x0075, 0x40 },
+	{ 0x0078, 0x65 },
+	{ 0x0080, 0x98 },
+	{ 0x0082, 0x09 },
+	{ 0x0083, 0x3c },
+	{ 0x0087, 0x41 },
+	{ 0x008d, 0x20 },
+	{ 0x008e, 0x30 },
+	{ 0x009d, 0x11 },
+	{ 0x009e, 0x12 },
+	{ 0x0090, 0x00 },
+	{ 0x0091, 0x01 },
+	{ 0x0092, 0x02 },
+	{ 0x0093, 0x03 },
+	{ 0x00c0, 0x64 },
+	{ 0x00c1, 0x15 },
+	{ 0x00c2, 0x00 },
+	{ 0x00c3, 0x02 },
+	{ 0x00c4, 0x0b },
+	{ 0x00c6, 0x83 },
+	{ 0x00c7, 0x02 },
+	{ 0x00cc, 0x00 },
+	{ 0x4b3b, 0x12 },
+	{ 0x4b41, 0x10 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x12 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x80 },
+	{ 0x015d, 0x20 },
+	{ 0x0160, 0x65 },
+	{ 0x001d, 0x40 },
+	{ 0x0006, 0x00 },
+	{ 0x000d, 0x00 },
+	{ 0x000e, 0x00 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x13 },
+	{ 0x0160, 0x65 },
+	{ 0x0183, 0x00 },
+	{ 0x0123, 0xc5 },
+	{ 0x4b50, 0x08 },
+	{ 0x4b51, 0xe2 },
+	{ 0x4b0a, 0x06 },
+	{ 0x4b0b, 0x50 },
+	{ 0x4b20, 0x9e },
+	{ 0x4b07, 0xbd },
+	{ 0x4b30, 0x0e },
+	{ 0x4b30, 0x0f },
+};
+
+static const struct hm2051_reg hm2051_1616x1216_regs[] = {
+	{ 0x0022, 0x00 },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ 0x0005, 0x02 },
+	{ HM2051_REG_DELAY, 0x0096 },
+	{ 0x0026, 0x07 },
+	{ 0x002a, 0x43 },
+	{ 0x0006, 0x00 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x13 },
+	{ 0x002b, 0x00 },
+	{ 0x002c, 0x06 },
+	{ 0x0040, 0x00 },
+	{ 0x0044, 0x03 },
+	{ 0x0045, 0x63 },
+	{ 0x0046, 0x5f },
+	{ 0x0049, 0xc0 },
+	{ 0x004b, 0x03 },
+	{ 0x0070, 0x2f },
+	{ 0x0072, 0xfb },
+	{ 0x0073, 0x77 },
+	{ 0x0075, 0x40 },
+	{ 0x0078, 0x65 },
+	{ 0x0080, 0x98 },
+	{ 0x0082, 0x09 },
+	{ 0x0083, 0x3c },
+	{ 0x0087, 0x41 },
+	{ 0x008d, 0x20 },
+	{ 0x008e, 0x30 },
+	{ 0x009d, 0x11 },
+	{ 0x009e, 0x12 },
+	{ 0x0090, 0x00 },
+	{ 0x0091, 0x01 },
+	{ 0x0092, 0x02 },
+	{ 0x0093, 0x03 },
+	{ 0x00c0, 0x64 },
+	{ 0x00c1, 0x15 },
+	{ 0x00c2, 0x00 },
+	{ 0x00c3, 0x02 },
+	{ 0x00c4, 0x0b },
+	{ 0x00c6, 0x83 },
+	{ 0x00c7, 0x02 },
+	{ 0x00cc, 0x00 },
+	{ 0x4b3b, 0x12 },
+	{ 0x4b41, 0x10 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x12 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x80 },
+	{ 0x015d, 0x20 },
+	{ 0x0160, 0x65 },
+	{ 0x001d, 0x40 },
+	{ 0x0006, 0x00 },
+	{ 0x000d, 0x00 },
+	{ 0x000e, 0x00 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x13 },
+	{ 0x0160, 0x65 },
+	{ 0x0183, 0x00 },
+	{ 0x0123, 0xc5 },
+	{ 0x4b50, 0x08 },
+	{ 0x4b51, 0xe2 },
+	{ 0x4b0a, 0x06 },
+	{ 0x4b0b, 0x50 },
+	{ 0x4b20, 0x9e },
+	{ 0x4b07, 0xbd },
+	{ 0x4b30, 0x0e },
+	{ 0x4b30, 0x0f },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ 0x0005, 0x02 },
+	{ 0x0025, 0x00 },
+	{ 0x0100, 0x01 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x10 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x30 },
+	{ 0x015d, 0xff },
+	{ 0x0160, 0x61 },
+};
+
+static const struct hm2051_reg hm2051_1296x736_regs[] = {
+	{ 0x0022, 0x00 },
+	{ HM2051_REG_DELAY, 0x0028 },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ HM2051_REG_DELAY, 0x0032 },
+	{ 0x0005, 0x02 },
+	{ HM2051_REG_DELAY, 0x0064 },
+	{ 0x0026, 0x07 },
+	{ 0x002a, 0x43 },
+	{ 0x0006, 0x04 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x1b },
+	{ 0x002b, 0x00 },
+	{ 0x002c, 0x06 },
+	{ 0x0040, 0x00 },
+	{ 0x0044, 0x03 },
+	{ 0x0045, 0x63 },
+	{ 0x0046, 0x5f },
+	{ 0x0049, 0xc0 },
+	{ 0x004b, 0x03 },
+	{ 0x0070, 0x2f },
+	{ 0x0072, 0xfb },
+	{ 0x0073, 0x77 },
+	{ 0x0075, 0x40 },
+	{ 0x0078, 0x65 },
+	{ 0x0080, 0x98 },
+	{ 0x0082, 0x09 },
+	{ 0x0083, 0x3c },
+	{ 0x0087, 0x41 },
+	{ 0x008d, 0x20 },
+	{ 0x008e, 0x30 },
+	{ 0x009d, 0x11 },
+	{ 0x009e, 0x12 },
+	{ 0x0090, 0x00 },
+	{ 0x0091, 0x01 },
+	{ 0x0092, 0x02 },
+	{ 0x0093, 0x03 },
+	{ 0x00c0, 0x64 },
+	{ 0x00c1, 0x15 },
+	{ 0x00c2, 0x00 },
+	{ 0x00c3, 0x02 },
+	{ 0x00c4, 0x0b },
+	{ 0x00c6, 0x83 },
+	{ 0x00c7, 0x02 },
+	{ 0x00cc, 0x00 },
+	{ 0x4b3b, 0x12 },
+	{ 0x4b41, 0x10 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x12 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x80 },
+	{ 0x015d, 0x20 },
+	{ 0x0160, 0x65 },
+	{ 0x0123, 0xd5 },
+	{ 0x0660, 0x00 },
+	{ 0x0661, 0xa0 },
+	{ 0x0662, 0x05 },
+	{ 0x0663, 0xaf },
+	{ 0x0664, 0x00 },
+	{ 0x0665, 0x2e },
+	{ 0x0666, 0x03 },
+	{ 0x0667, 0x0d },
+	{ 0x4b50, 0x00 },
+	{ 0x4b51, 0xcd },
+	{ 0x4b0a, 0x05 },
+	{ 0x4b0b, 0x10 },
+	{ 0x4b20, 0xde },
+	{ 0x4b07, 0xbd },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ 0x0005, 0x03 },
+	{ 0x0025, 0x00 },
+	{ 0x0100, 0x01 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x10 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x30 },
+	{ 0x015d, 0xff },
+	{ 0x0160, 0x61 },
+};
+
+static const struct hm2051_reg hm2051_stream_on_regs[] = {
+	{ 0x0100, 0x01 },
+	{ 0x0101, 0x01 },
+	{ 0x0005, 0x01 },
+};
+
+static const struct hm2051_reg hm2051_stream_off_regs[] = {
+	{ 0x0005, 0x00 },
+};
+
+#endif /* __HM2051_TABLES_H__ */
-- 
2.56.1

