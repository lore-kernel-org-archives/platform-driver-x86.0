Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133280;
	b=ZXWfZON1Twq3FRvxwtl+0E+OWT7luTFbgAdYRCNtfHcWts4/t7ADdxwknmqX3wiwABeH
	 aUEe94Vxxudrodt9S6NUZhFLc2iZjHLxl6gqrl5KsAVs7jCJiy0QUrFyF5R931nqSadL4
	 4v5ffkl1pj9AVrpcMwXJY81VXYg1K0jt627ZhB6x18xiGk2M5FqW+3SzscXTOKGvUdNGa
	 CMH/E5qPlvul231N2vzLmJ3GKiVKY+YozYSECSeWPT3ZEkF1dRejLoJsVpUZpWii/O8QD
	 Fkw5ZgRIpe+sIPaDaSy1Bwux//XTRVesHOvRorDC//wPh3KLDVMFf9AOE1FzyH0k4ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133280;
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
	bh=PbkfYl5ztjNcj0YWBxWc33ZtDUOw19XpxXlXgmhvz6U=;
	b=HIhMOZPA8IJloF0p0XJJ+opNfy7Q6UoBb2+1lccw96NbwoWobkI4UmRILoxXR5HSKYDP
	 0En6cUBd2M1/GstHYNxKZJI0bS1S06zfbiTsL07DGKB0REx8XjDIuhsOrU9a4SRtZKD/E
	 WNVtEwD1vEJBsTIMk5OInRAk42nsMCih+4Vz+RLqd7aAbQjtz+wYTBLADDcWejlymZFjf
	 YeJi9IAvtH1+YK1xU/aGPURHj6cH0oxw2K39CfUB/dCGM5ZfFLXuxO5gwowNC2zqolEV2
	 roWv0rhhQYuTSsevj6Fx/4q+c7AX+2LfzkGThYukC119gH72MAdganl33e55S40CzZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p6lXiL7P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011063.outbound.protection.outlook.com [52.101.52.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54588606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 13:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54588606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p6lXiL7P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vYGLdZZvMgKutfEcuGa/nHzOmjBv51T5XWBMM7KfTaW6f/xONwMWUXlJ7phpYMLGFYHO5BM8dZQdONgDM/pjSf//7GduSKFDWmu+rqfv10u+wgNsXiy18BV3EDxYLumQGaQxMySlipKL+DrslG91rzBcg97ucKyswctiDLS440xoddTZeCTDaMR1u4yIbN/+lM1TMRsRzVDwRZGBULu1L9QOPJUHi4jr01jv7QHBJzddj1bklBjhIz7+JnlZVoyldpfOcshKGRs2jHV08Xv9kwLvOmVuf0rKmpo3lepkE4zzokMqZrbeMsDGUvGSp/ASdgd5pxkmUh/N8p0n5Z56ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PbkfYl5ztjNcj0YWBxWc33ZtDUOw19XpxXlXgmhvz6U=;
 b=v32OB3k92q44TFxMceRopb/KU0/44rcaXkMBA2ddKBQfcB/XWzM1fVXAR/Vegji/Rf+li1EEFz77X2b1PoS90Rm7W3IPg57oprYwHh+7vmwoJgMnazjHBhUhayDrSmP5sZpfKq5WhRxzCJ3N6ZKMRxbpz3wx6tTK+h0vIZrsKL7N+B3PJZvKDkRy8GL5xyYs4phTjWITLzSzd+9Yfh01bUt+z3buTcEtsGpgfAi+kGvIFAO299Q4nSYIVIFqSDPjiGDHOSDHB7QLV6Df5AOwea7WULBnDAbFvRMjtckjbEfeF9iaoZ5xjAFAs9tNkSjO2aqejdVzQJxPWcWA8I2ADg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PbkfYl5ztjNcj0YWBxWc33ZtDUOw19XpxXlXgmhvz6U=;
 b=p6lXiL7PV5gK6z+FJA6MmdnXQrBqYTlO6A4p3o2oTQWnxhffP0C/+STt/ilge6pFikFCxnKR5tJmUfLAmwzvIpSOUU9hWiZc2ceocevVtLy2bS3B6JdPjd9d9qcK99FkCmGhtapSrqay+vI8yt47zhmIEs2upPsdpvHw5wapf20=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 (2603:10b6:510:40f::24) by DS5PPF7856D51FE.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::654) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:54:34 +0000
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235]) by PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 13:54:34 +0000
Message-ID: <301d8a17-4130-4955-9598-57aa5444acd7@amd.com>
Date: Tue, 1 Dec 2026 19:24:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/12] platform/x86/amd/pmf: Add 1AH_M80H support
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 Patil.Reddy@amd.com, mario.limonciello@amd.com
References: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
 <ec87a2da-e783-bf9d-dd17-15208850fd6a@linux.intel.com>
Content-Language: en-US
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
In-Reply-To: <ec87a2da-e783-bf9d-dd17-15208850fd6a@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0062.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b8::16) To PH8PR12MB999319.namprd12.prod.outlook.com
 (2603:10b6:510:40f::24)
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB999319:EE_|DS5PPF7856D51FE:EE_
X-MS-Office365-Filtering-Correlation-Id: dffa423a-19e6-44f1-aae2-08df4fb2a15e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|3023799007|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	D6qFysQ2aRMwQQGhLNvkM0AQEmNuBRb9K18qRwTStEAiQgiC9dDTiMHmu4c+VV0++vioOgw/LU3AWpgUNsC8P5aMI7gINw2MpTZ0ytx2Kop3utBo7pftn+DKDkIce0el+iHm6EpTt4rMMZqH/e7r2poo1QId/yG4Es5hwBwa6nDc8Dp2rFnuZnFq4Nfv81/hWyRQrk772EUkr3/r0hKF4X2sug5gEZIV9Ly7CQ+4x1y25oOy47vscDXklxN3KwGcghOobQx7iBh/S+ccFzon1du9AhPVKrBhvm+ai4UYw7zcYZ/sNI8lMjGLwFqaig0pZOrMfeoj86glyNnr2p8yHY/ZsFuADY17yh12tSerdZvsPraDE++ZZQIVY1B8VObwUGGSHnHcuuuCmeViC//JRpRDkxwFmXTO7W0oJ/WQd8E89/+AB597mphcZUd+MnGXYfxZWOmEjeo8242Ift5398MW6BpoleVlhn/8zxTR5kUUo/Bwr2mJ+AhEAoiDIboMzKq/gx/Lr0GQ5AD2b50TjCu6fxyM7wqjlD4ZrZ1DdBq1YY/i+Mi1TZAfJG+kaNAwpkJPO2I7LKP4R5Cuuf76FIBM/fYgsw8c687GsKY+oMrkB8SqlEA5RV11x3p5JuHQt0vPuzWJTQm7iiSfKn3p3Un6ZoL/x25C9c/1AnNK75Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB999319.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(3023799007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NC9hdS83VjI3TlpVTVNCc05Na0YxQkEwN24zOEhRc281RG4reXArNXIrWEF2?=
 =?utf-8?B?WmkycVlUaVNXeEc0MlI4eTdCU0NWZXNEVVlCMmk4S3JrMk01U2xjSVQrdVVH?=
 =?utf-8?B?aXZ6ZzdUbXFiSnExT1lhdFNYaXlFWkw2RE0yVzdTSytxZVcreURsZDZEVExu?=
 =?utf-8?B?c1lMc2cxbVBWL29XdzQvR0RaZWJsVGthaVpOV0xGUWJ4dTdSek5ad01ieVNi?=
 =?utf-8?B?dW1pTWZnek0vUnlncFZKaHpwNWJ3MXprWGI3aVFmTHV1aitRNWd6aG5zbHNE?=
 =?utf-8?B?azgzRlFocGNpQ2Q5WTBVdmRBUHh0U0ZxbDJxSGp0RWptSmlCeGtwUE9oVTZm?=
 =?utf-8?B?cDNUQjRRZ0x3RWgrYk8zQ2xKcGVvekVMd3ZVeUt3MC9CKys0c011MFlMbDZK?=
 =?utf-8?B?K0pxd3ZLVUhyKytzSU5OT0VTQ3pmVXdsbnptNlErWGJQMnE5U3pUbFY4NjQy?=
 =?utf-8?B?MEZlOTcxaUxTeGFNcnZyejNnb29lVEpYZUh2OEhuczR0NTFJSTBuWlV1UVo2?=
 =?utf-8?B?QmZmV0RpbE9vbE5GeWFKcVNRY1hTWlJiZWRqL01OQ2IvaUtrN21kSlVUcnVh?=
 =?utf-8?B?bFpRK1l2aUlORjRSMEhIemZKOGJvcnBTWWdLRkZFNGdyNjFWclNvOU9QY2NS?=
 =?utf-8?B?WW0zQStOSmdLRzV6Qi9GUmNyK3BkYmc0QThtTDNsZWFQUGc0dklTcTFjdzlt?=
 =?utf-8?B?cDU5VmhxUGR4c1F3dG11bHM4eHRpTzBYUkdHcm9iZ0RLVDd3R3JkcnNiZHlY?=
 =?utf-8?B?MmR3VDEwNlNGcVBMU0MvNVNTc0kzWXA0eDgrb0ZtTEhUYlNsZW1jMVBDT1p6?=
 =?utf-8?B?a1F4WEduOXRsbk1OS21XNFYxbGZWZnhpUUxiSVAwaDRROExjNFQrVElaVEV2?=
 =?utf-8?B?ZmFCUmNsY0g5aFlaMVVpUkI1NDMrWUs0VXUvR1p1cmpOblZaOWdyYUd3REYx?=
 =?utf-8?B?M05uZHRKS2NHS3RNbFQ2TEhneDFvM3FYS2R6cytrdEM2d0pKcE1aaS9yYUZo?=
 =?utf-8?B?Z2dBa1lGeXYrNVQvV3c0dWNnNHdSalVYRzRkVWxiek1VZVlidWVQQnpuVGcz?=
 =?utf-8?B?VDJET0xZZllFQnI2NEsxTFA0Q0ovOUs4d09xR3JUT25aMGpEb2QzMmNHcGln?=
 =?utf-8?B?RGd6VU5yclE1dTZMNTdyTDJVVVg1N1hGM1NUa2VNdUtZd2JKbmdNSUJRL24y?=
 =?utf-8?B?b1ZyeFRSQ2lrMnJONUlwckZSb2ZiYk42d0J1L1VPVm8rUWo3UEVNOEVlaW1D?=
 =?utf-8?B?Z2pWeFJDUngzb3FpbkpnclZ2Ump6M0szWnZuWW1XRVRUUUdhcEtCdzhvbng5?=
 =?utf-8?B?OEZRWVJxK05OaWxYYUZuT3dnYlg0aU8yRVZsYjRWclY0ZUo0RWFFN2RWd0to?=
 =?utf-8?B?dVFTUytXc1dTdkxWclQ5TnJWaEhrZzE4WmlOSnJQbWlGMXBWdGR3eGNWWEJ2?=
 =?utf-8?B?L2xEbUd2cWh5V3E4T2pmeUdaQVFPSFZXSTJTU3lOZHlXQXNmYWJNQTNJQnFj?=
 =?utf-8?B?Q3Jwd2tMK0Y3R0xRU0RjQkNtMlFYZUQ0YUtwM0RWNjBkR3BCeURsZndhRVRZ?=
 =?utf-8?B?TDdUaXF0M2lVWEE1UVJTTXVwKyt6SVdaSkp2QldVQlZ6czhkcHJMdDE3Ly9H?=
 =?utf-8?B?YU1NMDVDai9oT0lONnp2a0o4Tk9UQ2hhNkdXUjVpaVF6emNLbUxGT1k2VlRW?=
 =?utf-8?B?TFNOZERMckVVbUhGajR4bVVVNUxMbjhzbTdZOXl3NFNvN2MvWmlPQnV4MnRw?=
 =?utf-8?B?WHRLdUN1cDlnV3dSbitKZXR3OCtTY2o2Z0FDZVo1eFR2bEk4RmtnTDQrblJT?=
 =?utf-8?B?V1FLMjZzazc1YktLTkFDMTlLcmFiQ09yRk1CL1RhUXNsYmhxeThhRmE1bmsw?=
 =?utf-8?B?Q0srVzRlYzBKQkxMOTVDc2g0MVNsSkRDY0pOOXRYUGhNS0RmMUdUUm9uMlZa?=
 =?utf-8?B?dERzUEtzaVBRRm9XWXlSNll2SDZKMWMrOUpnbkhqN2Zya0FJU0dXVzY2MkFw?=
 =?utf-8?B?NTFQNzcya3J3Z05MclpWb3ZoVlIvTjEzbUswTDJEbkFLdDZNbWZGTi8vdGdv?=
 =?utf-8?B?YjRXeHVXcjBFbCswYmxRTE9PVmZWYWRxVzBFSkFzNlJuUkRxWkFmeUUvbHJW?=
 =?utf-8?B?ekJEZ29ERXJaazFUU2JiaGNreXcrUnhwb0QrZWR2VWZyTmRRTGdBZk84eVBK?=
 =?utf-8?B?T09TM21XZEh1YkoxbUNnbDZLd0ExRTRUZWluWFhRZTRtbkpvTm5YQ1l2amJ0?=
 =?utf-8?B?OTlkNkFadUJueGl0QXY0MTJ6cWtpVUJEanFDelhpUWlEeHY5dFdQcWoyRGhU?=
 =?utf-8?Q?WsEnWlCs7ZKjh8YUGd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dffa423a-19e6-44f1-aae2-08df4fb2a15e
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB999319.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:54:34.1109
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pCwW6wwJXH2oj4oPhmfdfUnFmKxT2PNNtWiVLDk87t1nDueAhvrP7CtZoKGFmSoz1/iGpJ+3HQnK20KxiLwhHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF7856D51FE

Hi Ilpo,

On 01-12-2026 17:05, Ilpo Järvinen wrote:
> On Mon, 30 Nov 2026, Shyam Sundar S K wrote:
> 
>> This series enables the PMF driver features on the 1AH_M80H platform.
>>
>> Patch 1 fixes the clamping of the Q10 accumulator values.
>> Patch 2 stops sending the legacy DRAM address commands on 1AH_M80H.
>> Patches 3-4 move the static slider handling to per version ops and add
>> the 1AH_M80H static slider support as per APMF 2.03.
>> Patches 5-6 add per-platform TA ops and the signature size handling for
>> RSA4K and alternatively signed policy binaries.
>> Patch 7 uses the system state enum in the TA policy action code.
>> Patch 8 adds the Smart PC builder support for the new TA.
>> Patch 9 remaps the metrics table on resume.
>> Patch 10 passes the custom BIOS inputs to the TA on 1AH_M80H.
>> Patch 11 shares the TA policy apply code between the TA versions.
>> Patch 12 extends the custom BIOS inputs to 20 on 1AH_M80H (APMF 2.03).
>>
>> ---
>> v5:
>>  - Rebase on the latest review-ilpo-next
>>  - New patch 1: use min() instead of min_t(u16, ...) in the Q10
>>    accumulator helpers, which truncated the value before clamping (Ilpo)
>>  - Patch 4: drop the fan index handling from the 1AH_M80H static slider,
>>    the existing v2 static slider does not set it either
>>  - Patch 8: report a TA init/enact failure as an error when the TEE call
>>    itself succeeded, and pass the skin temperature in centidegrees
> 
> This looks better wrt. ops.
> 
> Checking out sashiko's findings, there seems to be a bit more work to do.
> 

Thanks. I went through the sashiko findings on v5. Two of them are in
the code added by this series, and I will fix them in v6:

 - The socket power is built from amd_pmf_q10_acc_to_mW(), which clamps
   to U16_MAX, so APU or dGPU power above 65.5 W gets clamped. I will
   compute the value without the u16 helper.
 - The v2 TA init/enact clear dev->shbuf with the policy size. I will
   clear sizeof(*ta_sm) in init and drop the redundant memset in enact.

The other three are in existing code that the earlier platforms use as
well:

 - amd_pmf_load_defaults_sps_v2() does not check the return value of
   apmf_get_static_slider_granular_v2(). The new 1AH_M80H slider ops use
   it the same way the existing v2 ops do, and the v1 loader has the
   same pattern.
 - The enact from the periodic work and from amd_pmf_handle_early_preq()
   are not serialized against each other.
 - The util interface reads the shared buffer without holding the lock
   that the enact path uses.

These are the same for the v1 TA paths. Since this series is meant to
add support for a new SoC, I would like to keep the fixes for existing
code out of it. 

I plan to run sashiko once on the whole driver and address all the
flagged issues for all platforms in a separate series after this one.

Would that be OK with you, with v6 having only the two fixes above?

Thanks,
Shyam

