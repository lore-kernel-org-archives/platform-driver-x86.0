Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256197;
	b=VBS+zgUnRZyUFllCMJswloSu8TFbMHg1ps/YEgpKgDifsJWbsBEuF3l1V+wFad1cPTf/
	 LlreoGFRaF0HXGf4zHlQLu8FQ2Xs0FUWBdKIOjO9hZfczfSFK1cZ6ahvQOgA7cv488VDE
	 zZaFVodgz09YEN9cVO3EkSTsgj4/yZ66Bq6M7OLbhQQ6qZGyKEeSQZnIJlWcxAe0tTM4j
	 mVNGA/SneUhIUWjjRgtXzY8Ti8ZgmOd92OIKtM+HRvU7vxXutFoY7Vr8a7PhbMnYQ60Bv
	 LGdq73XImL+vZUqN06sDDlBqcVuFoGGN57iGZuBZEGuvgEh8wY5CsqE/134LcPSWsGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256197;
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
	bh=Q5k3e0TxQCLmCuv1BZ07ZTRGNRWRh9p3s9KnRmIn5Dk=;
	b=kP9j2SK+0gyd5EHte4GdrL8uRqGo9LtPZI5YxlQAXhBKsIrxSjXCiRPll0zdGHCqeEuI
	 h3wlz8xbBCBeavS5Cb+WCYo18Tu809NWfFCOo3t/G3Vj3cnBuX2L4lcdTgq9ElVMINp2K
	 e/SqQbj15nb4EO0ofPQ2KH5nDYAnelOpVP0+kaoxhDHybEqT0VeXo0/zPnZzRaRUf/9F7
	 thIXvA96RDjyEWOmqCSkxMgXjUIfRBokNCjKYTMDl8q8wwdnuWpTfle8NHxUny4n92MlY
	 ux65vU8AdxqcfEUIUSQAt18o1IC2vgWwzGofzXzBjeN4a4PE14R31pM9Q2a59/rKRwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cmvb79a7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.39
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013039.outbound.protection.outlook.com [40.93.196.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B00606A337;
	Thu,  3 Dec 2026 00:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B00606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cmvb79a7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uHITMb56bdW+ZZHqjFNae3PIA40s+bvNe7KxyRpXxF+gcglU/JZYpcL9SG4uum/jAUvormcZWy9LLJNTm7Q2pdirRsv9xzEM14ftjAfwbCjSUGcL7Io8EFXZ/wVeL4k0ufj9CF65U+GCyBmnpaV7/Sb4gBXq6DbD4zeu6p7Zgm35L21IHdRol9xAOPtL7D1nUJrtY22gixFp5z8NueV2/bCF2SZZbYLOnTl82itEBQhIuOK2V4BE82PbgHYHmc/MJcqGmwXFQjRKyeScoDivIhg3a726h6fdJm4xNpEn4XJ+e5VArvbPIuDnwMOAsSVLk2wu3ncQNSKwngdj5hj/CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q5k3e0TxQCLmCuv1BZ07ZTRGNRWRh9p3s9KnRmIn5Dk=;
 b=hpqQWhJtZjdrcx72AVzQbjefuN+4aOGH1uHgSNE/HVoCwRUFrewLLeT4xIM2IltNb8kf2TU7tnQM2q1jp4MBGue/P74epdbBLPe29Vr9R1muovz1H3jMgWuvExivISaDCH9XiMUjglKu7G5+IZ/vM19Vc8+QD6jHcW37h+iMGdzBzn3gMRFbTv4vRTsE5Fj2GOhLH7n8vIH2vOXu6TFj8wc5EhtwHRC3QM8P4AgYCqXihbbLv68JkRvbTMt53buSUmkuIXQ7R5nRSeJ/u6eqK8UbmTfCja6C9Sk+OlvhUcCxGlfeNWhle9eRPIPQxW3ONwniM8iQ4nkTlofj5/LlYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q5k3e0TxQCLmCuv1BZ07ZTRGNRWRh9p3s9KnRmIn5Dk=;
 b=cmvb79a7S2B8hHt/X278IojIHhJVuf8XJASPpRvzwNp/PP9DQF+kfVfretPf2R7NA0RJRr2ry/V/TWJCgD64JoJdgAm08Uu46mJvJvs5vG8wQEBLhLVS0p0KDDhrAk+90bzj5B9KGqWpNPkUbjL6QsP8Z6FGb7CILFGnMe5w5cYkMRVECgtXVRIgcePkQRdmwchJBjzFKTKwpY+7LF99M1/0gEdAOmXhtQemnJik/OUq3yVTFkTRWsOioOM25rp0fZLYQuxWZ4VcsIQVWla2X3yYi4pK+h64JPh/7zvTl4VD/CwlUVXPMxDrpBOYPuUuo6CCkQQCjh1LiN6VcUKFxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH0PR12MB8821.namprd12.prod.outlook.com (2603:10b6:510:28d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:03:04 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 00:03:04 +0000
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
Subject: [PATCH v5 3/4] platform: lenovo: wmi-fn-keys: ignore the keyboard backlight level events
Date: Wed,  2 Dec 2026 16:02:50 -0800
Message-ID: <20261203000251.1006053-4-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203000251.1006053-1-dcemin@nvidia.com>
References: <20261130043245.758932-1-dcemin@nvidia.com>
 <20261203000251.1006053-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR20CA0008.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::39) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|PH0PR12MB8821:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e1c81de-13ec-4505-521f-08df50d0cd4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|10067099003|56012099006|261021121427099003|261009223027099003|261102123227099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	/rX0JqMLn4oOoDVdkNHb2lYYZluviRxyAmGkJKBd+Y3tNunS9gAvZCr0Izf1dofKsXSgjZiDdQ0F1dH0yYtk2C4FHEuSf28u71BoAqU+GlWe0yNnubbkiz/jY7u9CqKHrqQT1o+nwkruyS7WXjIGWo7cZEnuJW173aGiGLOO4+G0gUgAjQz0UH1DKQ91bUt/B49zLAzlx0bcnJVRr6Jjs9kHaos+YnsajsBE5Uqd9pvdL0+B+bo5EbeGQdKuIa5DCDVRpGGSqH1gBKVMgUOs1vwTZ+oTLuApdd7+36e6XFrYhsJPya453xdSuvAoKKrLuj+R5xhvlSIKV0KDX7AnDeHLSoRc66tYy38fdoZRBQTN6eMlnzGa/RaZeAlKD4C+oUovHdHwluccPzIPHWASVkOa32hfPGXVL3MxyjoQGvhd7wGtjq0uuFq+X0qaHLgxh4k8/1yW68LrRxlNXARpJOAD1tmOcoiQeykuPDvkTiPO7NorEzhncQD+nS952Pw5x92ffDmKh9zbkEe+RPw/TZQPFrwLhqmIdES7zvjQYFgyJBaBH6wUditTZ/motiTozFFcym7kvflrH9p1C4/AxdkP+GGux3HVjKsFEKV/6/P52vvk0KHksgPdFZY+rByvubQE/j6KWVUUiohavYY2GiXdmArsYqvKwMNVctr23h0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qGf4H0OwApkACoy0Fu0ifMPxXZx0DgwtHaCaQz29ucDKO8LSAoYSPbAfRbjs?=
 =?us-ascii?Q?CQtlezfsVHce/DPTdPZc5x+JNswX2qoIAOA1qRSzLX25nyKjKKsyFyNzqleh?=
 =?us-ascii?Q?jkIqqN7JEeLvRUcXtHWoatDmGYzepWC/ZW/oSE4XDK7xYv2n/ztCBrq6duG9?=
 =?us-ascii?Q?i4OIk7OA3SD/dkNCXFRZmhGP4eYoRXolBwJD9FpkZGsShgV1IOPOFedXsTX2?=
 =?us-ascii?Q?DmIkFmpDwLHMDxVmPRRLjhh+oH9mmQqlqHSaN9m+Xmmaompqu9Y/38hyOkbG?=
 =?us-ascii?Q?q0Bw/3jxoot+VmsWYhoQHIEV0DJFw5U6eN+gRb3Hc7JLriEzknD4DWthpX9D?=
 =?us-ascii?Q?aN9PVa+3WgS499McVS0GpxHx3fljT9PhWsP//9bLf1zFchXBI1ipj547yFEV?=
 =?us-ascii?Q?YATm2Q6cjkxUpa86tc5eer1K8M/xYm6XijIEBZmiFAqtaRiAjcP4Nbi/wVGs?=
 =?us-ascii?Q?ZV/cWGb77weNlBDVSNJRQAFXb/KaZDrgwx+Pi5dlMT+8k+SkuUN1Xe4OIrAX?=
 =?us-ascii?Q?JgpyQZNX81MCMuPvePz74pJGUdH/S3aH73hBEws8kpwxBq3zK/RGn3mKYjDV?=
 =?us-ascii?Q?ytcSN7lD5bed4sPcMal69BbEC0FE3/7vqf2K+Fa5+8R6w3ZCRf0IFqPqTwwm?=
 =?us-ascii?Q?SpRhn9Z2f57hFoKv5hy5ZJ2YMS2LVNJfer7Ve1J+aacBt5e2PjUKcEMvBTuh?=
 =?us-ascii?Q?KOi33jDxqjC09ALXiUtqBMTb1Jgmw26k4AUDEEjWqe3sNZWo8EssChI36cbJ?=
 =?us-ascii?Q?NXJRsN94yL8R8fDA05MvaNEpodRty7bPCyC6t/u6rPiKkWyuGXiNguyF7jUD?=
 =?us-ascii?Q?V2Kyqw81mNMad2FFZCJCiPpa606VieUYZbDnso6SQeNG6D78gKmNWeruCj+C?=
 =?us-ascii?Q?GhHwGCw/kwC/M7eTU6hPKdWvyInKHKjfX3zznGRggnGcKiOPIgY8H55G/8lc?=
 =?us-ascii?Q?5N2ju6CtI8SQEh8gSky+XapV8LYYAErPXQyTVYX+b9ZulmInkJ5cu1d8za9F?=
 =?us-ascii?Q?E+MvjY05bLjStG85pvefiz8NdaF8KhFDs8wU1tpp6FCUFe6D7dxKM9devqhH?=
 =?us-ascii?Q?RMAv3nJBuSHYF94+Qt3CJcodNM41blueYABW6nqKuwpiA9Y0gWGiA+y3YUjF?=
 =?us-ascii?Q?+q87CZ1bqwLoDSyuxAZhF8mZvtb1SGvMstUEyoHTYh5gvqnkEqmqbW2GzVXh?=
 =?us-ascii?Q?i1RXGAQQUyX/tEh8k9kjNrzib7CQKG0/h5PtHC0ckXXTTeXWp7wSBtd+YIIY?=
 =?us-ascii?Q?jn2bWgD5o+O6YoCUEF91nUNdP1Hj+DSCyWcURJdypL+P6AYnc0vsOkHNvCsK?=
 =?us-ascii?Q?BdI6SPf6/rFXbbsreovoO314kiOrDLlCywRX/hql5Dnj1el72CcCUbJa1WZs?=
 =?us-ascii?Q?jkHByad3vGTK9A+Yw/CATBldT6yyN07e0Oqp4ieoUOjYS1GijUBiIARhT7o8?=
 =?us-ascii?Q?HzFZRZ7tDr2ngjtxJW0nK+yEFkUV40Ax7E8MT3jwdPHbu/rw2yCAbaCrN9S6?=
 =?us-ascii?Q?EOc/UjHOYOY4ocvuAx2HFkApT17bb0/NAIlAocW7WluPQFODdE3mqS+ytpR/?=
 =?us-ascii?Q?t2d/SXhGBoUQWNtLhyp13aySOrBvRDHkPYJZnfoaNCB0zQLeEE20ATRQifCd?=
 =?us-ascii?Q?0dTiZw+9RMLkmkRWUHCjUD5wFS+36UgF4U8vXG+YL4r2okHn+xO4FZZIUv43?=
 =?us-ascii?Q?STEeYERwWES/nEitJ/wMi99MmoY8rSXmyA5rk4b1pCjfc7EHI8iEmv9w6vZY?=
 =?us-ascii?Q?RCvXhNwZZQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e1c81de-13ec-4505-521f-08df50d0cd4b
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:03:04.1037
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EhMGYRrFBPam+1MOwD69FTzFnHqnUE9NyWMcYck2AVW6ZPLn8yP+qbrWD/OY3l3HkPFzOYNXttcECnK5wV1sCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8821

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
index ba159def3956..dc5749be7d83 100644
--- a/drivers/platform/lenovo/wmi-fn-keys.c
+++ b/drivers/platform/lenovo/wmi-fn-keys.c
@@ -75,6 +75,14 @@ static const struct key_entry lwmi_fn_keys_keymap[] = {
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

