Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368931;
	b=w7I64137Sx0jw7V+3tkwPPyum0L9AoSI23ZxYGP1b7J7o0el+Z3gZKB49Liy8yYs9Vni
	 +MLn01k35C8IfbAiQROQdGDyfKNjYJ9znLT9XKYOQ/r/1RAva+iZH8E8PrlB+wBk9GwNe
	 rH+0N2usuTN6EBLElMoNdBOO/6SuV34txagReziFpz09Fh0aqpp+ZtFsXblOT0jCeLzUw
	 tki3HrITT61yvItyyBd4OqpsEyG+ap0rHazSrD23XJRXtnBecT9BGEKdfEc7gPXnXUse8
	 mClNPwc43QecOlWS0KyFUdr3912ujq/yLIJoI6ujXZjQhNgd8ItXiXpskPVwZ9iW5pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368931;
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
	bh=U17X6lO4zgmjEEG5mA7QTmA6DwD8t76kK7/m4t8m3mU=;
	b=1eKphlkaukYMBRtWd8sHmJhw7A89KfsLFv4TnruXOePPUCUWWDDjBTiS3ASD+geNQgv2
	 i+TUd2lEEwe+Fh1OegYhZZE/4yX/884ojwBcsXJ7HxDWtHHDZxQ4Vr8AoQ7b5HkHnCApi
	 9NXBZt5hmeurW9vLG+hdkzL4gRUN7lMPffrdfLKmTlu+CBu/d6TtEJNQkBg02vptGVvPO
	 E5I4LCs25VyZYqPVMqU7tUdCMjpBaAuY2urhmkFTTFSJehQryA1SV4S6q0Y1pR3J4W389
	 b7j+Rl+jvv+vfJzm4zSuw2BHj7aPqNNR4QPRKDNV8hSKpN+VdvdBpJcpuSv17uYrIIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=jaCNl2kS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.30
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011030.outbound.protection.outlook.com [52.103.33.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAC9606A31D;
	Tue, 15 Dec 2026 21:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=jaCNl2kS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SRbBC1U9ZL7mlYVzaYC80yuzL1jUGWcr6jX9dLXqMcdxc1Vl5Vnr2Y4AmC1xZMzGwax8UBYOYWm1aVurtG+APUnhdhUOFhmrAYQ7rioshavG9posl/PkMHH4/w+GCwZDhAQxLoAVyfoF09OAyQFu/Qh1QSiPc/FFTPe41PBn6p5Sc8pupwtNY5SZ11M3PB0mbOWR/nA8srx/7sxGHv0TeanyiKQKDajPwu9PS0B9y1Qir6imxkfMxKtLJXl6DhvCRZxXFtXZe2gUKzVXZQXx9jc4kaVUPVAuAsc+bbrydwOsA38V+7tEVQXbY66plBy1xy3zW3HD6LzSECUowWF2Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U17X6lO4zgmjEEG5mA7QTmA6DwD8t76kK7/m4t8m3mU=;
 b=ALU13Z7ee7uYr6HkmzSxQ0DAyy/v0lrkIeKGUXFN+uXcDycEW+B3ehss4rgZu2MDb3sLR1SlJJWrpfGvoM5APHrQOpaHh4yrieaqgB2Z2KpGFuhPCab6p1jNkBSmYUqYjbVHLu5v8RZnbx6NfTys/kh3aoi8d50XTayynfrDbxM549rVveowIJ8PcKoAiV3FUyo/ucQD6GhdQH32ZDGNAXgqkfZ/Aa11dihHJXBjq/aI8hPOr99SR3UIoeVEJqjhDDXV2EItjBC+kj5syrSvsgh7fbrJjD1BIeFTkbpaLSAGXHQMxDxjcR4EncH2laKmpbkUHlb3oBveRXtmYeeO+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U17X6lO4zgmjEEG5mA7QTmA6DwD8t76kK7/m4t8m3mU=;
 b=jaCNl2kSV5JDroZ1/wb8vo4nyJsQg8rX5n4djrYhg0RHjzFwUBp6EMHu8SHCsi/Rs4HMgKjxFGT7xyHPDuRkYvbw97toyKQOBnFe/2ogeYsWGHafEM7QKEkCLJ13haX/2LdDwVhg+a3R8cKMeeCOBGYLetH0PD0bJnr4eaIau5ut2GBUmvX5SFWgd19XKbzWODnmOdPf7a8Qa4gjeFlKuGDgVHw4PyIIA5A2zDZXYxYjv5+z7aXtDWSMxoJtaHc6kYymqrctDlYKvA6r90w6TfBNnJh9BNVXCGTU8S/OHmBUfjTymV3DXvlJL2IXkIYOrEEezryXhtZJJPi64xd3BA==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by VI0P192MB3408.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 21:08:48 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 21:08:48 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	linux-media@vger.kernel.org
Cc: Tarang Raval <tarang.raval@siliconsignals.io>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH v2] media: i2c: Add Himax HM2051 camera sensor driver
Date: Wed, 16 Dec 2026 00:08:42 +0300
Message-ID:
 <PA1P192MB3260A1ECBEABEE021B974C3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <MA0P287MB2178D157B3B18CC9A967EAC4884D2@MA0P287MB2178.INDP287.PROD.OUTLOOK.COM>
References: <MA0P287MB2178D157B3B18CC9A967EAC4884D2@MA0P287MB2178.INDP287.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0024.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:71::7)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261215210842.11582-1-kkituyi@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|VI0P192MB3408:EE_
X-MS-PublicTrafficType: Email
client-request-id: 87e38f08-36b9-411d-953a-19d9e12c35a3
request-id: af8664a1-c664-4f30-c1ec-08df5aef9c6a
X-MS-Office365-Filtering-Correlation-Id: af8664a1-c664-4f30-c1ec-08df5aef9c6a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|25031999004|260925184616899003|41001999006|15080799012|5072599009|4140399003|25010399006|24021099003|16041099003|8060799015|19110799012|3412199025|440099028|12091999003|40105399003|53005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?juDKzctkwjQM1o91lQI2NjE4DJYWi8ye+JISe8R66NBsCUBBrkrX5LEsfa12?=
 =?us-ascii?Q?zfJxaAurwxMo7rnCUKqitdlKT0frc4Og96g2i6AqBSoSTRn7hCmvAuzJOtq7?=
 =?us-ascii?Q?3H1EnTeZ91jIdRAuObGMnpRfrFe0NLpY3j+2pX40rK+/D6q1Bx67LhNppsSp?=
 =?us-ascii?Q?mQUDyN1SwQJ3jr6me7HF/wOpmehDfdD/2rqDDlIeEzGGVXtYjXhD3Owh6ilX?=
 =?us-ascii?Q?Ui2SshOOSMdisTj52hKy9dlowuDTvjdcE+erZsvfYATJlsLzq2UebJaLDXQt?=
 =?us-ascii?Q?u/LujQBPqRNFIRhSVuPS1Q40AYUymn3owO7Lnq0apt+2Io/C4VyrXo43Qupt?=
 =?us-ascii?Q?BtsVrxQrzDJpvPikwbHjH2c7wknyAptUDfQwCldgub+TjKsVFruiLZyiyaxr?=
 =?us-ascii?Q?JRW2X1K12D7ySsYqST7UUGAW9KMyFGQ3xJhz7jlGlDh4H+2vYzMvYwpPYRj8?=
 =?us-ascii?Q?LI4ymD2Vjhx6fSD9yLwD/ieZGCRRQi6a56R4kJzh+1O8mZ76a+8KOZPeof/K?=
 =?us-ascii?Q?2Bey7uh0Xw+fBZMVdY9qkVOVRluNjGVMCrrk7xh++qzvsTCeTHNn4TbxoSvF?=
 =?us-ascii?Q?L8EORSYetU8BYas99TZAZiXUk8DMMKo17yxRGsAm/xmvSI5bSA75BpGMbkrO?=
 =?us-ascii?Q?m2VDmyOpH7+D/TTjeTwZyVAckxz8IaELdzkUahzmxXKTON0caK9+LUzgWB7i?=
 =?us-ascii?Q?EfUHBSbOUfqEb/3GSdKBSUHR9Vl5PxJsfVTQLI2FCAZSImdrlIu3MOH1+RBr?=
 =?us-ascii?Q?C1ZbVNGM3kCvdUctTtYMVL6IfzJ99W8Bb3ViMJEKscXmX6F31EjX54TcGbQO?=
 =?us-ascii?Q?KMr1Z9fhzvC8/7uwPbgoL9RNnEk/uN4ha7w++uEnjVk8PjwK1QLEfKMCLbgX?=
 =?us-ascii?Q?lQQq8T2Ea72lm+D4yweYYfhLvR7mgz4A4L4K5uy6Omu5Gn0mvmvu0OvNcTVU?=
 =?us-ascii?Q?KmYngdCdZWo69gEeTqXbCA5ZJhXLq8OCy7aRMUQUi+xqo5oZvmsq7773iv3R?=
 =?us-ascii?Q?wbzI19SOVTQNhU0sTE9dfth7TBV9qcjaAMLptqklBEVPx40fVZmw0/W7ubGw?=
 =?us-ascii?Q?2sQEvuBPrWlGisQJFpqxAhhyF969FRrFMPNS+svZNrZ9Z8KJngY=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mhrHA742kgkszVLahwI78F4NsLL8cE7RpLNOqKpcY551wEdsh1STWHyYtgCf?=
 =?us-ascii?Q?gu4XuiWtZ/vlxEN5PbEpR+3ANECEvSSSbEwrwkbPNmD3z7+rgUlDHvVKFbat?=
 =?us-ascii?Q?zIajHV+P3yz/a8igqf+z5h+hFLh8dH2cADsczpZN1vL5mjowUaoCO2ITt4vj?=
 =?us-ascii?Q?vC80pE8cdluJycBhG9cXkVAY2M9X7VwtlUU9WB9RIUilPewk+ftr/+Cqaazc?=
 =?us-ascii?Q?T6ywxe9+2E6FwZCrzWGGOQRLX/b6Z6VIPyzC5se3OybG2FgI98n/Z9evrj7I?=
 =?us-ascii?Q?7YrGvQ1YTiEoUm4GQJmHu8DGCvdj4P/TzI4Zngp24nIGYvPv5Y/pROmaBhJF?=
 =?us-ascii?Q?ha66hTT9RQvdP4hOAzPcGaT2d42fp4Y+zcuZBxTDnmfaejFik57hkIrrF771?=
 =?us-ascii?Q?dEevl+Tzs6ZBATHfHDFP8W6e2+GanFSRW1/sOmPy3j6DPDf9F8t9VQIYoj3s?=
 =?us-ascii?Q?MjkzCS9JN86IZZU7rKqrkjspZ3nMScCRdRORp6t2lub/F4ovl9dM+BSCal37?=
 =?us-ascii?Q?2S+JV7LsTnrKQU3+t7LeElPJCiqIAtvZ4YUSeIhy8yKrNjFZbUMjSqw2whdz?=
 =?us-ascii?Q?l3wGT26zDTdRe2BXsDruzuPnNbWV2BaThql20Tnt7V5fal1Pr5P7wBBmMvaS?=
 =?us-ascii?Q?WJ83Xmn1mq5M1D7UdBORDAj3EjeMIyxRcHdYyma59la2NUzpVFe/vqICthJh?=
 =?us-ascii?Q?OzkEstC4/kLylZzq4HbAOggdZXYQdmaVLqXdC3nV638Y+f/22ZnxzWQe3zmZ?=
 =?us-ascii?Q?+HFszL04Yor54tC6KMrfeOfeFbPtNTthl8U9ThKbaiHVwUPdi3E/ZpmufgpW?=
 =?us-ascii?Q?3V6Ui0afgU6MYLTLcNZXazhreCf1zImU85ezYhrew72i8zX6MxOsvwjcXxaF?=
 =?us-ascii?Q?Zoz04LuXTcnKh0Zl8qPVE8PDXyiNiq9U7gX9TBUiyfPlBomEzHHIgyPhobt1?=
 =?us-ascii?Q?IQW/S9nZ3fBPBtTVHhnO350+SLaz6qP6ivhdc3RkKITQr0sX0/2otGBFY6Qw?=
 =?us-ascii?Q?FWUB5FuVv/zrNjsYo3HJ9mseMO7UyFty0r6qbYsu70wqaKe9qmR5W+txdWO2?=
 =?us-ascii?Q?IUlL4lXCrh3O8++dnLhbLPLZuztOKxBGcsaXFXN5GR4gAiygNEEHVnya0nh/?=
 =?us-ascii?Q?Xe8HmLgiw186+yA5oP9w/GVvFPYYaVyCuNve+yG1oUjgSluSyzpSgFUg63sH?=
 =?us-ascii?Q?h6yDmSK2FnvkysJh0jfxuy3eZedOuZdvX3RVwlVrcFDJFQeaFtLW/0YlfrN5?=
 =?us-ascii?Q?8w0m6nmEVcLN7D4jYqBc1vKuN1EHri0BTc+RyDldqnnGwU68SVIDpFcJWSSI?=
 =?us-ascii?Q?Dj+WVYZRl66a6M9yj3UQMrEg4Lo4TNJsy/qNJIPEL1lplGkgzw1VMo4uHAEi?=
 =?us-ascii?Q?+pbDOcr5DmrvnZdtKew1TEyTpD1M?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: af8664a1-c664-4f30-c1ec-08df5aef9c6a
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:08:48.1629
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P192MB3408

Add V4L2 subdevice driver for the Himax HM2051 2MP CMOS image sensor
(ACPI HID HIMX2051), supporting 1616x1216 and 1296x736 at 30 fps.

Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
Changes in v2:
- Keep register tables inside drivers/media/i2c/hm2051.c (drop hm2051_tables.h)
- Use container_of_const() in to_hm2051()
- Convert register read/write operations to the V4L2 CCI interface
- Use enable_streams and disable_streams pad ops (with v4l2_subdev_s_stream_helper)

 drivers/media/i2c/hm2051.c | 888 ++++++++++++++++++++++++++++++
 1 file changed, 888 insertions(+)
 create mode 100644 drivers/media/i2c/hm2051.c

diff --git a/drivers/media/i2c/hm2051.c b/drivers/media/i2c/hm2051.c
new file mode 100644
index 0000000..1111111
--- /dev/null
+++ b/drivers/media/i2c/hm2051.c
@@ -0,0 +1,888 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Himax HM2051 CMOS image sensor V4L2 subdevice driver
+ * Register tables and mode parameters extracted from Intel Unicam Windows driver.
+ */
+
+#include <linux/acpi.h>
+#include <linux/clk.h>
+#include <linux/container_of.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/pm_runtime.h>
+#include <media/v4l2-cci.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-device.h>
+#include <media/v4l2-fwnode.h>
+#include <media/v4l2-subdev.h>
+
+#define HM2051_REG_CHIP_ID		CCI_REG16(0x0001)
+#define HM2051_CHIP_ID			0x2051
+
+#define HM2051_REG_CMU_UPDATE		CCI_REG8(0x0000)
+#define HM2051_REG_EXPOSURE		CCI_REG16(0x0015)
+#define HM2051_REG_GAIN			CCI_REG8(0x0018)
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
+struct hm2051_reg_block {
+	const struct cci_reg_sequence *regs;
+	unsigned int num_regs;
+	unsigned int delay_ms;
+};
+
+struct hm2051_mode {
+	u32 width;
+	u32 height;
+	u32 fps;
+	u32 hts;
+	u32 vts;
+	const struct hm2051_reg_block *blocks;
+	unsigned int num_blocks;
+};
+
+static const struct cci_reg_sequence hm2051_init_regs_part0[] = {
+	{ CCI_REG8(0x0022), 0x00 },
+	{ CCI_REG8(0x0000), 0x00 },
+	{ CCI_REG8(0x0100), 0x00 },
+	{ CCI_REG8(0x0101), 0x00 },
+	{ CCI_REG8(0x0005), 0x02 },
+};
+
+static const struct cci_reg_sequence hm2051_init_regs_part1[] = {
+	{ CCI_REG8(0x0026), 0x08 },
+	{ CCI_REG8(0x002a), 0x52 },
+	{ CCI_REG8(0x0006), 0x00 },
+	{ CCI_REG8(0x000f), 0x00 },
+	{ CCI_REG8(0x0024), 0x40 },
+	{ CCI_REG8(0x0027), 0x23 },
+	{ CCI_REG8(0x0065), 0x01 },
+	{ CCI_REG8(0x0074), 0x13 },
+	{ CCI_REG8(0x002b), 0x00 },
+	{ CCI_REG8(0x002c), 0x06 },
+	{ CCI_REG8(0x0040), 0x00 },
+	{ CCI_REG8(0x0044), 0x03 },
+	{ CCI_REG8(0x0045), 0x63 },
+	{ CCI_REG8(0x0046), 0x5f },
+	{ CCI_REG8(0x0049), 0xc0 },
+	{ CCI_REG8(0x004b), 0x03 },
+	{ CCI_REG8(0x0070), 0x2f },
+	{ CCI_REG8(0x0072), 0xfb },
+	{ CCI_REG8(0x0073), 0x77 },
+	{ CCI_REG8(0x0075), 0x40 },
+	{ CCI_REG8(0x0078), 0x65 },
+	{ CCI_REG8(0x0080), 0x98 },
+	{ CCI_REG8(0x0082), 0x09 },
+	{ CCI_REG8(0x0083), 0x3c },
+	{ CCI_REG8(0x0087), 0x41 },
+	{ CCI_REG8(0x008d), 0x20 },
+	{ CCI_REG8(0x008e), 0x30 },
+	{ CCI_REG8(0x009d), 0x11 },
+	{ CCI_REG8(0x009e), 0x12 },
+	{ CCI_REG8(0x0090), 0x00 },
+	{ CCI_REG8(0x0091), 0x01 },
+	{ CCI_REG8(0x0092), 0x02 },
+	{ CCI_REG8(0x0093), 0x03 },
+	{ CCI_REG8(0x00c0), 0x64 },
+	{ CCI_REG8(0x00c1), 0x15 },
+	{ CCI_REG8(0x00c2), 0x00 },
+	{ CCI_REG8(0x00c3), 0x02 },
+	{ CCI_REG8(0x00c4), 0x0b },
+	{ CCI_REG8(0x00c6), 0x83 },
+	{ CCI_REG8(0x00c7), 0x02 },
+	{ CCI_REG8(0x00cc), 0x00 },
+	{ CCI_REG8(0x4b3b), 0x12 },
+	{ CCI_REG8(0x4b41), 0x10 },
+	{ CCI_REG8(0x0165), 0x03 },
+	{ CCI_REG8(0x018c), 0x00 },
+	{ CCI_REG8(0x0195), 0x06 },
+	{ CCI_REG8(0x0196), 0x4f },
+	{ CCI_REG8(0x0197), 0x04 },
+	{ CCI_REG8(0x0198), 0xbf },
+	{ CCI_REG8(0x0144), 0x12 },
+	{ CCI_REG8(0x0140), 0x20 },
+	{ CCI_REG8(0x015a), 0x80 },
+	{ CCI_REG8(0x015d), 0x20 },
+	{ CCI_REG8(0x0160), 0x65 },
+	{ CCI_REG8(0x001d), 0x40 },
+	{ CCI_REG8(0x0006), 0x00 },
+	{ CCI_REG8(0x000d), 0x00 },
+	{ CCI_REG8(0x000e), 0x00 },
+	{ CCI_REG8(0x000f), 0x00 },
+	{ CCI_REG8(0x0024), 0x40 },
+	{ CCI_REG8(0x0027), 0x23 },
+	{ CCI_REG8(0x0065), 0x01 },
+	{ CCI_REG8(0x0074), 0x13 },
+	{ CCI_REG8(0x0160), 0x65 },
+	{ CCI_REG8(0x0183), 0x00 },
+	{ CCI_REG8(0x0123), 0xc5 },
+	{ CCI_REG8(0x4b50), 0x08 },
+	{ CCI_REG8(0x4b51), 0xe2 },
+	{ CCI_REG8(0x4b0a), 0x06 },
+	{ CCI_REG8(0x4b0b), 0x50 },
+	{ CCI_REG8(0x4b20), 0x9e },
+	{ CCI_REG8(0x4b07), 0xbd },
+	{ CCI_REG8(0x4b30), 0x0e },
+	{ CCI_REG8(0x4b30), 0x0f },
+};
+
+static const struct hm2051_reg_block hm2051_init_regs_blocks[] = {
+	{ hm2051_init_regs_part0, ARRAY_SIZE(hm2051_init_regs_part0), 100 },
+	{ hm2051_init_regs_part1, ARRAY_SIZE(hm2051_init_regs_part1), 0 },
+};
+
+static const struct cci_reg_sequence hm2051_1616x1216_regs_part0[] = {
+	{ CCI_REG8(0x0022), 0x00 },
+	{ CCI_REG8(0x0000), 0x00 },
+	{ CCI_REG8(0x0100), 0x00 },
+	{ CCI_REG8(0x0101), 0x00 },
+	{ CCI_REG8(0x0005), 0x02 },
+};
+
+static const struct cci_reg_sequence hm2051_1616x1216_regs_part1[] = {
+	{ CCI_REG8(0x0026), 0x07 },
+	{ CCI_REG8(0x002a), 0x43 },
+	{ CCI_REG8(0x0006), 0x00 },
+	{ CCI_REG8(0x000f), 0x00 },
+	{ CCI_REG8(0x0024), 0x40 },
+	{ CCI_REG8(0x0027), 0x23 },
+	{ CCI_REG8(0x0065), 0x01 },
+	{ CCI_REG8(0x0074), 0x13 },
+	{ CCI_REG8(0x002b), 0x00 },
+	{ CCI_REG8(0x002c), 0x06 },
+	{ CCI_REG8(0x0040), 0x00 },
+	{ CCI_REG8(0x0044), 0x03 },
+	{ CCI_REG8(0x0045), 0x63 },
+	{ CCI_REG8(0x0046), 0x5f },
+	{ CCI_REG8(0x0049), 0xc0 },
+	{ CCI_REG8(0x004b), 0x03 },
+	{ CCI_REG8(0x0070), 0x2f },
+	{ CCI_REG8(0x0072), 0xfb },
+	{ CCI_REG8(0x0073), 0x77 },
+	{ CCI_REG8(0x0075), 0x40 },
+	{ CCI_REG8(0x0078), 0x65 },
+	{ CCI_REG8(0x0080), 0x98 },
+	{ CCI_REG8(0x0082), 0x09 },
+	{ CCI_REG8(0x0083), 0x3c },
+	{ CCI_REG8(0x0087), 0x41 },
+	{ CCI_REG8(0x008d), 0x20 },
+	{ CCI_REG8(0x008e), 0x30 },
+	{ CCI_REG8(0x009d), 0x11 },
+	{ CCI_REG8(0x009e), 0x12 },
+	{ CCI_REG8(0x0090), 0x00 },
+	{ CCI_REG8(0x0091), 0x01 },
+	{ CCI_REG8(0x0092), 0x02 },
+	{ CCI_REG8(0x0093), 0x03 },
+	{ CCI_REG8(0x00c0), 0x64 },
+	{ CCI_REG8(0x00c1), 0x15 },
+	{ CCI_REG8(0x00c2), 0x00 },
+	{ CCI_REG8(0x00c3), 0x02 },
+	{ CCI_REG8(0x00c4), 0x0b },
+	{ CCI_REG8(0x00c6), 0x83 },
+	{ CCI_REG8(0x00c7), 0x02 },
+	{ CCI_REG8(0x00cc), 0x00 },
+	{ CCI_REG8(0x4b3b), 0x12 },
+	{ CCI_REG8(0x4b41), 0x10 },
+	{ CCI_REG8(0x0165), 0x03 },
+	{ CCI_REG8(0x018c), 0x00 },
+	{ CCI_REG8(0x0195), 0x06 },
+	{ CCI_REG8(0x0196), 0x4f },
+	{ CCI_REG8(0x0197), 0x04 },
+	{ CCI_REG8(0x0198), 0xbf },
+	{ CCI_REG8(0x0144), 0x12 },
+	{ CCI_REG8(0x0140), 0x20 },
+	{ CCI_REG8(0x015a), 0x80 },
+	{ CCI_REG8(0x015d), 0x20 },
+	{ CCI_REG8(0x0160), 0x65 },
+	{ CCI_REG8(0x001d), 0x40 },
+	{ CCI_REG8(0x0006), 0x00 },
+	{ CCI_REG8(0x000d), 0x00 },
+	{ CCI_REG8(0x000e), 0x00 },
+	{ CCI_REG8(0x000f), 0x00 },
+	{ CCI_REG8(0x0024), 0x40 },
+	{ CCI_REG8(0x0027), 0x23 },
+	{ CCI_REG8(0x0065), 0x01 },
+	{ CCI_REG8(0x0074), 0x13 },
+	{ CCI_REG8(0x0160), 0x65 },
+	{ CCI_REG8(0x0183), 0x00 },
+	{ CCI_REG8(0x0123), 0xc5 },
+	{ CCI_REG8(0x4b50), 0x08 },
+	{ CCI_REG8(0x4b51), 0xe2 },
+	{ CCI_REG8(0x4b0a), 0x06 },
+	{ CCI_REG8(0x4b0b), 0x50 },
+	{ CCI_REG8(0x4b20), 0x9e },
+	{ CCI_REG8(0x4b07), 0xbd },
+	{ CCI_REG8(0x4b30), 0x0e },
+	{ CCI_REG8(0x4b30), 0x0f },
+	{ CCI_REG8(0x0000), 0x00 },
+	{ CCI_REG8(0x0100), 0x00 },
+	{ CCI_REG8(0x0101), 0x00 },
+	{ CCI_REG8(0x0005), 0x02 },
+	{ CCI_REG8(0x0025), 0x00 },
+	{ CCI_REG8(0x0100), 0x01 },
+	{ CCI_REG8(0x0165), 0x03 },
+	{ CCI_REG8(0x018c), 0x00 },
+	{ CCI_REG8(0x0195), 0x06 },
+	{ CCI_REG8(0x0196), 0x4f },
+	{ CCI_REG8(0x0197), 0x04 },
+	{ CCI_REG8(0x0198), 0xbf },
+	{ CCI_REG8(0x0144), 0x10 },
+	{ CCI_REG8(0x0140), 0x20 },
+	{ CCI_REG8(0x015a), 0x30 },
+	{ CCI_REG8(0x015d), 0xff },
+	{ CCI_REG8(0x0160), 0x61 },
+};
+
+static const struct hm2051_reg_block hm2051_1616x1216_regs_blocks[] = {
+	{ hm2051_1616x1216_regs_part0, ARRAY_SIZE(hm2051_1616x1216_regs_part0), 150 },
+	{ hm2051_1616x1216_regs_part1, ARRAY_SIZE(hm2051_1616x1216_regs_part1), 0 },
+};
+
+static const struct cci_reg_sequence hm2051_1296x736_regs_part0[] = {
+	{ CCI_REG8(0x0022), 0x00 },
+};
+
+static const struct cci_reg_sequence hm2051_1296x736_regs_part1[] = {
+	{ CCI_REG8(0x0000), 0x00 },
+	{ CCI_REG8(0x0100), 0x00 },
+	{ CCI_REG8(0x0101), 0x00 },
+};
+
+static const struct cci_reg_sequence hm2051_1296x736_regs_part2[] = {
+	{ CCI_REG8(0x0005), 0x02 },
+};
+
+static const struct cci_reg_sequence hm2051_1296x736_regs_part3[] = {
+	{ CCI_REG8(0x0026), 0x07 },
+	{ CCI_REG8(0x002a), 0x43 },
+	{ CCI_REG8(0x0006), 0x04 },
+	{ CCI_REG8(0x000f), 0x00 },
+	{ CCI_REG8(0x0024), 0x40 },
+	{ CCI_REG8(0x0027), 0x23 },
+	{ CCI_REG8(0x0065), 0x01 },
+	{ CCI_REG8(0x0074), 0x1b },
+	{ CCI_REG8(0x002b), 0x00 },
+	{ CCI_REG8(0x002c), 0x06 },
+	{ CCI_REG8(0x0040), 0x00 },
+	{ CCI_REG8(0x0044), 0x03 },
+	{ CCI_REG8(0x0045), 0x63 },
+	{ CCI_REG8(0x0046), 0x5f },
+	{ CCI_REG8(0x0049), 0xc0 },
+	{ CCI_REG8(0x004b), 0x03 },
+	{ CCI_REG8(0x0070), 0x2f },
+	{ CCI_REG8(0x0072), 0xfb },
+	{ CCI_REG8(0x0073), 0x77 },
+	{ CCI_REG8(0x0075), 0x40 },
+	{ CCI_REG8(0x0078), 0x65 },
+	{ CCI_REG8(0x0080), 0x98 },
+	{ CCI_REG8(0x0082), 0x09 },
+	{ CCI_REG8(0x0083), 0x3c },
+	{ CCI_REG8(0x0087), 0x41 },
+	{ CCI_REG8(0x008d), 0x20 },
+	{ CCI_REG8(0x008e), 0x30 },
+	{ CCI_REG8(0x009d), 0x11 },
+	{ CCI_REG8(0x009e), 0x12 },
+	{ CCI_REG8(0x0090), 0x00 },
+	{ CCI_REG8(0x0091), 0x01 },
+	{ CCI_REG8(0x0092), 0x02 },
+	{ CCI_REG8(0x0093), 0x03 },
+	{ CCI_REG8(0x00c0), 0x64 },
+	{ CCI_REG8(0x00c1), 0x15 },
+	{ CCI_REG8(0x00c2), 0x00 },
+	{ CCI_REG8(0x00c3), 0x02 },
+	{ CCI_REG8(0x00c4), 0x0b },
+	{ CCI_REG8(0x00c6), 0x83 },
+	{ CCI_REG8(0x00c7), 0x02 },
+	{ CCI_REG8(0x00cc), 0x00 },
+	{ CCI_REG8(0x4b3b), 0x12 },
+	{ CCI_REG8(0x4b41), 0x10 },
+	{ CCI_REG8(0x0165), 0x03 },
+	{ CCI_REG8(0x018c), 0x00 },
+	{ CCI_REG8(0x0195), 0x06 },
+	{ CCI_REG8(0x0196), 0x4f },
+	{ CCI_REG8(0x0197), 0x04 },
+	{ CCI_REG8(0x0198), 0xbf },
+	{ CCI_REG8(0x0144), 0x12 },
+	{ CCI_REG8(0x0140), 0x20 },
+	{ CCI_REG8(0x015a), 0x80 },
+	{ CCI_REG8(0x015d), 0x20 },
+	{ CCI_REG8(0x0160), 0x65 },
+	{ CCI_REG8(0x0123), 0xd5 },
+	{ CCI_REG8(0x0660), 0x00 },
+	{ CCI_REG8(0x0661), 0xa0 },
+	{ CCI_REG8(0x0662), 0x05 },
+	{ CCI_REG8(0x0663), 0xaf },
+	{ CCI_REG8(0x0664), 0x00 },
+	{ CCI_REG8(0x0665), 0x2e },
+	{ CCI_REG8(0x0666), 0x03 },
+	{ CCI_REG8(0x0667), 0x0d },
+	{ CCI_REG8(0x4b50), 0x00 },
+	{ CCI_REG8(0x4b51), 0xcd },
+	{ CCI_REG8(0x4b0a), 0x05 },
+	{ CCI_REG8(0x4b0b), 0x10 },
+	{ CCI_REG8(0x4b20), 0xde },
+	{ CCI_REG8(0x4b07), 0xbd },
+	{ CCI_REG8(0x0000), 0x00 },
+	{ CCI_REG8(0x0100), 0x00 },
+	{ CCI_REG8(0x0101), 0x00 },
+	{ CCI_REG8(0x0005), 0x03 },
+	{ CCI_REG8(0x0025), 0x00 },
+	{ CCI_REG8(0x0100), 0x01 },
+	{ CCI_REG8(0x0165), 0x03 },
+	{ CCI_REG8(0x018c), 0x00 },
+	{ CCI_REG8(0x0195), 0x06 },
+	{ CCI_REG8(0x0196), 0x4f },
+	{ CCI_REG8(0x0197), 0x04 },
+	{ CCI_REG8(0x0198), 0xbf },
+	{ CCI_REG8(0x0144), 0x10 },
+	{ CCI_REG8(0x0140), 0x20 },
+	{ CCI_REG8(0x015a), 0x30 },
+	{ CCI_REG8(0x015d), 0xff },
+	{ CCI_REG8(0x0160), 0x61 },
+};
+
+static const struct hm2051_reg_block hm2051_1296x736_regs_blocks[] = {
+	{ hm2051_1296x736_regs_part0, ARRAY_SIZE(hm2051_1296x736_regs_part0), 40 },
+	{ hm2051_1296x736_regs_part1, ARRAY_SIZE(hm2051_1296x736_regs_part1), 50 },
+	{ hm2051_1296x736_regs_part2, ARRAY_SIZE(hm2051_1296x736_regs_part2), 100 },
+	{ hm2051_1296x736_regs_part3, ARRAY_SIZE(hm2051_1296x736_regs_part3), 0 },
+};
+
+static const struct cci_reg_sequence hm2051_stream_on_regs[] = {
+	{ CCI_REG8(0x0100), 0x01 },
+	{ CCI_REG8(0x0101), 0x01 },
+	{ CCI_REG8(0x0005), 0x01 },
+};
+
+static const struct cci_reg_sequence hm2051_stream_off_regs[] = {
+	{ CCI_REG8(0x0005), 0x00 },
+};
+
+static const struct hm2051_mode supported_modes[] = {
+	{
+		.width = 1616,
+		.height = 1216,
+		.fps = 30,
+		.hts = 1800,
+		.vts = 1260,
+		.blocks = hm2051_1616x1216_regs_blocks,
+		.num_blocks = ARRAY_SIZE(hm2051_1616x1216_regs_blocks),
+	},
+	{
+		.width = 1296,
+		.height = 736,
+		.fps = 30,
+		.hts = 1800,
+		.vts = 800,
+		.blocks = hm2051_1296x736_regs_blocks,
+		.num_blocks = ARRAY_SIZE(hm2051_1296x736_regs_blocks),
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
+	struct regmap *regmap;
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
+};
+
+static inline struct hm2051 *to_hm2051(struct v4l2_subdev *sd)
+{
+	return container_of_const(sd, struct hm2051, sd);
+}
+
+static int hm2051_write_reg_blocks(struct regmap *regmap,
+				   const struct hm2051_reg_block *blocks,
+				   unsigned int num_blocks)
+{
+	unsigned int i;
+	int ret = 0;
+
+	for (i = 0; i < num_blocks; i++) {
+		ret = cci_multi_reg_write(regmap, blocks[i].regs,
+					  blocks[i].num_regs, NULL);
+		if (ret)
+			return ret;
+
+		if (blocks[i].delay_ms)
+			msleep(blocks[i].delay_ms);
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
+static int hm2051_identify(struct hm2051 *hm2051)
+{
+	struct i2c_client *client = v4l2_get_subdevdata(&hm2051->sd);
+	u64 id = 0;
+	int ret;
+
+	ret = cci_read(hm2051->regmap, HM2051_REG_CHIP_ID, &id, NULL);
+	if (ret)
+		return ret;
+
+	if (id != HM2051_CHIP_ID) {
+		dev_err(&client->dev, "chip id mismatch: 0x%04llx (expected 0x%04x)\n",
+			id, HM2051_CHIP_ID);
+		return -ENODEV;
+	}
+
+	dev_info(&client->dev, "found HM2051 sensor (chip id 0x%04llx)\n", id);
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
+		cci_write(hm2051->regmap, HM2051_REG_EXPOSURE, ctrl->val, &ret);
+		cci_write(hm2051->regmap, HM2051_REG_CMU_UPDATE, 0x01, &ret);
+		break;
+	case V4L2_CID_ANALOGUE_GAIN:
+		cci_write(hm2051->regmap, HM2051_REG_GAIN, ctrl->val & 0xff,
+			  &ret);
+		cci_write(hm2051->regmap, HM2051_REG_CMU_UPDATE, 0x01, &ret);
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
+	if (fmt->which == V4L2_SUBDEV_FORMAT_ACTIVE)
+		hm2051->cur_mode = mode;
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
+static int hm2051_enable_streams(struct v4l2_subdev *sd,
+				 struct v4l2_subdev_state *state, u32 pad,
+				 u64 streams_mask)
+{
+	struct hm2051 *hm2051 = to_hm2051(sd);
+	struct i2c_client *client = v4l2_get_subdevdata(sd);
+	const struct v4l2_mbus_framefmt *fmt;
+	const struct hm2051_mode *mode;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(&client->dev);
+	if (ret < 0)
+		return ret;
+
+	ret = hm2051_write_reg_blocks(hm2051->regmap, hm2051_init_regs_blocks,
+				      ARRAY_SIZE(hm2051_init_regs_blocks));
+	if (ret)
+		goto err_rpm;
+
+	fmt = v4l2_subdev_state_get_format(state, pad);
+	mode = v4l2_find_nearest_size(supported_modes,
+				      ARRAY_SIZE(supported_modes),
+				      width, height, fmt->width, fmt->height);
+
+	ret = hm2051_write_reg_blocks(hm2051->regmap, mode->blocks,
+				      mode->num_blocks);
+	if (ret)
+		goto err_rpm;
+
+	ret = __v4l2_ctrl_handler_setup(&hm2051->ctrl_handler);
+	if (ret)
+		goto err_rpm;
+
+	ret = cci_multi_reg_write(hm2051->regmap, hm2051_stream_on_regs,
+				  ARRAY_SIZE(hm2051_stream_on_regs), NULL);
+	if (ret)
+		goto err_rpm;
+
+	return 0;
+
+err_rpm:
+	pm_runtime_put(&client->dev);
+	return ret;
+}
+
+static int hm2051_disable_streams(struct v4l2_subdev *sd,
+				  struct v4l2_subdev_state *state, u32 pad,
+				  u64 streams_mask)
+{
+	struct hm2051 *hm2051 = to_hm2051(sd);
+	struct i2c_client *client = v4l2_get_subdevdata(sd);
+
+	cci_multi_reg_write(hm2051->regmap, hm2051_stream_off_regs,
+			    ARRAY_SIZE(hm2051_stream_off_regs), NULL);
+	pm_runtime_put(&client->dev);
+
+	return 0;
+}
+
+static const struct v4l2_subdev_video_ops hm2051_video_ops = {
+	.s_stream = v4l2_subdev_s_stream_helper,
+};
+
+static const struct v4l2_subdev_pad_ops hm2051_pad_ops = {
+	.enum_mbus_code = hm2051_enum_mbus_code,
+	.enum_frame_size = hm2051_enum_frame_size,
+	.enum_frame_interval = hm2051_enum_frame_interval,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = hm2051_set_pad_format,
+	.get_selection = hm2051_get_selection,
+	.enable_streams = hm2051_enable_streams,
+	.disable_streams = hm2051_disable_streams,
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
+	hm2051->regmap = devm_cci_regmap_init_i2c(client, 16);
+	if (IS_ERR(hm2051->regmap))
+		return dev_err_probe(&client->dev, PTR_ERR(hm2051->regmap),
+				     "failed to init CCI regmap\n");
+
+	hm2051->cur_mode = &supported_modes[0];
+
+	hm2051->xvclk = devm_clk_get(&client->dev, "xvclk");
+	if (IS_ERR(hm2051->xvclk))
+		return dev_err_probe(&client->dev, PTR_ERR(hm2051->xvclk),
+				     "failed to get xvclk\n");
+
+	hm2051->reset_gpio = devm_gpiod_get_optional(&client->dev, "reset",
+						     GPIOD_OUT_HIGH);
+	if (IS_ERR(hm2051->reset_gpio))
+		return PTR_ERR(hm2051->reset_gpio);
+
+	hm2051->powerdown_gpio = devm_gpiod_get_optional(&client->dev, "powerdown",
+							 GPIOD_OUT_HIGH);
+	if (IS_ERR(hm2051->powerdown_gpio))
+		return PTR_ERR(hm2051->powerdown_gpio);
+
+	v4l2_i2c_subdev_init(&hm2051->sd, client, &hm2051_subdev_ops);
+	hm2051->sd.internal_ops = &hm2051_internal_ops;
+	hm2051->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
+	hm2051->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
+
+	hm2051->pad.flags = MEDIA_PAD_FL_SOURCE;
+	ret = media_entity_pads_init(&hm2051->sd.entity, 1, &hm2051->pad);
+	if (ret)
+		return ret;
+
+	ret = hm2051_init_controls(hm2051);
+	if (ret)
+		goto err_media;
+
+	ret = hm2051_power_on(hm2051);
+	if (ret)
+		goto err_ctrl;
+
+	pm_runtime_set_active(&client->dev);
+	pm_runtime_enable(&client->dev);
+
+	ret = hm2051_identify(hm2051);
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
+err_ctrl:
+	v4l2_ctrl_handler_free(&hm2051->ctrl_handler);
+err_media:
+	media_entity_cleanup(&hm2051->sd.entity);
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
-- 
2.56.1
