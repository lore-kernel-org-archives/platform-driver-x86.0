Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895155;
	b=JpGjCOLn+xuqiWIzRXBcD9LO2zJsWxfvwZBbiSnf7pVgSJ60qnNDR0Z+aCcLu8JllCHu
	 p0NSfcIqbMNwq92dQgwd99ckkTO5ld2haxd387PjsCBWl7vWuWuH1GP8/zd6tuOIG75LX
	 sV3j88DaeFTrIVDcgAE7bL8saynvE4espRJ/sxkCmzGteJncbbLEM2U/tPjqmPuWbP444
	 007u+LBtXfvp4xTON9lH3JSA4xjwbZz/gtCU+udjf80PrShmbMVbB8m8LTqc+RSAuXFDr
	 1+AD+Q4a9munGjb6+xCBdX6B2C9yDmgd3Xd6VQlcLwh7fCPlq3OJGr+Omxs1yVsfCGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895155;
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
	bh=G5NeDTto0GVS+yK5FC7CzBS6Eif9Y94rtw8y6/EtxOI=;
	b=SK5PRpoghSfTOl/KGG1avvF0uP6WxuCFnMwFB8C6Yze5yXyuc5I375SVLLsLt+zSiSk5
	 d9AIITI+aUMNgsHDOx+sMjudxCLi+8ZLemivsCzVH232w6ZgcbcZ1EunpJqRN0t5RZVF2
	 PhyJnWNvoX1BOONxwXnt4vlXuR2Uh8W8IoE3KeLqGKKntxkG831jgpMMGXB4ghgVciQ1S
	 x/uWlqZ2wMWeXNB9Py4qOIsmrD7OlzWs3Sa851PbJKXI09F1b6UqxcM74D8bevUUF9H9O
	 D67di+aWzWgGyH5Yx1Qy+LCg9/XNnE+UYS9jON5UNpgn1u6qqlkIKmovM20Pc4uHwYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SSAM7m98;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.19
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013019.outbound.protection.outlook.com [40.107.201.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B3F606A692;
	Thu, 10 Dec 2026 09:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B3F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SSAM7m98
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S6cFzE1aear9lr8CXMKA/7q+T31uH0Tnd4tGGZH2N6ZLBLEyD63kxBO3uigSznq/uAzvYuUTxqoqlv+DmFjvAdIqRDNoEHorXPXXjaGpU+lyFbe/88quzER/mVzy1ySTSYE6pCEgYfv0UoUmBE3p1f6easKqaKA2rK/mjtBFLR5cD6xozgZpKLiuAsDImnoQlKPmYZFDsKxDegg2u4pSfw3vjdVFEZHtbw2uv0LJDN1hMVIupmZ1dxf0MzHBK/pL6K2lAdHgrpdZV1Q7/jWV0p4jGRHGUqVNMbdox7Eoht53xiOg40g/UI5CmRPKSNSwq/a3C8jHVbK44RhINBrSHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G5NeDTto0GVS+yK5FC7CzBS6Eif9Y94rtw8y6/EtxOI=;
 b=wDyZfrt1ORjpylbSm7zMEKff4xKyF1Zg7Csoj2uV6K+z4vQeVloMrgwnO6uxuIU7S1lWFBRy/xtgDRBaothmRB/MNfAlJKNIXVEJD/V1ufXxg/NDaUfuNatTW4+A6dHS614Eoo7QI1Gk/iu/WCh6qM7/8HAkfS5AzuCLpBxBJ3L5ny09VLH8FXu4g15XDxWnMy+CNePj+4hcAtcmR591gcKeWRIWOSgpHJ+PermDbLyEQtC3iG6EImRFS0ekH6btgrM9LnzQ67yGmYjo+Ephjb9a8GGl4diyXkKqjdcmq/Nt7A0FdPxcLo+kUYEHJTWsjq7xTgVAWjNEsNw4zNmq8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G5NeDTto0GVS+yK5FC7CzBS6Eif9Y94rtw8y6/EtxOI=;
 b=SSAM7m98JDIvMtYQYA4zh++ewmvLeDSGs//aspPO2AMpOmvYB5cztvktdBuuu2VctgBQr+G28H6rpPlDC2ulv31smhcOnwODBhCCtZ64HjYJnVyvidarHXEREYT3mMMSb2e6q/bF9zdN/s2RxzzNGwhdZqbU7lfkIoLFKva1Mf0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB7325.namprd12.prod.outlook.com (2603:10b6:510:217::19)
 by DS2PR12MB285917.namprd12.prod.outlook.com (2603:10b6:8:401::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:32:33 +0000
Received: from PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc]) by PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:32:32 +0000
Message-ID: <946b85d0-d28f-44f4-accf-b2b8f5e5da9a@amd.com>
Date: Thu, 10 Dec 2026 15:02:27 +0530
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
 <71826be2-bb35-4567-9b4c-0684729e6481@amd.com>
 <ef8d6266-0eb7-4cc4-955e-db09e6c5d9b8@amd.com>
Content-Language: en-US
From: "M K, Muralidhara" <muralimk@amd.com>
In-Reply-To: <ef8d6266-0eb7-4cc4-955e-db09e6c5d9b8@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0159.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1cf::9) To PH8PR12MB7325.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7325:EE_|DS2PR12MB285917:EE_
X-MS-Office365-Filtering-Correlation-Id: e3f84bf1-bb9b-4418-0d11-08df56a08445
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261022105027099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|5023799004|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	j9ZqdyqTWFMrj31Y1n6z7tPlJCp2W9uxYV/po1uuvNcGrU2ZV4ntbApqH99sPbyRgQH7Z6LEUhv4cvGS2oEPMg+wh2YKDyrZdTzmZae6HfPpxS1I+AhSX9XIkI2+GMYFMTDJ6AP2Fk2otYNZzxA+jOtFvXsf/istd3wFY0768Fhoe4wjdhvfLHzlzWkAqG7WqYviCxiss3U24+X1uybpJMgrFL1ugsb9qvoZYtYfPqHe4b0HPOx/eyvr67P8OUk0z3s7jGSgptWmu+OG5ypTCDwG6uS7iqX8XnuI9MtKVaq1vqekmHbYjiLRAdoDkNYtnj7eddIjdD3QuTvjKY7EbkKI/KPXbifdVKlOTFHdIXy3Y75s55DyXy0w6ILfrVccwYadOFIh90a6jP3KM2jVw6peXac6wbuE3VCXHsxvTHHwJbSzg0YeMCMb79lQRsUduBTNLa0t+BKmEmZ8LT1m4z9g4WeLohnBnChUrsZyqgp8D4he5jrm/FhWEmTg8IS8olC55nurnRdslGKcY/R7wf9U/rWgfmKerA16fKusD4VKXjzbY29U8FrxtAZOsfe2vpd7sK6661ySYdkgEV+sqmXnOg9oL1OjNZrFYsmWvCBY2VL4eOo35MeC8O3tVl0oFFLY0CR2Yv/99zzFtr+Es3CvfZAi9pJuOnHROaWpdhs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7325.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bmhjRTczVDlrNi8vM1VaVXV3c21YclVPdlh6RS8wWE9oZWV4bkdnUkxtekd6?=
 =?utf-8?B?Nkt3UmtvNmVIeU5KUytRNDVyOEd5dk5uVlNPdHBEY0lxMFZ0S0IvTTNBTDBQ?=
 =?utf-8?B?dkRWUHg4eE5NdTZTOGlIRjJja0FIM2IyUUo0bk5Ib3hQeDBXTHBiUU5CK0tW?=
 =?utf-8?B?UDJhNW1vOUpjZzh1aHhkaHpzb09NU0w1WWRkclptdmEvNnE5K1NYT2NLYS9h?=
 =?utf-8?B?eXFLMEV1ZkNwSm91a25jYy9pSlJQaUhGWlorVUErVVdrSEpwcUNoUk44bmtX?=
 =?utf-8?B?YmhnczdFL28vYjd0dnEvNFZpeGVCSEJ0MXZkTDJLeXhLMS92endlemh6cVB4?=
 =?utf-8?B?bU9RWGRSMjVKTTU3NEllZ0l1TDJqYlFDRWN6TjhKSU43OHJFb3JsN1ZFWnFG?=
 =?utf-8?B?RDBtUWlIQkZHTXM0eGRuek0yaUczZTlXLzczODByN2dhVHhaYVQ0Rm9SSEVU?=
 =?utf-8?B?QnplVHVTTUd6dmF0WUJaTElaZlc4Wm1FL0gzMFR2Ujk0TytObFFvK3R6ajhr?=
 =?utf-8?B?NGRLamdVT2hYTm5JQzRyTFo3Vkd0SG4yZS85N1Y4b1dsNmk2Y01vVTdTQTlx?=
 =?utf-8?B?ZVlXVlU2eXd5RTdURWZUMENTM0lqR2pVNy9TSWh5bER0VUw0VmlrSXdUekNr?=
 =?utf-8?B?NWxuVHdBVTNGdHZtRjF5Z2MxYnZ0eGVOQ0tucktoa000WlcxdFZxSTd4SEt3?=
 =?utf-8?B?UlQyUU5EekJvQys4K3lybEQ3OW03d2dHZ0orbzliTHRjbG13bWdpdGFVZXp0?=
 =?utf-8?B?WDFQM0V5SkpnejQ3SzduTlpUbHVKdE9PS2FUc1RZTERLZHN4RUJyTUZpQ1ZV?=
 =?utf-8?B?Q3kxUkxpUUVWY0QzdkJ3K05xckZvNmoxQk9nUTFEMVk5ejdFM1NCVnJFS3hV?=
 =?utf-8?B?MkZMUC8rNXRYT3BsZ0YwdHlVZFplTnVBQW9mcjg2MXZHaElwN1RWS1hMajd1?=
 =?utf-8?B?dTRTeE03d2dDUWRpYkpkWGtOTTRpT3YrK3duQkZ3Z0owVVZ5OGMrQXYwcUtP?=
 =?utf-8?B?RTRzV0JvWmxHMmIySzc4MVFtMlRJcGg4OUlnVmFKYjhMWlJnMGl1U3d6R2RB?=
 =?utf-8?B?akp6U1piYzRVQWUwbDJ1U24zaDF0TFIzdmFGbFdyNjdIKzBOeTRzN1FLVm5y?=
 =?utf-8?B?OGNsVlE1ZTBWNUh0enFmWDRNSWx1OHR3ZTloaFpucW9qejZ4ekVXdE9HV0lo?=
 =?utf-8?B?Y2NUeHhmak5GdFd1YjEwQ0dSWFVtNGtYV1FxeCtBd20yQTl3WlFrcUhIUGRr?=
 =?utf-8?B?cU9OOUNQUzNFYmJOaFdaYVc1S0ZOOFc2b1BoUHdwRW1zRmJPQStseklEY3hq?=
 =?utf-8?B?Ny8vRENrcnNmelZCVC9GYlJiNFZodGhOR2NtWHdzWGJHanNoVFdMcWZ3K3Bl?=
 =?utf-8?B?N2g2UmxmM2ZGZWhmazhRREhNc21vZVR1OS9sZlIrVUdtMUk1S3BScFN4OVBr?=
 =?utf-8?B?b2NQTWQ5bHpCMzRmRE04Q2dvcHRtWTIvOHFLUDVERDdSanFiN1lqdnhDbFBL?=
 =?utf-8?B?WmdOK1BPcEdPdDVsQ0NqZ1hFTmsyZnZwcys0T2ZqYVhtRVZmNkN2SWdvOWlh?=
 =?utf-8?B?RWlSTTJnQ0lZeStURGY2T1JCeW1QNnB6N3dJOVRwajRhUlJhOHhScHJCanpS?=
 =?utf-8?B?ZGdQaVRpZms2VTByVGdCTE43cFQvNGE4aVRWd2hTeGZudGZmTVU3ZUc3M2ZZ?=
 =?utf-8?B?Q3c1bmpabFBXUm1HZ0J1SnYvMGM0NFZMMW9MTlh1VktmcXV5aDNVcXoxMTRX?=
 =?utf-8?B?cWdZZVRDOVpqSERjblZxekg5c3BtQ3VORmRlenFyNlQyUEg2VWZTcllVM1ov?=
 =?utf-8?B?VFlZRk1mWTNQQk1GRFQ1SHNtd0dhVlVkbDdFdEYwclJJeTVWWHJGMG1sZXRU?=
 =?utf-8?B?ZTEyTXl0VzRLR0FMYU1EVktxbnRMSndnVG5IaHBCNWFicWgzSmxHbVY1N2NX?=
 =?utf-8?B?RDlUZSt0ZHBYcFdSemx4Y3djdEh0UU8vU0FyRUVpUFNhVi9iSFEremRGQzJo?=
 =?utf-8?B?OHQwSHRLbFZ3ejJOVDV2RFhtejhyYjFlZjNDMlJEUzh2UlB5OFZTbGV3Qm9U?=
 =?utf-8?B?bkZ3Wm50VVN4UnUwamh6a0YxR0Zpd1BkZUp3UHNVbVpOODhRN29Xc1hQNGIy?=
 =?utf-8?B?ekFlSWVrUUdPZGtOckY4ZHpPSTJFT3dqSW9jdG9WVUpHS1VvQlFVQjlMckln?=
 =?utf-8?B?R0ZqR2puNEJmUUZyRUxwMVk2MUJXdDN1a1lDMUlUZGRNeThIQytrUTJ0eHZi?=
 =?utf-8?B?elBQZEZickE2d1pOL25ZL2NmR2UxSUtOTk9OOGJDa01oQm4vTTYyemtSbXhM?=
 =?utf-8?Q?Fx8w74GDhvut3e6G2l?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3f84bf1-bb9b-4418-0d11-08df56a08445
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7325.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:32:32.7675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6umFFmlW7p3YGlU8gEtBphhd1vGw5P63E3Nc0RzFCBBT2eTZqioh7PEHlUEuJTLpfhOYDPhxjC23K7FJq8/YEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB285917

Hi Mario,

On 12/10/2026 2:13 AM, Mario Limonciello wrote:
> 
> 
> On 12/7/26 00:36, M K, Muralidhara wrote:
>> Hi Mario,
>>
>> On 12/1/2026 9:59 PM, Mario Limonciello wrote:
>>>
>>>
>>> On 12/1/26 10:11, Muralidhara M K wrote:
>>>> Add smu_response to struct hsmp_message and struct
>>>> hsmp_telemetry_data, set from the polled SMU mailbox status register
>>>> and surfaced to userspace on every HSMP_IOCTL_CMD and
>>>> HSMP_IOCTL_GET_TELEMETRY_DATA call. Both fields fit in existing spare
>>>> bytes, keeping sizeof() and both ioctl command numbers unchanged.
>>>>
>>>> Update Documentation/arch/x86/amd_hsmp.rst to match.
>>>>
>>>> Signed-off-by: Muralidhara M K <muralidhara.mk@amd.com>
>>>> ---
>>>>   Documentation/arch/x86/amd_hsmp.rst  |  23 +++++-
>>>>   arch/x86/include/uapi/asm/amd_hsmp.h |  19 ++++-
>>>>   drivers/platform/x86/amd/hsmp/hsmp.c | 111 +++++++++++++++ 
>>>> +-----------
>>>>   3 files changed, 103 insertions(+), 50 deletions(-)
>>>>
>>>> diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/ 
>>>> arch/ x86/amd_hsmp.rst
>>>> index c483c68dcfad..081082b9c523 100644
>>>> --- a/Documentation/arch/x86/amd_hsmp.rst
>>>> +++ b/Documentation/arch/x86/amd_hsmp.rst
>>>> @@ -193,8 +193,20 @@ The following IOCTLs are defined:
>>>>           __u16    response_sz;            /* Number of expected 
>>>> output/response words */
>>>>           __u32    args[HSMP_MAX_MSG_LEN];        /* argument/ 
>>>> response buffer */
>>>>           __u16    sock_ind;            /* socket number */
>>>> +        __u16    smu_response;            /* Output: raw SMU 
>>>> mailbox status */
>>>>       };
>>>> +  ``msg`` is copied back to userspace after every call, regardless of
>>>> +  whether the ioctl succeeds or fails, so ``smu_response`` is always
>>>> +  visible: 1 means the SMU accepted the message, and any other
>>>> +  nonzero value is an SMU-specific error code. 0 
>>>> (HSMP_STATUS_NOT_READY)
>>>> +  is overloaded: it means either the message was rejected before
>>>> +  dispatch (e.g. an invalid msg_id or argument count, or an unprobed
>>>> +  socket) and never reached the SMU at all, or it was written to the
>>>> +  mailbox but the SMU never responded before the driver's internal
>>>> +  timeout (reported as ``-ETIMEDOUT``). Callers cannot tell these two
>>>> +  0 cases apart from ``smu_response`` alone.
>>>> +
>>>>   ``ioctl(file, HSMP_IOCTL_GET_TELEMETRY_DATA, struct 
>>>> hsmp_telemetry_data *req)``
>>>>     Atomically fetch the firmware metric (telemetry) table for a 
>>>> socket.
>>>>     The ioctl copies the table in one shot, so unlike the metrics_bin
>>>> @@ -206,14 +218,19 @@ The following IOCTLs are defined:
>>>>           __u64 buf; /* User pointer to destination buffer */
>>>>           __u32 size; /* Size of @buf in bytes */
>>>>           __u16 sock_ind; /* Socket index */
>>>> -        __u16 reserved; /* Reserved, must be zero */
>>>> +        __u16 smu_response; /* Output: raw SMU mailbox status */
>>>>       };
>>>>     ``size`` must be non-zero and no larger than the table size 
>>>> firmware
>>>>     reports for that socket; a larger value is rejected with ``- 
>>>> EINVAL``
>>>>     rather than short-written, and a smaller one returns the leading
>>>> -  ``size`` bytes of the snapshot.  A non-zero ``reserved`` is also
>>>> -  rejected with ``-EINVAL``.
>>>> +  ``size`` bytes of the snapshot.  ``req`` is copied back to userspace
>>>> +  with ``smu_response`` filled in, using the same values as ``msg``'s
>>>> +  ``smu_response`` above, on every call that reaches the point of
>>>> +  reading ``req`` from userspace, including failures from there on.
>>>> +  The one exception is a request on an fd not opened for reading,
>>>> +  which is rejected with ``-EPERM`` before ``req`` is read at all, so
>>>> +  there is nothing to copy back.
>>>>     The table layout depends on the protocol version, which userspace
>>>>     reads from the ``protocol_version`` sysfs attribute.  On version 6
>>>> diff --git a/arch/x86/include/uapi/asm/amd_hsmp.h b/arch/x86/ 
>>>> include/ uapi/asm/amd_hsmp.h
>>>> index dcbe89dc4d2b..df91186a7a25 100644
>>>> --- a/arch/x86/include/uapi/asm/amd_hsmp.h
>>>> +++ b/arch/x86/include/uapi/asm/amd_hsmp.h
>>>> @@ -88,6 +88,13 @@ struct hsmp_message {
>>>>       __u16    response_sz;        /* Number of expected output/ 
>>>> response words */
>>>>       __u32    args[HSMP_MAX_MSG_LEN];    /* argument/response 
>>>> buffer */
>>>>       __u16    sock_ind;        /* socket number */
>>>> +    /*
>>>> +     * Output: raw SMU mailbox status. 1 = accepted; any other nonzero
>>>> +     * value is an SMU-specific error code. 0 means either the message
>>>> +     * never reached the SMU, or it did and the SMU never responded
>>>> +     * (-ETIMEDOUT); the two are not distinguishable from this field.
>>>> +     */
>>>> +    __u16    smu_response;
>>>>   };
>>>
>>> Isn't this still breaking for userspace?  It will send the wrong 
>>> sized struct with the older  struct hsmp_message.
>>>
>> The sizing concern is not valid. HSMP_IOCTL_CMD remains 0xc02cf800 and 
>> sizeof(struct hsmp_message) remains 44 bytes before and after the 
>> change. Since smu_response (__u16) occupies existing reserved trailing 
>> padding, neither the struct layout nor the ioctl number changes, and 
>> no userspace rebuild is required.
> 
> I'll admit I didn't double check from examining compiler output, but I 
> am confused how that happens.
> 
> You are adding a new u16 member.  How can you possibly have the same 
> size struct?  Is it because it wasn't __packed and the compiler thus had 
> left space for it to be u32 anyway (IE you got lucky)?
> 
struct hsmp_message uses #pragma pack(4) — not __packed (1-byte), so the 
overall struct size still gets rounded up to a multiple of 4. Before 
this patch, the last field (sock_ind, a __u16) ends at byte offset 42. 
GCC itself (via -Wpadded) flags that it must pad the struct's total size 
up to the next 4-byte boundary — 44 — even with nothing declared there:

BEFORE: offsetof(sock_ind)=40, data ends at 42, sizeof(struct)=44  → 2 
bytes of invisible trailing padding
AFTER:  offsetof(sock_ind)=40, offsetof(smu_response)=42, 
sizeof(struct)=44 → same 44, smu_response fills exactly those 2 bytes

So it's not luck — it's specifically why smu_response is __u16 (not 
__u32, which wouldn't fit in a 2-byte gap) and placed as the very last 
field (anywhere else would shift other offsets). If the struct had been 
__packed instead of pack(4), this wouldn't have worked and the size 
would genuinely have grown by 2 bytes.

>>
>>
>>> Why not instead map the SMU error codes and return the code to the 
>>> caller?  Then you don't need to change your interface at all.
>>>
>>> This is what we do in other code that talks to the ASP.
>>>
>>> Take a look here: https://github.com/torvalds/linux/blob/master/ 
>>> drivers/ crypto/ccp/dbc.c#L30
>>>
>>> I think you can do something pretty similar.
>>>
>> We already perform this errno mapping in __hsmp_send_message(). Every 
>> known HSMP status code is translated to a specific errno, similar to 
>> dbc.c:
>>
>> HSMP_STATUS_NOT_READY → -ETIMEDOUT
>> HSMP_ERR_INVALID_MSG → -ENOMSG
>> HSMP_ERR_INVALID_INPUT → -EINVAL
>> HSMP_ERR_PREREQ_NOT_SATISFIED → -EREMOTEIO
>> HSMP_ERR_SMU_BUSY → -EBUSY
>> Unknown values → -EIO (catch-all)
>>
>> The value of smu_response is that it exposes undocumented or unknown 
>> SMU status codes that currently fall into the generic -EIO path. 
>> Today, those raw status values are only visible in dmesg and are not 
>> available to the calling userspace application.
>> Therefore, we need to expose the raw SMU status code to userspace so 
>> that applications can distinguish between different SMU responses, 
>> rather than receiving a generic error indication.
>>
> 
> Thanks for pointing that out.  How many more messages are we talking 
> about?  Should we just have more mappings?  I think it makes a cleaner 
> experience to userspace this way rather than getting an error and 
> needing to look up what that error means separately.
> 
The six status codes we currently map (HSMP_STATUS_NOT_READY, 
HSMP_STATUS_OK, HSMP_ERR_INVALID_MSG, HSMP_ERR_INVALID_INPUT, 
HSMP_ERR_PREREQ_NOT_SATISFIED, and HSMP_ERR_SMU_BUSY) are generic, 
well-defined HSMP status codes.

However, unsupported or malformed requests may be rejected by the SMU 
with implementation-specific status codes.

Furthermore, each new SMU firmware revision or CPU generation may 
introduce additional status codes that are unknown at the time the 
driver is released. Without exposing the raw SMU response, supporting 
those new codes would require a kernel update, upstream acceptance, 
release propagation, and potentially backporting for every newly 
discovered status value.

Exposing the raw SMU status allows userspace applications to handle and 
interpret new or platform-specific responses immediately, without 
requiring driver changes for each newly introduced SMU status code.



