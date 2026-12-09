Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849038;
	b=LKbt99wIF2SJp30upSgN/seXB1k5hUXyWiac7H3RZWjVI40gQhr6X+ZBz+K73WPdzkhR
	 1WEmLQU997qZWfuaPaDxVATK8Eh87tjI+Xr3LCuwHEyTZslVIIm/8ZR32IHiitp8hAP+L
	 zL2G0y7hIoz+LVJSNWvkRqVyLYacfzsQkia1I9FAs3jLEXpMWAZAFAcssz8/v3QaLLCKu
	 xc+mh7NzLFUxi61BXmJTUWeHTZJfhmkpZ+Y0DUuuc4VQHsUjNIMIB09RwZ4Kgrqyz8809
	 4FnuvctgoBMKXJU4MSG6pQUT62tdEKuvNfm3ZU11H7nNws6FYzi8aOAwc2AojoS0FeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849038;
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
	bh=nlszElFsCFx/01UaLUEK+OJlY9rWYCtxxphEKkoCbY4=;
	b=NWD5lcbXEqm3ZxXJPbaUCwT+SGmxk5igjbkMdr/G1uUchhyveKIukINoVJMIWhROXi2s
	 YfhQo7APggKyBOP+4DumHukIA79C4vsOw0e3+4WWvtkAXwV/vwEOdsNkaR0eIG+PYMfJu
	 iSouq3ND/X4eR7WS5OeCHUwAWHiG6dQozuqs0ZnzmvzgB6J1lfxh1l07gvfKZH0UF9jmG
	 2+0er2vDnv1HXqH3oe8T6SC2JRV3EGnUJmsJerBiwU/s+9aI6P2oto+3r1Z+CD6Zg1q3I
	 Wx1trwcVd88X0ueCW8G7eQAHxbTjY8IqbvAKp3sTBd2aAAYsVUDGHloFJ6M9eV2qaow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wgRgpj4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.48
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011048.outbound.protection.outlook.com [40.107.208.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A40C606A31A;
	Wed,  9 Dec 2026 20:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A40C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wgRgpj4R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OlgFdI/ry7LibDg3x5tJRIWBD9Y/Cm6cCnryI/rWbla/d7Cr3az1+ioVADcAUYCo1dkAdqqjVNLcnGu/iUVvGN7RWep7xcJYn5lo3+/glsoMnYbIBEmNekEGY7udC6q+RGtM8K3yFZWgZp+lvQ18WVVqM6+9+S7CoM2VPrtXWOCverm4OQ74nkJaCZDjVQ6/KKgoIN9UuVCElAZUNC2ZYsBsd2O7oI/F7IF9ECY67AWDJdQJmZWSQ2vNaQ2yKNk9f82jHYxesLsgyqhOu4BvGps/+ZkDxn1SHdCwGFj3q+hysvjeG3GvHNmT60Nm5r23GB9Zfh83puxKZjR4TDLn9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nlszElFsCFx/01UaLUEK+OJlY9rWYCtxxphEKkoCbY4=;
 b=D/FMwArOmBpYDAUjxsis0sRO42T8uxmeOAP+hp1NBmsAPemhUS37ikzBrEtCft+BBdeQ4RuwEp2VxnDZN+dfgOK4WKFxw/hipPypcDgdtZB2R8orUMmYC7qSZ321a1PwbhN94hMkPaPwB/i7xzNj4vnA+Q8tXp2KGXm2ik5lnnVBUmS7qOv6BOJ2uBjgpJeaoRqfQR/lz/fFpIvlXBp8sd1wdYDEBcNFtDLu/MolK8XhjkYo2dy56MTYoFbwUIHl2aqhiYFoiMEmTXnuiGuRKrifKQ0cMTZ/XpFveIH1ohsmGcWRaS745pRw9kzIpoFnHSE2iR0Zj5lTzFpPYHtKSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nlszElFsCFx/01UaLUEK+OJlY9rWYCtxxphEKkoCbY4=;
 b=wgRgpj4R0tuoC5S8BghJqNwAnK1k2DQmkvm5kXqRbgNc1dLItetTEdpoy8YiC04bbXjADTI+XblOI7m6LiS64RLOYmavMWOgVCJZ29mRanZfk77qk1i+fxvqK51wm3YPn8q/gGYBSv3wbl8hMqNYpC1m6NvaClrwDjMEV1BTo88=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 MN0PR12MB5739.namprd12.prod.outlook.com (2603:10b6:208:372::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:43:54 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:43:51 +0000
Message-ID: <ef8d6266-0eb7-4cc4-955e-db09e6c5d9b8@amd.com>
Date: Wed, 9 Dec 2026 14:43:49 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox
 status via smu_response
Content-Language: en-US
To: "M K, Muralidhara" <muralimk@amd.com>,
 Muralidhara M K <muralidhara.mk@amd.com>, ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>
References: <20261201161129.767731-1-muralidhara.mk@amd.com>
 <20261201161129.767731-3-muralidhara.mk@amd.com>
 <5fb9bfb4-a36a-4403-9d1d-7687891ed2ce@amd.com>
 <71826be2-bb35-4567-9b4c-0684729e6481@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <71826be2-bb35-4567-9b4c-0684729e6481@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR02CA0006.namprd02.prod.outlook.com
 (2603:10b6:610:4e::16) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|MN0PR12MB5739:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a18363e-b585-4cdb-cc21-08df563521c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|5023799004|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261022105027099003|56012099006|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kEttlPV0RTEwiJ0+qSbnk8lBx+aKsjWpEvmYG+hnGL7t09CljcIuKM3KL+hsFp0GwtFCFY6CH6Uf2y+nAe/xCHdKZPK6o8eMQKjd1tN/5XpcmRi6QyDTmmDSLWOYNKecQdPGYzLBwHWn5yYEl/+CSTV/6ppYpoO1Pt3APAk1ciXFBwCsHcMdNj+w9oTUGHlDBNFJ0ZDipmjpYvFJhYOD7f7vIq1vyahRKYVmvz8jY2vWpVUJu3iTP34DAvMsLqOnAh0Vzb88i+rehr4jjcc1GqfN975HpkILI4lYJH3Ch1h2bGp9cwFoZQIgqaMtsT5jNHfU6v56W8gZuoi44bpY/L6bkAM1KLkhMQyMSpNrJX8900TLztgq4BaAaop0EOwFDeAqBjlh9LppHszV1MviiLO/HrtyXsoQ0AsPRxX5htB6n/DjdZClzW69VNZOqZVW3uwGRqa59ZCk05a87kcCWRAHt/GKkSdH/KlBOk5Z1HpcMhZ14NCbiN8w3g387lL0N2TJNbqDNcFpO1qg+NnOCNqXrEe8DjB46ImCdXjqFTvgSayd41BUT4oWHIP+28Db753+UcWdtiK7LwWSydv+hYUEQrf0+rLI8cPT9NbD4H9602+aCLbRI+YqcFWjELAOeEvu3fQ+T5nFmVG09yJ7G9BLsw2IyLzq3Yus41BFMwM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022105027099003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEFaU0Fzb0F0dW9zZHBSOUJHTUtBYm1mNitRbGwzZU5NVThCK2szVThkUDFK?=
 =?utf-8?B?dFBGaXJXSnhSRUxqOXo2QUoxaHZEL2lidVZ4Z2g3L1hMTzJsYnIvVHFONXd1?=
 =?utf-8?B?UVJrd0M3dzZnRjYrcTZKMExOUWM5VTRZYWJSWmo1UGlBQWRETVR1bkZYdnVa?=
 =?utf-8?B?VlZSY21SOFBJNUlqU2ZyQ1V4RE5EcllYTCtZVTZnTXduOE9pZXRSdU5WMEs5?=
 =?utf-8?B?TEh4ZHNtYnF6UkVna2RrWFZEdzZWRFpZeWIyeSsrZWx5Y2pKM01PK1BUT256?=
 =?utf-8?B?TzhaZkFudjJEUjhYc2Qzbm90VHFNRDZXTTR5M2hSUERQekZaVXJ2ZkJkWU5V?=
 =?utf-8?B?a3gvK1gzM1dEODkwQnNsZHFuczFFY05DK3RxcG8rWjRYb3E5VVdHUzBTckh1?=
 =?utf-8?B?ZldVekw1ZlNKMjdtbGE5YmlyN1UvcU5rZlY3TkpDZVJmTktqbW1ZdndqTmdn?=
 =?utf-8?B?N25meFBJaTNwSmRsV2g0SmVHcG5lYkNaanJranlURy93T3VTOUFOemtNV1I2?=
 =?utf-8?B?eWNuZ0dzYmVMUXdDVWNRVzNna0taMHRNeGVDdklpZVh5Rk1mMVdOczdqcDJB?=
 =?utf-8?B?QTdKc3lUSjJ5K0YxSDRvUHFtVGg2TThBcWY5RFNWTWxVd0dXUzVaU0Y0c3ZH?=
 =?utf-8?B?TVJ1TEJkOVJmdDR3K2doMC84Sk1tUWc4TWNqcFlOTG1vU2I0YVZHb2wrWkJM?=
 =?utf-8?B?TVI5VzRMd21IWUh3b3hubzFpL2RtMU9ITUpDV3hxeTl6UGV1bFVjT0I5ZGVG?=
 =?utf-8?B?c1prNkRXdy9ZR1RFTms3OGw1b0RkU2JYUXhzVVJNUnF0enJ5MkhRb1ZDWUtQ?=
 =?utf-8?B?NDNpUk13VXdnN0JCZDhiZVF1eEZjQlV1QlhnL1NBcmpmNmpTdXRUUDBabzZG?=
 =?utf-8?B?OW1DZnFoQ2lGK0p5UU5QOVQ4azFMeHluRjVJenFLbzdTbmxVbnN0ZldCZk9r?=
 =?utf-8?B?d0NxQWtka3R4Nkl6b3VrbERoaXE0QTNVbFJFNUxmdFpiSWlCU3YzQ3JXVUhr?=
 =?utf-8?B?OXZVNW5mMGxGa1R0dnJjaEpRVUtjSlFKeFpZdmxLcGcvRVRMcDhiWldJa2Zv?=
 =?utf-8?B?S1lUTFhHbE5VL0NxMVV0MGcrbzZsZW1VS0tPRlJWclBUamR0UUM3WHUrRStr?=
 =?utf-8?B?SU40TDdRNXJBMUQ5bnYwdDh1WGxuSlpWZDUvc09pN0wvaGdKSDJUcnRESUUv?=
 =?utf-8?B?Mkt5ZkpyR3hBWEFDNDlIUURtVys3R2htdDdrUDlBVWNMVnc0RGFZSzRYTE9B?=
 =?utf-8?B?S1MrWjYyb3NwRlE5eDB2NVhJOUdhL1E1YzFOWjdFVk94VDY3NDNKRUo0d0t5?=
 =?utf-8?B?OWYvOHIrVDB4Yk9vRktoMUdkV1JYZUxNQ0RsZVVqQzNnSmMyL21HSmoya0Zy?=
 =?utf-8?B?RTRVaThESXZmZldoUzZ4QndFcURSbnRsMW1wak95NzNhUWdhUmFoS05ieEEr?=
 =?utf-8?B?dHlWVTZ4dVk1UXlsNXgweVhoTkZYVE1xR3U5R01RQlA0bTViaHdaWjRlZ25W?=
 =?utf-8?B?cm8xUEl5WU96aFQrSU1PUHhiVTY3K2Rnb0NxbnBPdXgvQUdTSlZDdFk3UUZx?=
 =?utf-8?B?QmNSS25KYnh6TVcrR00wNzRhRzVvUzdoaGg2ZVk3angvU2ZuRHZGd1BVaWdB?=
 =?utf-8?B?UExFWlc1NDR4NTdjVDlWa0NOcjN6d0hwR3ZzVHNXZ0dvSUN5ajJ6eDRNVVpr?=
 =?utf-8?B?OHhUZkVSNGgyQVZBR2xYaHE5RDY2Um81bUZPZnVGbnp4cFpoYytGVHZhNW91?=
 =?utf-8?B?aFdXUmFuSDZiYzJpRlpsZ2FqOUxEQlJnMzZkRjZnWUlKQ0YwK2tHSHpLWDlv?=
 =?utf-8?B?M1Y1WWhsKzRjS1lZMEtZbWJxcGJldWN4RXRTcS9uV2wwRUcwMUFFY29ydkhO?=
 =?utf-8?B?SG0ydVRBcmFuTUZWM3dpemRyWE5Wc2Nsam9lT3R0a3NnUGJpeHBaQ1A1bktL?=
 =?utf-8?B?QlhMZ1BxNjd5b2QyejRRYVBvT2dhTC9iZXFjZ2hna09qUHB4ekozN08zT3dS?=
 =?utf-8?B?bEhaNFU2c01HMEVZUGkzYmE3d0FsTTcyQjg1ZjVaRjFZYmFrT1ZTa1hRSFdG?=
 =?utf-8?B?aFVwN2xGaVV6aVBxNjF3emQrUTZSMDRkK2tiaDA5cUxuTTkvYzF2Y2dKN2Rv?=
 =?utf-8?B?VXRSbS81S040dFFDNHNBMFd2aElsYXZCaXBMei9BTmdyNFI4N3ovN2VwNzZQ?=
 =?utf-8?B?NGE1V1VOTDFqaWlOTHRJcXg3TlRhd0cxMFVObW5XclZxc2k1ZG12ZmMzZmxq?=
 =?utf-8?B?dXBxa0dYWWlqb09HakxHL1pmT2NQaWxqOE5xVkdhSk9waHlzVUVEZk4vS3ZT?=
 =?utf-8?Q?MsNCBMBjFUrQYRglAM?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a18363e-b585-4cdb-cc21-08df563521c5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:43:51.7006
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nmRjNScSKuJvjjJXB3j+UJhQfv2u8dhaTJKuPaBNPDvWufPgciBTSliunYRDi3pPDViGm42sz1+6rT72Mg/vrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5739



On 12/7/26 00:36, M K, Muralidhara wrote:
> Hi Mario,
> 
> On 12/1/2026 9:59 PM, Mario Limonciello wrote:
>>
>>
>> On 12/1/26 10:11, Muralidhara M K wrote:
>>> Add smu_response to struct hsmp_message and struct
>>> hsmp_telemetry_data, set from the polled SMU mailbox status register
>>> and surfaced to userspace on every HSMP_IOCTL_CMD and
>>> HSMP_IOCTL_GET_TELEMETRY_DATA call. Both fields fit in existing spare
>>> bytes, keeping sizeof() and both ioctl command numbers unchanged.
>>>
>>> Update Documentation/arch/x86/amd_hsmp.rst to match.
>>>
>>> Signed-off-by: Muralidhara M K <muralidhara.mk@amd.com>
>>> ---
>>>   Documentation/arch/x86/amd_hsmp.rst  |  23 +++++-
>>>   arch/x86/include/uapi/asm/amd_hsmp.h |  19 ++++-
>>>   drivers/platform/x86/amd/hsmp/hsmp.c | 111 ++++++++++++++++-----------
>>>   3 files changed, 103 insertions(+), 50 deletions(-)
>>>
>>> diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/ 
>>> arch/ x86/amd_hsmp.rst
>>> index c483c68dcfad..081082b9c523 100644
>>> --- a/Documentation/arch/x86/amd_hsmp.rst
>>> +++ b/Documentation/arch/x86/amd_hsmp.rst
>>> @@ -193,8 +193,20 @@ The following IOCTLs are defined:
>>>           __u16    response_sz;            /* Number of expected 
>>> output/response words */
>>>           __u32    args[HSMP_MAX_MSG_LEN];        /* argument/ 
>>> response buffer */
>>>           __u16    sock_ind;            /* socket number */
>>> +        __u16    smu_response;            /* Output: raw SMU mailbox 
>>> status */
>>>       };
>>> +  ``msg`` is copied back to userspace after every call, regardless of
>>> +  whether the ioctl succeeds or fails, so ``smu_response`` is always
>>> +  visible: 1 means the SMU accepted the message, and any other
>>> +  nonzero value is an SMU-specific error code. 0 
>>> (HSMP_STATUS_NOT_READY)
>>> +  is overloaded: it means either the message was rejected before
>>> +  dispatch (e.g. an invalid msg_id or argument count, or an unprobed
>>> +  socket) and never reached the SMU at all, or it was written to the
>>> +  mailbox but the SMU never responded before the driver's internal
>>> +  timeout (reported as ``-ETIMEDOUT``). Callers cannot tell these two
>>> +  0 cases apart from ``smu_response`` alone.
>>> +
>>>   ``ioctl(file, HSMP_IOCTL_GET_TELEMETRY_DATA, struct 
>>> hsmp_telemetry_data *req)``
>>>     Atomically fetch the firmware metric (telemetry) table for a socket.
>>>     The ioctl copies the table in one shot, so unlike the metrics_bin
>>> @@ -206,14 +218,19 @@ The following IOCTLs are defined:
>>>           __u64 buf; /* User pointer to destination buffer */
>>>           __u32 size; /* Size of @buf in bytes */
>>>           __u16 sock_ind; /* Socket index */
>>> -        __u16 reserved; /* Reserved, must be zero */
>>> +        __u16 smu_response; /* Output: raw SMU mailbox status */
>>>       };
>>>     ``size`` must be non-zero and no larger than the table size firmware
>>>     reports for that socket; a larger value is rejected with ``-EINVAL``
>>>     rather than short-written, and a smaller one returns the leading
>>> -  ``size`` bytes of the snapshot.  A non-zero ``reserved`` is also
>>> -  rejected with ``-EINVAL``.
>>> +  ``size`` bytes of the snapshot.  ``req`` is copied back to userspace
>>> +  with ``smu_response`` filled in, using the same values as ``msg``'s
>>> +  ``smu_response`` above, on every call that reaches the point of
>>> +  reading ``req`` from userspace, including failures from there on.
>>> +  The one exception is a request on an fd not opened for reading,
>>> +  which is rejected with ``-EPERM`` before ``req`` is read at all, so
>>> +  there is nothing to copy back.
>>>     The table layout depends on the protocol version, which userspace
>>>     reads from the ``protocol_version`` sysfs attribute.  On version 6
>>> diff --git a/arch/x86/include/uapi/asm/amd_hsmp.h b/arch/x86/include/ 
>>> uapi/asm/amd_hsmp.h
>>> index dcbe89dc4d2b..df91186a7a25 100644
>>> --- a/arch/x86/include/uapi/asm/amd_hsmp.h
>>> +++ b/arch/x86/include/uapi/asm/amd_hsmp.h
>>> @@ -88,6 +88,13 @@ struct hsmp_message {
>>>       __u16    response_sz;        /* Number of expected output/ 
>>> response words */
>>>       __u32    args[HSMP_MAX_MSG_LEN];    /* argument/response buffer */
>>>       __u16    sock_ind;        /* socket number */
>>> +    /*
>>> +     * Output: raw SMU mailbox status. 1 = accepted; any other nonzero
>>> +     * value is an SMU-specific error code. 0 means either the message
>>> +     * never reached the SMU, or it did and the SMU never responded
>>> +     * (-ETIMEDOUT); the two are not distinguishable from this field.
>>> +     */
>>> +    __u16    smu_response;
>>>   };
>>
>> Isn't this still breaking for userspace?  It will send the wrong sized 
>> struct with the older  struct hsmp_message.
>>
> The sizing concern is not valid. HSMP_IOCTL_CMD remains 0xc02cf800 and 
> sizeof(struct hsmp_message) remains 44 bytes before and after the 
> change. Since smu_response (__u16) occupies existing reserved trailing 
> padding, neither the struct layout nor the ioctl number changes, and no 
> userspace rebuild is required.

I'll admit I didn't double check from examining compiler output, but I 
am confused how that happens.

You are adding a new u16 member.  How can you possibly have the same 
size struct?  Is it because it wasn't __packed and the compiler thus had 
left space for it to be u32 anyway (IE you got lucky)?

> 
> 
>> Why not instead map the SMU error codes and return the code to the 
>> caller?  Then you don't need to change your interface at all.
>>
>> This is what we do in other code that talks to the ASP.
>>
>> Take a look here: https://github.com/torvalds/linux/blob/master/ 
>> drivers/ crypto/ccp/dbc.c#L30
>>
>> I think you can do something pretty similar.
>>
> We already perform this errno mapping in __hsmp_send_message(). Every 
> known HSMP status code is translated to a specific errno, similar to dbc.c:
> 
> HSMP_STATUS_NOT_READY → -ETIMEDOUT
> HSMP_ERR_INVALID_MSG → -ENOMSG
> HSMP_ERR_INVALID_INPUT → -EINVAL
> HSMP_ERR_PREREQ_NOT_SATISFIED → -EREMOTEIO
> HSMP_ERR_SMU_BUSY → -EBUSY
> Unknown values → -EIO (catch-all)
> 
> The value of smu_response is that it exposes undocumented or unknown SMU 
> status codes that currently fall into the generic -EIO path. Today, 
> those raw status values are only visible in dmesg and are not available 
> to the calling userspace application.
> Therefore, we need to expose the raw SMU status code to userspace so 
> that applications can distinguish between different SMU responses, 
> rather than receiving a generic error indication.
> 

Thanks for pointing that out.  How many more messages are we talking 
about?  Should we just have more mappings?  I think it makes a cleaner 
experience to userspace this way rather than getting an error and 
needing to look up what that error means separately.

