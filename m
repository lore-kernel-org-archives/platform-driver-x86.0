Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033335;
	b=X8bLwRioPvV91aCV07Ev/YTGxyJZ0/BkIitDyOLhFWT9TKHxU1nYTkDF0y7X6WFQLzSH
	 ghALLwTxzed9BNBNDI7XROZeBkAXklHRgb/3cpZ1VYJICToCbAGtdgjFhWIpY0bWZSSsk
	 i4UCdXJw/VGfC2evZAx4/xAxEoDt1UG0k/b4+AWW1zSEr0k2eOlCR2bihxlLRebr4pcPH
	 73zrakw91C2EvD4c8UboH3eWumDvMjcLJ2wujMR0uZDEqeDcaEHGkl4X9FJyRowVVCaaQ
	 VWs4IdgaId1LhQ6mqU8oVx6VIAvSN4MPAIMXW/iJWt3mty1CctpoEV1wQSgQQrBkA3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033335;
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
	bh=karqRdv9jK0G4szg7AQFOWKZOikYo7Hs/a+F6+jAYmA=;
	b=CJ9RhxY6mxbn3GWXacuMZKSYvaeDp0mh+A7nFL+nFL/cuJWOqgZyP+F086YuuYuSiThQ
	 +HxgXSU7gvUswMIyNCbDch43lvRzKp3E6pFfrHyVp+AOnXGaE1U/ZvWxZSFd9y5h0riDJ
	 o4hd23Ntmb0T1UKiSC3VvqRcO423PoQzWOuMMP/h757cPvxxWX0M2kvSIZhhXEBZINqUk
	 I+KvJG71woaTRCAs8enqFS7gTuLaYnhJCPH9N0r2GhLGIdByjlsrSBVtU7oKmC7ueUN2z
	 8CbLKwTa5UEXpGsfi312DFI00Xm812osE1ZdwTpSxbxfk1CfQW44DHh5qvVo3CyeSIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=rf+lbUhO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.0
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010000.outbound.protection.outlook.com [52.103.32.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B367E606A32E;
	Mon, 30 Nov 2026 10:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B367E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=rf+lbUhO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IP64PbK1rhpN4vTIB9XPzvCBrY2Ha57SjcMian921IDgeXC+9TAWfnOvSCjH5JYt8GBwOxWWAITwPyKfojTYlpzYyemzDD+GBUtHMjWiwkrhEHVzBAXpDj7byIni48mfC0EhIdk+C8XJB4SGOh/ASCL9rE+KbnkSghrvN+O3Bjytj3ryq5SbmjIs8sqUYr3MVdNpQQgxy3Fl3p5IphGIScdHyTOv/mYGQS7zjmd4oFno0ruBrDRnh1KU+RI7rAC7aOd0DqHf7AXe0POnuKdKKaqz6RvM13LeHMGnLBHOOJf2mtkVsN5GBGeHKDTtKhLhNMzM6GmC/bj1l5D5r5n5Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=karqRdv9jK0G4szg7AQFOWKZOikYo7Hs/a+F6+jAYmA=;
 b=a5EKhS/YCxq6kiG/ffPK5SzO1QmtKpEIkaUZgIXjoImWYKuZ2mjmjK6oJ/sBV10ngHJNK5LsnVMXGdZSTki9mvXdFHx2yl8A6R5RTZTPk1yjWsagGkyBo0TqPF22d1SkYmzvKJ7oaxoHEpF9L/JFj2NAdBm2CkJxLU1gVf6slV8SlQdCHztrAsIe/0S0EVbPty58orEQpLU1uAeNoBFte9jjz4xSThDDu6wEAhAW3f6sP6kTy6yEFQ/XUCdHSEyUDa5lRGc/QwUudDCrfnr4a74OhdjyLhCOlgfApr8SESXqSspsVFEFe1LOBjd9C9gHITxR4S5QYLs1qFx7rkIByA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=karqRdv9jK0G4szg7AQFOWKZOikYo7Hs/a+F6+jAYmA=;
 b=rf+lbUhOA4YgFUk7BZSPplLov2BdQ0YehFYEnWoWPJbhxKkvqLDa3HVWKUIdGzM6/BIhzTrtvOKvSsDCp7ASOWvFjKwZAwnxcA90/3cZQYf72dNqJhfF+xWzVkmA7td88ZgDxfqWcpQ8sjW7/HDyeDTTYDRRH0AOVULfQjvCLELJ2R63WEY933WBqM5EdCjDCwTHy5FvpXEPTcrtkriHk5xbhZgv3X3VlKg9Kw7XSuRUFaMyfwV47+FY+lESF9Jc2mnbJzgouhQKSOsRHJ1fkmpqN6qeJdWmZOrvNXFFenGo3Pe9QrpUmoy3ktnBAKn3Yb+7nvKQFV5YhMCoG7CJMw==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by PA1P192MB3053.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov 2026
 10:08:52 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:08:52 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: linux-media@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH 5/6] media: ov8858: Add ACPI ID INT3477
Date: Mon, 30 Nov 2026 13:08:34 +0300
Message-ID:
 <PA1P192MB3260FF80C1CF00818F1A2729B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130100835.12189-1-kkituyi@hotmail.com>
References: <20261130100835.12189-1-kkituyi@hotmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0112.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:cf::12)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261130100835.12189-3-kkituyi@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|PA1P192MB3053:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0720185d-f0e3-4704-999e-91a700bfc610
request-id: 46f18b0a-2abc-4cce-ae43-08df4ec9ef81
X-MS-Office365-Filtering-Correlation-Id: 46f18b0a-2abc-4cce-ae43-08df4ec9ef81
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|8060799015|260925184616899003|51005399006|25010399006|4140399003|19110799012|25031999004|23021999003|5072599009|15080799012|40105399003|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?yQcAizj5bQfK1+HaoVvCfwSzZJxRxxWq6n/ZvukikNFLJePkOv0coDaLA/fj?=
 =?us-ascii?Q?demrKvtc4SiapGPkBm5fFKLIHzaQrVkCoU5mkWeXkYC57BGmFtiSlMxKpqoj?=
 =?us-ascii?Q?B6mBk7w5/EvGudrQJi3KX8ZOJ298dbJwc+sW7SNRo2YA28VhmSfVXkY6LoOL?=
 =?us-ascii?Q?Ho+G4TlG0ldVvg1E8inho9Q6/tdKqNPKV4FqcS/pDHl6jSiPEX79YhXTCQkp?=
 =?us-ascii?Q?fBJBYft9h0yAYRLZDghsK2p7cKto/CNNjCFVgr4k/z7xAHxGWu7C9YjPXd6t?=
 =?us-ascii?Q?JQUdLJnHZIBy2y/XMB5LwBtj/qMR2bvSIT+MWwRxs7WS+lvqmAa+YFiES0/h?=
 =?us-ascii?Q?uo1PwIJfI/L/SuCPJTHijY7epXPlPYuJ4pT/48GChCQw6rxyv9NCxxRIMd07?=
 =?us-ascii?Q?VyaqdsPiIncYJF0+IogD19R0j8evQW6xPkE851YAWNqmMYSi6UGUbI9+lVaD?=
 =?us-ascii?Q?U0GgoINnMcrjcWtSXcv791fTzj+ojXD6kgLczLr4kFxFir4/eq1XDHisZ+Kc?=
 =?us-ascii?Q?KcTtgPtcLtkIjN8lExycJI4hfoLgBfT0t5y5ZEcq50fwAmLrlgqBpjJkSnPF?=
 =?us-ascii?Q?HDWEmQOFlBi24PdohtG0URZXSdUYHUotPJD6BfBH3fxXauks3yjzBaM6q4Xg?=
 =?us-ascii?Q?CZJig9zgZDk6KF6KN7mW+IdEhFT1+UHHddlTgy9AgFTi5xEk0Wi1qY8gHB9B?=
 =?us-ascii?Q?58mKy8qpGzPuKuo+1Uh5EPSN9SQVfp78Iwzif6jFyVhJc+ovbWhTVwZzedKD?=
 =?us-ascii?Q?HwfcyKBpvn7IMkaxL/br0P5+o87AS3jlwmblnfIMrmLDPYnE+Zi++phjVc7L?=
 =?us-ascii?Q?Lnh2g3Yq4hDAQA5HLl+nn4pU2lIXCSzPOaTV8xbrEPtABvdMtsKk7V5WfZeF?=
 =?us-ascii?Q?mAZXqapGlOpeT7qOycrmxLzp9ofVvnq7XBk3ajWfGUQLJD9p4yGj7OJa1vtS?=
 =?us-ascii?Q?APrUsTNz/1p7R6oxxiktbXo/oOPDtJjgRrr5r3M4+B0rvA3qQtOLGrW6h+2+?=
 =?us-ascii?Q?VPzk?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YXYUCsiuM8WA/tUlKJoOqmA+TS0LPBezupIGIWEdsZ/Jq/uXOU9TpjE7FUdJ?=
 =?us-ascii?Q?CcYfSPlAC0LJD++aJtujZhDX0WAT1FRgHoe0LuAkCDhIc2G+9anWCYiGWZmz?=
 =?us-ascii?Q?o4NDhu+6DDYB6ket9QvFDvtbVTlhqCWDdnz6pEWj/jcDmy7TGGPu2bD0eXW3?=
 =?us-ascii?Q?VoT93EcE7CaCIJHk5/BjEm6Q/b89Tn3ZCgcGmMijnwEwxj7ZOKch/GZNr7K4?=
 =?us-ascii?Q?FC46qMo7QVZjtRlpEfDGWkPb6WQunfc+1Zy2nrGdt8Fgo6wl/lV48xQobJ3g?=
 =?us-ascii?Q?JH134BR47IIOguce+mi661Az+tf8To0l8Q+OH/EwJraFauTuui7K+oe8Zjbc?=
 =?us-ascii?Q?AVckiwqjXN08wMh5rmlwHDtOqEhajtmrI4rVN9SjSBrx2FslCFjEsZFfA0Ng?=
 =?us-ascii?Q?6YcKFzcRfgLPOtmNifU7h0aV23um0IceAeFsOWTnpnP6qosThvXWp7d52RuW?=
 =?us-ascii?Q?Dc5o4sO5/FJVOFyn54FUN+lIKBKXDfNX2VNCYLXmNL3hzfGj02EXZABHwBaI?=
 =?us-ascii?Q?MgkEmYrGZu3Fd4uL6A2s+OJz6UjQ9p54WSoJuzHrv8lUyLJ89BCh4o+IPClO?=
 =?us-ascii?Q?lWm/W8CBAQ7HMibSSd+5JkuR181Ai4Mao2S5y1IPRMdcxgWBIvCqA0liWZgN?=
 =?us-ascii?Q?dk2VFMHXVLBeks4oO6URTEhBVll52SiEVx4sSXgKPJoz4nBNscMs0hUcjkHg?=
 =?us-ascii?Q?Yynq6eTClpIfTCQPcLJTdc7cqrpSS4RGRGdll9h+e6Zi2VZvADaoeXiczNIA?=
 =?us-ascii?Q?Q9DxW7Nk5rmBwy4crUD8HLgbDQ6SGWqOgwc3k+knoW9TuK1j4X6IN6I4vpVE?=
 =?us-ascii?Q?TY43aR8YtmwVCMlTj88BG3uSyxHFf22mLQ5Rs9SULiuAic1F9mVco92Hnc9z?=
 =?us-ascii?Q?kD7boz/peO+sTcfbW5EcN/oyXxS/twTfaTHHZcQ5rs2e82wRmDChfv7nNdch?=
 =?us-ascii?Q?HqEisBh/HOUo+XseDhX7rkXowWmjAAlU1q9egvfOD9idFFAtbMgfmXQoh31J?=
 =?us-ascii?Q?OAFdkct9sVQ00vaKokqCwh+Fu9f++8LpogE5742vp3G8WddoNTOGyfdcWGVY?=
 =?us-ascii?Q?laxZL6MK8Q9LFNrnfsXIIXAiXFdx21HQ9eEiYZxYsXcBfpcnSzucKGcXnQlw?=
 =?us-ascii?Q?WH57Jzhe4tXdvzXgoO68BjSEogF+tdyx3hZAv2hYakAzew3hYvyl5Pr0wF0H?=
 =?us-ascii?Q?KNQOh7pzKJR+Sz+rlQiLrMtdaFMqaSMQKWafFdKFRhgKruRnUfsb5Mrpx11x?=
 =?us-ascii?Q?K/zo2YKYmkeziL9tTqdXZwSRIFDpIS4kSRLHt7f879iu1WC6O+b0auKkj9U0?=
 =?us-ascii?Q?2BGH5zdQMevb3lxjVzC5W8hT6h3Z8tbKnbi/edkfbhK2Wo2+PgHXHBa91Jup?=
 =?us-ascii?Q?pxaruWRWmJnQ1hGA48Q6ncNngOZ6?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 46f18b0a-2abc-4cce-ae43-08df4ec9ef81
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:08:52.6945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P192MB3053

Allow the OmniVision OV8858 driver to bind via ACPI HID INT3477
used on Intel Cherry Trail tablets.
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/media/i2c/ov8858.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/i2c/ov8858.c b/drivers/media/i2c/ov8858.c
index 72e63c9..df54af4 100644
--- a/drivers/media/i2c/ov8858.c
+++ b/drivers/media/i2c/ov8858.c
@@ -1983,6 +1983,12 @@ static const struct of_device_id ov8858_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, ov8858_of_match);
 
+static const struct acpi_device_id ov8858_acpi_ids[] = {
+	{ "INT3477" },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, ov8858_acpi_ids);
+
 static const struct acpi_device_id ov8858_acpi_ids[] __maybe_unused = {
 	{ .id = "INT3477" },
 	{ /* sentinel */ }
@@ -1994,6 +2000,7 @@ static struct i2c_driver ov8858_i2c_driver = {
 		.name = "ov8858",
 		.pm = &ov8858_pm_ops,
 		.of_match_table = ov8858_of_match,
+		.acpi_match_table = ov8858_acpi_ids,
 		.acpi_match_table = ACPI_PTR(ov8858_acpi_ids),
 	},
 	.probe		= ov8858_probe,
-- 
2.56.1

