Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689815;
	b=YrzzbvCfpSW7fWszt10DzrYgD/5JAFbLs5pRi3lveKjbBHSqn9oQPOb+NY+FEfaqSSJH
	 lbd42YGnTJcJEisLz2x2Uh8zqqKjk6/S5K6iedEGLeY2EEFwswrNUXgcVV+OYij6gBsb8
	 MRC5A2dPt0BbtKtqcJ1iN0dIH0PrKefejhedaPFZoW6G/1/uO54ERO1yB8lBuzFGKcZDc
	 t96Vt87WrfN+x6Qi7OWwLOev9IcOAmc46J4+E3mc8D3+MTCIuJeZxD5O87+B3cX9ULaA8
	 8ovIy7w9uUwS2e8zGo+H+b3YIxbo8s3qGCnO64He7fBVGOUC1sbrPS6Tg8kOqzr7QfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689815;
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
	bh=kyxX1yzBDfp1isCH0MST3wQ7F4vgioXWxkBmxBBOTaE=;
	b=eN8PlurS5bknk94eUcsx3kzx5Enc61xk56nrz9c1F4V278yJxm5HJboyaQHCuW9e4HJn
	 RM3i52VD2OEjXU7jMFlFlItOxrN+3QtRFb6TiydW5TBN6bGNGazHiKCz0N6YQTmYcLijk
	 BWnMxjfCOIrL715rkcgwo4+pDFWHmyAcMyRKKKFeBRoNEkGyCQEuu/Wuj5j3gejf33qD6
	 c6/+/GFriAyqa7pSNnuYLfoystCF0dzA4u/dMA/DDEy87oaP4ewagKY6I8ydsFK28eP0S
	 hahX0iosZDaYnvxJ3MEX4NxlsPILx6hgIsFyNv1mfBGcYa8aQDMcKR9wvEKXGJqPfGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=evAbnb+F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.11
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010011.outbound.protection.outlook.com [52.101.85.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128DC606A31D;
	Tue,  8 Dec 2026 00:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=evAbnb+F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aQPLO2AcWoBWLgWx9G6QrUts2dbwVykQkefs1Z6zxscjJUaYc+ncjBgqApGBvu6fi8I/llurmuYWwnuqMKU/QB13jk9dDhoiqBnuy6rYVk2knAJj0Si6G7NuLAEWJkZK8DxWIIsE3AprDK/mfs8S+RCUJ0RpMq9Qwr0w5wim2lekhyv8bnaGwPEcGb4PVKdwpzED6iVAIA/CZU0lYZBQ2XEYaADaSx8M2RtxOQ14Ht2IeyivrXKAdR4cLK5c+0I+lNOnEU8zDYqhk2h524q2ETaFM4gE1AePdF3bOzDuTsh9DpHBkPEHSVISLwF91Oq+71BKBbVUsMbq0t/6IFGjXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kyxX1yzBDfp1isCH0MST3wQ7F4vgioXWxkBmxBBOTaE=;
 b=RizOR+qHixn8Iw5LGGVumRAFYQQ6b1+Ffeuymm+C2Gf0bl6DaF4jj9Xqqn70LyJkXN5iaMoRYAUwhI4w7pLnwGWf12Ukv8vUxT5fKFEuFMQr3D/i7BRJvjq9Us/bVYs7RN846ugwcNcTjJcYFbwYRTt8ZM4bBPaauwEkH1vu/AfbSFqQWLYC2OtNNya9Mf8SOuwmvTceKuXzE7ib2ViAmZDkLD+vsKtt8h+i+NoFTvtUUmaFfWI9Xj/AMKgEIt9XxF93WfVTBrySPWPBSpjxFSXfkdILCU39480EeZbofJkD4+1Vzala217aPw/Jm/+E6nBRkJJSN2Ao74cTb5ts3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kyxX1yzBDfp1isCH0MST3wQ7F4vgioXWxkBmxBBOTaE=;
 b=evAbnb+F/mvKc1gn3ADaVymXxJ4y9UPFyOyF93JPJkgVMAP4nfx271bHhKjCTD7WI2dcpz26rB9756xfmh3yJrqAhwGKeQS5++bKp/wZy91RtchOqr09irD/9j28xsTUniFE4oAndkpP2WZXMQwjm/AlGdNcd2b22YoubchWk2H4Kpk0ZO8TWfhZPG8L5GtRvCOCtzwAzYJoDnN/J7rgGfm3KW4V2PlKPp5CP5zDboabJP3ZceGToPwyLvlgRHzhLNiC5SNNkrBbDbVIeF9ppxQUovnKB3eANOqRvUKP/OSamh4p4Rtq9ROW595yw662+gDddmt2EsUQ3ZXyWXGS+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH7PR12MB6561.namprd12.prod.outlook.com (2603:10b6:510:213::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:30:08 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:30:08 +0000
From: David Cemin <dcemin@nvidia.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>
Cc: Marco Giunta <marco_giunta@outlook.it>,
	Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Jackie Dong <xy-jackie@139.com>,
	Rong Zhang <i@rong.moe>,
	Ciro Pedrini <ciro.pedrini@gmail.com>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/4] platform: lenovo: add WMI Fn keys driver and use it from ideapad-laptop
Date: Mon,  7 Dec 2026 16:29:59 -0800
Message-ID: <20261208003003.1217332-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c088c1aa-d915-ed18-655c-31d0ac3aeee7@linux.intel.com>
References: <20261130043245.758932-1-dcemin@nvidia.com> <20261203000251.1006053-1-dcemin@nvidia.com> <20261203000251.1006053-3-dcemin@nvidia.com> <c088c1aa-d915-ed18-655c-31d0ac3aeee7@linux.intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0106.namprd05.prod.outlook.com
 (2603:10b6:a03:e0::25) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 2c358422-0ea4-402e-4ebc-08df54c26954
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	JwFDsoxX9VQGDTCK3ffd1qX2/wN9LMHU1U+aM/mH/jroAvEDyTIyX1j2u/3bPCw53N+McZM26Q0TtxITvcbSdfaZJRuGfmlTt2vlJWqw6mZ5lubXjEDLq6YaBTAPpfnKDA7jvMwtSbVMiYG5l2yzDdTDfUuBMxzQi/bS5y5QA1EuN1La1oZigTwG764kDUVeb8tdnV/tZQBP4xKOcRUfYFbVbCIlRYn0UEa2RekFOdJDVB1wesrSEQ3QbWXoYWcoyeERxrcv21NE1V7SAXVb0C4ydSPF7/8OR40tHWoGLEFvF0Wj1yEj7JKLb4xghUYP3l8ozZ1JHldJ1P0WwKZSDufn3zZODfSkV1wvRcGr1u4QgpBjTkmze02vHHcNy7xLlgIb0ZVho2HcGAfqZ5spcrF6qnmnkiGPW9OHqEFPvMvcjGKx51f7yQQRDqFf3PXrQ0dQ+5Fzu9OBTRkj5wutpIcckAn2ptN8xRFaOGi7v1kqpME1wWrC9D/g11aw2Achk8Dhg2W5bPw58aL5W2mWoo3FH4uawJMvbSXZR+8L++apsm40HeLnxiRFc14Pl8LZPFgJESUhvHpSu3KMnpGf4oeY0iVG9dWDpT9EtLJSOwIA5rFkPx+yiZLPgV9e5k2Aad6sSFdZRofObe3l8pBZL92ZQzejMjWeaA7e0mcchtA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EuEBJxSVGjUq7FS97M3w/xKm9/yLZqf566AuikCDJVvUscwDdxP9PAw0wzZQ?=
 =?us-ascii?Q?TXuas+QTRg0R2JMA7G99gG0DPwfgw3I45y+0W27PDUCnvKE7j9qsnZ0jQBrr?=
 =?us-ascii?Q?q3TBU6Fw/kcKRrcbRQ/cc3633cXKHYpgRBII4O3ad3uo1o2I1Og9xRc4ThNI?=
 =?us-ascii?Q?FZEVxrJA/Z6m37U/FdUhNTg4t7yUE3nXs2XruhA4Mor7wfhBm1iRUbqG09dw?=
 =?us-ascii?Q?ld/OSeQGxc797Ou1zH3ugxp5LR18ycJepB1rA6sYB6XAwS4Ln+QplYkBjCzw?=
 =?us-ascii?Q?IHFOflSmbH7+BL/C1e5kX+8fdW75+f07F3vdZQnbHVWB5Bcpj0D38LxJwuuA?=
 =?us-ascii?Q?A/g9fVK2MiFFx/HFpKhJTYNcbsOGruiVlfhT5kXXNXZMWA25QxJWHIElSDi9?=
 =?us-ascii?Q?XEEczyuMCBTMWBC0ihNG9o5asn5whUEAw2sQzQkXVsf9aB9Lo8ItDcUScDTN?=
 =?us-ascii?Q?InQADTZtCQ1KGjxh5MPSrPbAqH3HhY/TT2qB5Y6HoXPxwK6ooAwXks1YsKyF?=
 =?us-ascii?Q?u7bHhjJuw18TRnNwjraRrbpfax5ejmVr20gGgtQTVDNvZjDIBRIpYgJRE3Cw?=
 =?us-ascii?Q?KesbAuMPLcGDrGYe0LJH+wrtUjSFlcMwMcdddtCVv3BKqssFYWnFVCC8woGn?=
 =?us-ascii?Q?O4W9dOJABkVOMAgaiGnkyMG7HU9JxfFGYXDp2EBYkioOKNSOIi9ZZ7m3FyK4?=
 =?us-ascii?Q?Rr4QPR/hpJKLvG6RlXD66fKke5OPFqLT+fGm0bFbQtnLEgPAGJL6b6Dl5M0E?=
 =?us-ascii?Q?ua94i0M/CBi0gAtBsbRS5r/fuzr1+blYi6Z08XnJuGy3rDHPrZ8aWBkU3zkK?=
 =?us-ascii?Q?/nOCt00gGHudToTRM6fIWfr7F+nEu5Cq7PyVPOQ7RlrFlhZ0jkdc21RYHaHy?=
 =?us-ascii?Q?phZCVcP47EjYB+wcsZTTUJy/YueU0rdr7UI74Oz98zIu0WNZAaVaD5ohSWnK?=
 =?us-ascii?Q?rxtpFVL1zMsg6iBDKWylbKiSYL8uD62fK0e6XRdIFYceYFLU42FBXagRny2k?=
 =?us-ascii?Q?92Ew0v/0O2SwGvtTB9+h8sI79I+OHsusf+tJqnpD81md2bnkXwoyi0YRCdPF?=
 =?us-ascii?Q?Uz+CUYSC4YvpKPEeXKyiuPMNxQDtYPCUmPMym0zPxw/2ewbZFyBx+FqQn1iu?=
 =?us-ascii?Q?MWUIU01Tla6O6M02h5M6lWO5h6FaNejREcRZUMwu4QN8tAQzekwiLTs3LzV3?=
 =?us-ascii?Q?wH72/TroCgtt/4nhC/Ve0HnRyBHCImzhveCWPmktxSI7KV39N91zFuzFk5gx?=
 =?us-ascii?Q?prd9MWENSPBpQ6UDCxcYuWWf0Y/VfYGhFGuJbEqgVs8M4AVHfNRXsP6GX5pP?=
 =?us-ascii?Q?+2xQDX86Gvw8wd/ThBQH73fPB/JxzbgejJ+u7ksKMBN7Pj3082LIUzkMX+Z0?=
 =?us-ascii?Q?VHy74BKX6o4bUDzpzSXMuZL32gAH3TbG87acfqDPXna9MLt+vSZ1pJwqwWbT?=
 =?us-ascii?Q?rThVUkKlwWNXss6gU3oet3957kZfrVCJAV+7S//QiyLoRaOpgDA2t247HGa3?=
 =?us-ascii?Q?Ymcydicp3PB0KSAaDreUtOTlTS90NUA8HQSmgbgmkH/3jYhG/KEbxpsJ0MPz?=
 =?us-ascii?Q?pQIcaikw+VC7mIxjg6KOgCGd8trnsrAv4Uvg6qx2n/ZUIqK36nAF3tQ5LNKS?=
 =?us-ascii?Q?JnE06yFFNk5MOkA/uehRh3OjLRKj6B+/EcqqcVdV/350nmMlrGJYJ4nUWPoL?=
 =?us-ascii?Q?Q8U3Soz2/ZZK7axw9FMvAU/HsmHUU8lGOnb6/sfqEcBUX2Le2p7YDU1etbgi?=
 =?us-ascii?Q?j5GSfUbfug=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c358422-0ea4-402e-4ebc-08df54c26954
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:30:08.0779
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KaqCGf0vItpRAaL7IfT+VT1Z9ia9nzStPuUAbNEjHH0ZlLe5r0qtXWXExj0ty2I2gGRrZPATupYvnDo0CQsMTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6561

Hi Ilpo,

On Fri, 4 Dec 2026, Ilpo Jarvinen wrote:
> Please check if sashiko's race report has some validity on it or not.

I checked it, and the report is valid.

ideapad_wmi_notify() ran the whole handler under ideapad_shared_mutex.
In v5 that serialization is gone. The WMI core calls the notify
callback with notify_lock held for read, blocking_notifier_call_chain()
takes its rwsem for read, and kacpi_notify_wq is a per CPU workqueue,
so a second event can start while the first one sleeps in an ACPI
evaluation. Two events close together could then interleave the Fn
lock get, set and notify sequence in ideapad-laptop, and the update of
fn_lock.last_brightness.

I have no reproduction: it needs two Fn key events within the time of
one ACPI evaluation. It is still a locking regression against the old
code, and the fix is small. v6 serializes lwmi_fn_keys_notify() with a
mutex in the new driver, shared by the three event GUIDs as before and
held across the notifier chain and the key report.

The second remark in the report is also right:
devm_input_allocate_device() already sets the parent, so v6 drops that
assignment.

Thanks,
David
