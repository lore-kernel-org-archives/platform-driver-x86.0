Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797403994;
	b=y01AmO8UWUP1RWhsXR6UjIox2LW1Z0ykMICOwBmhJvwAeqAakpdmDKQ4z7vHzwtqx+k+
	 Ku+RiifS+lNB2m1Exwi25y6pB1m3Dwb80M2zR2DGE/tY8U0YJZ8Udi60WY89ZH7253YYu
	 2/sttHLJ5s0rFHY+AJEZ14nP+68lEjJmoNeofD5MtDJNSeGxToUXC+F+7X/SJDQyPbFpX
	 Sbz4lDRtJ9belOiFjmYX2YcpF1/BMb9gqUI13f25gOPrmhjbmp0JwVa4f9IFwTKIy0AnI
	 pgvS+XvGiIAaOhaGRnLrPlKNcGbCMkVeELdZtX+Z5GiimjOTPeVFycPupvQjYXCOnPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403994;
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
	bh=Um6Zuu/bGzmsot6eUqEFrsilIT57vdGTeSZM1Cf2i8I=;
	b=l7XSl0LjhhHiPr+IWQRci2zfPnzUi8x/Sruu/VaBQglrVCW4nd0qAgwpiZnwqnCirqvD
	 iLflhiwpRN7vQufWlEqhz2129PFMgBcucFPlSalxJrPSbOKATRz3HMW3kgovAlK7YaTV3
	 TKpywzWNFpzaClEkLNnukfvLG0xEkjAv9d3OO6VbcBqYtyW+NIgTJGxEyGlUhWXwIcBIb
	 OAs7UAiHmPX4O6XunlDHj7Ydol4QEsDyiWZj4YIyk5i19aUMIzRXgg7HHWU1wMuH+n78U
	 Ji9NSQ65bw2bH1HuNJXfoaHAh6coAEj4PGQlRFFFAOpkz69EyNF183bYk5g3bRNI0Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E6r56Kir;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.16
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012016.outbound.protection.outlook.com [52.101.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A0D606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 06:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E6r56Kir
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zW4utTQc7u/e6sL5hOavM+qaEQ6mQMQZcAhJwtzzWEPrkZM812q2DBX57UsKAb6CO5Stf97OwajTdpmN2uSzQ2c3dpLPv24wM6NOCJm32I42Z+SImVfy6UpMIwZxnpThbjVsEPr2PThxu3k7f/Lq881rBa55Ekp0II/brvf70R7i3RDyGgulG/KbE+jxRM3cdunAk3R242uMicrAZ/h9USHPnSKnhWa8AS2golC2n88yEv1o/G54Q7IjZqUQFU0DrI2gGk41iToWGaR9nIoQgenkS7gbYLGopI3leYOpzjC98hnYBohqVIqhFtgQyL7Xq1duRZFM3DBvRv1Dgiiwsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Um6Zuu/bGzmsot6eUqEFrsilIT57vdGTeSZM1Cf2i8I=;
 b=B6pkCrYNu3PPtyZ0af0Av5N/JsnpcsFnFtamqTtsyATfsPNu8r2kgUfiCYcqVpGkqz3NXVbClbI/N7Dd1kBqYi4nTIMR2PSWfNm+zGcMPrLerrRIlclDce/xwi8t1TirEzcjc/fPx1OZKDYgbrvydGih0Fd8xd9KKitkREnaOftiqTDgQ1E7SqwyKTdfklZ+0qfbs8Fs33j0yIeN6Ye3D7qY8KoWVDcE1QgAArCqq6oJb40YWBtOJT5GarrvtlbcUPYtg4XtdVvi5PnboMdEkurubaGqIsfnbvPRrvk4Z7dA4n+EMhPDq2iirU1ow460lzSXzSfXr0Q8Zs5ILQ0v6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Um6Zuu/bGzmsot6eUqEFrsilIT57vdGTeSZM1Cf2i8I=;
 b=E6r56KirHnCl+Mj2Npt5wi49+y2K2NvBWJHqyoY9n/uXe1/8zbqpsid91xwRkURRb1AdnR4cKxupbVfOruDxHh6OV44MI0JcgwOJ8FlTPVSEA25XgEnk7Z8IlwwzCMhaP6xUzX/vdEFrNJIuT7YJnB2MhrsMs3o0lQTj74sjND8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 (2603:10b6:510:40f::24) by IA0PR12MB8694.namprd12.prod.outlook.com
 (2603:10b6:208:488::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 16 Dec
 2026 06:53:09 +0000
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235]) by PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 06:53:09 +0000
Message-ID: <ff7e3654-6810-4a51-a327-90fb586bc54f@amd.com>
Date: Wed, 16 Dec 2026 12:23:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/5] platform/x86/amd/wmi: Add AMD Overclocking (AOD)
 WMI driver
To: Mario Limonciello <superm1@kernel.org>, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, W_Armin@gmx.de
Cc: platform-driver-x86@vger.kernel.org, mpearson-lenovo@squebb.ca,
 prasanth.ksr@dell.com, Dell.Client.Kernel@dell.com
References: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
 <20261214173144.1762957-3-Shyam-sundar.S-k@amd.com>
 <07be7130-eaf9-46f1-8d09-97682b9a4a86@kernel.org>
Content-Language: en-US
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
In-Reply-To: <07be7130-eaf9-46f1-8d09-97682b9a4a86@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0253.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::7) To PH8PR12MB999319.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB999319:EE_|IA0PR12MB8694:EE_
X-MS-Office365-Filtering-Correlation-Id: c6bd5ff9-04d5-4de0-a9c4-08df5b413ead
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|5023799004|261022115727099003|6133799003|261021121427099003|261021135927099003|261022113327099003|261021123027099003|261022105027099003|261009223027099003|261022075727099003|3023799007|261021133027099003|261021130227099003|22082099003|18002099003|261026140227099003|56012099006|261026130827099003|261026121527099003|261026135527099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TVqIACE9S+MRtImXfn6Yh3ch6tBCFWzIfgfLkAQO46ZxLBrhdqwND2EgsdAhQ3YvsO6W+XrAr0R3l2PXWXDJ1EFaG6i8TPIjnjyl0FtVh8RfZkyC1XziyHANm95HW+/F0lC/F5W0/uFuMqhCK3bbVJ6oItou6dNw3tpXWgnLd6MrmlMQ7PJqP8Bws7U+p4v3kj6kuNj+yBk5rI2dw9ZXG3VulnoUP1D5OMvPC12PKfiuFj83RZynTeNDGxKQvwIAGeutecHzWPQPrpD6Vx1XfUa+O5Y96HjXrMDSUNR8WGbnbPA8Ls6Yq6W10d4REo+4sFITzd0kKOrmSVGLksg5cvvOj5GBO9YyogEwo4cvDUXUk9okJFbQWPH8WQMh803aMklrgJGwtGY4cSjSN+RmBRQhEOdsA4HnMssJB5Mgf/rJ8dskFippjvPhoD6g0yvdj5imjPv08Sj7P3K9Ll5j5W/07t78xrKS62+S8r059uqA3wylwf6TnbWEOkbxVgagoxuTD1Tf8EukCc3qoDwcqfy5wHRTpECz6T8jFzseGKeNlstdbihAXvqiSSEqncnVprw0m2MYtyUKF+h9ntLuKg0Beh2DznGNvKnHuLywezXPGvjvIPgXoFY/qnE4n3gQQIjqY28fCYi5YT/4sD88tFRnW12XQbD1SIxjjEPH9Eo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB999319.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(5023799004)(261022115727099003)(6133799003)(261021121427099003)(261021135927099003)(261022113327099003)(261021123027099003)(261022105027099003)(261009223027099003)(261022075727099003)(3023799007)(261021133027099003)(261021130227099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(261026130827099003)(261026121527099003)(261026135527099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OEhvaTZrL1hPMk1Ea1RiK3JPY3dISWpDS0JGS3U1cGxTK3llUVhuMU5JeGkx?=
 =?utf-8?B?aGF2ekphWHlrQzFRUW1pTERpM3ZEaDI5b1RWbm9pZWlTSXdDQ1hqNlk0NzNp?=
 =?utf-8?B?amIyekd6UzNVUHRTSjdibGV0R1RmNzgwK1phdEFROTRxdWVSSjVkMlFCRXp4?=
 =?utf-8?B?d2FXb1dveVFTbmxTSm9RQ0QwS2tmVHZvU0lhdms3Qnlrb3c2RktTN2ZCbERI?=
 =?utf-8?B?bzRnbkgycWh5VnI5SDJ1bEtHZ3N4dFltYmhxc05IdUJOUlZwbHkrZ1hMVGJL?=
 =?utf-8?B?dUtQdjh5Q1BiT2cyNlFzWkpMVXg2Sk44dnFEWUhhNGl1eG5JMzZ5YXdHcUZI?=
 =?utf-8?B?TG5qRUxZYnNWYWx0OXU5dkRSU1hJMnViMHIwZ2d1dSs1TkZCc3hHNkZKT3dw?=
 =?utf-8?B?MlorcTAzbE0xZWo1U2piRVpzTE1uK2NPQzUvUGhKNkNSNGN1Zk5EZFV2SStj?=
 =?utf-8?B?TjhSK1IxOUoxVVdQT3kwTkhIRVZzdmZmZkc5eVdIK3R3L3VZYXp0MnpKYlBz?=
 =?utf-8?B?SXVKdmRTWHdnWDl4cGFic3ljR1o1TDNWem1TNlBqVVZVUEIvS2NXNWFmMXVh?=
 =?utf-8?B?ZVBpdjdiV2tlaFZZMjBRUFhKNXV1cWFkK24zUlNEd0dGbSsyV2tEWmdDWTgx?=
 =?utf-8?B?eWVtb2I1V1VzR3JnNmpDbkdKeTBYRU92b3JkL0NrV2d6MmJ6V3ZURzhob2ZN?=
 =?utf-8?B?bmdyNnFaN3BtRWRVYlpMdEdFSFdWR2xtUjVKS1Q1SFA5d1dzSWxRb0tLaGll?=
 =?utf-8?B?QmxZRkp0TmhpVEJMek5SaTFTTm5WVXFFeGkzdUJZeGtKVFdwc24zSGQ0aGVm?=
 =?utf-8?B?SEUxTWlDY0IrU2pZNWIydXRnaTgrQmlQbVhiYU5YZFc1L2NtVDhiVDJnRFdT?=
 =?utf-8?B?U0laVnJzaC9SS0NrcWpHaEhDNDZ0VnpWRjBZeHRPdFNFWmtKc2RSQUdzUytu?=
 =?utf-8?B?RkZ6dkxPYTVKNndNWjlUK3luWnQyVU5yalJod2g1OTNuUkpzVk5WcjVtRXE1?=
 =?utf-8?B?SjVNb0IvNExSL3pWUlJlNzBnVExaUVBuVUhtSHg1Ni9pSVJtQ0ZieGNhRm1B?=
 =?utf-8?B?Mis1cVhVaUFJUjN2QWxqYm5oWjUwYTVNSWE0RndKRkxENUxCblpaVkY0TTQx?=
 =?utf-8?B?N0d3Tlg4UnI2Z01VMHE2c0gycCtKSFVuVU5RNDJJdDlNRzZ0QlZtOWZjRDRY?=
 =?utf-8?B?enREYUlQaXJxUXhKdUgxZUdldkhGaXUxL0NoWnp6YWVYb29SUTN0ZEJsbWw0?=
 =?utf-8?B?MDhjZjd6YVZ4UHdxL0NZaUNxOG5rQ2FqQUhqaERGSUdvdHZXVkdSUi9zUXZ0?=
 =?utf-8?B?azlkOFQxbzBhSlNQZytlWkhJdnZOZXRFbVhTZndxK0ZGOWNiRVJzdFhJZ3p3?=
 =?utf-8?B?Y3NTbW1mUUZJM1dnRytkSzhRM3IwNDBla3dnanFVZGhLSXNxOUtaT3Y0L2x6?=
 =?utf-8?B?NzdGRG5kbk9OdVQ3RFF1UVFISmhUTUJ2d2xYbllhK1NtODNRakthSTkwQ002?=
 =?utf-8?B?VXNpSE85ZE1QcUdRbkxPTy9ZUDRFMFVIelZEWUErd0w0c1dvRTRSVDYyN1RU?=
 =?utf-8?B?MnFuTjlCR1dISjd4VFFxbnNPRlhKTCtMcVlSdDZoVFZlZGsreld5ZE9wVGho?=
 =?utf-8?B?eXdrN09XWER0N3JPd1BWYVdsMm5wV2NYclVkVUp2TjhxOUtUREs4S0lvclBS?=
 =?utf-8?B?elArM0hNaTM5a3NDU0Ewb0JxOFk2VVVzZCtjREI0TTNDeTgvSm0vTXNCWnM1?=
 =?utf-8?B?OXBlQlRETHNkTFVNV1FzN1A0Znp2ZjVPelB0WjRyOHYzU01iVUlPMXp2QWxa?=
 =?utf-8?B?MU5PczZVdmo2eURoeFVjVjFoRGFHeDV1RTFRZThnZ1BxUnRiVFdtZ3JERjZM?=
 =?utf-8?B?cnJ3Y01ndDBFT0cvV2FwZjFlcnNSWXdJL0FzNVB1aVhoMFo2SG9CUXZ3OU9u?=
 =?utf-8?B?NnZhSW5rNGM4dmcrcWVCWnhOSzh3WlZ5eDljekc2dDM2c2hiNDV5Z0tSUURp?=
 =?utf-8?B?dW1YRUpkellRaThqR3VyVDY5RGRyS1lCZnhreE1jbGFIOTErYzlYa0Q1SSsx?=
 =?utf-8?B?Q1BRYmxRSGp0Zkd0TDZaTm13b09wQ1ROY0dQZFJyU1gxekZlZmRDMVAzRXA4?=
 =?utf-8?B?WTR4Q2s3Y0wxcGNMRmRhTCs1Zm80UjNGcnE0WWU3czI2UVA5STlJTFFNRjYv?=
 =?utf-8?B?VFlCTkYrUVBvQzRxUDNVZ2hvZHhVcklvZzdvdDhyU2hzWE15WkdveUUxRTVh?=
 =?utf-8?B?bUdDeEZJbTJnU1grc0wvdytSOXJKdzZqa3RXQlFhMmtGYm9IQm15Y1JYV0Vu?=
 =?utf-8?Q?ZupMfQ98dV4CwBI04w?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6bd5ff9-04d5-4de0-a9c4-08df5b413ead
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB999319.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:53:09.5814
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: koxP24kaEidXbWRxqhUVM13yTb7j4JRIHt7ih0pzf5z8o2G4WiY22Hv1X56CnuTnzzSFgCS0AEN9yCmaBtugsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8694



On 15-12-2026 23:04, Mario Limonciello wrote:
> 
> 
> On 12/14/26 11:31, Shyam Sundar S K wrote:
>> AMD Ryzen platforms implement the AMD Overclocking (AOD) interface in the
>> platform firmware and expose it through a WMI device. The interface is
>> command based: the firmware lists the commands it supports, and for each
>> command the supported range or list of values can be queried and a new
>> value can be applied. On Windows, this interface is used by AMD Ryzen
>> Master.
>>
>> Add a driver for this WMI device. The settings are firmware setup options
>> that apply on the next boot, so they are exposed through the firmware
>> attributes class in /sys/class/firmware-attributes/amd-wmi-aod/, like
>> other drivers do for BIOS settings. As a start, the following settings
>> are supported:
>>   - PPT, TDC and EDC limits (write-only) along with their supported range
>>     and step size
>>   - SMT enable
>>   - current memory clock (read-only)
>>
>> The firmware stores new values in its setup variables and applies them
>> on the next reboot. It does not report the active PPT, TDC and EDC
>> limits, so their current_value is write-only.
>>
>> During probe, the driver calls the Init() method, which the firmware
>> expects before any other method, and reads the list of supported
>> commands. A setting is only created if the firmware lists the matching
>> command, and the property flag of each command is used to pick between
>> range and discrete value checks.
>>
>> The firmware supports many more commands, more settings can be added
>> later as needed.
>>
>> Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
>> ---
>>   MAINTAINERS                           |   6 +
>>   drivers/platform/x86/amd/Kconfig      |   1 +
>>   drivers/platform/x86/amd/Makefile     |   1 +
>>   drivers/platform/x86/amd/wmi/Kconfig  |  21 +
>>   drivers/platform/x86/amd/wmi/Makefile |   8 +
>>   drivers/platform/x86/amd/wmi/aod.c    | 793 ++++++++++++++++++++++++++
>>   6 files changed, 830 insertions(+)
>>   create mode 100644 drivers/platform/x86/amd/wmi/Kconfig
>>   create mode 100644 drivers/platform/x86/amd/wmi/Makefile
>>   create mode 100644 drivers/platform/x86/amd/wmi/aod.c
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 7f2897d6ec30..cbf2bda8fa8c 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -1364,6 +1364,12 @@ F:    drivers/spi/spi-amd-pci.c
>>   F:    drivers/spi/spi-amd.c
>>   F:    drivers/spi/spi-amd.h
>>   +AMD WMI AOD DRIVER
>> +M:    Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
>> +L:    platform-driver-x86@vger.kernel.org
>> +S:    Supported
>> +F:    drivers/platform/x86/amd/wmi/
>> +
>>   AMD XDNA DRIVER
>>   M:    Min Ma <mamin506@gmail.com>
>>   M:    Lizhi Hou <lizhi.hou@amd.com>
>> diff --git a/drivers/platform/x86/amd/Kconfig b/drivers/platform/x86/amd/Kconfig
>> index a1a74ef6c859..8f51901f98ca 100644
>> --- a/drivers/platform/x86/amd/Kconfig
>> +++ b/drivers/platform/x86/amd/Kconfig
>> @@ -7,6 +7,7 @@ source "drivers/platform/x86/amd/hsmp/Kconfig"
>>   source "drivers/platform/x86/amd/pmf/Kconfig"
>>   source "drivers/platform/x86/amd/pmc/Kconfig"
>>   source "drivers/platform/x86/amd/hfi/Kconfig"
>> +source "drivers/platform/x86/amd/wmi/Kconfig"
>>     config AMD_3D_VCACHE
>>       tristate "AMD 3D V-Cache Performance Optimizer Driver"
>> diff --git a/drivers/platform/x86/amd/Makefile b/drivers/platform/x86/amd/Makefile
>> index 2f467dbbfc8a..a3415f83cf03 100644
>> --- a/drivers/platform/x86/amd/Makefile
>> +++ b/drivers/platform/x86/amd/Makefile
>> @@ -13,3 +13,4 @@ obj-$(CONFIG_AMD_WBRF)        += wbrf.o
>>   obj-$(CONFIG_AMD_HALO_LED)    += amd_halo_led.o
>>   obj-$(CONFIG_AMD_ISP_PLATFORM)    += amd_isp4.o
>>   obj-$(CONFIG_AMD_HFI)        += hfi/
>> +obj-y                += wmi/
> 
> Is your thought that this is the first of many AMD drivers in wmi/ subdirectory?

Yes, that's right.

> 
> I think in that case we should migrate amd_halo_led to the new directory as a patch tailed in the series too.

Sure. That's the thought process. I was planning to move amd_halo_led into wmi/ once this series is accepted.

Thanks,
Shyam

> 
>> diff --git a/drivers/platform/x86/amd/wmi/Kconfig b/drivers/platform/x86/amd/wmi/Kconfig
>> new file mode 100644
>> index 000000000000..0fb6fdc7dad4
>> --- /dev/null
>> +++ b/drivers/platform/x86/amd/wmi/Kconfig
>> @@ -0,0 +1,21 @@
>> +# SPDX-License-Identifier: GPL-2.0-only
>> +#
>> +# AMD WMI drivers
>> +#
>> +
>> +config AMD_WMI_AOD
>> +    tristate "AMD Overclocking (AOD) WMI driver"
>> +    depends on ACPI_WMI
>> +    select FW_ATTR_CLASS
>> +    help
>> +      This driver adds support for the AMD Overclocking (AOD) WMI
>> +      interface found on AMD Ryzen platforms. It allows to change the
>> +      PPT, TDC and EDC limits and the SMT setting of the firmware, and
>> +      to read the current memory clock through the firmware attributes
>> +      class.
>> +
>> +      Changing these settings can make the system unstable or damage
>> +      the hardware. If unsure, say N.
>> +
>> +      To compile this driver as a module, choose M here: the module
>> +      will be called amd-wmi-aod.
>> diff --git a/drivers/platform/x86/amd/wmi/Makefile b/drivers/platform/x86/amd/wmi/Makefile
>> new file mode 100644
>> index 000000000000..4848193aff88
>> --- /dev/null
>> +++ b/drivers/platform/x86/amd/wmi/Makefile
>> @@ -0,0 +1,8 @@
>> +# SPDX-License-Identifier: GPL-2.0
>> +#
>> +# Makefile for linux/drivers/platform/x86/amd/wmi
>> +# AMD WMI drivers
>> +#
>> +
>> +obj-$(CONFIG_AMD_WMI_AOD)    += amd-wmi-aod.o
>> +amd-wmi-aod-y            := aod.o
>> diff --git a/drivers/platform/x86/amd/wmi/aod.c b/drivers/platform/x86/amd/wmi/aod.c
>> new file mode 100644
>> index 000000000000..251896bb7429
>> --- /dev/null
>> +++ b/drivers/platform/x86/amd/wmi/aod.c
>> @@ -0,0 +1,793 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * AMD Overclocking (AOD) WMI driver
>> + *
>> + * Copyright (c) 2026, Advanced Micro Devices, Inc.
>> + * All Rights Reserved.
>> + *
>> + * Author: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
>> + */
>> +
>> +#include <linux/align.h>
>> +#include <linux/cleanup.h>
>> +#include <linux/compiler_attributes.h>
>> +#include <linux/container_of.h>
>> +#include <linux/dev_printk.h>
>> +#include <linux/device.h>
>> +#include <linux/device/devres.h>
>> +#include <linux/err.h>
>> +#include <linux/errno.h>
>> +#include <linux/firmware_attributes.h>
>> +#include <linux/gfp_types.h>
>> +#include <linux/kdev_t.h>
>> +#include <linux/kobject.h>
>> +#include <linux/kstrtox.h>
>> +#include <linux/minmax.h>
>> +#include <linux/module.h>
>> +#include <linux/mutex.h>
>> +#include <linux/slab.h>
>> +#include <linux/string.h>
>> +#include <linux/sysfs.h>
>> +#include <linux/types.h>
>> +#include <linux/units.h>
>> +#include <linux/wmi.h>
>> +
>> +#include <linux/byteorder/generic.h>
>> +
>> +#define DRIVER_NAME            "amd-wmi-aod"
>> +#define AMD_AOD_WMI_GUID        "95F20B61-3D44-41F8-87E1-03CBF94C4E8F"
>> +
>> +/* WMI method IDs */
>> +#define AOD_QUERY_VERSION        1
>> +#define AOD_INIT            2
>> +#define AOD_GET_OBJECT_ID        3
>> +#define AOD_GET_DVALUES            4
>> +#define AOD_RUN_COMMAND            5
>> +#define AOD_GET_MINMAX_STEPPING        6
>> +#define AOD_GET_DIMM_SPD_DATA        7
>> +#define AOD_GET_OBJECT_ID2        8
>> +#define AOD_GET_RMP_DATA        9
>> +#define AOD_GET_OPP_TABLE        10
>> +#define AOD_GET_OPP_DATA        11
>> +
>> +#define AOD_MAX_OID_COUNT        64
>> +#define AOD_OID_STRING_LEN        64
>> +#define AOD_DVALUES_COUNT        100
>> +
>> +/* Property flag of a command: discrete values or a linear range */
>> +#define AOD_PROPERTY_LINEAR        1
>> +
>> +/* WMI strings are aligned on a 2-byte boundary inside WMI buffers */
>> +#define AOD_WMI_STRING_ALIGN        2
>> +
>> +/*
>> + * GetObjectID/GetObjectID2 result: the length, followed by the ID and the
>> + * property arrays, followed by AOD_MAX_OID_COUNT WMI strings.
>> + *
>> + * The MOF defines fixed-size arrays for all results, so shorter buffers
>> + * are rejected.
>> + */
>> +struct amd_aod_oid_result {
>> +    __le32 length;
>> +    __le32 id[AOD_MAX_OID_COUNT];
>> +    __le32 property[AOD_MAX_OID_COUNT];
>> +} __packed;
>> +
>> +struct amd_aod_dvalues_result {
>> +    __le32 id;
>> +    __le32 current_value;
>> +    __le32 length;
>> +    __le32 dvalues[AOD_DVALUES_COUNT];
>> +} __packed;
>> +
>> +struct amd_aod_minmax_result {
>> +    __le32 id;
>> +    __le32 current_value;
>> +    __le32 min;
>> +    __le32 max;
>> +    __le32 stepping;
>> +} __packed;
>> +
>> +/* Start of the RunCommand result buffer */
>> +struct amd_aod_run_command_result {
>> +    __le16 smi_cmd;
>> +    __le32 smi_status;
>> +} __packed;
>> +
>> +/* Command list returned by GetObjectID/GetObjectID2 */
>> +struct amd_aod_oid_package {
>> +    u32 length;
>> +    u32 id[AOD_MAX_OID_COUNT];
>> +    u32 property[AOD_MAX_OID_COUNT];
>> +    char id_string[AOD_MAX_OID_COUNT][AOD_OID_STRING_LEN];
>> +};
>> +
>> +enum amd_aod_cmd {
>> +    AOD_CMD_MEM_CLOCK    = 0x00020001,
>> +    AOD_CMD_SMT_ENABLE    = 0x00020026,
>> +    AOD_CMD_PPT_LIMIT    = 0x00050001,
>> +    AOD_CMD_TDC_LIMIT    = 0x00050002,
>> +    AOD_CMD_EDC_LIMIT    = 0x00050003,
>> +};
>> +
>> +enum amd_aod_setting {
>> +    AOD_SETTING_PPT,
>> +    AOD_SETTING_TDC,
>> +    AOD_SETTING_EDC,
>> +    AOD_SETTING_MEM_CLOCK,
>> +    AOD_SETTING_SMT,
>> +    AOD_SETTING_MAX,
>> +};
>> +
>> +/*
>> + * The Getdvalues and GetMinMaxSteppingValues results are kept here instead
>> + * of on the stack because of their size. Like all WMI calls they are
>> + * protected by the lock.
>> + */
>> +struct amd_aod_data {
>> +    struct wmi_device *wdev;
>> +    u32 version;
>> +    struct mutex lock;    /* Serializes WMI calls and protects the fields below */
>> +    struct amd_aod_dvalues_result dvalues;
>> +    struct amd_aod_minmax_result minmax;
>> +    bool supported[AOD_SETTING_MAX];
>> +    bool linear[AOD_SETTING_MAX];
>> +    struct device *class_dev;
>> +    struct kset *attr_kset;
>> +    struct amd_aod_fw_setting *fw_settings[AOD_SETTING_MAX];
>> +};
>> +
>> +/* A setting exposed as a firmware attribute */
>> +struct amd_aod_fw_setting {
>> +    struct kobject kobj;
>> +    struct amd_aod_data *data;
>> +    enum amd_aod_setting setting;
>> +};
>> +
>> +#define to_amd_aod_fw_setting(_kobj)    container_of(_kobj, struct amd_aod_fw_setting, kobj)
>> +
>> +/* Attribute name, description and sysfs units per firmware unit */
>> +static const struct {
>> +    const char *name;
>> +    const char *display_name;
>> +    u32 scale;
>> +} amd_aod_setting_info[AOD_SETTING_MAX] = {
>> +    [AOD_SETTING_PPT] = { "ppt_limit", "PPT limit (uW)", MICROWATT_PER_MILLIWATT },
>> +    [AOD_SETTING_TDC] = { "tdc_limit", "TDC limit (mA)", 1 },
>> +    [AOD_SETTING_EDC] = { "edc_limit", "EDC limit (mA)", 1 },
>> +    [AOD_SETTING_MEM_CLOCK] = { "mem_clock", "Memory clock (MHz)", 1 },
>> +    [AOD_SETTING_SMT] = { "smt_enable", "SMT enable", 1 },
>> +};
>> +
>> +static const enum amd_aod_cmd amd_aod_setting_cmd[AOD_SETTING_MAX] = {
>> +    [AOD_SETTING_PPT] = AOD_CMD_PPT_LIMIT,
>> +    [AOD_SETTING_TDC] = AOD_CMD_TDC_LIMIT,
>> +    [AOD_SETTING_EDC] = AOD_CMD_EDC_LIMIT,
>> +    [AOD_SETTING_MEM_CLOCK] = AOD_CMD_MEM_CLOCK,
>> +    [AOD_SETTING_SMT] = AOD_CMD_SMT_ENABLE,
>> +};
>> +
>> +static bool amd_aod_is_limit(enum amd_aod_setting setting)
>> +{
>> +    switch (setting) {
>> +    case AOD_SETTING_PPT:
>> +    case AOD_SETTING_TDC:
>> +    case AOD_SETTING_EDC:
>> +        return true;
>> +    default:
>> +        return false;
>> +    }
>> +}
>> +
>> +/*
>> + * The firmware reads the input buffer even for methods that take no
>> + * arguments, so a dummy 32-bit argument is passed to those methods.
>> + */
>> +static int amd_aod_call(struct amd_aod_data *data, u32 method_id, u32 arg,
>> +            struct wmi_buffer *out, size_t min_size)
>> +{
>> +    __le32 in_arg = cpu_to_le32(arg);
>> +    const struct wmi_buffer in = {
>> +        .length = sizeof(in_arg),
>> +        .data = &in_arg,
>> +    };
>> +
>> +    return wmidev_invoke_method(data->wdev, 0, method_id, &in, out, min_size);
>> +}
>> +
>> +static int amd_aod_init(struct amd_aod_data *data)
>> +{
>> +    struct wmi_buffer out;
>> +    int ret;
>> +
>> +    ret = amd_aod_call(data, AOD_INIT, 0, &out, sizeof(u8));
>> +    if (ret)
>> +        return ret;
>> +
>> +    dev_dbg(&data->wdev->dev, "Init status: %u\n", *(u8 *)out.data);
>> +    kfree(out.data);
>> +
>> +    return 0;
>> +}
>> +
>> +static int amd_aod_query_version(struct amd_aod_data *data)
>> +{
>> +    struct wmi_buffer out;
>> +    int ret;
>> +
>> +    ret = amd_aod_call(data, AOD_QUERY_VERSION, 0, &out, sizeof(__le32));
>> +    if (ret)
>> +        return ret;
>> +
>> +    data->version = le32_to_cpup(out.data);
>> +    kfree(out.data);
>> +
>> +    return 0;
>> +}
>> +
>> +static void amd_aod_parse_object_id(const struct amd_aod_oid_result *res,
>> +                    struct amd_aod_oid_package *pkg)
>> +{
>> +    int i;
>> +
>> +    pkg->length = min(le32_to_cpu(res->length), AOD_MAX_OID_COUNT);
>> +    for (i = 0; i < AOD_MAX_OID_COUNT; i++) {
>> +        pkg->id[i] = le32_to_cpu(res->id[i]);
>> +        pkg->property[i] = le32_to_cpu(res->property[i]);
>> +    }
>> +}
>> +
>> +static int amd_aod_parse_names(const struct wmi_buffer *out, struct amd_aod_oid_package *pkg)
>> +{
>> +    const struct wmi_string *str;
>> +    size_t offset;
>> +    int ret, i;
>> +
>> +    offset = sizeof(struct amd_aod_oid_result);
>> +    for (i = 0; i < pkg->length; i++) {
>> +        offset = ALIGN(offset, AOD_WMI_STRING_ALIGN);
>> +        if (out->length < offset + sizeof(*str))
>> +            return -EPROTO;
>> +
>> +        str = out->data + offset;
>> +        offset += sizeof(*str) + le16_to_cpu(str->length);
>> +        if (out->length < offset)
>> +            return -EPROTO;
>> +
>> +        ret = wmi_string_to_utf8s(str, (u8 *)pkg->id_string[i],
>> +                      sizeof(pkg->id_string[i]));
>> +        if (ret < 0)
>> +            return ret;
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>> +/*
>> + * The command names are not used by the driver, but they are always parsed
>> + * because firmware may signal errors by returning a truncated buffer.
>> + */
>> +static int amd_aod_get_object_id(struct amd_aod_data *data, u32 method_id,
>> +                 struct amd_aod_oid_package *pkg)
>> +{
>> +    struct wmi_buffer out;
>> +    int ret;
>> +
>> +    ret = amd_aod_call(data, method_id, 0, &out, sizeof(struct amd_aod_oid_result));
>> +    if (ret)
>> +        return ret;
>> +
>> +    struct amd_aod_oid_result *res __free(kfree) = out.data;
>> +
>> +    amd_aod_parse_object_id(res, pkg);
>> +
>> +    return amd_aod_parse_names(&out, pkg);
>> +}
>> +
>> +static int amd_aod_get_dvalues(struct amd_aod_data *data, u32 cmd_id)
>> +{
>> +    struct wmi_buffer out;
>> +    int ret;
>> +
>> +    ret = amd_aod_call(data, AOD_GET_DVALUES, cmd_id, &out, sizeof(data->dvalues));
>> +    if (ret)
>> +        return ret;
>> +
>> +    memcpy(&data->dvalues, out.data, sizeof(data->dvalues));
>> +    kfree(out.data);
>> +
>> +    return 0;
>> +}
>> +
>> +static int amd_aod_get_minmax_stepping(struct amd_aod_data *data, u32 cmd_id)
>> +{
>> +    struct wmi_buffer out;
>> +    int ret;
>> +
>> +    ret = amd_aod_call(data, AOD_GET_MINMAX_STEPPING, cmd_id, &out, sizeof(data->minmax));
>> +    if (ret)
>> +        return ret;
>> +
>> +    memcpy(&data->minmax, out.data, sizeof(data->minmax));
>> +    kfree(out.data);
>> +
>> +    return 0;
>> +}
>> +
>> +static int amd_aod_run_command(struct amd_aod_data *data, u32 cmd_id, u32 value, u32 *status)
>> +{
>> +    __le32 args[2] = { cpu_to_le32(cmd_id), cpu_to_le32(value) };
>> +    const struct wmi_buffer in = {
>> +        .length = sizeof(args),
>> +        .data = args,
>> +    };
>> +    const struct amd_aod_run_command_result *res;
>> +    struct wmi_buffer out;
>> +    int ret;
>> +
>> +    ret = wmidev_invoke_method(data->wdev, 0, AOD_RUN_COMMAND, &in, &out, sizeof(*res));
>> +    if (ret)
>> +        return ret;
>> +
>> +    res = out.data;
>> +    *status = le32_to_cpu(res->smi_status);
>> +    kfree(out.data);
>> +
>> +    return 0;
>> +}
>> +
>> +static int amd_aod_set_value(struct amd_aod_data *data, u32 cmd_id, u32 value)
>> +{
>> +    u32 status;
>> +    int ret;
>> +
>> +    ret = amd_aod_run_command(data, cmd_id, value, &status);
>> +    if (ret)
>> +        return ret;
>> +
>> +    return status ? -EIO : 0;
>> +}
>> +
>> +/* Read the current value, using the method that matches the command property */
>> +static int amd_aod_get_current(struct amd_aod_data *data, enum amd_aod_setting setting,
>> +                   u64 *value)
>> +{
>> +    u32 cmd_id = amd_aod_setting_cmd[setting];
>> +    int ret;
>> +
>> +    if (data->linear[setting]) {
>> +        ret = amd_aod_get_minmax_stepping(data, cmd_id);
>> +        if (ret)
>> +            return ret;
>> +
>> +        if (le32_to_cpu(data->minmax.id) != cmd_id)
>> +            return -EPROTO;
>> +
>> +        *value = le32_to_cpu(data->minmax.current_value);
>> +        return 0;
>> +    }
>> +
>> +    ret = amd_aod_get_dvalues(data, cmd_id);
>> +    if (ret)
>> +        return ret;
>> +
>> +    if (le32_to_cpu(data->dvalues.id) != cmd_id)
>> +        return -EPROTO;
>> +
>> +    *value = le32_to_cpu(data->dvalues.current_value);
>> +
>> +    return 0;
>> +}
>> +
>> +/*
>> + * Linear commands accept values within the min/max range in multiples of
>> + * the step size, discrete commands only accept the values listed by the
>> + * firmware.
>> + */
>> +static int amd_aod_check_value(struct amd_aod_data *data, enum amd_aod_setting setting,
>> +                   u32 value)
>> +{
>> +    u32 cmd_id = amd_aod_setting_cmd[setting];
>> +    u32 min, max, step, count, i;
>> +    int ret;
>> +
>> +    if (data->linear[setting]) {
>> +        ret = amd_aod_get_minmax_stepping(data, cmd_id);
>> +        if (ret)
>> +            return ret;
>> +
>> +        min = le32_to_cpu(data->minmax.min);
>> +        max = le32_to_cpu(data->minmax.max);
>> +        step = le32_to_cpu(data->minmax.stepping);
>> +
>> +        if (value < min || value > max)
>> +            return -EINVAL;
>> +
>> +        if (step && (value - min) % step)
>> +            return -EINVAL;
>> +
>> +        return 0;
>> +    }
>> +
>> +    ret = amd_aod_get_dvalues(data, cmd_id);
>> +    if (ret)
>> +        return ret;
>> +
>> +    count = min(le32_to_cpu(data->dvalues.length), AOD_DVALUES_COUNT);
>> +    for (i = 0; i < count; i++) {
>> +        if (le32_to_cpu(data->dvalues.dvalues[i]) == value)
>> +            return 0;
>> +    }
>> +
>> +    return -EINVAL;
>> +}
>> +
>> +static int amd_aod_store(struct amd_aod_data *data, enum amd_aod_setting setting, u32 value)
>> +{
>> +    int ret;
>> +
>> +    guard(mutex)(&data->lock);
>> +
>> +    ret = amd_aod_check_value(data, setting, value);
>> +    if (ret)
>> +        return ret;
>> +
>> +    return amd_aod_set_value(data, amd_aod_setting_cmd[setting], value);
>> +}
>> +
>> +static ssize_t type_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +    enum amd_aod_setting setting = to_amd_aod_fw_setting(kobj)->setting;
>> +
>> +    return sysfs_emit(buf, "%s\n", amd_aod_is_limit(setting) ? "integer" : "enumeration");
>> +}
>> +
>> +static ssize_t display_name_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +    enum amd_aod_setting setting = to_amd_aod_fw_setting(kobj)->setting;
>> +
>> +    return sysfs_emit(buf, "%s\n", amd_aod_setting_info[setting].display_name);
>> +}
>> +
>> +static ssize_t current_value_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +    struct amd_aod_fw_setting *fw = to_amd_aod_fw_setting(kobj);
>> +    struct amd_aod_data *data = fw->data;
>> +    u64 value;
>> +    int ret;
>> +
>> +    guard(mutex)(&data->lock);
>> +
>> +    ret = amd_aod_get_current(data, fw->setting, &value);
>> +    if (ret)
>> +        return ret;
>> +
>> +    return sysfs_emit(buf, "%llu\n", value * amd_aod_setting_info[fw->setting].scale);
>> +}
>> +
>> +static ssize_t current_value_store(struct kobject *kobj, struct kobj_attribute *attr,
>> +                   const char *buf, size_t count)
>> +{
>> +    struct amd_aod_fw_setting *fw = to_amd_aod_fw_setting(kobj);
>> +    u32 scale = amd_aod_setting_info[fw->setting].scale;
>> +    bool enable;
>> +    u32 value;
>> +    int ret;
>> +
>> +    if (fw->setting == AOD_SETTING_SMT) {
>> +        ret = kstrtobool(buf, &enable);
>> +        value = enable;
>> +    } else {
>> +        ret = kstrtou32(buf, 10, &value);
>> +    }
>> +    if (ret)
>> +        return ret;
>> +
>> +    if (value % scale)
>> +        return -EINVAL;
>> +
>> +    ret = amd_aod_store(fw->data, fw->setting, value / scale);
>> +    if (ret)
>> +        return ret;
>> +
>> +    return count;
>> +}
>> +
>> +static ssize_t amd_aod_range_show(struct kobject *kobj, char *buf, int field)
>> +{
>> +    struct amd_aod_fw_setting *fw = to_amd_aod_fw_setting(kobj);
>> +    struct amd_aod_data *data = fw->data;
>> +    u64 value;
>> +    int ret;
>> +
>> +    guard(mutex)(&data->lock);
>> +
>> +    ret = amd_aod_get_minmax_stepping(data, amd_aod_setting_cmd[fw->setting]);
>> +    if (ret)
>> +        return ret;
>> +
>> +    switch (field) {
>> +    case 0:
>> +        value = le32_to_cpu(data->minmax.min);
>> +        break;
>> +    case 1:
>> +        value = le32_to_cpu(data->minmax.max);
>> +        break;
>> +    default:
>> +        value = le32_to_cpu(data->minmax.stepping);
>> +        break;
>> +    }
>> +
>> +    return sysfs_emit(buf, "%llu\n", value * amd_aod_setting_info[fw->setting].scale);
>> +}
>> +
>> +static ssize_t min_value_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +    return amd_aod_range_show(kobj, buf, 0);
>> +}
>> +
>> +static ssize_t max_value_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +    return amd_aod_range_show(kobj, buf, 1);
>> +}
>> +
>> +static ssize_t scalar_increment_show(struct kobject *kobj, struct kobj_attribute *attr,
>> +                     char *buf)
>> +{
>> +    return amd_aod_range_show(kobj, buf, 2);
>> +}
>> +
>> +static ssize_t possible_values_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +    struct amd_aod_fw_setting *fw = to_amd_aod_fw_setting(kobj);
>> +    struct amd_aod_data *data = fw->data;
>> +    u32 i, count;
>> +    int len = 0;
>> +    int ret;
>> +
>> +    guard(mutex)(&data->lock);
>> +
>> +    ret = amd_aod_get_dvalues(data, amd_aod_setting_cmd[fw->setting]);
>> +    if (ret)
>> +        return ret;
>> +
>> +    count = min(le32_to_cpu(data->dvalues.length), AOD_DVALUES_COUNT);
>> +    for (i = 0; i < count; i++)
>> +        len += sysfs_emit_at(buf, len, "%s%u", i ? ";" : "",
>> +                     le32_to_cpu(data->dvalues.dvalues[i]));
>> +    len += sysfs_emit_at(buf, len, "\n");
>> +
>> +    return len;
>> +}
>> +
>> +static struct kobj_attribute amd_aod_attr_type = __ATTR_RO(type);
>> +static struct kobj_attribute amd_aod_attr_display_name = __ATTR_RO(display_name);
>> +static struct kobj_attribute amd_aod_attr_current_value = __ATTR_RW_MODE(current_value, 0600);
>> +static struct kobj_attribute amd_aod_attr_min_value = __ATTR_RO(min_value);
>> +static struct kobj_attribute amd_aod_attr_max_value = __ATTR_RO(max_value);
>> +static struct kobj_attribute amd_aod_attr_scalar_increment = __ATTR_RO(scalar_increment);
>> +static struct kobj_attribute amd_aod_attr_possible_values = __ATTR_RO(possible_values);
>> +
>> +static struct attribute *amd_aod_fw_setting_attrs[] = {
>> +    &amd_aod_attr_type.attr,
>> +    &amd_aod_attr_display_name.attr,
>> +    &amd_aod_attr_current_value.attr,
>> +    &amd_aod_attr_min_value.attr,
>> +    &amd_aod_attr_max_value.attr,
>> +    &amd_aod_attr_scalar_increment.attr,
>> +    &amd_aod_attr_possible_values.attr,
>> +    NULL
>> +};
>> +
>> +/*
>> + * The firmware does not report the active PPT, TDC and EDC limits, so
>> + * their current_value can only be written. The memory clock is read-only.
>> + */
>> +static umode_t amd_aod_fw_setting_is_visible(struct kobject *kobj, struct attribute *attr, int n)
>> +{
>> +    enum amd_aod_setting setting = to_amd_aod_fw_setting(kobj)->setting;
>> +    bool limit = amd_aod_is_limit(setting);
>> +
>> +    if (attr == &amd_aod_attr_current_value.attr) {
>> +        if (limit)
>> +            return 0200;
>> +        if (setting == AOD_SETTING_MEM_CLOCK)
>> +            return 0400;
>> +        return attr->mode;
>> +    }
>> +
>> +    if (attr == &amd_aod_attr_possible_values.attr)
>> +        return limit ? 0 : 0444;
>> +
>> +    if (attr == &amd_aod_attr_min_value.attr || attr == &amd_aod_attr_max_value.attr ||
>> +        attr == &amd_aod_attr_scalar_increment.attr)
>> +        return limit ? 0444 : 0;
>> +
>> +    return attr->mode;
>> +}
>> +
>> +static const struct attribute_group amd_aod_fw_setting_group = {
>> +    .attrs = amd_aod_fw_setting_attrs,
>> +    .is_visible = amd_aod_fw_setting_is_visible,
>> +};
>> +__ATTRIBUTE_GROUPS(amd_aod_fw_setting);
>> +
>> +static void amd_aod_fw_setting_release(struct kobject *kobj)
>> +{
>> +    kfree(to_amd_aod_fw_setting(kobj));
>> +}
>> +
>> +static const struct kobj_type amd_aod_fw_setting_ktype = {
>> +    .release = amd_aod_fw_setting_release,
>> +    .sysfs_ops = &kobj_sysfs_ops,
>> +    .default_groups = amd_aod_fw_setting_groups,
>> +};
>> +
>> +static void amd_aod_fw_attr_remove(void *_data)
>> +{
>> +    struct amd_aod_data *data = _data;
>> +    int i;
>> +
>> +    for (i = 0; i < AOD_SETTING_MAX; i++) {
>> +        if (data->fw_settings[i])
>> +            kobject_put(&data->fw_settings[i]->kobj);
>> +    }
>> +
>> +    kset_unregister(data->attr_kset);
>> +    device_unregister(data->class_dev);
>> +}
>> +
>> +static int amd_aod_fw_attr_add_settings(struct amd_aod_data *data)
>> +{
>> +    struct amd_aod_fw_setting *fw;
>> +    int i, ret;
>> +
>> +    for (i = 0; i < AOD_SETTING_MAX; i++) {
>> +        if (!data->supported[i])
>> +            continue;
>> +
>> +        /* The limits are only supported as linear commands */
>> +        if (amd_aod_is_limit(i) && !data->linear[i])
>> +            continue;
>> +
>> +        fw = kzalloc_obj(*fw);
>> +        if (!fw)
>> +            return -ENOMEM;
>> +
>> +        fw->data = data;
>> +        fw->setting = i;
>> +        fw->kobj.kset = data->attr_kset;
>> +
>> +        ret = kobject_init_and_add(&fw->kobj, &amd_aod_fw_setting_ktype, NULL, "%s",
>> +                       amd_aod_setting_info[i].name);
>> +        if (ret) {
>> +            kobject_put(&fw->kobj);
>> +            return ret;
>> +        }
>> +
>> +        data->fw_settings[i] = fw;
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>> +static int amd_aod_fw_attr_init(struct amd_aod_data *data)
>> +{
>> +    struct device *dev = &data->wdev->dev;
>> +    int ret;
>> +
>> +    data->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0), data,
>> +                    "%s", DRIVER_NAME);
>> +    if (IS_ERR(data->class_dev))
>> +        return PTR_ERR(data->class_dev);
>> +
>> +    data->attr_kset = kset_create_and_add("attributes", NULL, &data->class_dev->kobj);
>> +    if (!data->attr_kset) {
>> +        device_unregister(data->class_dev);
>> +        return -ENOMEM;
>> +    }
>> +
>> +    ret = devm_add_action_or_reset(dev, amd_aod_fw_attr_remove, data);
>> +    if (ret)
>> +        return ret;
>> +
>> +    return amd_aod_fw_attr_add_settings(data);
>> +}
>> +
>> +static void amd_aod_scan_settings(struct amd_aod_data *data,
>> +                  const struct amd_aod_oid_package *pkg)
>> +{
>> +    int i, j;
>> +
>> +    for (i = 0; i < pkg->length; i++) {
>> +        for (j = 0; j < AOD_SETTING_MAX; j++) {
>> +            if (pkg->id[i] != amd_aod_setting_cmd[j])
>> +                continue;
>> +
>> +            data->supported[j] = true;
>> +            data->linear[j] = pkg->property[i] == AOD_PROPERTY_LINEAR;
>> +        }
>> +    }
>> +}
>> +
>> +static int amd_aod_detect_settings(struct amd_aod_data *data)
>> +{
>> +    struct amd_aod_oid_package *pkg __free(kfree) = kzalloc_obj(*pkg);
>> +    int ret;
>> +
>> +    if (!pkg)
>> +        return -ENOMEM;
>> +
>> +    ret = amd_aod_get_object_id(data, AOD_GET_OBJECT_ID, pkg);
>> +    if (ret)
>> +        return ret;
>> +
>> +    amd_aod_scan_settings(data, pkg);
>> +
>> +    /* GetObjectID2 might not be implemented by all firmware versions */
>> +    if (amd_aod_get_object_id(data, AOD_GET_OBJECT_ID2, pkg))
>> +        dev_dbg(&data->wdev->dev, "GetObjectID2 not available\n");
>> +    else
>> +        amd_aod_scan_settings(data, pkg);
>> +
>> +    return 0;
>> +}
>> +
>> +static int amd_aod_probe(struct wmi_device *wdev, const void *context)
>> +{
>> +    struct device *dev = &wdev->dev;
>> +    struct amd_aod_data *data;
>> +    int ret;
>> +
>> +    data = devm_kzalloc(dev, sizeof(*data), GFP_KERNEL);
>> +    if (!data)
>> +        return -ENOMEM;
>> +
>> +    data->wdev = wdev;
>> +
>> +    ret = devm_mutex_init(dev, &data->lock);
>> +    if (ret)
>> +        return ret;
>> +
>> +    dev_set_drvdata(dev, data);
>> +
>> +    /* The firmware expects Init() to be called before any other method */
>> +    ret = amd_aod_init(data);
>> +    if (ret)
>> +        return dev_err_probe(dev, ret, "Failed to initialize the AOD interface\n");
>> +
>> +    /* Make sure that the firmware interface is functional */
>> +    ret = amd_aod_query_version(data);
>> +    if (ret)
>> +        return dev_err_probe(dev, ret, "Failed to query AOD interface version\n");
>> +
>> +    ret = amd_aod_detect_settings(data);
>> +    if (ret)
>> +        return dev_err_probe(dev, ret, "Failed to get the list of supported commands\n");
>> +
>> +    ret = amd_aod_fw_attr_init(data);
>> +    if (ret)
>> +        return dev_err_probe(dev, ret, "Failed to create the firmware attributes\n");
>> +
>> +    return 0;
>> +}
>> +
>> +static const struct wmi_device_id amd_aod_id_table[] = {
>> +    { AMD_AOD_WMI_GUID, NULL },
>> +    { }
>> +};
>> +MODULE_DEVICE_TABLE(wmi, amd_aod_id_table);
>> +
>> +static struct wmi_driver amd_aod_driver = {
>> +    .driver = {
>> +        .name = DRIVER_NAME,
>> +        .probe_type = PROBE_PREFER_ASYNCHRONOUS,
>> +    },
>> +    .id_table = amd_aod_id_table,
>> +    .probe = amd_aod_probe,
>> +    .no_singleton = true,
>> +};
>> +module_wmi_driver(amd_aod_driver);
>> +
>> +MODULE_DESCRIPTION("AMD Overclocking (AOD) WMI driver");
>> +MODULE_LICENSE("GPL");
> 
> Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
> 

