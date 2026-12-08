Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689895;
	b=eQVfs4BeiuIxbhLF1OjmYQe6AjZ3Hc3p0cQTWHznCj4NLGj1o29GCiR5+AMajee7mfou
	 YwA5DKmN1mW2VgCf2DjR3NLm9k1uVZxHC2wGfcatAuGnAVXl6HQWEvOeyeNaC9KyziVZD
	 dEBE+B+RjS+NksMj7L7jMg8poSfdJ46zSiN44xy+e7OiTVFjz38eEhr6D05T/l9ahx2j8
	 wp7sKcmk0pSaXrRm1PAd85uQMs7dtW4DPYxRF5himIfTipdtS19ScE9G70GYS1FoNXqpx
	 iD9liUtprBlxsakPBDvaiR+g7mdIEdbMZihMcJo/qXkLxylJCk+j324RnDNJ8Ss+9Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689895;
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
	bh=k81dRib//LOw/0OyRYiDipWZpu3vBJFpLeiL77UqZbM=;
	b=QDutaokn4rZK5jcrhalghl+fQK4m7ulZxqpEnGVzdjzgmH0XoowFvQV2AdTBuBBGm+9s
	 sT1NCUBxNLYwttawIyHNujYy1ZiNFWYp50Eq3ZvPSrKRUKWIZdbcCI7ip6/tnSQdke6sr
	 DGGeoWyphh0Zi9g+BwyO50emp74uGqtt7kQyVYAaK8dEqrbTSCTjFLC0YX47Ia3jJyKtd
	 uFExrsgT12UBCbhtNyddfqEyiqM9YBjKsezeOrjmrytowirSKvfp627jqKnyF6RIuwMcL
	 Skbcmzmz4G7gIE7xIAkFRHKFbbAM1rlrMdIp2WyNXWHwfcIvxPSsFsEv4VNTeZ5YMUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="b/zcosSr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012056.outbound.protection.outlook.com [52.101.43.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE60606A684;
	Tue,  8 Dec 2026 00:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE60606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b/zcosSr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ag5l4j2w9xfQEPpDHBchEXQVr35ut2wmCCVcCutOkWJKMDxDfgKZkJFp7cLymQdavu02qRvqf1S8Uo96Pc5s53JDFsJhaRdzOF8r2CL11R7TiBGhCcpBlox8bE4sUATC/t34J9bgAghJw8iAA9BzcRikf2xZTlcDwb+ecclYhfugcLwPd1EOvW4EOU3rP39aQ9VnyJ6zsdjHSLhC3iO8XX+JVc3rBGktg8fxqK7rH9u5KOBkpvfGE6lVqDKohDMT3G7s8iCYJ6Rowb/U8aIxk2MucdIl5i0VwbDblLOrCYHKTVUsObAupPOKboIgOXF7rDvn1OEdI8Bvpy06EGgt2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k81dRib//LOw/0OyRYiDipWZpu3vBJFpLeiL77UqZbM=;
 b=rtjAaX3NHPVSKEpgr/rz52Ef9L24GHNQHJcV6CfBlpw/V01zwf0wTW96jmTxRBRY2SiLwTPEWGwn32t2zp1SKzni2BjbK00KaNrVh4DH3Nz9gDDLaeY/9xc0pXROM31lwcVc8+wtoL4AscfaBOBvqGNp0WioNaVLwFhU15V/KXLjnaLlRSZgi9JIc3IUcL7YpIaA5xTidtF3NHPy72V546pjW3n3UV18A2b/JMilAAi+7O78qRA1MgVckPyyachQMn59EC7rWDnjYf9IMeIwwrIory9MXIyVaCKtcl1Nr5H6BLvGLKmaZpIlaDk9j9NJoxQtv6KXKs3wixu8i/ZsBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k81dRib//LOw/0OyRYiDipWZpu3vBJFpLeiL77UqZbM=;
 b=b/zcosSr/kJwESm4Xz1+ZJ0TfICqYai3SoEm+B2blPeBpQW+OWssckhghRTwHFvFE/Dymnxv2phR+vHPJyXyTXC78nR6AlGd8iKDCwDFXmHsNme7M8wDAPdN/2NHX0sAfM8xJpvFvs+A9ZeGcJ9QaR6JPVjsgtPuyCQkLzQNPljiQ3PxoETdThtSQoTkkBHgxn1v1S3h8PWpn4PtoYuIba2JMKRwgVw+QUTSJE74T1nfbLRX2Nk4kYwr7d7YHTNmEQKR8S+0CC0HuBChPnAVUGflLtiVpqqJkZIMepG4EpGDWvsuUr3Av/ELLECkAwEiv3D534kpKjB0YKKvf93lNw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH7PR12MB6561.namprd12.prod.outlook.com (2603:10b6:510:213::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:31:21 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:31:21 +0000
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
Subject: [PATCH v6 3/4] platform: lenovo: wmi-fn-keys: ignore the keyboard backlight level events
Date: Mon,  7 Dec 2026 16:31:08 -0800
Message-ID: <20261208003109.1218014-4-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208003109.1218014-1-dcemin@nvidia.com>
References: <20261203000251.1006053-1-dcemin@nvidia.com>
 <20261208003109.1218014-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0002.namprd07.prod.outlook.com
 (2603:10b6:a03:505::25) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d831a64b-e31a-4ae5-63ee-08df54c292c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	MGrsyN1tTeGa0TCWBjeTwNkjvGyn/guAb1nRSumytmy4qQqNmDJVSlhvijaZJXjQfKTfEmsxU3j+U5TINhfIPBn057W2ujzMnwpturQEzcBS4CP625s2PKwVNR2dKLOSCdvMppE3m3/VqAOWhPj8t4UJTU+rPV7NTE+Y1WSwG8KTUXjBfC9TFS6gKsGvJfpTV/wj51IrUox9bsFYLPBPw7tB5RSiIGlAlQMgJSQGl56LzaKN0Hybsz33iHTTxKJraMKLTw5UANj5d04hPEHl292R0/X25VHtSMx0X/8NxFUmRES4/V7ei5PfWBRv3tgifxB22OkXKoKYtuqoAe5+s6kKQbfS9hOdcFhh5FnNVNBpBJUWwRyOFd/2ZTeCdg5JDqkH4Ic6Me8yIjNSeRTXGclSm7BSueC8rzGiCrpJyqCMUbNtx+CzHS1sP5pBs7YzqRWAWI8y/X8qoD6/fg75815tmVm8daC9pEuwG840yJKcmGgyi+gLJtnGjcEZk4vk5iTEMZetvrhVe2spUUMu61tDjpRrzrQKjoS0MSxk+TDhflrwfanLQV5yZjUIpukTW+I8Aaz0WXirJgrSRuFQcB08FtoLXeMgwR7V7++2pwg5Ms1YTmiX3YYgN7xGnmLWtELZbrOXOA60kC9uYFfOtAxIX8mAwOo5kvYHDFV4CKM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tcFq7uGNEH0BEjXIE47Vy9NsCuYX937o9bOs6ygr/of/UNwTb8pgJ7K+19NU?=
 =?us-ascii?Q?7dYvGnmYrGeq9WlqpJ/dkT0JCcoomq4cmocAOYisqeKnOx10mgOM/qm1xyll?=
 =?us-ascii?Q?qmPyiC+A+4ZrpcRDhQs4uso2jRUZpbW07vx8nXlWgxWWAOju6/MOI0Q893XM?=
 =?us-ascii?Q?POaon/C79lkjcJZYOVdrcCG8ztxITN2K5StM5olpR9omwch/pj/UWvT/VnKh?=
 =?us-ascii?Q?2e011aJAlkVR6XBu853chcSfzocE174tE6zWxyTZstIOt9jQG9PZ1DIYk9lT?=
 =?us-ascii?Q?cHb8DIz97dWXkckYwE3rFH/NPBgAMBorqSSHv4yL/jisF0XmFPJIEGcXAfyD?=
 =?us-ascii?Q?2y65SGauiaBBmxBJljEEGpe1tS8XBvpYPV+FyInezb1Iv+1sPlf4lkG3oJVW?=
 =?us-ascii?Q?oz15wK7EninOJNuORIzLGOaqGhZ+61RdWg9RXHZPwrugrtFZ9EPa2UIUoraW?=
 =?us-ascii?Q?U7o+l5hrl/lXcnQOXm4UixE5gQQ42DFutNGKXp7Ly8eZhwDUvNU99GG93Z2E?=
 =?us-ascii?Q?gpTI4a2bEiLvt3x25UK7l1KmrkBAa8DPaPuGZAXA0uXr5qDhdf7TMs+/Jr+0?=
 =?us-ascii?Q?LCHYu9IL54TPgjBPrMw15JPz1Yfo5YRW0cwuwRZxQX3YJRGXfA0WUVe0d2ej?=
 =?us-ascii?Q?imByKFlNrqUevJeSc4odwzIYHf9fsOnI+je2AKu55+KeXfS9LLcoJkGVX5Nm?=
 =?us-ascii?Q?wr8o7XCieDI4FuChk89d5ps7ZfsWVnSTP9Pw1oeGgtws0Hs1ESRTr2sMcmxU?=
 =?us-ascii?Q?vG6GRSIYEqPndfZmuNyfhifbGAphJTRko+0dV7kXpFJmhxw18QQukRFkvlc+?=
 =?us-ascii?Q?gx77g3bDpwNuhsNYvYm/vUDfHkgyidiynHYJcZoQfm8EWJvCv8e3O1dt4ppo?=
 =?us-ascii?Q?5TI1zt6gaF0c3bzVttpxxXboCqumSZOX+v5jePmoBxkjQ/1h5XpR2dGz/EUh?=
 =?us-ascii?Q?K+Ayp5kV49kAzpzvDTxGN3iHh/liUk5TQ+WDn/EBijwFmNDj8AbA95Cetn6U?=
 =?us-ascii?Q?NY4JaDn3viWZ3hBKN9/hmUgX+hZmPuaWMcaHLXP1pC8p8NqZQfWpMNeU47Gc?=
 =?us-ascii?Q?Q89d3tQpWOxNg1FJtu0yxzr/ibjujoEahCT78pa/wVsd1oT5+XQNDbKGfeg3?=
 =?us-ascii?Q?BvWvijs2qA0lG0g44z4XYSVGFrSSoicbfpHLSjyyw/GtGTSO0OrtfjLeUw5Z?=
 =?us-ascii?Q?pUJF74F+y1nzSoi5JgHA/GK3kcU2niN+WOAurdsyBfLoNHyls/wkSNXQSNQ4?=
 =?us-ascii?Q?ZmLGMTG1E+fo2L9cuhUg3fWstVAVpWIsnYOltXImQCyq8lmHNw5Qivj92EOn?=
 =?us-ascii?Q?w+IMks0TL1qkxH+JJjNuYFIGIPBiyudDWvMGopFZsI25dXtMTvfbiwmSz62w?=
 =?us-ascii?Q?7hdZVjzcgls1hs9GYK+rqNmHr1o+2FLWsXEoo1u5DDk3q25HM4XQcypH3ZtO?=
 =?us-ascii?Q?9U9Y+zZQyR8zlgU5Ynk/qkkWVoenG5RAP4DUohX6tv0EdmRlDDBud9TtnztG?=
 =?us-ascii?Q?RxwDGtHBcxm9OsuHpYPbrIA3MXJ1B4KCirg2NIivsybOSpBzIug3wFpjIWMn?=
 =?us-ascii?Q?Nw/p+Auh5rVNldz1Tu7v6wwC+oArr+ZX1LOK012BNHCYvgnBEHGq0IhUooeN?=
 =?us-ascii?Q?x8/nrZn946Xh8F+XglZYLtawc+pJiT4/mGm3rbY9jXffh9D+trZrzJ66dvPr?=
 =?us-ascii?Q?IdTK3swMbUcKZwiZYW7CO8pZ1ABWD9fT35qul46U7Z/1y30O4SVp/Xqw117E?=
 =?us-ascii?Q?IaRA3AxeoQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d831a64b-e31a-4ae5-63ee-08df54c292c4
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:31:17.3910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kj6FTh3LB3Rr5E1nifM3CNEmnaVqwkdlp2frx6ZcSYWqId/sGPCGPY7OOdW+sz+s4FW96PW/XT3/r3wBgLU/QQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6561

The Yoga 9 2-in-1 16 reports the keyboard backlight level selected with
Fn+Space on the Fn key event GUID: 0x40 for off, 0x41 for low, 0x42 for
high, and 0x43 was seen once while cycling. The firmware changes the
backlight itself, so these events carry no action for the OS; add them
as KE_IGNORE entries so they stop being logged as unknown key codes.

Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/platform/lenovo/wmi-fn-keys.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/lenovo/wmi-fn-keys.c b/drivers/platform/lenovo/wmi-fn-keys.c
index 00df63e73268..2bf5c3b80eca 100644
--- a/drivers/platform/lenovo/wmi-fn-keys.c
+++ b/drivers/platform/lenovo/wmi-fn-keys.c
@@ -83,6 +83,14 @@ static const struct key_entry lwmi_fn_keys_keymap[] = {
 	{ KE_IGNORE,	0x19 | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x1a | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x21 | LWMI_FN_KEY },
+	/*
+	 * Keyboard backlight level after Fn+Space, handled by the firmware:
+	 * 0x40 off, 0x41 low, 0x42 high
+	 */
+	{ KE_IGNORE,	0x40 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x41 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x42 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x43 | LWMI_FN_KEY },
 
 	/*
 	 * WMI keys
-- 
2.56.1

