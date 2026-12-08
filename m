Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750689;
	b=X/zEWCqS2cRXr4NHuhkZumbJYB6Zpgd8l/j25GH738zordH1CnOtt4nPw6kuayBZgc2p
	 da1wd1ERsIAG8l3HD7SqrH1hM/LndN84VQ6iIFMSNjHE5540rhoeP4NwJH2/TkzDpszU1
	 XYcBedV7M6YN93LGWbRuamaA8vEsdOExaEhiRS1Lvk2do/J4c+AcAFcG4QKOMAbs+Dgy/
	 apkJn7f4qIaeZkfTVSsfnoEbRZVGjn6eXALqz9B7+oVklYqCV1TceeWNXRl/rL11Oe2e3
	 AWcpA3k+yheGDqwi300hM8JZJFHY830iEdC1jVOL4WssGAmiq8u+f1Bb/dKF0UBCguQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750689;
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
	bh=kO1msfHa0wA+wU8y97Yu2E27oF8EoO1cdorDrmOgneU=;
	b=Yy0+3YBadhg0+cputwkSi4KTylTSAH+2PHv83/Mm3NBUJ7+7Vwcs9QGe9JblayDf44Bb
	 xXQyD1CbWWJciQJNPHyzdQh1lIYezPK11lUdc460IVM22eM3/4YqdszKH5VggbnZh7maN
	 Uawz2mlH4PKdn7asd6mBQstRbGqtkO1g1YQCNSOqlIMCOm5X1J2Pd+umpmk0xM6YsCLD1
	 +hbVZ4cV2SBddcYgsa05LU1aU18heczPWGeb4PPnJOAEbX1DE4zbOFgMgqZJbuko0eE5m
	 N4MUxQEK6+zw9vy3uwiLwShSzNq2PrPG/MicX/sYACv6BLQLJh+IXZeChKaB6tKi+cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=k0C77Hgg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.74
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013074.outbound.protection.outlook.com [52.103.35.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD133606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 17:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD133606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=k0C77Hgg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jLcPriQKS6zK4mnNPFCNlta/Pbr5ZL9NxT0+Cm8mAEPaV7nsCmAIRypKsJikm4oEfSjPCCBcXtx0eMslOkRUW8ObeolUqI2awBuomxJ8NfY5cpBO2B5i/jf/Nk2Kh6uarMCsJbCOosJ9v6INVUIV0Z1qj/ZBXnFPnN2Cl3DSP9qkIHJcLvftgnPbZ4S0z8w9xXxhDuUIlk9QMZy041puIA8IoY1VpVq9jlsbGPeJ4FqdYXgdiOyvlJZhCcfaBdpK2J72wQsW4UznJcoljH4gcBGp87Er/nA7YQTkyPa6it7EIE2zxqMv1sjQ6GK7yYNM7SUOTszIqMJiLqAUJsORcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kO1msfHa0wA+wU8y97Yu2E27oF8EoO1cdorDrmOgneU=;
 b=kD5iwcINsPMjRtaHI1F2xTNTt3MWBua+/r+J+SNvaMCKOlwVBE2OjpPWFgi9okA8nNfcsfEA2dtiQp2dK9wzZU4Fkr5BvwMVV0bUhLgR2k9LILjqug0opJ/xFu4PNXqfyM3yW1ZSrUkCSAIpsE1qQT2o55YrBSZ+Dnm6gqHoIyNxiGhFsMLPMvzDvyHkeyq3SGY1r7/b+d+3Tkijyr5MCzaaeCxAKQxOg+DX4vlNdOApiMtHFbuUgQVizfyLyZ/FRGiFuEo+GIZp+zTpDZCJpkFF0v/qw6dewUobq+ErtGsrF9B7H0S7rJYlo7Ow55Mn8OC17SvLdHzfucKZEfXyXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kO1msfHa0wA+wU8y97Yu2E27oF8EoO1cdorDrmOgneU=;
 b=k0C77HggvGGgYFfCK/WNW4w7weoNTEyqjZKfmLodIxwcCfxA+8Mt02ikxryzSe8J9t6w3Cx66Uybf0MxG8wzl8ymhuotaOUB6+gwXfsUTfIto/Z2T1u9Fecz2Z+Q3wmj1zf9zp39z7pq7dECmqY4HJD3QHj97IKQ4adlpgFxH0ddpmcLjMw4WS7yC/C2zyU1G6401m7mYAGoTnr3CYY1q4Tb3y0OZdixWZPEe7Nz0T6ESzLO8HCNpQs0urACWRVldP7H41C8RH043TfEGtyhidcVccFbhkcVJpy2KPmZe9N0mxTbV1YhxvfgBnbsiNrR5Uhykdf0cd7NpfKqjhisJg==
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12) by DB9PR03MB8848.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 17:24:45 +0000
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a]) by GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:24:45 +0000
Message-ID:
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Date: Tue, 8 Dec 2026 18:24:38 +0100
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
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Content-Language: en-US
From: Slex <alex22_7@hotmail.com>
In-Reply-To: <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI3PEPF0000753E.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4da) To GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12)
X-Microsoft-Original-Message-ID:
 <15684e4f-384e-4b35-b2cc-275a76cb9cca@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: GVXPR03MB11525:EE_|DB9PR03MB8848:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8f0554c5-d4af-46d2-8767-5f2fe1e70150
request-id: 3594e70d-a885-4d86-e063-08df55502738
X-MS-Office365-Filtering-Correlation-Id: 3594e70d-a885-4d86-e063-08df55502738
X-MS-Exchange-SLBlob-MailProps:
	WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRwuT1oniRGJM2WV8p1RP5IfN4iOGUJgTGVbXzPgcJGbqTeGHHHYCGA/KYtv9o5KgcBMfgtd46l1SCFWVBdxDQgYz2SUO8T4qM2YvDJPMq3QWkJv9EwvxZBZR7GV1RFkQtIfypNrjbUlr3wczHZoRvxOc4gxWcXbXEQOqjaJcw+LhMp83CPK4GETl46uoCRYfEl+T31WcQFutL69acrNkuxqY9Cg6loNgEG/YlQWwCl0SfEb0imOPyYcolhLS86P9IrhoQR3px+9RA+Ic7UwjafujHr5yJ8fi/FfKYKh3ZAl1s/YCTYqZlSkXkxzWYSVw9VpuL/pchO//HIp/kzRi7zNQauZge78TYe6tOkwf/6moqk3WyiEe0qP2c9q/LNhNp+B5o3YszHP3Fhicl0KKwKbSlm+XCkpIkCwdPiyKZ0XOk2SAEfeAhaAqa30HFGuOuicNgw8OZ3tSFxB7VWpYfKY4Lgy5ZOzcrdMppATQGL9PMFl552ZiqFLq+1DnTG33k6XOq2kC+VrsiUNZYRmaYEaimtPV37IyQgWAyA/pErUQzx5e4TfzFQjD0ub7EXjdOZKX7rDcq+CZJQvL9r4uxxUEGlqQpeVsWqbgqU+eY6gVcFcPBBCn8lt/hL9RP9MiaYt/ZLh456Jb9XfjrHyu59F7zTzAj1H7te/wo8ftarKgqMJV8X56nGUypvVLRphODTdZY5QDWitJDSKTdAYvLWWUPimQR5cZDn9eWy9cUlqU=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|15080799012|19110799012|37011999003|25031999004|12121999013|24021099003|55001999006|5072599009|6090799003|23021999003|51005399006|25010399006|1474299035|40105399003|10035399007|440099028|3412199025|26104999009;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?UnlTMDg4UmlYYUd6T1YxRk51MVRaTUxNaXlVRDlrbFFkMnFTSlNUOU1XdERk?=
 =?utf-8?B?TUEvWXlMbnk1NXNwbFpPWkVtby85WEo5bUs2bmgyNXZkbzdZQ2ZyWTdTYmVq?=
 =?utf-8?B?RFR2UUpkYVlDaUVVSW94RDU2aTkvTW45alRpKzl3MXIvdzlSTTA5dmpyUThs?=
 =?utf-8?B?Q3pOTHljMTR6bTcwYWtqMXZzb2JxZDZPSjIzZzhpYUZ4RGNBRmFQR2RETlMx?=
 =?utf-8?B?U0NibVJlS2ZPYjR4MWxnU3d2NkxFZzZaQ0RseU9OZVFmOUx6SXBXY1dEUURW?=
 =?utf-8?B?aTRVZmxjcjJWdWJmcUNybk5BYjZVekxrQmdSNmV3N1RNUTFKbVJIV0d4U0xP?=
 =?utf-8?B?U2dBSFQ2SGc4cjNqTGJITDJGUFRxWWhjbVZPWjVvOVRMS3pIdkRhMVNHQ3hn?=
 =?utf-8?B?eUhCN2ZKVzNIMXpGMldLcm0wZTFITHdKTG9YZWd6VThTVUdESFdYWlRQM2ZC?=
 =?utf-8?B?YlMwRDNjS2VQcENTdVhUb2NmMzRncVRGTzF0clNZRWg4VGVMSmxxRnN0VlBB?=
 =?utf-8?B?RUovV1pWMEZrai9vTkNUUG81UFE4OW9sV2g5SHpOcVRncVVDRGV0NDRpOHgw?=
 =?utf-8?B?czQrdENIMDJGeUVEMEQvRVVhcVBacVB6M0Y3T2lUajBOV295c1ZqNjRrZzBM?=
 =?utf-8?B?eSt2K2l0aEhTcE1Lb0RXS1BQMUhSdDRIVk84TDZ1cVdEdXBrV05EU295N2RW?=
 =?utf-8?B?ZncwT2ovMmd4Tytza3pGQnQzWXVFL09CSCtFcUlHaytjdmgyRDhmM1hRSmhv?=
 =?utf-8?B?N2JDaG4xUWZOMkNPQklOV09UNXpKTmsxbzhDd1RKWDdhOFlGelBjaGhRNEIx?=
 =?utf-8?B?TW85aE9oVFAxS21QRFZrTE9sWU5Xdmp4TCtscEl0Y1pPalRkL0M5alhFeHdF?=
 =?utf-8?B?dGR3ekFLSkliWnNMOExFZXR6VkZVRjdSMkx0V2ZGa1Y2RUUyRmJmV3g2VGNz?=
 =?utf-8?B?VVJpZVpRKzRzS3FYQ0lmZFJIRTRLZUxGNkhDZWZGYkN4TkpvKzZGa1lxZjNn?=
 =?utf-8?B?Yis2dEJkc0ZuZlJrKzU5b216VEw5dXRNdmsrMTRzQkV4b3MxelZNQUgweDBD?=
 =?utf-8?B?VlpiUktEZ2xHTG5Kc0RCcFBPK3g2MlI0c3lTR25GeUtHeVpEbnlRazc3NmFV?=
 =?utf-8?B?d3Z2RitSMVdTRTR2dnNnZ29mM2FYc3ZCZ002UEVxWHFzQS85TFRVbUcyb3di?=
 =?utf-8?B?dFhKemI0VGFjRk5FR0t5OW5xK0E0RENJN2pKOG8wNUt4UWFDVGQxdllNUlZD?=
 =?utf-8?B?dGZYY1FrSnc0U2prL0JtcmlZa1ZRWnBtbWRVQmw2SC9TSTMvVWM3YzdBSzB1?=
 =?utf-8?B?d1pBMG1kRmRmSVp4ZE96dUFkN2t6UC9wUnYzbHplbXBnekNUUWltc0Z1bExn?=
 =?utf-8?B?S0xoSFRjQk4rYmx0d0pRNHR4TmQrVThGQTVWTkRTWjJWbFlDcWFnMFJjNkpt?=
 =?utf-8?B?Y284Rlc5a2ZuQWVHYlJGOVorbWF5c3E2YjNMS1pMWVhLd29idUR3SjNBQnZY?=
 =?utf-8?Q?As62AM=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YU8wbmE4UWlnbStXaGxQOXJZV20wMDVUNFRQRVVuRmlDa21rNExQd1Vnc0Q0?=
 =?utf-8?B?TWI3K1dMYi9HS1BqN1FzN2FrR2tndjZNb0lXMlorVXA0WEFSVUEwWHNoaXNq?=
 =?utf-8?B?REFyeXlLWHJIVFlZODVDSnFqZE4wZGk2TjdiL21yU3V1OU50YXpjYVBJd3lT?=
 =?utf-8?B?SE5zRzdYQXovcUtEZ1NlaTB1WFloT2w3RjBaV25pdTZOMXI3bGJqSUY4Q2Nr?=
 =?utf-8?B?YnZqaDZzU0xlZTc4aWZQUDFCbW91V2ZNZlg1SkVBeGhQYmFrR01JSVo1c3hy?=
 =?utf-8?B?UFFXY0c2MVhwU2pFMHF5ZnZGRk9rOE50WFN4S3hUSWhVVUxTbFhSWCtDS3dI?=
 =?utf-8?B?OC9sNHZNWjkzcExERWwrSTZzMTBBb2JkWTRvTmsrYk5hd3NrL1VHelpBOHJi?=
 =?utf-8?B?WllRRDV5MkdoMHBVTzZQMHNyM1hkYytXMlZCQzNSSnpYMWFPWDRGK3RTbHRU?=
 =?utf-8?B?bzJGOTVVUUlaM2MraG15dDVsZDVaTkFMUGJNNytiL1pnYWRxYm16cjZxQXRL?=
 =?utf-8?B?STUrS2E3b2VoVnJHbmw0UmUyUmp1aFhoMTQ2MmM4dTN3RnU2VkYreElyTDZr?=
 =?utf-8?B?d2Y2KzE1NDB5djVrOWdXRnFMeVRFTjBZNURsaGVmWm91d3hGbUhQRzBnSXM2?=
 =?utf-8?B?a04rbEhzMUdBU1JUM1JGRDdaMHRYY2hEeVFGcHpGVFhVWnlscWxlUXdEaXNu?=
 =?utf-8?B?TXorWEovQWxDa2JzaGlYd2hCNG1ObG1QdFFKL3pSbHB4MHd1bXoyaFVsLzZx?=
 =?utf-8?B?WlhIY1JhNUd2ejVZeGVYdXlpeWgxdUVVTmhjWVY1Um5SdU0yK1Q1WWtML0xN?=
 =?utf-8?B?eWxJNStRVExlU0pITXhOdHZUZjh0d2I4VEpET1FGQ1NhWHpBb0JpTnl6Ympm?=
 =?utf-8?B?dmdMcTFXOHVlVG1TK29kbkRBNXk1UnpSZC9VTDNtUkphT0YwOFcrMXg2NTJB?=
 =?utf-8?B?V2tkVjhqK2tXd1lrYXNZRVJYMHl3dXBDNXcyZjhmZmpES0RrYXAzdDFMd0JZ?=
 =?utf-8?B?TENlRmc3R2d4NUNTOUtla0d1Zmg0U1E1WVdhVEVoem1kZ1pGMU8yMHF5aXEz?=
 =?utf-8?B?MFhQUkhyRVFyWUpMb0ZFampOZGVVYm9sbnBvcWt2QjZmOHVTWURSRG5yWW5F?=
 =?utf-8?B?YkxOSnBheFVEY2hhaHBhZ2NkenF0NExiUm9NYVRnc3VUMnE2MUE2YkQ1ZWpI?=
 =?utf-8?B?Y0NiR2RyWDEzTzhRNm1iUjF6T1A0UlFRcmg1bjZuUWRhbXFrWXh3d0xCbDZr?=
 =?utf-8?B?b1pRQk1qZ29xSkRBeDlZeDN5WFpLemdZWUpQNGRVaVh5VTFSdnVmSFFTekU3?=
 =?utf-8?B?MXkyWUlsNGc3TndpcG9vTGpKZ3lWRnh4WnhwcU1zUDliQ2dZeVpQZWptVjVT?=
 =?utf-8?B?WHNPNUF2enNqREpTV2lJMFRRakp5NytjdmIveHBRN2dxMklhTmZyazJvakdk?=
 =?utf-8?B?UzNEaWxTWDNxUit5K0g1UEJQSzJXR0swTVFWNXVjZjNSVXpnb3k1dzdBY0U3?=
 =?utf-8?B?NE0ybGpHaVdzWkVETkIrRXVGdUJiT3pCNlVNZmxSRlhwZUdHNXNOQmo3VFpp?=
 =?utf-8?B?bFF1ZXJvcE1oYmt4UDNyYnZyR1NYcWtnazJBOGJiYy8xMHZEY2hqalVwWFBw?=
 =?utf-8?B?ZWVuNnRNUnZCU0k2dVFiQmgreTUzQTVFVjVqNFpERTFMQzJLS2Yxb09ZQlY0?=
 =?utf-8?B?REJCcHZOMENrcUpKZTZCSkFmbHRUbnZ4cHVldTlkanVmem9tc1N2OU43bWJi?=
 =?utf-8?B?N1hKY2FwaVpQRDRZK1BHQUVJMGwyZXpWbGhrMDZvNlI2d3FrRmhCeXZJT1JG?=
 =?utf-8?B?VmN1NEJlNUdpTzQwY0xyQ2w4REpWUnkxWStRa0w2azBWS2xoQldSVlpRWVhI?=
 =?utf-8?Q?z9ea7Dpkwmk2i?=
X-OriginatorOrg: sct-15-20-9412-6-msonline-outlook-24844.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 3594e70d-a885-4d86-e063-08df55502738
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11525.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:24:45.7172
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB8848

On Tue, 8 Dec 2026 22:04:20 +0530, Sourav Nayak wrote:
 > Please do, i may revise it if required. Also judging from statement do
 > you mean it stays in user set platform profile even after reboot or
 > gets stuck after unplug then a replug of charger and reboot in
 > low-power? Do elaborate a bit, also do check if any other software
 > like tlp are being used.

I mean the module's load alone, with no charger event and no reboot:
with the stock module in "performance" (0x95 = 0x01), rmmod hp_wmi,
insmod the patched one, and two seconds later platform_profile reads
"low-power" and 0x95 is 0x03. The same from "balanced" (0x00). It
happens on every load of the patched module, so at boot too.

TLP 1.11 is installed, and nothing else of the kind (no
power-profiles-daemon). It runs at boot and on a power source change,
and keeps "balanced" on AC here; nothing ran between the insmod and the
read. At boot, though, TLP sets its profile after hp_wmi has loaded,
so after a reboot one sees TLP's choice and not the module's write.
That may be why it looks right on your 8A3D, if something sets the
profile there too.

Resume, with the patched module and TLP disabled for the test
(TLP_ENABLE=0), on AC:

- "performance", 0x95 = 0x01 before suspend; after resume
platform_profile still reads "performance", but 0x95 is 0x00;

- "balanced", 0x00 before and after.

So the EC comes back from suspend at its default, and nothing puts the
profile back: hp_wmi_resume_handler() refreshes the switches and rfkill
only. I tried it with the patched module only, but the resume handler
is the same in the stock one. With TLP enabled, its resume hook
re-applies its own settings.

I will gladly test the next version of the fan patches.

Thanks

-- 
Alessandro Sangiuliano (Slex)
Uros, a microkernel OS: https://github.com/AlessandroSangiuliano/Uros

