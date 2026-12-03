Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256197;
	b=Wn0qIWEx1AWLUsMRAKH413p7a3FI+3AmcFOFkBtIXWqIZlN98SkELFfRaqoRbSgpT9Mk
	 CIOzFV5EraVaWShdaD53TFrfVusW+hvlnfbYGxX2q7Gi0Pg2QIAl9FkCRa1MC3CTwByXy
	 S4EWCJeylVx1EuVeoGtlBZTkEphQgVHknQqO/0FlRsqSuloPDQnNNCF5AiduhcRi6x3K5
	 GwrDuRstR/Q/teAwLq+Xlzj7v0pTBW23txLJg+F3MZeUKuR3tO+9xa6l8Z2Br2jZPKXpu
	 nvpLr+T0fmo0YMZOiuQM5HQxop97kqhDc+Td/C/4VAASwMBY7qPVtM5l95GZHXGEXUg==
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
	bh=JUznpXPsJcIdtK5q9Rydv07nYTQINkHu9RQpzyTITCc=;
	b=nzl2zPvDi6S2I9WcgrZMDH60Wtz7vpZA2KdaD2yvUdYnI2fH5k69tS7Z++yrQnRsmUa8
	 HaxnXCt7l8XuWDY0+PedcL1fw+7TrhicPgtpRnhOQd1Yld60Qjd8p089Sko0+VQSaP0nM
	 ynN0RYD0kD9J2LBklFkc56FiClJZbxe2MqGGRGRLyYVCrQCP+czqDRmDgFm4RWdbNI6DN
	 uKso1rwZv7pyBVugfjkjTwylsVtkmFY5mWhZqTRP5QM0RGTrIaDCUqCwsHSVMFm02Tkzn
	 o01zYNwLcFZ24ee77qh51vmsRZtKZTOxBc6UEroKnoeUui34kwyzX0OqCdiTpcbUYUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="cN/pFkUP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.39
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013039.outbound.protection.outlook.com [40.93.196.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496ED606A686;
	Thu,  3 Dec 2026 00:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496ED606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cN/pFkUP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zRaTwGcy/t+OG4o7SE3df75exXIRTLp3W2/lscyH505mNsrtuDwLzXOEAFwjV3RXhycEzDLRvbfgK5ko51APH5Sr+QC8vPGFrjSOGyGECUtNcCM+ED9VDyP2Le9aM2IH5Bzw/+Hum6vIP4spmqEFT63lQtRTPl8BIqYw9v+YQ2nSR9lDEC/COlxx19ijMe2HfaN4nP8SQ/mwLU6b6PtR4bnJACOu3Jh0PPrwYoZe9e14MAiRWgHr9bUGmy7sSt9q+KEMz6Sx9J8a8P5isjOlwPjRJY99uEHYqbxYNpvYIrvdoez3sqtiCo5FeWcfG0g8qaylxBiYFyPFPW7qx6tCYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JUznpXPsJcIdtK5q9Rydv07nYTQINkHu9RQpzyTITCc=;
 b=bnGyglp80c5Eqbl07lEsZG2GPKWe34hAaumCsWvyQq/1aDjKrZRszypF1B/4pxgUMnw8I3Tk81et4k8r+/oi+rVfEwJqdNKCtIoOmwkYmGaaZB0oVwIDzjq6qUtTCGRTOq11gnNFoBHNe3ken9WHhx/OxZfvzyEum2NS4MvYKK/OOqrlLiw13Cc4AeMQb73u7oZFM9sceOLFF+C1hyel+I+UhnUQPNYljDn92TeLVqh8sLPWlAfmw/mLzpZmSs82mdDgYEcrysXpB4+iPTfQBFGjhGvm46L5p3bBviXTnMeeqTu5YU0FdRdStSmjiy/mbPj5sA/aggFieaS5xf7A0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JUznpXPsJcIdtK5q9Rydv07nYTQINkHu9RQpzyTITCc=;
 b=cN/pFkUPEhfxpbQVCHIf5/jGbdvHlSa1TCg27dkuKHa2EI+pA1/4fzaFsaEvyQuTXvGPV6oFpUXQXRBMRSPKeCNi3NeV438Vg6GdAlEbkN2oCqHjP50BENpiSzghTokvThSO/tpAkj4FKxPyxMlf/ypiJL/5XvZivxx3yiaseM0z+lrCMvHc93JYUymVfnBS3WmwPhcRKy+DUcMoHcs81VHC5Bx1616GYUsR5qBX40xT5QvGvJA3TIT683IZi/qJhYrIdyhONkjIeEcfVC12DcPQK80NVO3BBDiZrpyhj1POLzezx2+hCO8UiEnYiQjnzDdOKieFmHf8xSfJFWm2hA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH0PR12MB8821.namprd12.prod.outlook.com (2603:10b6:510:28d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:03:06 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 00:03:06 +0000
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
Subject: [PATCH v5 4/4] platform: lenovo: wmi-fn-keys: ignore all Legion keyboard backlight events
Date: Wed,  2 Dec 2026 16:02:51 -0800
Message-ID: <20261203000251.1006053-5-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203000251.1006053-1-dcemin@nvidia.com>
References: <20261130043245.758932-1-dcemin@nvidia.com>
 <20261203000251.1006053-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR20CA0006.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::33) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e1b1dc24-65b5-4604-1cb9-08df50d0ce7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	UyJJdAXyiS3XRJsPwrgOeqYxf+GkOOLSUliI1yYpBxwIZUXyrXU01pee7xeEkYRXtsNrO7UPPxCL/JclsK8PpgvfMnbIp9yniVfTFXVAHukUNPW0WzkxEecUH3DVskBH7Ut++YXPyt5kkCu0odyIjDVFWkGYr3sSD1ZFgrOrQpHR9p+N16GtJDINvKtiRG+S866RQNEd8iqKKHhs2RfE+qLQaVRteNBbhWQMpP1/8cd8fHwv0UTyJ4Z5/p+wLm3peTSEkc/hdTKD7WHj81oDbQLQ8UtndWB5UL9e9GXkdlJk7fjDeLOeJxwWm3n+TUNSHSrHj/WHDtheMT3XcdrCZ99cZZjKAqg+Zoq6bvKlx4zvgbs2/12m09EvytGrWawBj0W+As6q4UPopaz+M0NMho1F3xCRTujbzymUDQvbJj+BlxkErKp/Bc7NmDwFO54ZVlx8EaMMd45SeYxWvPY5t59Webm3WH+CV2qEHwj692oL8L1zGinrgmNHxGGJNltAJUqDsDJYi375t/50od556ye9cIiES7t/yirmGWVEZrB1ooPKmyPvfAjlM8UnTZs2viNjd7PCfk/wPHTg0yEtqpHvmw9e3SY8XA8oj3PbhNKzuZRwSrFzSdYtTfLfAzmZybYp4VIUERp54PU1sNzrrUQjlz+1xLn9mWo+2qXcbj4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?q/XH8h43I0ZIcYdsUmh1gBcRDjJBJQu0/7Dfbp9NWjF07F7Ff3bbmU0Mz7AZ?=
 =?us-ascii?Q?jdnpculA5Zfd/MDMi4N/uqubVk7VXQBA7Jc2MKCIFvulpZuV359B642ahYfa?=
 =?us-ascii?Q?Oq7fI6fAT7Kcq96Lzdgno7QenwcKqqatM5AUqmiNR2vctUGxvENtIPsmSTiR?=
 =?us-ascii?Q?CLGfbuU4n5hra9ex65jNzPexaFtQZ4TXb61WA+C55WnmCaBk70u2HSt/ipLt?=
 =?us-ascii?Q?AqjnZ7sFPL8aNiBFLaiTtHc5tyMRcyK2fQsi6G/5zwc5dlMdi0EM3avloZFN?=
 =?us-ascii?Q?pHegDyzAqlARivR0cdzE6E4KqBhNs8HE2UFNVrTa29kUuxoiDzyjc/HO5sId?=
 =?us-ascii?Q?rvJCRxvUqNsiGsIk9bWRePvSkKbn3eQhzVkWdtRQlKmGjmhRCs98QwxpB7k4?=
 =?us-ascii?Q?6wUlwvTYxwZ5zfYGweRyUbvAVjAX9lK1zT9jZ1qwHolZxGMpU2Qosf9r1dsD?=
 =?us-ascii?Q?7a41ZvJ6rSXlViA2lYxNB3/GU7TIbpReVKhMGf15M54JpJasZa1o9nwZ9miH?=
 =?us-ascii?Q?2/yEigV2WkWxgwf2CC9blcw5kRzx5SaL71SbxbgqC58bEyFvgwbXpUWEi6bv?=
 =?us-ascii?Q?uKQFfRk29YiXLewUoUJBZesvxmEjlYtYZZywuk2bDLWjB9sGb6mivpLb1/MG?=
 =?us-ascii?Q?6v7Uu+V1rnYJxWySihPZqXjJCZix/LKlWT8ZsfeKvOnGBvRwtGk6etef+pj9?=
 =?us-ascii?Q?CW2FwBQf2XhieLPrExTtnTCdwe4dACVWESziShWdZo7JqqdtRtuzB9WSd41j?=
 =?us-ascii?Q?zDK/xYTeQ9sLxEeO61kNqL1sngnMPLzUdFbvuHXdDZ5GWLGBFjCyoPwILfl3?=
 =?us-ascii?Q?iOG9V3GFXXV/pLFb3NVnmdTMwtuQ+7EEZY8rYsk2L33IlxOStZdIbuG0lLcq?=
 =?us-ascii?Q?zqpe+H5ttw50bjgmySgngk37Z76V4Q6VFKt14poREtyCPNVanCUtDcUOwISX?=
 =?us-ascii?Q?dUjzLy1LNSU5nsdisCzpvf7A8URjAb5rzOOumUaG/ePMHL50Ejo39Sq9Fugp?=
 =?us-ascii?Q?BEOIuEoC10lJdYecQgPKnH/kNdBm8G5KezVEF7kTDnHMhrlTjQ8P0TZzEh85?=
 =?us-ascii?Q?iVSqeqiY71IdWKcVbdxVMNqGrqe92EsMTgJELhI3b7JO/MMpQWdYziej3VF5?=
 =?us-ascii?Q?NFYf+eVhzZdg0wF2RNmoca5wxSpAU9PvKiFK7ogDgEfEqXFQ+4B7VrURT7va?=
 =?us-ascii?Q?TbF7Kzezoovcd2ApNz9S/vqNlaqwlbuWcjOJmiQaV3+DDK9nUFlP5aALkbNO?=
 =?us-ascii?Q?OCSpmSTg2qkHrp/iRuoAuo773Z2z/iA/U4H5RkBpEzK18aasVoAXJ2efy/uI?=
 =?us-ascii?Q?jR1n+3SjaDCqozsTBBRUJwDgB2WxS9FLTpF2AqBijrDDi4wIqb1m3qNgMqGZ?=
 =?us-ascii?Q?UbLy8SO7YPRMdDvLaw7bwdShv996jb8IWoEId3L13izFTgXXefQNFUH5Rgr+?=
 =?us-ascii?Q?gFFvjkHgJxTojxd+F/5bl9i8G+amGwAm2Qqudex3IiOlDB1jQVZQtw2tbzDJ?=
 =?us-ascii?Q?JaYFyvlIOyP7uvyfmA7bHDgCf6LiM3le652AfpU8fe0zJYHd5uNbPEa7zOrc?=
 =?us-ascii?Q?H/vzuAch3sUUr7zJ0xLIMj8KCJ//UeFI+ziL4f5qMRd3jNAjz14M0zxkJ/9/?=
 =?us-ascii?Q?P9cDcIwPF6ibqWN73JAWNEhN/+7YaOWgRjtTZ+xvIhzPTLEc7oOLO5fR1qrM?=
 =?us-ascii?Q?MDov2QT/xDhgcMdmTSMKr6SQ7KNxb3G3ZQ0YKDNUydJZ6T5RaFc3rAx/bDBh?=
 =?us-ascii?Q?xBTM5aSbBg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1b1dc24-65b5-4604-1cb9-08df50d0ce7d
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:03:05.9389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9kzpgA4eDUqgh/Z/TNAFHVKBvYW3cOeQLdfhfC2I22Jp1iv75dQx5p9Z4BkDfWMCSYBviVgw6HlcDb3cTmxRUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8821

The keymap ignores 0x19, 0x1a and 0x21, which the Legion Pro 7 16IAX10H
was seen to emit for Fn+Down, Fn+Up and Fn+Space. Marco reports that on
the Legion Pro 7 16AFR10H these events do not name a key, they encode
the state that was reached: Fn+Up and Fn+Down report the new brightness
level (0x18 off, 0x19 low, 0x1a medium, 0x26 high) and Fn+Space reports
the new lighting preset (0x20 to 0x25). The three codes ignored today
are "low", "medium" and "preset 2", so the other seven still reach
userspace as KEY_UNKNOWN.

The keyboard controller handles these keys itself and reports the
brightness on its own HID interface, so none of the events carries an
action for the OS. Ignore all ten.

I have no Legion to test this on: the codes are taken from the report
linked below.

Suggested-by: Marco Giunta <marco_giunta@outlook.it>
Link: https://lore.kernel.org/r/BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/platform/lenovo/wmi-fn-keys.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/lenovo/wmi-fn-keys.c b/drivers/platform/lenovo/wmi-fn-keys.c
index dc5749be7d83..3710b2232fe3 100644
--- a/drivers/platform/lenovo/wmi-fn-keys.c
+++ b/drivers/platform/lenovo/wmi-fn-keys.c
@@ -71,10 +71,24 @@ static const struct key_entry lwmi_fn_keys_keymap[] = {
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

