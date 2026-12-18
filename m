Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573951;
	b=Og4JOI4ptz8qpLVNRNTI/3Mf2l5opk1ly4JcdoSr3QAbWNPPzfyeCM3gjN+y59vR0lU5
	 A8pGHnapcjDBFuJf7vm1Mch4BfIPZSs3nr7RiiHe4p3OAu61LF2Mp/zDp4eF886ERM5cy
	 O6K1GZKxi7a/v0h4vWPIdV83QxJzMfnKY+vy7RCdi+4zdWXzai7zvH95rzG/YPHzDwa6m
	 +PYSwHGutAl1XJi4ISUyDF46dftoQBHGRH6CpgJ/zPJGvKxUl9m5QgrX+5pY7q/d0ubif
	 ClbqKAFN/NSst8qiqIGrRDauOrraB/Ib7wj83zDgH3jbwTcKekD6TnAvjUhOJqKgJgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573951;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=4R/LxnHlo70b3S+Y3UzTAC0cYTSfMBSbLLNtswzFdzQ=;
	b=GWMxxrMFG6DpmBQ3GhbW6OvLXI2igp0FHTgR8oCz9xNN7r6o7UiC4PyWDtT/lMKSZrUf
	 uW4rbiwFvL3/YQMulz5zdQ1uZeiHLXRJHShHhG7z5dln31g3FB3+ZoToec3Lrbj8JyPAf
	 J2ErmXXJwNL4FoUVyX21Wwalc1tE0Xmte8sKCGsJufmTi2SkkrQP3IEzW+RccVrmRQ3e5
	 PUOsNsB4UuTsoQ0/Zp94TePtGzK3qAn1zNko9s7vBo+CXRpZPjItAMvlMUy3cs18ynYO4
	 08cRjBOayV3u1zQ9xUSnPn4lvH1GX2iLhm38548PQyjpC+UiPMs4ty1Yb/DqhtHarzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mcfWsmOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011030.outbound.protection.outlook.com [52.103.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13633606A332;
	Fri, 18 Dec 2026 06:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13633606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mcfWsmOr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UeumXEDyg6crwmM15/qWfvg0J6REmC1f98RTcPdsLqoe39smCgMg+CQnSlsHIf/yU6IHo/ur0HlhhjUu3m56RR8A9GDS8oCiBxEP7mpxdke/BDFHbPYWuKVOzTYMkny6nWvEekj5UGgQh/8R9Grqsr1gIEWnwB477njurhKdXNXhyakihQi9RJ4os8fG12vDcoubx70ZdoE33eLyWeH1+jLTona5vVas1AWU9PzIh2+fX7PsB8iaF/qPYQr9Ml+Xl+Nk9poTJkr++aPUnntEkDfuG1QmbxGtNTeqdamXkh1VfHaZvgOHIIfI+nE6Cs2Pvws+fSDcdxMShjugy5HA/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4R/LxnHlo70b3S+Y3UzTAC0cYTSfMBSbLLNtswzFdzQ=;
 b=WQFVQwBUAo+9jfczrawLZZhGZI5bkVtyCtEZR94+EZpB7PH+5/BhIHIHSOvC/0GUagPcjoZjhcpnG+yFIcchY7MwCneS0LP3c0O6/ZRBwErjYT+g3XaICCHYho6+qORmjYeZRh2AODBGoGQHofBScLISRH7jnsBZAFa/NuIAOkAk/L5xBzgjCqCST7ZNdZvmE+EfmdmmIPyjLjQ2s6L0ouFLVTBBSEnWvtPgA5+TvbYpiV2tUAf4W0ZwhEDYw4tWKus2vPlpqB5xc1syk/eZfhs5Sv4Dy6FTQk7cV/oWVZ/H7/tMUZawkdYvJVpDSLyUoiV7YJq3NrjcmoJDMBZXng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4R/LxnHlo70b3S+Y3UzTAC0cYTSfMBSbLLNtswzFdzQ=;
 b=mcfWsmOrMVHvePpTvdWoUNftg8/wTb3c4sSeVOjzoJ4Lynfny/LkA8URWXeIhMLz2CiM5cX+gQDjpDJ344XrRnbyB5/6J2DC1/aaY1+D7Ov546DywaY0eeg+T0NajAnYOKwcSpVHm0p4cLijRY+FYG1dvT/ZS6Yd8AooAqBg0MhPxlD4zcHAVjHcwbc0x9sVc6ntPSAort511nKlM+1O/tLdUZzzdwQZXS+IjrGL7gX4rNIAU4yn8Ta1uKYTHFRMzqrvEbki9O6stcRxMbbxzDXDT3tdPlZseDTgg9bXs5ykhmfTGsrrqvhgXEWSSTaRok55MLFEE9Wnrraj30LZ5Q==
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com (2603:1096:400:1ea::9)
 by OS9PR01MB16889.jpnprd01.prod.outlook.com (2603:1096:604:40a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 06:05:44 +0000
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1]) by TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 06:05:44 +0000
From: Jia Ston <ston.jia@outlook.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J.Clark"
	<derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede
	<hansg@kernel.org>, =?utf-8?B?SWxwbyBKw6RydmluZW4=?=
	<ilpo.jarvinen@linux.intel.com>
CC: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "linux-hwmon@vger.kernel.org"
	<linux-hwmon@vger.kernel.org>, Jia Ston <ston.jia@outlook.com>
Subject: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve
 support
Thread-Topic: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
Thread-Index: AQHdjrXRPwQGb/Otu0GZmukBbpaEOA==
Date: Fri, 18 Dec 2026 06:05:43 +0000
Message-ID: <179757393008.187073.10858116710642468145@outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB10038:EE_|OS9PR01MB16889:EE_
x-ms-office365-filtering-correlation-id: 939212d9-2d81-4666-c422-08df5cccf3a9
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|25031999004|31061999003|8062599012|8060799015|15080799012|38102599003|4140399003|24021099003|25010399006|52005399003|3412199025|440099028|102099032|40105399003|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?MXVGYXlCK0tpZTNuaXZxU0VFeXZ4Wit1b1hWcU1XSkhJTDFTK2VKdHFVOG9n?=
 =?utf-8?B?WG5VeVNxdGhvNnhvOVoxUFhWZm5nNllRVVJkdHlwSHllWTg0LzhNaG5kM0JB?=
 =?utf-8?B?N2RreTQwbkpaT0FWa2FjV240bWNNaFU0QUFaT3ZtZEprbnlYN2JjWmUxSnRB?=
 =?utf-8?B?YjdqQllTUzlPZTM2UnhLd0d6RHFsYXAvaDY5Y3AxYTZ4VHMyUmtvb3Q2OGx1?=
 =?utf-8?B?TlhkVktsNThMMVRXbCtWaSt2bmZYZ3ZmREVQcDAwc0FvL290VGNOdTk0c28y?=
 =?utf-8?B?WTZUMXdib2p5QXpJSnk2aktzK0JQSVk3aytNcnI3WDloMVViSnUwTHFlUEsr?=
 =?utf-8?B?bW1vOUpGKzZLYjYvR3dIdUVMVGFnUU9GM096aHVDRm1kOUJ1anlMakc5Q00x?=
 =?utf-8?B?RUJ5eSszUmFrNXkrWm1Icm1wNS83RVUxRnJLd2hBUGl5ZllrdUpPT2taU0ph?=
 =?utf-8?B?MSs4eXp0a2lVRk9heU50NzZzM1pMb0hiWVpETWdJR2RBakRuOXlhTWZ6eU1Y?=
 =?utf-8?B?NndmNm1mYVQwbmpQcTZSRXpVQStMbjcya3h2cW5MdDFzVk0vTE9rSHkvL3Vt?=
 =?utf-8?B?MW5nWStSL3JuK0dBUlpoMURKc211STJpUG1VL1RSV1VjR0tXTHRYbSs2K1gv?=
 =?utf-8?B?R1NQUXBOZDNrbHN0TlRxUGVoa0N0ZHlyRVFkUExiYlgxbHVBRE9mc3A4K1JK?=
 =?utf-8?B?WlFXd21MTzRnUTJIRi9GVUFSRE9GOVh6TXkwM0ErRnpqT2hmQmZqZWxFeC8w?=
 =?utf-8?B?bkZsTWZuSHp1WTVkQUsxT0Z4SFJFazJ1cVB0ZW9KY1YzU1pIVjAxY1BSakF3?=
 =?utf-8?B?YmZDc0tzZXFpRzRTZFBhTEFLbWErWldvMmxiY0ZWcnVNQ05PdHRnek5ZeUZx?=
 =?utf-8?B?WDlPZ0dnMjFlQnQ3Wk1jdTAwK2trRUVzbWZHdWRzcWQ4MkhiN0puRTQvR1l5?=
 =?utf-8?B?Wk96WlFqbTRVS29aQWorL05QaXFqMjNwL0pKbFBwYjhIWkNPeVA0cmYyS2Ur?=
 =?utf-8?B?bXJwQmRnRjRUeHFXTm9zQnZieVVDc0hhc0VmeVJqWTRyWDJTTWFPK1gzYkhM?=
 =?utf-8?B?QmdsZDRCOXRvb2NLVlFJWGJHOWNoQjhhNElGWFlDY1FFa2RkdFFtc1ZLU1dM?=
 =?utf-8?B?RURnRjc0MVNUeDNvVzVDNGtrcTNRMU0yNTY5NmlUTWcrS0RQTnlJWWkzdHBU?=
 =?utf-8?B?NXZjTHZhdGxiYkpQdERJUHJaQk10bDIyOTFaSmQ0NjBiSXJxRXhpQTZCVnha?=
 =?utf-8?B?KzVhQlNkUzdLTG52OTRIbGpXYWp5MWE3VGgxTFpabGhHa3ZoWEpHb004dFZL?=
 =?utf-8?B?b0ltTGNXVVBBVTN6UkRuODBXRjM0bW5OY2JHTUlac1Q0OUpSa2gwR3RvL3Uy?=
 =?utf-8?B?a0dndUF4L2NybHc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NUpmL3VzeUROZDFuOTgvTy9VUERQazEyejA1aEsyTWtsLzZ2N25EWFdxTlVy?=
 =?utf-8?B?YUZScWhpRWJ2VkdOSWFPUHZ1RE9uNXQ1bUdlSWpZUktBWEUrQUhkbWtOckFv?=
 =?utf-8?B?K2tXR0ZseVg0bm55T245UHExNmhEZ2s0LzFiZFpsOUxNdnhjNGtaVkJjZTRI?=
 =?utf-8?B?QWVWb3FwKzZidklUdmJvQTl6S3VXd2h0MGhxMTBMOUVacitaOE1BV3Qxd3Zj?=
 =?utf-8?B?K0EzUVZQVWFFeDIvTDRncDBubDZZNkV6amhoK21UdnZ4bmM2Nm8zR1psaGZz?=
 =?utf-8?B?d1g4amJjMTM4OHBmTU5yZlVicTZiQ2xoWWxLZlVRRnNqRkxldEZhUEdvZFZ5?=
 =?utf-8?B?cnZiczJDcjlNZ0hMU3h6Rkp0SngxeXIza3pxTGRYT2J6Ynp3c0hMbDd0WHJx?=
 =?utf-8?B?VXhwM3ZIMnZ5NTVoWDkzU2dBVTlFaW1LeCtrSXRpNUpzckRVS0pscjRxa3M0?=
 =?utf-8?B?clZsZ0gwOFpLWHFDckMwTmY2UUJzQWV3WnB2dFFWV2wzSXdrdzN5SXdzZ1A0?=
 =?utf-8?B?Mm9veVhOQzNBVFNwVDlyUVdFTnNkaDY3L3lUamk3aHBxcEFyRE9KS2txakYw?=
 =?utf-8?B?S3lkOG1vR0NRUU4wNW1heEo5bkxGcmZubUxpMDVVOHhHd0piMGVlanJySUpU?=
 =?utf-8?B?eGhZWmNhVGw5aVR4WVZneXpTY1lNcmVkaEMwSzJyUzRBa3R3Z3hQNjZSTHlQ?=
 =?utf-8?B?NEhldFdBZmFKY1pNbCt2a212QkpUZzNNMTBZbWtLYnhnVzg3YWYxYWNPSGI1?=
 =?utf-8?B?R3lDK2IzejI3anBjWURhN09SZkJEUHVVemVOTXdBQzViQXFYOVFhRkgyRTkw?=
 =?utf-8?B?cFY1RXQ4RmJzSWcrMFhpK2w2KzJOZnA3NnlEdHlTT1FaV1pybGZmUjRJdkdQ?=
 =?utf-8?B?RlAyd1BZN3N1a0ZmWU15VUNFK1pQVUltL2NqKzhYVEhJTzE3Y3h6N0I4cG04?=
 =?utf-8?B?bFFhdmthaGNyUVduQXRxWXVkRUE4dFFvaDB3L2J6VndhMDM3UVVqTzI4YnB0?=
 =?utf-8?B?NUpqSUtBYjloU0lkbG5rUU5LdS9OOU1qR3hZU0JCL2dlNFFzRHlaQkVGa0hh?=
 =?utf-8?B?YlJQMHA2Y0Qxa3B2V1cyeUpydjlISVMzSUMvOEY0eFc5TDFXc0drblhKK3NW?=
 =?utf-8?B?UGo3U1RoL2dzMjRaeUNkL1pTQ0ttUW1MLzQ2NnlINGlXSDRaQUJsMFBzdVFm?=
 =?utf-8?B?VUVocG55ZEJ1UWpUZFNXK0ljY3hWYzBNZW5mcnVtS2VyQktXNkIrSjNGMFpU?=
 =?utf-8?B?Qk5ORkdwY0NITXFGTk9WWWtQcG01ZU5sSXd6T3g5djRTTEJ2WkJON0puUWpC?=
 =?utf-8?B?UDVvSWNxWTE1ekdldnBld083akdTYlJTNHhOaml4TXI4Mm1SMjBJTWE0L2Vt?=
 =?utf-8?B?V25GUG5PQTVYZGF6cFk0MnZXZDRWQzRQbFgyR0hIdmtUaDlROVlObDR1NFA0?=
 =?utf-8?B?all5YlZnUFRTNXVMVVREeTFGaHBKa0RXck1hdzY1UTdGdkZLMGdxUGh0N0V3?=
 =?utf-8?B?VzJlTE9rYXRKem1zcE5DN0d0OWJ0M0REMDdjRk1NVC9Vam42YUt1Q2xsR1Nw?=
 =?utf-8?B?eFJKcmhUeVRaOXVmRS9pc0VkaVkvVCtvcXI0M3NVWkZOQlRCOWt2aHVDeXhE?=
 =?utf-8?B?UGE0a01tblFFcGkyb0Vpa3l1U2tBSThoWHlsK3lYUXJINy9aQm91MHVvbTRn?=
 =?utf-8?B?MkRXM3FTU2J1d0RFRk16U0F3QW5nd29rYnQ5MXlLWTJxby9xcmNjSG5idUdW?=
 =?utf-8?B?eWJicFBiVk1ydlBsazlBSUNDTWpyNlRYbmhWZ1ptWEFGNjFyeWx5cEIvU0x0?=
 =?utf-8?Q?w1eFG3CqydwWSjw4uhg5Tie2i61f+LeOy6vPc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3481408B9A655D4E85D4505A8D58E7F6@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 939212d9-2d81-4666-c422-08df5cccf3a9
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 06:05:44.0511
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB16889

SGkgTWFyaywgRGVyZWssIFJvbmcsIEhhbnMsIGFuZCBJbHBvLA0KDQpXZSBhcmUgd29ya2luZyBv
biB0cmFuc2l0aW9uaW5nIExlbm92b0xlZ2lvbkxpbnV4IChMTEwpIHRvIHVzZSB0aGUNCm1haW5s
aW5lIGRyaXZlcnMvcGxhdGZvcm0veDg2L2xlbm92by93bWktKiBpbnRlcmZhY2VzIG9uIG1vZGVy
biBXTUktYmFzZWQNCkxlZ2lvbiBsYXB0b3BzIHNvIHRoYXQgdXNlcnMgb24gcmVjZW50IGtlcm5l
bHMgbm8gbG9uZ2VyIG5lZWQgYW4NCm91dC1vZi10cmVlIGtlcm5lbCBtb2R1bGUuDQoNCkxvb2tp
bmcgYXQgcGR4ODYgZm9yLW5leHQsIGxlbm92by13bWktZ2FtZXpvbmUsIGxlbm92by13bWktb3Ro
ZXIsDQpsZW5vdm8td21pLWNhcGRhdGEsIGFuZCBsZW5vdm8td21pLWV2ZW50cyBhbHJlYWR5IGNv
dmVyIHRoZXJtYWwgcHJvZmlsZXMsDQpDUFUvR1BVIHBvd2VyIGxpbWl0cyAoZmlybXdhcmUtYXR0
cmlidXRlcyksIGJhdHRlcnkgZXh0ZW5zaW9ucywgYW5kDQpwZXItZmFuIFJQTSBtb25pdG9yaW5n
L3RhcmdldHMgKGh3bW9uKS4NCg0KVGhlIHR3byByZW1haW5pbmcgV01JIGZlYXR1cmVzIHRoYXQg
c3RpbGwgZm9yY2UgTGVnaW9uIHVzZXJzIHRvIGtlZXAgdGhlDQpvdXQtb2YtdHJlZSBsZWdpb24t
bGFwdG9wIG1vZHVsZSBhcmU6DQoNCiAgMS4gRmFuIGZ1bGwtc3BlZWQgdG9nZ2xlIHZpYSBXTUFF
IChEQzJBODgwNS0zQThDLTQxQkEtQTZGNy0wOTJFMDA4OUNEM0IpDQogIDIuIE11bHRpLXBvaW50
IGZhbiBjdXJ2ZSB0YWJsZSB2aWEgV01BQg0KICAgICAoOTI1NDk1NDktNGJkZS00ZjA2LWFjMDQt
Y2U4YmY4OThkYmFhKSBwYWlyZWQgd2l0aA0KICAgICBMRU5PVk9fRkFOX1RBQkxFX0RBVEEgKDg3
RkIyQTZELUQ4MDItNDhFNy05MjA4LTQ1NzZDNUY1QzhEOCkNCg0KQmVmb3JlIHByZXBhcmluZyBh
bmQgdGVzdGluZyBwYXRjaGVzIGFnYWluc3QgcGR4ODYvZm9yLW5leHQsIHdlIHdvdWxkDQphcHBy
ZWNpYXRlIHlvdXIgZmVlZGJhY2sgb24gdGhlIHByZWZlcnJlZCBhcmNoaXRlY3R1cmUgYW5kIGh3
bW9uIEFCSToNCg0KMS4gRmFuIGZ1bGwtc3BlZWQgKFdNQUUgZmVhdHVyZSAweDA0MDIwMDAwKQ0K
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KSW4gZHJpdmVycy9w
bGF0Zm9ybS94ODYvbGVub3ZvL3dtaS1vdGhlci5jLCBMV01JX0RFVklDRV9JRF9GQU4gKDB4MDQp
DQpjdXJyZW50bHkgaW1wbGVtZW50cyBMV01JX0ZFQVRVUkVfSURfRkFOX1JQTSAoMHgwMykuIE1h
bnkgTGVnaW9uIGZpcm13YXJlcw0KKGUuZy4gUTdDTiwgUTZDTiwgUU5DTiwgUzJDTiwgTjBDTiwg
TlJDTiwgS1dDTikgYWxzbyBleHBvc2UgZmVhdHVyZSAweDAyDQooYXR0cmlidXRlIElEIDB4MDQw
MjAwMDApIHZpYSBMRU5PVk9fQ0FQQUJJTElUWV9EQVRBXzAwIGFuZCBXTUFFIG1ldGhvZHMNCjE3
LzE4IChHZXRGZWF0dXJlVmFsdWUgLyBTZXRGZWF0dXJlVmFsdWUpIHRvIHJlYWQgYW5kIHRvZ2ds
ZSBFQyBmdWxsLXNwZWVkDQptb2RlIChFQyBGTlNUL0ZGT04pLg0KDQogIC0gV291bGQgZXhwb3Np
bmcgdGhpcyBpbiB3bWktb3RoZXIuYyB2aWEgc3RhbmRhcmQgaHdtb24gcHdtMV9lbmFibGUNCiAg
ICAoMCA9IGZ1bGwtc3BlZWQsIDIgPSBhdXRvbWF0aWMgRUMgY29udHJvbCksIGdhdGVkIGJ5DQog
ICAgbHdtaV9jZDAwX2dldF9kYXRhKGNkMDBfbGlzdCwgMHgwNDAyMDAwMCksIGZpdCB0aGUgZXhp
c3RpbmcgaHdtb24NCiAgICBkZXNpZ24/DQogIC0gT24gc2V2ZXJhbCBmaXJtd2FyZXMgKGUuZy4g
TlJDTjIwV1csIFE3Q04sIFFOQ04pLCBlbmFibGluZyBmdWxsLXNwZWVkDQogICAgb25seSB0YWtl
cyBlZmZlY3QgaW4gQ3VzdG9tIG1vZGUgKDB4RkYpLCB3aGlsZSBkaXNhYmxpbmcgd29ya3MgaW4g
YWxsDQogICAgbW9kZXMuIFNob3VsZCB0aGUgZHJpdmVyIHJlamVjdCBlbmFibGluZyBvdXRzaWRl
IEN1c3RvbSBtb2RlICh2aWEgdGhlDQogICAgbGVub3ZvLXdtaS1nYW1lem9uZSB0aGVybWFsIG1v
ZGUgbm90aWZpZXIpIHdoaWxlIGFsd2F5cyBhbGxvd2luZw0KICAgIGRpc2FibGluZz8NCg0KMi4g
TXVsdGktcG9pbnQgZmFuIGN1cnZlIChMRU5PVk9fRkFOX1RBQkxFX0RBVEEgKyBXTUFCKQ0KLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KTW9k
ZXJuIExlZ2lvbiBab25lIHYzIGZpcm13YXJlcyBleHBvc2U6DQogIC0gTEVOT1ZPX0ZBTl9UQUJM
RV9EQVRBIChHVUlEIDg3RkIyQTZELUQ4MDItNDhFNy05MjA4LTQ1NzZDNUY1QzhEOCk6DQogICAg
cGVyLShtb2RlLCBmYW5faWQsIHNlbnNvcl9pZCkgcm93cyBjb250YWluaW5nIGEgMTAtZW50cnkg
UlBNIGxhZGRlciwNCiAgICB0ZW1wZXJhdHVyZSBheGlzLCBhbmQgY3VycmVudF9mYW5fe21pbixt
YXh9X3NwZWVkLiBDdXN0b20gbW9kZSByb3dzDQogICAgdXNlIG1vZGUgMHgxMDAgKGZvciBHYW1l
Wm9uZSAweEZGKSBhbmQgRXh0cmVtZSBtb2RlIHJvd3MgdXNlIDB4RTENCiAgICAoZm9yIEdhbWVa
b25lIDB4RTApLg0KICAtIExFTk9WT19GQU5fTUVUSE9EIC8gV01BQiAoR1VJRCA5MjU0OTU0OS00
YmRlLTRmMDYtYWMwNC1jZThiZjg5OGRiYWEpOg0KICAgIE1ldGhvZCA2IChGYW5fR2V0X1RhYmxl
LCB0YWtpbmcgdHdvIHplcm8gYnl0ZXMpIGFuZCBNZXRob2QgNQ0KICAgIChGYW5fU2V0X1RhYmxl
LCA2NC1ieXRlIGJ1ZmZlciB3aXRoIHRoZXJtYWwgbW9kZSBhdCBieXRlIDAsIEZTSUQ9MCBhdA0K
ICAgIGJ5dGUgMSwgbGVuZ3RoIGF0IGJ5dGVzIDIuLjUsIGFuZCAxMCBzcGVlZCB2YWx1ZXMgYXQg
b2Zmc2V0cyA2KzIqaSkuDQoNCk9uZSBjcml0aWNhbCBzYWZldHkgZGV0YWlsIG9ic2VydmVkIG9u
IGhhcmR3YXJlIChlLmcuIExQQ041OVdXLCBRN0NOKToNCnRoZXNlIGZpcm13YXJlcyBpbnRlcnBy
ZXQgdGhlIDEwIHRhYmxlIGVudHJpZXMgYXMgZGlzY3JldGUgbGV2ZWwgaW5kaWNlcw0KKDEuLjEw
KSBpbnRvIExFTk9WT19GQU5fVEFCTEVfREFUQSwgTk9UIHBlcmNlbnRhZ2VzICgwLi4xMDApLiBX
cml0aW5nIGENCnBlcmNlbnRhZ2UgdmFsdWUgYWJvdmUgMTAgY2FuIHRyaWdnZXIgYW4gaW1tZWRp
YXRlIHRoZXJtYWwgcG93ZXItb2ZmLCBhbmQNCmZpcm13YXJlIGVuZm9yY2VzIHBlci1wb2ludCBt
aW5pbXVtIGZsb29ycyAoMSwxLDEsMSwxLDEsMSwxLDMsNSkuDQoNClF1ZXN0aW9ucyBvbiBhcmNo
aXRlY3R1cmUgYW5kIEFCSToNCiAgLSBTaG91bGQgTEVOT1ZPX0ZBTl9UQUJMRV9EQVRBIGJlIGFk
ZGVkIGFzIGEgbmV3IGNvbXBvbmVudCB0eXBlIGluDQogICAgd21pLWNhcGRhdGEuYyAoYWxvbmdz
aWRlIExFTk9WT19GQU5fVEVTVF9EQVRBKT8NCiAgLSBTaG91bGQgV01BQiAoOTI1NDk1NDktLi4u
KSBsaXZlIGFzIGEgc2VwYXJhdGUgV01JIGRyaXZlciAoZS5nLg0KICAgIGxlbm92by13bWktZmFu
KSBib3VuZCBhcyBhIGNvbXBvbmVudCwgb3IgZXh0ZW5kIHdtaS1vdGhlci5jPw0KICAtIEZvciB1
c2Vyc3BhY2UgQUJJLCBpcyBod21vbiBwd20xX2F1dG9fcG9pbnRbMS0xMF1fcHdtIChtYXBwZWQg
c2FmZWx5DQogICAgdG8gbGV2ZWxzIDEuLjEwLCBnYXRlZCBvbiBDdXN0b20gbW9kZSArIHZhbGlk
IExFTk9WT19GQU5fVEFCTEVfREFUQSkNCiAgICBhY2NlcHRhYmxlLCBhbmQgaXMgdGhlcmUgYSBw
cmVmZXJyZWQgd2F5IHRvIGV4cG9zZSB0aGUgcGVyLWxldmVsIFJQTQ0KICAgIGxhZGRlciB0byB1
c2Vyc3BhY2UgKG9yIHNob3VsZCBod21vbiBleHBvc2UgUlBNIGF1dG8tcG9pbnRzIGRpcmVjdGx5
KT8NCg0KV2UgYXJlIGhhcHB5IHRvIGltcGxlbWVudCwgaGFyZHdhcmUtdGVzdCwgYW5kIHN1Ym1p
dCB0aGUgcGF0Y2hlcyBvbmNlIHdlDQphbGlnbiBvbiB0aGUgZGlyZWN0aW9uLg0KDQpCZXN0IHJl
Z2FyZHMsDQpTdG9uIEppYQ0K
