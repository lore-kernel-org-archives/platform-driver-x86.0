Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033324;
	b=VyyN8sKynGT4XhNALC6og/bEK1Eh16U1RyQYCpjbHiJOwR4EWLSgTeHkcbtcdmGZ4N4z
	 yLJSXzoifGXghFctYThUaGvE6juyu0hy6DrafICa50+5rOhVCUgxJgWMpVhIMpg+zZYry
	 8bNafjwKGnZVmOIt+M+Qhe60AxddNcyGsZPfPrYVd+dV2PaNiTZlYnY+7lA/O18U47K0A
	 7kjyDvm92dS3tt3pGtV6gutL25HPd+Exd144Gx8wrDY8JL6rrsjIMAYUoQHNhUdxOfO6L
	 NYu9CTNh48Trj5CpFnb1uAEFdt9QiP14xyBYkefacN5fyUM/SXcYDT28VMVeb8LFwNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033324;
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
	bh=NYpoj6o9sQ6w1xB06KNR334WhFdQO2OiOmK0KHssQ+g=;
	b=sBSabYlGFG1neAwrBexZpJ5Lya7s35Wg7KtRRDlE2XqOov9c9gGsujEW1SmAHdsNIQhA
	 AgHwxTnBNFNbIDQ7LOeXP4TQLGJB7AtT3+GRfLRKMIoFC3olfmIzC4Zsp5T8ET8EkIH/N
	 k8yID4r5v11fC+X1Ul4aaFf29uFNVLvFJ5lkxHrAG5ZChi+8VYH4VwMo2PKgMaPRIISDM
	 xdHZY/YmWweUQgeo5cshgk/J8DhYjTckBEiROM0Ygem54iSHqw/Kii5hNAnq6SzO+CIBs
	 5OICvrqzGZe/WPI3Ye8aFBXovA6FMSXAM/wj3OnQMkxcvBZ1zBghkXy5Lche/QGOiBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=oPsHTBEM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011025.outbound.protection.outlook.com [52.103.39.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80454606A327;
	Mon, 30 Nov 2026 10:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80454606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=oPsHTBEM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zScJ813MlBSgsI9fx2WHc33Jl3UTb/XQSxyDEpq1iQD7ATxI7qoiS95rSHkO4v98tKQK2jZRulBTRxfGDc5gwQHGQzv0ozipXUeEMLhL5fwC318uOCu48Gvl/7hQKOKkk3nhZS2KsSBGNokB0zLwPZGZTTZz/KZXmWcdtUW5BE4UK13ZQoHybGb9H5hQujZ6sgEU3/+io17Idrel79sbGIMVBnYpxBW/5099vEF6Hhc9z7BS5YWcvK/E3XtNMB/N3SY48cCyis8YrWQd5o1Me45/eceZ3yG0QuChMXbFUTvqU6+SW4gqkpnAcsIdmCXXJcoSEyNNkVFZKP+eKo4m/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NYpoj6o9sQ6w1xB06KNR334WhFdQO2OiOmK0KHssQ+g=;
 b=Tri4GQNB1GlZXy1P7ZiQl4sbd3iXdIfeDkwOpOC3UqNFtLg/n6RjX9Bqu9yyKtHqiuHymV3ERXdz0h5lfDyDOmBwQzif7FfLCs/u+SmBnRqfKL4JWvag55+g4W1nvN1UQJWLlP3Fy+++cpnEcYudIP9TzzZNvMF4ktdK+La5SiyKDvMCforP+2Kn9pNUNFYBcUpZQ3zDEafAd6xoXADrthFkf1Rdo52rJOtrVC6H3p/7wvH7c4lVAeg8hCz1VZY3QM9EBSdAzkwLAyg1GTSCVQG3XDo2t5gFBFz2ISVIGGOHhxubNQWAAPw2WI80n9AFqJQrhW6jNl9hr0KSQ1uakA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NYpoj6o9sQ6w1xB06KNR334WhFdQO2OiOmK0KHssQ+g=;
 b=oPsHTBEMqguDclEhuquhqGAgBPjrYxt9SusZ7vUJMxks7plY5UqC70VZYAhiSNdMcePqSP4y90fyuSI9FwGiNYFPnwcA1EfkeAPmsSn+9hGIT6K/IOc94cCqX7/1s6V6cHU+QVj3AAKFWmCZDmUzmhETB8cum617791GQ7N/i67SqtHy0d7m5ArhEVDDqSbktsBfKhv2Y3++ECmRfmXA+N9VsQpA7rAVQygleyMW362zSVKC7HBqSqz+mzUwyTXTPvKKm731Nif/GlEtdhhfYICFtdMeC4woykU2NqwMvHwf35VTMXaiU5eaCWjoiDK62uapLPC3HPChY9R/LhvoQg==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by PRAP192MB1554.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov 2026
 10:08:41 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:08:41 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: linux-media@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH 3/6] media: ipu-bridge: Add HIMX2051 and INT3477 sensor configs
Date: Mon, 30 Nov 2026 13:08:32 +0300
Message-ID:
 <PA1P192MB32603BB8EA7EE7D23A7A4709B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0134.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:d0::16)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261130100835.12189-1-kkituyi@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|PRAP192MB1554:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6d4f0ef7-dc29-4e01-bec5-795322e0f00e
request-id: 090ba2a1-477a-4112-060d-08df4ec9e873
X-MS-Office365-Filtering-Correlation-Id: 090ba2a1-477a-4112-060d-08df4ec9e873
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|4140399003|25010399006|19110799012|260925184616899003|24021099003|25031999004|5072599009|5062599005|15080799012|8060799015|40105399003|52005399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?9wxAf8a1jijPFWNsAlGZXJnZ9/Iuj3PNJdj5n2Y8QLjKW0u0Pytekq1uKGpp?=
 =?us-ascii?Q?pblsbNZZF4WF6bX9K5Sy3h94OznMabaKTAtsEdaanyVWtIecOz3LwM4JXKsI?=
 =?us-ascii?Q?X2IqmfMSC5Ugz5v9elR85nGMuKnAFIR8nOIIouGYWxyn5Ta5UthoxvfJ+vTl?=
 =?us-ascii?Q?lX0qa2gcbjJaR3c7jtl1PF3gIJg1CK3L5O8FMic4EZGKz2jWggpj28r3pppM?=
 =?us-ascii?Q?Y0GLdwLsB6siQJgcsjLSLDnnq5NEp3lDgWDu237Q5Emn6eygzikzB6Gocgbe?=
 =?us-ascii?Q?rBzEuyg2IYJaNWhM9EyCfDObvDFWOrW00TJWXUvMfQCXKCDtKof1zrboYCYp?=
 =?us-ascii?Q?/dFER606CJfnD5TbNkgVCyPr9kiJiEvfUdgkiapSYB+IUhBm7NJw0/d0Gio3?=
 =?us-ascii?Q?7faucNSIufveVwdMQ0eDret4SMuOzKNVrEBuk5JkoisE5F/RJqeHfT2wF/l8?=
 =?us-ascii?Q?/EHGP7IzMf66Ir/eXrsGLpPh5ILGHIXR//5+RenAH++dE97ndD4Zz1dhilb0?=
 =?us-ascii?Q?hlX5VpqCV+DSaFdazqzw2HXY+/KqsD8mp1lYGSE5n6vBFggeWN8JanpHTiF7?=
 =?us-ascii?Q?LvNiEsaGS8J32Bq43YPqClsPVd9qJa8E2NN+GLwtIBmD9BSSqOb6S0x6HLvJ?=
 =?us-ascii?Q?POG/zqZupoPrNv7BfApuwr+rOZ5knMn9+BCTiOdLFciD1ni6wNr2K+QuL6Qz?=
 =?us-ascii?Q?K6Cz3BNJP3FRFl6BY7km4NoydcLoPq9fJLY9fVKbIfC6sRWdzMayqskSCU6F?=
 =?us-ascii?Q?d1TPwuSgER3VlK8cHZSvDC7f+BPTAIZM+tfqhgw4xn1E2RB3Bxtcmmr8GPrf?=
 =?us-ascii?Q?VVT02O4Y6JyNJcu/lcqJgoJJnC2Ud2cJkMoTzL/isUrkYJYj9DHxkwhR8cb+?=
 =?us-ascii?Q?0b4RUL8WFV1BC0mgKDQXkWC84eld+N9VIyjT/3gSXE6j/g5m1ma5imYhEV7C?=
 =?us-ascii?Q?FN2qaBaJMMxxbDdV+QoRZw96AnbdKglleAU942/hoquPU1i8n1gS5kLr8HPi?=
 =?us-ascii?Q?LpmSamiUTNAyr8zbX4dsqjHxKQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tJUXbKO9UQjp/WKzyYo/pWRE8KqMsZojk8mXehbUTBhuwWjVIEIypQAV74BF?=
 =?us-ascii?Q?2x3BoViaMhwNXjj4Wt+RMCksVTZL+oohyXDTqH9ZRcwATaR1hNdSVZHa+TZY?=
 =?us-ascii?Q?Jfnrmfoc0Noez7BCnXQGXr63UlDBhcVcHV58RJcIZGGrxQmJHrX7IJUP+IHu?=
 =?us-ascii?Q?rJPEgWdin4JCWxyEweTzB0olySfQAq5+ADJhDL1wDR+9rlCdbLVHmZIyzGps?=
 =?us-ascii?Q?1OpkdTcgxhiQBJ/ddG4NCOb+gZA8JtyYbUVSF//SXeTRucB8Q7AofiUEyctj?=
 =?us-ascii?Q?XqL7uoM9JDzmoa4kbRoaJSd4qmqiz6zMMWtuP6b4ZRq6QNUKu32Ab+f7Aq43?=
 =?us-ascii?Q?tc7CX4slTjHAZwAR3WdwdlEK+RCZvN9yOJ0MwbQzFdaPhfG169DWxapRxPcx?=
 =?us-ascii?Q?LY/1IFUSd0RhpdXlL/i8LFlKY4kud74PYQQws4s9uZcLeOe9Uydo1cIPklGe?=
 =?us-ascii?Q?XvkAnRJ8gWaxklAQ5eGiuWb7BsenHZCYFxf5LhvwlXS2xAlF1tfeN1aCVbPJ?=
 =?us-ascii?Q?3dQT8oCB4fdEN16eSWhty2lzLdraZb/CybYhbJVK1/fkA6CZzCJHBJDuYtwC?=
 =?us-ascii?Q?W2cZI+g4zdSuXs9TJ3Twa+le6AZxcbmySD6f361205wvPB6BKKwur7sVI9W2?=
 =?us-ascii?Q?QlDk3pDmJBrCIRCXF5i9P9RhesBaYSF9B8epDHwVwHllN+SbWlWYTGI19J9P?=
 =?us-ascii?Q?J7Cj+7SzbOQP2yNEDNeEXi5ipZH1U2+KLmcmMZpAsyJWfyO2XXus/WsBUaA6?=
 =?us-ascii?Q?e35HhebatJT3N6x3r5tIKyJPqcS5t8D39kHr0ZbGK0t/z2qrRI5ufgU/zpTr?=
 =?us-ascii?Q?7922Ik7hNT4jMwkntfy5LnlK9jjoVlpp/xcI5bFCUdPFcwEVj92JE3SpZcFf?=
 =?us-ascii?Q?2cP3xmg8uV+PHab7NsYB+QvW81jFQJ8HWUMERQYSs8LH95jWk67kI1iEyo64?=
 =?us-ascii?Q?bFFNjn4+2JERQLng3lvTncblp/Ax9Z0wLPGtf5U+wf0N6WTgvd0u/tFtS2nQ?=
 =?us-ascii?Q?BHYhJFzvB3iuqyAW0j3x0LwTLu7L5Kh0P6pdKap3DKOubkE6641k46vU9FHN?=
 =?us-ascii?Q?Cp5rdpDGbvQBd6fh8ppEzEXBuWcOkIDoaLONesuK77T9gl+MZzQZhH8zV5L8?=
 =?us-ascii?Q?RB6d/5a8agBYCTPMjaOLpSlgWBPi/JGsmTBiYABJKDvME+WOFuTsKs4Qvp7f?=
 =?us-ascii?Q?4GhdiFzeZEEsCKU3mNM1wsDiSdg2IqO92CFWDPk28N+bMd65+m00cWsNzDrt?=
 =?us-ascii?Q?oKwzzfC3rcVtkpJbEG31O1x6FQXeE5JK+stUq7NKq+2okkIAgtDthXWPHl6b?=
 =?us-ascii?Q?cnfGh5hEu0I6Blma55b/XHx8adiYcnqPLXjbqXOKSvHk2NEzTt/fc6h0S63e?=
 =?us-ascii?Q?aRKp5P9njZlqU9TTw0yU//pC7CQI?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 090ba2a1-477a-4112-060d-08df4ec9e873
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:08:40.9721
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAP192MB1554

Add Himax HM2051 (HIMX2051) and OmniVision OV8858 (INT3477)
with 19.2 MHz link frequency support.
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/media/pci/intel/ipu-bridge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 3739c4a..9a34f33 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -60,6 +60,8 @@ static const u16 ipu6_ov5693_ncont_clk[] = {
 
 static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	/* Himax HM1092 */
+	IPU_SENSOR_CONFIG("HIMX2051", 1, 19200000),
+	IPU_SENSOR_CONFIG("INT3477", 1, 19200000),
 	IPU_SENSOR_CONFIG("HIMX1092", 2, 180000000, 180480000),
 	/* Himax HM11B1 */
 	IPU_SENSOR_CONFIG("HIMX11B1", 1, 384000000),
-- 
2.56.1

