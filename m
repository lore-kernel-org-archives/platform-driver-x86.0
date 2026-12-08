Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746552;
	b=iAvyw3tCTuigXXehNEQN4KskPq5K+pOysjAPk0EVgSVaN0WMo8CF/ugqsdvtNikxsIb+
	 fCquuYEB483K513bZGuvbLwkKsXbJGjiOUINm+x+guvc8bei7tUwD/hHir9zmNQRvAVfb
	 PgiX0pduscVqK4zY31wtPEU3yi2ywk24bbykNj2MIsaxnCmTpVGKp95iMY5wvvoyC4nKb
	 xAcg0eDEWyAR2vwqnUOtRo6UP9VbIEEQ7xN1qGuuLaKnnejNdgjKifWhzAKw4wxrcOvWb
	 79CqZFgSkVIupofbvcwiCVCQ4d351xJKCaMw1hFPuwXvkJN6BYZ49HJUtGu9iX/uYPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746552;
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
	bh=1QrWAgsfUCfJli1gWRib0UVuKcQFNk0/3xOObhrV6RU=;
	b=iZxkxfrThy93jOvREaGEEwJb7nmEswS5+5iawOpFuSpsQaXH1GDISQ/cujD79j1od7cr
	 qKmSf4y/jpByBRl89ttblKNBQx99Kmj03stF0zYjMuJN6LfvCMSeDX1uIyXt5RJRs/NPs
	 4uenFNumpLWpWGjLbP1v46Dymae2hQOfGi/hWrXF/3gt5GX7GCJGD+XmqiT6+iNs3YUnb
	 3rkaUzZce/5121HAYCLM1e1xmQodNCGfIYmmDjKoLe5693MTVwyHklNiEBgMN5Wv79kLY
	 U+76OJ4MiZEMObokM9eOjMQ4A4rP+jRcViAwuZYYQXWVxb8MErnfBUpZXQS21HhPkCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=qAnQIk5x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012008.outbound.protection.outlook.com [52.103.32.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE3B606A333
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 16:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE3B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=qAnQIk5x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lzIGBNi6/GJEnfNSu/N0i8U2z5PpAF5RGdyAnIiPV3OYkBpU1bz+a7GigX9vudVzUKHGAURo6t8g3sxVN7Rzzw/vbGzRfnFsRX4IG3K+dt7zR8RMMnLUFtAWLT3SSiS4J6mkQk60fnT6iCG1JyVS1wlC1fmX6kpX9YoDDh9/5RvJgiLbLs0IGfmP2owO3oEcATOw79ngWjRA2+BGDLBnfB+HsJtulmgLplA7o4S0NqyzPvohiJUFX6CcZK37RHyjOubTwS587q4Uq88PrBiS+ERP3CEsI/qQWyzOslmgGDYczcANiHr8876TytRkIHX63MYn17/cejsEFIlixA1B7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1QrWAgsfUCfJli1gWRib0UVuKcQFNk0/3xOObhrV6RU=;
 b=w3fUQsRcUJn3MKDPvb74fjZHHyozj0cE4xlay5zD82iDYclYhKMe0GYpvuaNOCZo1V2797tpImVubwH8KoT7wloEG+CQmJilkI7tT6fL5quT5o/pzDyV7dqNuccQ8K65y1FU03Ys1GICwVzCYwWXvMDB1MtDfzmvP4gP8KzbEpg72I9UMjjj2JLTZv0BI81voPBKPTNCD/mnkwRXgs7FkX+YIcNYrnBrlLZ6aOZeHOn/rqGVYmPcdMBE0Jh+NpNNw4cMpaj2AREsndIfthPQB7RagEx/C4M0UxgWmuCs/J8Njn1EbR4d7SXWGnRpeNHOHeWhlSKHwu1MIuWOx7IUYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1QrWAgsfUCfJli1gWRib0UVuKcQFNk0/3xOObhrV6RU=;
 b=qAnQIk5xmad0p6kT10v0sCAp8i5oIO0NoZiU2p+9rdRsQcwWsI03Dc8TgdN5iwXBm2QXMPC9d+l8LUJKVh3fX0qzyLu/bKQG5gpSmdWKjbTysalbbMuJ49GG5CxyXw3LBm7Yk7WDVYSdqjt/J8KLefbQYs/DjkTXs5fYP15NZFDPpl50WkwKgD8PAo+l8v/+ZdRb9ehFdMqe6AbcJvFeYF3/6Qhu277eKrmf/qFmktbk+qe+2rUCkBfvwlpS4LPVMtmcg1XjGmfuO+KxpsCXMvhtMoTwPJ5kTvVx70YXgZHpiNsMr/qxf0xtBq0w8u6Q5uYDdZK3gsj5s98yvMNntg==
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12) by AS8PR03MB8643.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 16:15:37 +0000
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a]) by GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:15:37 +0000
Message-ID:
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Date: Tue, 8 Dec 2026 17:15:34 +0100
User-Agent: Mozilla Thunderbird
To: Radhey Kalra <radheykalra901@gmail.com>,
 Sourav Nayak <nonameblank007@gmail.com>,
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
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Content-Language: en-US
From: Slex <alex22_7@hotmail.com>
In-Reply-To: <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI1PEPF000015BA.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::659) To GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12)
X-Microsoft-Original-Message-ID:
 <cd14138e-9d19-4d18-82d4-89e0b01bdc7e@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: GVXPR03MB11525:EE_|AS8PR03MB8643:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8e32b1f0-f5d5-489e-bdbd-93cf7ae685dc
request-id: a5369c5c-350e-475c-7cff-08df55467e76
X-MS-Office365-Filtering-Correlation-Id: a5369c5c-350e-475c-7cff-08df55467e76
X-MS-Exchange-SLBlob-MailProps:
	WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRwuT1oniRGJOhf422f/yfUmVhqsqBSxOFzCnJesXgG2+q2pMoQ25/UEA6jHtY4dc2auvpFMPBLAWcVLyqxb/mecmx90dyN8eu9VPInNIGz9blF0nib4lv/dxHQet2X2MACTpwOFr7kIKJmC40v23UATGzTwHxfgrh8ghfZ4P6dvkLt/hYWJaxJ97i39D2UVZDlCs2tpnM34VuYkOIlkGEIcbxkwGTtHIp4c9uO6CfsQFFuUAqpaDm+NI3FrGKVbyYlmdGMlNdkMO/2TdvBGH7lcSfK6is9h5ZcM0E/SgZEZkg8qVawmEwuYHGlfN+8Vs1p+dCi4GYEmTMM+uzfTJhZokU7ewo0cgPGCHisTB2RT2aoSXv5bnn36SbaPUFe6SVfTGsHUalB3+L16xW0/BWAz3QSCDHkVJQTnOUBSYUuyoBg/kwuPuclibRZNUJWgUMrN/IzcgmTXDeHRwoGPx+TjIDssEYi1Jr5b3OpkT3qOEClN8JA0i8ZDX60gxmkXCxf8BPUwzm0cf87AxImAItW6lRe9+FdRtmXJFVsKdM6JWQIN1Y22heAUqpz+fiEEpex4Su82qdRL3oup/zp9uEevvBOaDAbiVd05F18FJMdM4WIocm4dZCiJ+xI89V9Wkwe7SHgVAVfOpdH/omdSNIn+BreOUJ7gbp25RC7a1zU2DBTCgC9w/uMYZuY1+43DHw29iTBi4CCICbsC4Es6TRcBkwipS4e0j9imMcRbpV7PA=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|24021099003|19110799012|8060799015|25010399006|1474299035|55001999006|5072599009|23021999003|6090799003|37011999003|25031999004|12121999013|15080799012|10035399007|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NE1Rd1ZhOUtnRVJqSFNsZEdCaEl1aDNjU0pCOGk5OERKbmpKenhjb1BvVXNT?=
 =?utf-8?B?L2I1dXZpZXh2cjJReEo0RnVXbzFXQjkxMk9WN2dNcGVRVWVveHJxNzl5enA3?=
 =?utf-8?B?VWVEQzVhVWlSdDJLc0I3Zk5xbm54MGxrZitjTHFJUnFPUDZHdWp3b0dXajZO?=
 =?utf-8?B?NU84TnJTZmloRHJpRnh2cmEvcnY0WTRQWDNzbTI2Z2NiUWM3eEpya250SGxq?=
 =?utf-8?B?ZDV0a1RCQUtja1RQTVQ1SnRVdElmbjM1VEM2cHVXczk5SXZ6NFRkNHZBMklN?=
 =?utf-8?B?dm5kQkpabTJrZ202TUYraktmZ3l2ZUlhUXhQL2R5MHB6Wm5tQVNidUF0dWUv?=
 =?utf-8?B?UzJFR1lsc0FFL1daYjV1ZEtXeDE5SjBoUzBGcjdmR0tuVjdrRmFoUy9FQlVE?=
 =?utf-8?B?YUxKZWdJV056blh4ekRhVldFNlMrNlZNTVZFR0FNbGw2bmYzVjFjOTE4MlNv?=
 =?utf-8?B?VE03eGNLaUFjenY4RkIvRTZPUWtLWG9JVDhNTm51NUNmM2lsVW5qcmdhVWd4?=
 =?utf-8?B?Vjh0bXFLQkFsb0htc0Q5b0lITkZOOEJiQThRdm8vSi9JS0pCVkRRUzNpRkZu?=
 =?utf-8?B?K0lob0E0UC9GbHRPb2tYbWRSL1puUHhPdmFBcGlOWFMvSTI3Mm1lMFBZTDBQ?=
 =?utf-8?B?aTB0dVhvUDhORzhaR0IzTm52MkJ2TmwxN0ZNNXdXVjNOTHpiZmltM1hPcWs3?=
 =?utf-8?B?bVdnTHhLZFgwTldlbm03UlB1K0dGWldIME1ZS3pQN2hDS2lDcWdkNlp3dFB6?=
 =?utf-8?B?SDdSeTNRbWdWd1FBSGdBZjYwMU9ZTG1xWWJPeFA0VFpxODJ4NGkvWlY1SnlI?=
 =?utf-8?B?anQ5dHJWRGtGQjdjd2t5Y0RueEh2V0RQa0RJbHBNbG91a3BzZTNIV2F6dVF0?=
 =?utf-8?B?UGdjT0tGbUdZaE5XNTNmQksyZTkrRTdMOUJ2bDJLZWw4VlZLcXpOcml4NG5B?=
 =?utf-8?B?WGRVTUxZY0RaSlBUdUF5V1o0WWZWQWp6TFY3VE5oUVRTL2JWOVF6ZXgwUUNS?=
 =?utf-8?B?R2orWXk5dEZ3RmRsTVJMcGcyTVRmZGxwT3RweG9UQ3hCMk5KWkNGV2xnY0FD?=
 =?utf-8?B?VStXSDgzY1Fjd2NtTDFJWHV0WEhkdUd0d2wxVVdQcHB0QXpwWEF5ZEhEOHcx?=
 =?utf-8?B?Y2RKUlE2R2JnNGtOUkZ2SGJTYm1EYnZqaEN2SVdxeGNIUFlXWnBzaEcwWHlW?=
 =?utf-8?B?cnUxeDhRdHpGU1VsSFd4RzBjTEZRRWxvQ0Y0WlhXdVRLd3p0eXdnRHdPTThY?=
 =?utf-8?B?d0ZGaHRsUS84RWsweE9kL0diK2FDdGZZVzdnNUlmK2RHNkp3bnQ0bW5SUzNF?=
 =?utf-8?B?V1J2VHQvRnB6R09hYzhMVjVsRjN5M1ExZ1VGSmZ4WmNjSXZqVlhrWjB4dlp0?=
 =?utf-8?B?NURoenhmY1RTb0pxNHRmNFRSMEVXc0lqR3RRbDB4d1JycXhzb2pIZ3hYT1Jw?=
 =?utf-8?B?ZU10aUI3NSsrdTVWMENUdCtFdlowMXk2V0Y1YnViSjNUQlV0QzhNaW9RYXU1?=
 =?utf-8?Q?sQ+bu8=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWRaMHNFMHhnTGRsbngrVlZaaTAxVS8xL0gybFpTS1VHaXhQejBZY3JGZkYy?=
 =?utf-8?B?QWJwTGRRTVFNalNScXZ3M3g2dVY4UnZ6YXoyMGJMeTVpSktteDQ5VS9zcUVi?=
 =?utf-8?B?VGIvUGN5a21Ram1Wa1FWM3JabE5IV0I5RldPQzR1ZzVvcjNXQWlEY0J4QXlE?=
 =?utf-8?B?c0MyeURGZzBhd25GRHV6UjNUNkE2Sm52U0Q3cmVrdjJhS3Zjdk1jZkNJMnhz?=
 =?utf-8?B?WlRpaDQyU0RkTmYyZDZ5OW1tdVRRa2E2WGFPWTU4YUZ0L0hwSFpXMkg2TEpa?=
 =?utf-8?B?MmlSaTM0QXMvUTZuL1lSV0ZpS1BNTUEzYkw1SDBreDQrOGxVWmk3YmhxNGZB?=
 =?utf-8?B?eE9VMVBhQ0dmSjBLbENvaHN5eFJLRE9nTzBvWE0zYi9WR1VxOSs4VGozN0tk?=
 =?utf-8?B?K2lNbjg0NlZET2YyR2U3ZS9pUWxENDFVNHR3TDNRTWZWM0lzSk03bXhMYkJW?=
 =?utf-8?B?TXRFdjcyYk5VMXN4NE02b25XZ3RMcnJZMHFUYVRMNG9nazhES3p6K3RTc3ZK?=
 =?utf-8?B?dlVld3o5NnBSUm9MR3ZHZ3JtcTl6bDF3em1IQ2wrSjNkeStyOTlOWi94SWlh?=
 =?utf-8?B?MnczWG55NDZzUkNBZi9pcUZEV0FqMFZDMEp5STFMaEJKYmRaTk96UlJ5czJS?=
 =?utf-8?B?STc0VzZKb1J3ZDc5bFpzbzZHSjN0cDFPSERBTE1WT2JFbjBURzVYN3NJdkcx?=
 =?utf-8?B?L1REMnQ4a1huazgzMEI3MjZxcjlNRW95R3RFQmhsOWszSENmVkpBdDV4OTJX?=
 =?utf-8?B?ckQyVlJuMTRYS2ZjMmI0RTBCS2NFMlRFajAzbHYrZHRESitWUVNwMFVOY1VO?=
 =?utf-8?B?enVhRDk5S1pyd0FMMkRkL0ZJWENEM0NEQ1duNFlFYmU5K0hiQ2E4QXVVSWs0?=
 =?utf-8?B?TjdBcFhQdjQ3RWoyZzNHQWJzRmh6NFcrRWVWK1NNbVN3dUFrd05UcjhTMmt2?=
 =?utf-8?B?QmVpWXpUT2dxN3ZDWjN6MjU0OTg1bUVsTVJDY1RwN0J0ZnYyZndUUzdBbEd2?=
 =?utf-8?B?RXp1emdaRVdrTUFacnF1b2lrMlQ0KzZIUXBXYVZDOW1xdHZTcENSTE0reVRW?=
 =?utf-8?B?ejBQNjN4QStuc2NBV1kzNW1BZGMyQi9OMnBNVHdTVWhFTkRnN0VnL2YreHBl?=
 =?utf-8?B?b2lESGVsK0RLTmxDR1EreGhsWFV3ZDRuem1hVkM3cHRieTRFOS83UUZCajdJ?=
 =?utf-8?B?Z08yZ0lSYVlsZHArOWNjTUJyNmErK3Uxc0duOVJlalVaL2p0QjNadWc3U0I0?=
 =?utf-8?B?TE5GSnhmQXZkM0FTbVJRRXVZdDJXVEd1MDh4bmRnZkRMQnlxWHJYYUoycVNB?=
 =?utf-8?B?SU4vZlo1ajRYaEJBUzh4M3A5MWlVQ3NOWE5YdDFoZzJ3UFBxcWJJMUs0RnI0?=
 =?utf-8?B?WERiREEwelZqdkxCQTR2dC9zRE9neDROSVhOMnpDMU91a0tOV0psSUx6UEFP?=
 =?utf-8?B?bldWQWZCcFdid2RtT05rODBrdnZMd29aRFBjbDBaMzI2a3oyT25QcXdCcWlI?=
 =?utf-8?B?N3Q1MnJxNVI4dHp0Q0dCbWJnMGtDTUZBZzF3WGgvZDZwa05IZnRwU21ka1BP?=
 =?utf-8?B?MVpSL1NWZldQSUoreHFqdHEvZ3RsQkRqN3U4L0V4a0RNN1JJSmF6bDhuUlBU?=
 =?utf-8?B?eUNlN1JxaVhwTmxQUUVadnZTY2V1MGNVL0c4M0k2Mk94bUtBOTJpVUdIcENZ?=
 =?utf-8?B?MWZ3WkFjVFdoR25RaUtwbk5Pb1hVZ2doNFIvREJyQ2xJZE0vVEljanRQaDJI?=
 =?utf-8?B?SFZTU2MvQW5Mam9oZGJkMTJmc3B2SElkd2N5TEp4QlFCM2N2ZCt2eC9JZlZy?=
 =?utf-8?B?UHNRODJSbldkSENTbUFJTU9OVmVsTGxXSm5BcDdYeXJNUU5SZkZmVDNEbzFJ?=
 =?utf-8?Q?Vqxt5Bjwqe7Ky?=
X-OriginatorOrg: sct-15-20-9412-6-msonline-outlook-24844.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: a5369c5c-350e-475c-7cff-08df55467e76
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11525.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:15:37.0692
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB8643

On Tue, 8 Dec 2026 10:51:31 -0500, Radhey Kalra wrote:
 > It would also be good to check the low-power profile-after-load
 > behaviour Slex saw. My 8A3D runs on AC only so I can't test the
 > battery path, but I can review and test the series on AC.

On AC, reading EC offset 0x95 through ec_sys (read only) after each
step:

- stock module, platform_profile low-power, balanced and performance:
0x00, 0x00 and 0x01;

- patched module (the three patches) loaded with the EC at 0x01, as
the stock module had left it in "performance": platform_profile reads
"low-power", and 0x95 is 0x03. Loaded again after "balanced"
(0x00): the same, "low-power" and 0x03;

- with the patched module, writing low-power, balanced and performance
gives 0x03, 0x00 and 0x01.

So the patched module does not misread the profile: it sets low-power
itself on every load. As far as I can see, hp_wmi_bios_setup() calls
hp_wmi_hwmon_init() before thermal_profile_setup(), and with v4 2/2 the
PWM_MODE_AUTO case of hp_wmi_apply_fan_settings(), which
hp_wmi_hwmon_init() runs, calls
platform_profile_victus_s_set_ec(active_platform_profile) while
active_platform_profile is still 0, PLATFORM_PROFILE_LOW_POWER. That
writes 0x03, and thermal_profile_setup() then reads 0x03 back as the
current profile. I have not checked what happens on resume.

Thanks

-- 
Alessandro Sangiuliano (Slex)
Uros, a microkernel OS: https://github.com/AlessandroSangiuliano/Uros

