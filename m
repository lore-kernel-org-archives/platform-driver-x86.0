Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761317;
	b=yIT/R38yyFVtAzo7p49hIEfHRu+HtZysqjT22VJ/OyOZzQ3swU4y0kvCWtPgXO5hNFFh
	 SpMLslkuzQ+zCHdAFsvmjpZTwA568khOV9pulavB8AERFHYmkqOP23IEgiYDG/jSpPVSq
	 SlozKlfXkFLXFbZPS47jmIs5QVkYP9zileTsbJtpQWsnFgZR/WNjRLIb0oBtGYdaAD50Y
	 yvivC4R+XI8crCcofE+ugwHUyKj1JwU1Mh8YvYehcdcPqSKonegR1vkA34P8T1n9cbVW+
	 Qzah/+78Z19X6AIpudbaTy6r2wI+UAgi7xngxZDHYDNI6WX1NCB0c6iDKU++pcwISDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761317;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:To:Cc:References:Subject:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/B7qv3/0dgxLYG+ZMOvLY7pl5mrxEDaikuWJJJ0ppbE=;
	b=ZDPAN0QPb4oNAsLfRuZcQinsAYX4NAGcA26u5hpIPrOE0N+TXB5yhwbNKc6c5cgcrAvd
	 MJsy1tZbR1GR/Qg1Hx1p69v/iNomQRX//3T3WA6G3IBaPilEIxF8MG390dMnAeDYrXNL+
	 3MA+6+cxZr8YlWK6vzg0uIG6gzSCUaTN2qz6SDAoo2bJYKls3ofdY/KDhWbm3g+rXrS6K
	 +j9WYj4yjN7ivhG1xJy3mFEsWUuWY2UIGdP990oWSkM41vUi9s8Cdk+m46TgA6YkVOU4f
	 TLk2WDXEHhAkMG+vw5T3s8u//xNMLO0Wb7mAyvEkk6ysKtyyqgGW6WD+SoNARpumK/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ifgbxOOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.84
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013084.outbound.protection.outlook.com [52.103.51.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BBD606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 20:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BBD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ifgbxOOS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M/K+eB2OggAXEF8mVOE9MepUCQAZ1ogPz5fa3aZZieAFKOEv4j/oZ/sItK3ec0QesSx5d3piqzhyk1R5Q4YHWuUUXxcH29dktfdLsbdMzY5DIaLRQHulVHDXGrbOFQ/jK3lBhiNBWr+cel92diF2zqGv6x4/U9fOxFlANweGz5f3mMoSb4wdYfUQ48ycWF3QQ2wv5o5VCBUTkUX5D6wn0r1/t/UTD+0QyaAYGTg9bJpcTkLOatGEHLSpM3gjQ3+WqPSq5qfwemHHu1tcd/gcRTLLUqBykv5MqvJvPUx5fOVcJCHlAVsoUHnaUOG87YNjXiBNchmpAqMhxbekWe7IUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/B7qv3/0dgxLYG+ZMOvLY7pl5mrxEDaikuWJJJ0ppbE=;
 b=syNMSAY2i+O1sGi88FA4Elb3syFuzHbmolPjV0shQ0jGPFPc6TuU05aST4Ai+dQ1KixlnwiP0I1Lb8y/X52zISK53qvXrTTa0Qh7SAFj78peQmqFKx6S7azScJHpsc2DHsPpIj80Md8gPuisUGFCjTbLxttwHN6dUCTUVJFc7l4vEQk8IKbcRvyxTYTa8G/a0+Gz4Keu6YcAH+0Cl5vIwxwQkPDhHrIEw4xj+j8LlkkLsA5RW7Ln3xc/57ZIgTaEwgrH/S6wHJp8hIZrpRyhjVQnI8ERL8YjG8PPq1naQ2v25p2hgF2DRVpAhhvGCtn2okl2D2z7z6ry9wzWuhpp4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/B7qv3/0dgxLYG+ZMOvLY7pl5mrxEDaikuWJJJ0ppbE=;
 b=ifgbxOOSQRS83DeSd6QsLyx3J6G34H/ZxQEAhEt6qq8/iLZ0I+57/LZCxN6LbgjFZXIM3RpGJh7wcv/SZRWIdaifMD6MDO5j4GAE3X8CVebdy54pMmxQxYiner2lhzNbKvj9yQh14nTdLaM/ZcYTw8+BUwrdV+/FCMVaIS7PYG2uFguvZCf8+jT4MKN7dOLSgMO22L6963Lqa2WeMsJ6kMCg9PmmiG2lW8fAHZ4vjKo9aEo4bpoK1LjtRc7RVYam5oGTzWjxjOg89oeefQTWXAVOYpd5xM79e9f3yGVWP1Gss3tG20LXzpwlz1Lk/qMPowC2NI/4TmH+uL5s7eb54w==
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12) by AM9PR03MB7884.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 20:21:54 +0000
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a]) by GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:21:54 +0000
Message-ID:
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Date: Tue, 8 Dec 2026 21:21:45 +0100
User-Agent: Mozilla Thunderbird
To: Sourav Nayak <nonameblank007@gmail.com>,
 Radhey Kalra <radheykalra901@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Content-Language: en-US
From: Slex <alex22_7@hotmail.com>
In-Reply-To: <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI2P293CA0005.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::12) To GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12)
X-Microsoft-Original-Message-ID:
 <9384dfd6-16f5-493f-97f6-b061ee4f6732@hotmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GVXPR03MB11525:EE_|AM9PR03MB7884:EE_
X-MS-PublicTrafficType: Email
client-request-id: b6de419e-e21d-4bdc-9463-3808d53ccea4
request-id: f352758d-ae30-4e59-0754-08df5568e63d
X-MS-Office365-Filtering-Correlation-Id: f352758d-ae30-4e59-0754-08df5568e63d
X-MS-Exchange-SLBlob-MailProps:
	02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/ANs8nwSs3wORBM3hVXZtq7I3aa4Y7H6scz6+4J67/4Ok62Q3NSpjiFut3SoaSmZDZx0u8oQRpTCxy59Xv58awZ936uFgr5BqUPWe9GHSfsVofN9m2MFk/Lb66R9rT0/P21+eLlSpl4ArA1WywW1l0RmjPG9SvqhHi+ZwkitcGisO6RU4+5HU6+/QucR901O6lJKn4DWmvPY1TwV3UpL4SmSUct5cZ4FJ7u42+brfp100TnIS7Ubx3mNHl/nt1cff68rZBH4HCWqXG0q4xC5B48/pN80zOp/Iy6umP0EQPAeI+nRNvS7VOiI1f8TbX/5xZMufF3P55ecVsbKtXFsR801Lq3rarF6FzpjPCMiEkapPaz/7fao2chl0Tg+VI5nhXJAYEDnwQYZy88nw5XGfm0FFQkSSHcfJszQ14/dBXyMWNHJiBu5MUSK6N2mCAnjh5Y9cj7pBj7xSfyxJBIjw8iud5FEL02guZe+f+sIeoPBmU1u8qaR7vf79fNKx6uwp7tPLZR7r9YZqsrLoEswzcOiQo0TiQIm3P1FRZFfjPbhCDz1rJPdRTnbTCvuIgwsyOVmhayLRY3yFrKVM0iykM2CS/W7yojUHO3DZjRZkEmSY5bVM7ClHnIT6HDyaM4iAZG3BZqGNBh9lJP3mdRaqoT6wgo9DQpGhP8QejU5y/XOan3/G2QoQigF1/gAF0RE0UsViuR0TtcWTGQ6lmnWMi2CrvRo0toaV
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|15080799012|5072599009|10092599007|55001999006|23021999003|6090799003|25031999004|37011999003|1474299035|19110799012|8060799015|25010399006|51005399006|26104999009|440099028|3412199025|40105399003|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RE85YXNXVFI5MnpINldTVC9FMmcyM2d2SVN5R29oSnJUVUE4cThTMTZsalFW?=
 =?utf-8?B?dGdCdVhyMzVDZHEyRW1EWWxheVZZNWNrSnFYWUFQcjl2TUhkekMwYThOWTlC?=
 =?utf-8?B?VGMxVytJOUVsNmY5SW04UGVleEllRG1mSnVUMmFiRG1Zbm5QWlEycUxLM2F2?=
 =?utf-8?B?NFZVZjRmQkNVc1FjZGZCNFQ0N1Q4Y2pwSzhDa3lZQ3ZPcUx3VWxEUm0rRFNS?=
 =?utf-8?B?YW1CQ1BPWWdZd093eXZpVGhEekV0ZjBFTGtxd0plN1NkN0pQTVJFcGgyd2xN?=
 =?utf-8?B?L2dqem9seEl2YzBrdW5TWVJ3ZGJySmJ5ZEJKRmJ3U1FNV0llSHNkbzR1YUll?=
 =?utf-8?B?Q3NwdEtyaVhJaUpGT0FNMTNtd3p4aWtqaHpQVkROVTRycHNwOG9PV2dNcVdo?=
 =?utf-8?B?b0Ftc1RtTGZ5VXl3SmVJWTlkd2hiM2M0alJ5U2NBV3ZCNEt2T3RWajNsUUMr?=
 =?utf-8?B?M1JrakpQVUZVZDNVWWJUYlFFeE1NU3JKUlZyKy9OMWlFQVdqd2x2RkFJc05W?=
 =?utf-8?B?RHVTczJSSW0rNEtDR2hoUFFQdzVJUHExMm1hYkVWRGtJbytsQW9vSWkyN3dm?=
 =?utf-8?B?a3dIM0FYaTN2dzFwK1FuS0xHUGxoSlFyV3MzMDJVZU1INUYzcmpJNUJpYWdP?=
 =?utf-8?B?R2JRQ1lVVTMvNlRvdFNMaTY3VnlaekdkcXB4UlpPdXovMlQ5Rmw1OVo0MzJB?=
 =?utf-8?B?d1k1ZTFKMEhZVkN0ZnFFSmNGaFlOYlhhZlM2T1cxMFdseU9ETGZURkw0bEh6?=
 =?utf-8?B?bnBjZVhVT1l2UUFXZDI2bGQyVHkrYmZyNDBNWEpFV3JBUHp6RHg1Tlp0a1Qx?=
 =?utf-8?B?dlFQdU91MlZBVmRDWlJMbzJKRzJVdkNJQnlUN1JsdHhqSDk2MkZFclZVS0Jl?=
 =?utf-8?B?VmlWUlMvdGd6Y0RyaFZIemRJb2lEdEVrU1lJeWpaYXhyUlhOaEQ4YUFOT3JK?=
 =?utf-8?B?SFpMYXZNNVRNR2JuS0dHdnpHUngyVTJpUDVZM1RoVHlYTCtNYlVuaU0wY2Y1?=
 =?utf-8?B?Z0djdHhBVHBPYTB6dlM2c213bnBxQkUzZnNlaVhpeWVqaHU3LzVGNnJGRUVz?=
 =?utf-8?B?b3RwTHBDSHlFZi9PSzI1dzZPelpOaVJ1LzRqcHlwNXY3dms2Q21ZY243U1dC?=
 =?utf-8?B?NzdlcmN2bDhDbmQvdjAvSU42SkYyalZxNVIvQzl5TGtEeGRPcHdndmRWVHpD?=
 =?utf-8?B?VHRCNTBUZXVvS01XanI4Y3M4amE4bjFLcWtxejRzemdMQVVTNkJMbWdhR0Y5?=
 =?utf-8?B?emM0eFpjbUtiRWZTM2RVaEtTMVRUekN3TDc5NTFZQTVqWEo0YldKQkJUdUNs?=
 =?utf-8?B?T3lYS0R6MkVwR0grUzFia3FrQk8yQ3l1dkxqWjN2N0E2YW8zV0s1ZUN4QjhV?=
 =?utf-8?B?NlBDOHAwN1duOGNLVkZzNVY5TE1HV2tIdldscmQ5dyszdDdSeGRBcWZqcThN?=
 =?utf-8?B?bDd2cU93YWhna1dCRm1YU08wU25NQkFMbTZLbjlzNFpWMlZwMXBDUktEZklo?=
 =?utf-8?Q?IzsM9o=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3UrdUQ4WTdBYUprUXQ2M0YvdE5SbStkczA4SVMyN1dTRjZ5V0toSVJaNmJX?=
 =?utf-8?B?Uk55eWRLTHNaYmtaclEvKzdBRlYra2pvRUFVWWZ5dHM0NWJ2WjMra09tOGlH?=
 =?utf-8?B?bFU5NGpZMUp0d3dMR005Ukt6RGpBanBJRFdhQzBPc3NSUWxOQXdXcUNweGdC?=
 =?utf-8?B?UEROc1J2NkFWUk9wWm5McE05SXNidVBlSExQQ29Cek9HREVNV0VoQ0k4UFBM?=
 =?utf-8?B?dk5zaHZ2alRBa09jTXNQR1laaU4xVnZkV2MxN292SDI1Y05CVHZ3Ung3M1M1?=
 =?utf-8?B?S3hHamh5R0ltTDg3QnFVRWpJTkZvVTFDbm1VN0ZIZkVWSHptZUJmWnd4djAv?=
 =?utf-8?B?emswMndISkxGcXVYdXNxbFhHN3h2MFg1T3B1OGJhclU2TnJSVFFNMUd4MzQr?=
 =?utf-8?B?aVVwNEkvbzlXWGw4MlNmQ28zNkNieGV3alBkSVNsblhpZnNKdTdPVkZiNXh1?=
 =?utf-8?B?d3RwQlplZzQrbUVuTnVpR0tXVE5RY0w5MFVQcDY2dFdqVUlMSmxRVUdCN0pF?=
 =?utf-8?B?NDdYZWZ6QzllMEpqVkpMaGwrd2h3bGZCdFFyZWtQSWx0RXd5KzRvQklBMnZp?=
 =?utf-8?B?K3pHYzNYZGorWlg3SVRiV3lsZmcyQ3pJditncDlJdTdBNGJ3UzVBeXNzNkJS?=
 =?utf-8?B?YnpPKzE2dG12b1VwRU9SVzVGeVZiWmpDVFBUa0I0K0VkbUd5Q0ozRld5SUd3?=
 =?utf-8?B?Tlh6eUcwdWgzYzBDY3Y0WndvM0VOdHFYQ2RSNEZUa3BpRURNWDRCNktEcngr?=
 =?utf-8?B?ZDIxbnB6WmxsSzdGVHV3dVRKemp2NDZLcHFPTHRiQ2FBWEVBNnpNMEhYdm5j?=
 =?utf-8?B?K0doSnYyWDdCc3R4cmJjY0h5ZDBjQVBqWi84aEVlSys2VDZNdkR0bkthRmZu?=
 =?utf-8?B?clRYOEpQSWFOY3YwcTVqT1c5R0JyMnRiN1I2WEFHNkpLSHJJeVZqOXJzOVJN?=
 =?utf-8?B?VlViY2pSVkswWXEwT3ZEMFNKWHY4VDZFREVsK1kwd2hBRDF2RkpBaXFSaEdO?=
 =?utf-8?B?Y1VxQlFRcEpubXk3UjJmVExSL0V1N2V4SkZxSmRMVC9xODU4dEM3STZtZnlJ?=
 =?utf-8?B?T2x1MEJLbHNLYjZIWHJ1aHR6QjV6eUhMcnAwUXc0U05ablJCNnNJeitFV2VF?=
 =?utf-8?B?MFhsa0owV2VLc21tb2NDN0daQzBjejFPb0xxdkF2d2JOaWN5M09kb0JCdzNs?=
 =?utf-8?B?bG0xS2tFMVR4RUtTLzl5dng3YU96dHhWQ3NXN1IvTjJta0Y2eEpteGNtSGZp?=
 =?utf-8?B?b0ErZ3VRYTByRTBYcDcwZ2UzWi8renVZSHY4NkNKd0tDbXl5Qit6bldUcEV4?=
 =?utf-8?B?QUlteGxJNTlhdnBlcjg3Z1ZCYTJERS8ybk5vY2hTT3FYUDhzZkpHNWJBM09P?=
 =?utf-8?B?YTJyd2ZEM1U2Yi9MQ0J1dHBzMm43S1BOZG11dzh1amhCUUNWaDVOa3BtVzVq?=
 =?utf-8?B?NGFTYWJ5TXlKZ1ZEM1ErZnV3WUJvd1Y0R3lBa0IxYUUzVEwyTlFyUHllRWtC?=
 =?utf-8?B?UVdHa3hoK2Rqdk1Tam9xa3F6UmRlOEpNNW80ZCs1UTBjdC9qMmQvYXhSV2l2?=
 =?utf-8?B?U2VZVm1zTHB2ZklydHJRbERubzU4NWdkOXordHgwcGhrQ1E4ejhZL2s3SU1l?=
 =?utf-8?B?WjZsSUx4bnN1K1pKQ29tVkFHc2k2eWFiQXo4SEJPcHVIODVNODBXK0RUY2ZQ?=
 =?utf-8?B?RDN5aWNsWVpYUlFkcEQxaVh1R1J1MUNSRGh5Rm8wUzhmTkQ2aldLd1FZUmZu?=
 =?utf-8?B?QTFqNS9TMElYeGgwQXdaRW5LTXhLbmhzbEVJZG9INTdmeW5ublA4MkZlRkhu?=
 =?utf-8?B?S1NCQkxBQlltcThrVW15VlY5c0UrVFA2YnpNR0YraXg0aDJzL2F3YkZuaExQ?=
 =?utf-8?Q?khAgN8h+OrTxl?=
X-OriginatorOrg: sct-15-20-9412-6-msonline-outlook-24844.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f352758d-ae30-4e59-0754-08df5568e63d
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11525.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:21:53.9828
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR03MB7884

On Wed, 9 Dec 2026 01:23:24 +0530, Sourav Nayak wrote:
 > Could you and Radhey test this change on your setups and confirm if it
 > preserves the existing profile across module load?

It does, on every load I tried. I applied it to 7.3.4's hp-wmi.c over
the same three patches (7.3.4 has no hp_wmi_charge_control_setup(), so
only the call moves), disabled TLP, and read platform_profile and EC
0x95 two seconds after each load, on AC:

loaded over after the load
stock module, performance (0x01) performance (0x01)
stock module, balanced (0x00) balanced (0x00)
itself, performance (0x01) performance (0x01)
itself, balanced (0x00) balanced (0x00)
itself, low-power (0x03) low-power (0x03)

In the same run the v4 patches alone came up in low-power (0x03) from
each of the three, as before.

One sequence ends worse than with v4. In performance (0x01), suspend
and resume: platform_profile still reads "performance" and 0x95 reads
0x00, as I wrote. Reloading the module then, "Registered as platform
profile handler" is not printed, /sys/firmware/acpi/platform_profile
is gone, and 0x95 is 0x03. No "Failed to set" line is printed either,
so it is platform_profile_victus_s_get_ec() that fails: with 0x95 at
0x00 it asks the GPU, and either the query fails or it gets a
CTGP/PPAB pair it does not map (CTGP still on from performance, I
guess). hp_wmi_bios_setup() ignores the failure, and the AUTO path,
now after it, writes active_platform_profile, still 0: the EC is put
in low-power with no platform_profile to change it. With v4 alone the
low-power write came first and the readback found 0x03, so the profile
was registered, as low-power; the stock module does not read the EC on
this board and comes up in balanced. Reloading after a resume is not
common, but any state the readback does not map ends the same way.

Perhaps the AUTO path should leave the profile alone until
thermal_profile_setup() has succeeded, and thermal_profile_setup()
could fall back to balanced when the readback fails, as it already
does for an unknown EC layout.

Another one, from reading the code only: the AUTO path reads
active_platform_profile and writes the EC without
active_platform_profile_lock, which platform_profile_victus_s_set()
holds while it does the same. With the reorder the platform profile
is registered before the hwmon device, so a profile written as soon as
it appears (by power-profiles-daemon restoring its last choice, say)
can race the re-apply in hp_wmi_hwmon_init(), and leave the EC on the
old profile while platform_profile reads the new one.

Unrelated, in the power-limit patch of 25/10: the comment says the
profile is restored "if returning to AC and the profile differs from
EC", while the condition returns early on AC or when they differ, so
it re-applies on battery when they match. The code, as it is, is what
I tested here.

Thanks

-- 
Alessandro Sangiuliano (Slex)
Uros, a microkernel OS: https://github.com/AlessandroSangiuliano/Uros

