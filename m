Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689897;
	b=1bl800G+BP0mtxj6VuCgqfyJnQvQfd0JLQVzzXVRsl5Q4euZyOJAyRJMXOt0GhvrkM5e
	 UP4sNE/GzKAfyIxzWm+4fzQjFFXmcbKX6Rl+mENgyoQQgXLC9QYJ4KNPherDw5MiJszG1
	 mr9jejR5F/Pvrp2N88ezbCgG9ARdUeKAF3vWLUMS9MJr0lLJbQHR4dxe8HR0XmB3ySNzb
	 MS/4Em3XaZ+LVWgxgMfja31Uv3It3Yj6z6iKmZZEguNEkm3Z0pZoI+NojnfT3HbAORovu
	 TU7tY5hOssuZowkkeHOnWLPnSbCGPzjicokHFB9pLaDm6Seh5BksDJGFgRoTfNrndHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689897;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uFGfviS1AOtzvXO+aXFmNfgUalXAQvVo8BnF4fEYVFs=;
	b=qdsgTxg2LO34UAkciY8tbgPiKYF9g7BwwKb2J5tZLeMLbdBWcKhYIScj8Bx8lLUcVXuB
	 jiWjp8ETjoMVloZr08sVNc0Os5H0pSJyiHwJ5cp/Awm4tKVD0FITkMMEFPDA02CJ7wCvr
	 CquIzwt+HfLSIInV8pC28lC5aK4SZlfeqTWb31bGgXT58m/1WrUr9FS/ncgt+/gONTXA9
	 uDU1EIq7MalJx6HS+f8gwYRh2UQnS9+jJ205V3v+Esphs+by45oBpYF9iS05Xlt4gGTT3
	 UM0AQOl2hV1d6wCEe0SDZmZgYj2nWwocrUStWKZ7XNJ5B8/NIOwL+puEU1ti4tUDG1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BXY1aUhp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012056.outbound.protection.outlook.com [52.101.43.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38CE606A68E;
	Tue,  8 Dec 2026 00:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38CE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BXY1aUhp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HtoVfjSwhpFZiP75CKyUU1rfgO3FdQpb3Sh+cSGN8u0OeX2xMD6kDr+b0Pqtt4fMP3bdm0CqQXmpsrWRtOi/xX4ZJfQ4yfLFyJ8c2Holz9XXBUC0fxuy3aJHHNoV1/op5wB48HHv9wh8lhduYqojABRslG/D6UvT16qIy6WWF3L87nOk7JGuOpqBZJoYX64CRhxpUdgeO/Ltc2Pyc5C/HCehRf3I4laW/gOMWYW8TR7VwHgAWKKnXNhV2xEhFBFRCvoy/Hp6qxuKAxz0+Rlcr0xHNLIQt+PwpR12dafUJu2vrfqSW/7i2LRfdbTc8uuQFFYJyylCADw7zM7obOwFzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uFGfviS1AOtzvXO+aXFmNfgUalXAQvVo8BnF4fEYVFs=;
 b=NwecLUJ7ldHIU7SG42vUFOpH1AFhP62+pnAgs7sueHMBq5UVKGzsfVx6xQSvYNbN8s24013Lf0MOzROVQyUnvmZHjh84qH43/vsvjUcUTVd8Az1vYj9SvUP8v8yAnVjxmc80Gkk+xROcssME+RqI7ZpGy9wQME0cVBk5CcFZ8WdwIz6b0jtBSNl+XLazHOK69iKI4thku4m7kDF+x4X+nRLUVMNghdEt3eQuyGSL3jZNqEZ+tvEiNX+xxKyk4Xq0EbLmFgEqVVTQEl9jhWSY07dGuTwyDRRoL0W+s/s5X4o69VnTeDwRNvTAp57YBQ1MgwR1teY4ZGI4B8BguNzhQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uFGfviS1AOtzvXO+aXFmNfgUalXAQvVo8BnF4fEYVFs=;
 b=BXY1aUhpVxHCwCfxf6Eez+cJLSWwji1kgda9LM67AgOex3XGG61Y8kaBUWoowpWq7aRYL+zL6baR5DktPE/t336n0Ion87UAj0ua1b1UihiBwAMttCnh7YjO7uJn2WI5QhjJOD4u6PERy0ZKx4hinuX+nxmYqNg8oQBbbenz3pu0T/IliDG01jOS/h3/QqC/CiZAQQA3Hibyv68kdsN2Y1HhmgToGjj24vgjYFnvAOfKg1U2MUWlPytO+5BopDENv0eHVWIw2bF0yRMjTTIzemh5HHyQ4ho3YjVb+e61bbclj5bcmoURQDuBP3S/2a8LyCBoFknsCbvvXZ+V97RFcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH7PR12MB6561.namprd12.prod.outlook.com (2603:10b6:510:213::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:31:22 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:31:22 +0000
From: David Cemin <dcemin@nvidia.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	W_Armin@gmx.de
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ciro.pedrini@gmail.com,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] platform: lenovo: wmi-fn-keys: ignore all Legion keyboard backlight events
Date: Mon,  7 Dec 2026 16:31:09 -0800
Message-ID: <20261208003109.1218014-5-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208003109.1218014-1-dcemin@nvidia.com>
References: <20261203000251.1006053-1-dcemin@nvidia.com>
 <20261208003109.1218014-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0149.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::34) To CH0PR12MB5089.namprd12.prod.outlook.com
 (2603:10b6:610:bc::8)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|PH7PR12MB6561:EE_
X-MS-Office365-Filtering-Correlation-Id: bfc6e2a3-d5d7-485a-d3f9-08df54c293ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	+Vn5UxAnrA0bO0HuLGk/o4sa2suFEJyzO4jRqRUz6+hhWDh6qkAbwCQCVtKGer69ogTRX1spzxCvzlCrInyJ0xgPyOHknAcsRec7xiRdUNQEovVrtYepqe/QBsrhCcI5CMda659ukd4Uy6cxDcxAm8ZUgKFM0dzdxlipSF/fh5nYI1c6gtKAR+kQENs9mClw26x3OWZurt20ChQaeBdcVB6rN6P9npFzl2g/5bB+OiABT4BiAaL7TdndKcTdIvo3NgfzHds68gCAYGjcsGZD3MJGliUvVJsIGEwhr3Q69LAkkdontCbKpJ3I9PO+CNVma5ePE0QZLplWpgzf/NqgcRHEuFbhRBBJiGJnKLvNzaohP8GzNYUBZ/PXv8cCybrR0V8y4XcesXnF5fhXts3bo7/hJxaio4s3XCVJdhWNADizrYRfUVmkKq/vjGvgUjNkYIBmiq1fMdezOVyZdgTxbn5pw8eVwh/QBU16vy0B18li/wGh9PIVxOjSq4efg3LIw3PFnEub1Ka9xAe9p4OvrVqIIiySSgd8r991ThtalQ1Eq7U5h27fZ1D1kpa4JJ8/5pW2LMpU0dYtMk6K1abFdTyHOXmj5xrSnio1yt3KH3Y/ZzPK+LEd2VLBP4BPwOxLAWbEBas9RBVXv0UkQ0fAdPxmxCHxE5YBPOcBB9Qd3T4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9nn1Ji6zJDq2fftTG9tb5Uxxx17aI7uwiF+Yz8XhiA4JEDnqbk+V6X5bJxfH?=
 =?us-ascii?Q?DX84PEG358vZHsEs1cznFOfg1QzMWxvnaTiEUTKPW8hPOmqitXcfYdpHsGLb?=
 =?us-ascii?Q?rMHT1Q0/V9asyn1MSsUH59N/Za1Y7N3ILL+LBkJO6EFafjB/zT/p/gzLDZBo?=
 =?us-ascii?Q?3SzYiSLZx5IrZsl4Mg2vMSDJDncEOd6EBBFjrYVTJBx+Fjo280g9YjG8M7ag?=
 =?us-ascii?Q?E5pOxdFB5QPjpiMU28+Mbj+bLeL2cxj4ffvbi1T68xaIQSVkrCXnomR0qnIe?=
 =?us-ascii?Q?B7nG4Rbda3dgJ1lE4eaqApPK9qgh6+qUqk+iSY0raSdylmPktEpo5Sh5NFOK?=
 =?us-ascii?Q?4sBvdamWY+1pK+omMUvBQZd/YvaUOXFjQULoygHXY8pMzPj/qYNY1tM8L/7C?=
 =?us-ascii?Q?V1rbiWdPOH/jOf3+isCWGZp2T5QsZ8oeD/pbFqmkEWRX1umMi/zHVfr6S4Xx?=
 =?us-ascii?Q?6roYySbo6hjTDShCOAfLZ/YnmfQ36tFNYawFOHC6A+LoOmBQVmW68Mg8aRm4?=
 =?us-ascii?Q?UOwHr1CPmZHohulFJIj45Z9QjtHsZN6/nxRkiJlmv2NW9w2saaCkfjMBgXny?=
 =?us-ascii?Q?33IaHISiYv5a6ekivTOTKedfO+spCijGCLDin/9l1Mtp3fiWBu11HEJaLt5q?=
 =?us-ascii?Q?YXv1/BEGk5h5YbOqluHpJZ5Gv1478rnQeyQxEapZ6Tcj7S5/50tyL3q5l3/h?=
 =?us-ascii?Q?LvLb+mdixfR8g+ScaTH3Bk9BL9JznlTWMVRv/hubvh4Y2F0GFGacT0NT6EVx?=
 =?us-ascii?Q?4BbIl6KirUA8pR2cwpHJf6Xiy8IqAeQuKlUwzAebUvNq3ZLYvQexyYUaVcBo?=
 =?us-ascii?Q?+VFJXgqdq78cEvsdbrjk+k9AHh1Xx5GvJrxNbA2PgH1+hcmzxEwP4TelwE2w?=
 =?us-ascii?Q?n7f/g9AqzO6kG8tFNuzl5/u5qXRsnTuWzk0Dxwkzc//K8nXRK3ut6RJ9uL23?=
 =?us-ascii?Q?b6CYn7l3eTHEvgcfBSvr++7BVSTAMX6aEY4tvtDGPoxgdQIlaAKGxp8LI2Hi?=
 =?us-ascii?Q?xYQyz0t6o16R/HWM8g6rMpuuZAXfAJNgQIWwNwYT+FBGremtv5bjlqgg22LS?=
 =?us-ascii?Q?S+w2B9s+AvPtxwVFOpTmqNHSmtIjG/6/WGn+yUEEbJlaa9Sj+FV4Erd83UHr?=
 =?us-ascii?Q?vI0C31Bwul3O2ghd8FHL7sqJadPvZvtE+tx4rDwK5oEVVk1eJ4866XoyPexV?=
 =?us-ascii?Q?PJUWAVlDfYfzrzA01Krn6LEUtsk2DWnWgZHCYDaggb13LHNROJaFyAUXrhDJ?=
 =?us-ascii?Q?grvcTCfH5wlwhw4CenSSytEOFnL5255MXzSV/asYdivPP5dP/eApLtm9ewNU?=
 =?us-ascii?Q?S1bLY5FQdbNrXPH2twHVXK+0Xc9T9UDv4cwAHh2pFvVw/lNylOmlE1N9A+z7?=
 =?us-ascii?Q?eJqXsufIQs8j6WxrG/KtixFs5+igApq7QGlWrNi1BaewgGV58rf7K3n46Juv?=
 =?us-ascii?Q?Je7J4EGFL0AensJ6KRFz1I6kDVW3uPLPaLEU/ky+ZKtUsNjTfTrMooLwB4LS?=
 =?us-ascii?Q?kifQDSgH2NCNRu0f9Gs5L5vB1vE6lvUdJDCoISQe+cim7qRC8sMYFylhU4RE?=
 =?us-ascii?Q?6jKTuV0O8RdXwWbX/ieoUKfBHHe15t+gmN07GPPK+N9W4f343AP2X9bb4y+1?=
 =?us-ascii?Q?AjJzw9TfdfMy7MQCWFtLATO1tjPvWbixRCwGaRrzshRUrNjRDcFzd6IM2np8?=
 =?us-ascii?Q?WslCzfSImnXDY30MeYoCg0nKTTkkFiOlBBnrFeIRbk9lfr69n836H5OKRr/5?=
 =?us-ascii?Q?7Ob0EhaN8A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfc6e2a3-d5d7-485a-d3f9-08df54c293ab
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:31:18.9066
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dRxhmKjZbSKGgkhCnbtWee47wvLS7lcpH4eKA8SHrArtpWXXVgQOwbjmgVkai4M5ia2Lg9xVQIxJnPzS+YHypg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6561

On the Legion Pro 7 16AFR10H and 16IAX10H, the WMI events emitted by
Fn+Up/Down and Fn+Space do not name a key, but encode the state that
was reached: Fn+Up/Down report the new brightness level (0x18 off, 0x19
low, 0x1a medium, 0x26 high), and Fn+Space reports the new lighting
preset (0x20 to 0x25 for presets 1 to 6).

Commit eb119fefaae6 ("platform/x86: ideapad-laptop: Ignore keyboard
backlight hotkeys") ignored only 0x19, 0x1a and 0x21, so the other seven
still reach userspace as KEY_UNKNOWN.

The keyboard controller handles these keys itself and reports the
brightness on its own HID interface, so none of these WMI events
carries an action for the OS. Ignore all ten.

Co-developed-by: Marco Giunta <marco_giunta@outlook.it>
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/platform/lenovo/wmi-fn-keys.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/lenovo/wmi-fn-keys.c b/drivers/platform/lenovo/wmi-fn-keys.c
index 2bf5c3b80eca..ae1749e5d939 100644
--- a/drivers/platform/lenovo/wmi-fn-keys.c
+++ b/drivers/platform/lenovo/wmi-fn-keys.c
@@ -79,10 +79,24 @@ static const struct key_entry lwmi_fn_keys_keymap[] = {
 	{ KE_IGNORE,	0x02 | LWMI_FN_KEY },
 	/* Esc (handled by the firmware) */
 	{ KE_IGNORE,	0x03 | LWMI_FN_KEY },
-	/* Keyboard backlight down, up and effect (handled by the keyboard) */
+	/*
+	 * Legion keyboard backlight level after Fn+Up/Down, handled by the
+	 * keyboard: 0x18 off, 0x19 low, 0x1a medium, 0x26 high
+	 */
+	{ KE_IGNORE,	0x18 | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x19 | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x1a | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x26 | LWMI_FN_KEY },
+	/*
+	 * Legion keyboard lighting preset after Fn+Space, handled by the
+	 * keyboard: 0x20 to 0x25 are presets 1 to 6
+	 */
+	{ KE_IGNORE,	0x20 | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x21 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x22 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x23 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x24 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x25 | LWMI_FN_KEY },
 	/*
 	 * Keyboard backlight level after Fn+Space, handled by the firmware:
 	 * 0x40 off, 0x41 low, 0x42 high
-- 
2.56.1

