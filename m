Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797664855;
	b=0eGYiJMYpPkyeybdMmfqQ3RKiKBPMF5XP+IO1XCF/nXQYH5QXBVNMaWYXh2ZqD42WBZk
	 0/lHM26RB1Zir+9pgNnzbUB+Z359EhRu/j2PWRle4RGtk9P/sqGS5JwWrEoOFUKWHHlQw
	 YypPU5T3q62il3SrOYpoX4oQZJ8WDfKw7peBQIqWOWKhKxCFhQBOP36H12NMjSfJCkYDl
	 yr8SYO8wTiovtflVfxwou/Thx4ZrpIN30TJZtYt+ZBDamMhCPZdEJ76J2G8SwaXzYKbqm
	 6dAr7Myoapwzo5UHKvDKUNwat73+9j7nL19KKZyjvojZ8DF6F/6Yf1B8JIB6FP20r1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664855;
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
	bh=nWnXWo+rHaarstW7tBczMnBlx4FeIQsLahWOQWLdoYs=;
	b=WgXFqtlnAxXabqeX3R7UKiHoGp5+O/97q5AraYT2j6q0C11UXiAk4IKpotT1+kz6v39L
	 O4gtYmHGvdbmKRud6UCynZAxNJ2KSNzD7dQI70lG44T59DQmftythtLcloCiV31SnMoYl
	 jpDKe83Aog177KhlxhENKLa+nLcuYJDBqOC5Fy+9AoABq0WAtYVh5iyAljPWIiQmM1Dcu
	 tL/jjM09dFl/RcXRwegibwPa+iRTEKdw22fY2dj5UZ3QxwgBD5ao7HvxqNSYfSnzql/WU
	 d1X2UCd9BjU/Gz7gGl8G1cWWXcz7G5Lqsu5pyCAgqVrqf18B76CGPTFi6MSE/U0wQXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oUlnL7nJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.32
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011032.outbound.protection.outlook.com [52.103.43.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6EC606A32D;
	Sat, 19 Dec 2026 07:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oUlnL7nJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=epTO2XECEq5Ir0ApnHp+LnCa2xxmFaZ2moqTpBvHtWE+/d6Zonr5DZmvEcAfUI0HD5wvMDA2Qc9APtO9zEig9BAUvfaIbl2ifRGu9YkYzz/ySiUff430b5NJ6URBwhrp0FoL63Nsntxk0IdDU8qvH1aSohMN++o8ofL9FMo2BohaX8z1gflV0JmW5YKzjiclvYlENSSQ7kpscRBnowdEi6Z8ob5KCwKZS+lk4jbEx/GuTuk7Ae4YteKJXLeQbv/ojzDWAImxOlZDCDWpRfmBKkEKeeIh3/GYh+yTTQRuVd/LOLI4TLLwsEjvkDu52zbQyteyTC82GMmmqVsU9jKbjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nWnXWo+rHaarstW7tBczMnBlx4FeIQsLahWOQWLdoYs=;
 b=Qj7G/qmgvVmOHjd+kqbp86uKJTnkD7GnFUUL/CAAQSMLhdkJY7a49WckOshRl32k/LCaCrt8W232Ojq/UYdDXORzrlt9dTdQd/FvOSVYqLLZvd8p5dzMyfGSP6kLk3RTD4G1z+UjpUApM7vcgiivd8CCywSA3KXh+JMraqK3/GN7l1I/DrtqDkEJUiskG8FsgD4kv/qPnUkA08JbOIBIXAMiEbJZ4tWwTL5RX0jNEvm+sbMoDwtLO8GdTscJyvhkRC0yQ64jZ8n+mMidqgB9QCc6eCKcyRlhoPCMdH7XtfIBerC6945uJmLZ2vtW0EQ9iIFwBorVNwN0iN16JpNnRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nWnXWo+rHaarstW7tBczMnBlx4FeIQsLahWOQWLdoYs=;
 b=oUlnL7nJM2bJRlzkRzxtBsZuaO5aseLsdut7d2/yrD2zbvvYCHGbdQb3S8cmWR/0mSuppX6mYs91YIs05lFEK5R70fhnERpvy3iIGd4VBzeDp632X3t3MaLtYM+A9C6uoeF5lUt6f8zKwQNqPwtUQBhP9IYH+bE2x5HAKSgQcATSl/MXB+/A1Jirwwjwaayj+qOmlIq58ag7rsFgd2j+suGj1pRcFXJ3asY1z7Qhiiv/QZcUaWWxQpuSXfZ0tZVb72uezJCz6ChsepxWcUfGiKV3P+oXUNu41cJP27Se//yh4uUF/hfU6MDviooE1RsaeiDwMDH/jz6+w8mrWY73pQ==
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com (2603:1096:400:1ea::9)
 by OS9PR01MB17914.jpnprd01.prod.outlook.com (2603:1096:604:447::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Sat, 19 Dec
 2026 07:20:50 +0000
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1]) by TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1%5]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 07:20:50 +0000
From: Jia Ston <ston.jia@outlook.com>
To: Rong Zhang <i@rong.moe>
CC: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Punnay Sharma
	<punnaysharma805@gmail.com>, Aditya Dash <mradityadash@gmail.com>, Mark
 Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"
	<derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>,
	=?utf-8?B?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve
 support
Thread-Topic: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
Thread-Index: AQHdjrXRPwQGb/Otu0GZmukBbpaEOLdi+nCAgAAMjoCAAEvPgIAAoqkA
Date: Sat, 19 Dec 2026 07:20:50 +0000
Message-ID: <179766483640.696560.5163132851603718041@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
 <179761362567.524388.7867011146823368110@outlook.com>
 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
In-Reply-To: <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB10038:EE_|OS9PR01MB17914:EE_
x-ms-office365-filtering-correlation-id: ab80bf69-ecd0-47b3-4a77-08df5da09bef
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|38102599003|8060799015|8062599012|24021099003|31061999003|25010399006|15080799012|19110799012|51005399006|440099028|3412199025|102099032|18061999006|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?QjBVUWFTN1liNGZib2Z3ZEh2WDdwNGRlWmhSZFdsQk0zMzdIQ1hGR045K1Rn?=
 =?utf-8?B?b1dvdDBOYTBtVE14eWk5MVA4QUtEN1FtSEJMSlFQZ0hVdzMyL1Zkc29XVm5G?=
 =?utf-8?B?L3Z3WkZTTDVYc01aTWhjdjdGeE0wN0FMaENtV2ZPc09FSE9mYmltZ1FSYzEr?=
 =?utf-8?B?cWdEU0lXa0hVNGNLYjArNEtGemd0eDgxeXlWVXY2NW0rTklBbll1T3RaS202?=
 =?utf-8?B?a1JWV09zQ3ZXS0hCaFlydXJueTVJUXpxV2trTDl5L0ZpNFFmMFNaelhFbUxv?=
 =?utf-8?B?YWxkOGlobjVwSnBqTlRFVXFSbUxpc2JpRlBmckxnWjZJQ3dMclk2NFVTWjhG?=
 =?utf-8?B?Y3FRV1lHNzZidk5hNnQ3ZytGQklDZS9zbk81RncybDJiTzRsSmh1LzByQ2tt?=
 =?utf-8?B?dnljd21FUDQ5Tk9Mb2NBMWtMQzVoZEU4Q3BPQndQbFAzdGlKUWNYRE9GMFR6?=
 =?utf-8?B?a0VEWHc1V0ZBU0N4MnlySExuc1k3allJYXBScE1Gc2VNVGRYNG5tYWNOZXlE?=
 =?utf-8?B?UkFIMm9QbU1FRGJ4UUM2Mmg2ait1bGIwM2F3L3ZQVHl2Q0N3cWxRRGtPMmpx?=
 =?utf-8?B?UFRSbytCUWtROVZtUWNIcU01b281Y2Y0dTJ5VlIrNTJUY1FpNW1qNkZQUHBx?=
 =?utf-8?B?NGE5aGZLWGRCL0xDRmJ1MWlJQklqL0E5MEN6dEhDeVF4ZU1KNThmMjhPeThk?=
 =?utf-8?B?dm1XdTBBWC9rQThmcGJ3bDZPYUlYa2VpNGlsZ29hQ0JjSHZZTGg1OTNESWRU?=
 =?utf-8?B?d2JOSnFUNndDRzM2VHhPRlJsRmJ4NFNIdU5UcXJ0WExzY3RqMlR2Zi9xeS9q?=
 =?utf-8?B?Vnp0ZS91MkxHM3c3ajZZYWNPMVNCdERXTHJrM3VlL3N1bkxIRXVjY1pjSW1t?=
 =?utf-8?B?RnBiQzZzdTdQMllEV2ZiME40bExVQjdZeGlJV2ZGQWJGK2xZWmRacGtXTFZE?=
 =?utf-8?B?STlZNnlVd1ZoS1dBa0hFMjVSaEFoaWtUYklLNzVOWFpFN3cyQUlHZmlWd1do?=
 =?utf-8?B?VDMyNVVPNUJUZVZEazZjOHh0ck03VHNUOGZxY2Q1ZnRVSzRTakRIYWtLODVm?=
 =?utf-8?B?QWx3a25FZkkvRmxRU2N3L1UweWtQQTN0QUdFZGYwa3pBZkYrTGZWdXNoODIx?=
 =?utf-8?B?TnB5UW9jK1N1anpkVzBqbmlzNk1XaHZ0OUNsTExpeG1LNWJiZUhKVlJOelQ5?=
 =?utf-8?B?aERPQ2lsUkl6eDQ2YnlXMFNkUE1IOGpZWlFXSW1XU0IvN0xCOXA1ZWtVV0VR?=
 =?utf-8?B?UU5JQWRUVVltbDR1NWRpN1V5cGRzM05xNW0zMnBaWkxWMWtGakIybkJkZndK?=
 =?utf-8?B?NzA4T1h2N0pWMFlyZVBGcVI0aFUzSndhZkN5NFNaYnJYclRxNDlYQnBSVGk0?=
 =?utf-8?Q?QGj3z3S3khJCgk6WAGuGI/loeeYR8Iok=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eVc2RjJzck5UelowVVh5Q2FlUDFDcVQ4a0RvbUR4VTBRWC9MWit4cEZkOExI?=
 =?utf-8?B?a1FxbEI2ZlNhRExLRUFpa1ZwaWVhdTFjSGVDempBSTNTNTV6dGJNMldDNHhN?=
 =?utf-8?B?Zk5JdUE3MW5Wb25hN0pvMlA0ZEtmTjdlRGlxMWpQaG1FNnllR29vWXRxVmxK?=
 =?utf-8?B?UFZoUWZDeTVJcEd6cDUra04vV0JDWGFkMGlzQjdpcUF4Y0wvTG03eXphL0hx?=
 =?utf-8?B?UXBPTDZIbXMrVFBiVjB0L3RpU0FibDl2dEQ2RWRENlBqRjJXZy9BaFNzTkZY?=
 =?utf-8?B?TFZsQ2NDMTUwZkdGWnFIN0dOK0pXeE5qc0pUVlJqbmJjYmYxYTI5bkZKem1o?=
 =?utf-8?B?NFFuZTZNUWErZk1oR3NIT1g2cDZLRzI3V1lWWmcrM2pjWk1zcktOdURrc0VX?=
 =?utf-8?B?TGg3TGJkN2E5S1lsRTVWL2ZtQng2QmR2Q05aY1FMU2plSnFBK3Zxb1ZYYjNa?=
 =?utf-8?B?NW1CT1NibGxUa1FSUHo2UFRMa01nSEFMTDA5czJVbU5vM1RYalQyT3c0dExY?=
 =?utf-8?B?UUNkZkRlcmV5Y01pMXA2dUZnbkJpa1lCSUc3Q3J6T0ZZSUpJazBaTTBBY0lV?=
 =?utf-8?B?M21hZVZQbmJQWjY4OWRwUmM0S2wvbkRCdlRZYnI3SmFLZjJhMkNVSWRvc3Ni?=
 =?utf-8?B?Y0xrTEJXM0ZYb1lESTNXN2d6WGl3OUtCaGs5OTAzTmlQajRBWC9aNWRMZFRY?=
 =?utf-8?B?VStLaTlYUzZKeHZpcnJWVVVpdDROOXFSYTNYYXpqZ3l6TlhaZmpFS3p4Nzlh?=
 =?utf-8?B?emFCcmhhdkZDQWZQdnpwMlU4ZXJ1VEtLa1VucEdreUdQWU9uSzRGeWRxZEV4?=
 =?utf-8?B?SFRQazk2UitRSURub1hFczlqNzhud253b1pPdytYVndab3VHR2xJREJKdWZs?=
 =?utf-8?B?Z09nNVozQU43eWlrang0Y3NBR3NCVjhPV3FTMktkNk9TMW4xOGVDRXBTa3lI?=
 =?utf-8?B?Y3R5R3B5Rnp6QTY5T01aSDlZY1U5dmZTbVpnN3JnejMxS3BTQ3RXQysxUzlw?=
 =?utf-8?B?NnlyYU15Y1Jmemdod0pXS1BGamF2eHArNXVBbWZLU3NlSnh5YWNlV21HMHJl?=
 =?utf-8?B?N3pDU1JpdXBoU1FlckE4dzgzdE16WG1qK3NTWlo2bEMwcEN5b3hXVHY0UHhY?=
 =?utf-8?B?Y3g2V2lXODhEaTVqaHkzTnBsS2RqKzZPRUh2NmFkVUVHVnluSW1QQ2JOcHpr?=
 =?utf-8?B?ZStIV2RwekU0a0ZFTEVHNzJxZW9DdUlsY2xnSnlHVG4yaXcxMnU2Zmp3c05S?=
 =?utf-8?B?eFdjaGNhY2pNMXJURkRTeFk2R0JKR0ZIQ0hXZDVkZ2phdUh3UUpOeEk2V0VN?=
 =?utf-8?B?emxzcTQrV00vdnJvTFRzMHY1UUs3WXBNTXEzNlZGRVA5SFMwZ1JETGdmc0hH?=
 =?utf-8?B?TWdEZ0NNWmhqM04vQUxVbzBQQWZMMlRaUHlzZDl3MFQwRUQzek0vcGRSZllo?=
 =?utf-8?B?dStFeVV3WlM2TFFIL3E2L3hUcm94UEttWXVUOHp5M2sraE84aXA0bjg0NlhC?=
 =?utf-8?B?NTQ4TVhXSytzVU4valhBNEdiTlJmcEJZVGo1NG53aWdaNFhXajRzTlhjRDVH?=
 =?utf-8?B?VDVGdFBib0Y0SXdZZXFXay9TSExXZXE2WlRwUjhQYUNFblpJajRxT0lhalE4?=
 =?utf-8?B?R0IvYkEvSCtBcW5SZ2Rjc09nMmNiUHh0YjRQMFVoRkdBOWVyaTdFNXBNTEdY?=
 =?utf-8?B?Z3pseC9UYldCeUdFTEtSVitVQWtpYWFndFJZdDM5MC9xTW5OVnVwWWliRlZn?=
 =?utf-8?B?N3N1d1BROGRDdURibVYrNDY4bVlSZEpVT0tOZy9KNmMwc3RLbnY3VjdkdE1K?=
 =?utf-8?Q?pm4vSOUuInGBkUZJO/pmKTihXmFl3MNPTNIww=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A7960ADBDA26B643B5CA920AE7DD9514@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ab80bf69-ecd0-47b3-4a77-08df5da09bef
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 07:20:50.1636
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB17914

SGkgUm9uZywNCg0KT24gU2F0LCAyMDI2LTEyLTE5IGF0IDA1OjM4ICswODAwLCBSb25nIFpoYW5n
IHdyb3RlOg0KPiBQdW5uYXkgcHJlZmVycyBmaW5pc2hpbmcgYSBzZXJpZXMgZm9yIHJlYWQtb25s
eSBhdXRvIHBvaW50IGNoYW5uZWxzDQo+IGZpcnN0LCBbLi4uXSBidXQgSSdkDQo+IHJlY29tbWVu
ZCB5b3UgY29vcmRpbmF0ZSB0b2dldGhlciAobm90IG5lY2Vzc2FyaWx5IG9uLWxpc3QpIGR1cmlu
ZyB0aGlzDQo+IHBlcmlvZC4NCg0KV2lsbCBkby4gSSdsbCB3cml0ZSB0byBQdW5uYXkgYW5kIFZs
YWR5c2xhdiBkaXJlY3RseS4NCg0KPiBIb3cgbWFueSBtb2RlbHMgaW4gdG90YWwgc3VwcG9ydCBj
dXN0b20gZmFuIGN1cnZlPyBJcyAyNCBhIG1ham9yaXR5PyBJJ2QNCj4gbGlrZSB0byBzZWUgYSBw
cm9wb3J0aW9uIG9mICJxdWlya3kiIGRldmljZXMgdG8gIm5vbi1xdWlya3kiIG9uZXMsIHNvDQo+
IHRoYXQgd2UgY2FuIGRlY2lkZSBpZiB3ZSBzaG91bGQgaW52ZXJ0IHRoZSBkZWZpbml0aW9uIG9m
IGEgcXVpcmsuDQoNCmxlZ2lvbi1sYXB0b3AuYyBoYXMgNjkgbW9kZWwgZW50cmllcy4gMzggb2Yg
dGhlbSB1c2UgTEVOT1ZPX0ZBTl9NRVRIT0QNCmZvciB0aGUgZmFuIGN1cnZlIGFuZCAzNSB1c2Ug
dGhlIE90aGVyIE1ldGhvZCBmdWxsLXNwZWVkIHN3aXRjaA0KKDB4MDQwMjAwMDApLiBUaGUgMjQg
YXJlIG91dCBvZiB0aG9zZSAzNS4NCg0KVGhlIG90aGVyIDExIGFyZSBub3Qga25vd24gdG8gYmUg
bm9uLXF1aXJreSwgdGhvdWdoLiBUaGV5IGFyZSBqdXN0IG5vdA0KZmxhZ2dlZDogbm9ib2R5IGhh
cyByZXBvcnRlZCB3aGV0aGVyIGZ1bGwgc3BlZWQgd29ya3MgdGhlcmUgb3V0c2lkZQ0KY3VzdG9t
IG1vZGUuIEkgY2FuJ3QgbmFtZSBhIGZpcm13YXJlIHdoZXJlIGl0IGlzIGNvbmZpcm1lZCB0byB3
b3JrIGluDQpiYWxhbmNlZCBvciBwZXJmb3JtYW5jZS4NCg0KVGhlIDI0IHdlcmUgbm90IGFsbCB0
ZXN0ZWQgZWl0aGVyLiBUaGUgbGltaXRhdGlvbiB3YXMgc2VlbiBvbiBoYXJkd2FyZQ0Kb24gYSBm
ZXcgKGUuZy4gTlJDTjIwV1csIFE3Q04sIFFOQ04pLCBhbmQgdGhlIGZsYWcgd2FzIHRoZW4gYXBw
bGllZCB0bw0KZmlybXdhcmVzIHdob3NlIEFNTCBsb29rcyB0aGUgc2FtZS4NCg0KU28gY3VzdG9t
LW9ubHkgbG9va3MgbGlrZSB0aGUgbm9ybWFsIGJlaGF2aW91ciB0byBtZSwgbm90IHRoZSBxdWly
ay4NCg0KPiAtIG5vdCBlbmZvcmNpbmcgdGhlIGxpbWl0YXRpb24gdG8gdGhlIGh3bW9uIGF0dHJp
YnV0ZXMgYXQgYWxsLCBhcyBsb25nIGFzDQo+IHRoZSB3cml0dGVuIHZhbHVlcyBzdXJ2aXZlIGFj
cm9zcyBkaWZmZXJlbnQgbW9kZXMgKEkgZ3Vlc3MgdGhpcyBpcyB0aGUNCj4gY2FzZT8pDQoNCldo
YXQgd2UgaGF2ZSBzZWVuIGlzIHRoYXQgb3V0c2lkZSBjdXN0b20gbW9kZSB0aGUgZmlybXdhcmUg
YWNjZXB0cyBhbmQNCnN0b3JlcyB0aGUgYml0LCBidXQgdGhlIGZhbnMgZG8gbm90IGNoYW5nZS4g
VGhhdCBhZ3JlZXMgd2l0aCBWbGFkeXNsYXYncw0KcmVwb3J0IG9uIExaQ040NVdXLiBXZSBoYXZl
IG5vdCB0ZXN0ZWQgd2hldGhlciBhIGJpdCBzZXQgaW4gYmFsYW5jZWQNCnN0YXJ0cyB0byBhY3Qg
YWZ0ZXIgYSBsYXRlciBzd2l0Y2ggdG8gY3VzdG9tLCBiZWNhdXNlIG91ciBkcml2ZXIgcmVqZWN0
cw0KdGhhdCB3cml0ZS4gVmxhZHlzbGF2J3MgZGVzY3JpcHRpb24gc3VnZ2VzdHMgaXQgZG9lcy4N
Cg0KSSB3b3VsZCBsZWFuIHRvIG5vdCBlbmZvcmNpbmcuIEl0IG5lZWRzIG5vIHF1aXJrIHRhYmxl
IGluIGVpdGhlcg0KZGlyZWN0aW9uLCBhbmQgdGhlIGh3bW9uIGNvZGUgc3RheXMgaW5kZXBlbmRl
bnQgb2YgbGVub3ZvLXdtaS1nYW1lem9uZS4NCg0KPiBGaW5lLiBMZXQncyBjb25zaWRlciB0aGlz
IGJlaGF2aW9yIHRoZSBnb2xkZW4gc3RhbmRhcmQgYW5kIGRlZmluZSB0aGUNCj4gb3RoZXJzIGFz
IHF1aXJrcy4NCg0KWy4uLl0NCg0KPiBJZiB0aGUgdW5pdCBpcyB1bmtub3duIGR1ZSB0byBhIG1p
c3Npbmcgb3IgaW52YWxpZCBMRU5PVk9fRkFOX1RBQkxFX0RBVEEsDQo+IHdlJ2QgbmVlZCB0byBo
aWRlIGF1dG8gcG9pbnQgY2hhbm5lbHMgdW5sZXNzIGEgcXVpcmsgdGFibGUgZW50cnkgb3INCj4g
bW9kdWxlIHBhcmFtZXRlciBoYXMgc2VsZWN0ZWQgYSB1bml0Lg0KDQpBZ3JlZWQgb24gYm90aC4N
Cg0KPiBUaGVuLCB3aWxsIHdyaXRpbmcgKDEsMSwxLDEsMSwxLDEsMSwxLDEpIHRyaWdnZXIgYSB0
aGVybWFsIHNodXRkb3duPyBJZg0KPiBub3QsIHdlIGRvbid0IG5lY2Vzc2FyaWx5IG5lZWQgdG8g
ZW5mb3JjZSB0aGUgc2FtZSBjb25zdHJhaW50IEkgZ3Vlc3M/DQo+DQo+IElPVywgd2h5IExMVCBl
bmZvcmNlcyBpdD8gSWYgdGhpcyBvcmlnaW5hdGVzIGZyb20gTGVub3ZvJ3Mgb2ZmaWNpYWwNCj4g
dXRpbGl0aWVzIHdlIHNob3VsZCBtaW1pYyBpdCwgb3RoZXJ3aXNlIHdlIGNhbiBmb3JnZXQgYWJv
dXQgaXQgYXMgbG9uZyBhcw0KPiBpdCBkb2VzIG5vIGhhcm0uDQoNCkkgZG9uJ3Qga25vdywgb24g
Ym90aCBjb3VudHMuDQoNCkFzIGZhciBhcyBJIGtub3cgbm9ib2R5IGhhcyB0cmllZCBhbiBhbGwt
b25lcyB0YWJsZSwgYmVjYXVzZSBvdXIgZHJpdmVyDQpyZWZ1c2VzIGl0LiBUaGUgcG93ZXItb2Zm
IG9uIExQQ041OVdXIGNhbWUgZnJvbSBhbiBvdXQtb2YtcmFuZ2UgdmFsdWUNCig1MCksIG5vdCBm
cm9tIGEgbG93IG9uZS4NCg0KTExUIGhhcmRjb2RlcyB0aGUgdGFibGUgaW4gR29kTW9kZUNvbnRy
b2xsZXJWMi5HZXRNaW5pbXVtRmFuVGFibGVBc3luYygpDQp3aXRoIG5vIGNvbW1lbnQgb3IgcmVm
ZXJlbmNlLCBzbyBJIGNhbid0IHRlbGwgd2hldGhlciBpdCBtaXJyb3JzDQpMZW5vdm8ncyBvd24g
c29mdHdhcmUuIFdlIGNvcGllZCBpdCBhcyBhIGNvbnNlcnZhdGl2ZSBkZWZhdWx0Lg0KDQpXaGF0
IHRoZSB0YWJsZSBkb2VzIGlzIGNsZWFyIGVub3VnaC4gTGV2ZWwgMSBpcyB0aGUgYm90dG9tIG9m
IGVhY2ggZmFuJ3MNCmxhZGRlciwgYW5kIG9uIHNvbWUgZmlybXdhcmVzIHRoYXQgaXMgMCBSUE0g
KGUuZy4gVDJDTjMzV1cpLiBBbGwtb25lcw0Kd291bGQgaG9sZCB0aGUgZmFucyB0aGVyZSBhdCBl
dmVyeSB0ZW1wZXJhdHVyZS4gVGhlIGZsb29ycyBvZiAzIGFuZCA1IG9uDQp0aGUgbGFzdCB0d28g
cG9pbnRzIGtlZXAgdGhlbSBzcGlubmluZyBhdCB0aGUgaG90IGVuZC4gSSBoYXZlIG5vdCBzZWVu
DQppdCB0ZXN0ZWQgd2hldGhlciB0aGUgRUMgb3ZlcnJpZGVzIGEgdGFibGUgdGhhdCBpcyB0b28g
bG93Lg0KDQpVbnRpbCBzb21lb25lIGNoZWNrcyBMZWdpb24gWm9uZSBvciB0ZXN0cyB0aGlzIG9u
IGhhcmR3YXJlLCBJIHdvdWxkIGtlZXANCnRoZSBmbG9vcnMgd2hlbiB3cml0ZSBzdXBwb3J0IGNv
bWVzLg0KDQo+IEhtbSwgSUlVQyB0aGlzIGltcGxpZXMgdGhhdCBzdWNoIGRldmljZXMgZG8gbm90
IHByb3ZpZGUgcGVyLWZhbiBjb250cm9sLg0KPg0KPiBJbiB0aGlzIGNhc2Ugd2Ugc2hvdWxkIG9u
bHkgZXhwb3NlIHB3bTFfYXV0b19wb2ludCogYW5kIHVzZSBpdCB0byBjb250cm9sDQo+IGFsbCBm
YW5zLCBsaWtlIFZsYWR5c2xhdidzIGZhbiBmdWxsIHNwZWVkIHBhdGNoIGRvZXMuDQo+DQo+IFdl
IGNhbiBjYWxjdWxhdGUgdGhlIG1lYW4gb2YgYWxsIGZhbnMnIFJQTXMgcGVyLWxldmVsIGFuZCBl
eHBvc2UgaXQgdG8NCj4gcHdtMV9hdXRvX3BvaW50WF9wd20uDQoNClllcywgdGhhdCBtYXRjaGVz
IHRoZSBmaXJtd2FyZS4NCg0KT25lIHRoaW5nIHRvIGtlZXAgaW4gbWluZCBmb3IgdGhlIG1lYW46
IHRoZSBsYWRkZXJzIGNhbiBkaWZmZXIgYSBsb3QNCmJldHdlZW4gZmFucy4gT24gU01DTjE5V1cg
KExlZ2lvbiBQcm8gNyAxNkFGUjEwSCwgdGhyZWUgZmFucykgbGV2ZWxzDQoxLi4xMCBzcGFuIDE3
MDAuLjUyMDAgUlBNIG9uIGZhbiAxLCAxNzAwLi41NDAwIG9uIGZhbiAyIGFuZCAxNTAwLi42NTAw
DQpvbiB0aGUgc21hbGwgdGhpcmQgZmFuLiBPbiB0d28tZmFuIG1vZGVscyB0aGUgbGFkZGVycyBh
cmUgY2xvc2UsIGUuZy4NCjQ0MDAvNDYwMCBSUE0gYXQgbGV2ZWwgOSBhbmQgNTQwMC81NDAwIGF0
IGxldmVsIDEwIG9uIEtXQ041NFdXLg0KDQo+IE9UT0gsIGRvZXMgYW55IGRldmljZSBoYXZlIHBl
ci1mYW4gbGV2ZWwgdGFibGVzPw0KDQpOb3QgdGhyb3VnaCBMRU5PVk9fRkFOX01FVEhPRCBpbiBh
bnl0aGluZyB3ZSBoYXZlIHJlYWQuIFRoZSBwYXlsb2FkIGhhcw0KYSBmYW4gSUQgYnl0ZSwgYnV0
IHRoZSBBTUwgZWl0aGVyIGlnbm9yZXMgaXQgb3Igd2Ugb25seSBldmVyIHNlbmQgMCwgYW5kDQp0
aGVyZSBpcyBvbmUgRUMgdGFibGUgZm9yIGFsbCBmYW5zLiBQZXItZmFuIHNwZWVkcyBleGlzdCBv
bmx5IGluIHRoZQ0KRUMgUkFNIGN1cnZlIG9mIHRoZSBvbGRlciBwcmUtV01JIG1vZGVscywgd2hp
Y2ggaXMgb3V0IG9mIHNjb3BlIGhlcmUuDQoNCk9uIHRoZSB3b3JkaW5nOiBmYWlyIHBvaW50LiBJ
IGRvIHVzZSBhbiBBSSBhc3Npc3RhbnQgdG8gc2VhcmNoIG91cg0KZHJpdmVyIG5vdGVzIGFuZCB0
byBoZWxwIGRyYWZ0IHRoZXNlIG1haWxzLiBUaGUgbnVtYmVycyBhYm92ZSBhcmUNCmNvdW50ZWQg
ZnJvbSBsZWdpb24tbGFwdG9wLmMuDQoNClRoYW5rcywNClN0b24NCg==
