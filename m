Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917427;
	b=vguSY3NdOMeRPVaMAFLBbC2cvPb1+2eItsL6cXuyA+90jkMP9ugbECCxc3U3ocn7BeT0
	 s3NI/PtKudIfzWyBlU6DWBIgcBI3DM4+32j8u/QpJOESEs4+S27KIxtBKjkWCoFR7pmML
	 KRO1QO8T3g/MDp9fqCYp24g4equ+XplR1/6QB0UOfXI5LZ/udOam504I+j4bwwQuJENHt
	 WHIvfWqSQIdOxF42nS4I3yhFSALD81KxQovO3vHW7BGUPxf3M/8jmF2GR+wvyTAhTO0sz
	 xehZ4mmNcR2Zt3PG5d2K4RRSVdk1BLvuZx9jcmFZmptnM4PvdWce6dTWT1ulzLW3FSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917427;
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
	bh=bSmBl+3ITXxM2dc9YKylJAtK7UaSD6jA29unGVX5/ag=;
	b=USC0cqeUjOd/WJ7MrqW9TuDFtKrFYla3OVro40lcBclvR7ybOXOs4+GY/jyDD53FoZCC
	 7OVG8bYedvEstsd6+3aaVtw1uFJYfRFu/M1Qb8XSUwQxSxcUgMTvrGN1gxlTdaxvQ8TsE
	 /36J7KyU5IiWuo/OJV9eQxYJcunNEYhXvj4I6hIU28vZYbSg3WZTrf54rNSIeoV+Ut1JG
	 RfFLtfB8gqkdTxw37CoFPWUM15pCzjiy1Y8gCai5WCOg8J4ttVpcYHjZAq9y0kfqTuGEC
	 Y7sg5EWAedFolEEFJUavHvlSbZq7Jq0sUy/qbBW4bZkH0m2tRgl+kyfjrBm3Di7guKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G0USBIRQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012023.outbound.protection.outlook.com [40.107.209.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B9D606A327;
	Thu, 10 Dec 2026 15:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B9D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G0USBIRQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UThoUGhANlfl0lpbenauXAcGfauNQy/Ps7riYOVNtHKCdljeRnzBbF4B5BnZtGXnRiLgO92TxnKwnVeM1KYlm6cozwOvqHeJWlQuldQRBUB3qQjzhUHxekE0ic0Dem5+I8mAErhMyM1rPAbZ1j1Qo4j5NXyU2bELC9q+B+F7ZjzKanwbxXptlZWkagjV//5Q73wLR6vjOdcDRRME5NYH50DnLesPXzlx42JD6bMiiMDmVxP5e942XTV7kkiRe4unvnZQNC5a2bpCVoM/6OykPyCnKmUo3u7/8awkitK1sY9Co/VvHQ2XClx/BXrNAW99S3m5eRcaNz/qAjNSWKjPMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bSmBl+3ITXxM2dc9YKylJAtK7UaSD6jA29unGVX5/ag=;
 b=IVMKWDv2QId2ag8wi76RZNwZKlqiNSkzDx6WQV0sF0ahHhm/sm1SVVv/++QGqah+jOTb5ifScMvKQqAKk8E9a7XNI5/KAv1aDK7MQEEODVqaqC9EuJEPG7qeDKzzjj7xwaGrndsoKu4P+NYJG5FoSeYqGOWyGKneLq5nllyWDUWVaIxalybjRqiubOoheABdOj5boGNs9ntnn7h4Z4bkq7aJAMffiFy4K15YBiyUpK1JwZmfclEyCe9z97EagG4E/LuRnRkvyBnQ7vbee0M5Uto0SVuqzt57laFsL60Hnhy6a9wkVI5Ardif8gC7n9qKhGM7ZarNjJ0GDXVpbUAeJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bSmBl+3ITXxM2dc9YKylJAtK7UaSD6jA29unGVX5/ag=;
 b=G0USBIRQbloZo4ihTsM5sR4v7knI6krBa1NKTkDl/vuak5WNb0UyHzU0yFHYwiSGlDk/22b0vj9DRKXSYIT/yaJ0n+QgoqvRgAFXBghPEZk5n76aYPuqQXb8/XCoQ9/oAR7DvW1kZiBPZwKpXgCMG0XcLQL6QibukpYhdF7Tqag=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DM6PR12MB4250.namprd12.prod.outlook.com (2603:10b6:5:21a::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 10 Dec 2026 15:43:41 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 15:43:41 +0000
Message-ID: <4b129369-14c1-40aa-9687-9440015b899f@amd.com>
Date: Thu, 10 Dec 2026 09:43:39 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox
 status via smu_response
Content-Language: en-US
To: "M K, Muralidhara" <muralimk@amd.com>,
 Muralidhara M K <muralidhara.mk@amd.com>, ilpo.jarvinen@linux.intel.com,
 Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>
References: <20261201161129.767731-1-muralidhara.mk@amd.com>
 <20261201161129.767731-3-muralidhara.mk@amd.com>
 <5fb9bfb4-a36a-4403-9d1d-7687891ed2ce@amd.com>
 <71826be2-bb35-4567-9b4c-0684729e6481@amd.com>
 <ef8d6266-0eb7-4cc4-955e-db09e6c5d9b8@amd.com>
 <946b85d0-d28f-44f4-accf-b2b8f5e5da9a@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <946b85d0-d28f-44f4-accf-b2b8f5e5da9a@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR08CA0015.namprd08.prod.outlook.com
 (2603:10b6:610:5a::25) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DM6PR12MB4250:EE_
X-MS-Office365-Filtering-Correlation-Id: c2187a97-f2b9-4c3f-dff5-08df56d45d3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261028144727099003|10067099003|56012099006|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	NWjOcvBwTYeAWul3SqYTSYfqfuy7Awkm/xbBWR01u0P4Uo6q49HzvKypyHtxV+mONsp6sWPuwafCiqQ0n0hfedDA6cMEE9yl/9r3A7Diza2Y/WXsCBtgr21bC/Q9lTRrw2J7iRGZIuqUvldXQFTmQwqlAkYS0n3xdw3cNjd3C/ZEgeTVQFK2S0/Y67kkqCJlRT1CuX3E5sLyQaY9QRdydHPnOSG2iLkHNYx4s/TSpAz4JN9plNcKg3luvE9sAUmRu9psFTQdgANfZ5ejSXB+LgqFg42oSP0qoIcY/iVSqsgcFTJEulNMAzJPQVoeMV2HNor5Svhmo7L8/fn4G4BltKpT2ofv4+0Jlfm4+XMenTC6Pmr/+lNFULkZ3lT2OVEVd1cIem+bTCUwBhypvyK7towSjQ5BtyzRTEVB4iHQOQsGx6HyELWfpxyJjKD7AtRrfHQmRWbaM34I7jyP6k/oAmux6GDGtQp/LpFX3p90lXowS4OcTIFrN+8T4ySEM/o2eWdKXblW8MPLwN0f+tKVUn4rrS7U8fQ/gDssDNREYU+lMFpHuoAOeofeYZTcdBczbqNUjR3Mb9UGgPupOjw/S8lqGlNK++qUMVKP5KOjS/GDHHmUzUfrKZUJFdXcvlSUHGXy18X+66v4POo8O0T5K0mTIrnYryKxTpb1Q7SXBi4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WTFsOTJzWVQ0QjAzRlRka1dMUmRtVzFFUlhwL3U2QkkwY2RyOU1MWVc0WHZm?=
 =?utf-8?B?MmszbG41cnFNcnB6TjFCb1JPR3NJYTZzbHBUZUhTaWFKLytORmVCRmthL3Rw?=
 =?utf-8?B?bUNiUlFGMUdOT3hMZDJsM2FZcndZejBSZEhLckhUZ0tPOFR4TGRIWHFYMnZM?=
 =?utf-8?B?dVdCNnFUZlNxSWNVcFp4YVpkdnViMXN5anRQWU5oTHRKeDZJTS9Va3loWFlx?=
 =?utf-8?B?R1I1WXZVSGNBZ3BQMDhqOXg3NlFROUlFY3MzdlBJN0w2Qk9XdTI2clhwdzcw?=
 =?utf-8?B?VzVhM2pqSFNCalFEelE0VmNZeVg5ZHp3Mk9ZWEcxbnpCdDArOUl1ZDZreVk5?=
 =?utf-8?B?LzVRUGVuRExET2pXVEtjSVp5cGxBOU1td05HaXNycUMxeEt0cmE0NzZqZDBC?=
 =?utf-8?B?dDVsVGJYS1hyTTdYN04xcWJLY3I3Q2pGYjVTc1N2YnJQdVlGeUFFMEdUU2My?=
 =?utf-8?B?T1lHcEpnaUYvK0Y5MGNlZk93dmc2UEFITGZZcUF1aWJNZi9JYkFITTc0QmZo?=
 =?utf-8?B?eWdPNUJ6R3VSd2ljYXY3Q2dwUUlmQWVGU2UxaUZuOG1YN1pURXc4RHc0MkJi?=
 =?utf-8?B?UW1RTjREQ05OUmFiU002TStCTndzeVZ6ekQvcHdpTEd4VVNvVVd2Y1FiRHVC?=
 =?utf-8?B?UmVvcERvOHJxYy8yRVZyUWFoQXUvTTQ2WWYvMlYxM0lub1dzZUl6dmwvWlhm?=
 =?utf-8?B?YVVnMU9qU1VjRFVQWGpCamNQUDE0bzM1dDMzek1HcWFlQ3dBUkRKcXlRZzRW?=
 =?utf-8?B?bGM3TUdCakRieEVJR05QbWtLLzNIcUdCbjdtUU0wUzZiR2d6NzllQWpNTDBy?=
 =?utf-8?B?TTdSMWdIMGR6WUw0V1EzU0xmaVVpbXZWQ21ybFZxSWNZUHkrd2wwejRZUW16?=
 =?utf-8?B?WHZrVXhHbkltVTRxeVEzUWp1dTBzL3FISkhTUFFxTFBMQ0Yxb2w4TTljREMv?=
 =?utf-8?B?WDYrUldKemZ5OTJROVBpYXFTN1lnK2xTMmtXN3BOWTdKakVGTzMrNW03VXdB?=
 =?utf-8?B?Kzg2V2JIRmFaUVZBUG1GbXA5Z3NmemJrVHNuaTBBQlhveEVMazY3NUtWNnJR?=
 =?utf-8?B?YmlJUXdma3lZbEVqYzhwNlNaYWJORURjcmZJMEtpSHdIc0RKdnFxVld1Mllv?=
 =?utf-8?B?ZUhqeE1oRXZMU3BSZjB6MUR6bjAvS0MvZDJZeHdjcW9RUkdlZlNxUm5KYVQx?=
 =?utf-8?B?ZWl6a05KUE5HU1ZiampxTmUyTzRCR3h6MnFINmdCc1Z0OTdQaVh2NEEvTlVM?=
 =?utf-8?B?cHVWb0tIWFFKQlZJLzhIaHBqNXEyay9CbERyUFhzbllDSVVCSU1VWHdZOEp2?=
 =?utf-8?B?b0JzQjd2aExLTzBsR29ReGRQZDk4ZFNSVmxPZEx3S1lOWGpZd0JKcjZSMjNz?=
 =?utf-8?B?NjB4L2ZYb1ZrQ0NEVTNkU0lYS0NKWWk2c0c2NXVSREV5TFlLQ3c3ejBackUx?=
 =?utf-8?B?aC9aTzBOMzgxOUlKcmJmWExzT21SOTA2OTVRcytuZ1BKY0h6UTBMM202NTFJ?=
 =?utf-8?B?cmpPc0ZvNHBqd1RnN0tyUXdhZGUrNFR4Sm1mbHAzQ3VYYWVmZXNHb29Oem9B?=
 =?utf-8?B?WTQwSG03bmVzSFJPWWllMWJiSkRidGhoeGpVWlhhTGVsSlRnN3N4RngvNVRD?=
 =?utf-8?B?NE5KdWxTaFhLcDkxb1BFcm1rUCswbnFLZnZTMzBCZ3c5ZzZKYUFaWnVrZFkr?=
 =?utf-8?B?VkFlMStTdWZWSDQ5KzA0WDJscGpuam8wNGNHY0lxdE83YXNjQWVHeFVZRTBn?=
 =?utf-8?B?OU1PWnpQV0ZmWW1vMEdMTkNvWWtqMUdkcGhOakoyVDdVMWJuOXhodkdsSUZi?=
 =?utf-8?B?VitoU3djTWhWam9kVC95bFFzU3lmTmVGYVFVcE1SMzY4NkpnNFZvMDVZZlFk?=
 =?utf-8?B?VUMzZkRHSkFoTWRsNGZoYStFSnJPdEJ3VUQxdUtlRGVvdWFKNmxRTHZ0cGJr?=
 =?utf-8?B?WTNpRHRib1dPTFNESkVscUx5MFZJUGJpeUcvdG1tNVdqYWZDUkc2V1FZYzFy?=
 =?utf-8?B?cWczUXRHYm55d2ZIbjlhem9ONzdzSTYxbjhqTU9SZlcwQjJTQ2t1a0N1T3da?=
 =?utf-8?B?K21IYUs5QkQyaGFzTnBMV2IrMks0Tm5tK24yQk0yeHA2U1lQbnJ1eTBXMm1s?=
 =?utf-8?B?azdzOUZFZHQ5MHFJaUZZZGFwcnN0azR6Z0cxTS9sWHRJeS9hQjBibFlzdWtD?=
 =?utf-8?B?QW5GT1l0REVWTEdWM0UyaVJrMUFCQ3hYSjJmK2ZKSjUvYnBLUUJmZ1U1VU1F?=
 =?utf-8?B?NjA2dTBUc2pXWFRUcmVaaC9rSlpQNUYvZktLYVVsWlg4c1VsUFNsbllxQWVE?=
 =?utf-8?Q?Hb5zv++i+qBR+D8HX1?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2187a97-f2b9-4c3f-dff5-08df56d45d3a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:43:40.8942
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yv6i6MDes2QuGK03rMlrLmIedejmOpyr0ItO6mzJ3m3q9b4xaTd2NutomezHrltaZ6VUgVa9h8lb8P01ytCb0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4250

+ Shyam

>> You are adding a new u16 member.  How can you possibly have the same 
>> size struct?  Is it because it wasn't __packed and the compiler thus 
>> had left space for it to be u32 anyway (IE you got lucky)?
>>
> struct hsmp_message uses #pragma pack(4) — not __packed (1-byte), so the 
> overall struct size still gets rounded up to a multiple of 4. Before 
> this patch, the last field (sock_ind, a __u16) ends at byte offset 42. 
> GCC itself (via -Wpadded) flags that it must pad the struct's total size 
> up to the next 4-byte boundary — 44 — even with nothing declared there:
> 
> BEFORE: offsetof(sock_ind)=40, data ends at 42, sizeof(struct)=44  → 2 
> bytes of invisible trailing padding
> AFTER:  offsetof(sock_ind)=40, offsetof(smu_response)=42, 
> sizeof(struct)=44 → same 44, smu_response fills exactly those 2 bytes
> 
> So it's not luck — it's specifically why smu_response is __u16 (not 
> __u32, which wouldn't fit in a 2-byte gap) and placed as the very last 
> field (anywhere else would shift other offsets). If the struct had been 
> __packed instead of pack(4), this wouldn't have worked and the size 
> would genuinely have grown by 2 bytes.

Got it.  Well it's fortunate that you used #pragma pack(4) then if this 
goes forward.

> The six status codes we currently map (HSMP_STATUS_NOT_READY, 
> HSMP_STATUS_OK, HSMP_ERR_INVALID_MSG, HSMP_ERR_INVALID_INPUT, 
> HSMP_ERR_PREREQ_NOT_SATISFIED, and HSMP_ERR_SMU_BUSY) are generic, well- 
> defined HSMP status codes.
> 
> However, unsupported or malformed requests may be rejected by the SMU 
> with implementation-specific status codes.

But those are also well defined by the SMU.

> 
> Furthermore, each new SMU firmware revision or CPU generation may 
> introduce additional status codes that are unknown at the time the 
> driver is released.

And thus the driver would get updated when codes are made available.

> Without exposing the raw SMU response, supporting 
> those new codes would require a kernel update, upstream acceptance, 
> release propagation, and potentially backporting for every newly 
> discovered status value.
> 

Yup, IoW - working upstream like any other part of the driver.

> Exposing the raw SMU status allows userspace applications to handle and 
> interpret new or platform-specific responses immediately, without 
> requiring driver changes for each newly introduced SMU status code.

Seriously; how frequently are you thinking these error codes are going 
to change?

I really think if you enumerate the error codes available for Zen 6 
you'll have a complete list.

Zen 7, maybe you'll get a code or two more.  But you'll be making 
changes to the driver /anyway/ for Zen 7.  So add the new codes then.
