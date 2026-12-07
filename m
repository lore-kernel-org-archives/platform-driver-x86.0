Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682080;
	b=xzybsQxdacP3ELpBKyAa1zemJnLrfKcd+84manB4CyeiwRYM4A7hIm8XhlFfGXaUbYoz
	 rUV/PoBgXXDBkdItbUHwljaWkFW74plmO8K1ji3lCLwEgbB7j5U7rzTC2y/tAo+q6b1mA
	 QiKpod3UWypNVzhdoe667tf0b1Fcc95cNWXEIpzEdMsoCQ7sePjUAVmwDBkmkJ2IucZnh
	 pLMH0i7lJ+5AxHFeyTmbyNe0ICmgkpCT2aovDb5/YOvvOZCS4/tvWMlO747H71fBEfz8W
	 RwJQvtf7OGV9CoHw5qus0VOX4mI67VWtesBOMvbRMnbbEXfBO2pE+JxnN1kfjDRy7gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682080;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=R4ThGrFFlH8MgZoLP1XNi/3x26UoUIdP+RcX/xsiZKU=;
	b=Qtdt7qUeCYlonTDjtfQPWz8j4CV84SpA2aHaJrB1B9fFHPX9cu8aNRvCwLpatpqgieJt
	 84aGXGfrc6btxMFIZr9UH0brV9nDIYaVOllhFStz7VuOA958K8VZqlBWYe2oBa0mhl3J1
	 i1fDXzRaL1kIFKmWn4XJjrhfbsZ5SYXoTCClUqBbQ2FMlgtHD8OvA8UzAUnvGhedqDFZm
	 xM58ud8wZZB/axhSD0UjviYt0Wjuj/zQfw+ApQZOJwFjynDFhzzT68ZRE4/H1bKZcNTiY
	 ZStBOkpn9x3LIflALyNQs1yDXjx5Gpdu6lb5z7mjPmr7PTkjZWmoh5e3GS5CnUuA3DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YSXzvpy2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010060.outbound.protection.outlook.com [52.101.56.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12B5606A68A;
	Mon,  7 Dec 2026 22:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12B5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YSXzvpy2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pZrsu+ypoDp/NSN8/t8f2N2mzIIqInoyXusmO7x6+lyYEbQvA7O8+f4gmWPo2Z5ENCjwHMEDhcDozpSswTJJmej92P/ORiKtSakq3bVg3g8lV7vs4hgQ6hMxq35QrTt4SLCI6Ro0XRXUTyGCRPPW+BV625hgmMxiS715jBjHofD/lTF24JVaHaw+fIyFo2tstyyhXx7Zzq7OUsEyVxGIEJMRF2k4qOFpwMOYTuDJJStJUkIn33Z+ansbPdeMjmO8UkQ69iYAg6CQO1XolwbNRzx98aOS9gwvBEyrjuY6NMafZNOfAIq9zuz6Y96qDQfymFYoUw7z+Am2KtCuZH2++w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R4ThGrFFlH8MgZoLP1XNi/3x26UoUIdP+RcX/xsiZKU=;
 b=pz/o7kVgwM4ixDuw3BxGoZSV5QB1k6kA7kfLMP5upHl7NbnvnhcgjkvAZF6uKgx/L0eoXvXoVr8avaCAGsz4lt9JiZV098KZWItjc4FNeY+CAKaHls5BhVUgzqhq1HZKHc1cRxw+ziUaXZ/0tpvCywIEG3A8Kj9mc+JTlfmd9Vqql9mDM7vNqhtYYa5i2FIRnV+oSHlj+DHcOjazZUvgZknixvu6PuV3Km4uvvT9bkoR4AQISDaY5J8pckZ9v0X6lrVQ9Pwk7SvdrnJ7Bt7X17ic2S+QXVZILs4gkSyp2Po2Y1tCZgU4ESNuZdq02erGqUuJ153gy8MCjSSsvunegA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R4ThGrFFlH8MgZoLP1XNi/3x26UoUIdP+RcX/xsiZKU=;
 b=YSXzvpy2ZQsO6zggD0AIcEBZbpLL2MopwaQGcqrBadzeG9jS160wB4aeV7Y+8deb/yAhWCVO0DGss/9qfSoNEzL2fed6qcstzsE2Pl1JefyTvo/OyfbWxwWlnJZwQXbkLaxqztGntRxyLc6jhxEjmPGm3Lfw41ZWHQO3mLs82xk/eGR0xij85zfM66lyfC4yPRX8vVFzhpXq4A4XGLbWwCkNvhUM5eowweDfriXsnmB5HZR6xUHUYW+FlGskIH0SfvEBt165fGSf2nmC3zjEJCAuR6IrOLsRsR8Od7DTgmMzatb8nA/rEQvbg8hg0S5ngUN58kabYeX9+luTfQ2yQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by CY8PR12MB8243.namprd12.prod.outlook.com (2603:10b6:930:78::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:15 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:14 +0000
From: Brian Mak <bmak@nvidia.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	Kurt Borja <kuurtb@gmail.com>,
	Stuart Hayes <stuart.w.hayes@gmail.com>,
	Matthew Garrett <mjg59@srcf.ucam.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lyndon Sanche <lsanche@lyndeno.ca>,
	Armin Wolf <W_Armin@gmx.de>,
	Prasanth Ksr <prasanth.ksr@dell.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	platform-driver-x86@vger.kernel.org,
	Dell.Client.Kernel@dell.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <bmak@nvidia.com>
Subject: [PATCH v3 3/9] platform: dell: Move out of x86 directory
Date: Mon,  7 Dec 2026 14:19:43 -0800
Message-ID: <20261207221954.74225-4-bmak@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207221954.74225-1-bmak@nvidia.com>
References: <20261207221954.74225-1-bmak@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY5PR03CA0027.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::37) To MN0PR12MB5786.namprd12.prod.outlook.com
 (2603:10b6:208:375::13)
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
X-MS-TrafficTypeDiagnostic: MN0PR12MB5786:EE_|CY8PR12MB8243:EE_
X-MS-Office365-Filtering-Correlation-Id: f598d80e-1009-4ad4-55bd-08df54b0677f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	GrW7A8jmdZfm/NM3ZLU6gt1OUlAj2YuJUO87vlFjJUqDwOMAW8GNbVymIzCi0Zlloi7//Q1tvCgzcNmq1icJWQZOurrfkOxNtO40BKrALsrExjAM1qwwBXeO8VylYElAv2hPzZ8b8a6EB4m9nqAFtD0AID/YY+RlnqtxEA8pZadskY//lDJ5V255e3eOP2WyTjNY51+ASJ8pCTyneW9GfQTytEw1cY9pEJ7UiyADVTtN5FRPDVF+eEAdry0rMrNUHadJPZEGP+yJCQKYbCHNlgRM9XTTzCA3x+43MCih2VTjywC9YZn93fmFyGAtbjFUUWGFcqc3c0LW+ybo/cSel3yPskAYpCbcjHSgJQKu8GW3fQg11Ca3LUBrk8eCKoaTABjCT1Db77XineODAwO2nS4wn8nnOcfPlPdboI8OhuVNI5quXJczFWBSydqIFAnyThcDiDj3UivQ3HV1Ln3+rzhozDYc1Ug5Xf7tnEx5aRCnNLOE+8y9ANYiCauCIKbrwrNv0RjLJldimZbAIfKA6fOL5yKOJPESNFB7hnHNQHmjZq3oa+1wYK3AOLKgdoXjayci/cni9Xb3xnuKvk/j6ydg/7iDs19v5/it5bxdPmaZ+Sy2rkmjeP1kyn6IxZpEx8HETtTeGfXEQIjaOfcWvpYl4AHur+TZ/qH/ltHtSvY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZjlxZmJHamR3RndUTkZDS211ZFhyWkRpOTdYdE5rRHFHaVE2U0hNYmFUb1lX?=
 =?utf-8?B?VC9OVk9aci96UzV5dVRrc2RqVmVjYkY1NGhTa3NaTUxlcmZHWE1VTzZvRjJL?=
 =?utf-8?B?TU9LUTBuWjRaK045bXZSYnRhSUxtMERXUDZVK01zVTVpSzBPb0Z2RWtwWXRk?=
 =?utf-8?B?YXA0bVNmRWNxcXEzL2NYRWJlTk00ZzJwakNTcTQ0ZCtlUWVsL0lmT3U3cFR6?=
 =?utf-8?B?RGVScFQxRTlCblFaUzNiZ3FuVlFRQnV2cDRXOGdCNk5MUSt5Y3lXL3g3NTZz?=
 =?utf-8?B?a2laRXk0S21FY3djYmMxMllXWjc3VFY5QmtjLzkvUHhEY0xsV0dLTG1KZitn?=
 =?utf-8?B?Zkt2ZTNDN0hYYTVDcEZwYTRnTGR0UzVKZHp4QmtXTDZuRTVJWVpJNlpEOWxr?=
 =?utf-8?B?NmdEMUZXbW9GYXBCNUI3blJQOUlPbzd1N0hBOXExcE1TdCt4Q2syYU5DQjRY?=
 =?utf-8?B?NVJtTmxFdytWTmRLOGo0N0NjcGhsRloyMmE5N2ZFckFGMDRDNFoyeXd5bzAw?=
 =?utf-8?B?cUQzN0lwZkdrYnhDMml4ZGl4eVpuc1V2WkgzTTk1N3Nwc3NRd1pHQU1HRVRH?=
 =?utf-8?B?eWZOOUZFRytPc1JBYUhEV1FzcXpYakRTcitSVytHVHovajcwOEtZQzdOQlVk?=
 =?utf-8?B?bFpYTDZYM3JSTkhuU2VneHV0Zmp2SWxnSW96clBTaFFUVmkxNy8rNlZoTnFk?=
 =?utf-8?B?Y0N0MGM2QWtaaUhVUFB3aU9sbzlJTy9YVm5TUDBYd3R5NmxmZ3Y4TlJkN2Fh?=
 =?utf-8?B?ak9TWms3TkJvNlB0V3V4d2FDb2VBVDF1ZVN2STRQWEh6dFloSWZRakRUbjNI?=
 =?utf-8?B?M1kvc0xhNnlkMGl6Si8zS01Wd3BmdDIvMEtEU2lGSjdKdFNRMy9xdXVTU2Rr?=
 =?utf-8?B?aThweHJrVEQ0MEhPcWV6SFUzZzRoZ0hGMmhzNnFRU2tNTVd4SzVZdi8rZGdU?=
 =?utf-8?B?NGs3YldVc2pLTXV0cHhsSVpoS1JaL2lGTVN4ZDBMWWN4eFY1MFlGSllzSDJ2?=
 =?utf-8?B?UnBaS1B5c0tqMllhVzZCb1pNNnozeUYvWDlUQmo3blRWM255cDdKeVc2M0R3?=
 =?utf-8?B?cW1vTEprNFRDb2ZldDlNSEF5d2hiWDFycWFDL1N3V3I4dDJlWDlZbkxiNlph?=
 =?utf-8?B?dTNLaXlnRkt6TE9CbFB1d0RPU2tLZkprV2YxSDk0Vng0Q3MxNWJkdzl6cUJ6?=
 =?utf-8?B?d3lHRjcxQ2dtUnQ5YXJxRkZ0T0szQ3JTRUJ1MVBvWnhQeTFzQlhXM090NTI4?=
 =?utf-8?B?UkViTzRKUzRjM1lDNWhvaUVXSWRKZ0x0cENWS0pWNXZxMUFldENYd0FRMnh1?=
 =?utf-8?B?V1VNdHl0OURyRnhwSW1MVE5xelJxa1JWQ2ZORDMyNGx0bkd6TzRaOFZ3d2o0?=
 =?utf-8?B?Q2I0TlBhd0Z3UkpxcTJVZnBoQU1zSDZHOFVDK0Z5Q1VwaXdKRzYvMk9NTUtv?=
 =?utf-8?B?d3JWdVZneXRnWDQ2RkVYbyt0NUtvRlg5VzYxcFdwVHVWanorZk40WEFmblVY?=
 =?utf-8?B?Y04vYThQaTZ1TlNqM3ZqRlJFSUpSOW4wTTJzUjY2RGZ0Ni96NFZrWm5lbEZT?=
 =?utf-8?B?bnRueWRRL3FKbnpoYjBjYnlMN1Vnb29oam1La3VlUDcxMWI3dHMvSEM3aEZ2?=
 =?utf-8?B?dDlZVHdOSVdtTXRuT0NrVlR5T3U0WVIwSTc3VW44N2Y4MzYxMGtPQlRMSC9r?=
 =?utf-8?B?S0hQdzRxcm51c2Q5R1pvVjZvQ0VmOVV1Qlg0dWtqUklWUHV1NVp3SWF1MjFj?=
 =?utf-8?B?SWFjcHB4SUhiL21OUTBYL0s3dEhpMW03d0lPbDRnckJQRmthbnR5Tmh1SFA2?=
 =?utf-8?B?UGVjRlJkSU1hakdrcEhMbDE1UlNMbFNQaGtLRWtoTkhtMTlhK0NPVHgrYW9x?=
 =?utf-8?B?WlNwTUZSNmJmWUNFc2FwWnFMRkFXc3JPc0ltZ3cyb0NGcjJIUnhpQUVqU3h5?=
 =?utf-8?B?WVlPRlk2WXhBd2xhNUgrNFpiemNYTnFzbHdiWUMrZkQxdWFGVktldTVObXdD?=
 =?utf-8?B?bk1QOUtzT21kclRKdXlobDVqR3ljUTJQUnphbHprcUlUT2ZmUXVJRXNtOU5Y?=
 =?utf-8?B?bDZXWGU0a0gwNS9YQnA0UWRiL1d2Nktxek1mTkh6T0R1eFBnQWZITjdDaVRU?=
 =?utf-8?B?Qy9zZUhNdFBCcWxCcDZ4QUhlN2lnMHJKc3BSTkJxelJPUFYrTHQ1cVduRmhI?=
 =?utf-8?B?djVtbE1KU29NOHhLTlV4MmM1OXlTUm9RWFYyMnZpM1I1dnJIK3pyY0Q2TGhz?=
 =?utf-8?B?akQxb0RGOGpHV2FucWQ4QmQ3QkxuenZORnB0d1p0SVhURGhzVXZaeGp0REF4?=
 =?utf-8?Q?bP0HLO6hUU5UZ742Uu?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f598d80e-1009-4ad4-55bd-08df54b0677f
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:13.9490
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ceUYNZ5F3AEc9UwU/f2v44STxuh1Tzv043Oz3LZrLhapHU28AwNBJks1uLW6/pGC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8243

With the introduction of the Dell XPS 16 Creator Edition, Dell platform
drivers are no longer just applicable to x86, but also ARM64. Move Dell
platform drivers out of the x86 directory, so they can be reused for
ARM64.

Rename CONFIG_X86_PLATFORM_DRIVERS_DELL to CONFIG_DELL_PLATFORMS, and
add a transitional config.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 .../admin-guide/laptops/alienware-wmi.rst     |  4 +--
 MAINTAINERS                                   | 30 +++++++++----------
 drivers/platform/Kconfig                      |  2 ++
 drivers/platform/Makefile                     |  1 +
 drivers/platform/{x86 => }/dell/Kconfig       | 18 +++++++----
 drivers/platform/{x86 => }/dell/Makefile      |  4 +--
 .../{x86 => }/dell/alienware-wmi-base.c       |  0
 .../{x86 => }/dell/alienware-wmi-legacy.c     |  0
 .../{x86 => }/dell/alienware-wmi-wmax.c       |  0
 .../platform/{x86 => }/dell/alienware-wmi.h   |  0
 drivers/platform/{x86 => }/dell/dcdbas.c      |  0
 drivers/platform/{x86 => }/dell/dcdbas.h      |  0
 .../{x86 => }/dell/dell-dw5826e-reset.c       |  0
 drivers/platform/{x86 => }/dell/dell-laptop.c |  0
 .../platform/{x86 => }/dell/dell-lis3lv02d.c  |  0
 drivers/platform/{x86 => }/dell/dell-pc.c     |  0
 drivers/platform/{x86 => }/dell/dell-rbtn.c   |  0
 drivers/platform/{x86 => }/dell/dell-rbtn.h   |  0
 .../{x86 => }/dell/dell-smbios-base.c         |  0
 .../platform/{x86 => }/dell/dell-smbios-smm.c |  0
 .../platform/{x86 => }/dell/dell-smbios-wmi.c |  0
 drivers/platform/{x86 => }/dell/dell-smbios.h |  0
 .../{x86 => }/dell/dell-smo8800-ids.h         |  0
 .../platform/{x86 => }/dell/dell-smo8800.c    |  0
 .../{x86 => }/dell/dell-uart-backlight.c      |  2 +-
 .../platform/{x86 => }/dell/dell-wmi-aio.c    |  0
 .../platform/{x86 => }/dell/dell-wmi-base.c   |  0
 .../platform/{x86 => }/dell/dell-wmi-ddv.c    |  0
 .../{x86 => }/dell/dell-wmi-descriptor.c      |  0
 .../{x86 => }/dell/dell-wmi-descriptor.h      |  0
 .../platform/{x86 => }/dell/dell-wmi-led.c    |  0
 .../{x86 => }/dell/dell-wmi-privacy.c         |  0
 .../{x86 => }/dell/dell-wmi-privacy.h         |  0
 .../{x86 => }/dell/dell-wmi-sysman/Makefile   |  0
 .../dell/dell-wmi-sysman/biosattr-interface.c |  0
 .../dell/dell-wmi-sysman/dell-wmi-sysman.h    |  0
 .../dell/dell-wmi-sysman/enum-attributes.c    |  0
 .../dell/dell-wmi-sysman/int-attributes.c     |  0
 .../dell/dell-wmi-sysman/passobj-attributes.c |  0
 .../dell-wmi-sysman/passwordattr-interface.c  |  0
 .../dell/dell-wmi-sysman/string-attributes.c  |  0
 .../{x86 => }/dell/dell-wmi-sysman/sysman.c   |  0
 drivers/platform/{x86 => }/dell/dell_rbu.c    |  0
 drivers/platform/x86/Kconfig                  |  2 --
 drivers/platform/x86/Makefile                 |  3 --
 .../x86/dell-uart-backlight-emulator/README   |  4 +--
 46 files changed, 37 insertions(+), 33 deletions(-)
 rename drivers/platform/{x86 => }/dell/Kconfig (96%)
 rename drivers/platform/{x86 => }/dell/Makefile (93%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi-base.c (100%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi-legacy.c (100%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi-wmax.c (100%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi.h (100%)
 rename drivers/platform/{x86 => }/dell/dcdbas.c (100%)
 rename drivers/platform/{x86 => }/dell/dcdbas.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-dw5826e-reset.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-laptop.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-lis3lv02d.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-pc.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-rbtn.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-rbtn.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-smbios-base.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-smbios-smm.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-smbios-wmi.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-smbios.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-smo8800-ids.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-smo8800.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-uart-backlight.c (99%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-aio.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-base.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-ddv.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-descriptor.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-descriptor.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-led.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-privacy.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-privacy.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/Makefile (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/biosattr-interface.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/dell-wmi-sysman.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/enum-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/int-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/passobj-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/passwordattr-interface.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/string-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/sysman.c (100%)
 rename drivers/platform/{x86 => }/dell/dell_rbu.c (100%)

diff --git a/Documentation/admin-guide/laptops/alienware-wmi.rst b/Documentation/admin-guide/laptops/alienware-wmi.rst
index e532c60db8e2..2156d46e4b74 100644
--- a/Documentation/admin-guide/laptops/alienware-wmi.rst
+++ b/Documentation/admin-guide/laptops/alienware-wmi.rst
@@ -40,8 +40,8 @@ parameters:
 
 If the module loads successfully with these parameters, consider submitting a
 patch adding your model to the ``awcc_dmi_table`` located in
-``drivers/platform/x86/dell/alienware-wmi-wmax.c`` or contacting the maintainer
-for further guidance.
+``drivers/platform/dell/alienware-wmi-wmax.c`` or contacting the maintainer for
+further guidance.
 
 Status
 ------
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..2cdb876fd2f4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -868,7 +868,7 @@ F:	Documentation/ABI/testing/debugfs-alienware-wmi
 F:	Documentation/ABI/testing/sysfs-platform-alienware-wmi
 F:	Documentation/admin-guide/laptops/alienware-wmi.rst
 F:	Documentation/wmi/devices/alienware-wmi.rst
-F:	drivers/platform/x86/dell/alienware-wmi*
+F:	drivers/platform/dell/alienware-wmi*
 
 ALLEGRO DVT VIDEO IP CORE DRIVER
 M:	Michael Tretter <m.tretter@pengutronix.de>
@@ -7452,17 +7452,17 @@ M:	Matthew Garrett <mjg59@srcf.ucam.org>
 M:	Pali Rohár <pali@kernel.org>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-laptop.c
+F:	drivers/platform/dell/dell-laptop.c
 
 DELL LAPTOP FREEFALL DRIVER
 M:	Pali Rohár <pali@kernel.org>
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-smo8800.c
+F:	drivers/platform/dell/dell-smo8800.c
 
 DELL LAPTOP RBTN DRIVER
 M:	Pali Rohár <pali@kernel.org>
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-rbtn.*
+F:	drivers/platform/dell/dell-rbtn.*
 
 DELL LAPTOP SMM DRIVER
 M:	Pali Rohár <pali@kernel.org>
@@ -7475,32 +7475,32 @@ DELL PC DRIVER
 M:	Lyndon Sanche <lsanche@lyndeno.ca>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-pc.c
+F:	drivers/platform/dell/dell-pc.c
 
 DELL REMOTE BIOS UPDATE DRIVER
 M:	Stuart Hayes <stuart.w.hayes@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/dell/dell_rbu.c
+F:	drivers/platform/dell/dell_rbu.c
 
 DELL SMBIOS DRIVER
 M:	Pali Rohár <pali@kernel.org>
 L:	Dell.Client.Kernel@dell.com
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-smbios.*
+F:	drivers/platform/dell/dell-smbios.*
 
 DELL SMBIOS SMM DRIVER
 L:	Dell.Client.Kernel@dell.com
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-smbios-smm.c
+F:	drivers/platform/dell/dell-smbios-smm.c
 
 DELL SMBIOS WMI DRIVER
 L:	Dell.Client.Kernel@dell.com
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-smbios-wmi.c
+F:	drivers/platform/dell/dell-smbios-wmi.c
 F:	tools/wmi/dell-smbios-example.c
 
 DELL SYSTEMS MANAGEMENT BASE DRIVER (dcdbas)
@@ -7508,7 +7508,7 @@ M:	Stuart Hayes <stuart.w.hayes@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/userspace-api/dcdbas.rst
-F:	drivers/platform/x86/dell/dcdbas.*
+F:	drivers/platform/dell/dcdbas.*
 
 DELL WMI DDV DRIVER
 M:	Armin Wolf <W_Armin@gmx.de>
@@ -7516,24 +7516,24 @@ S:	Maintained
 F:	Documentation/ABI/testing/debugfs-dell-wmi-ddv
 F:	Documentation/ABI/testing/sysfs-platform-dell-wmi-ddv
 F:	Documentation/wmi/devices/dell-wmi-ddv.rst
-F:	drivers/platform/x86/dell/dell-wmi-ddv.c
+F:	drivers/platform/dell/dell-wmi-ddv.c
 
 DELL WMI DESCRIPTOR DRIVER
 L:	Dell.Client.Kernel@dell.com
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-wmi-descriptor.c
+F:	drivers/platform/dell/dell-wmi-descriptor.c
 
 DELL WMI HARDWARE PRIVACY SUPPORT
 L:	Dell.Client.Kernel@dell.com
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-wmi-privacy.c
+F:	drivers/platform/dell/dell-wmi-privacy.c
 
 DELL WMI NOTIFICATIONS DRIVER
 M:	Matthew Garrett <mjg59@srcf.ucam.org>
 M:	Pali Rohár <pali@kernel.org>
 S:	Maintained
-F:	drivers/platform/x86/dell/dell-wmi-base.c
+F:	drivers/platform/dell/dell-wmi-base.c
 
 DELL WMI SYSMAN DRIVER
 M:	Prasanth Ksr <prasanth.ksr@dell.com>
@@ -7541,7 +7541,7 @@ L:	Dell.Client.Kernel@dell.com
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-class-firmware-attributes
-F:	drivers/platform/x86/dell/dell-wmi-sysman/
+F:	drivers/platform/dell/dell-wmi-sysman/
 
 DELTA AHE-50DC FAN CONTROL MODULE DRIVER
 M:	Zev Weiss <zev@bewilderbeest.net>
diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
index 312788f249c9..92a395bbd9ab 100644
--- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -15,6 +15,8 @@ source "drivers/platform/olpc/Kconfig"
 
 source "drivers/platform/surface/Kconfig"
 
+source "drivers/platform/dell/Kconfig"
+
 source "drivers/platform/x86/Kconfig"
 
 source "drivers/platform/arm64/Kconfig"
diff --git a/drivers/platform/Makefile b/drivers/platform/Makefile
index fa322e7f8716..385c33c94f24 100644
--- a/drivers/platform/Makefile
+++ b/drivers/platform/Makefile
@@ -12,6 +12,7 @@ obj-$(CONFIG_GOLDFISH)		+= goldfish/
 obj-$(CONFIG_CHROME_PLATFORMS)	+= chrome/
 obj-$(CONFIG_CZNIC_PLATFORMS)	+= cznic/
 obj-$(CONFIG_SURFACE_PLATFORMS)	+= surface/
+obj-$(CONFIG_DELL_PLATFORMS)	+= dell/
 obj-$(CONFIG_ARM64_PLATFORM_DEVICES)	+= arm64/
 obj-$(CONFIG_BCM2835_VCHIQ)	+= raspberrypi/
 obj-$(CONFIG_ACPI_WMI)		+= wmi/
diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/dell/Kconfig
similarity index 96%
rename from drivers/platform/x86/dell/Kconfig
rename to drivers/platform/dell/Kconfig
index 4c28d4c008fc..7030f817b6af 100644
--- a/drivers/platform/x86/dell/Kconfig
+++ b/drivers/platform/dell/Kconfig
@@ -1,18 +1,20 @@
 # SPDX-License-Identifier: GPL-2.0-only
 #
-# Dell X86 Platform Specific Drivers
+# Dell Platform Specific Drivers
 #
 
-menuconfig X86_PLATFORM_DRIVERS_DELL
-	bool "Dell X86 Platform Specific Device Drivers"
+menuconfig DELL_PLATFORMS
+	bool "Dell Platform Specific Device Drivers"
+	depends on X86 || ARM64 || COMPILE_TEST
+	default X86_PLATFORM_DRIVERS_DELL
 	help
 	  Say Y here to get to see options for device drivers for various
-	  Dell x86 platforms, including vendor-specific laptop extension drivers.
+	  Dell platforms, including vendor-specific laptop extension drivers.
 	  This option alone does not add any kernel code.
 
 	  If you say N, all options in this submenu will be skipped and disabled.
 
-if X86_PLATFORM_DRIVERS_DELL
+if DELL_PLATFORMS
 
 config ALIENWARE_WMI
 	tristate "Alienware Special feature control"
@@ -282,4 +284,8 @@ config DELL_DW5826E_RESET
 	depends on ACPI
 	help
 	  This adds support for the Dell DW5826e PLDR reset via ACPI
-endif # X86_PLATFORM_DRIVERS_DELL
+endif # DELL_PLATFORMS
+
+config X86_PLATFORM_DRIVERS_DELL
+	bool
+	transitional
diff --git a/drivers/platform/x86/dell/Makefile b/drivers/platform/dell/Makefile
similarity index 93%
rename from drivers/platform/x86/dell/Makefile
rename to drivers/platform/dell/Makefile
index 470874c6e6e6..115511258924 100644
--- a/drivers/platform/x86/dell/Makefile
+++ b/drivers/platform/dell/Makefile
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 #
-# Makefile for linux/drivers/platform/x86/dell
-# Dell x86 Platform-Specific Drivers
+# Makefile for linux/drivers/platform/dell
+# Dell Platform-Specific Drivers
 #
 
 obj-$(CONFIG_ALIENWARE_WMI)			+= alienware-wmi.o
diff --git a/drivers/platform/x86/dell/alienware-wmi-base.c b/drivers/platform/dell/alienware-wmi-base.c
similarity index 100%
rename from drivers/platform/x86/dell/alienware-wmi-base.c
rename to drivers/platform/dell/alienware-wmi-base.c
diff --git a/drivers/platform/x86/dell/alienware-wmi-legacy.c b/drivers/platform/dell/alienware-wmi-legacy.c
similarity index 100%
rename from drivers/platform/x86/dell/alienware-wmi-legacy.c
rename to drivers/platform/dell/alienware-wmi-legacy.c
diff --git a/drivers/platform/x86/dell/alienware-wmi-wmax.c b/drivers/platform/dell/alienware-wmi-wmax.c
similarity index 100%
rename from drivers/platform/x86/dell/alienware-wmi-wmax.c
rename to drivers/platform/dell/alienware-wmi-wmax.c
diff --git a/drivers/platform/x86/dell/alienware-wmi.h b/drivers/platform/dell/alienware-wmi.h
similarity index 100%
rename from drivers/platform/x86/dell/alienware-wmi.h
rename to drivers/platform/dell/alienware-wmi.h
diff --git a/drivers/platform/x86/dell/dcdbas.c b/drivers/platform/dell/dcdbas.c
similarity index 100%
rename from drivers/platform/x86/dell/dcdbas.c
rename to drivers/platform/dell/dcdbas.c
diff --git a/drivers/platform/x86/dell/dcdbas.h b/drivers/platform/dell/dcdbas.h
similarity index 100%
rename from drivers/platform/x86/dell/dcdbas.h
rename to drivers/platform/dell/dcdbas.h
diff --git a/drivers/platform/x86/dell/dell-dw5826e-reset.c b/drivers/platform/dell/dell-dw5826e-reset.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-dw5826e-reset.c
rename to drivers/platform/dell/dell-dw5826e-reset.c
diff --git a/drivers/platform/x86/dell/dell-laptop.c b/drivers/platform/dell/dell-laptop.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-laptop.c
rename to drivers/platform/dell/dell-laptop.c
diff --git a/drivers/platform/x86/dell/dell-lis3lv02d.c b/drivers/platform/dell/dell-lis3lv02d.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-lis3lv02d.c
rename to drivers/platform/dell/dell-lis3lv02d.c
diff --git a/drivers/platform/x86/dell/dell-pc.c b/drivers/platform/dell/dell-pc.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-pc.c
rename to drivers/platform/dell/dell-pc.c
diff --git a/drivers/platform/x86/dell/dell-rbtn.c b/drivers/platform/dell/dell-rbtn.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-rbtn.c
rename to drivers/platform/dell/dell-rbtn.c
diff --git a/drivers/platform/x86/dell/dell-rbtn.h b/drivers/platform/dell/dell-rbtn.h
similarity index 100%
rename from drivers/platform/x86/dell/dell-rbtn.h
rename to drivers/platform/dell/dell-rbtn.h
diff --git a/drivers/platform/x86/dell/dell-smbios-base.c b/drivers/platform/dell/dell-smbios-base.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-smbios-base.c
rename to drivers/platform/dell/dell-smbios-base.c
diff --git a/drivers/platform/x86/dell/dell-smbios-smm.c b/drivers/platform/dell/dell-smbios-smm.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-smbios-smm.c
rename to drivers/platform/dell/dell-smbios-smm.c
diff --git a/drivers/platform/x86/dell/dell-smbios-wmi.c b/drivers/platform/dell/dell-smbios-wmi.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-smbios-wmi.c
rename to drivers/platform/dell/dell-smbios-wmi.c
diff --git a/drivers/platform/x86/dell/dell-smbios.h b/drivers/platform/dell/dell-smbios.h
similarity index 100%
rename from drivers/platform/x86/dell/dell-smbios.h
rename to drivers/platform/dell/dell-smbios.h
diff --git a/drivers/platform/x86/dell/dell-smo8800-ids.h b/drivers/platform/dell/dell-smo8800-ids.h
similarity index 100%
rename from drivers/platform/x86/dell/dell-smo8800-ids.h
rename to drivers/platform/dell/dell-smo8800-ids.h
diff --git a/drivers/platform/x86/dell/dell-smo8800.c b/drivers/platform/dell/dell-smo8800.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-smo8800.c
rename to drivers/platform/dell/dell-smo8800.c
diff --git a/drivers/platform/x86/dell/dell-uart-backlight.c b/drivers/platform/dell/dell-uart-backlight.c
similarity index 99%
rename from drivers/platform/x86/dell/dell-uart-backlight.c
rename to drivers/platform/dell/dell-uart-backlight.c
index bbb270ae3697..da43e25200cd 100644
--- a/drivers/platform/x86/dell/dell-uart-backlight.c
+++ b/drivers/platform/dell/dell-uart-backlight.c
@@ -21,7 +21,7 @@
 #include <linux/types.h>
 #include <linux/wait.h>
 #include <acpi/video.h>
-#include "../serdev_helpers.h"
+#include "../x86/serdev_helpers.h"
 
 /* The backlight controller must respond within 1 second */
 #define DELL_BL_TIMEOUT		msecs_to_jiffies(1000)
diff --git a/drivers/platform/x86/dell/dell-wmi-aio.c b/drivers/platform/dell/dell-wmi-aio.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-aio.c
rename to drivers/platform/dell/dell-wmi-aio.c
diff --git a/drivers/platform/x86/dell/dell-wmi-base.c b/drivers/platform/dell/dell-wmi-base.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-base.c
rename to drivers/platform/dell/dell-wmi-base.c
diff --git a/drivers/platform/x86/dell/dell-wmi-ddv.c b/drivers/platform/dell/dell-wmi-ddv.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-ddv.c
rename to drivers/platform/dell/dell-wmi-ddv.c
diff --git a/drivers/platform/x86/dell/dell-wmi-descriptor.c b/drivers/platform/dell/dell-wmi-descriptor.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-descriptor.c
rename to drivers/platform/dell/dell-wmi-descriptor.c
diff --git a/drivers/platform/x86/dell/dell-wmi-descriptor.h b/drivers/platform/dell/dell-wmi-descriptor.h
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-descriptor.h
rename to drivers/platform/dell/dell-wmi-descriptor.h
diff --git a/drivers/platform/x86/dell/dell-wmi-led.c b/drivers/platform/dell/dell-wmi-led.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-led.c
rename to drivers/platform/dell/dell-wmi-led.c
diff --git a/drivers/platform/x86/dell/dell-wmi-privacy.c b/drivers/platform/dell/dell-wmi-privacy.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-privacy.c
rename to drivers/platform/dell/dell-wmi-privacy.c
diff --git a/drivers/platform/x86/dell/dell-wmi-privacy.h b/drivers/platform/dell/dell-wmi-privacy.h
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-privacy.h
rename to drivers/platform/dell/dell-wmi-privacy.h
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/Makefile b/drivers/platform/dell/dell-wmi-sysman/Makefile
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/Makefile
rename to drivers/platform/dell/dell-wmi-sysman/Makefile
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/biosattr-interface.c b/drivers/platform/dell/dell-wmi-sysman/biosattr-interface.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/biosattr-interface.c
rename to drivers/platform/dell/dell-wmi-sysman/biosattr-interface.c
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/dell-wmi-sysman.h b/drivers/platform/dell/dell-wmi-sysman/dell-wmi-sysman.h
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/dell-wmi-sysman.h
rename to drivers/platform/dell/dell-wmi-sysman/dell-wmi-sysman.h
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/enum-attributes.c b/drivers/platform/dell/dell-wmi-sysman/enum-attributes.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/enum-attributes.c
rename to drivers/platform/dell/dell-wmi-sysman/enum-attributes.c
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/int-attributes.c b/drivers/platform/dell/dell-wmi-sysman/int-attributes.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/int-attributes.c
rename to drivers/platform/dell/dell-wmi-sysman/int-attributes.c
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c b/drivers/platform/dell/dell-wmi-sysman/passobj-attributes.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c
rename to drivers/platform/dell/dell-wmi-sysman/passobj-attributes.c
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/passwordattr-interface.c b/drivers/platform/dell/dell-wmi-sysman/passwordattr-interface.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/passwordattr-interface.c
rename to drivers/platform/dell/dell-wmi-sysman/passwordattr-interface.c
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/string-attributes.c b/drivers/platform/dell/dell-wmi-sysman/string-attributes.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/string-attributes.c
rename to drivers/platform/dell/dell-wmi-sysman/string-attributes.c
diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c b/drivers/platform/dell/dell-wmi-sysman/sysman.c
similarity index 100%
rename from drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
rename to drivers/platform/dell/dell-wmi-sysman/sysman.c
diff --git a/drivers/platform/x86/dell/dell_rbu.c b/drivers/platform/dell/dell_rbu.c
similarity index 100%
rename from drivers/platform/x86/dell/dell_rbu.c
rename to drivers/platform/dell/dell_rbu.c
diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 9ce384e0475e..42ffe63d0a39 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -392,8 +392,6 @@ config EEEPC_WMI
 	  If you have an ACPI-WMI compatible Eee PC laptop (>= 1000), say Y or M
 	  here.
 
-source "drivers/platform/x86/dell/Kconfig"
-
 config AMILO_RFKILL
 	tristate "Fujitsu-Siemens Amilo rfkill support"
 	depends on RFKILL
diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
index 229057234d00..3bb983a641ca 100644
--- a/drivers/platform/x86/Makefile
+++ b/drivers/platform/x86/Makefile
@@ -44,9 +44,6 @@ obj-$(CONFIG_AYANEO_EC)		+= ayaneo-ec.o
 # Cisco/Meraki
 obj-$(CONFIG_MERAKI_MX100)	+= meraki-mx100.o
 
-# Dell
-obj-$(CONFIG_X86_PLATFORM_DRIVERS_DELL)		+= dell/
-
 # Fujitsu
 obj-$(CONFIG_AMILO_RFKILL)	+= amilo-rfkill.o
 obj-$(CONFIG_FUJITSU_LAPTOP)	+= fujitsu-laptop.o
diff --git a/tools/arch/x86/dell-uart-backlight-emulator/README b/tools/arch/x86/dell-uart-backlight-emulator/README
index c0d8e52046ee..d38d91abcf8c 100644
--- a/tools/arch/x86/dell-uart-backlight-emulator/README
+++ b/tools/arch/x86/dell-uart-backlight-emulator/README
@@ -13,8 +13,8 @@ With the DELL0501 indicating that we are dealing with an UART with
 the backlight controller board attached.
 
 This small emulator allows testing
-the drivers/platform/x86/dell/dell-uart-backlight.c driver without access
-to an actual Dell All In One.
+the drivers/platform/dell/dell-uart-backlight.c driver without access to
+an actual Dell All In One.
 
 This requires:
 1. A (desktop) PC with a 16550 UART on the motherboard and a standard DB9
-- 
2.53.0

