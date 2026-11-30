Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077961;
	b=RNP800rxwaGheJFrttklM0q495MoMvmapmsLUEJay2jg9W3GIiwKGC4BkiQ3oAbRxJbR
	 Xlm1t0tyRgvVKw5w60zXVmX/scsm4oUOsNBKihudNZlMV+gfsQmMpr1Vpg6+dBVcmS7z/
	 84jYRu9jmb5eKbfCn42jENkOOXsFVuuVbbas2ZhAnok8tHJHusJIkcXJo38cH4sDe459H
	 cLr4gKSDLTBuqgBi/KLQH1NrT8jgd6Il8Sq8AEAS28HzfzHf0Vi5WC6oBXICuKeo4LWeW
	 PrBya2/YMyQ1TSC1Lwko9b6n0bq2LRLRn8pKATdYoaSWFl1GePtS6jR7pN7Da4/Ujlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077961;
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
	bh=jeMPh0Ok1O0YSyiT02ilTg2gem44bpYBi6U8PQOX2rs=;
	b=E5P23LVI75R/+1oTFCDg+xP26RRWK0w3121AmEIWPy3YsF0rJoAacJkux0DsW0+VOGmb
	 wHpzIFWa6+/hmT7MNoh1hjZnPhjfWFgrHhNCqdzHUm5Xp+tPPjDq7nUnQzoHyqBw/RNse
	 n1qQeYL8qHXnPWfmj13pGpHF9QAPY/416D9Y82oluJlxaGi8qnuuEb6JRMwOGYSeoiado
	 noDqYSd3jcLANlA35bRvMrJ+px3OdkscnlTBmyGobf0EHaCQg1yfZSpGMlL0NGtU1RqV3
	 fNpilry++bDbTm+HN/qHL6nhsv/1+Ry83ETsq1NkfEOKhR42WIErZQQVyu6Zs/7tJVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qpzq6Y7W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013032.outbound.protection.outlook.com [40.93.196.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C86606A31A;
	Mon, 30 Nov 2026 22:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qpzq6Y7W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mEX4rPd3+PhC5a2/bxJ3BTlghnF3UGL41t7tVjDjbvZ+mPQn01zzr4KL05QQ36xZBGe+efqBdGpEEes0AG2fuIXqKgQ0YDNPGqBtjTYtOIP3CBw95TG1s4SYClwoBkG1/NyXesFKtBmWGMR6Zkjo0vCNkTlRs1h/eH+OvXO9KwknvE7Uzk4fOzISEnFyDwwbLql2eD1ejtQYv/hG8TBXdX++2dgCPGqE4u+d/QtJpc23aRHJ79QV0ZK383b4+IYG7+CTxPmRIpL+fi78srul1gfa8Y5xNLK62606V7Fv0QFsqT+NTonJvRkmJdz+XAaDH/Z1JKqaKM/YM27j390paw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jeMPh0Ok1O0YSyiT02ilTg2gem44bpYBi6U8PQOX2rs=;
 b=FJYOmDMPZMbDQeXbAexn+7pdyam4E5MsYdUoamvIfKy2Scfj+87dfJcktLAZUhfFChQgDRPm+06vX4noLod4G807JZSP6QJiWEXAVKpOlcUBGxDkQVR6/OsqNzcDyMHcXn1SEn6oY+NuWVBjkd4EJu18fVXwllFK1XCenp2GapWXvTQ37vlqYZbQ5ivnm0uO3I8IX/XLXGpbdjNE3a8rIxiBkXS/oAKeGnsVJ7FcaKuMVm/6+FwOWpT7xkF9YpzWCJYF2le4Jk8PCtM2VZ8uFZgkTGs+H9qPRNukalnvtwOAyejYNzrkLyCCaw22eYfcxNPCBup2vhXJf2Hu+Pyw9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jeMPh0Ok1O0YSyiT02ilTg2gem44bpYBi6U8PQOX2rs=;
 b=Qpzq6Y7W7VCNeBLncQ291laFUsPE6dllEhhogADy9wDEk0CHQnXrVFOJTfbUTwhjBh51HPCmXw1pHA0i+bT9yjYiUZvY1GhdO5YzFh5D0OJJmY4dUM+HgwL1CKJvnQM9cYqLmzg2hnralpJoufJ40j16JBWwQgIEMlXvibPWY98=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by DS5PPF8B1E59479.namprd12.prod.outlook.com (2603:10b6:f:fc00::659) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:32:38 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:32:37 +0000
Message-ID: <8f0b88fc-02ab-4af8-9087-0b6d1e590225@amd.com>
Date: Mon, 30 Nov 2026 16:32:35 -0600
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
 Randy Dunlap <rdunlap@infradead.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 "Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261123230905.13899-1-bmak@nvidia.com>
 <efd2b44c-9503-4b48-835c-75364069fa48@amd.com>
 <7a2e98b4-cee3-48eb-a885-d70f2eae2a41@nvidia.com>
 <1d9bca11-0f0a-42a0-bcd7-fc912c6e0444@amd.com>
 <692be2f7-634f-46cf-845f-40beea1fa07e@nvidia.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <692be2f7-634f-46cf-845f-40beea1fa07e@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA1PR04CA0004.namprd04.prod.outlook.com
 (2603:10b6:806:2ce::9) To PH7PR12MB9174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|DS5PPF8B1E59479:EE_
X-MS-Office365-Filtering-Correlation-Id: cef89be3-62b5-4c85-f58d-08df4f31d61c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|4143699003|6133799003|18002099003|22082099003|11063799006|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	yUX4rvpsfgqt1OuudZyArN3WXxHt92e+p+eUyC476ezoy6F8K3FDFinljTad0dR/2+f7+PWADVIE8NiTLFeMWVgamKMxKf2XsU/mdlVgLvHi00X++hz8Y7ZnAzb8CKQIf7sk60cLcGbzWuRGkeXQWTCUOZKOFRkjZXSXHZxXWxM1lY5waP38QsoNCuCZw6F4SQR2fBPtYHwQu0LOu5P6cYgu50S+K56gTpzeBsD511oVvcuecY9tIoLZYlba+/AZtEkPXpwMHSASM+jVrhb3chJVHtDX8U8fF7xnApSUSsmmib1kxuATjkMMiRPL1FJ4HIfY3RC1Osb2YySElV1jav2eNyMPyiI+I6VIISyL42gAV6JJ2PPC/IjP+alwMo4JefgsgtvUYU5i/250350GBtIYvL2Re7bXuZsbyRJ9g06ygzMSFlMzgkeqNP4DZRA97CEAHAAd/l5C/tNCCqI7r7jbyEZ1z8qwfBC5CMeMWcCFyZwa58Hp5XxHDO93Tny89+adDSzrNjWuYjZwZ9BlCG0FEiZ8JpS+9S85AKSQTnxoYgQJjn5gRv+wNuMiFbzcLu/BB0gbFzKxfKMMiXbXxOwzeBQtaJsVHaO0tFN43aply6Q9S6vja2iclz+EUibL7n9PqyhD6K12jnD3Se9BxWM7Pdew3uB6tVmKfBgRnj0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(6133799003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UlB6TWcvNTVHdXkrZWtSelpvT3lNbHc3TmExSGhNeTlTOVd1KzdMb09FVkVO?=
 =?utf-8?B?SDljcm4rMjNmaDBha0NGSEI0d0JqeTFGOXZiUHhNKzFuNUcrU0Z4VmRFVEJw?=
 =?utf-8?B?V1FjUG9mUVUwU0NIaDlwNExVZlJDbDF0aG9YTHpWT2dWeGhQYzJtNllSakFz?=
 =?utf-8?B?WDdURWtkRVNrMCtqeC9jSWI5YVlxdXpZVlV3V2lwZFJtaUFIaFJnRWZHd1VC?=
 =?utf-8?B?aTZZSHpxOEd5OFdFcTFud05oeHU0dE5JclNYYzEwVUFHd1FScjNmalNKdVJt?=
 =?utf-8?B?UFUvaEsyZWNxK05DYisxWkJ2MTd1MFVDNTdSaDU4UDVSU1pmQ3B1MGpZWGMy?=
 =?utf-8?B?RFoyamNMUnpWSjdMeUtGbGlrVENDM2JYS2NaMmdPV1IxNTM5TlZHKzJBalZO?=
 =?utf-8?B?bVlneHhQdVB4bHdZT041SVF1OGZYZU1DQ1JoOE1GellSeDZPRVY0Y3EyUXht?=
 =?utf-8?B?eVdnazErcEh3RXNTU2wxaU9kK3RSRTJyeThKK1NLZ2IyRzhEZ091SzRhWkRN?=
 =?utf-8?B?S3VxUWpXT3c4dFE3bHF6dTRGbnQ5dmJwcGcyaG1rSXpBTkxaNWg1QmVMVk1F?=
 =?utf-8?B?NU42S2JuendqY2FvUHo0VVhra2x3dDRRakExa1NKRUNSc1hmKzNYK3ZwRmZn?=
 =?utf-8?B?cTBVLzIxMkRXOGpzekNCQ1l3NmtheXNqeVMzOVdSWlhObDE1bXdlbXcxdTl3?=
 =?utf-8?B?cWJvUkxnU3Y5QUlNOUtEMzNuYlh4NWNiTm16Rm1hZHN2VHNad2VINXA2WGtz?=
 =?utf-8?B?TEdic29KaFNFZnoxZFhzWVI0Uy9QL1dhNUpJWnp6ZHltMFZreUJ6VjdaTFhJ?=
 =?utf-8?B?SllaYlFvOXIrdDY4RnBZUEV0cHRvR3ArckQ2d0krazg1MWpkNVV4MFJkRDF2?=
 =?utf-8?B?cWt2S1V0UW5EZTVMYkdoL2c1NytMUFQ2OGRVQW5pUGorUTMyb2lrV2g5OVgy?=
 =?utf-8?B?VXdwSFJPdjhiK05sSWIvVmRuMkY2VVRzMi9YaHJ5NFNoRzU2WEc4TFRTR09Q?=
 =?utf-8?B?YXNMUFhpMEZyUlRUNW82d3NoWDlvQzh1L280YTNnSkRlVzZic1hySmFWTkZF?=
 =?utf-8?B?QzZxS29BVnpwZTlSWE9pRktKSXF1Zlk2NElna3I1OEZub2hYY2hwbGozM2F2?=
 =?utf-8?B?UCtPOFNMdHhTUG1tQTFtM2pRNGN1bSswbEE2WHgvZXB6ams1VFBpWm1rOFRy?=
 =?utf-8?B?UUc4OXA3cEJySjhIL0VTbitYSzlBbXJPQ1ZMamF5QnZGZlA1YjFYUUl2TURP?=
 =?utf-8?B?cWg2UFByY3E2WGtYOVdsdWludnVPRUhsdldOdVFyNWtoaDFIUUJlNVNldXpi?=
 =?utf-8?B?RHUzenVFWitFU1hESWdLU3JuajZvM1FpM1JxeWRvS2hGK1c5c3ZCcURUM2JC?=
 =?utf-8?B?eHBpU25uWXEyOWxML1Nwdk5tMVFDOXdtaERjOUFHMUE0MDJNRG41cTZybytu?=
 =?utf-8?B?RVB0Yys0NzRlcjFEZDRIOUhqd3U1UWMvOGlBWlN5U0xKOHpmOGhtUmJ1Q0dh?=
 =?utf-8?B?UENJazRzdS9jR0ZxcTExUHVwRUNDZEVWYSs0dDFUdkNqK1kxVnBFdUxLUnFB?=
 =?utf-8?B?cVpJTGFDRUJ6a2FXc2ltblVWZ3FtOFVYUENZSlRXMVlWQU5rcGdLM1A5OU1U?=
 =?utf-8?B?RGJUNGk3M3ZmdTRsTTdHcUJuOWZRNjhqcnppZEF3bmlYVkZzbzNMblRKRjdD?=
 =?utf-8?B?ZFE2WVAvN1IyU01CV0JQVGhtNXZPRm1CODBkb01EY1ZiTGdISlRIR3BXM3RF?=
 =?utf-8?B?Mk9tbmJibzZUSE9SUXFzU29EOEF4dm9sTDYwUUMwQTIra09KVmR0dXFEeE5W?=
 =?utf-8?B?cHlVZTNMbXhIaHFlY1drYnJObTd0bStFUllYVHcrY1JwRnpMR1RDa2dYTEc5?=
 =?utf-8?B?Z2hVazcybG9zMWtiTFluaXhmdnlSc2ErQVdoc3B0a213MTBMZmYwMkJiS2tV?=
 =?utf-8?B?TXVDQ2ZsNTdKOUoyTmIzNEplMFUyWFJNOVBXNFo5aGQ4dEdYTVlEOS85dkla?=
 =?utf-8?B?U21iQnJCUzFOdldiNzNaVkIvdEpORklKUDlXcXpncnpaWExZZkR4anA5eG9y?=
 =?utf-8?B?QUZqYWl2V0JER2JCZXNuNGFtcHhHQ0gvQ1BFb0RPd2FwUTZZNW44aWtQTmtu?=
 =?utf-8?B?elhwNkdsS2JTdWl6bkNoRU5lZm1kNzB3YTk0Y2dHZXA4ZCtyVlVuRmhSd1RV?=
 =?utf-8?B?YlQ3SzVBVHNGNjNXL0czcXRZTG9MWTZKL05GYWZuODU5Ny9WNHRMaUJiN2FW?=
 =?utf-8?B?KzVKK3doWGEySkxhOXVOS1g1c295YVNqMmxONjRaVWpkU0k1K3hoczNDdzVq?=
 =?utf-8?B?UjN2S0IwRlEvM1ArZGoxSUVwbU8rRzlqNVpxa3N2bkZpNzlKWmFNQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cef89be3-62b5-4c85-f58d-08df4f31d61c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:32:37.6980
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6NlZvZfd1pYuCNcR2bnJsYgHpnNPSQwxIXVW2x8w2B/fB2/WejeOGHnWeb9DSTNW/YI4AA5nd+eKHXcbDtMQqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF8B1E59479



On 11/30/26 15:53, Brian Mak wrote:
> On 11/30/26 13:49, Mario Limonciello wrote:
>> On 11/30/26 15:46, Brian Mak wrote:
>>> On 11/30/26 13:14, Mario Limonciello wrote:
>>>> On 11/23/26 17:08, Brian Mak wrote:
>>>>> The Dell XPS 16 Creator Edition (DX16263) is an ARM64 laptop based on
>>>>> NVIDIA RTX Spark. Its firmware exposes the same ACPI-WMI and SMBIOS
>>>>> interfaces as Dell's x86 laptops, so existing Dell platform drivers
>>>>> apply to it as-is. Today, they live under drivers/platform/x86/ and are
>>>>> gated on X86_PLATFORM_DEVICES, so they can't be enabled on ARM64.
>>>>
>>>> They work as is?  How is that possible?  Is something emulating the SMI
>>>> and SMM mode?
>>> There are two backends: SMM and WMI. The SMM backend is x86-only and not
>>> used here. The firmware on the Dell XPS 16 Creator Edition handles the
>>> WMI calls with FF-A messages. This makes the necessary drivers, like
>>> dell-wmi, work mostly as-is (minor tweaks in subsequent patches).
>>>
>>> Thanks,
>>> Brian
>>
>> OK, but the dcdbas and rbu code is being moved too.  That shouldn't stay
>> in drivers/platform/x86?
> 
> All of the x86-specific mechanisms should be gated behind CONFIG_X86 (or
> similar). I moved everything together, so the Dell platform drivers stay
> together. If there's a preference to maintain two separate directories
> (one for arch-independent and one for x86-specific), I can do that too.
> I'd like to hear other's thoughts on this too.
> 
> Thanks,
> Brian

Ah got it.  Thanks for clarification.

I don't feel strongly on the eventual location.  It should be up to Ilpo 
and Hans to decide.
