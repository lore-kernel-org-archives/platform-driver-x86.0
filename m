Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796073346;
	b=ewWz7EY3S2ENEgQ7OjmRdPK8mskHwmB5Hum9n/6RzsgyvGHR4xP9trheeVRWoCI2uU4Z
	 a3H6bGFu1fwM3Nfbvj9MkTq7fhDHHNPEdhm7DEe1dS30CODx1CA/BiXRb3x+twVBjNKNa
	 dKvDUjTr0pVDZBNcGzymQjMH6aTjZJhdrKjZVlBwrGdwdXFWmnE1G7+JgJmad6IZzodR/
	 aTUR0LqKvdug0WUG88gO/tA87OtzOoBPXp7qfeg0xZXE1e/yi9xT6OPZagWQyr3JKfL7w
	 bAMOAeEvZMymama6jJO9P2R0YMl5enlCpYABECJ0helm3pgalFiOuZgDGFK3njZz8Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073346;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=N0u0mDLXS6+o3f/PTOUG+8NmzBQjp/gYrC/i1qKN1Dc=;
	b=i1S9kX3k+ox1Wfn4s3WxceeUKAXzCaidKzWu59Gvmsn9myRLFWo0NRIKnZ2sU+N7p6EV
	 r9TCTuw1s9HEv2XgfBgZxzDXwMKIET7a5BIBTQ5ffjEq7SsRAYKbET8sUyl9i64xnkx6d
	 BUHgmvEt1OyorvWhn20Alfefd7t0dCaHkYP6GbEHCT4bXNYqN+UIrwYscKjIZLj/wJ5Oa
	 /UsBfG7R/UWxSFDC7fSDqT1Et3TwZ7oGczdCoKVLcgJ72nYhsr0RQdvlWTfzHWTBQoy3W
	 j08vQ6iaxHtLqUSGe5ZXrL7MEhMGk2sHRC+mmbz8DaAsnnn7Vijl57xERZlm8+Pxr0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hn6FGvxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012053.outbound.protection.outlook.com [40.107.209.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5419F606A31A;
	Mon, 30 Nov 2026 21:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5419F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hn6FGvxJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B0pqKxtAa+KDE1L7W3uaubDikdxS/LowrMQrwjUH3TI5PJRjz09orT9YPLWREJGKPy/eefcY14fwQinLh4ld3bhvPJvO1SwHhX4nCE1UIZnrATMcFO7wAPmfttSIghiqK0mbkIo9G9M6pAPeJ0YGjOAob5L6ntF29SyvG+JLevEqLPbOxGSNzT5dlSiO7i9PqLIn8jGmXYMB/l/q4RHMEmbWAQ8Avd6k3Jnh20AtEJmr/GBVz4HHOZsAJC9PPMQUmf5rRMim/ZXJrdWikAEHGNFC2GxUpczjAb6sD9m9g0p73bGY7PVpsB+Mv/nfV01FcqoA1pCIn/2/rnT/XbMfSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N0u0mDLXS6+o3f/PTOUG+8NmzBQjp/gYrC/i1qKN1Dc=;
 b=CLW3JYk1uHMAm1kDF27EdKbKl1BzH8olXDwfBKwQc7myXXA+36SajNeBIfNRSmuXRW/8oJMqTAQSOBWXLzsSN/PSse4Q9a5FgfoxQgonlrl05PStJ6+u0MaM9BeF8g/xMdH59SsKOXpUZfTctZsaqKTKl+SZeSwvCXUgUP4h+YxUDpQuwVJxBpY8XAfIHwrbnS19IsxsPCsTDDwwfWj+12ZOlZHgmHIag/PP7+fgZAFX2ddkvupJ2OL1SZkRSR7UgRh4oN0BxYwpTh9YTAZuJz1YWNayHI3CUyqhRU6O1jlT7pRvUWsjfjl2x2OZKcxlRsUSJBHMtGELPKc4p+47Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N0u0mDLXS6+o3f/PTOUG+8NmzBQjp/gYrC/i1qKN1Dc=;
 b=Hn6FGvxJYSBqucZivaLGEdEi3AqTdTurG1Win/8rtsIL51/oXuQzN5bbtZBFOY045zxZ3tiwDDJh5O5r/oBr3QJf1N9xSWk0aUfzDtj177fLI2YmxL7v8M/+ZU4UGGCiWIjKFa7nkAYo83moFlVIb5+X6Kl5XE0dT+sFh2TQzjY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by LV1PR12MB863539.namprd12.prod.outlook.com (2603:10b6:408:515::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:14:32 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:14:32 +0000
Message-ID: <efd2b44c-9503-4b48-835c-75364069fa48@amd.com>
Date: Mon, 30 Nov 2026 15:14:27 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/10] platform: dell: Move out of x86 and support Dell
 XPS 16 Creator Edition
Content-Language: en-US
To: Brian Mak <bmak@nvidia.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
 Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
 Matthew Garrett <mjg59@srcf.ucam.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>,
 Armin Wolf <W_Armin@gmx.de>, Prasanth Ksr <prasanth.ksr@dell.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, platform-driver-x86@vger.kernel.org,
 Dell.Client.Kernel@dell.com, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261123230905.13899-1-bmak@nvidia.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261123230905.13899-1-bmak@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS1PR04CA0017.namprd04.prod.outlook.com
 (2603:10b6:8:243::19) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|LV1PR12MB863539:EE_
X-MS-Office365-Filtering-Correlation-Id: bc403d4e-9432-42ec-d5e4-08df4f26ed3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261102130727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	NRXeSEUTn+Znkpd6qOXwi6kgdGtkY2dv9SKFFKaS0j55BLl87MfWYJwBvk8A0vBZHRPcHVc/YZB0ahdACue3X82lY8Em4h+S5ZbsMp6TlEskT9OMX2br6EtEXKRBgjqMJRR4/lhx6ggqGDCssy0HYpOADeCY7LnUO8ciM0WlQb/nM0fXWeauqObuM5/nv4BQzVJ6g2/fU8Ezg7BJucuquDrGV6T76lnDTGKP08d+DGJ2HgCsVPpATN9uJYx0jRprciAyaDjEVsSXWBCsbQsZbMIGprljZQgRfiY2GYtzmi/lAoYZ8BY4rSJfnZ032/U083qtcN//IcmA0uZUWNkStpRAcsO0+q6P7SPgZkZpVlM6mNQsUvL6Is1nfhLnh4YMqrcZ8WsRqIrVKDDaI9DQ3CodFDjf+uD6F3kXYeuiFBHws3eoErmFUEQEf55fpA/Tz0SkIA5K235Gso8+rNrSGtijfiKOYTJGExl+pG4EIpVf1SHOW8fEiXzHPXpgGDhQmCVzUzH1Yyp1nXvrLBJs/0Ic51XL4cpXwqrgwpSyLgCAnM9FzNRl28z9KycNg6fggWbdu3HEbpNsD5YwmwyhgJX3UoPRJMFFrlVyTrpN/oafCpGBzaPFocrVZUyMVDUP
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102130727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UjhBL2tieFduRXZkeCtUVzVFcURSZnVkZ29GNjZTbFRtRmFlbGxxNENsSlVz?=
 =?utf-8?B?YmxWd2Zab3RneUJPTVlVamRiY1poUnpYSXM3cVZLaXRyYkxneVVMek0xcUp6?=
 =?utf-8?B?WWpxVzZ3Q0VUNU52eTF0R2w2ejIzVFI5b2sxM2xMMEU5WkNVN3Z4STAvVHZy?=
 =?utf-8?B?SkRLMUpodjdtbDNTeDZ4aU9abUpLc2REeXBCTDljeDdyMTBLSHpUUmo1dlhh?=
 =?utf-8?B?aUl6cm81UWhnYllmeDBOcHlnRFFOeUt4Tlp4QjhmQzdiQWpWMXQyd3NQMHFF?=
 =?utf-8?B?c081YldrbmU0Ty90MTJ2WisrMy9XbEdVbnhxZmZYZW9WOTZ0SlJtY2JWd2gv?=
 =?utf-8?B?czNhclJzdjNpTUx6ZXRqdGg5cGg3VHdCY3FlUEtBVHM3V21PVzJ1T1dNSmVF?=
 =?utf-8?B?bklOZHR2dFJocUEva3Vzdmt1Rk9KUE9mMDhwTXR0UWxlNUFDOGRlRWdMYkN1?=
 =?utf-8?B?dGxaVkFFcnhXVitmUVg2RWNHdnp4Yy9oZFc0ZzlrZjRCK3RWL3l5YXNqWGV1?=
 =?utf-8?B?bFlJZ1FzNVBrdlNOWXZWNEZETjliWWNMeHQvMWpKNGhGWFNIVGppTzBWbGxv?=
 =?utf-8?B?WFp6Skw2UlJjY1QvNlpZQW1DSGFEaXZDdmxUbFdRc0g2R1l2eHZiYlhnZHNV?=
 =?utf-8?B?eTlJdHhxdVEvRXZyN2EvZDEzaU5yYzdpRVRra1VacVhKU3dFaHpmdjJyNTMx?=
 =?utf-8?B?Rk9zeVJCOU1nMUM1SjR4OGVzQ1lIUGhva1Z6U25idDMxMTF1Z3JpaTk0MzFi?=
 =?utf-8?B?WWVMNlAzbVZLNjNTUTFDQVlLQXhmYk5nWVRFaHo3R01rTkJUbGoyYTY2bU5h?=
 =?utf-8?B?dmZGVGVIa1daRFdlSllCc3I3MFVtdzM5U0dQOGs5LzNKd0dSdmMzd1BlSjZt?=
 =?utf-8?B?SGwyVUdEV3JKb3JiUGNFclBHRUxHeWxYK1RvdHNhanB6RE5UTE8xSGZYOXBB?=
 =?utf-8?B?NTF5N1hqNmJoeDZKcThlTWxLMThXUHVyZ1J1U3BVR05iS3orZzRRd0NrditT?=
 =?utf-8?B?R0w5TjZsdFRxaURRdEJPcVRNcUZrZmJITVRZT28wc1NJM3lDcWVvKzJRUU5r?=
 =?utf-8?B?QWZqZ2o0dkhoTWNlWFFzUXQrR2FTYTVHTHEyakNFUVUrcU1oOUVmMFN5MFVw?=
 =?utf-8?B?TmkwL0Qvak5KUnZtTS9XbWlUVWNMa2c5cXgxWW9UYW4xeGg2cWE3MXJ4cU0z?=
 =?utf-8?B?T2VVbEZGN2VxdFpkdUNOTFdOS3FheGZGL25VditHMStGOHhLdEpoUmxOLyto?=
 =?utf-8?B?RzhscCtNdjZqVyt3MTRwaGFIK05pcHV6WkRzeGtISnNGRWlhZlJCZ2wrN2xF?=
 =?utf-8?B?UmZ0Qzlmd0NRSGJPVk82eDFRdzZ1djdWeHk2OXFQVWt5Y1BmaDJSYm93bk9o?=
 =?utf-8?B?UGdYZFlkMkNVOXBkbDVzNTltRVc0b2JWbXhMWU5YeU03U1FUMy9nQkwra3Vp?=
 =?utf-8?B?ZWpDeTBGZFc5c281eUZ2bkJIdmtSMFk1cklkZ3YvZlpYek1IRXFNRGl4Vzdz?=
 =?utf-8?B?cFVYWGNSbExMRlZhZkNMK1QrczZFamNDb0Zyb1hZZzRFTnUwYVhWYkxJNGhl?=
 =?utf-8?B?cUJadVUvWXBJWkpUUEZycWxjQlBXcUViVCs1WWNyNmRHQVFDc2FkQlBEQTIv?=
 =?utf-8?B?emFNUTlWeDlLdmpzRDk5eHBFcEJtWHRXbTFvTHlhRklCZWNaNXJLWklkcy9F?=
 =?utf-8?B?UmVDQ3BsUWZwZWFPcTBVZ1lXR1RzZ1VzVEcwRE9RM0xQeW96TjBYYS9TNWNM?=
 =?utf-8?B?azBmM1RNVXFvb1hBbDRQUW5FbitUcFlzYllOb0k4UG11SFN0T3FwWGVJbWRJ?=
 =?utf-8?B?S3RzZmFwOXZCNFNLSCtTdHBMNzN4WVMwNHB0aWFEZ3htNDhHaVlFM0d5cGN1?=
 =?utf-8?B?ZnY4WTg2Z25pYlVOaXNoL1dEa0ZuallpOFlwYlh0RTY5VDVqM3B5bmNYOUcw?=
 =?utf-8?B?OHJUZmVhZkJ4STh6SmI3M21WUWhqVkg3OVRLZkhKWXR2VnpmL0I2SjA1Mm1h?=
 =?utf-8?B?ZG1pdHVOaDVlSnk2L0dRNEkxRnhGb3p4Q256c05KNzQ2N3BUM0lFOW10ZVBu?=
 =?utf-8?B?dVJHYUdyNXZzUFV4bUt3cG9tb2NBc0Zxc1RvM1VMMU5NQjdYNGpCdlFCNjk1?=
 =?utf-8?B?YjN1bVBCR1ZRcEY2WE1mdEllQjc4UmNBU1YyblJvUEhsNjlXdUY2cWlsTkl3?=
 =?utf-8?B?QzhFakhlek5IUHF6eTl4dGU5RGZPMk9yd3RFWHFXbWIrYmxabnlQR1l4a3Fs?=
 =?utf-8?B?cEVTMmttVlpjWHdtdkhYSThHeG9ZQlNIaHI4K2RWckNXYURiVEEvOStjU2Ja?=
 =?utf-8?B?OWdEYllSc0wzeitUQkJScFRlbUl3SUcwQWpzeFlucm5XOG56T1RzQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc403d4e-9432-42ec-d5e4-08df4f26ed3c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:14:32.1095
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6WXsmjAIGCrV52PF3THftmwGZAaBoN7/u92lA5Wu7ueEFmRlN0pw1WeYl+WfliAOXl5ySujT2QyBwS1VF9F2ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB863539



On 11/23/26 17:08, Brian Mak wrote:
> The Dell XPS 16 Creator Edition (DX16263) is an ARM64 laptop based on
> NVIDIA RTX Spark. Its firmware exposes the same ACPI-WMI and SMBIOS
> interfaces as Dell's x86 laptops, so existing Dell platform drivers
> apply to it as-is. Today, they live under drivers/platform/x86/ and are
> gated on X86_PLATFORM_DEVICES, so they can't be enabled on ARM64.

They work as is?  How is that possible?  Is something emulating the SMI 
and SMM mode?
> 
> This series moves the Dell drivers to drivers/platform/dell/, makes the
> ones that work there available on ARM64, and works around some firmware
> quirks found on the Dell XPS 16 Creator Edition.
> 
> Patch 1 makes DELL_UART_BACKLIGHT depend on X86 before the move. The
> driver relies on the DELL0501 handling in
> acpi_quirk_skip_serdev_enumeration(), which only exists in
> drivers/acpi/x86/utils.c, and on drivers/platform/x86/serdev_helpers.h.
> Without that quirk, no serdev controller or platform device is created,
> so the driver wouldn't work on other architectures.
> 
> Patch 2 fixes pre-existing kernel-doc warnings in dcdbas, which the
> kernel test robot reported as new against v1 because of the rename.
> 
> Patches 3-4 move the drivers to drivers/platform/dell/, rename
> X86_PLATFORM_DRIVERS_DELL to DELL_PLATFORMS (keeping the old symbol as a
> transitional config so existing .configs carry over), and add a
> MAINTAINERS entry for the new directory. The per-driver MAINTAINERS
> entries are updated to the new paths. DCDBAS, DELL_RBU and
> DELL_SMBIOS_SMM keep their X86 dependency.
> 
> Patches 5-6 make DELL_LAPTOP buildable without SERIO_I8042. Patch 5
> compiles out dell-laptop's i8042 usage (the touchpad LED and the rfkill
> event fallback) when SERIO_I8042 is disabled. When neither dell-rbtn nor
> i8042 is available, it skips rfkill instead of failing to load. Patch 6
> then relaxes the dependency to SERIO_I8042 || SERIO_I8042 = n.
> 
> Patch 7 fixes dell-smbios-wmi probe on the XPS 16 Creator Edition. The
> current driver only accepts the misc BIOS flags structure (SMBIOS type
> 0xB1) at handle 0xB100, but the XPS 16 Creator Edition firmware numbers
> its handles differently. The handle value is irrelevant, so match on the
> type only.
> 
> Patches 8-10 handle a firmware problem on the same machine: the SMBIOS
> calling interface completes every request to the Dell-proprietary
> interface with all zeroes, even for requests that should fail. As a
> result, dell-laptop reports bogus battery charge modes and thresholds
> and registers mic mute/mute LEDs that do nothing, and dell-pc fails with
> "platform_profile probe failed". Patch 8 adds a DMI quirk list and
> exports dell_smbios_calls_functional(). Patches 9-10 make dell-laptop
> and dell-pc refuse to load on affected platforms. dell-smbios itself
> still loads, since dell-wmi depends on it.
> 
> Testing done:
> - Build-tested x86-64 and arm64 with all Dell platform drivers enabled.
> - Build-tested x86-64 with SERIO_I8042 disabled.
> - Runtime-tested on Dell XPS 16 Creator Edition. Mic mute key is
>    working.
> 
> Need help testing:
> - x86 Dell laptops/desktops for regressions.
> 
> Outstanding issues (outside of this series):
> - When spamming the keyboard backlight key, then pressing the mic mute
>    key, the mic mute event is spammed. This is a multi-part issue between
>    the EC and DSDT. I have a DSDT patch to fix this. I will be working
>    with Dell to get it resolved.
> - When the dell-wmi driver is not loaded and the keyboard backlight
>    button is spammed, it will eventually stop working and FF-A
>    notifications stop firing. This is likely an issue with the EC's event
>    queue filling up and not notifying anymore after being full (since
>    there's no consumers). I will be working with Dell to get this
>    resolved too.
> 
> Changes in v2:
> - New patch 2: add missing kernel-doc parameter descriptions to dcdbas.
>    These W=1 warnings predate the series, but the kernel test robot
>    reported them against the move in v1 because the path changed.
> - New patch 5: compile out dell-laptop's i8042 usage (touchpad LED and
>    rfkill event fallback) when SERIO_I8042 is disabled, and skip rfkill
>    instead of failing to probe when neither dell-rbtn nor i8042 is
>    available on Latitude and Precision models.
> - Patch 6: reword the commit message. The dependency can now be optional
>    because of patch 5. No code changes.
> - Patch 7: drop the special handling of handle 0xB100 and match on SMBIOS
>    type 0xB1 only.
> 
> v1: https://lore.kernel.org/lkml/20261121000556.173028-1-bmak@nvidia.com/T/#u
> 
> Brian Mak (10):
>    platform/x86: dell: Make uart-backlight x86 only
>    platform/x86: dell: dcdbas: Add missing kernel-doc descriptions
>    platform: dell: Move out of x86 directory
>    MAINTAINERS: Add Dell platform drivers entry
>    platform: dell: laptop: Compile out i8042 usage without SERIO_I8042
>    platform: dell: Allow DELL_LAPTOP to be arch-independent
>    platform: dell: smbios-wmi: Fix probe on RTX Spark
>    platform: dell: smbios: Add quirk for non-functional calling interface
>    platform: dell: laptop: Don't load if SMBIOS calls are non-functional
>    platform: dell: pc: Don't load if SMBIOS calls are non-functional
> 
>   .../admin-guide/laptops/alienware-wmi.rst     |  4 +--
>   MAINTAINERS                                   | 36 +++++++++++--------
>   drivers/platform/Kconfig                      |  2 ++
>   drivers/platform/Makefile                     |  1 +
>   drivers/platform/{x86 => }/dell/Kconfig       | 21 +++++++----
>   drivers/platform/{x86 => }/dell/Makefile      |  4 +--
>   .../{x86 => }/dell/alienware-wmi-base.c       |  0
>   .../{x86 => }/dell/alienware-wmi-legacy.c     |  0
>   .../{x86 => }/dell/alienware-wmi-wmax.c       |  0
>   .../platform/{x86 => }/dell/alienware-wmi.h   |  0
>   drivers/platform/{x86 => }/dell/dcdbas.c      | 11 +++++-
>   drivers/platform/{x86 => }/dell/dcdbas.h      |  0
>   .../{x86 => }/dell/dell-dw5826e-reset.c       |  0
>   drivers/platform/{x86 => }/dell/dell-laptop.c | 23 +++++++++---
>   .../platform/{x86 => }/dell/dell-lis3lv02d.c  |  0
>   drivers/platform/{x86 => }/dell/dell-pc.c     |  3 ++
>   drivers/platform/{x86 => }/dell/dell-rbtn.c   |  0
>   drivers/platform/{x86 => }/dell/dell-rbtn.h   |  0
>   .../{x86 => }/dell/dell-smbios-base.c         | 22 ++++++++++++
>   .../platform/{x86 => }/dell/dell-smbios-smm.c |  0
>   .../platform/{x86 => }/dell/dell-smbios-wmi.c |  2 --
>   drivers/platform/{x86 => }/dell/dell-smbios.h |  1 +
>   .../{x86 => }/dell/dell-smo8800-ids.h         |  0
>   .../platform/{x86 => }/dell/dell-smo8800.c    |  0
>   .../{x86 => }/dell/dell-uart-backlight.c      |  2 +-
>   .../platform/{x86 => }/dell/dell-wmi-aio.c    |  0
>   .../platform/{x86 => }/dell/dell-wmi-base.c   |  0
>   .../platform/{x86 => }/dell/dell-wmi-ddv.c    |  0
>   .../{x86 => }/dell/dell-wmi-descriptor.c      |  0
>   .../{x86 => }/dell/dell-wmi-descriptor.h      |  0
>   .../platform/{x86 => }/dell/dell-wmi-led.c    |  0
>   .../{x86 => }/dell/dell-wmi-privacy.c         |  0
>   .../{x86 => }/dell/dell-wmi-privacy.h         |  0
>   .../{x86 => }/dell/dell-wmi-sysman/Makefile   |  0
>   .../dell/dell-wmi-sysman/biosattr-interface.c |  0
>   .../dell/dell-wmi-sysman/dell-wmi-sysman.h    |  0
>   .../dell/dell-wmi-sysman/enum-attributes.c    |  0
>   .../dell/dell-wmi-sysman/int-attributes.c     |  0
>   .../dell/dell-wmi-sysman/passobj-attributes.c |  0
>   .../dell-wmi-sysman/passwordattr-interface.c  |  0
>   .../dell/dell-wmi-sysman/string-attributes.c  |  0
>   .../{x86 => }/dell/dell-wmi-sysman/sysman.c   |  0
>   drivers/platform/{x86 => }/dell/dell_rbu.c    |  0
>   drivers/platform/x86/Kconfig                  |  2 --
>   drivers/platform/x86/Makefile                 |  3 --
>   .../x86/dell-uart-backlight-emulator/README   |  4 +--
>   46 files changed, 100 insertions(+), 41 deletions(-)
>   rename drivers/platform/{x86 => }/dell/Kconfig (95%)
>   rename drivers/platform/{x86 => }/dell/Makefile (93%)
>   rename drivers/platform/{x86 => }/dell/alienware-wmi-base.c (100%)
>   rename drivers/platform/{x86 => }/dell/alienware-wmi-legacy.c (100%)
>   rename drivers/platform/{x86 => }/dell/alienware-wmi-wmax.c (100%)
>   rename drivers/platform/{x86 => }/dell/alienware-wmi.h (100%)
>   rename drivers/platform/{x86 => }/dell/dcdbas.c (97%)
>   rename drivers/platform/{x86 => }/dell/dcdbas.h (100%)
>   rename drivers/platform/{x86 => }/dell/dell-dw5826e-reset.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-laptop.c (99%)
>   rename drivers/platform/{x86 => }/dell/dell-lis3lv02d.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-pc.c (99%)
>   rename drivers/platform/{x86 => }/dell/dell-rbtn.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-rbtn.h (100%)
>   rename drivers/platform/{x86 => }/dell/dell-smbios-base.c (97%)
>   rename drivers/platform/{x86 => }/dell/dell-smbios-smm.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-smbios-wmi.c (99%)
>   rename drivers/platform/{x86 => }/dell/dell-smbios.h (98%)
>   rename drivers/platform/{x86 => }/dell/dell-smo8800-ids.h (100%)
>   rename drivers/platform/{x86 => }/dell/dell-smo8800.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-uart-backlight.c (99%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-aio.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-base.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-ddv.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-descriptor.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-descriptor.h (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-led.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-privacy.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-privacy.h (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/Makefile (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/biosattr-interface.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/dell-wmi-sysman.h (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/enum-attributes.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/int-attributes.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/passobj-attributes.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/passwordattr-interface.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/string-attributes.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/sysman.c (100%)
>   rename drivers/platform/{x86 => }/dell/dell_rbu.c (100%)
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

