Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273892;
	b=Vx6qIoQvB5TJayAAPkEyfzIGnHv6YE9YwDOMbJA+HUafupStlnvyeYVjZZn/pEab46lp
	 GZ/zjGN0GsJty6CSGhhDt5ZcQmOaKzVJPsmYeksWFBu7nGGsJgz4ONazV8e3mCkBtQFRG
	 Rql7mdZUZ8emfIT4LkTvSGzx+S8I5v1jNL63xMit7DjFld0RCAvFBq0uyeAu9k+K7AXw0
	 n11hLYprlxgTMcM70ZTLBeUzPDrweGpGN9ea+PWx/ZVMvTe2iotCxzBRZMMCxH7jUp8aA
	 uODmU6HW7QECrPuMKg8+gE24RneK8NFgaiXAUQX/p78rj+nZpYj43Bet2hEIzFfA3nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273892;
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
	bh=J9b5xNfoa6mKXC0vcSxqwdcYlTN3emTdFzBW43EZXE4=;
	b=iYUxcgR0iMKP3y5CGbnN0Duv6tUUFxjkxvfFIrUaACmlZIrB/KG39ZFFcQwHXKuMqE3k
	 7vur/zwZFu1GZHieaYO8MH3OGFGxVbPA6VPivTquXadIQ6yGk8q30H2LUtpHQKAszJ1D8
	 8TvDt8ETTDRAItK79CVmrtBciQnmBZw6PhD0hglGfYZ82E1m8x6uEuxTgUrHtphbjRc9u
	 HncRm8MWSLqLzDbQgXVxamrvDRdKaXhcOgBLOYRVynXSkCDxyTFRV4XW0B4u83ke0u0Ky
	 +Mq19pOjvgy3nnTnEfyWCF2pgYoqdn+A568jZd+lZ/H4LOgupCKN0la1OFSx6prz8eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oPCYcQ2F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.6
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012006.outbound.protection.outlook.com [52.101.43.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B672606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B672606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oPCYcQ2F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nN/3cXGGrtZoUj9kgUh67Rzi9LfJ+JEnXQn0Wes696oXR2YCeWNjJwpfP5bEW7sZfVhArq9ZCaqdTD2PnVu44s1RR4n08tdCud5/lPYxskbH6kIrNjcUlM8WQ5+DP90n2u0V3Rx8eCGFYdSZRg8F+PqP19HFa4LT/UoQ7bk0RkIaWfYHuopQPLedylbXx0ndylRGKnvmRnbtyH5Yoi6ZgyDtGbeCmlFqXirk3jMMD++PWHC7Lqteq1uPa/bbOVuo8UOY58YZEFrG5xtmFnNHRAlqMXHsvFSezoQ9q5bdM35+7uWmjk9zMqeWhDQhIxxid3X40vASkoP1Sb4o/YtlfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J9b5xNfoa6mKXC0vcSxqwdcYlTN3emTdFzBW43EZXE4=;
 b=aKHMMYoj+UoiZGIRy1DGPoY78QRnri2yNFyhdYrOjOgy/KwiEMKfTz9NdCazzc77+CpwQkR76rLDZcByVq9X1u93WaBoHVjrnrudNzxy+92VeCxW4B95Rzzreq8+gl46na4+vNio1W7dyNLT/FQPevKMVOraXSXogZ0PlriyqU01iRgB4+QNJEvAesJb8Ww2X3uc6Jdj/gkklFd57eMzhKl7MjPklsnNsQ3ocX20+YmD2PxL3LrUkEuU3IwQubEJgnLSeaFGSGUy1qlgitkGK97b63AE3bzCG5eNAUjsylUK3oHJxoleEpaVtywBR0SmDgS37oRTnuy6CTQTcW1gjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J9b5xNfoa6mKXC0vcSxqwdcYlTN3emTdFzBW43EZXE4=;
 b=oPCYcQ2FMfH+CS23Hdz1LP70D2GKFR2XAoohdKtVvew4aKYoi4nzKLk9e5+CPlNTOF1HEPmsivbKVAdmLfx589philS0vomfuB7sS53NZ2VHpWUW2d1OAVEOg3ZOUSN9pqIJ6rFJbddLiQemYekVR/DaPJSk3DHxxDBC+ZQxG8A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DSVPR12MB999308.namprd12.prod.outlook.com (2603:10b6:8:423::5)
 by DM6PR12MB4420.namprd12.prod.outlook.com (2603:10b6:5:2a7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 04:57:07 +0000
Received: from DSVPR12MB999308.namprd12.prod.outlook.com
 ([fe80::ccfb:c43:8c16:5864]) by DSVPR12MB999308.namprd12.prod.outlook.com
 ([fe80::ccfb:c43:8c16:5864%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 04:57:07 +0000
Message-ID: <99520cda-0404-4199-9045-649a428f9d50@amd.com>
Date: Thu, 3 Dec 2026 10:27:01 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/12] platform/x86/amd/pmf: Add 1AH_M80H support
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 Patil.Reddy@amd.com, mario.limonciello@amd.com
References: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
 <ec87a2da-e783-bf9d-dd17-15208850fd6a@linux.intel.com>
 <301d8a17-4130-4955-9598-57aa5444acd7@amd.com>
 <41f2caab-7dcc-4efe-fbee-0014e8050db4@linux.intel.com>
Content-Language: en-US
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
In-Reply-To: <41f2caab-7dcc-4efe-fbee-0014e8050db4@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0108.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d1::18) To DSVPR12MB999308.namprd12.prod.outlook.com
 (2603:10b6:8:423::5)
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB999308:EE_|DM6PR12MB4420:EE_
X-MS-Office365-Filtering-Correlation-Id: df2b8bc6-bf5b-4d88-edd3-08df50f9e197
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	OMHlrFr46WBYTNWkoKCkRCt70PCBRPScKw1ReeV/oF4KO8RosvKk/2cx0xu7suJO778DxcRabV0R1/s2glXGs8nA95fpp4kNxFcrM0DN8ENEejA7TqFyq7L9lGW2P9jC0cCmqQVfUvGpKXwqUQK9hecTEaHUEcOnm6i1iR8HpZxovOK3hqVYvHT/GHu7Z601d6NfNtIMYBMUsl/UBlP1GQkSMIM4ve7NGATLoC2HHUl+1B0ZzEiqgLesLEGkhjwHmHjRJ68pP9+GCA0ke+iOFkCERLvCmdx1N4+/44RZ0NDTbRNQua41csc9jjKlkk9EnN4hWiLzJI+a1tBGV2LAKn4fGi4BearX79jix7rQlQTppqelpXV9IlJ7RTncfzwUXXrke9C7s70PwHReVjvFigW9u+wI+YH4P3ua8KGymLQBA+7NVCtbyIrt2Wj4WVlp0qnlhJllX9SYYKPsBLZMTsAf56hPf7GxkXTpx5waYwUSVflv0L2SYGjoYdjK45gvB6TtimSEwzDFbk4k29jD3BHiuhoN5PSOD4GnNlB8VldqavWuUsRSAwZOV552RtX0Jw20m+loHeRpbQWj+71cN1/JGh7VhUd6v+i8G7jCMw+T4bXh5R33uPkiO1Bert/XfLN9MXTkUd9kn05QWDannlNIhR+ZnH5h3cIuD54PedY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB999308.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUNoK3E1SldyZTNVclJMc1dvUVJGR3lndjNWOXpaVktMUmFBMUVRQWxMREZp?=
 =?utf-8?B?bDZ4MVdlSy8wVDZKMXB3ck9HMkc2TU1qdFhCSFJxUGlWVkozNWJ4Q21EWlpX?=
 =?utf-8?B?MUxvbDNFZnFhMXlDSkFacHMrTU0rQm16dzU3TWR5RkFlQjM1UnoyZ0x0ZVYy?=
 =?utf-8?B?UkliQW0zNTI5VVI1R3RBUjJVOGhiMnk4eE1HZDI0bzJWY1VCZVFBVlo4U29Z?=
 =?utf-8?B?UXd5dHJPUXpveC90QWUrUU4zUlBjcWhRSHNQRk50ZWdwbEhURXJlb0dnYVdo?=
 =?utf-8?B?MXF6NUpnZXZhMFRDQXVKRVQ2aHlYSE15VTBZMVA1c0RlUEVIenFTQmxxWXZB?=
 =?utf-8?B?ZDcwcFVMWjZaK3FuL0kxQ1NWNVJhRGxpVkNwK3c2Z0t4ZjJwMjNDUnZOeFdT?=
 =?utf-8?B?eWRKTnYxbWZXbVdSUEwrU2xMbGQzSHV4UVRzSVN5SVJLTHJyNWJ2M0pHaWxI?=
 =?utf-8?B?aTlFc1VPTWkrWjN5L1JicHlwMWFZNTROOGw0dzZ3SWZRV1l4MStrT0JPVDJ4?=
 =?utf-8?B?YWtoMTljQ1R4cnM3ZzdyVENCWGVHWGszelFUdGI2cU5OVXNxUW1RaHZsZnhU?=
 =?utf-8?B?YVRwZ0NDWk51Nkk1NmNYTmF5cmdsZXd0YTFDYnhqL2dTNkV5L05jdUttOFRz?=
 =?utf-8?B?UDRTaTNQb1A0QXlBR0NvNVBPU2c0Q0VmMlFEQWRJNnJlYndNMVdtK3krR1Jn?=
 =?utf-8?B?UTlpK2hKUnhVeVBhNEtPVTZjQWZRMHMreVJ1SC9XYlZTL3duZ2tORVAxUDU3?=
 =?utf-8?B?eStiZWp1bTM1OFVhclZCNU5pS1hXQ0pxTk02U0NCVzBRS0RRK3ZsQU81a2JC?=
 =?utf-8?B?VjdVbmdBTWFJQm5wRGtoY1NCWUFtdkNFUmtJZnRhcU5KY29xSzlpc040d0Rh?=
 =?utf-8?B?MER3NXY5ZHhMTVcxYWlhejgxbG5DQ281YU9abXRZdVhGRGUxYjFjMHI1eTYz?=
 =?utf-8?B?YXJIaSszQ0Vaekg5Z2FiMUcycHlHQWF4cS9uTk52NTNaeW9kYUg2WnFxdldE?=
 =?utf-8?B?YzV6RGhSSzNPa1lhenpYYStUSGdGeHNtWFNhLzFobTFoN095Q0oxTnZJZmtu?=
 =?utf-8?B?bldoelZTS1FBVThFS1FkZ1VzcFlQR2pjKyt0cGtDZEdzenNRSHhTaUhPL3Bk?=
 =?utf-8?B?REtDaDI4R2UwbUsxUXNUTTl6M1hiNldERzBFYjFzdUNKRjF0SmxlV3E1Sm1v?=
 =?utf-8?B?Y0RDSk43REJDQ0g3YmFQeUw0STN3amhXd3M0dFhjTWZ5b1M0VUhzWU9xNFhU?=
 =?utf-8?B?UmdKQzVQYzNOdGJQOGtUWEd1TUxVK0VKZ2JsUm5rRjk1WFBVM2RSUjFmT2gz?=
 =?utf-8?B?TkM1eGMzNHpoUWJYVUZJeE16K1ZJdnJJc3JPWkhTNEVpeDN5TGhUaTZqZVov?=
 =?utf-8?B?WWlyT0JLSi9DMkJvY1dzQlFCWnIxbklybzV4ZS93YUcxRGEvdGRLUGtKR2E4?=
 =?utf-8?B?QlZIQ0RKWWttQlk4ZkR3OUJZWkJ2VGRKa1l2dW10cnZ4N3FzYlVzTUVEYVAw?=
 =?utf-8?B?OS9YK04rN3U4STRSb0FjMldSb2N5OG1UZGhCNzl0eElYMWp0SUpoTVpCUEc5?=
 =?utf-8?B?WmNkSlJXSWNaekh3cm53SjJjdGdNOTFyZFFHSnhBb2hOQ2dBdzk4Y3BFdEpR?=
 =?utf-8?B?VnZwSmJuWG84RzB1Zy9lSHRxVnBhTVRKblMzcG5iRmdUd2p1RWFDTHQzVUNX?=
 =?utf-8?B?S3h2Z0FjU1B5Sk9uYkprekZEZE9TTHFHU3B2ek4wOThXMElqZEZaRHgreUpY?=
 =?utf-8?B?NFV3YThSbnQ0MitZYjVxUUZabEZoRUJFZE5jRnRnb1AzRWhNV2dic0QzTlFV?=
 =?utf-8?B?M3IwMWtUdzlpbmErMHliSUExL2svWlBKZGc1Wkx1Q1hsbXZjVmlGcHEzSC90?=
 =?utf-8?B?N3N3Y3cvckNwelphWEd2cVhKUzhaQldNT0VwVmI3WWlLbi9nTDFJTmNxWUpL?=
 =?utf-8?B?b0RyZ2hIYm1ReGJ2cDgrRzFZWC9TTmYxS3JIb1F6bTBxN3htSUMzaHphRjFD?=
 =?utf-8?B?V3l3WFMyeUppT2lDSklHVkNHMTAvVTRhcUVEcFZQa3dudkxvSkRiSXV5WHVR?=
 =?utf-8?B?a2pQMVBPTm5HNUlJVHI5ZWZGM0gyL0N6U1pIcVJuM0NYcmV6OEMwUzNnQWtB?=
 =?utf-8?B?aFZVU2FZSFg5eDg5WXJQZmgrMHNSWVlpeDhQaUFGN3RHbnFDRGthRExmcHR4?=
 =?utf-8?B?aHEvU3MrbFZGMnNHOUkxOHhEdEF6a2pxeHNqMUM0VklFVkU3cjU3eHFtSTZQ?=
 =?utf-8?B?QjVmRlAwR0lhMWRKVHdHWExlZVN3ZGRlYmR4ZGxVanptVkY0cGdtQUlaRml0?=
 =?utf-8?Q?/7s89JREvdqL7nxVd+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df2b8bc6-bf5b-4d88-edd3-08df50f9e197
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB999308.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:57:07.3317
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EtKYU1BzGhKtbJr1RWO7wV8C52ZmPO+LaQHw/PXgR71hhmEzFcsCWQXp4sioc6lv3hGunpgAP34hyOx5fOpKNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4420

Hi Ilpo,

On 01-12-2026 20:05, Ilpo Järvinen wrote:
> On Tue, 1 Dec 2026, Shyam Sundar S K wrote:
>> On 01-12-2026 17:05, Ilpo Järvinen wrote:
>>> On Mon, 30 Nov 2026, Shyam Sundar S K wrote:
>>>
>>>> This series enables the PMF driver features on the 1AH_M80H platform.
>>>>
>>>> Patch 1 fixes the clamping of the Q10 accumulator values.
>>>> Patch 2 stops sending the legacy DRAM address commands on 1AH_M80H.
>>>> Patches 3-4 move the static slider handling to per version ops and add
>>>> the 1AH_M80H static slider support as per APMF 2.03.
>>>> Patches 5-6 add per-platform TA ops and the signature size handling for
>>>> RSA4K and alternatively signed policy binaries.
>>>> Patch 7 uses the system state enum in the TA policy action code.
>>>> Patch 8 adds the Smart PC builder support for the new TA.
>>>> Patch 9 remaps the metrics table on resume.
>>>> Patch 10 passes the custom BIOS inputs to the TA on 1AH_M80H.
>>>> Patch 11 shares the TA policy apply code between the TA versions.
>>>> Patch 12 extends the custom BIOS inputs to 20 on 1AH_M80H (APMF 2.03).
>>>>
>>>> ---
>>>> v5:
>>>>  - Rebase on the latest review-ilpo-next
>>>>  - New patch 1: use min() instead of min_t(u16, ...) in the Q10
>>>>    accumulator helpers, which truncated the value before clamping (Ilpo)
>>>>  - Patch 4: drop the fan index handling from the 1AH_M80H static slider,
>>>>    the existing v2 static slider does not set it either
>>>>  - Patch 8: report a TA init/enact failure as an error when the TEE call
>>>>    itself succeeded, and pass the skin temperature in centidegrees
>>>
>>> This looks better wrt. ops.
>>>
>>> Checking out sashiko's findings, there seems to be a bit more work to do.
>>>
>>
>> Thanks. I went through the sashiko findings on v5. Two of them are in
>> the code added by this series, and I will fix them in v6:
>>
>>  - The socket power is built from amd_pmf_q10_acc_to_mW(), which clamps
>>    to U16_MAX, so APU or dGPU power above 65.5 W gets clamped. I will
>>    compute the value without the u16 helper.
>>  - The v2 TA init/enact clear dev->shbuf with the policy size. I will
>>    clear sizeof(*ta_sm) in init and drop the redundant memset in enact.
>>
>> The other three are in existing code that the earlier platforms use as
>> well:
>>
>>  - amd_pmf_load_defaults_sps_v2() does not check the return value of
>>    apmf_get_static_slider_granular_v2(). The new 1AH_M80H slider ops use
>>    it the same way the existing v2 ops do, and the v1 loader has the
>>    same pattern.
>>  - The enact from the periodic work and from amd_pmf_handle_early_preq()
>>    are not serialized against each other.
>>  - The util interface reads the shared buffer without holding the lock
>>    that the enact path uses.
>>
>> These are the same for the v1 TA paths. Since this series is meant to
>> add support for a new SoC, I would like to keep the fixes for existing
>> code out of it. 
>>
>> I plan to run sashiko once on the whole driver and address all the
>> flagged issues for all platforms in a separate series after this one.
>>
>> Would that be OK with you, with v6 having only the two fixes above?
> 
> I'm fine with not addressing existing issues, even better if you plan to 
> address them anyway, even if separately. ...Though usually if new stuff 
> adds to the problem, it would be better to cover that part within the 
> series even if it's also a pre-existing issue. But I guess I can make an 
> exception here.
> 

Thanks Ilpo.

In v6 I have also fixed the unchecked static slider defaults read in
amd_pmf_load_defaults_sps_v2(), since the new 1AH_M80H slider ops depend
on it. The other two (enact serialization and the unlocked util read)
behave the same as the existing v1 TA path. I have noted them in the v6
cover letter and will fix them for all platforms in a follow-on series.

I will send v6 shortly.

Thanks,
Shyam

