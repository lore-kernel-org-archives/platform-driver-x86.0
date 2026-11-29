Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795971166;
	b=SlUlRaIo1kSRRRMQzueiibKODnoVRhWGWb01pTBUNMMwQFtkQvkYvgH52BCFrwaWsuYa
	 go5onTf/G1sNS7sVb17V8wiFtoGHZxp6l0qohXv4OxaM95gtaIw31X8FG6XOWQZLyCeQy
	 R6NbrRkvIbm5/mUWEOpOTYhkVUit9rhyBEt41lGtJefcewvx1/JedDhbsekt0b+KAQobJ
	 NlVni/5ZsLkOKo+wAgLlZFMVxKA6bUuy/OjujLAuoaYYU2TSFwK5lOvC2DLT0M/cP4W+g
	 flKDx8BVkyTB13fkkJfqz7vS04/jpgVs48irBVZ3wQ8OyL2OBBj8tvvDJkMde4ZSg7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971166;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:To:Cc:Subject:Content-Language:From:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=W0dUaO9iywOhw/su/zaCeHUqB4ReURTtbWfFs9o0YS4=;
	b=rfSdAOdANsWLITjBzaA7aW2qVyFmSfDRA0q+6MHiYdPBU38FTE3prfBBSOO/yyW9CWZv
	 ogM99ZtkfYTgKBikqL6qX3BM+Q2IDNh6TJ9a+Wc/zfx96XzuoKVNXFVPZYQ3ZZHCsBnq3
	 KFlb+tMZNbEmn+QdjPsq5QyybU9pViV9hZGemSNYp74/x8VQvMdTGVF2VWsuZlpfHM4jI
	 SB2nvJN25nNHrqth/WdDD5YVHyroKWJqN9q818n1Vrb2b8jKuy0l5jRgIRa1+RlAU7yKj
	 Fa5jiCjVIeTT1Woeb9F3rlJjbiMx3yTs3N03HLrUIKzMZRD/lskN/88hqw5cGYttCNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="g5I/umSw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.87
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013087.outbound.protection.outlook.com [52.103.35.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242FF606A31C
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 16:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242FF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=g5I/umSw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u/QdYdFhrmBn8XrO41DwON1mYIKQoaH/tR2vdhMoLhSbQQObm/KXFGmZ73YO40Q0wviK3AVfeXe2yRjCV2n689zUdr6bzB2tba04XGt3utNNozX4M1unEF+3sdUNMqn59QtL9KawTOxdklyo1oHFsRW+gXE7Mk6w5CPQTT4QqdVLaw6ZLDVE2zPPu9rLCZgdW77IDJATdPcK9O8NK2ewZkpAjMShuHDoikmch6mV+V7aO3Hwb1dqikcfcF3qEqC80xNNul1WY8zvVu68BGfHEPm24AJUzEnUU1SZEQsG+6KZYGm+xQrEndz+uXkkeaqUwebzY+9qsmclp2L+O42iQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W0dUaO9iywOhw/su/zaCeHUqB4ReURTtbWfFs9o0YS4=;
 b=wbL38NT9C/vOKIk+Nc1ZhPt5Bme1U05yc3v9Kbflqf8BVmDzEF0ET9CGPRiP1e9mpU0WFsqcvgvcr5KRnUob7hFHIKyxptrUXNnzcHdnQfKAEEIfDmegn/fvNpXE7ALxas+tDP8EK/MbGUq0uZ+Jg9Xcfjz3b1L7/7ejRSZ5+OMwCnKkFnwbxJ4wh2jD75JFzntJPCGzViU/cRAhZbPrESCVUZC0+tpQ4JVjfZBsAEXpJyl+esaA4dyOSRCQv41MwxmU3W9G48eEeN2b1MjLAvk1sUMwA4XRB1fPYzU10sfkfJg45vC5Ya/jw3FXz9c7dLjNbXJYGpryQtWcaw5d9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W0dUaO9iywOhw/su/zaCeHUqB4ReURTtbWfFs9o0YS4=;
 b=g5I/umSw0X+Vuy3/zSgnX41fxcHLZCdHz/wSv70Cdoh2NT1xlrKmH85f7u6iYbG4pNkUJxJtogRjuyNyyH8S/a+w2Rw6SZV+Ek4crmgWn4p3/LIo7oSJM6azKRQquiCFGIMfR1m92OSEGfwSm4tIn1B8SeUX7Pw+AbUknwjPdHcS5ucmgBRB5ldVU5zL3rnQZWCjRaB9cUrdMPoy7eXmHirkmtPTfJ4ptRBr3VWsij1fBw/qHllEnTOlTwOpj393s2O1SYh5Pe9oFN4d149gyAGt332LzZPrJmlXegGvKUNsPnFtoROZnlV+r8jXvdFMbaI89oN/KAYVcvWKDzlUvQ==
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12) by GVXPR03MB498908.eurprd03.prod.outlook.com
 (2603:10a6:150:3a2::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 16:52:43 +0000
Received: from GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a]) by GVXPR03MB11525.eurprd03.prod.outlook.com
 ([fe80::2e6b:dfa3:8fe3:571a%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:52:43 +0000
Message-ID:
 <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
Date: Sun, 29 Nov 2026 17:52:41 +0100
User-Agent: Mozilla Thunderbird
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
Subject: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck at
 400 MHz on battery since 7.3
Content-Language: en-US
From: Slex <alex22_7@hotmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI1P293CA0003.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:2::19) To GVXPR03MB11525.eurprd03.prod.outlook.com
 (2603:10a6:150:2c7::12)
X-Microsoft-Original-Message-ID:
 <96b531b8-61d3-42a5-b666-5ec6fb39c820@hotmail.com>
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GVXPR03MB11525:EE_|GVXPR03MB498908:EE_
X-MS-Office365-Filtering-Correlation-Id: de1136ec-2ddb-4735-f6fd-08df4e392f9c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|13031999006|8060799015|1474299035|37011999003|23021999003|6090799003|25031999004|5072599009|24071999003|15080799012|24021099003|55001999006|39105399006|4140399003|25010399006|20031999006|19110799012|26104999009|4302099013|3412199025|440099028|1602099012|10035399007|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RWVKcHJVeUllb3hQRk9pN2FDZ05xa0ZRaWFmOFM2YnpUQmp0ODdQUU5acmlQ?=
 =?utf-8?B?SWFMK1RIYWc3NmM1MzV1TmVobFA1WEVuMUU0OWZVc1JmSjF2dGVLekl0VjFW?=
 =?utf-8?B?Qis1OHU5b1RUQW1DRVhLbnNkVzh1dmY4UE55RXBEQ3EwM0lNMGpkRHJsby9H?=
 =?utf-8?B?MUt2RU9PZGdJeVpQNm9TdlJGdWp2TFVuZGpnbVJONGtzU0YzdC9yQ1I5YXJB?=
 =?utf-8?B?YTdrWUd0c1Nkb3I5QjJEU2c5bGpKT0Z1VWJPR1NBdHFsMzY3QXVtUkx4Qm9j?=
 =?utf-8?B?ay9GVzZ6OEFwb1l3RUZOM2owUVZRcTFKZ0NCcmRYelJNdjd6Z0JOanphL0p4?=
 =?utf-8?B?Q09LNE9UZXBvd0Y5eS9TYnpGQTNwc2J5eGFnOTFKdURpR0ZpczFaL3VWd25I?=
 =?utf-8?B?eFVTUURIS1djVVg1cFIvcDBtbTYrZ3djazl0U0sydEJ4d2Z5dEZVQkNlQlY0?=
 =?utf-8?B?c2ZoNkdRS3ZrUGNKZVFXRVU5MG1DMFF3UDNEOUs1VDIrZFE0YVg0aXAwQlNq?=
 =?utf-8?B?OHpDTXN2dnArQmhaTEpLYlhVdE56cWFmdTU1Q3JUQ0t4TnpnN2VNRTVkOW5w?=
 =?utf-8?B?Q1FnZmZEQnQwZDQyZkpEaUsrc3VNTndvNld1YTR1OWRjZHdEYkp0ekhRZEVJ?=
 =?utf-8?B?V2dpd3dmY01JaGtUSU11bGFhaEtRcFZ5eXpWdld6TnJyc29hZUU1TkFzR1Bx?=
 =?utf-8?B?TkxrYmZ3SGtNQWZHVnY2cnh3U0Fkb0hmTk5TTVkza1l1M29HNlR2dUVYQTBP?=
 =?utf-8?B?alFYZlJZVEZsaE9BNTdoOXZSVExycUhvQzk2Rkd5L1pGWEFCRXlKanM0eU9T?=
 =?utf-8?B?Ymx5eFIzRHVHR1h4cWhWRDVBb1R0V0RTTjlYbWplaWJrNFBwWG9SbUFwNy9m?=
 =?utf-8?B?WENsS2FzR1NWUTVMdGpLaDlUd1FBbVdKR3MrZUJCS011RzJGWnJSL21ldzFp?=
 =?utf-8?B?VzhuK2JhbUk5eVVBK1VUV3ZHdThzandNSFpZMnI3eks1Z3ZHVFF3c3MvUEVZ?=
 =?utf-8?B?TWYwSmh2czVwaERUcTBCR2lmaXU0MU1HbVdXaDNKM3lHT3JpYUs1SkU1anJw?=
 =?utf-8?B?ajk2MURkcDFuMEV4RGlpYnFsVjR4ZFljTzJYbjlkbnEvY3lJMjQ4Z0xOMjF4?=
 =?utf-8?B?RHZWa2lQRjRtMWF4RHMvNlVpVUMwRVRPTkpjamNLVWFnUWlzd3JZWGg3QUFI?=
 =?utf-8?B?UXU1WGEzM015M3FlSFdqRGJUZE0reHB0b0xCVEFIeUpZMWI1NFNwaUUvaWV0?=
 =?utf-8?B?cXRNdkpGaTlXZzNTRkJ5c3VKWjA3SmxCa0VRNjlXVEUyZTlIclphVFg1U0tI?=
 =?utf-8?B?VUhMemRReG5LMVk5RXhsZyt4em9xMjlOVnVjV0d1TFZQVjU2eVo0M2lVQUg1?=
 =?utf-8?B?anA1TWlFeFRndHRyMWJMNWM5L3NpUVRBdU5kNGRqcXJMZXhCQmFaQkMxdVo3?=
 =?utf-8?B?a1FVOFkyYjZKdDZuYytkQ0Q0dmZBZWRTd0o3OTkyTHUzS3hza0kyd1ZqYVo1?=
 =?utf-8?B?bFRDNnNhcytwTGFvY3lDSHlTZ0Q3cnFOa2E0Y2M2dngwc3FCNXhOcXF6WlRq?=
 =?utf-8?B?WUNLdmZUcW11RlVJRm4zUnNrTFdaZm4zMDZ4cWxKTzhaa1pTVDBKZUVKcm1B?=
 =?utf-8?Q?yrMAO52std9ukNdYT19UXuiTyJKbSvruer232B1mWqfI=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MVBTR05HaTQ5Qmt6ZTN3TzdnRDZpMWZBaStGWFFibmdFVUJCNDdnMkhkWnll?=
 =?utf-8?B?S3NaSEx5VzNiZFBJUURjWlA5N2Q2RnpUQzdQTWhoQ2xqQ2Robld3SStyKzFI?=
 =?utf-8?B?WkI3REZrRmNxZXA5YWtVMWxZSFlHOVRXcGFoVFRiazRSSHNObmNvUEI4M0Zy?=
 =?utf-8?B?alJ2R3pGaXBvWUFkOG90bGhOTDdWYm96QnBjNVZVVzFUZWY1SmdPeE9MUDcz?=
 =?utf-8?B?cXJxQ3M1UlhSM3UvMlE3aWo2dHAzTmx2b3c0bXJPSC9YMTJuWDJ3RkMxY0Fk?=
 =?utf-8?B?NmdBbE9UT0pnaTRZVzB5bmt0bnRwcFpzYnF3TjJSa2RMOVdsVk1mOG1iejVt?=
 =?utf-8?B?UStoMGpVV2RsdFFTUFVqKzVKSURRVDJNMEYvUmppNXh3VXhQV3hpQ2RQRC9z?=
 =?utf-8?B?TVE2UU1yODFSb0tFZ2hGNEtUV29rR0d6Rm9QeHVhMWh0eCtkT2YyaXhEQVJr?=
 =?utf-8?B?T0ZqODg2dFAxS1JUd0hBb0VqTWpRaVNxQkovdExUM0RRRFJtVitNZTl1UUxm?=
 =?utf-8?B?K05IMi9DbGhCM1E1Tk9nUnRibVp3RVRhMkZnQkJ5UmtoTGlYT3hwNHhOVGVl?=
 =?utf-8?B?VEcrOEcxcW5yczdsU251ZmN2cXlqaWRtZGdOSFVBeTZXa3hqMnlidDdUTzdm?=
 =?utf-8?B?V2UzVWVPd3c5SGxzKzFnVSs2SkMxQTBrWTNvZDhqNXlGYmFMQnZVcUREdW9y?=
 =?utf-8?B?czVTc3RVOWlVWFl1Mlg1elhMZFM5K1FjVS9iRW1VV3NuRmdjbkZHOEdJcmEw?=
 =?utf-8?B?UGNRb3RpUm14MGY1bGJ2SzFwSVFXUmt6MkxnS3JJOEJybkpNVHowN2svRHFO?=
 =?utf-8?B?T3orNWVId093QkFZcG14Y2JpSmZQY2pVZTErRHdCQlU3VG83Z3hUZ3FOVG1U?=
 =?utf-8?B?VzgrYW5GSkgrY0h6L1VqZDN3cVVmdmp0Z3ZHc0h0TFNza2hhNk1GVndiMFd1?=
 =?utf-8?B?aXUyYjhtY1lMQTRYWFhlOEtsSmRrUkZWa0pxcU9GemdXTFdlYnExczBqdGlD?=
 =?utf-8?B?aFdaNGFqUk80V3hMdklCMWI3NTJNZUtCRncyY1ZKZ3YrZFN2ZU81Q2kyRDVt?=
 =?utf-8?B?NzlKaCs5WlpVcnBJQ052WnpMeVlHK2QwUWl4aFgzNWtKQkM3a3dtUlp6V1Fw?=
 =?utf-8?B?LzJWZVZMZENwN1E1eHFGUk8vS0tRTFNpNFdmTEJPVVZEdnBKdUFSMmdwaVhO?=
 =?utf-8?B?eEZ3MGovS2ZhTk16S1k2alA1SXZOWFhqLzNCZDd1VEQrVnVVVC9zS3I4clpE?=
 =?utf-8?B?dmlURHkxdENoTzlPcUpTMmJ2OU9mNERCOHdYMStWQkdHSmRvZmF3c3FrN0R4?=
 =?utf-8?B?ZytvZHRUNXhtYTQwMVdWNzc4VERtdEFxYnVzMWM5T1hFcnFOdWlMZHRqY2tz?=
 =?utf-8?B?SFZLSVpwaUJvRGY3d2x1ZitUeFJLbm40ZzA1Vm44dkU2dWszUHR5QkJTOTBS?=
 =?utf-8?B?ekIwanlDUE5iUjh0SDNzc1JtYW9OM0EraGZqL3ZxVmgra1lyZkJQZkhXVkxm?=
 =?utf-8?B?NVRzd0VhRkg3VmoraFlqd3hRcUZZbnZXRDhFSFhzeGFuN1NtMEVGQlF2bnVH?=
 =?utf-8?B?cnBDait4d05zakh6QlRjOFVBcDZrVGMvM1E3ZWx6Z2hxSm50TjBiSUZrQ0hK?=
 =?utf-8?B?Z29KTmVQNHc5bVFQWFRUZ0lFTHl2cnRtT3Jud0I2eWJHKzBFWnQ2REM3YzQ3?=
 =?utf-8?B?K1IvbVZGd2xObW1PdndDMmc2Vm5VZU5mTzYyVGRSdnN2OTQ2Nk03T1l0Ykk2?=
 =?utf-8?B?d09XMUgyckJWLzJOd0FEeUhoUEttcmMvWkdYWFlLajgrWnFsK1dOQ2FjUmF3?=
 =?utf-8?B?c2cxdlRvWDdiVUFBalBud3pQcWZSajBiNWZDMjNWSUJ1VnY5YlR0OGRZMC84?=
 =?utf-8?Q?W7y2PkAKfoU7C?=
X-OriginatorOrg: sct-15-20-9412-6-msonline-outlook-24844.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: de1136ec-2ddb-4735-f6fd-08df4e392f9c
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11525.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 16:52:43.1009
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR03MB498908

Hello,

since 7.3, on a Victus by HP Gaming Laptop 15-fb0xxx (board 8A3D,
Ryzen 5 5600H, BIOS F.22, EC 35.48), unplugging the charger while the
platform profile is "performance" leaves every core at 399 MHz, under
full load too, until the charger is plugged in again.  7.2.9 and
7.1.13 never did it on this machine.  Kernel: 7.3.4 (Manjaro 7.3.4-3).

#regzbot introduced: v7.2..v7.3

The board came into hp_wmi_feature_boards[] with victus_s_board_params
in Radhey Kalra's series "platform/x86: hp-wmi: Add Victus 15-fb0xxx
..." (v10, 2026-06-15), applied on 2026-07-01 to review-ilpo-next as
385bf4f87b05, 9ed0f2562f9a and 5417f92a1d46 (3/3 adds the 8A3D entry).
Its first version kept 8A3D off the Victus S thermal-profile path; the
series' tests do not mention running on battery or unplugging the
charger.

On an AC event, victus_s_powersource_event() sends
HPWMI_SET_POWER_LIMITS_QUERY (0x29) with PL1 = PL2 =
HP_POWER_LIMIT_DEFAULT (0) when the cached profile is PERFORMANCE.
This firmware answers with an error:

   hp_wmi: query 0x29 returned error 0x29
   hp_wmi: Failed to actualize power limits: 41

Measured on the same boot, one sample per second of all cores'
scaling_cur_freq, under 12 busy loops (amd-pstate-epp, governor
performance, EPP performance, scaling_min_freq 1108930):

- unplugged in performance: 399/399/399 MHz (min/avg/max) through
   30 s of load, ~16 W from the battery, the two lines above in the
   log.  Writing "performance" to platform_profile on battery and
   holding the load does not bring it back; plugging the charger in
   does.

- unplugged in balanced (no 0x29 request is sent): 3.7 GHz on every
   core through 20 s of load, ~83 W from the battery, nothing in the
   log.  Done twice, the second time with TLP keeping "balanced" on AC.

The 0x29 request with 0/0 itself seems to leave this firmware's limits
at their minimum, whatever it returns.  An OMEN Transcend 14 (8C58)
user of an out-of-tree module reported the same request leaving
PL1/PL2 at 0 W:
https://github.com/OmenLinux/omen-rgb-keyboard/pull/24

As far as I can see, mainline still maps 8A3D to victus_s_board_params
and still sends the request, and I found no report of this.

Workaround here: never be in "performance" at an AC change (with TLP:
PLATFORM_PROFILE_ON_PRF="balanced").  Possible fixes: do not send the
power-limit request on 8A3D (or on boards whose firmware rejects query
0x29), or stop sending it after the first error.

I can test patches on this machine.

Thanks
