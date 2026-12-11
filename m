Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797023164;
	b=RjROzVl0fBMiQ8hnUxw1NiSLlBfbeRw2rL7a+m/VtzmxB4qWhR4oZC7stqBIwC05rvz8
	 8AFrmQKB9E+lfgrrIaGAy0WtbId/t7ohyMhJE3XtWoJjkd+B4ZHX1606nI2S67Fez3pM2
	 MrW1Dm0KeIkGQtotiIGk7oqLmqOVjlZpUrp4N5XLf9vobyC6cC7mRdE/VVjHzfYqgaaLj
	 w4RHgU0/WpjTfMk/NBSTDm9eiNpcB5WMCC8UzKCkJbuSO23uVrTKMTeu9p+inu8S3PQ+2
	 baJPkS9rsgT0x7ipq6KCLOrsSIv+x49ltQm+s79KVcUJUo3TTq4aeodOyjVVFeFRwaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023164;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:To:Cc:References:Subject:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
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
	bh=1GzIuYE++9jFtagkK8zFgEkCmMo3wZ1jJIx0yCebDCU=;
	b=fK76U4yucSxTLl68PjERfnwM9gEaXz9/L9i+eYwnRT3VyM4ihCTa2/EgRtBXlvXjLZun
	 UttGbwIv64Loptlu/Y4HuHSnw95MKHuZQBBlsrKgk3wB0xdc0H/ZyOhFMDPar0fELr6V0
	 rhHE+9yRkmnZ3fGhGpjxcjmy0jpXVDaHsEaO4QILEhhtqIxfoGH36AEcUhlWxT+WXVskx
	 +BTFeLArrAJfpzs2IAtE4p1/fh63UbDkZHUFdlCGA+YJ8O4AlwXjy8fTWD1OODLnDyn5z
	 RPDdQpsOP93kun1lNcHJX6f2v5u+FFn3J1B6FOFtRrD6v7reA9L4On/0cxfop0iqSgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Kay1xxPS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.19
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010019.outbound.protection.outlook.com [52.103.32.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B14606A334
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 21:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B14606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Kay1xxPS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kfqIzQ1T8dBbwe/pKM6guW5xFBQ3s2VgpNcmho9/AXwXMcyk9FK3jiP+xN9CwLQbjwnqiahKahjEsVJxrAUfqND0LLax4plGWmlqgBrn/75V+yPcGrjPX6dK20DJOd1yVRyeePdeHps5ZguhyVjsSbjspV3qPqW+gOTN6AX0Rbb7vvF2m48b9yuHFcYjWOyNwoT0/eo578crP05Q+iBdeQcerv5HHL11kUzhixgUchkOhw0iUEg+ymwrrbfOTO9k2LH31xuq7MoMP4pIaZG/EnqdUUPLloab2tXBaTnv2EzlN0KC88y3eGW+0CVxSAr/2QJZjhHJcKbGT1IyFeIVkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1GzIuYE++9jFtagkK8zFgEkCmMo3wZ1jJIx0yCebDCU=;
 b=i4JqXtF2j3uD55PYkRUXoj49HcgTShbj4e3gp1I8ju4h0KQsTGaHANXUbq7fRP3dwcl3z15bCI1DLwU1NCDttSZD2OvN9xPorFPKzmAyF2UT4FG3b3kekw8fGtbJ4VUX/FyoHAdSW0jjdWe8unJaKuUWPB/ztzpyU60XeW1tgtUUSyVzE5Ljb5qQmjbdhDH0mjcNPzmOyUKpi/IRVYVPeorWCixjuk13He63puQhkxgRu+v3H86J0YH3Ml9hSLYxStcPc6tZZG1CV6+CA13OJkj66mmb5GTdGsCAUGFqNaCtr2sh5WyJdv8tVF+iwp5QOGb2LALlYziIceeJowuR3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1GzIuYE++9jFtagkK8zFgEkCmMo3wZ1jJIx0yCebDCU=;
 b=Kay1xxPSDGwOYCz0/aw2LEKx4Cu+LY88nnx1aIKAmnWZilI/EzwTAbKgTrB3g/6ZdQuzYatiejAKxEqsv3DUPyB+gImYkmbSIHH1diBjCZoKbLz9m1HbzDrSdv2ZXqm3zcS1EeONLXIqnX+VuPBss+v/GAV0O52vXBrbNfGSfXXTqcrxxjvEu1h9Yw7tOg+KMtEU1oCNn+4CZxcEWkFV/lGtLD3aUFEKdzhcWCPvydwYK6Qc5DMORLCGaJ6Fng8mQdZ0GSqJoZnoRjVJCfJbc4Wfw8KztcUrEV/YLAx09UjmJIbsqhNJaFaCJPCORw6tBF970M+ltppZ8EO1hzy/kw==
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12) by PAXPR03MB7871.eurprd03.prod.outlook.com with HTTP
 via P2P; Fri, 11 Dec 2026 21:06:01 +0000
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a]) by GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 21:06:01 +0000
Message-ID:
 <GVXPR03MB115251E4CB8E1B1F8C8107523B7532@GVXPR03MB11525.eurprd03.prod.outlook.com>
Date: Fri, 11 Dec 2026 22:05:56 +0100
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
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
 <179684187819.274562.15066015654900694447@gmail.com>
 <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Content-Language: en-US
From: Slex <alex22_7@hotmail.com>
In-Reply-To: <179692244288.181370.13255376090306206345@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI3PEPF00007548.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4d4) To GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12)
X-Microsoft-Original-Message-ID:
 <2ad3b482-f944-4b12-8396-80815bbe9cf2@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: GVXPR03MB11525:EE_|PAXPR03MB7871:EE_
X-MS-PublicTrafficType: Email
client-request-id: 25955c4c-bbb3-4bc2-87b5-5cf4a2567789
request-id: 709a163f-7c7a-4d47-3f5e-08df57ca8f15
X-MS-Office365-Filtering-Correlation-Id: 709a163f-7c7a-4d47-3f5e-08df57ca8f15
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|25010399006|51005399006|8060799015|24021099003|55001999006|15080799012|6090799003|5072599009|23021999003|25031999004|37011999003|1474299035|12121999013|40105399003|10035399007|440099028|3412199025|26104999009;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?aVA1WngyWWtHQU94VHRlOGlVakFiQzc2WmhpbysyQksvempzL3E3aG8xYkN5?=
 =?utf-8?B?NWhweEdFOGc2M0E4YUJ2NGZpWmN1alBtM0pQOEhFcTYzK1NyY0hETm4rdzVW?=
 =?utf-8?B?aU4wN1F2L0N1RGxkeDlteEdkMVQxekRsN3ZoQnpzaHFoVGg4MWJTNTMrdUNX?=
 =?utf-8?B?d2cwTVlsejRXTGlUcjhlc3pqUVlhZTRXZjNLTTRXNXN3TWk1OHgzOWNYMkc2?=
 =?utf-8?B?ZW1zU205Z0dsbUJQaVRMaGs4TytwUUVEME9kdmJEVGZXRWVZODNQZllCN0N4?=
 =?utf-8?B?NENqSDV4RENjTzNrNUV3QTYyZ2grYWFMRDZvQ1ArL1ZTNW1LK3BpRzhGaUUw?=
 =?utf-8?B?SmtIeUtsMHNDQ29kdnIyRThDV2xSTWZvcENySUJORHZqQnd6UDVlY1lmdnpv?=
 =?utf-8?B?MHoxampIN1NNQk93NURwcmhkWHc2cGkyQ0dTMnRmZHljZlk0cUZWcmFXa1RG?=
 =?utf-8?B?NkVKem1ObXljOXY5QWwweHdBbEdGWTYwaWNnYjg4UjU1aUlmV1plc2J4aDVM?=
 =?utf-8?B?TU1mUERnbU1CdXFuN1VFZ1Roa09vQllUWmdZQjVOaUcxSk15Mk1xaEFYYmVB?=
 =?utf-8?B?eWgrT1pYdnRURnlTYm1UL3RRWEZScUVIT1F3Qlp2OUFCQm1ZVmVzRThmaHR6?=
 =?utf-8?B?Z3BENDZjNkNFZi9uanpGU2JxVU0rbkFXWnZKRDJ3NnpFWFBTY2NYdUVPQnBo?=
 =?utf-8?B?SnJFWEZMbkVUQ1RpN05CdUJka05GN3JTUHpPdURhalNDWGNYTm9ra0pSM29u?=
 =?utf-8?B?eFdBNVdFUFd4OXN4VEU1bWJOMVhxTHhqeE9HZjFycDByOS9kcEpSQkk0VlJm?=
 =?utf-8?B?WGp3RkdLc29lRHZINzU0NFJ0ZnIxNno2Rk52MXBydzZUSG1MeXNyQi8zVnMr?=
 =?utf-8?B?YUp5angxcUludVVyYXhpZTV3aHh3eVpHdGRydlplbTZvTlVpOU45R21pdEM3?=
 =?utf-8?B?Zm1NSUIxbVpJMWNZR0hrRWw3d3dCK1N1emR5RWVJcGJNR0N2R240UCsrZVJl?=
 =?utf-8?B?Um1sdmdKNjZKQkRROCtmVS82Uyt2dk1OOWNsRnlXbzBCZkgrV09ZK2RBcEFu?=
 =?utf-8?B?NTZPak16bzJ2RUFHWHpaMWRiUSt4S1JmN0cxOXg0TWtmdDNCM3Brd24rVFdO?=
 =?utf-8?B?Z0NHNHY4RlFWVEI1RC9WZ3JUUStXb2dQL3IxM1BRWlJnRkFVM1liZFBBbnho?=
 =?utf-8?B?RjlMdFNIejlEUW1PNE9aaFNPY0ZBTXJxZzZWYTlZRFp6WnVrQ1NjSmxacUZC?=
 =?utf-8?B?L3FySXU4RnhjQkdwcDVwYUFjUGZJTlV0VEVXVHlKanJDczVzbU1nRkpiT01z?=
 =?utf-8?B?cTR6aERjUU9IMlJiYkN5ZHdTZTFYdjlHWS9rUlhDRk1vR2E1ZVY1VXg3SEZ6?=
 =?utf-8?B?SkNBd0R6WGZaR2ZPVzNrQnk5WVc1Sks2Wk5sdHhGeEhCaHZLdGhaWUxXUkhz?=
 =?utf-8?B?bzlvbmdLcWlQejdtREd3UllJV3F3RTBmc0dxclg3ckxDZ0tZSHlOUXgvMklL?=
 =?utf-8?Q?f4CqCU=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WkhjWjhHejFnU3dYdCsrV1ZTRWNxOFhZOU1qZUtHNXF6amIxdFFGTjRkeWdS?=
 =?utf-8?B?MFNQUXNZRDk0VG00WHExbmVtZFVhYXAwT1FVc0lyTWJ6ZUozenIySS85MkFt?=
 =?utf-8?B?bVZjTG1yZEU1TWZnNm1mVlhSWVZ5NVJtbTVmSnllYjBacVZ5TnBuK1dJN1FR?=
 =?utf-8?B?TVJaVG5La0FPSWI5Qi9tUmh4NkNlbmNIMmNQWVRReC9BbmVwcnpWUGNKdC9t?=
 =?utf-8?B?dWtMNUhoMTBXeTV6TjBCUHgzREMzenJ0T29TZHpDWVpQdjlMVFI4ZmIwZEFH?=
 =?utf-8?B?dXZFbzczaWxIUWF2L0hRT1E0eCtlWG1XbzNMKzAvL0dOYmphRW9tbStMNXlI?=
 =?utf-8?B?YzkxR0pNaUt1RVpGSGFNS2tJOUpsK3E2cS9IWE5vNitYSnpNVVVTcG1kNll6?=
 =?utf-8?B?Qy9aWUI5ZStmZ1BjWit4SUZ0K1pOdytOcGwrZEFtWFJkT1ExQ0tsYnB3Zito?=
 =?utf-8?B?OWg3VlIzTmRmMmJQYklOaG1jSko4SlUxd3p6anZIWGQ0UElPSmJ1eVZyZXl5?=
 =?utf-8?B?YzlVeFFYSVJac3pxR3Aza0R6SmdzRXloaU1tQ01aZGNwSGQvVEVNT2hHRnh4?=
 =?utf-8?B?c1A1N3IvS3RXbTEwZ1d6MzZ2c0lsNWhIQzdvZCtkb3Nwejk3eGhiZzczZXdv?=
 =?utf-8?B?ZS9SY2tkZWJkMXBHVlpCZGsyUGsxRk5XUWdGeTVLak5wOVdwbXBKRkdhNzZT?=
 =?utf-8?B?QnF6SWNwaXRiTTJDUE1RTTJDQjJJelBlcEtYLy9qNzJ5V3NzZXZxdHJCWU4y?=
 =?utf-8?B?MlV3cnpsUTNpVjMyNjdSdVhFN0xRZ2QyU01sOXBldWtaNWhYZ3dNYnd6dmZ1?=
 =?utf-8?B?L2k2TkkrNDdCQ2hGRlNnRDM2a3ZnUklTRHorRzJBWHhxNXFmamtGNHBtUFNq?=
 =?utf-8?B?UTk0TWlQZUxlZDhjR2pMN0toWDdZVjIvcVQ4MzFDT0FiVnozSmlqL1JLMFh5?=
 =?utf-8?B?YUtURnVpVUZ5ZWZNR0lhZlNHZVN2RzhVc01rSTNRaFhlcGJXTk5GWmxsN3RL?=
 =?utf-8?B?MGFsRmRnTTVMR1I2M3lIL3d5aGZMUjEzajF3ZGN5ODZGTmxtRUdCN2NMTVVs?=
 =?utf-8?B?ZTFjYUJVUFVGU0ZxL3A1SWxMV0xnOWt5emxUZENkNGhUanJvVzZ6S1hMSVVE?=
 =?utf-8?B?aUprUDk3RkFqZDdRUUo2SXc0b0lCcGpsdVhTdUVBK05rZ3M1eVA5RldZZWpt?=
 =?utf-8?B?QXYrNFlodGRMUVlTU2tHNWc5YW9BZFFEWjNkbzJONmxEY2s4TDBsa2VjQlpt?=
 =?utf-8?B?UVJXQ3hiV0tRcUFsbUlzMndZQUpxWThCbHFMZTBBa0dWNy9SWWZkVHVCZVVO?=
 =?utf-8?B?akVlTENkRUdMT0RuNHc2eElaTE1Cd3ZIU2RsckFUelZtT0U1b08yZFVDY3ZM?=
 =?utf-8?B?UUgrckZmZWx1N0VITHdRZHJ4Z2FmbjhTMzU3QzB6ejNrRE5RWG9ldHhmS2Fy?=
 =?utf-8?B?UVQxckkwZGZJcm93R0hhVUp2dE94RjU0ZmZiUUYrWFFuZTgzUXBhQ2U2cml3?=
 =?utf-8?B?dGh6ZVQxV0Q5b280L2UzM2svUzNYNWtMcm1EYXJnc1AvbCtBR1hiQWxUOWpl?=
 =?utf-8?B?OHY2M29PL2F6b3NjSzhKZmVCNlVGTW1pMEc2U0M5QkVxNHN3S0diRmh5UGR1?=
 =?utf-8?B?a0o4S2l6SHoyLyt5VHMrK28xUmQzUHlwZWwxb1d2VUVXM1ZiMkIyOGJsS3c2?=
 =?utf-8?B?Q3RNZkcraDZhMHl4Yi9xdlN4Y2VwM0I5T3BpdlgxdVI3c1N3RDA0ekR3UEFK?=
 =?utf-8?B?OVIxOUJQK0xuRTFMR1hwVWNGVkt5NkkrWHN0dnFMZC9oT1hmMzVuN255S1JO?=
 =?utf-8?B?WVpUNVlXMkU3MmpQS0hRUVNzei9CU0lKcEZCWjNMdHpITElXbm02S1ZoN0RX?=
 =?utf-8?Q?gjP5sEdWAHafO?=
X-OriginatorOrg: sct-15-20-9412-6-msonline-outlook-24844.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 709a163f-7c7a-4d47-3f5e-08df57ca8f15
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11525.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:06:01.0632
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR03MB7871

On Thu, 10 Dec 2026 17:07:22 -0000, Radhey Kalra wrote:
 > Slex's battery testing will still be the real check for AC/battery
 > behavior.

Sorry for the late answer: I was really busy with Uros, the operating
system I am working on.

I tested both resume fixes on my Victus 15-fb0xxx (8A3D), on
7.3.4-3-MANJARO: Sourav's, in hp_wmi_resume_handler(), and Radhey's
hp_wmi_thermal_profile_restore(), each built over the same stack as
before (v4 1/2, v4 2/2, the power-limit patch of 25/10 and the init
reorder). TLP was off during the test and power-profiles-daemon does
not run here. For each profile I set it, suspended to s2idle with
systemctl suspend, read platform_profile and EC 0x95 after wake, then
unloaded and reloaded the module and read both again. All of it on AC
and then on battery.

Both fixes, on AC and on battery, the same three rows:

Before suspend After resume After reload
performance (0x01) performance (0x01) performance (0x01)
balanced (0x00) balanced (0x00) balanced (0x00)
low-power (0x03) low-power (0x03) low-power (0x03)

After the resume in performance on battery, 12 threads under load ran
at about 2.8 GHz with each fix, and the kernel printed no "Failed to
actualize power limits". Every reload logged "Registered as platform
profile handler", and no "Failed to restore platform profile" was
printed in the whole run.

As a control, the same stack without a resume fix, on AC and on
battery: after the resume in performance, platform_profile still read
performance and 0x95 read 0x00, and the reload left no platform_profile
and 0x95 at 0x03, as on 9 Dec.

For whichever of the two goes into v5:

Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>

Thanks

-- 
Alessandro Sangiuliano (Slex)
Uros, a microkernel OS: https://github.com/AlessandroSangiuliano/Uros

