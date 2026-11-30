Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796013129;
	b=TelPefgpkO53DoTtcfYZoyLED2JMD5isIWlyW99WoRU6UFjwA31wnX3TZoHwIBFJjAnw
	 dYYpjAhhEsPa6mjcwDxGbl3M8u7ucCoJux+jQ2d1ODRRw6FsOY40rW/NH1+SAkZd5ef7H
	 m/376uXr+xbdwbM58lO3NjDN2Y/KwTlBH6ZJOcYtj/UR1HWFuhS6m8gLPq7HpLskD1R/4
	 Gg7WYWuPZZYJGBpGmz3AoRnvRWfYWFS++0imKHTX7A3BY5o8RgVEfC/oqJaHdJwD141Az
	 U+9x8nFrGXWZO8OGogypbRTIRZvOvkVefNFNeZJdf5tZFwSZOewFE8+nN+VIG4VZFTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013129;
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
	bh=zToSLkXTG2aulzuFVabP3UPdxTKRKCcPYNV+wUVyaNo=;
	b=gaJV7k9D+KZVLmCxTNSllM80bNBKp+EzwsHW/TH2agIKbVweg3Tp3ZussoQwdZnAZKR4
	 Z48pYSXOE1fl9eQL40CCoR5MNybKbWC/2jTSQmLA5RfDKbbOj6MuFgAU2TU+kOm8/GaMQ
	 3mKLZ3iFmQ7iIZgddTPHg6I3zUxq9kSHU5NpmkE+YTvxYxnOoZe1iIiE2GZBfF/VB5j6D
	 ffRRXuzGV3m9qsfzScfJ5uyk4RQWoWoiQs0VAkjyqTGMMbe+L+bJGJ/35uMhGzWicrfLw
	 TwNdAnXo5Dx3besDQPe/+gqiMmWhB85RYqlAGAOlq20ec8OhRmvXhrZ0zq2uo2ebMsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MRGlYrks;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012003.outbound.protection.outlook.com [52.101.53.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03574606A31C;
	Mon, 30 Nov 2026 04:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03574606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MRGlYrks
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HgMHnYUKRI8sF7/EQssVYuusTpKtOzsQ987VbRbpSu8/qjeQffkA1GkmSqYZ4yQZaW7BqmdDGg4jP28LE2vUPcY02UFMnEMPLqs5Frjl/4IcGJpUgSbVPzhPwEtViGcBc++E2u2XjZVltgUvdMkBHBdzBI0fsoJevKwi9SQBdjqrQ/iBWX9u3uC6lgmH7aQhKKr0ihlki2exMJ1F3g0aD0GgiDH8FGe/AjKUAm3s4PL2pKzmKzLIRPIWDdeMH2Y46+wbDjvsBD83opPBjCmMiBq5ZGS0TX+WaCxBKT0WJhopZG+EqKEX0rEHrBrSXRJ1SD9wjMFRURkm0M3ETJFcYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zToSLkXTG2aulzuFVabP3UPdxTKRKCcPYNV+wUVyaNo=;
 b=W82/7LegpSkTZeNo5Pr5f0dQauXIWl0M3etE0RDyLmxGGmFTHN+Qsrcl5dfY+WzrGyYb5l4QzL4OpeVOEQ3Sft4+0qViMfLqtFnL1qCrAAt7uiveJXFPLQSpIv6ymInVnB2eiVncjGOHuKLB2uQkcPkiTbtEiAmikOfagoMM7NHIE3UkrqPF7L5Q588aSyva+oqLRl+1j4TalVdaC+dQlLZFrWrEjVDb9JMfoOPP82ImJNZlqu+tcyGGP1+qpRAIlNUxbMv0/ul3LAFOvlGMDhDf28BQVv7EKebFdRUHy13Kfcw7OdjrNueeqEKRyM78l+SCf6MWSN1oMPCKd5X/bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zToSLkXTG2aulzuFVabP3UPdxTKRKCcPYNV+wUVyaNo=;
 b=MRGlYrksYYJBvWJMHbgRdKzjYK8ZBMGd/yUfabV6NrdMXt51OqZaUpophXudkjy/PIVKskgjUxwLlKkv7RwBqiBkET8Et2zdD4i/NSHO2Lypiayj/JCx6HAx3wr/Ooqk0HhjrU2bQ2A6f9f38j//hJvE3iklUwySajaOLOmQ+AOT94lL11TasqS0m5rzsQ2UYK93qWCBgpSl/NJg4atgWyN1O5beDKudRq0KentS0HpCHj7bsCuQEkIzGZwPO+XleglVRxTxuKfT8eu/FG0jOgnXEqHCr56F0zJ6fUgHpgXJpOeKLKBdzXTLKf7L2dFvIxju+EfKJwaEbI6fWJY0pA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5102.namprd12.prod.outlook.com (2603:10b6:5:391::21)
 by SN7PR12MB8436.namprd12.prod.outlook.com (2603:10b6:806:2e3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 04:32:04 +0000
Received: from DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4]) by DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:32:04 +0000
From: David Cemin <dcemin@nvidia.com>
To: Rong Zhang <i@rong.moe>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Jackie Dong <xy-jackie@139.com>,
	Marco Giunta <marco_giunta@outlook.it>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] platform: lenovo: add WMI Fn keys driver and use it from ideapad-laptop
Date: Sun, 29 Nov 2026 20:31:57 -0800
Message-ID: <20261130043200.758423-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20ef843b4703e265482f7ea339d72217ce48158e.camel@rong.moe>
References: <20261119022719.3089229-1-dcemin@nvidia.com> <20261121033322.974635-1-dcemin@nvidia.com> <20261121033322.974635-3-dcemin@nvidia.com> <20ef843b4703e265482f7ea339d72217ce48158e.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR07CA0041.namprd07.prod.outlook.com
 (2603:10b6:a03:12b::21) To DM4PR12MB5102.namprd12.prod.outlook.com
 (2603:10b6:5:391::21)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5102:EE_|SN7PR12MB8436:EE_
X-MS-Office365-Filtering-Correlation-Id: f0c24ca8-3398-42cd-eff3-08df4e9ae2a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ORK07xFKAhyBBi8zGJDFflGiTsRGTW+pqbg7pnM+cxDUfYmUlXkLPWixG0Nl2MxVERxwHreKUmKn3AUwfdVlX579/gaXWeBDgAoPBHmtxxcc7huYRRNI1WnoV0WOW8tyGSb+/uBPQKnz5o92IEP1TyAeYnIfJX6HmeBconymwLYWrlZq1dncKqLrU5wKyeCt6v3KzDtgHsxWaEtp0OyQKdmjOyj7aI3Y6oGGp8mj0E/jJBPauxmUsR3OqALBg7FrGECdtS4k55oXatnBh4Cs4KZDRVF/aTFS/YfyKWxjK1bg8A+yLx6/oIa05nZ5eDRP8kuhvroDtm8+6EO83eGeV+gDpwUhnXA2d/0OfpJ1WmGNo5B6Bn31gkPcxlrDEcuTVd4kblmjGaNY1iw4cYD7WWdS0+cxexuRS/nDh99qDuuHmB0cvrhmaCXcSIHTvogU8DnBH8OPZTkS+H4HKDi6JC20IxyXw70Iy+63HoRU13xvWNQv/8/HAXQmvQpH+9ak0Xtt8z8KpWifZAvM7I6iOyLPBT8Mu/tcN2uYdFHuaEGtcDCA2IpIu7yELf6sdXmZgtX+EWfhOFsGq17fvNcqv2WpR+NoD8G/Pt2UcTEdpJ0AeyC6dx+YA1EcF6fjUVnxL24i3zNH0E6bHNvliiLKtc/0FbyszlGW5j6UnSmB4J8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5102.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?a9x/6Kf1hEonn9cpCNxMiuGp6MIHw1bMl5HN2I5w2Nn/006ZBL1B+Mq8tzyv?=
 =?us-ascii?Q?2OK7NYRvFOU6YLe3tWvaNSjQRKbvAIzXCBkb5Bc91GlqZRhgH7QExXo1IfjZ?=
 =?us-ascii?Q?AO8Q3hDHhxGrlQuz3KFqYlINFSDxUfJ0NS+rrGJOnJ6Z6mn3WfcGtv129JY1?=
 =?us-ascii?Q?Va3Rnaa3l5BxoxYxO5RAUvYZ5coOm2u5mdeBMPH2DyoEgfabSXxU1EB+yYa2?=
 =?us-ascii?Q?joNpaDKzulDa5Wn/59CKwYBCB1TWLWe1+to0vvEc+ZEAiQCtGOR+LdObUsmX?=
 =?us-ascii?Q?bmilhFQR7v6fUSwii5ooEjMdr7eyT0XKEN6w/XVUZkK1rqWCd7S17TxkjzOl?=
 =?us-ascii?Q?1z/3WOTb/p+cmxSp/LPuLK+hikEIKp67kcHTeA/mNrw2ho0vbJ8Dlk0p5aKF?=
 =?us-ascii?Q?/O/MJ7O23QYUT91EmM0ditwL+3JmKE6v+eRNWc9FnUc51qAD0Q+HBWFs4uiF?=
 =?us-ascii?Q?cjzzqj6fjw/pPH/ZmKODTB1MS0eMpY3oP4MtyKWlKc/FoLOKvo/EWP/6hp65?=
 =?us-ascii?Q?XbqtLVP1aoVnXQUeBb6vtqGG+hpCghQ371+aER09SF5jKjdqpBu/+UyTZVCU?=
 =?us-ascii?Q?8evsrIbwDCM6xMGc9pGr5dAIl0GJsVO5E+HtgE9u9BmIh0KdFJ7UunTFy24h?=
 =?us-ascii?Q?ZrmJE2mOgbUEKYf8EPtwCk6pyNGM8a3uEHY1AbK3XLfvmsAEbhkaXLJqevwx?=
 =?us-ascii?Q?yp9Tu44wR0gUXkszkB0thz0nHhcpIfa+d0T/wAdIy/7L62yQX5qQY/WBHRKZ?=
 =?us-ascii?Q?ztR6fCge568HOR+Oea3trHUQjV3VpEJ48H+GW7OPBJJt0+jN+ruCoG4uOGut?=
 =?us-ascii?Q?rXOKXtH1NqWwCwz2FVIu74N7VIXhlP6a3vp9IoyDtnHmhaLqcIG+5mdKoy5r?=
 =?us-ascii?Q?FFPNaawYD8Iy6mtOS5T28x66Yt8vc0TDbh/+5XLG/fExexLIlbOMm25rX7cF?=
 =?us-ascii?Q?N6v5+9tu/FbXwZKeLzlPUnmO6dquSCfptSqTPzC6DXYV+zykexWf6xgi5QV7?=
 =?us-ascii?Q?7vp8gVC8Mb7H3pL52S/ksYY3/EX3eEWWGpF+1rGHtoLnRDaRLFh1S2kdSV+N?=
 =?us-ascii?Q?+PdcmPgM+BpwqdMoQCBDyJhqO75l9LlTbNbyBnJMWfBEeO3ZWXZmuDglC1fL?=
 =?us-ascii?Q?YaylutDQIDLgTiq5KPtqd7jYOpGdh60WOlNWUAbFaIaBOiR17gwz2AWFQt9d?=
 =?us-ascii?Q?I+cbyeFuyhg/CTlWMXvVDkeUbkG1LjZmdhNsboIig4xiaNh/hg3nilE78BWD?=
 =?us-ascii?Q?c3fA2AOtylKmeRQbtAUQKAYR3BvLJ8ecoIZot9JJ06dRC5ZD6HCvh9y3V7UX?=
 =?us-ascii?Q?VTt0eS7MIla5uYtp1XRH/qVlcVgmYJJnZ4wplJJOHCL/ZJMtQQ1kZz3/FR39?=
 =?us-ascii?Q?NkMXeAA+GRSMDcXZH5IxLVdXNrmJ9VkSvkEWg2m4+s4oLjPsZwYrqO2LELVh?=
 =?us-ascii?Q?fis0X+ymfmnAk/BoNtPyDxdt4zTo7DGmnjInk0j/hXHJG0pSgsxttGGH+Cg/?=
 =?us-ascii?Q?np7Yy56ufIDlCKMkR2vPjp855/JzbE5DY1SYkjqgiGLYFEFeEPGkoT4/S/RK?=
 =?us-ascii?Q?F1SCpv9rUCQoQRIipwHCsTL5HCr1XlOAciMEsOKx7++CAak/RGe53+3d7BMy?=
 =?us-ascii?Q?NXfWd8S3orrM7WEFm3nVYa9t15uZQVjXIfw9Cu1665KgwDqBECG7FGNUAqaH?=
 =?us-ascii?Q?N1t/5kmhRSNpAK1x3bYESUcsji9Fb3aoGsK74TNG+/ySvO3rr8ULlbTg6nS9?=
 =?us-ascii?Q?ts1xWEBmcw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0c24ca8-3398-42cd-eff3-08df4e9ae2a5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5102.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:32:04.5983
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LZh50m9xzjjvNavo3FUlFbJfIrZNtN0vJy21tqI5gRf7IHUKc68eHfRMj7iRLH/vXOkDJ3O5qdQXVXSDkr13eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8436

Hi Rong,

On Sat, 2026-11-21 at 18:42 +0800, Rong Zhang wrote:
> Let's add a separator here, like:
>
>    /*
>     * WMI ignored events
>     */

Done, and the "WMI keys" one before the key entries.

> Let's drop the dev_dbg() as there is already a dev_dbg() in
> lwmi_fn_keys_notify().

Dropped.

On the imply: noted that you withdrew the remark, the Kconfig stays as
in v3.

v4 follows with these two changes and your Reviewed-by on patches 2
and 3. Thanks for the careful reviews across the versions.

David
