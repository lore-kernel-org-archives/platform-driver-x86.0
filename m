Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293283;
	b=CUCB8QDqJmWppdF9+JQ/oaKhCs7ObbD98vADJ3vI9hdTgugzbdPDU6dnTlGk1QsbLJkr
	 /rnzUUHW15WDotYgTo0oZSm0D6781alUNjKwFc7ZOQA/ierHHMs+gUVp53YUKDoFhkg9A
	 tZbP2vlx5Bslm87WmJ03lt8bcGMYA7YMyr055qk2nP3dhpmxxQCa6UgBfo65+M42mUyTA
	 w76RWPQNG29OYiud9rc9fzpx3w63rn+vq936znHAuPnUN2jamoOtnOoruyC8RwlRE3fQ1
	 L6xSmzOzxZGXBN3jsF2gDBtkI41rVNocBYjYupjSGa+rYwQ9wocwkvfgghOgVz8/F7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293283;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=J58NVmvrYOPb7MtQJJjmE/FBQNglBhsoFr097zszbZw=;
	b=L13xx5WYC67xiuhUzYbm6iT8IWDlDYEKHNhzl8riPoCtrBj5hJ+ySCzB3Hx3uen708CI
	 i9FZ0uQjg2URS+BTurv0r972NPbpl4KlNBH8SbTeXraGmDSbhXhj8tW6JSsm+JBTDbEcA
	 gxPRRH/L7A1rsC5GHxf5qGEIsEz1VM00NpBjIOKzcXSbLn5v4htfUfzMTrCoKGovMc+Gs
	 nLgyYTx0+y4wDMLWE3Hr9LpbXx/zu9Bp6lLURqlpKnklnbasqhcykGXq6XoDT2UkFVqsy
	 OTRqFOZctTcoFfKwMag31UUS38Gjj4Z2RmnlrbT/NA0zk8Nv5Ide8XCPmEYIPqwiFJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="W/2rubty";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.64
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011064.outbound.protection.outlook.com [52.101.57.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E51606A31D;
	Tue, 15 Dec 2026 00:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W/2rubty
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PutDgC3oX5wwBGyJKm6LDlqH056mup9hiCxwbwCTFXU3HjIshIpL3woI8u4diAMeWOxpMbzUQe+JD83e0HBPvCco1d5Ib7DzgnebpKyzOxn321zAMHccUWKsrsN2a5HAJZ9sx3uyQjZwR9ul1U71nSjvis6Nv6Es17LbSzJDazD2u7JkCKTGH6XPfbsRVbhDW0+9Y+QYg/KzF9iTRAnJwnXgTRyfiNNXZMuDz8WzXSDQuoisvKp0I6Ml9dktmAzStYrmFln3o+iWEZdIeX9K2OLDT6VuIJrIE/8g03seId2vF49vAE1DBzHWSfdKDJP+5Halme48WqU1EYOvImd+8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J58NVmvrYOPb7MtQJJjmE/FBQNglBhsoFr097zszbZw=;
 b=Eff7S0p/W7ZhfnRIS9vVXpefRkAOrI7keNEpaYk7J2RZiMAvuTqpxmfqF0iPzgLQHOYSYX8dwTQ1lgoJ1L/Mrtia7/1YC6JCzrnfciuG7P+IYA7iNen/SG5wgJJKhd5NEf1fNo28MwyOYp1QmaqMM+Ix4Xk3gUGVTyBSu4eYun6LYR88LirEdSzGdEyAtUPJi44j4teQ7dtrJ0sDtuhGal7IfYtTDfFKhEisxWT03kev9Orfl5attf41i6DOEg0P2TrHNVVbLVrK2Fy+vZmu6nW4gBCMn7yqcAiXgjFcgP2ZguVDZonVUu76bGjt70StYMetwofbtyEO85kQXAah9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J58NVmvrYOPb7MtQJJjmE/FBQNglBhsoFr097zszbZw=;
 b=W/2rubtyRPPNoh9t8CgCAO9OtcGXBvqtqSZXcbxF4AB8S0svfhPOKU7HStRnTaQpcQWtxDEubonsaJsnN6jHHkkdM8tNSP3tkLposKJxxJrD+JH2Pd2I9eolT/PA8IFCO1ef49v/WgIs4MWJpF9mB03cfK5ewEUhPsXPfg9aH4T+IYvyAHgvsFd+6tIjhsprQGiSiC0rD6wV4QsmV++HYbJduGRto1X9gZmVVGNFJlmdejNsBA7n+T1ghqKM5Yzd+ifuQzy+FSm3W568NRak0f31O+1qEeI4jPDu9DAIvA51yBeeBodLbDVIoEYcnDYx1OU4YsFeCcC1msemNvwKlQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by CH2PR12MB9460.namprd12.prod.outlook.com (2603:10b6:610:27f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 00:07:58 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 00:07:58 +0000
Date: Mon, 14 Dec 2026 18:07:55 -0600
From: Daniel Dadap <ddadap@nvidia.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Ivan Sharavuev <shriwand@gmail.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/1] platform/x86: nvidia-wmi-ec-backlight: Support
 HP OMEN hybrid backlight via CBL1 quirk
Message-ID: <ayCE2-MasvOopBgL@ddadap-lakeline.nvidia.com>
References: <20261214191639.58031-1-shriwand@gmail.com>
 <44f92269-fc38-44d7-91f2-045e72852953@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <44f92269-fc38-44d7-91f2-045e72852953@kernel.org>
X-ClientProxiedBy: BY3PR03CA0010.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::15) To DSVPR12MB664020.namprd12.prod.outlook.com
 (2603:10b6:8:3e5::8)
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB664020:EE_|CH2PR12MB9460:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fe682d3-8726-49d5-cd3d-08df5a3f79de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|6133799003|3023799007|10067099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261102130727099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	hAhZHLaw86uRuKCcCF5dfxJB/ZjHCsP1AMwLbhb0O/ZciJt7uF1f2qaq04DFJDR3v6wpyCsW1esnvKvJ0HVcXRzdSYySmeeQ3jGcMC+9dYDTbDmd1tPeWdC+FSwUV8Cp0JFZsgk7RmM0muXBmnR53hYNTJtVXVsgvwej9qTlX4i6iIEt4BYejYVYQrLoEdy/gLX/NrDK3cPLgFbxt7J3PUftQKiHaCMN7ARDZlcCV8DEUxv9CGqJi4OSuQ/EiS19lXayEDj26ADF3SQjdV6H1yTq9q4Gnkd+ewwnd+SIvEDNhKrQZgb6rOyZtttaf6bsNXR3Xqi5B8CrtpaFKfE8QJvOsv4rWu50LdYYLVYFirrX5k35sE/xIev+UGazuCAR2Dz627P66u7M4jXO9zTW616biLC2ROY8eZC5ojETJll4PUgS7pwP72ipWSgVjqZYgv6SjUL+NbViHcIO2yFCl2SO7qYKBCYJ7iSmOLk5Wbn4uwqMbk3PqLBrHN6SK1dteVsdTi6b7EGNP0T3VGXvceYWTS4RlTcJCzvyu+8CHYU6vHa9S9IrjiMfpwiYXFfZJBtwlEaN6DSKic/VN4QwDGVWz6JWZMmxtsyLY0dYOOPO4+htYRLejz8SK4fOJfiXHQlQlNTT7yINA0Oh/wrbuL85jlmHWCsery4fK6dSHZc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(6133799003)(3023799007)(10067099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102130727099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UJv05tyPH5q0GRxwrP8UhB0ekqVe1CV2fT1HHHcMgM4cy5Ko/NDHzfa9ylL2?=
 =?us-ascii?Q?b0aR0ol2gorspdJvE6wBMO944gtxNAWfS/jptv4C6U5MK9SLN0d80822nvZ2?=
 =?us-ascii?Q?inz5jh/DoiILFHEbSWvE/l4qUneIMH1Ypgfc8wAbYM+XRVoTGo1M6J+DlEJ7?=
 =?us-ascii?Q?1QlSiopZMUt9OSrLecUFTxfLMC0WIN9lGeQHTs9i7gvhDb33zBGiTsebnSe6?=
 =?us-ascii?Q?VzUrNdLdvpsjAgZQd7JMH+MkXKC/lkyl9NCeMSv3xBXAz5hv2aIn+XR+FXFE?=
 =?us-ascii?Q?ndqLuisuwlNYKnA/oQTEK96GYIgm6AJwHY3MifYR1nMf2ttPpIRRs8+zT9d/?=
 =?us-ascii?Q?Kck3jy1OCLh5Plt9VhQ87rZu9uRd1ZzufU8DqU6d8ZqpDuT3afLp3gDVFW/j?=
 =?us-ascii?Q?yo6L59PrCsTOHq7haecupuHX4Kw2ioJlA4d5kmdCz2/SC6JorWrUUBCLVFIm?=
 =?us-ascii?Q?RuF+vv6H/iM8Lzu52W2ALO7ChOBy38dNTaRhW9i1h31WGRyLN01NxSVuGy0M?=
 =?us-ascii?Q?Us31La4DjYEVGrWXr7SmZ3ueB4YqLlTFike1yO2a0/uu3fzIdtAZfNQeyE9W?=
 =?us-ascii?Q?APTJuh55AsBWNUdxX/F+Tcgxa4qiFUFBuMECOHw0gZ/JbR61iQsUretfFMQ/?=
 =?us-ascii?Q?28DeSgxfNtOwgz6Ovwv9ENfdxZtopCxB0CvK8qbnIoVJgY9LKjKRcyitR8J5?=
 =?us-ascii?Q?MT3T2NRzSn7kjDmbD08oa8QWVFKxD4DzXJ13hhMlU3ufy94U8b15NQlTaIuJ?=
 =?us-ascii?Q?W8+lZzzJKtxxQ24phD/e3zoe6i8XfuFlh2IZpa8zKNvHY4BPpjHCd22hqbX2?=
 =?us-ascii?Q?+c0EUDUPQCqCLN8ZAP51Ao2FLsCSfgZGjiM0xLyp2vy1v7OhjzeU4vC2kbBG?=
 =?us-ascii?Q?aYhKv8lmPjr7Bf2iV6AsM4zzi0GgXN55f/9pZ0UZkCBd10DIfWqFwPTBatOH?=
 =?us-ascii?Q?vBPz/T5Af9TxdJs2cYwxTsExpahibEKdcZY5Ez7fr2j5SlQPq9/zY2vjtub3?=
 =?us-ascii?Q?8DEVLLnNz+BM/8z2zG6pygVu7vtQryZDdAPY5ZE8X7Idp1edKum4qXjAZvds?=
 =?us-ascii?Q?gquro1H0ryqNjvuqdzbZ8/S8d1PRnSNmw5zVlDCDwRlvDU6MSa+q7cVSYrep?=
 =?us-ascii?Q?RP3+ar04fdwyOdGK2VODaEOQgnejpUlmF+lAdIqROZ6AEnKX0aVatlcSLKSL?=
 =?us-ascii?Q?uIE7s7iX9SD6+2qPCc+gmG52JX/23P2k3PtqYQM74ZuCuiXD52eCvU4qwHTv?=
 =?us-ascii?Q?i/jF7K5AIClPn83xCsEdeNikNgNPTvSV5Z5qBV9h3o1EGw8YXnvOc1L4/x2w?=
 =?us-ascii?Q?MeDiASXrhxRUKHhn47lq5AsatZdRDNUik0ZBfu1jT3Xdy/byeWrGc3MUqclP?=
 =?us-ascii?Q?l2Jrm/5EcTUWV8dGnrzxghwZ2Ix8oW03T1pBLXd927PhB/V4euchFT9nd9c5?=
 =?us-ascii?Q?8qjgA7o+jaT5yjaXReoR7SlAZdTNEiyaGAUsQpMLC8rSv2VeckG2UIbDcuni?=
 =?us-ascii?Q?4IXza72XlA1L82+qohCaWQR+PAS3xoy9XDXsG9Tmgtvcjx6UJn9gcDkNqFjQ?=
 =?us-ascii?Q?7MQko5qXjAi6pGB3Uq6Gvrk4gSxNtIEWtcd0vo7g8rz8wriK/q06dcF5A/13?=
 =?us-ascii?Q?B6VfBwmKUPjt1nDu+oUCfneQlY/qfXqJ1fK9jq7kAuzHaYBRfGPOUAoyz5V4?=
 =?us-ascii?Q?uHDqPhDpn1X3vRKwFmvkX925yAXGgaoxD+MBEZC+wkdU1R1IDllXyATED5aU?=
 =?us-ascii?Q?T7J8bZIccQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fe682d3-8726-49d5-cd3d-08df5a3f79de
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:07:58.5284
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WXXYrzIXK5Fkho00Y1P/LHrKWgySEEcRRR8QbRwhB7RmLd4kMfroFB2i90l8L0L3ZXishpstyFFXHHCGrU/s1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9460

On Mon, Dec 14, 2026 at 08:25:23PM +0100, Hans de Goede wrote:
> Hi Ivan,
> 
> On 14-Dec-26 20:16, Ivan Sharavuev wrote:
> > Hello,
> > 
> > This RFC proposes a quirk in nvidia-wmi-ec-backlight to address broken
> > backlight control on recent HP gaming laptops (specifically tested on
> > HP OMEN MAX 16-ah0097nr, board 8D41, BIOS VERSION: F.22 ).
> > 
> > Problem summary:
> > On this platform with hybrid graphics (Intel Core Ultra 9 275HX + NVIDIA
> > RTX 5080), acpi_video_get_backlight_type() properly selects
> > acpi_backlight_nvidia_wmi_ec. However, calling WMI brightness SET methods
> > has no visual effect.
> > 
> > Reverse-engineering the DSDT revealed that the OEM AML implementation of
> > the LEDB / WMI method disregards the brightness value provided in the WMI
> > input buffer. Instead, it unconditionally fetches the target brightness
> > percentage from the Intel Graphics OpRegion Mailbox 2 field CBL1 (offset
> > 0x208) before signaling the EC:
> > 
> >     // Simplified AML logic from DSDT:
> >     Local0 = \_SB.PC00.GFX0.CBL1 & 0x7F
> >     \_SB.PC00.EC0.ECPW = ... (derived from Local0)
> > 
> > Because neither i915/xe nor nvidia driver writes to CBL1 when display mux
> > is in hybrid mode, the EC always sees stale or default brightness.
> 
> Right so the problem is that Windows deals with multiple backlight handlers
> by simply calling them all. And likely also in a specific order so that
> the Intel Graphics OpRegion Mailbox 2 field CBL1 gets set before the
> nvidia WMI handler is called even though the Intel GPU is not controlling
> the backlight at all.

So if I am understanding the description of the problem correctly, this is
distinct from our usual "the WMI interface reports the wrong device, which
causes Linux to register the wrong backlight handler" problem addressed by
the current quirks to override handler detection. It sounds to me like what
is happening here is that:

* The backlight driver is /supposed/ to be the EC backlight driver, and the
  WMI/ACPI method is correctly reporting this.
* The implementation of the WMI method has a bug which makes it completely 
  ignore what's getting passed in the WMI method buffer and instead gets
  brightness levels from a mailbox in the Intel OpRegion.

I took a quick peek through the i915 code and didn't see obvious evidence of
of the Intel backlight driver manipulating this mailbox. The approach we had
been talking about, which works around "selection" type bugs, which does not
appear to be what we are dealing with here, would only help in this case if
the Intel backlight driver is updating the mailbox in question. (Maybe it is
doing that indirectly, or through some mechanism I failed to notice when I
skimmed over the relevant code.) So it's possible that the "backlight proxy"
we've been talking about might help, but that depends on facts we have not
established yet, and we might need to enforce an order (native first for set
operations, assuming the Intel iGPU driver updates CBL1 indirectly somehow).
If it happens to work on Windows e.g. because the Windows driver for Intel
iGPUs updates CBL1, but the Linux one doesn't, we'd need to update the Linux
driver accordingly.

Ivan, I assume you had already done an experiment to establish that forcing
the backlight handler to "native" doesn't work around this issue? If it is
enough to just force "native", maybe the CBL1 issue is a red herring, and
this is just an ordinary "detect" bug.

> 
> I've been discussing a generic solution for all these bugs with Daniel
> by copying what Windows does and just calling all backlight handlers
> (but only on these laptops to avoid causing unexpected side effects
> elsewhere).
> 
> See:
> 
> https://lore.kernel.org/platform-driver-x86/352e7d7f-637f-48c0-8764-260d9da0c788@kernel.org/
> https://lore.kernel.org/all/b8b4fc94-6aae-4558-a4bb-13c26cae186f@oss.qualcomm.com/
> 
> I'm sorry but your current approach is just too hacky for my taste and
> we really ought to fix this in a generic way as is clearly shown
> by getting 2 fixes for bugs surrounding this in a short period.
> 

I agree that this approach is quite hacky. If we can solidly establish some
more supporting facts that strongly indicate that this sort of cross-reach
approach is truly needed, I have some ideas about how we could clean things
up a little bit, but I don't know if we'd be able to fully de-smell it.

> Please coordinate with Daniel to see what you can do to help with
> implementing the solution which I outlined in the second email
> linked above.
> 
> Regards,
> 
> Hans
> 
> 
> 
> 
> 
> 
> > 
> > The DSDT method handling WMI Brightness (under WMNB / LEDB) shows:
> > 
> >     Method (LEDB, 2, Serialized)
> >     {
> >         // Arg0 = mode (1 = SET), Arg1 = brightness level from WMI buffer
> >         // Notice that Arg1 is completely ignored here!
> >         If ((Arg0 == One))
> >         {
> >             Local0 = (\_SB.PC00.GFX0.CBL1 & 0x7F)
> >             If ((Local0 == Zero))
> >             {
> >                 \_SB.PC00.EC0.ECPW = 0x02   // Backlight completely off
> >             }
> >             Else
> >             {
> >                 // Scales CBL1 directly to PWM duty cycle
> >                 \_SB.PC00.EC0.ECPW = (((Local0 * 0xFA) / 0x64) + 0x05)
> >             }
> >         }
> >     }
> > 
> > Hardware behavior matrix across BIOS GPU switches:
> > - Hybrid (MSHybrid):
> >     acpi_video selects nvidia-wmi-ec-backlight.
> >     intel_backlight and nvidia_0 are exposed by DRM/NVIDIA drivers but have
> >     no physical connection to the panel PWM.
> >     Only writes to CBL1 + WMI SET actually alter the display brightness.
> > - Discrete (dGPU-only):
> >     Display mux wires panel directly to RTX 5080.
> >     acpi_video falls back to native; nvidia_0 works out-of-the-box.
> >     WMI EC quirk does not bind (no Intel GPU at 00:02.0 or not selected).
> > - UMA (iGPU-only):
> >     Display mux wires panel to Intel Arc GPU.
> >     intel_backlight works out-of-the-box; WMI EC driver does not bind.
> > 
> > Why nvidia-wmi-ec-backlight?
> > We considered three architectures:
> > 1. A vendor-specific driver in drivers/platform/x86/hp/ coupled with
> >    video_detect quirks. However, in Discrete mode native nvidia_0 works,
> >    and in UMA mode native intel_backlight works. Unconditional video_detect
> >    quirks break discrete mode.
> > 2. An i915/xe OpRegion helper export. This feels like cross-subsystem
> >    overkill for what is fundamentally an OEM firmware bug.
> > 3. Adding a targeted ~125-line quirk to nvidia-wmi-ec-backlight.c guarded by DMI
> >    (HP / 8D41) and ASLS validation.
> > 
> > This patch implements option 3. Tested behaviors:
> > - Brightness levels 0 to 100 tested (0 blanks backlight cleanly, 1-100 scale).
> > - 3 consecutive s2idle suspend/resume cycles verified without brightness spike.
> > - Verified in UMA, Discrete, and Hybrid BIOS graphics modes.
> > - checkpatch.pl --strict passes with 0 errors and 0 warnings.
> > 
> > Questions for maintainers:
> > 1. Is nvidia-wmi-ec-backlight.c considered an acceptable place for an
> >    Intel OpRegion quirk, given that this driver is already the one selected
> >    by acpi/video_detect for this specific hardware configuration?
> > 2. Should the OpRegion mapping logic be abstracted into a helper if other
> >    OEMs (e.g. newer Victus or Lenovo Legion models) exhibit the same AML pattern?
> > 
> > Looking forward to your feedback.
> > 
> > Ivan Sharavuev (1):
> >   platform/x86: nvidia-wmi-ec-backlight: Add Intel OpRegion CBL1 quirk
> >     for HP OMEN MAX 16
> > 
> >  .../platform/x86/nvidia-wmi-ec-backlight.c    | 161 ++++++++++++++++--
> >  1 file changed, 143 insertions(+), 18 deletions(-)
> > 
> 
