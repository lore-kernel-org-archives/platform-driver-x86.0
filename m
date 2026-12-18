Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613631;
	b=CRxB+av2WzByPh5qVI3A1gs4wxdyxmZrjTIi9s8JZHJM/FAKFpD4p+aWx6/TzQ7qgBIk
	 3lkLnn4jDRSR7tbGuh3fK3soJQI3t5hWVXpug3HtA3Z5omD92jR0GaEk8LbX3o+xW8gX7
	 nYs1UvINJtq6Bk9pyvTrW3qoDzC/napxYmimEizv9j35Ned45AVK+i7meGvjsv46THUuK
	 u/zHn+6MrhiAYSJ5Js0TIQwWFdDgt0e+EpsupZhp2mNDfPyB4uRv+cmLHx6hW50SURTF/
	 K4W+GKjgiPMx9xLQYaxyFG1FIjPOMmGapzOk6pXr2WDFwqvGcgSEgPQN6bpPwxDcYJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613631;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=toFASi0MbARoXBrlB7JXBfIjjEi6HXaQp/XnEtCqcWQ=;
	b=IQjpov//MUtz6js2/oXA1o/GsayG3KlcnH0U873CTpvowJdpxB27DminitGpw8D1PfgB
	 HBG7v0kZKOJ5Fc/Ec5Nfy/vJIAmJjL1c6xgR4aPRce195a54XrOVQ7LYP9bxF6MXvq4VG
	 yhsS5NXz96+041uk2uIT31B6s2jgzmqOcX3uRhm+aqGCOKN7ggwxoFaOD+o99G+Obu8LU
	 88Kr+dCF7pciN0+ydxbEb/XnBe/SosgCCsv/6+MZnXnthEgPCDDhKl5RyVpQq5YcLL8+p
	 yN9Gs68aO8+J0ZOoCBE/qXr7HinMesYXyI74sPlrGacK/MsDxpFOlfPCz7XvAAkbkFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pL+sjnZQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.11
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011011.outbound.protection.outlook.com [52.103.66.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB810606A32D;
	Fri, 18 Dec 2026 17:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB810606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pL+sjnZQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mmDtZn/ji3Ojk5IdL5F5bU0iPVNvO7LZcD1V8dN1eUSoOuzEwaD+0wQGIK7iUI032gGfa9LMyvHvXV9mr0yn0NI3dLvxAmPDoHDcHmxPWsQPFAK+W8nXleq8Xg+sA8t2e+FW5+U+TyE8Lmcb3OyqH6wQyWSz08LAQ5hMjE4cEoFXP65Yquz7t6Nx9myGCbrhBvsvEko0NjORXRDREJXZAK7gtttMAGWNMCSf6ToRLOFscVXlHHos1EHt162czlGOjietMzKduOoqhuh/1j+DsnOVsAMO2AkIrIxqXfZu6aJAUMOBMXqf5RTQubcQ1H3CL+CUCeEAvK1OSW91voTPMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=toFASi0MbARoXBrlB7JXBfIjjEi6HXaQp/XnEtCqcWQ=;
 b=pxKqo2yqdiUi+P7MW/SsEPlFanIqiOKTP93dS8TcEZPnGpeahLPYy8Gv9ZBMVzL7KJOE8d7HWUnsAOJPimKCHdYCu3Pgwbc3zWG9EUMmhTzDHIL9tc1r/FO53IRXQgOiD9xPxFn88NzZVn/ZjCJKHmmnfkMzWmB9bi1FHUTmuqXhT+tPN84B0LkDTMnKx/5+7R1lgtbaGg//MK9itkwTIftcbliAG4irOrHigfpBj6eqPwxYZxTY8Sr9PzNZ4Ztz4B/tSIw6jmfzIpSkHROOCr6e9oHmhClraKylX2pTTSv0tHIfzfwSHRa4puWc4INMFen41wi8asT5peucFzvbXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=toFASi0MbARoXBrlB7JXBfIjjEi6HXaQp/XnEtCqcWQ=;
 b=pL+sjnZQz0lfYiB+E8+1MVSfSbFH5psyPN7nhK8gU4UF5GCwXL/fuAjgTW2GjkIGUoutAEesOde6C0NHnaNHY2acmJOs186nUXMD4fqI36z+kf34WGjnyMJ3x/loekVtBQrGXqzxwqVrjOgp6C53v026DlwndScQvQLUfE3Cc9kPD31rPrq9ef0dK0oHA2cZ4KdJl6cgXIgYFki2ABRzYyLL8jg5dohYcZo2jJzkCOOhd+Vkjo2jfKpzx9+SuaAe1MHa+vBOYfs1HRblF7ml9mn1snnrRrivtZRZtUkyVpoOdxbgI3IhDfZAbT7gri9SUMc8EhRl85/sp8ECF5Q/7w==
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com (2603:1096:400:1ea::9)
 by TY4PR01MB17342.jpnprd01.prod.outlook.com (2603:1096:405:358::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:07:05 +0000
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1]) by TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:07:05 +0000
From: Jia Ston <ston.jia@outlook.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
CC: Rong Zhang <i@rong.moe>, Vladyslav Karpenko
	<karpenkovladyslav227@gmail.com>, Aditya Dash <mradityadash@gmail.com>, Mark
 Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"
	<derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>,
	=?utf-8?B?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve
 support
Thread-Topic: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
Thread-Index: AQHdjrXRPwQGb/Otu0GZmukBbpaEOLdi0kWAgAA0qIA=
Date: Fri, 18 Dec 2026 17:07:05 +0000
Message-ID: <179761361140.524388.8603528415302161065@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
 <20261218135823.1832099-1-punnaysharma805@gmail.com>
In-Reply-To: <20261218135823.1832099-1-punnaysharma805@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB10038:EE_|TY4PR01MB17342:EE_
x-ms-office365-filtering-correlation-id: 28e35287-cbbc-4bc0-43b6-08df5d29576c
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|24021099003|25010399006|51005399006|19110799012|8062599012|8060799015|38102599003|31061999003|12121999013|15080799012|25031999004|40105399003|102099032|3412199025|440099028|10035399007;
x-microsoft-antispam-message-info:
 =?utf-8?B?cFRMZmdYS3hwb0F2VW5TZEZWWDMzYzRVbjlVaDBVZGdjRm12OU9HeFloZXVV?=
 =?utf-8?B?TitFK3ZkVUNiT21YSjg4ZDFncUgydzVmaXdPT2RxbzNyRGpXRDRuTE1YczU0?=
 =?utf-8?B?KzhPa3BJeHA0djlTZ3JTVEs3bWtUU0Z1L01oaDdDekRwenRNVTZFM1IzalE1?=
 =?utf-8?B?UDJaRGtiaUltdzdqamlVZlhsRWJ5c2JuS1N2TmJvSFEyT3E3U3QrKy9qVVIz?=
 =?utf-8?B?MHpDdnN3RDhUNDFtc3RjWEJucnFRREpZRUJ2d1cwd1p3YTRGNmJjKzhLOXBU?=
 =?utf-8?B?L005bFFVbERBaWc4NThqOHJKazI0OGpGaFVQVmlKdmsraDQwZ1Uwb2FEVWFo?=
 =?utf-8?B?ZWhMSCtKanRndElYWWowZmZRZjdpZWpGMHJiWFBDTFU1Q0luK3NiVlhFclJn?=
 =?utf-8?B?MHJOcStFOGRtak00T05vY0hpUmFRamYvZUZVSGZCQ1JjMGQ3RytLa1YvR3E2?=
 =?utf-8?B?NkNqYzIwUTN2bHU3a0NUUmZnU3A2S09mYktXSFJDMFRnNitPZklBOTI2R3hO?=
 =?utf-8?B?UDFMbXd1RS9HWm5ZUW5jYTJZaEFmTktOZTJoZVl4dFoxMUZPQ3pMbFlSZDZj?=
 =?utf-8?B?R0R6dVR5QW5FYnR3ZU5FMUlGMEEwaSs1RE1vazJPVzBRcGVjUThyaUV5L1lj?=
 =?utf-8?B?VHBtR1VlcTJJbUZwNHN4Sm1ORVpaSWVTZ2hQU3htZ21iM3JmbW5HQ3owVnB6?=
 =?utf-8?B?RUtESHhGb2Y1UHQ2Sy9ieWV5eGl3eXdyRmc4MXNJYTNxRUpCeUUxVlQ4Vjgr?=
 =?utf-8?B?V2VvRG5aSW1rcktuUTNybGZFZ09NQzEvNEJPMG5hdnk1UjZQOEFzbjREcmVW?=
 =?utf-8?B?MzU5Ty9RN3BlaHhGQW5LUW1wUE8rb1luU3N0eG1Ia1o5a3RqRVA3dDl6dnVE?=
 =?utf-8?B?bld3U2E5SUNEZTdlMlZoUEpBT2F3Ni9YUm9KNUxQajloS1hwNDBueHBOSHg1?=
 =?utf-8?B?MTFtenhka01tOSthQVFRWTEzOUJIQ1VaWjVsM0tLdUplbXVhdWw2TWZrS0hO?=
 =?utf-8?B?SEp1NnVnTGg0TUZhT1E3OTg2eWFIOFNCU0Q5dGxPenN0amxqeTFhenlZTWNB?=
 =?utf-8?B?bXFiY0JMQTQzMTNwSXhudXdGTE9IZ2xoamZDNFhVQnNHK1JBZThVbFZvMXhX?=
 =?utf-8?B?ZFpVb0FWeVVwU2Z1MGdJbFNYWGdFK3Y5Z3pxOEF2YWhWTWNrdGNhWG1FT1VD?=
 =?utf-8?B?WkR2WEdoMDFoL2JFSWNuVUFMY2kxTnZrdjBFVEl2VElxTklrM3U1L05kVnp1?=
 =?utf-8?B?TUFQdEJLdWZzbnU1eHFNM0tsVHVjTXZUcXRQQVB3UkNHVHUycUNBK25WQ1Vi?=
 =?utf-8?B?clFjOXhncTJJR05Db2MwcUgvVEJsUnhEUEY0VmlZcXowNExwMDA2aDV0bklm?=
 =?utf-8?B?clVKWDByeXhvQVE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dUgvaXpwcFg3Unh4bnhQOC9jM2hjbFV2WHdERjlBdVlETE1BYjVhTHVvVy96?=
 =?utf-8?B?WWhRWU9IdURmZEZLMXl3SXB0L1p2ZEd3RmVsQkN2VXNNYmpVMXVsbnhDSUtv?=
 =?utf-8?B?QWlWUTBzeDNwejhrUzFZV3ZDNzNTOVI4RmZrMzVWU2NuYlAyNmdaQ1Y1OFh4?=
 =?utf-8?B?YTA4OFFncktpUFBHakZmSTM0Zi93K3ozOXRSNDArVFFzZmJlcDZyTS9ycjRN?=
 =?utf-8?B?ai8xRjdPZTF5M3VsWXFWOHBxNTFVNGc2eHVCK2lzUXZzNXd5bEFseUljRkJP?=
 =?utf-8?B?OG1YUzFFMUNNY3paMkpWSVF3NVVLS0pYMVhWVSt2OFhVTmNLRmI3bzl6TllV?=
 =?utf-8?B?OUZSUUplRjZBOEprdU9od3liMWlHbUQrbkR1aC9MUXNSSmcyNGFCN1RUdEdY?=
 =?utf-8?B?WHk5WHV1WDI5aFVYZmxFMWZQS0pXSStzWGhjYUtZV0hPZkYyZVZ3Nkx3SHhC?=
 =?utf-8?B?SXlodjUxL2hLbDA2M29wbGZTNDdsYzhoMmYxYTQvTmNYMTludHdvQW1hVVlF?=
 =?utf-8?B?N3NmWXZRYmFveVNaaVBwTEt6ekRjWE1ZYXBrZjV5by9adCtOQmMzbFExWk9r?=
 =?utf-8?B?UE9DdSt5ekRLS2UrZ3hBRWtBNlExM1IycjhhZkVCS0hVTDZIK1hXdVNDRjZF?=
 =?utf-8?B?K1k1VkpRU0ZDQk9ZU0hQUXR2ZjdGMktCMEtxM09KN0Z6SUxCSHZQMk5rRWgy?=
 =?utf-8?B?Q0R2RDFjNFYzRHdmeFo3OHljc2V0S0NDeFl3SDAyRE54QWQ1MmUvQ0ZiSGla?=
 =?utf-8?B?MERxT3lockdibjVBTlE3WXcyNFJMaWVOdEJRa1VJRk1ocFh6eVZiUnpmTHFR?=
 =?utf-8?B?WjQwcjNEYmo1L3RTMGVPVVpDd3dVL0VMWXhuNE8zS2Z1SnNXOWhsWk11NUFO?=
 =?utf-8?B?cTg5ZXRNODI0cEJncm5jMDlCcXZ0OXpCeUo3OU14ZmNOR21SRHNFek11d2RC?=
 =?utf-8?B?MGFobmxER3pQQ1phTnlzVldMdXF4MUhFblg3UzV4Nzd1TXRCeHg4bzBqWVFB?=
 =?utf-8?B?WmQxT0dYNTJ1UGY4R29IQU1JRlBsOTJJSGZCSUlFUmZEc0RJZmc4SjZxUkN3?=
 =?utf-8?B?bm9UZ0c0Q0dIQUpQRU41clY4WTFkNlpscXlSUjVKMkR3VE1mTmR0WFMvUzZ4?=
 =?utf-8?B?NEZRU25SWHVhWkdGVTB4R0x5NGdSTkdjUkdlNEtLRGlBaUVrblNBQlY0dlM0?=
 =?utf-8?B?WjhzMy82Q0hJVmFON0RyY3FjWVh6a2dTYldoZ212TG1kRjVybnB5QzFRRnZH?=
 =?utf-8?B?OUg0Z3IxVWVEN2MwMHVscVlhUUVJYXVwcHlSNlNZRXY4ZUFxQzNtUDdYNTJE?=
 =?utf-8?B?alpZb052aVJyVXd5eFRyU08xL0ROK2kzT0ZnaXNVQjlrWStHb2t6OGtMVkl3?=
 =?utf-8?B?OFJMSGh2VXlMUHNpc3JrdWpTTk1OOTlINHVsMkNxSC8wQks0dmI4blFnQTBP?=
 =?utf-8?B?YWRObFBhSjNSdkp6emRucFAyUlo3VytLOEwxWjJlOTNhRnpqTnVmZnp6NXBN?=
 =?utf-8?B?YzBuK3lEVkd1SWtjd3JaV05vTUtrcklFL1p5L1RlMTRkVE80cVI4VHZvTkhz?=
 =?utf-8?B?akFTTnhEY1J3elcyQjM5ZUFOV3RlMXR0d0dXbisrdGE1SjdJNjhZYjQyLzlo?=
 =?utf-8?B?aklyTjk1czA5Tk5WWEY0MXJlb3N0WTM2Mm43SGFTL2RVajdST3NjTmZIWlhM?=
 =?utf-8?B?Mkk2NXlIeFBlRnJxak15ZElJVW5rMnpRRWgzRDNMYkZXalBjYiszcWFhOHR2?=
 =?utf-8?B?NER3cTRGNjF5N1lMZzlIVitsRVRsNUgrNVdONHJlVjlJOGNrT0EvNmhlSjA1?=
 =?utf-8?Q?H5RwjCnT800O0koq0Sw9sPInyuZkRhKmhm8dU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A37261B6757F634EA8F29307F12C0A61@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB10038.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 28e35287-cbbc-4bc0-43b6-08df5d29576c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 17:07:05.1104
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17342

SGkgUHVubmF5LA0KDQpPbiBGcmksIDE4IERlYyAyMDI2IDE5OjI4OjIzICswNTMwLCBQdW5uYXkg
U2hhcm1hIHdyb3RlOg0KPiBSb25nIGFuc3dlcmVkIGEgdmVyeSBzaW1pbGFyIGRlc2lnbiBxdWVz
dGlvbiBvbiAxNiBEZWNlbWJlciwgaW4NCj4gcmVwbHkgdG8gbXkgbWFpbDoNCg0KWy4uLl0NCg0K
PiBJJ20gd29ya2luZyBvbiB0aGF0IHNlcmllcyBub3csIHJlYWQtb25seSBmaXJzdCwgb24gdG9w
IG9mIFJvbmcncw0KPiBQV00gc2VyaWVzOg0KDQpUaGFua3MgZm9yIHRoZSBwb2ludGVycy4gSSBo
YWQgbWlzc2VkIGJvdGggdGhyZWFkcyBhbmQgaGF2ZSByZWFkIHRoZW0NCm5vdy4gSSB3b24ndCBz
ZW5kIGEgY29tcGV0aW5nIHNlcmllcy4gSSB3b3VsZCByYXRoZXIgcmV2aWV3IGFuZCB0ZXN0DQp5
b3VycywgaW5jbHVkaW5nIFZsYWR5c2xhdidzIGZ1bGwtc3BlZWQgcGF0Y2ggb25jZSB5b3UgY2Fy
cnkgaXQuDQoNCj4gT24gdGhlIHdyaXRlIHBhdGgsIHRoaXMgaXMgd2hhdCBJIGZvdW5kIGluIHRo
ZSBCTU9GIG9mIFIzQ040NFdXIGFuZA0KPiB0aGUgQU1MIG9mIFIzQ040NFdXIGFuZCBMWkNOMzJX
Vy4gTWV0aG9kIDUgYW5kIDYgYXJlIHRoZSBvdGhlciB3YXkNCj4gcm91bmQgZnJvbSB5b3VyIG1h
aWwsIHNvIGl0IG1heSBiZSB3b3J0aCBjaGVja2luZyBvbiB5b3VyIGZpcm13YXJlOg0KPg0KPiAt
IG1ldGhvZCA1IGlzIEZhbl9HZXRfVGFibGUgKHJlYWQpIGFuZCBtZXRob2QgNiBpcyBGYW5fU2V0
X1RhYmxlDQo+ICAgKHdyaXRlKS4gTWV0aG9kIDUgYWxzbyB3cml0ZXMgYSBkZWZhdWx0IHRhYmxl
IHRvIHRoZSBFQyBpZiBub25lDQo+ICAgaXMgc3RvcmVkIHlldDsNCg0KWW91IGFyZSByaWdodCwg
SSBzd2FwcGVkIHRoZW0gd2hlbiB3cml0aW5nIHRoZSBtYWlsLiBsZWdpb24tbGFwdG9wLmMNCnVz
ZXMgNSBmb3IgRmFuX0dldF9UYWJsZSBhbmQgNiBmb3IgRmFuX1NldF9UYWJsZSBvbiBldmVyeSBm
aXJtd2FyZSBpdA0Kc3VwcG9ydHMsIHNvIG91ciBkYXRhIGFncmVlcyB3aXRoIHlvdXJzLg0KDQo+
IC0gdGhlIG1vZGUgaXMgYnl0ZSAwIG9mIHRoZSBwYXlsb2FkLiBTRkFOIGFjY2VwdHMgMSwgMiwg
MywgMHhGRg0KPiAgIChjdXN0b20pIGFuZCAweEUwIChleHRyZW1lKSwgYW5kIGhhcyBubyBicmFu
Y2ggZm9yIGFueSBvdGhlcg0KPiAgIHZhbHVlLg0KDQpUaGlzIHBhcnQgZGlmZmVycyBiZXR3ZWVu
IGZpcm13YXJlcy4gU29tZSBub3RlcyBmcm9tIHRoZSBvdXQtb2YtdHJlZQ0KZHJpdmVyIHRoYXQg
bWF5IGJlIHVzZWZ1bCBmb3IgeW91ciBzZXJpZXM6DQoNCi0gUTdDTiAoODNGNSk6IEZhbl9TZXRf
VGFibGUgaWdub3JlcyB0aGUgbW9kZSBieXRlLiBJdCBjb3BpZXMgdGhlIGJ5dGUNCiAgYXQgZWFj
aCBldmVuIG9mZnNldCAweDA2Li4weDE4IG9mIHRoZSAweDQwLWJ5dGUgYnVmZmVyIHRvIHRoZSBF
QyBhbmQNCiAgY29tbWl0cywgd2l0aCBubyByYW5nZSBjaGVjay4NCi0gUTdDTiBhZ2FpbjogaW4g
ZXh0cmVtZSBtb2RlIEZhbl9HZXRfVGFibGUgcmV0dXJucyBhIHN0YXRpYyAxLi4xMA0KICBwbGFj
ZWhvbGRlciBpbnN0ZWFkIG9mIHRoZSBsaXZlIHRhYmxlLiBBIHJlYWQtb25seSBkcml2ZXIgcHJv
YmFibHkNCiAgc2hvdWxkIG5vdCByZXBvcnQgdGhhdCBhcyB0aGUgY3VydmUuDQotIE5YQ04gKExl
Z2lvbiA5IDE2SVJYOSk6IEZhbl9HZXRfVGFibGUgbmVlZHMgdHdvIHplcm8gYnl0ZXMgYXMgaW5w
dXQuDQogIFRoZSBvdGhlciBmaXJtd2FyZXMgd2UgaGF2ZSBzZWVuIGlnbm9yZSB0aGUgaW5wdXQs
IHNvIHdlIGFsd2F5cyBwYXNzDQogIHR3byB6ZXJvIGJ5dGVzLg0KLSBUaGUgbGV2ZWwgdGFibGUg
aXMgc2hhcmVkIGJ5IGFsbCBmYW5zIChGU0lEIDApLCB3aGlsZSB0aGUgUlBNIGxhZGRlcnMNCiAg
aW4gTEVOT1ZPX0ZBTl9UQUJMRV9EQVRBIGFyZSBwZXIgZmFuLg0KDQpUaGUgcGVyLWZpcm13YXJl
IG5vdGVzIGFyZSBpbiB0aGUgY29tbWVudHMgYWJvdmUgZWFjaCBtb2RlbF9jb25maWcgaW4NCmtl
cm5lbF9tb2R1bGUvbGVnaW9uLWxhcHRvcC5jOg0KDQogIGh0dHBzOi8vZ2l0aHViLmNvbS9qb2hu
ZmFudjIvTGVub3ZvTGVnaW9uTGludXgNCg0KUGxlYXNlIENDIG1lIHdoZW4geW91IHBvc3QgdGhl
IHNlcmllcyBhZnRlciB2Ny41LXJjMS4gSSdtIGhhcHB5IHRvDQpyZXZpZXcgaXQgYW5kIHRvIGFz
ayBMZW5vdm9MZWdpb25MaW51eCB1c2VycyBvbiBvdGhlciBmaXJtd2FyZXMgdG8gdGVzdA0KaXQu
DQoNClRoYW5rcywNClN0b24NCg==
