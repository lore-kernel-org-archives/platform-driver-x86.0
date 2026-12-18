Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582871;
	b=He4aACl9IlnEgosiMrS9VAtYxm5q57UGevQURW2ZXRD2u2LSTsd4wFtcqeTsTkgoUS9W
	 NIVfn3CnukwVk3OqnATbysmvHkjtscS3vmgqucUwxmoClN68IQh8jHzeaQ0HtpkqSZEGB
	 eoaCI8yHMgnOBlpDIiUIc4mqMDcfXHZbn/p6s5iR9sGtS7A1sJp99nWG4iRyh+Wa4Luzn
	 zw1fx4nkfyOA0NiUAqGH0jUdQdDNz+EzuGFsqlJjQGgJgoxPiUHJEMKok9jYwLbXTDT5K
	 zZxRvIR/sCog7+iZPryJd8ngQhn6wWNrLLuS1DG5ypdM2XSCCR9+ce7oZMOwRUZPzTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582871;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=ssH+BoCYqMC8b2cX8WpglCN1GPNL3bTUyBb5Y0C8T+0=;
	b=t8XLI3hWy1ffVdHUqPBOfcnC0KFxltm7TtjTj8CksRug8JkpGEi9fRY8B9DciXdach+3
	 a5aJAYx5xRrm+jT5WjXULbVGc0TSKOFqexMYV3yu7KKUCoojHdPxlKCN9YoTSQZP1wvn0
	 7mIrkisikuZFSdPnpFuxQlVn95u6OM5qvEwEZNHlZ8RpGKxKSKWkRXKHbvMIri82vkBS7
	 3g2pwULgO1hXT3iIcFi7STGxvFbiTt/5byzqbBew+QJL0gbrTWTRZFJ8lNq2nV+vzK9Ax
	 OGY576K741+6tUba5xaLw0WHRxU7LRjVDG/paYHNCePFRKeQCtghn5veyqHJW6O99KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=uGQ6PHMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.39
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011039.outbound.protection.outlook.com [52.103.32.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791A6606A32E;
	Fri, 18 Dec 2026 08:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791A6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=uGQ6PHMK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jzIheOnHWcc2ZP4LdM1dcGR8Lat8scEzdn0wG8KyY3FKvhyCS4zhnxbj/9/8czS8HD0yb2dL5PfIWUhaxwaGYBPDWTDcrGDBeG+xpYdQNNPA9X/YTN4N5XuRqdl3PyMeVTxkSlpqvS+yN0uLcjgHQwzZ9T2b3p0MEfZuU2xyxZknOUn28HNZSXN4xgpO70QFTy8TWx9Xystu2KEaWb8L8b2R4NCjSYP4cTSWwHLdrcy5bOHf5z2BKUb746LzThpOUZfpbDKRkDl4Ik86KV1zMA9oDH+TMIFAr4suUMVrabt35uLuhyCSjvmlj9gt9egMSQOeRvw+CIwtDX+s/CNDlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssH+BoCYqMC8b2cX8WpglCN1GPNL3bTUyBb5Y0C8T+0=;
 b=QgrHdmRN+m5ZKzw+eLhTO2NluucdDIrrMyVIJ5VnU9jvDBqNpAgagbG5x2Yx7Nv0vMGIcHOsyFaOhMvL4GzT/osWcY0XhJ5kXZEme97/LhIeqY5L5Ny1Qw2CvY8J6htcp5NJYtw9wU9pUgAxIODVUBcZnRRJqBz9ku4UcES5nm+bPLOoi8x0VDbUtecXCksgUKe2J4fAaJ3mHQZNcyzW8a1rh4zsQ4fN+C8jSnN7AHBYcZl7wGSL3jGAMdhBltC3fh8rvlAVwhywb0cGYQfhO9vzo3oIHcZLPT+OwGYvJbPOmR2v/L8mFluXKafd0pipLBrrzTq0a/oWnCYSJBuJqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ssH+BoCYqMC8b2cX8WpglCN1GPNL3bTUyBb5Y0C8T+0=;
 b=uGQ6PHMK83ZIdy5nrGKAoEpkBU2Ml6lkmir82rLSNexQeEuDKQ8KSqi+yXfkouzQRIXHSlRGi6Psvv0wyxLOFLsV2AcSq6pmVo2npvQ4VrUIH9CND48cWK7fCbaWvwlpjWFZoP3aVuMEcdHj4EU/CwxLIzUAh2Pa68M2HabE65f1rtRsPfBcyw12rx8rcme8hT3TIi40Ly6vvs4lDt0v28JoS1Gdgw0sDSCYCJtslRxNsLnw2ChKspyIE7p4+6zkNVdpAPdaCzrv7m3GffYIMU6YLwMx4aOFZEyC5WQpBGR/w9jFi3cRmL7BlVZC7p8wZX078GC3Fg+KWUvSTYdzIg==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by PAWP192MB2250.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 08:34:28 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 08:34:28 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: linux-media@vger.kernel.org
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH] media: ov8858: Add 19.2 MHz xvclk PLL support
Date: Fri, 18 Dec 2026 11:34:19 +0300
Message-ID:
 <PA1P192MB32609B8AD1CB3C2B3DCD7E9CB75C2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0133.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:d0::15)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261218083419.6460-1-kkituyi@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|PAWP192MB2250:EE_
X-MS-PublicTrafficType: Email
client-request-id: 84aed79f-88d4-4e88-ab5a-421ce36e6526
request-id: 1fc6d6bb-9e2f-4057-40b1-08df5ce1ba8a
X-MS-Office365-Filtering-Correlation-Id: 1fc6d6bb-9e2f-4057-40b1-08df5ce1ba8a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|25010399006|24021099003|19110799012|8060799015|260925184616899003|5062599005|25031999004|23021999003|41001999006|12121999013|5072599009|15080799012|40105399003|30101999006|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Wg4duHEsx17cXS0hPNYHiaUvck7BavdIAoZlCD7fX4fCxxl9EE86uiefW+Yy?=
 =?us-ascii?Q?r8n8mmxoAaWF5zBS2dt82lrVadI/82LmnSFrxElFf4CTSk6U2jRKddBFOYrj?=
 =?us-ascii?Q?V2l0BsNedNbF2ABt59tmL4TgPg15Ktux7DY7sDGPA2Vp+WbKyrYHZ38j1u4N?=
 =?us-ascii?Q?wMnNnJgUk1zIdNTmCEtI4A3suDYg2S4box5KLWJP4p6dWXW56iUQx0UgRKxW?=
 =?us-ascii?Q?/uD3IqQTnwiPOnS4UiuO02N2PQ1mJ2F2pDBrKCnpYt9vVp7pzkzCTDlRoeYd?=
 =?us-ascii?Q?skA1c6jTEloB2s4hVS8O/so0mi4do+W0Wda/kHeVLHFQgav9dS/JIdB8r+cz?=
 =?us-ascii?Q?S5KJAYQJUQnrRzJKfYc3RtZ+Gh+QngN1+LqJu6HWESjbo8t4Qj61XozXOnGn?=
 =?us-ascii?Q?r6klLYdmx5hyrNiFA16qYoEoOICdQeID6MYsIythGDW2e1b5I8gHRbee11uD?=
 =?us-ascii?Q?OUV+rgCSqQha4ulN+1aoZ0L76Xi4jtF6ve7HSkd/ECVEDya2rCCIGxCzmsra?=
 =?us-ascii?Q?GPVRJbFJa6FvI8NHDvmmM3eU4Eow5K5Bl1VMzlipCpnATeqzFvh63dx1iRbY?=
 =?us-ascii?Q?pTgwYYq3SDE+e33vEXBjE4iXMUT2sd29ODR05NwDJF2ezJjDrp0mGVsfmGS3?=
 =?us-ascii?Q?+DMupi+HGuJBNDnasAeiepICBX3dtRgXcBu6u/7M91JjIf6CMtopdfuSyBfZ?=
 =?us-ascii?Q?ULDn+3AGAkJmHozzYkP5jpKrk7BxWxIp+NKIawc5O+GroVJEE/wlO/TPHDvy?=
 =?us-ascii?Q?Nx7gZHmnNNnM+TYyaiSRTn712oaj6WGTq4k3dptzxBtNXAA03FKlQ/3xhzp1?=
 =?us-ascii?Q?HQkmbCXDAgbdz8ViENv/9Xw/IcUYX31D2LFRQMuenoCFv4EDHh60JJCtCb1M?=
 =?us-ascii?Q?dmeXRlS8o99LfpNcynaWC0Lbw/zR8QvMdbRXtHSQmzJAPgt/YbLLdc4TBana?=
 =?us-ascii?Q?MpyKzm6n1bvtXzM0xVC4ypbiWrKZcPTQDCNmd+YCugxcWFD03uqpw2boz2pg?=
 =?us-ascii?Q?5r/MnpWIrjuhi52pcpciOYJLIxyFpC2Zkggee9BiIRLhXlcu2vbfZf+k88dl?=
 =?us-ascii?Q?6e/ctdaN/m79plNKrCTLXA1+bcPi6sNPlo7FE9Odl0pGzOFhKJOnQeCAvRYf?=
 =?us-ascii?Q?qdlrIW9xOLXd?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0skCrj+gguwYembIP9dPY+DXqIBSyMhWalDs2y0ph4qrxq1gqshKC0Fql2j0?=
 =?us-ascii?Q?jF45tKp2IYTIPVDupqGV/KVmktQ/nyNPS516m079WeqhRV3v4uKm435iF8/h?=
 =?us-ascii?Q?0N/uCY5RNq4mUWl54FqW4IYzuWLllnbZ9x2VG0RgIiugQ18QoObZdQjoZNIQ?=
 =?us-ascii?Q?JLk4D53xP78inNKzMdQgPkEQNOTEQ2Mktbe1ohMYmxe4jCxI2HlpIE2TUwmC?=
 =?us-ascii?Q?MuYeaKhXGLwuoVK6Szn9IP8Ta9KSUep9RAEDIchoctakue8ulAnIL4iGluim?=
 =?us-ascii?Q?gHM7ZQiGyoJyOserJbECplYnLIAlzXcP4bu8ioxccMqN02sdIz3Kp7JsfB+o?=
 =?us-ascii?Q?1x+yV99YtO6Vk4MYIDmtE5o/O+OfNv578BNRouY1RGIxf6rZL8gfgHbNYx9N?=
 =?us-ascii?Q?FHleZVKuG/eL57gUJfK9ejyE9aiRlM8tP/gQcPJ3WHndmu9sshH2+I93mUAn?=
 =?us-ascii?Q?alEdyyO503W6S+fcYlilsaOdvhlMCjM3Cgegte35dSGbwQb7gr9fMYlSgcUr?=
 =?us-ascii?Q?++ak6pVZQO6wdeEdtDBz+DMHcqmEw45iuCbSadv4QziEuV+pPkaKr5YufPyd?=
 =?us-ascii?Q?b9ZOUzy+2GJhqaTbCm9EinfFjK3HyoW7nsAxFmY7vHGS4ARA5FnsNSVlAXzI?=
 =?us-ascii?Q?UMTckhDtKH2zNHzNsFcmClkazkaiV1F5DTgnxIXGdxKCp7Ki+Bp73eT/Hpxc?=
 =?us-ascii?Q?HQ3pio7AnYZtULazpaWpZdTmrg8NZXAfGPwkki3XPIhLNajYTuk1dOMJTuCs?=
 =?us-ascii?Q?8ainrTRIZNZFIFIjeMifXkZ3WurVnoVe0yTYrVVLDnGrGDUSYpIxrEGLWjxJ?=
 =?us-ascii?Q?sCw2KbzQXgx0gHmgy7u30Y1K+76ihE9T4rk3Xa9P20TFr68qsZ11B3xr9MjF?=
 =?us-ascii?Q?oo81ZrSSNNVfF8a9qTPQEqDfEHAoNAqHoKzJY0ds0JVjWobX8LqU0PymYN7X?=
 =?us-ascii?Q?0/RbToMbht5tuJ55D3pKwncy0eWcGM+a1JFTy2LL/UFoD8GPyLhrl3S5jZIG?=
 =?us-ascii?Q?+DK6Z/Hgh/xzB/VfOWKX7GyyjJoTtNyvttyaxsO2bL0rQtewuhsA8AXrIc+w?=
 =?us-ascii?Q?CrxWxUiBRW0HFu69pPOOUdrW8UbNikGwehdjpcLcO8PiWvi9M4zZiXA9yb/L?=
 =?us-ascii?Q?LPqJcG3q8793J1+jMonpXVMinHvdKdhbjHX6aMeCUAojzUAvzhfpLgLUVXh/?=
 =?us-ascii?Q?LtaSAjuBq20j85mUd3KOITWDovNZSGM08w16zM3UfdJuhgxq8gDJDvA/wE9T?=
 =?us-ascii?Q?78D0s6NkwTF6GWVjH+BFVcbRvEaRvt4tjemNrmXV/wDu4rUxl8mv/lm6Nq8F?=
 =?us-ascii?Q?DyIvo/Hl/m7xYP0F2egswCGy45tQLYb8plU8QFcaBMUxlg50HVq/7Jas+cIn?=
 =?us-ascii?Q?Otxf3iaDF/C6+YCe9UFjCt9DkClz?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fc6d6bb-9e2f-4057-40b1-08df5ce1ba8a
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:34:28.2765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP192MB2250

On Intel Cherry Trail AtomISP platforms (such as the Athesi RT80 tablet),
ipu-bridge provides a 19.2 MHz xvclk rather than 24 MHz. Using the 24 MHz
PLL1 multiplier (0x0302 = 0x1e) underclocks the MIPI CSI-2 link to
576 Mbps/lane (instead of 720 Mbps/lane), causing periodic line-readout
artifacts.

Support 19.2 MHz xvclk cleanly by setting PLL1 multiplier 0x0302 to 0x25
(37 -> 710.4 MHz) when clk_get_rate(xvclk) is 19.2 MHz, while preserving
0x1e for 24 MHz boards.

Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/media/i2c/ov8858.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov8858.c b/drivers/media/i2c/ov8858.c
index 1111111..2222222 100644
--- a/drivers/media/i2c/ov8858.c
+++ b/drivers/media/i2c/ov8858.c
@@ -31,6 +31,7 @@
 
 #define OV8858_LINK_FREQ		360000000U
 #define OV8858_XVCLK_FREQ		24000000
+#define OV8858_XVCLK_FREQ_19_2		19200000
 
 #define OV8858_REG_SIZE_SHIFT		16
 #define OV8858_REG_ADDR_MASK		0xffff
@@ -39,6 +40,8 @@
 #define OV8858_REG_24BIT(n)		((3U << OV8858_REG_SIZE_SHIFT) | (n))
 
 #define OV8858_REG_SC_CTRL0100		OV8858_REG_8BIT(0x0100)
+#define OV8858_REG_PLL1_MULTI		OV8858_REG_8BIT(0x0302)
+#define OV8858_PLL1_MULTI_19_2		0x25
 #define OV8858_MODE_SW_STANDBY		0x0
 #define OV8858_MODE_STREAMING		0x1
 
@@ -105,6 +108,7 @@
 
 struct ov8858 {
 	struct clk		*xvclk;
+	unsigned long		xvclk_freq;
 	struct gpio_desc	*reset_gpio;
 	struct gpio_desc	*pwdn_gpio;
 	struct regulator_bulk_data supplies[ARRAY_SIZE(ov8858_supply_names)];
@@ -1346,6 +1350,13 @@
 	if (ret)
 		return ret;
 
+	if (ov8858->xvclk_freq == OV8858_XVCLK_FREQ_19_2) {
+		ret = ov8858_write(ov8858, OV8858_REG_PLL1_MULTI,
+				   OV8858_PLL1_MULTI_19_2, NULL);
+		if (ret)
+			return ret;
+	}
+
 	/* 200 usec max to let PLL stabilize. */
 	fsleep(200);
 
@@ -1618,8 +1629,9 @@
 	unsigned long delay_us;
 	int ret;
 
-	if (clk_get_rate(ov8858->xvclk) != OV8858_XVCLK_FREQ)
-		dev_warn(dev, "xvclk mismatched, modes are based on 24MHz\n");
+	if (ov8858->xvclk_freq != OV8858_XVCLK_FREQ &&
+	    ov8858->xvclk_freq != OV8858_XVCLK_FREQ_19_2)
+		dev_warn(dev, "xvclk mismatched, modes are based on 24MHz/19.2MHz\n");
 
 	ret = clk_prepare_enable(ov8858->xvclk);
 	if (ret < 0) {
@@ -1639,7 +1651,7 @@
 	 * transaction, but a double sleep between the release of gpios
 	 * helps with sporadic failures observed at probe time.
 	 */
-	delay_us = DIV_ROUND_UP(8192, OV8858_XVCLK_FREQ / 1000 / 1000);
+	delay_us = DIV_ROUND_UP_ULL(8192ULL * 1000000ULL, ov8858->xvclk_freq);
 
 	gpiod_set_value_cansleep(ov8858->reset_gpio, 0);
 	fsleep(delay_us);
@@ -1883,6 +1895,10 @@
 		return dev_err_probe(dev, PTR_ERR(ov8858->xvclk),
 				     "Failed to get xvclk\n");
 
+	ov8858->xvclk_freq = clk_get_rate(ov8858->xvclk);
+	if (!ov8858->xvclk_freq)
+		ov8858->xvclk_freq = OV8858_XVCLK_FREQ;
+
 	ov8858->reset_gpio = devm_gpiod_get_optional(dev, "reset",
 						     GPIOD_OUT_HIGH);
 	if (IS_ERR(ov8858->reset_gpio))
-- 
2.56.1
