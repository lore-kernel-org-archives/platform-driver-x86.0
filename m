Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796625427;
	b=fRqj29mkTZAqm1EN1p/Eho7Vl2dcIjvoIaxL1zU751cF0Qyt0kI9H3U+2sATl+eMGcWu
	 41Ks/3ImP0/unajEQUrowbyZGDNOOQi04TsRPci3OP4lZd1lY8Lwjir2QpUgXubMnOZaI
	 /+atd5bUiXHYZuoQRH7atJLL/Yx4M6R6KJXHeliJAzgjkPpeCFTWyPE3uk5t7JXN00E9G
	 7unevkE6+Z/i2iM/FkGdbAZBOuBFCrNyDBO5idObaYIfaukETD0bvfIwRarfP1TCfmU48
	 40hKuDMbhnrpLAso2NQteQJq8XA9Fqo/GQFPaCQMu1yJWtl2svEIrpuFal7O2+0HeOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625427;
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
	bh=iAkL8vQ4/t+BemPrq5ccgXr1ggpxJfspOTqCs5R/8+I=;
	b=FOiwxf3BBcc/Op/Tx8fAzRznCci4nZKqUlz1b1iSD0qc3fOoqSGYxEkebLsq2Ryn+SSQ
	 tFPA0plbj03Rwstlii03zjUiICvdgKbu0VvwdFUyG+gX6Oo+Nn+NRG4kNhpvPjTIeA7a5
	 zIR78KE77BsT6Y1YPVnyyZHi4iQpfskKQPVNbEcNe3ayOs5KPwuz43S+wO0CLnWqLbk9a
	 7zqj5aNnzqlAaLa5mKZShDqqX1rwQrJ3k6YO/iM5LlRaGyfn19FteYHqsiPet9iBbJ1Hr
	 i9rlLksKucBTSM8/A/ckm5Y3F7Rt9WDx0Sy8xE4NHjZL0HIio9rbMXXxcI3opl6EYtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zMDi7fj7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.55
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010055.outbound.protection.outlook.com [40.93.198.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EB6606A334;
	Mon,  7 Dec 2026 06:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1EB6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zMDi7fj7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O0T8v2I8Hdu0U2XzwgHFLBb2Mn8FPAHyHLysiUfjSULKaqmRmheEvcIisngwq7jIakX2mJBSHXGcb2lgIWl22vm8mwNVaahkB7X4kL2M61hqsP7cCV0T+YxW4eb9aWYqrnuYz+znAR2cyvPBduKzRZMse85tpT6sdFBVgiWZRu52q/h1iTWPFdOUJ+yIuN3edBpaRAyE/A9X5yZdHTSov+5CcvCf8+GFbJXqVw9t6QfoJ6u8lS7NvsYQtdwJ0c1rfuEkNVxGbYA4myKLNmhQLufU1nEr2f2D/bLav1aeIePk6vOletK1QDWWl0P6LFOlQuy/oQkAk1rHp6fWTIMqNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iAkL8vQ4/t+BemPrq5ccgXr1ggpxJfspOTqCs5R/8+I=;
 b=UPWN6jj+7WJ5DVk4bHsTaluiIQL2jU3Vzg3wB5lFvBn3+bJ/zQavAGLiE8mRed6vfKDX3ZfevbVzfqdKMZk7izPjPmhbQ8bQ6yU6Sy7EWFn/zZmJ3/FpILcDjHMpSsl9/wWAtKf/YersLoMWe/isknDCXaeACmfmMrcVOuF7yIB61lq/fggX7unNuHOQSAdHLw5O749B6zmTbiDa13vlQAVVG1XRWo7v/T+ZSvBkWMhklRhbzPDuzht+upszmxsN/nsGCUGiymHWj74EINqAgDGY5G6bAsBBjbzAiaA8twODY7aEjdMojsqndUsaufTtlVxnjG3WKAm9MVxAPpCB7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iAkL8vQ4/t+BemPrq5ccgXr1ggpxJfspOTqCs5R/8+I=;
 b=zMDi7fj7iEAuO8/H0J0yU8azRu5jipNDpfWBebpFqzTxlRKrxZfoxXFN0hAqgIqPNPUKPJTsLucxWnxWauTQ3PAdfkyQkaWCIwk5Tsoc/mGTF16Zv7ABPlI7UTWoWFG2WnEI6XU84+l8NjO/0QrA7sAZwqTwzDItHv72Lsmb5Z8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB7325.namprd12.prod.outlook.com (2603:10b6:510:217::19)
 by MN0PR12MB5980.namprd12.prod.outlook.com (2603:10b6:208:37f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 06:37:03 +0000
Received: from PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc]) by PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:37:02 +0000
Message-ID: <71826be2-bb35-4567-9b4c-0684729e6481@amd.com>
Date: Mon, 7 Dec 2026 12:06:57 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox
 status via smu_response
To: Mario Limonciello <mario.limonciello@amd.com>,
 Muralidhara M K <muralidhara.mk@amd.com>, ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>
References: <20261201161129.767731-1-muralidhara.mk@amd.com>
 <20261201161129.767731-3-muralidhara.mk@amd.com>
 <5fb9bfb4-a36a-4403-9d1d-7687891ed2ce@amd.com>
Content-Language: en-US
From: "M K, Muralidhara" <muralimk@amd.com>
In-Reply-To: <5fb9bfb4-a36a-4403-9d1d-7687891ed2ce@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0045.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:175::11) To PH8PR12MB7325.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7325:EE_|MN0PR12MB5980:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d729bb6-1fac-4687-99f3-08df542c80b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|5023799004|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261102130727099003|261028144727099003|261021123027099003|261026140227099003|261026135527099003|261026121527099003|261026130827099003|261021121427099003|261022075727099003|261022105027099003|261022113327099003|261021130227099003|261021135927099003|261021133027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info:
	IIxpCYno9k486vAJ0QSZuE8ylRdAZbzUUyCl5VU7iRu6Fyx9c1HKwfWtE6ODWPUa7GYo+QwHFUUyX+DM+IB4Us0TdxgAiJ8YA1jWErAMtywNCj6/jTLkKYZP9tn52ChXPOd5z86SZ8Mi+1dzR5Tggyo620An4KyGoOknj0yh80z6tBhG2/b1QecULHAYlBWrZFXDNAxXF9oVpIDZDgYecysejVQmPaVd4PbDZP5ZJs4iRUrZRRkSsXt2NMXe9ikesc41VlS5dfirhR4qCLFKZ7sV1plo1l5vgW7wh/UhF9UlmdFGNKAcNmPOyQQzKmqYnxn30p9/bLyxvlwtBP7sgjyLGoFVJd0EYlyR1SEeCyfdjZTTXFCqfjFJJ+3qLSNz8Ic7GS81qNApjyC/D4JS9KJfAvnfZlSK4vEr8hn556m3yiuswzvkEpGLGet77D0O0r0ac6NevWoNQcVI2UEJLVkeF0uAmzegT9RwEQnS2qOS5yojwn1fZBowdFy4KpQto1YOIcPwnI8d97u9psa0eePStLWOQ+0pQ896Pauy5icBodt0FzB9GojRwXD4rlYLFs7kEAye7tdSMVlhBlhVNuc272w6GnpjyP2hLUj+Jh2xFCYrAxylKvEp0UqF8LEpCg1tHAhA6glR/7FYpwCY0v9CZAFDHj9mOz9Af1xryZ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7325.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026135527099003)(261026121527099003)(261026130827099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021130227099003)(261021135927099003)(261021133027099003)(261022115727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UUF0YmRQYnE4RzFEZjAweEFWSjhhVVJpbzJFK0VjaDZIY2xHeFZaY20vY1ZK?=
 =?utf-8?B?d2ZPMDBHRzJoVXRUNmdncWsrNVlia0htL3dKS0VwMTE4aEhjQ1h2U055Yyth?=
 =?utf-8?B?eVdWYlpDODZmSWw3MGpQUDZDcUlHRXV1aVN5c3VqZVEwU2ErV0dOQXFaZTdy?=
 =?utf-8?B?WE9PL1VTTWFXVmlRVDNlMjZNbzhlUEpTazVYY3E4dGJQeU05TW1qNy9abWFo?=
 =?utf-8?B?VlNGT08wL2JRaTBVL0N3YWtnMXRrTU9ENitUOURoVy9SdUZNekIwVnpvdnJn?=
 =?utf-8?B?MDJReHBQaS9Yd1R3VGFGcjdibzVtTTBoZ29LeVhFUEU3OTFjdXEvYnhrV2J6?=
 =?utf-8?B?VHFMUldzUFFDaTdTT1VDUmQ4UU1Gc1ZOL2ZXRFh1MVRXbHY3TEpxZHRzdkRH?=
 =?utf-8?B?SnhqOVZpSDJsdXVpZW8zY3BQRUVtMnowVHpXckt4eENsVlJ3NFZaR1ZlaVQ4?=
 =?utf-8?B?LzRsMERYUXhTY3dmRUZWeWpiaWhiSU9QMkV4ODlUMDh1ak4vYjNoOWt4b2lQ?=
 =?utf-8?B?blpYS2lLQmVLaFpaL3FTYWltSFF3TnBoYmo1ZE9BVjFMaTIyNDV4S2x6K1du?=
 =?utf-8?B?OERwMEZQdWdwakZIRXRpZFlHMDZhWlNSczROV2MvOGU2enRZVktNNjI5TE80?=
 =?utf-8?B?M3JmclZiQWtyWnF5V2pwNk1UM2JrdEUwMCtxQXRHR2JmYTRTTTFBOVIxS21k?=
 =?utf-8?B?eVRHUW1EUzZUL0lnbUNiV1FpSHhtOXF1NUQ0VEJyaDVSbVZkbU10aEdLRTFT?=
 =?utf-8?B?SExwaEpTWElqRVRucjRYTWlrSEJIcTVPbmQwb280ZGdJUjFMZVVXb08rbDdw?=
 =?utf-8?B?cjRsRVI4SmM3S3FjbEg3N2JFWTNWZ2UwTjNzY2F3eWJ3UldIVnkxOUtNckVF?=
 =?utf-8?B?QjZNSlZtZmlXR3ZGMHpUeXRTeFowU0JlZnJhVWxTSVlINDlTekdtSkdkVG9j?=
 =?utf-8?B?WU9vSDdHeW9ETEY2eUwvaWZacTA0V0Myc3AxS3hpM1Y2UEQ0VWNKSXk3RTY3?=
 =?utf-8?B?bkRidzBOOEh1Q2JScUZ5ZEh6ZDk0UnYrZHNTT0lNRWhzbjl1cXRDTU0yZGp5?=
 =?utf-8?B?NnpXQlROS2hYUnhQNVdjam54WkJYSHFzTDFXZzhTanBHQU83ZDA4a1FNWU80?=
 =?utf-8?B?WFowY1lvemtveDlZYVpZK0dLcHMvTXVqZHIwMlpnUnhMWVA0c2diTWVmeC9m?=
 =?utf-8?B?dHZQWExmMlJEeXA3eWxUbkh2L3lMYzlJR2JkY2xaN0h0dnQ0anZ5ckh4SFo4?=
 =?utf-8?B?cjFVWHhrTmRMeCtNMzFRSVhidXUvMDUrMG1XbzhPSnBCTWxwQ0lMb285Z3ZI?=
 =?utf-8?B?aklSaEQzVXJVdVg5NllsV2ZLRmNsQ0lSSzZVYitPSnlOLzRXZlJjWkI2RWVN?=
 =?utf-8?B?SlNlMU8xWkJadHBsZUI1M21sMTFhS3RlVHgrZHp5TU5LTjg3T0UxQi8wR2tr?=
 =?utf-8?B?Wjd5Y1djbG5aTy9UakE5YnBYelJEcG9Rd1lkbjJUYi9CblR4NmllLzFQeUVj?=
 =?utf-8?B?QnY5NC9nUmZ4MHNoZm1UbmFFblgvOGRHdkc3Q2RTN0lPNm5hUzBCR3JiTDEy?=
 =?utf-8?B?MCtwdzlzRVBwL3JlelpVOVdmVi9qQkdRMW9nYlIyNXVZWTdndm9xSjJoSlBF?=
 =?utf-8?B?M2RaeFZCQ0h3ZXBIS01NTFdxUjdBOTJ6T2x4NVVyRGFWd3ZsWHJ6NUJhTExC?=
 =?utf-8?B?RzFTUzJNUEVzdTE5M2s3ZHBiZGhoSVNad215Z25USFk0RExkMmdLZEhSdnZQ?=
 =?utf-8?B?M0hFRTNGd2tDRi9oYXBwUjBISnY4TzFWeFpNZVZKaElpcTF3SVNiV09mRmRk?=
 =?utf-8?B?cnBoYzJJWW1EM2pHV3phc3BNTVFpb1V3N2tNcktJKzlXZFpNeS96bjJDOVlY?=
 =?utf-8?B?WDlEUEtIYVRZM244ZzFRcXprWUVSc2owTnBLM2hkR28rT2NFczZEMExHaUh5?=
 =?utf-8?B?elAzQjhBVjJKLzVUSm1jYXZXV3dmU08wc1RBcERyZEcyWGg3dnFack5Gbld0?=
 =?utf-8?B?VFBHN0lRZjIvNnFrOUwwaFNzNHRQN1BvUXRvQUM1cTYvTDZ2V0dUSmVoNGF2?=
 =?utf-8?B?UXFaREtCQWthbHZMTmZyaXBIb3JEZi96ZjJ6TWlQVFhIY3ZSUXNvK01wTzdO?=
 =?utf-8?B?S25lNG1sM3lmcFFFN1RKYlcvUmxHVFg5K2YrTWxUOTVSNHgxRTRIczNuYXRN?=
 =?utf-8?B?RnBtVE9lQjVEek5BWjhNYUxjTmZUcGI3Wkk3SHg5RnYxR3huQS9vVWI1Q0hz?=
 =?utf-8?B?cnZUWFlTYXdGdHNPQWttRzVqMEJyYUxpSGN3RTVKWUpOZmg4dEY4SitjYUhI?=
 =?utf-8?B?Mk9oRVVQTmRlNU15dWpvdkhSd0MyaEE0eWdnWGdZK1JyQnA5RThwUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d729bb6-1fac-4687-99f3-08df542c80b4
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7325.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:37:02.7278
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q2gEYeAY8KRIrtHi3SGC8hSy7BJzUQ8AJzVVTtgUAiEoaSIib131xRx2hTajcLnt7Gr9nMUSEyei1oNy1kJ1QQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5980

Hi Mario,

On 12/1/2026 9:59 PM, Mario Limonciello wrote:
> 
> 
> On 12/1/26 10:11, Muralidhara M K wrote:
>> Add smu_response to struct hsmp_message and struct
>> hsmp_telemetry_data, set from the polled SMU mailbox status register
>> and surfaced to userspace on every HSMP_IOCTL_CMD and
>> HSMP_IOCTL_GET_TELEMETRY_DATA call. Both fields fit in existing spare
>> bytes, keeping sizeof() and both ioctl command numbers unchanged.
>>
>> Update Documentation/arch/x86/amd_hsmp.rst to match.
>>
>> Signed-off-by: Muralidhara M K <muralidhara.mk@amd.com>
>> ---
>>   Documentation/arch/x86/amd_hsmp.rst  |  23 +++++-
>>   arch/x86/include/uapi/asm/amd_hsmp.h |  19 ++++-
>>   drivers/platform/x86/amd/hsmp/hsmp.c | 111 ++++++++++++++++-----------
>>   3 files changed, 103 insertions(+), 50 deletions(-)
>>
>> diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/ 
>> x86/amd_hsmp.rst
>> index c483c68dcfad..081082b9c523 100644
>> --- a/Documentation/arch/x86/amd_hsmp.rst
>> +++ b/Documentation/arch/x86/amd_hsmp.rst
>> @@ -193,8 +193,20 @@ The following IOCTLs are defined:
>>           __u16    response_sz;            /* Number of expected 
>> output/response words */
>>           __u32    args[HSMP_MAX_MSG_LEN];        /* argument/response 
>> buffer */
>>           __u16    sock_ind;            /* socket number */
>> +        __u16    smu_response;            /* Output: raw SMU mailbox 
>> status */
>>       };
>> +  ``msg`` is copied back to userspace after every call, regardless of
>> +  whether the ioctl succeeds or fails, so ``smu_response`` is always
>> +  visible: 1 means the SMU accepted the message, and any other
>> +  nonzero value is an SMU-specific error code. 0 (HSMP_STATUS_NOT_READY)
>> +  is overloaded: it means either the message was rejected before
>> +  dispatch (e.g. an invalid msg_id or argument count, or an unprobed
>> +  socket) and never reached the SMU at all, or it was written to the
>> +  mailbox but the SMU never responded before the driver's internal
>> +  timeout (reported as ``-ETIMEDOUT``). Callers cannot tell these two
>> +  0 cases apart from ``smu_response`` alone.
>> +
>>   ``ioctl(file, HSMP_IOCTL_GET_TELEMETRY_DATA, struct 
>> hsmp_telemetry_data *req)``
>>     Atomically fetch the firmware metric (telemetry) table for a socket.
>>     The ioctl copies the table in one shot, so unlike the metrics_bin
>> @@ -206,14 +218,19 @@ The following IOCTLs are defined:
>>           __u64 buf; /* User pointer to destination buffer */
>>           __u32 size; /* Size of @buf in bytes */
>>           __u16 sock_ind; /* Socket index */
>> -        __u16 reserved; /* Reserved, must be zero */
>> +        __u16 smu_response; /* Output: raw SMU mailbox status */
>>       };
>>     ``size`` must be non-zero and no larger than the table size firmware
>>     reports for that socket; a larger value is rejected with ``-EINVAL``
>>     rather than short-written, and a smaller one returns the leading
>> -  ``size`` bytes of the snapshot.  A non-zero ``reserved`` is also
>> -  rejected with ``-EINVAL``.
>> +  ``size`` bytes of the snapshot.  ``req`` is copied back to userspace
>> +  with ``smu_response`` filled in, using the same values as ``msg``'s
>> +  ``smu_response`` above, on every call that reaches the point of
>> +  reading ``req`` from userspace, including failures from there on.
>> +  The one exception is a request on an fd not opened for reading,
>> +  which is rejected with ``-EPERM`` before ``req`` is read at all, so
>> +  there is nothing to copy back.
>>     The table layout depends on the protocol version, which userspace
>>     reads from the ``protocol_version`` sysfs attribute.  On version 6
>> diff --git a/arch/x86/include/uapi/asm/amd_hsmp.h b/arch/x86/include/ 
>> uapi/asm/amd_hsmp.h
>> index dcbe89dc4d2b..df91186a7a25 100644
>> --- a/arch/x86/include/uapi/asm/amd_hsmp.h
>> +++ b/arch/x86/include/uapi/asm/amd_hsmp.h
>> @@ -88,6 +88,13 @@ struct hsmp_message {
>>       __u16    response_sz;        /* Number of expected output/ 
>> response words */
>>       __u32    args[HSMP_MAX_MSG_LEN];    /* argument/response buffer */
>>       __u16    sock_ind;        /* socket number */
>> +    /*
>> +     * Output: raw SMU mailbox status. 1 = accepted; any other nonzero
>> +     * value is an SMU-specific error code. 0 means either the message
>> +     * never reached the SMU, or it did and the SMU never responded
>> +     * (-ETIMEDOUT); the two are not distinguishable from this field.
>> +     */
>> +    __u16    smu_response;
>>   };
> 
> Isn't this still breaking for userspace?  It will send the wrong sized 
> struct with the older  struct hsmp_message.
> 
The sizing concern is not valid. HSMP_IOCTL_CMD remains 0xc02cf800 and 
sizeof(struct hsmp_message) remains 44 bytes before and after the 
change. Since smu_response (__u16) occupies existing reserved trailing 
padding, neither the struct layout nor the ioctl number changes, and no 
userspace rebuild is required.


> Why not instead map the SMU error codes and return the code to the 
> caller?  Then you don't need to change your interface at all.
> 
> This is what we do in other code that talks to the ASP.
> 
> Take a look here: https://github.com/torvalds/linux/blob/master/drivers/ 
> crypto/ccp/dbc.c#L30
> 
> I think you can do something pretty similar.
> 
We already perform this errno mapping in __hsmp_send_message(). Every 
known HSMP status code is translated to a specific errno, similar to dbc.c:

HSMP_STATUS_NOT_READY → -ETIMEDOUT
HSMP_ERR_INVALID_MSG → -ENOMSG
HSMP_ERR_INVALID_INPUT → -EINVAL
HSMP_ERR_PREREQ_NOT_SATISFIED → -EREMOTEIO
HSMP_ERR_SMU_BUSY → -EBUSY
Unknown values → -EIO (catch-all)

The value of smu_response is that it exposes undocumented or unknown SMU 
status codes that currently fall into the generic -EIO path. Today, 
those raw status values are only visible in dmesg and are not available 
to the calling userspace application.
Therefore, we need to expose the raw SMU status code to userspace so 
that applications can distinguish between different SMU responses, 
rather than receiving a generic error indication.

>>   enum hsmp_msg_type {
>> @@ -644,9 +651,13 @@ struct hsmp_metric_table {
>>    *             short-written.  A smaller value returns the leading 
>> @size bytes
>>    *             of the snapshot.  The kernel does not write this 
>> field back.
>>    * @sock_ind:  Input. Socket index from which the metric table is read.
>> - * @reserved:  Reserved for future use.  Callers should set this to 
>> zero;
>> - *             future kernels may begin interpreting the field, so 
>> passing
>> - *             a non-zero value today is not forwards compatible.
>> + * @smu_response: Output. Raw SMU mailbox status from the 
>> HSMP_GET_METRIC_TABLE
>> + *             message that refilled the table. 1 = success; any other
>> + *             nonzero value is an SMU-specific error code. 0 means
>> + *             either the message never reached the SMU, or it did and
>> + *             the SMU never responded; the two are not distinguishable
>> + *             from this field. Callers should set this to zero on
>> + *             input; the kernel overwrites it before returning.
>>    *
>>    * Placing @buf first lets all fields fall on their natural 
>> alignment under
>>    * the surrounding #pragma pack(4), so the struct is a tight 16 
>> bytes with
>> @@ -662,7 +673,7 @@ struct hsmp_telemetry_data {
>>       __u64    buf;
>>       __u32    size;
>>       __u16    sock_ind;
>> -    __u16    reserved;
>> +    __u16    smu_response;
> 
> Given you only have 16 bits left do you really want to use the whole 
> thing for the response?  Aren't most responses only 8 bits?
> 
>>   };
>>   /* Reset to default packing */
>> diff --git a/drivers/platform/x86/amd/hsmp/hsmp.c b/drivers/platform/ 
>> x86/amd/hsmp/hsmp.c
>> index 635e6d5723ac..2b83bd334499 100644
>> --- a/drivers/platform/x86/amd/hsmp/hsmp.c
>> +++ b/drivers/platform/x86/amd/hsmp/hsmp.c
>> @@ -173,6 +173,9 @@ static int __hsmp_send_message(struct hsmp_socket 
>> *sock, struct hsmp_message *ms
>>       mbinfo = &sock->mbinfo;
>> +    /* Default to "not sent" until the mailbox status is actually 
>> polled */
>> +    msg->smu_response = HSMP_STATUS_NOT_READY;
>> +
>>       /* Clear the status register */
>>       mbox_status = HSMP_STATUS_NOT_READY;
>>       ret = sock->amd_hsmp_rdwr(sock, mbinfo->msg_resp_off, 
>> &mbox_status, HSMP_WR);
>> @@ -229,6 +232,9 @@ static int __hsmp_send_message(struct hsmp_socket 
>> *sock, struct hsmp_message *ms
>>               usleep_range(1000, 2000);
>>       }
>> +    /* Report the raw mailbox status regardless of outcome */
>> +    msg->smu_response = mbox_status;
>> +
>>       if (unlikely(mbox_status == HSMP_STATUS_NOT_READY)) {
>>           dev_err(sock->dev, "Message ID 0x%X failure : SMU timeout 
>> (status = 0x%X)\n",
>>               msg->msg_id, mbox_status);
>> @@ -340,6 +346,10 @@ static int hsmp_send_message_locked(struct 
>> hsmp_message *msg)
>>       if (!msg)
>>           return -EINVAL;
>> +
>> +    /* Default to "not sent" until __hsmp_send_message() runs */
>> +    msg->smu_response = HSMP_STATUS_NOT_READY;
>> +
>>       ret = validate_message(msg);
>>       if (ret)
>>           return ret;
>> @@ -471,6 +481,9 @@ static long hsmp_ioctl_msg(struct file *fp, 
>> unsigned long arg)
>>       if (copy_struct_from_user(&msg, sizeof(msg), arguser, 
>> sizeof(struct hsmp_message)))
>>           return -EFAULT;
>> +    /* Default to "not sent" until hsmp_send_message() runs */
>> +    msg.smu_response = HSMP_STATUS_NOT_READY;
>> +
>>       /*
>>        * The client message set has no per-message descriptor table to
>>        * bounds-check msg_id against or index into, and no per-message
>> @@ -482,8 +495,10 @@ static long hsmp_ioctl_msg(struct file *fp, 
>> unsigned long arg)
>>       if (plat_desc->msg_desc) {
>>           /* Rejects out-of-range and reserved msg_ids */
>>           desc = get_msg_desc(msg.msg_id);
>> -        if (!desc)
>> -            return -ENOMSG;
>> +        if (!desc) {
>> +            ret = -ENOMSG;
>> +            goto out;
>> +        }
>>           /*
>>            * is_get_msg() below reads msg.args[0] for HSMP_SET_GET
>> @@ -492,8 +507,10 @@ static long hsmp_ioctl_msg(struct file *fp, 
>> unsigned long arg)
>>            * the fd-mode gate read an argument slot the request does
>>            * not actually carry.
>>            */
>> -        if (msg.num_args != desc->num_args)
>> -            return -EINVAL;
>> +        if (msg.num_args != desc->num_args) {
>> +            ret = -EINVAL;
>> +            goto out;
>> +        }
>>           switch (fp->f_mode & (FMODE_WRITE | FMODE_READ)) {
>>           case FMODE_WRITE:
>> @@ -501,16 +518,20 @@ static long hsmp_ioctl_msg(struct file *fp, 
>> unsigned long arg)
>>                * Device is opened in O_WRONLY mode
>>                * Execute only set/configure commands.
>>                */
>> -            if (is_get_msg(desc, &msg))
>> -                return -EPERM;
>> +            if (is_get_msg(desc, &msg)) {
>> +                ret = -EPERM;
>> +                goto out;
>> +            }
>>               break;
>>           case FMODE_READ:
>>               /*
>>                * Device is opened in O_RDONLY mode
>>                * Execute only get/monitor commands.
>>                */
>> -            if (!is_get_msg(desc, &msg))
>> -                return -EPERM;
>> +            if (!is_get_msg(desc, &msg)) {
>> +                ret = -EPERM;
>> +                goto out;
>> +            }
>>               break;
>>           case FMODE_READ | FMODE_WRITE:
>>               /*
>> @@ -519,30 +540,23 @@ static long hsmp_ioctl_msg(struct file *fp, 
>> unsigned long arg)
>>                */
>>               break;
>>           default:
>> -            return -EPERM;
>> +            ret = -EPERM;
>> +            goto out;
>>           }
>>       }
>>       ret = hsmp_send_message(&msg);
>> -    if (ret)
>> -        return ret;
>> -    /*
>> -     * The client message set has no per-message response_sz to check
>> -     * here (desc is NULL); validate_message() already bounded
>> -     * msg.response_sz.
>> -     */
>> -    if ((desc ? desc->response_sz : msg.response_sz) > 0) {
>> -        /* Copy results back to user for get/monitor commands */
>> -        if (copy_to_user(arguser, &msg, sizeof(struct hsmp_message)))
>> -            return -EFAULT;
>> -    }
>> +out:
>> +    /* Copy back even on failure, so smu_response is always visible */
>> +    if (copy_to_user(arguser, &msg, sizeof(struct hsmp_message)))
>> +        return -EFAULT;
>> -    return 0;
>> +    return ret;
>>   }
>>   static ssize_t hsmp_metric_tbl_read_locked(struct hsmp_socket *sock, 
>> char *buf,
>> -                       size_t size);
>> +                       size_t size, u16 *smu_response);
>>   /*
>>    * Fetch the firmware metric (telemetry) table for the requested 
>> socket and
>> @@ -558,6 +572,7 @@ static long hsmp_ioctl_get_telemetry(struct file 
>> *fp, unsigned long arg)
>>       void *kbuf __free(kvfree) = NULL;
>>       void __user *arguser = (void __user *)arg;
>>       struct hsmp_telemetry_data req;
>> +    u16 smu_response = HSMP_STATUS_NOT_READY;
>>       struct hsmp_socket *sock;
>>       void __user *user_buf;
>>       size_t tbl_size;
>> @@ -571,13 +586,6 @@ static long hsmp_ioctl_get_telemetry(struct file 
>> *fp, unsigned long arg)
>>       if (copy_from_user(&req, arguser, sizeof(req)))
>>           return -EFAULT;
>> -    /*
>> -     * Reserved fields must be zero so future kernels can safely
>> -     * repurpose them without breaking already-deployed userspace.
>> -     */
>> -    if (req.reserved)
>> -        return -EINVAL;
>> -
>>       user_buf = u64_to_user_ptr(req.buf);
>>       /*
>> @@ -594,8 +602,10 @@ static long hsmp_ioctl_get_telemetry(struct file 
>> *fp, unsigned long arg)
>>        * which would leave a socket unbind waiting for the write lock.
>>        */
>>       scoped_guard(rwsem_read, &hsmp_sock_rwsem) {
>> -        if (!hsmp_pdev.sock || req.sock_ind >= hsmp_pdev.num_sockets)
>> -            return -ENODEV;
>> +        if (!hsmp_pdev.sock || req.sock_ind >= hsmp_pdev.num_sockets) {
>> +            ret = -ENODEV;
>> +            break;
>> +        }
>>           /*
>>            * Sanitize the user-controlled socket index against 
>> speculative
>> @@ -609,12 +619,16 @@ static long hsmp_ioctl_get_telemetry(struct file 
>> *fp, unsigned long arg)
>>            */
>>           sock_ind = array_index_nospec(req.sock_ind, 
>> hsmp_pdev.num_sockets);
>>           sock = &hsmp_pdev.sock[sock_ind];
>> -        if (!sock->metric_tbl_addr)
>> -            return -ENODEV;
>> +        if (!sock->metric_tbl_addr) {
>> +            ret = -ENODEV;
>> +            break;
>> +        }
>>           tbl_size = sock->metric_tbl_size;
>> -        if (!tbl_size)
>> -            return -ENODEV;
>> +        if (!tbl_size) {
>> +            ret = -ENODEV;
>> +            break;
>> +        }
>>           /*
>>            * A request shorter than the firmware table is served with the
>> @@ -624,8 +638,10 @@ static long hsmp_ioctl_get_telemetry(struct file 
>> *fp, unsigned long arg)
>>            * rejected rather than short-written, so a caller can never
>>            * mistake a partial copy for a full one.
>>            */
>> -        if (!req.size || req.size > tbl_size)
>> -            return -EINVAL;
>> +        if (!req.size || req.size > tbl_size) {
>> +            ret = -EINVAL;
>> +            break;
>> +        }
>>           /*
>>            * The bounce buffer is overwritten in full by memcpy_fromio()
>> @@ -634,12 +650,19 @@ static long hsmp_ioctl_get_telemetry(struct file 
>> *fp, unsigned long arg)
>>            * on every ioctl call.
>>            */
>>           kbuf = kvmalloc(tbl_size, GFP_KERNEL);
>> -        if (!kbuf)
>> -            return -ENOMEM;
>> +        if (!kbuf) {
>> +            ret = -ENOMEM;
>> +            break;
>> +        }
>> -        ret = hsmp_metric_tbl_read_locked(sock, kbuf, tbl_size);
>> +        ret = hsmp_metric_tbl_read_locked(sock, kbuf, tbl_size, 
>> &smu_response);
>>       }
>> +    /* Report the raw SMU mailbox status back to userspace */
>> +    req.smu_response = smu_response;
>> +    if (copy_to_user(arguser, &req, sizeof(req)) && ret >= 0)
>> +        ret = -EFAULT;
>> +
>>       if (ret < 0)
>>           return ret;
>> @@ -667,7 +690,7 @@ long hsmp_ioctl(struct file *fp, unsigned int cmd, 
>> unsigned long arg)
>>    * write while they bring sockets up and tear them down.
>>    */
>>   static ssize_t hsmp_metric_tbl_read_locked(struct hsmp_socket *sock, 
>> char *buf,
>> -                       size_t size)
>> +                       size_t size, u16 *smu_response)
>>   {
>>       struct hsmp_message msg = { 0 };
>>       int ret;
>> @@ -699,6 +722,8 @@ static ssize_t hsmp_metric_tbl_read_locked(struct 
>> hsmp_socket *sock, char *buf,
>>       guard(mutex)(&sock->metric_read_lock);
>>       ret = hsmp_send_message_locked(&msg);
>> +    if (smu_response)
>> +        *smu_response = msg.smu_response;
>>       if (ret)
>>           return ret;
>>       memcpy_fromio(buf, sock->metric_tbl_addr, size);
>> @@ -710,7 +735,7 @@ ssize_t hsmp_metric_tbl_read(struct hsmp_socket 
>> *sock, char *buf, size_t size)
>>   {
>>       guard(rwsem_read)(&hsmp_sock_rwsem);
>> -    return hsmp_metric_tbl_read_locked(sock, buf, size);
>> +    return hsmp_metric_tbl_read_locked(sock, buf, size, NULL);
>>   }
>>   EXPORT_SYMBOL_NS_GPL(hsmp_metric_tbl_read, "AMD_HSMP");
> 

