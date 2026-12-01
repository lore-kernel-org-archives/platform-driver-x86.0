Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140764;
	b=V5t6yPqkn4BS0NBOrcZJrafdjYUS/AMgih1Bd5mc8EgPqW4fru3pYYrqwPoHSkImadFr
	 69O1T8/UJ1jyT3ZXfMcrX0qiZvfKx6CtX/7Paa6Zy8PFrf6oNKayqzgsv1ktqkgAWtf/l
	 5/sjR78xLZe4bDCRbSivj0pe8kjtSFr913SUm/qLetdfmQo4BoKR6QP0R4N+BHk9ifr5J
	 bu0WPJJT1ohU+27WSSF4px6maHqNkicdGmEQwBIofhVhWxM6kkD8M2WcnAlRUhptxY/R8
	 MOjUIjfFzyIEUoIDSWEoDoirzJtlEuBdz7W4+OZNmWiNLkzJTbefNCmOr5NypNeovWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140764;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=/OCWznIbgd2hiuPNY8FCfBQLcAuxoxmf/gWj8rivnLw=;
	b=wuG+9ExDMzVBo0gaXFsDS9hN4LqPwmYaiPfkMIOWjirZBt4wXpXIaQ+TUvFH7Sq26SP6
	 PzqQvVYqVlOXH+gCd+juLWgRSbxqx4+5o5Yoo82tPnNgIzpUYQRzrImRG3Uo6F1gfLJtB
	 3FWZJiROgRWXD5bWVL3kLtf0b6jcFybMAZEbOmZjbEH2am+2QbD77NZ0atSKW0hk3myH/
	 Wnh5jCGGFOnOv1D/dmYtFlAU5OSbeJ6HAW5d0arWzFqggkplI0tWSi5gxwRGvevOIsosY
	 YBsDva7nCP6okcCCB642K4uo8/l/pPKvLnJ5+COCRtjTqSK9euZ/LeixYevaRfplDOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cWX1FZsI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.35
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012035.outbound.protection.outlook.com [40.107.200.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13AA606A320;
	Tue,  1 Dec 2026 15:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cWX1FZsI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aByhIGVO8x6rLrJz6VjkNsA4z/3H0hK+bRznMQDOItVMwEMRr9fnieLVvHIdUWkzW9kjwdxY5dQ832MapH2frnrWukjbt+8xaKnrQ1/TQbilfbe333dXwnkW4HuWFJPtEGKoRc3uT1gt7IXPY7pVPy7smAK4C/KJ8OdJcY75y3z1d0p7ysfxNfPNAK/Ar8LVhLN5CDSEvbULdneuwW58Zmjwr+Eq5trActqU43X3R0COgaPEYxhirKA1UHtN01I4Vqnww4GNAMnmFjZlVsTZ0UHAvafuJuPx7pqVxSstXASqmeY7zRqc43bdcWwo62AYY/+hHlpkjwvUAdIqOenWFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/OCWznIbgd2hiuPNY8FCfBQLcAuxoxmf/gWj8rivnLw=;
 b=xLxQOqjAbU7Le8DVT8YGFoKSL5f9lZ5caZYA1TlEqirT8yShXy33byKDt9KtgMoNce5maS9miYSnetBTxQxgrKZ7FjOyyALK2VDbgs4Fs/3Jl8rCKQTrSPmZ+RUzrTqCgWaE76PraRHjWRvO6IpbAsfOWDzLPpiYzTTrQWdGXIzu2Je6XEeYZJAdDm8Nqmc6gpSjsO6ZolhjJ7YFe1BXLcBBJmOOz0cTKuKO54hZQyQs7PY2j8ABNMqgDBUmWmk6CKzbPXj591OjHm5Lia1FoIbV9C0RYnQnCLSqTq2e37k9kTuKgsP5KD8JZQb0vJQXagvnWYpLM7faVdP8NCdIDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/OCWznIbgd2hiuPNY8FCfBQLcAuxoxmf/gWj8rivnLw=;
 b=cWX1FZsI12sEP5X9ha/1a7AvSXM4YGk2nS+XfJRBPhPhTkw2DmMO9r105x4rW6vNztaZDvq/JLSlh7AdPn33YQsuGG3w2WhFqWFVUVMHMVH8fbpsu+gm6JtqSIDeQhGPweNp7L/V0Rx/NJnDpnJb0EBpaANcWsIxfh6v5qlpjkQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB7325.namprd12.prod.outlook.com (2603:10b6:510:217::19)
 by PH7PR12MB6955.namprd12.prod.outlook.com (2603:10b6:510:1b8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:59:16 +0000
Received: from PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc]) by PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:59:15 +0000
Message-ID: <c3502cf4-dd52-4f5e-abe0-6cafcbccc6d7@amd.com>
Date: Tue, 1 Dec 2026 21:29:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox
 status via smu_response
To: Mario Limonciello <superm1@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201103102.601993-1-muralidhara.mk@amd.com>
 <20261201103102.601993-3-muralidhara.mk@amd.com>
 <9ae46fbe-ebe0-46fd-8f19-56af2a329e61@kernel.org>
Content-Language: en-US
From: "M K, Muralidhara" <muralimk@amd.com>
In-Reply-To: <9ae46fbe-ebe0-46fd-8f19-56af2a329e61@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0290.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::17) To PH8PR12MB7325.namprd12.prod.outlook.com
 (2603:10b6:510:217::19)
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7325:EE_|PH7PR12MB6955:EE_
X-MS-Office365-Filtering-Correlation-Id: a0ff8ed8-1dbe-48df-d176-08df4fc40c41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	28L+MJQ3j+2Y+NNoRTfb9h+mgfoceu8f7RA+Qn+Y5ZN3KNLOjk/hwjDrSV/iNxMDz5eYZVE2B1UTZCC5ineFkeSud317GUDz43kZA//aS+J8xKLdV3edHn7Bl0g/8e7Yp7a+S/wqvXF5YdyezKfmFAGAKNd4VOl4Cdevytax3pJGS+SN+S9awhyGguNBQitlIfF+WNElMRUzpTNphEkpxXimkoqfZ8wfS2oYyaetH0/v0yXbAH4DZshnARE8qGZrueigsBZxRNqaPfIXXqsnAAF95wuDPM5DsOgIMiR5o2MFG/Ay987NRY+GbsPyWYwdhxJMeYSUHNTJDMHVE0ZAcMj7x6ITlRDucmPmXdmSMphnVUX/McP8fM40dABdqfq+aMeIj8JiJvELTiF+kbZ65VO9PhjhQhEVYYxZtoMFdRMrN9KFnk1ZtgbaT7ayOqKZGFEczQP4AFf8EVDeVPo1p8oH3sRfxSPGHwO9EaxesyTP/ZoU4i+t3ijHImojWKz1h7JNbBwqLHhsSutw7PNZ9y0kwe4T1SjLethBBOIUU6BDnSGcJvcjHjSK83EFGpsUzMunOhpbN123Fp/qecXN87Vtst79ZWA9toxnSi+8wk5x6lsRwwBItxv0aYbGSYxtO5cm+6y3BCuxA8CPUHNyaOhKFHO5buel+FAOMYj4s2M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7325.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ekRBVUg0N0NuaEFwbGE0ZHdHRzlIM3hZN1V0eklFNmxyQkN1aE04amVvaHFP?=
 =?utf-8?B?OEx0a3JRVEhid2lJWEl0a1h6VmVaa1NDU2hodE1DTzdKQ0N2WFJ2ZkZmbzVi?=
 =?utf-8?B?a3djd1JnblFoYldCQk5SN2grY2F0WDArTVpKUWRySFlxZWJFMjVzbmw3alZa?=
 =?utf-8?B?UWFRM1pia2k1TjNKTnNpMWk2YlFTcEhLWTVzdXBWQVhTQ0szbS95c3p2aDVB?=
 =?utf-8?B?T3AzaWRjQjlNU2duY3NNREpEaGk1Ujc3ZWJYdVQ3Y1NDMUdQV3Y5WG5BenBK?=
 =?utf-8?B?NHBaMWhuWmlGTlJjeWxXUG1BeDg1aXIxL0Q0RWhZRksxQ2VhdWxuODdQRUx2?=
 =?utf-8?B?RGNWdjhpMVlsYjZ4R0NQT21JMDlyS2JYQXdKdFpmOWEvK1gxK1FvUkdadFNC?=
 =?utf-8?B?dXdwb29sV1N6Qi9YaG45TTlKRXEyOFh0L2FDRDNqNjAvdCttaXJWckJ1anZO?=
 =?utf-8?B?emxQWFRFcEdGZDR3WENmNGZFT0ZrZEhzYnJnK2IxQk5QVVRMaVFONlgxdm5E?=
 =?utf-8?B?YzlkTk1FVllzSURtYnczOVZCZHNZaDlyRWJXc0JVODliS1B0N1lWTlVZWHIy?=
 =?utf-8?B?MHh1a2dycGZGWEs5ZVplZnFMb2xTa1R2c0ZrTkZCaXV0cVBjVDZCNjdOTktw?=
 =?utf-8?B?WVcySWU1TVpxR2Z6WXR5RkpjcS9mUUI5aFEzWkFyWEViVlV5eGQvUWJyL0Yx?=
 =?utf-8?B?Ukd3cENmNHhqZzlTYXMyNlU5SHBQUGdMLzM4NVpaTDM5UVJkdm5JSXNQTDZX?=
 =?utf-8?B?THExYWNnMTJqOGdjWTg0dmJXbG8yeUVYRURIUEpML0plWlIvQzJTSnJYcWR0?=
 =?utf-8?B?RTV1ajZ4dzN4NVBpQlJSZDVxN0x1NjgxQkZMdldZc1RVOXduRzZ4V0UrWWRu?=
 =?utf-8?B?OEVURnhaWkdGMXFXK2w0MGN1cmUvRW0zamltREE4djU5NXRsNGNuWjFiQ1Bi?=
 =?utf-8?B?ZVRMK0VMVlgrVFhsWWNBRlJoNjVkZTVibm9ETm1MWGFWSEJJVlF5cklpRjRl?=
 =?utf-8?B?cm1YeE0wM1BneHNkT25icUQwYmRqTk54Qit5S1U1SDhieVMyMTBxQXZtMW1h?=
 =?utf-8?B?ZURyZFJXcFZzUzNwNUdiaWxpZTB6eGxrNG9wczUvd1cyb3dvWlYrRjV1TlE1?=
 =?utf-8?B?a3RLcnZZWSsrUXphUXl3cWpqQ1Z4VzB6VmkxVlpQRk1rQkJmMWpKT3RjWGdD?=
 =?utf-8?B?OWVzdXBkeTBBbkpoaHN6RThpNGRlbEFCVlJzc0NUUkh1ZzJTb1RqTzBFSXBN?=
 =?utf-8?B?QVRVYjNXeW5VZWl6THE5RUFDaVlSUmRzNS9jbTNvay8rcmpOdmtGM1ZabVZB?=
 =?utf-8?B?cTBjRGhNSFN4VVhqamh1NkJsS0Q0dFAzUWtBQzJ6cFI0SUdjQnB3RlpHZUdv?=
 =?utf-8?B?YmxZb1VNemhBenp5MGhXSHUrVDE4ZU9abU9yQVc1UHJGTGFYVmJvUmJsN0R6?=
 =?utf-8?B?NVdzK20vTUwremhiVkFCNDlGSjZWTEI0U1RVUDZleGpsZTk0YXRiV1dEVzQx?=
 =?utf-8?B?aGZVZk1STUlpdDBnR2s4bjN6V1I5SzljZldBeW5paXVVRHBOaHZ4TVAwWEov?=
 =?utf-8?B?RlJkS2d3aERpRk4yRXM3MHRPL2k1azAwQ1Bja01UcG1yQ2p5d1dqR2tQTWZ4?=
 =?utf-8?B?aUNiY3dXQTJGV0lqWGpIZzhxWUFSUkthZmxXeEJIR3FBSHRKdFF4T1UyazRL?=
 =?utf-8?B?TWF2MEpGQ1V0bm44NGxzS21rZWVvemFkKzd1K1EzT2l0Rnd2QUFIblUrbFYz?=
 =?utf-8?B?MzhXM0lzbmhVajBQVXBMbmVxUWZMVnBKanJwdWRld1gvMHpXQzUrZ3crRTVC?=
 =?utf-8?B?L21pWWhZaENPRWVMVTlNL3pkd3pyNDFGZUdGbnQzL2cxU1o2TGU2dmdwL1kx?=
 =?utf-8?B?NGlwVDFvSlgxSG9tQ0xoeHZTZFNBdnJkTkc4a1pIbWlJbi8xeVlIY1VKeHRG?=
 =?utf-8?B?aHo2MmI5Q1Jjc2o2U0d1cXJad0JlN29sejA5NFJCcSs5c1g4RWZPWGlnUUdm?=
 =?utf-8?B?YzBJbTN0UVlnMzZ0ZHhTaGFkY0xYQWY3WmM0WE56WnVVODYwTDhtZE9jZkh1?=
 =?utf-8?B?VmNkdFVtdDhERnZ0QUtzMmJnTyt3cHNUZjlZbG4yVHVwMmZQZStqWUFDc3dm?=
 =?utf-8?B?WVkrVkRqMWxCZlFsdWdVbWVqNHVLTVhFOW1zM3NLdEVPc0IxNmZmQW5zaUV2?=
 =?utf-8?B?RWFUT014NmQ1eUVlWlVJTFc1ZU1oWFp1SGV6dzBGZTlpQ2lmZnlNUU0wT2Iy?=
 =?utf-8?B?d1B4R0ExY2dmMUUzVGxPa0ZVdENXUlVtNjFyaWlJaG1qTWsyTUpDS1FUT1B4?=
 =?utf-8?B?U040VWxwS1Q4c3hyMjBqSVlXbURBK3YzTkJCcXM5YkFDWDJidFB0QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0ff8ed8-1dbe-48df-d176-08df4fc40c41
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7325.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:59:15.4582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LDt9E0xL0dRujMvAPp3eiqM7VGUgWmsHCLPSBK2XBUBq/hr5KBk6ODxCAEHbCc90PvmuRxgb7IqBVay8HtciwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6955



On 12/1/2026 8:10 PM, Mario Limonciello wrote:
> Caution: This message originated from an External Source. Use proper 
> caution when opening attachments, clicking links, or responding.
> 
> 
>> HSMP_IOCTL_GET_TELEMETRY_DATA is now _IOWR, since the kernel writes
>> smu_response back into the request struct.
> 
> Isn't this going to break userspace?
> 
Yes, keeping the ioctl as _IOW does not result in any functional loss.
I will revert this change and retain the existing _IOW definition.
> 

