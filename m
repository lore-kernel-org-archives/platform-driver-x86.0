Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743507;
	b=X6+ILvyGKl09a+oA1s+cgOrO7JK4ljsfCFnx+qeCRlTBJLyOBhBGNc/mdafrkvFqErRC
	 iF05qDzJf9g8jUGDirWnx3jWSj8Mnri6pnxEFtiyW03BLtd5FOv8fXZ2iqtNHucsi7PMM
	 ph3x9OLCQU1IVhsHz4+Z4+BAZW73Jx9ARbDDBq7MehQ6VZVzF31yWXhotVbOGDUHGY5Xo
	 77+TqZPaj4G83tg3V8cP2hGrO7prjfLu3egdqH8a+gui/BXERwSKVbb8eIjbcukMwR3pY
	 /XEBAlioTizv40AnRqq03GQRcsTqigDycrNpddFvnP4yvPL7kLknNNduTqewtMYRghw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743507;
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
	bh=gKG8h6YB96A87A0mPNzHyRcpaHpwGQoQL5A/HfcVHBM=;
	b=ty3FMrRJ5XYwM0NiHVbR/WqYL6+jD12nzqViYXPMCGZ0yTAygB6YvGbUo2RKDQgN7PgB
	 M+M3gtFotS5g3ual9Y9EogpWFwORPPPC1vR3/EvjbC2JrkkVqsopNCenPf5yOBoDjoj/b
	 vauV3YraIXXfvW3fzQV7yFt0Hjo+T5y2Xpguu0t6azRuaUvgs9b4C0TUCiNanMjpg0K/C
	 qLRJ0nUNzKAU1+firsJqN90DPOXc8mg8VHDvv97mGsXdwO0KZOu7gm6rcoIjYONle2QUL
	 1nE/EAusjX88YCT73t+UOLjEodnCXsmd4UwydcJQtS/CfelyuMjhRx998NKNnVeyEKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=YT08uXtY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.29
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011029.outbound.protection.outlook.com [52.103.32.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8DA606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 15:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=YT08uXtY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MLZEGVn0a96xPaDq6oJcUT5C5YdILdCbk9ojk5DmBHzcd1+OyB1bYLqJ/s3WKxrsI3zJj0nmdauEdDeYHzITy3abb88aO9Z0TysIVcYckr4qXN7y7ZP3FGqFFAZcIYuB0Q3OuFxLIoVbqrz8hCmvp9MX5upnCexylg2326Py3W77KHFBXxLa66ciFfjPN+4qdRxEUZorqqxO6wvtJ7dt0cL95fgXs6qT6iUc1skkZnvTPX62Zn6FbkCEbxxuG9g/6twi5mSVvPFNnN2DE+nrF3xgGxdlrTheJadSY0bucdzlTiZtxt5bbA/IJkWODXQviNrgTQ91Os3IEWEIjc2Phw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gKG8h6YB96A87A0mPNzHyRcpaHpwGQoQL5A/HfcVHBM=;
 b=X40qvT4cRaq0qG5NiJ2sYY+kne87+f6nKaoOh/LhixIZrLajCuTOU7IsyrM/7ZwWn98+oBojh3ninA2kSa5+vWvdlAMbDmu0rpUz1SPLBNUfbLCQJZ0O1EW7zgUR5UFFzuwDZ/gfcXUXzwZDfxMLwKJQRkl/T3x3B10qawhXb+Qhlr6RRFBwVejrnuiZNKBhNzD8XxTooM/0zyg73XYcX5ZjydACMs9B7IpK6R71A/Tyrl6TBisg0i4GOgp7WqvcS2YrTFFTVKemXEZg3kksAa3UNXqXFPtsTqP6zXyRTzm7p9suwi+1P7eN7x/LhfgoW7bAS66QP7eAiw+ty5jEfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gKG8h6YB96A87A0mPNzHyRcpaHpwGQoQL5A/HfcVHBM=;
 b=YT08uXtYIROrngG4FiWg1nHLuaK8Q86fPKExL1pXMh6uagmVsThrwLSkHm/s4w7hkMsnmHbzouSQ5EIN5xJocqr9R9Q4QgtWNRKkQRyIZp1DXptEMOk1w/gKR0XYvhcMSmgR6MEEYeT0TSj0EMzboGvPrySOaY61391+l/mU9tR9Opqcltm4f55VET/KEggEjoGmaLblUnmn+oMAb3MJJ8cSIFa0OiJii/NgRzsj2GnadTYPaOcw4DmlfEDfbkCdbVk9mxD3Nh55GXE/74km4nJtbgMVpRRcwB371s6Yo1wMT7FhMteRtnFrtWlZkoIlgtY27Uo2N4Q+BzfXz572Fg==
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12) by PAWPR03MB10167.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 15:25:04 +0000
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a]) by GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:25:04 +0000
Message-ID:
 <GVXPR03MB11525B0AF4D1451B03E78D4D7B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Date: Tue, 8 Dec 2026 16:25:01 +0100
User-Agent: Mozilla Thunderbird
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 NonameBlank007 <nonameblank007@gmail.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev,
 Radhey Kalra <radheykalra901@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Content-Language: en-US
From: Slex <alex22_7@hotmail.com>
In-Reply-To: <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI1PEPF000015BB.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::65a) To GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12)
X-Microsoft-Original-Message-ID:
 <a1804fa6-2ef8-4b2d-b2f2-549ace132871@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: GVXPR03MB11525:EE_|PAWPR03MB10167:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2edcee47-5ca7-42bc-9888-a8c26b62ec71
request-id: 660e5888-d7e6-4bb5-455f-08df553f6e83
X-MS-Office365-Filtering-Correlation-Id: 660e5888-d7e6-4bb5-455f-08df553f6e83
X-MS-Exchange-SLBlob-MailProps:
	obhAqMD0nT+6TxoHw5fNkboUl/ASnSn2GZGRrkQiOndENBQKVc/O7xys/EdqLIohYUQO2i93PpqCn4zC47GxD2h+lZlLUWQ6fsIfCRYDE2Iwe5oKS1LOIV3PybNWV5S5ub2QOeFQknaVwvRNfkCgICTbT8J8okdUVGdUBxDdEQbZWs/TBXMmRF+kp63I4tj+djKuTrs5uQkk72hU8aGxSi+1tp+7s39iBwNbgPAm1xC2OssH2aS9vc92QTJgpEk/I/vcdYPUNIEXqm2J2CpTzcBOPh8O8ZKmTVa8q/EDqQ0yABaoV3uJD+EjSxi4wrMUm3xM1B445h63QpjEauCCzkiTRP6eSwe4pkpkngdVfHtSsKUJwFV+YVqXN7BKrEAHOU5tU4Gh6QUvpHjGGcQrG5jYN1DVzHS2uGGgbX9tFEumc5UrTJKxGSZss1KZSb4tTp9Sxfkc1lil2BBreqscrnepQMiz7fS959aipAC8BOJsDuJUcfyim9f9Pp1x3vwUCuD73O7991Dt/TuJ9lELqf5T7LBPAsf2wUhegCt9Bnbs1+xTrT+Tr8QsR6+bi1em+8yt+LneLFnUB5UEm1lurxfpLw4XYX02ixCW9EqrxkXhcptUw7gPdEnzrUXanQCxjFFrnIpjORtB5gZBHatg+aSBWm7Tz3zcu7EWIr7+ZEmLlQw25tc93ZDBd+sPYQjv2R8/g8VktmQFQoKD0cH4f5LRePwy/JILunLRvFCbPsQm2/MJZlWWkeFlVHN8cbc0+H6prLx44t1L3R52fzZijClalydmW+oRnWkSQWrZK3cFTHjzbXe6QWUO8Z63OeFb
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|51005399006|6090799003|1474299035|15080799012|25031999004|37011999003|12121999013|23021999003|55001999006|24021099003|19110799012|8060799015|25010399006|4140399003|26104999009|440099028|3412199025|4302099013|10035399007|40105399003|1602099012;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NGlCN3BMWHRyWVZtZVAvZTlGTjl1aC9lMXd4VFEyQ0dQZWlBb05zVGpaaVBG?=
 =?utf-8?B?dE5hN2dDZzkrVmpYdkhKUVhhOTRhbXJGUkcyNVdhVENHL2JqT0Y2NURRc3pZ?=
 =?utf-8?B?dDFsSllZODBBOUViVjNXZEZwTWtyTFk3VkRIWVdid3A1YkdPTFA3QWJaZk1t?=
 =?utf-8?B?dE42bGtJTC8raURZZEo1dWJES2k0bitxTFdJMmNuTk9xR0RFOVdMbDE1cUxw?=
 =?utf-8?B?Y0hlSGxZMC9lZFkwMFlwbUxTRnZDSUNBRGk2RGRhUkw4QzlmTGJONjhIY2dx?=
 =?utf-8?B?V0xYNURVWGZqNEorMmYzZVpha3prSWdsQ3BHSzNrc2JNVTRhQnAzc1VBZEdz?=
 =?utf-8?B?OGo1c0lVOW5vNUlsTGxSMG03RGdtMGRHQlVlc3NNTGRrUzNaMVpFSHpQTzh0?=
 =?utf-8?B?R2dWWGVlOFlHdHdLdGFjaEYybjhWYzFnN1JVVnd4UER4MXRmbDkzcGdBc3M4?=
 =?utf-8?B?d1lBeE04T21tL2hxRmx3cnBKTDhmT1F4Snk3RElwZE5IejVwT0pmc1dDL1lF?=
 =?utf-8?B?MU93NlVGY3FxL0xQTzg0Q0ZYQXZmUS9ZZXlRdjBWdG5PQXg4ZGg5cUNWOTF6?=
 =?utf-8?B?U1U4S2JXNkF2SjJoOWVobDgzTE4ySGxqZnZHWUJUUW9UdlpDL2hrMzBLeEx6?=
 =?utf-8?B?NGdBWjlDSGVRQ2hiNlNzc0syQzJkVzlhVFNRRTdLYzNyRGVNdUZ4Y2didWRa?=
 =?utf-8?B?K29SVlVHanRSUzZ6N1dKZTd3bm1iMlFiZWhIdSs5RmFIeE9Rb0U2dkx4MDFT?=
 =?utf-8?B?UHpTV3ZFWXdubU1PTUdJUmVVTkZ1WXkzbG9kTE1FQU44Umcwc3AvYmtwRXdy?=
 =?utf-8?B?MDc3d0RRR0YzN0ZOMC9wZjJraHFhbHpqRlpqc2xqZG1kTmRUTjcrRUJ2NmJy?=
 =?utf-8?B?Z2NDckQ0eHY2ZkI5YmpVYW45MTJHakRFSUFNbGpJYklUSWxsSUk3Ti83SnVz?=
 =?utf-8?B?ZWFHT0V5akZjZmFxaTZaZHF3dnNBQ1dlQWxwVjdIOWlHT1lMWjJLYkxUUzN0?=
 =?utf-8?B?WENkekREbjRiTElrQy9KNUk1WlhTUURKOU0vMzVLaHJjeWtHSzhxbW1hNVdq?=
 =?utf-8?B?Nkk4cXlHVjNhUmJURXdQU245b3JNeGRTK3MvVHZiSXVtd09tTFFLV3NYV04w?=
 =?utf-8?B?MlhnZFJaKzJneDVoRmpMSnFHMC9WZEdYYnF2WnpuMS9hUGpQN2dyWlVvSE0y?=
 =?utf-8?B?VlVGSUxNZk5iWkp3cHZQS2QyVnpUYVQ3c0sxZ2dwOWtVNzN6d2YwNkNXbFJR?=
 =?utf-8?B?L3VyZEFPYzc3MWZDblBYZ21PVnl3UThSbG05aTBrVlBlYWRqSlRuMUpoZ0ZV?=
 =?utf-8?B?dk9YWkdVdU9wdUV6WnFaS2dFRzdtOHdNM2tUSEdSS20vRzEwaHcwYnlQQkFU?=
 =?utf-8?B?QWhiK1Y3UVAwazVtL1UwbXZnSTBhdFNPeWpoa0lQRFFZbWJESmVjc3FPTWd2?=
 =?utf-8?B?UFlSMGk3VzZDMC9GZUlkZDBhK0FXdjdkV2pHajE0ZWJNZDcxdjFmYXhyVmJL?=
 =?utf-8?B?TVppbkxmTzB5QnNMMDY3cVJtTWlEamdOdnNGakV4UGlsNnIyK1M4emsyTXpR?=
 =?utf-8?Q?69PLKL/9bh4ee7k8DZX06+IRo=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K05udEFtQjR6bHk1OXZReHliUzFNNmtlN3FsdkxZMmdRMUR4cUMvWU5yU3hL?=
 =?utf-8?B?N0hGaUFDUkRoa0hNaWNBUmpJaVFIdnNSN2p5U3JZbElIYjRsWGFONS9FOTM4?=
 =?utf-8?B?YjdhdFprVEx2SGpHeE5NR0JuUnJSa0ZSbVJSMWZUZ2VMaWFheVFteVhncGph?=
 =?utf-8?B?S1J1di9JKzl4aXk2K2tHalg1eVBoTVdPeXhYdWtzc0xyMGxLTEM5cjVtM0Zo?=
 =?utf-8?B?SUlkZnl5ckZGNVA0WWhqMDUvLytCWWk1Y0pwcFNiMWlzLzFvQmRPcnZ4Rld0?=
 =?utf-8?B?RmptTUYrQmhDQXdpdXdmaVJJTnRmb1cwVmUwL3BpNk8wWHZTSWRZWWJuUkgw?=
 =?utf-8?B?SlNwZnpxcEZFYnB4c0NMMDl6MGQ4TUgwYjdodllmT1JLclVXbm5tT2dPSURl?=
 =?utf-8?B?THJCVC9IVVdCdEQ3WGdHS3VNOVA3c3NiM3R6YlJUNmVLTFowQ2ZDd2ZaSUdH?=
 =?utf-8?B?L1p4YWlEVDhnWVdSTlhuN3lrTHhhb3gyeWdSTHNaVXM5TVV0ZTFaUEplSzZB?=
 =?utf-8?B?cXB5NE4yUE5NM0dMcWJTajhXYWpkaFE4eDZuR24zSlBhaERZVzI0TzdvRXRZ?=
 =?utf-8?B?Y09oUVJXYUhOZXJwcklvdFdCbUZQZlQwNXhZTGdWRWc3MVhSQ2o0amxtak9o?=
 =?utf-8?B?ODk2T1NwYnhyUEVSdUxyRWJhQ1Q5LzFoKzNRa0dlSHBLTXEycUZJK0Q0TmNj?=
 =?utf-8?B?d3YzQUFqWTZVR2w3ZDVnYndSYllaMG5WK3hnc01rZnRxYVpCUHNaN2FpUTM4?=
 =?utf-8?B?WUU0aHFjNEs1bmZOcmdqZlBXU1krTFNablh1MDFPV1YrWk0rODVFWlRzbVZz?=
 =?utf-8?B?dGRpN3pZWGdrMkdYdVI5c21mVHZIcERBbTgyUmRybGFzS0pyMHJlQTJhOElC?=
 =?utf-8?B?N2ZnbmJvbGZrNVdlRnk1T0NMS0NtN056Y3RqZE5xcnVHbmw5aFAwZDViNXJx?=
 =?utf-8?B?MnBvOEhpNXFrU3hibVZHWlp0TVBFV1FraklCQkNvZVFQeFdwOUpyMjYxNFh4?=
 =?utf-8?B?amJ0RXRwcFRVSDJJVDVqMlByeEpPRzI4Sk1qRDZlSFZMVURKck1QTlZEQ1R6?=
 =?utf-8?B?YTFRUnh2bVF3c2dQMU5NTFpsZk9hNWxRa3NRY3BDcGNtenJ3d1cvMEN3S3Rp?=
 =?utf-8?B?QkFLOHF6M0lWdTg4MWpZU0k2cTlCdFo4bHJRNXdEa1A5WGRPeUZicWdZQkJT?=
 =?utf-8?B?eitlSC9oeHNraHZtVnA5S0s5ajNCUUR0OVNXaE5yRGpJR1FTZ0VjUE5lRDlR?=
 =?utf-8?B?cUFWazFvMnV2NkRYRHprNGpyVERNUVdHTFBwcU1rS1NjeEJ0bEtSOVU3UEJ5?=
 =?utf-8?B?V0I4Sy9zWXJtcjBWejJWYXlxSEJuak5QQmVVM0QyaTlQeUdrM0JSUS9GZHpJ?=
 =?utf-8?B?SVhHZzFQaVEwQlBPT09QNmt6eXRZL1JaT3RZdVBRdlVZanpyTjBzNmIrSlox?=
 =?utf-8?B?YWQ2T1dTblBweW9UQXJnTmxVSXUwM0ZQVzFJZlNuWVFZN1loWllHRm83NHl2?=
 =?utf-8?B?cnJ1TDVnaUgwZEpPckpicWtzb0hVeEs1UUlzbGxGWTlFODlNMkRweE83SDM5?=
 =?utf-8?B?YmhQcUlVTTdwUklEbjlEUzdEcXRZZUtGcEgvTkt3UzNLWUZzQnp6OWxJcmJp?=
 =?utf-8?B?NnBKV0E1b2FaclFQSFpDd2N0dmtpbWlNeFVPdHNERVVodjROSGdHazNwTnJB?=
 =?utf-8?B?RDB6T1pBcEZUQVVmWGkrbEFSTGUzenRaTGQ0NXFOSmZQRG5xbXp0NlVpN1VK?=
 =?utf-8?B?UjlWUTl4RjFVUC9hZVhtSkpsSWFKZGxmRmFUVEV1eVVWL05mNUpZMldQTkNq?=
 =?utf-8?B?TmNWK2dRV243UmgreENmOG9lVkU3VktUMVlrdGxuRlZlb2RtQmV4cWpsV2Qy?=
 =?utf-8?Q?MA1SQwa+0k8Gx?=
X-OriginatorOrg: sct-15-20-9412-6-msonline-outlook-24844.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 660e5888-d7e6-4bb5-455f-08df553f6e83
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11525.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:25:03.9777
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR03MB10167

On 12/8/26 11:56, Thorsten Leemhuis wrote:
 > On 12/8/26 11:40, NonameBlank007 wrote:
 >> It also requires "platform/x86: hp-wmi: fix platform profile values
 >> and fan freeze Victus 15-fb0xxx (8A3D)":
 >> 
https://lore.kernel.org/all/20261123152917.14260-1-nonameblank007@gmail.com/

Tested on the Victus 15-fb0xxx (8A3D, Ryzen 5 5600H, BIOS F.22) with
7.3.4 (Manjaro 7.3.4-3): v4 1/2 and 2/2 of that series, then the power
limit patch of 2026-10-25, applied in that order to 7.3.4's hp-wmi.c
(they apply with offsets) and built as a module that I loaded in place
of the stock one.

Same steps with both modules: on AC in "performance", charger
unplugged (TLP then switches to "balanced" on battery, EPP
balance_power), then 30 s with a busy loop on each of the 12 threads,
all cores' scaling_cur_freq read once a second:

- stock module: 399/399/399 MHz (min/avg/max over the 30 samples),
~17 W from the battery, and on the unplug:

hp_wmi: query 0x29 returned error 0x29
hp_wmi: Failed to actualize power limits: 41

Plugging the charger back in, the stock module logged the same
request failing with error 0x1.

- patched module: no hp_wmi line on the unplug. 2.1 GHz on every core
for the first ~10 s at ~30 W, then between 2.0 and 3.7 GHz, 45 to
80 W, as the temperature went from 52 to 92 C; 2789 MHz on average
over the 30 samples.

So with the three patches the CPU is no longer stuck at 400 MHz on
battery.

Two more things I saw with the patched module:

- on load it does not print "Unknown EC layout for board 8A3D. Thermal
profile readback will be disabled.", which the stock module prints;

- right after loading it on AC, with the stock module having set
"performance" a few seconds earlier, platform_profile read
"low-power". Writing low-power, balanced and performance afterwards
read back each one.

The fans, on AC in "balanced": fan1_input, fan2_input and k10temp's
Tctl read every 2-3 s, the same busy loops, stopped at 88 C. In
"balanced" this EC keeps the fans off up to about 80 C and then runs
them at 2700/2400 RPM.

- stock module: pwm1_enable 0 (max, up to ~4900 RPM), then 2 (auto).
Under load the fans ran down to 0 RPM and stayed there while Tctl
went from 70 to 88 C in 26 s; still 0 RPM 70 s after the switch.

- patched module, loaded right after that in the same boot: 0, then
2. The fans stayed at 0 RPM under load, Tctl 86 C 80 s after its
switch to auto.

- patched module, loaded first after a reboot: 0, then 2. Under load
the fans came on at 76 C, 55 s after the switch, at 2700/2400 RPM,
and held Tctl at 75-76 C for the rest of a ~95 s run.

- the stock module reloaded after that, with no write to pwm1_enable:
the fans ran down from 700 RPM to 0 under load, Tctl 87 C after 9 s.
hp_wmi_hwmon_init() sets PWM_MODE_AUTO and calls
hp_wmi_apply_fan_settings(), and so hp_wmi_fan_speed_max_reset(), on
every load. Within three minutes the fans were running again on
their own.

So with the stock 7.3 driver, a switch back to auto or a load of the
module can leave the fans stopped under load for a minute or more,
until the EC takes them back. With the patched module loaded first,
the fans came back under load after the same switch; loaded while the
stock module's stop was still on, it did not bring them back within
80 s.

Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>

Thanks

-- 
Alessandro Sangiuliano (Slex)
Uros, a microkernel OS: https://github.com/AlessandroSangiuliano/Uros

