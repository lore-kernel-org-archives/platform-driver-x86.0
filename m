Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628535;
	b=LlKRg1o8VEo2tWznS0Bb6xw08PVyTGqdZXghgS08By2691pdxjbFiYhWBZGIpOnZ9l54
	 738pKbHotTLEQR/eCXyNVsoXHaEeBJ1c/G2enWBseBD6laM3nsjt5TM/bMEa1mizFQ1af
	 feEssTcJWos5d3/8TiR2+mqDNDiZKKamgLGhpZtZyEFf9+WjIDndq7UxmgvcwDxUJSd6Y
	 pWGrYruYqFOr7sGgefj0x3qkgDrSuOPLGUssU3RJQED/FgaejwL3VfUgEtUh2YBWyA0wa
	 /aJh2cCgBdGmT7xN2UCmVcYRTpsFt7uvSdMwDRPRQp86/dVG0JtursPx5oUKQQ8GlAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628535;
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
	b=erVQAZopGQjeakPeeFyRMTEg0zzbrzcjm+1/n+R2MXnoka0NY0tMx8deCHh1O/k0cH9f
	 mlStENKO+qv7z24Emn0wNSSnH+YLtxHHgRk90wwg5lPb/fkcb96tzLTVgQvfLRLl8+2WF
	 q/5wRXn/S2pBwbz2Slk91v19dJBmdYoHWd9Tl2lKyldHW35GY1DGWqsUh83CJpkcJepOq
	 EBjcUdGtz7uhFn4LNCC0MlIEUpbuPov1zEy5bKfDziE2GS0hTnKfZlWmdQQE3GPxq6hCj
	 WCfn+zA2cSL0AmNWMx5DAmwNo7aRlYp9MUUXYHHrCGqeFn7GmGF6lv27PIATZDPyeIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F9ayrHTC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37180606A336;
	Fri, 18 Dec 2026 21:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37180606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F9ayrHTC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jss+IHmMsownbh1RaXCjCuNAjYTvxGByGcnPVACwFoWez6AWK0xvEMxZ42nYwwzU246bFhRrdJ+naVacVVPEWrvxSGlLWwikqTCASDioq6TzJeQv4gx2taU+sHvyQ40uLNmPT5y/9ktZ84T3UT/OwoCHBuA4dvHDdvmwYl7PcuseOVBBz7ACIuBfaFI4/KbX1PpKXQB1QymwAJvCdc2ArxFnoBLQ9sMbjRFtC5GvOzfiXLkf1GjKi1CUW5OXSV5T77Dx7Ty28uuUN8m8n2IJ0yxuX4Kv2eribFEA2No9swdymr2CFMV6DEBdZun3m/VjecTZrD+3Hao67FkEEwtvqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k81dRib//LOw/0OyRYiDipWZpu3vBJFpLeiL77UqZbM=;
 b=N/EH3UVNNEAP1F+56Il7lQvWWcqmb/pxYb0OVfMzW8miesQOe06Y7Gm3NS2djcRuVsQeNanyt9d6IyqwYCGZlIN2uf8zdt0eIDkyYdvLN39x2ZAFOOaJxt0o5M+P76b7xYB0/3ugMki4by6NSD3EIfOUprtfvewKCfjnDIREfTkMtOp3sI9zyd5wcmpNVsNiTAKj04WgNEDANiOWwrosVzoGYA1WEpJV1rXJuBTGbPhUTv9lgm6V0anAbKxZGmNqmypfCPHQXNkqmy2dzLFTvz8xTqwGdfFsCFP1II9t45dvKSPwfxnV/HJlYwDuc6A5ZPv6oTjzjA0h+oaK9MfdIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k81dRib//LOw/0OyRYiDipWZpu3vBJFpLeiL77UqZbM=;
 b=F9ayrHTC4OhhGEny4WKhTaP79GCeoS116bTqZ/csJSpJ8St8SeAv3T4j4wLno8BCn2cxYRiHlUYsdB4b0ufipGSB+Z1MYK+4y3CBa5KawiB4GHHGVDlVo8k/kBl7fy1T9LjCFtlN/mh3YZ3G/vy8UfiG7wt94skiUWUCLZV+K68tE5GBsF7Hc423TTjL21hlnuyKt2FynFqX0P9zjuviFSF4UETmS6pZ/RBWGfmPmvEl32guMhbfrNlZlPaEKSzbereQPflFW15PpTGulF9sUb3XPhuUy3cNzGU4kVPuQisvdXr4CCuvoca0EQ/Otw9ddv20jP2CD1kH17Dr9KK1Cg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CH1PPF4CBE7339A.namprd12.prod.outlook.com (2603:10b6:61f:fc00::60e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 21:15:28 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 21:15:28 +0000
From: David Cemin <dcemin@nvidia.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ciro.pedrini@gmail.com,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/4] platform: lenovo: wmi-fn-keys: ignore the keyboard backlight level events
Date: Fri, 18 Dec 2026 13:15:18 -0800
Message-ID: <20261218211519.1993558-4-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218211519.1993558-1-dcemin@nvidia.com>
References: <20261218211519.1993558-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0021.namprd04.prod.outlook.com
 (2603:10b6:a03:217::26) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|CH1PPF4CBE7339A:EE_
X-MS-Office365-Filtering-Correlation-Id: af86ebcb-9d2f-4490-a36f-08df5d4c0a26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|261102123227099003|261009223027099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	BjzNPVOJ5UsF0W53JOVMG/1gx7oQXlhl5hjdsEzU7M1kHBhOkGMHRm2LZml54t0vUm3zZIkGCJCJ7cAo00ymrr0yCHIIRvhM/MatZxogRG6nyl7KLWzVjWaEBLCQBdefHRcMWSeI7lYZsGOTkJnVzCjnlafbgT1JrZsvAr/qnSE9l80YdqRAL8wsPWuOl23TWa/xDhF2bUGlVnvmS6x8i9/U603h0c65PPW9VjujJJgezgUKQM1wWJEEMOB0sqnR1mxuRVgpfQw3Et9wi2pexlsTlGT0y5lpcSo43LiD5LsxRw2AO9FLpNun2JqRq3caJZ2EK0VLs/V6Vq3zh1avb5kDS9uACMr2ub99QwuSGsmjYOb2RavFkIVQGLBhvMbgJRhSrGWUgLhRjffD7GJHG2c/4VgZVQO/gNXgnpViFLIm1/s3OacmMwZaDlMV/OyyJcMpGO+q8NyePagCVeWcPnwS7dLXbJ7yTZB9oLwENKXbBv+1mIgirvD9jt5JNJGIZULnkmxv43dG6hnwTS5U3q7Kvzy0vidsB0udjaWJ7aHnRs9x59hwkicGuuX6OeNSAqJQgC3ia9AiNO80iyYTRerphiajgkizwIp4SK9m3BmX6cFJV6ijn5tyt1lxW6HMQGeDR8tbhKmviq/ahsI40+uByCuhEFiAw+Jl/MqH3Yk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+On0DZaxHkdkyC0l4XUdt39jUA94XPG6aOPapJKc4eD80AHI5CczOj2kyVfX?=
 =?us-ascii?Q?PEAfYDBFQcQnB6Nd0b3ZHn1TE8da/wv0eDWAKzk5MNqaZj40/kiGn4P/wGk9?=
 =?us-ascii?Q?ffeP220WM4BeBz7tc/RBgm+43KLpJITHADkYh5FZr3X0jutmjWDHXUFmG+kP?=
 =?us-ascii?Q?i0ujAn+ui0+YMQEp36XA8bomqc6ZtWh/Q8p+5e4NVwCjmHv5UV/UgJx6zAMv?=
 =?us-ascii?Q?WoX4FW5F/z4j0LYakIV1IYXl0f5mQutprJRq3AWDp/3hAuiT1gpfm5y0Ji3Q?=
 =?us-ascii?Q?2VgsbYEcgqJiY0ZNo55C06ab0ctMiOBSVtZ1Ylgw3kkHUvV+Pve3/ueg3mUa?=
 =?us-ascii?Q?vIP81PA1iHoVwiZ3xorLPL7723SBr/0ngnviUaQ1q9n17BIURV421F1u/TuP?=
 =?us-ascii?Q?Ch1mcDzm06LakWf6RdYV/A6k1XWToBTOcRjKFqa7j7koyONB8Z1QqRGLYNHm?=
 =?us-ascii?Q?r+swErNsQkHjNSM4fZF97QAORGTZN7vAlAwBm3hH0rggZQ7bP/J68FNlHzs6?=
 =?us-ascii?Q?AViN5Fxvk8V7aDx8T0OUcXhu8Sy0N/EjwGjFL1efrFYbEArFW3qAlMpWrM2J?=
 =?us-ascii?Q?h9lxeTgYEjeZIBoLYvCbM6vjsy4nsj4SpsXMqZcGUWJf29VdA9x+RwlRzPhg?=
 =?us-ascii?Q?Z20wYBJW3+zkBLuTGMcSsTZikqcpBW+ltGts2YvVwI+1i4wLFptQ5vg4utNH?=
 =?us-ascii?Q?c3QXl1nAE1vBTj7IZSiNo6iiWruCbTaVgEfnltwuFp3MCEpdbBvtm+mxQjG2?=
 =?us-ascii?Q?suODuUmhfulA57GdiMemcDw7Pooequ+y7BBOmnDTj1/v0EWMEt4b3J9Y9FG2?=
 =?us-ascii?Q?ocIFthXyEcb69OIcRkkdBHS2efJ8XGpiONNI4d9FMUd1nLQZyAZW9aNyr1q9?=
 =?us-ascii?Q?d+xl2OLPXuPihAqKTqAtxH00XZMNgY/KR/QcfYh042Xl/KuexPo2KBYvZt/u?=
 =?us-ascii?Q?a80bHRRIUbE0rhHTLxgs3gkO4DSth8fBofedmNLeLeeIlGegqhGgcAzeRirH?=
 =?us-ascii?Q?6S34s64V1HROH3ME8A9RTWkhhQi5Bc0yeeB7LJpCbK6JkcsCWkdHQFFV3FNE?=
 =?us-ascii?Q?5jDhEfsrpg4tfo7TWoK5FT/vW7Wec/13jMi4NLpg5Dq6ihsAh24vwYfKRBlI?=
 =?us-ascii?Q?M8oaKRnTO1pUa2kIh3RgVN/TPsepHmjlZPOrIsKV524bfggM/auroLBbm4Rv?=
 =?us-ascii?Q?ok+UCbulCDiqtnmGYwZR8xsj0KroQRn6YSWjFdh60imP9XyIn7o1MpzbstdG?=
 =?us-ascii?Q?gHFoWFqLPUymR0yR/O6PeXtBRRmGrl8rrVP5KOV1u87mx77g771g7wKkiQGu?=
 =?us-ascii?Q?8kwaCWxGKkRliWKGOopNn4HGsHQI+hBmt8iH21iPgrSlN7Zf2G2QHmgAKk7t?=
 =?us-ascii?Q?CemYmgtft4j/ao6wb1tTAu6gtOvZwMHtVlc7bBDqNyVlGwUlsH441vFcb6cQ?=
 =?us-ascii?Q?Umf1SDBzU7O4BJNo6aLYWMG70Psl8Yjr7rgmdpcGxSlFVCwRVoHIyWXVC+9+?=
 =?us-ascii?Q?CUG/fsBxDZ0phor8cpaBGxZSlGUNO9Zs/IjYIAHLpmL2urR5+t+IERJZXopR?=
 =?us-ascii?Q?0gRlql3pHFcq3cFSDsOfUUxaIH+bhSU0y0Koeukpps+3knp8jJ1APrv6/PyI?=
 =?us-ascii?Q?Br/24DlZTK6hCLTg1S73/sHZxImwLV+CVDJOM+kWf+1y0ncwgbt4mpor8TtU?=
 =?us-ascii?Q?kxXlSZ7iVK7bh8GUCVOQae4qFdBjRgzFTztRX/01nZIylmdbByxcl7RokKy9?=
 =?us-ascii?Q?+J0L5Ou2tA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af86ebcb-9d2f-4490-a36f-08df5d4c0a26
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:15:28.2207
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KlpMawkbMvgJm8cbWjJVvo/dbDBDiUZ3ioADcgcfrWc9uvDlnx90TEXExfgmN94MP2WPh92SCvLpHZ+kpTrXOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF4CBE7339A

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

