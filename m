Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613643;
	b=LDEqS7oL/1SKt2Jnoc+KB2zDSCjWoeaO76l09FavwMD4sSe3lZ82ByUkNJRlyoMq5F61
	 BPXZDaT5xhsb3aIov8wR6/whIWR00+KtCbk8vV8YE2G5Ive3DPBpfvj19PZdVtlKNUzSp
	 99u2k5EVnNAHnfL+P7Nq3vXWXjDdBm1ECgfWT30vJfZtDOuffiiNSoNpUuDLcXxmj7JDE
	 lNp5xcieC8tqN7RNC2j6mRueUjMWGvxoDbKbOUeHEoD1uHuKHCWuDFFk68aaf1iMAQV4n
	 ZP/1+x4Xgc4dpqWIcDPs5eSzwICo35tSOxXiwAxDXGQ1oibDM3F0vWOpFOw4fnxdQfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613643;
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
	bh=JiDTTDFnKAtApmfDtWvbHXkQ7m0viAKaqfHTfmEs7So=;
	b=bPGdbfVV/eq+51u95BU2IvlC8jHkHGQBJLBzXamEfo8cGiuy3RCqgi0Mqmlw7Qg8qfof
	 qF38s5dYqaJyYyo0McDApEeDnVhK5TQmYrGALtuDM9nJL9r8Z6J6wrhwSD8LHJZ9Rd3zS
	 2uD7c4EQvrNK/YbPH9MTvDfgI9fiJ8IKOBY+PpJKo997sNmufx8mH6FqKjMVz2l4PKCPQ
	 3ED/P+03t5k/eiaQT+XNBzRIIXM63g9KX6H3b8LPVPH7EczS9b9otEO3G/J1KN8Kiy4jV
	 +e6XLMLxXwjMJg5uJeXhDN1hS6WAPYwMMTjRhhUJZRxC4Gswigra3fPSxvzXhU7ANEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qzYtzAqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.18
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010018.outbound.protection.outlook.com [52.103.66.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D5F606A32D;
	Fri, 18 Dec 2026 17:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qzYtzAqH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hSIUqUmX2SzIt/tzsYS8L4NzktQ+acb+VI/Zw3Y4TtFsnEX1P5Bv/JsgGeYDEmbl3k9lbXE1VWuMDe2zUxMGqU+3oI2t3e3WX4sicdW45MK+1OlR+xT9feCtYUF5Ne0I3TqHiFsOlo58fBJ2Q4LDYbxJnPOnlls8se0IKGi2lfjHHhfr8iwUoTMwZCcf7TnqErPH0uF2DCB63poktYPIgltxX48sxKkmdkOa90R/PxkE9Yc6cCrolkK/u2eyU7uwS18HV/CSlq/pICsUtFQQlMpBYXxsztdzf4YloOX5YSrmnhzIBl8cuQBPL7XJCrhgcakkF8z+TOk5Ku3R8rzp1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JiDTTDFnKAtApmfDtWvbHXkQ7m0viAKaqfHTfmEs7So=;
 b=vuw+BkUWLDDzA0remX28SGPMfDkKJNEtr1xH2qvQPRvtC9ZydQGkN3YgcQLdEVqTo+ooYx5vGo5211V/rPb1BLuYxrm4KlewxjAstwLOpP1RWwbhua4sPaJnFoXCuH6konAJCv6bB6KGZMSy4UGKg7Hhz5L8qdk9i3vVcIz7nx1VqwDgnUwdayWmcZJkOQ6uhZWDzKZfO9kvOaW1w2cAl6U7XUio7j0TEWMYbJ3UMIlGIbn1KO88HJqY6H2Xcfjizj2FM6154bx22AIZjePhZmn32rqvGSSV2ko2yitlDNpWXJlAqcdNdxi0fnJQM1ToppYpwRNk0ab4Bxd4CZshRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JiDTTDFnKAtApmfDtWvbHXkQ7m0viAKaqfHTfmEs7So=;
 b=qzYtzAqHQBnEHZpSw9q4dd4y89uZ5vX7Eat8XtcYxFe89/HBGNUIm/50CWEHcs27e7PSPG5MokHXMJB64ApDX7juXWVA1lmp09+ETKa/nwul2crfQBF0QlP2ktyG0E3Yb9l/nsiSflx1WdurLlzPkKH52uvg440Rc5tCI9dk7Zn9pmAIBVSTTr1h3FLfqX5U3TJYcW2gcqy2HnCpk/ZhZfkWdXNS9gHijhVO1olqpGjzUijgJJsNWWifSYg47aUoJ1wLrbIGgqfxGwMnnSlJflJCZKrH+QhDswkajz6+8fvJ1eK4e35yEmyMXWhiF6vo1Ll1Euq+EJMSeWG6xN4Slg==
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com (2603:1096:400:1ea::9)
 by TY4PR01MB17342.jpnprd01.prod.outlook.com (2603:1096:405:358::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:07:18 +0000
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1]) by TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:07:18 +0000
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
Thread-Index: AQHdjrXRPwQGb/Otu0GZmukBbpaEOLdi+nCAgAAMjoA=
Date: Fri, 18 Dec 2026 17:07:18 +0000
Message-ID: <179761362567.524388.7867011146823368110@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
In-Reply-To: <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB10038:EE_|TY4PR01MB17342:EE_
x-ms-office365-filtering-correlation-id: 9b32a968-622e-4a64-87d0-08df5d295f6e
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|25010399006|51005399006|19110799012|8062599012|8060799015|38102599003|31061999003|12121999013|15080799012|25031999004|40105399003|1602099012|102099032|3412199025|4302099013|440099028|10035399007;
x-microsoft-antispam-message-info:
 =?utf-8?B?OVBwTjM5WGZYNDZvbkdIc2NVQ216TWxwNGpidzVYRFh0VTFYWnR1di9hM0U1?=
 =?utf-8?B?bGZSTGZTemM4RWJkUTdjUVRxZU5JTHVYazNuaG0xVnh6dkNadGZDVjB2UnFX?=
 =?utf-8?B?dHVXTTZsQVd1SUFxcDF6Z083QUEySGkva1pNSlUxTm1PU3paQU1STHNHcUFo?=
 =?utf-8?B?OHVNa2FNVDFyTnpKb016WjNnYzZlSzdneHRVbmdJOVZMZytDOWNpY2o5Q1ZP?=
 =?utf-8?B?Z3JUMmpBQlI3K3gwbVdxcmY5TVFBMGZWMGtlSDJlcERCYmhRNXlIcTZ6RkVZ?=
 =?utf-8?B?aUJYTWFRS0JVYnVHQkljOWIzZmdXL2VLdWRxd1ZuSzRCYUsxV3FrbktzWk5G?=
 =?utf-8?B?VkxFRXRxVUtoTlNyNXAvN1paZEZjdjdpNXE5bnNGdks4ME4xRFA5cmMvWTVo?=
 =?utf-8?B?ZDZKSTdmdFgvTWRpbUVzaUlpK3dhbVVZelN1WkxHZ25yUG5LS1hhTjVGY2lH?=
 =?utf-8?B?enczaG5Dbm5iMGZnUkNpaXVSTmpXZ2hqUkpIS1B1VG5PUUtFRTE1L0p5UFIy?=
 =?utf-8?B?b0k3UmhxL0xhSHVCS2xJN0VQRWNCUXkrUUJsYVlRVC9SSVZpV0tLeVI1V0Zk?=
 =?utf-8?B?NzAySm9MWEJ1YkVEV1N1QmVvVFlvYzFJZUJPVFNLcm9Eb1JybnRnNzJPSUFW?=
 =?utf-8?B?SFhOTS9paEFQWGo4WFQyazBuaFAvcTM1QWxRQnh3N3IzR3BKUFhCZzAzMU1l?=
 =?utf-8?B?MGJiaDVZRjhUMmlTTjNlclMwN09WUDl4cDhmTGdIQmhtbStENDJyMXNkMEox?=
 =?utf-8?B?RmdVbjd3b0kwYWdoZ1dlU01RTDlrWUQ1OFFQTC9ucXRiZ2c4bGlPeWpyNGdX?=
 =?utf-8?B?cE1CMWduOEVBYWgxVXhIQnk2OHMzN1hLYzVxeDJ3MytuVU52NW5iMm1MZ3lN?=
 =?utf-8?B?OURBbUpsRVdLUUYxTnJUaURQYjI1ZGd1b1p0aWZCWmZsYUd6ZkJoZklOZ2d4?=
 =?utf-8?B?a1plOHE0akFGK0Y0cXNrSUc2ZFh2Ujh3Y3Y2YTFTYlVQUkI5OXJVNzdxNmdO?=
 =?utf-8?B?Ti9KekpadFZIWEZtQWlrV1JYTkhsTFJFc3RUNzA0SGMzMm1LbXplYXQ3WlVN?=
 =?utf-8?B?UGlZalllWmpnVUlFYVRZRFY3RmZHWTNYUm5VMnVBRTlONWdZQzhhc0JlUDBH?=
 =?utf-8?B?QlBpeklkMjVETUFtYk00d09HSnVYKzdQYWFCeHIzOWNzcm9aR21aVVU1bTNX?=
 =?utf-8?B?N1E2a3NYZlZGc0M2T3BsSVp6ajdCMG4xbVNuV0YwdWFyUnNJbmFwZE16NHVO?=
 =?utf-8?B?VWpxVlJJOW9PbkpKelNRWldjUjIwQWF2MU4xQzN0dzIyU0ZycVIxWWJ3dXBZ?=
 =?utf-8?B?K3drVTkrb1V0b2dyWDI4bWRSZVEwZlVKRXVSbkFZNTVEN3VZQXlZMkpEZi9F?=
 =?utf-8?B?VmpycmFRb0N6WEIraUk4Y21MVVR0MGdjSjZkSkZ3NXpvR3ZJSDBGdy9hQlgy?=
 =?utf-8?Q?S8W5UXEd?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aE1HSXBodGxESC96VElyOEtlRzNocVdGOS8rQ0JDNmpCZm1jcjFSRzhMRVdQ?=
 =?utf-8?B?U08zUllObUE3bzI1N1ZrRjJxUHJYZWp0QTEvMERTYmNiOEhENGFlQlc0ZzBq?=
 =?utf-8?B?empUZXhOMzR1b20rYzZNU3FHNlNsWVJZR042Zjlmb1dxVmRiSGVSNEQ5b0pC?=
 =?utf-8?B?VFJUU2I2bFNUcllKK3l5Z2Urc3pqVjJwU3J4WDdDU2RRRDhaUXhCMWp3Z0Fx?=
 =?utf-8?B?amdobndRN1FtcUVjcDNrczh1ZVhPbVJPNU4xNHowN0huNmlib3I4MWt6SU9i?=
 =?utf-8?B?WXZtOXgwUWY5ODV0UXBsUHFPdVNQc1hGcEFkRWdhbldtZElxeHFmRmtCM21E?=
 =?utf-8?B?QU4zYWJwM2V2L0libnEzQzNXVmxmR1JCSXErRDU3WWJJTC9rM05qTGkrK0JQ?=
 =?utf-8?B?cGNyTFpTTFh6akloNzNUTmtKK3pXQmVXTWtJeUh0S3Y1VXY0ZXFnTUJORjRI?=
 =?utf-8?B?Z1ZLSWY3MTdxT3J2YkhxNkxRdGxnVU8vOVZzcWtPZjN2dmQzK2UvcTZ6NVlu?=
 =?utf-8?B?dmtvZ2ttOEdTN3VqZEdnTkMzbjM1UGhzdXpmWUZHcXFwaHBWWFpia3Jnb255?=
 =?utf-8?B?YzRzaE1nUzNFSEVwMWtQSm9VaG5IMzVGbnY0L2xDYmhJZWhUL1NCdnpzbm4x?=
 =?utf-8?B?QVZDNm5qZ0hXeVIxYjVsYktjeDZEOEZ5L2w4eUt0Z2I0Rlc4d1d6aU1VQk02?=
 =?utf-8?B?QWRpQi9Bekp1Ulh0N3V4UlNVWWM5Zit3dE92a096Zko5ZmFqelVCZzgyeG9x?=
 =?utf-8?B?bTJDYkxSZUMrdFFmaGFhWUNhVi9sS3VQRTRyczRWRk9LNGlKMVpmUWFXSnNG?=
 =?utf-8?B?L0l3TVR2UFdKTTZGbzJNMFNQR0NVMzhyQ3NHRlhEWGd6d0lEUmF6VG85eVp1?=
 =?utf-8?B?ZTFRUEdvQklxYi9Ock5Ia2hUVm1ySHJPS1c4MXFaSFdJaXFHYkR0ODA0OFlr?=
 =?utf-8?B?L0t2bDhjZnUxaHk2Q3ROTWgxS01CYjNYZFhvY0JOUXRFSXA3RDl3VGlhSmZk?=
 =?utf-8?B?SDFMYnNobCtCcmJFZEE4aDIwaFRVZlNMWFZiWlVGL1FQckR1VFhybWR1ZXBZ?=
 =?utf-8?B?S21NeWJkb2k0a1VtdFJWTEw0QmpuZWkxV3BMeTE2N3VEM2lQcGhmYTBWYzV5?=
 =?utf-8?B?T3hCd1o2TisvcTVrRkNZeFpMeTVFcllKNUl5NjVZRkpOWG05bWxWc1d4T3ZU?=
 =?utf-8?B?UzFvYkRtcy9TZnFqR0M4NVJqclp3cmhVRmxHeFBXVUdhelQ3WVY3dWViNGVy?=
 =?utf-8?B?NHVnOTAzVkwvUlVtQ2RVcjJHd1B0RHJxMVRkZVMzOWRZYVgyZ29LclZaMkFz?=
 =?utf-8?B?Zy9WbmN5Q1NUbkg1N2JuQzN4OCtyQjJIaHRkSVFLUG9JR1dlc1BqNm9WNzBx?=
 =?utf-8?B?VUlDZUVocmpJaUg3VHRjbGNlVFpERHpHTnpuQ3FyTThKOEdkQUFXdUM4bzgz?=
 =?utf-8?B?RmQ4TUYzNjRLOCs0NW9pVkZjRHNCc0ZkR1JqT1JEVEtWVEIxc3VCL0poa2hH?=
 =?utf-8?B?UkdWcllhZzVlS2FOR0gwb2hhYnJONnVwYk9PSFp3dzRkQTVmRDQ0bk5sV0FE?=
 =?utf-8?B?K2xuMFV3cXBUZFZ0SStINlVLbVJtYWw5TVVUeTNNVVlSWjJaYmNDWlJTZXdV?=
 =?utf-8?B?TWd3RlhrQ1JiMmZ1NFA4a1d4VEVTSmI5UnJabGZUSlovc0NONHlGSVRpQ2pP?=
 =?utf-8?B?Qk52S3Z2c3VYU0RGbDNXZ05tcFh1QUJJTUpaNkZWVWp0V0FRMFZyNytXZnZs?=
 =?utf-8?B?YlcrcTAyZW9vNXo0dEM0ekEyc3J4WDZSbGhlSnNoSFZWbE9KT3RnSG1EaG9I?=
 =?utf-8?Q?+TIAYNsvE9TWZMPZbp+keoJdEuplrBnCgFgkU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <43011D8DE159DC48A7C830D5F5E55ECF@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b32a968-622e-4a64-87d0-08df5d295f6e
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 17:07:18.5810
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17342

SGkgUm9uZywNCg0KVGhhbmtzIGZvciB0aGUgcXVpY2sgcmV2aWV3Lg0KDQpPbiBTYXQsIDIwMjYt
MTItMTkgYXQgMDA6MjIgKzA4MDAsIFJvbmcgWmhhbmcgd3JvdGU6DQo+IFBsZWFzZSBkbyBub3Qg
cmVmZXJlbmNlIGEgV01JIG1ldGhvZCB3aXRoIGl0cyBBQ1BJIG9iamVjdCBuYW1lLiBJdCdzIG5v
dA0KPiBndWFyYW50ZWVkIHRvIGJlIHRoZSBzYW1lIG9uIGRpZmZlcmVudCBmaXJtd2FyZS4gUmVm
ZXJlbmNpbmcgdGhlbSB3aXRoDQo+IE1PRiBjbGFzcyBuYW1lcyBpcyBwcmVmZXJyZWQuDQoNClVu
ZGVyc3Rvb2QuIEknbGwgdXNlIHRoZSBNT0YgY2xhc3MgbmFtZXMgKGUuZy4gTEVOT1ZPX0ZBTl9N
RVRIT0QpIGZyb20NCm5vdyBvbi4NCg0KPiBBRkFJSywgdGhlcmUgaXMgYWxyZWFkeSBvbmdvaW5n
IHdvcmsgZm9yIHRoZW0uDQoNClsuLi5dDQoNCj4gU2VlIHRoZSB0aHJlYWQgYXQNCj4gaHR0cHM6
Ly9tc2dpZC5saW5rLzIwMjYxMjE2LWZlYXQtbGVub3ZvLXdtaS1vdGhlci1mdWxsc3BlZWQtdjEt
MS0yZWFmNGVkYmNkMTZAZ21haWwuY29tDQoNClsuLi5dDQoNCj4gU2VlIHRoZSB0aHJlYWQgYXQN
Cj4gaHR0cHM6Ly9tc2dpZC5saW5rLzIwMjYxMjE0MDQ0NTQwLjIxNTI3NS0xLXB1bm5heXNoYXJt
YTgwNUBnbWFpbC5jb20NCg0KVGhhbmtzLCBhbmQgc29ycnkgZm9yIHRoZSBkdXBsaWNhdGU6IEkg
aGFkIG1pc3NlZCBib3RoIHRocmVhZHMgYW5kIGhhdmUNCnJlYWQgdGhlbSBub3cuIEknbGwgZHJv
cCB0aGUgcGxhbiB0byBzZW5kIG91ciBvd24gcGF0Y2hlcy4gQXMgSQ0KdW5kZXJzdGFuZCBpdCwg
dGhlIGZ1bGwtc3BlZWQgcGF0Y2ggd2lsbCBiZSBjYXJyaWVkIGluIFB1bm5heSdzIHNlcmllcywN
CnRvIGJlIHBvc3RlZCBhZnRlciB2Ny41LXJjMSwgc28gSSdsbCByZXZpZXcgYW5kIHRlc3QgdGhh
dCBpbnN0ZWFkLg0KDQpPbmUgZGF0YSBwb2ludCBvbiB0aGUgY3VzdG9tLW1vZGUgbGltaXRhdGlv
biBkaXNjdXNzZWQgdGhlcmU6IGl0IGlzIG5vdA0Kc3BlY2lmaWMgdG8gTFpDTjQ1V1cuIGxlZ2lv
bi1sYXB0b3AuYyBjYXJyaWVzIHRoZSBzYW1lIHF1aXJrICh0aGUgc3dpdGNoDQpvbmx5IHRha2Vz
IGVmZmVjdCBpbiBjdXN0b20gbW9kZSkgZm9yIDI0IG9mIGl0cyBtb2RlbCBlbnRyaWVzLiBTbw0K
ZG9jdW1lbnRpbmcgdGhlIGJlaGF2aW91ciB3aXRob3V0IG5hbWluZyBhIG1vZGVsLCBhcyB5b3Ug
c3VnZ2VzdGVkLA0KbWF0Y2hlcyB3aGF0IHdlIHNlZS4NCg0KPiA+IE9uZSBjcml0aWNhbCBzYWZl
dHkgZGV0YWlsIG9ic2VydmVkIG9uIGhhcmR3YXJlIChlLmcuIExQQ041OVdXLCBRN0NOKToNCj4g
PiB0aGVzZSBmaXJtd2FyZXMgaW50ZXJwcmV0IHRoZSAxMCB0YWJsZSBlbnRyaWVzIGFzIGRpc2Ny
ZXRlIGxldmVsIGluZGljZXMNCj4gPiAoMS4uMTApIGludG8gTEVOT1ZPX0ZBTl9UQUJMRV9EQVRB
LCBOT1QgcGVyY2VudGFnZXMgKDAuLjEwMCkuIFdyaXRpbmcgYQ0KPiA+IHBlcmNlbnRhZ2UgdmFs
dWUgYWJvdmUgMTAgY2FuIHRyaWdnZXIgYW4gaW1tZWRpYXRlIHRoZXJtYWwgcG93ZXItb2ZmLCBh
bmQNCj4gPiBmaXJtd2FyZSBlbmZvcmNlcyBwZXItcG9pbnQgbWluaW11bSBmbG9vcnMgKDEsMSwx
LDEsMSwxLDEsMSwzLDUpLg0KPg0KPiBXaGF0IGFib3V0IG90aGVyIGRldmljZXM/IERvIHRoZXkg
ZXhwZWN0IHBlcmNlbnRhZ2UgdmFsdWVzPw0KDQpJIGhhdmUgbm8gZGV2aWNlIHdoZXJlIHBlcmNl
bnQgaXMgY29uZmlybWVkLg0KDQpsZWdpb24tbGFwdG9wLmMgc3RhcnRlZCBvdXQgc2VuZGluZyBw
ZXJjZW50IHRvIEZhbl9TZXRfVGFibGUgb24gZXZlcnkNCmZpcm13YXJlLiBFYWNoIGZpcm13YXJl
IHRoYXQgd2FzIGxhdGVyIGNoZWNrZWQgYWdhaW5zdCBpdHMgQU1MIGFuZA0KTEVOT1ZPX0ZBTl9U
QUJMRV9EQVRBLCBhbmQgaW4gc2V2ZXJhbCBjYXNlcyBvbiBoYXJkd2FyZSwgdHVybmVkIG91dCB0
bw0KdGFrZSBsZXZlbCBpbmRpY2VzLiBUaGF0IGlzIGEgYml0IG92ZXIgMzAgZmlybXdhcmUgZmFt
aWxpZXMgYnkgbm93DQooS1dDTiwgTFBDTiwgTTBDTi4uTTNDTiwgTjBDTiwgTk1DTiwgTlJDTiwg
UTZDTiwgUTdDTiwgUThDTiwgUU5DTiwgUjNDTiwNClI4Q04sIFMyQ04sIC4uLikuDQoNClR3byBm
aXJtd2FyZXMgYXJlIHN0aWxsIGhhbmRsZWQgZGlmZmVyZW50bHkgaW4gb3VyIGRyaXZlcjogTjJD
TiBhcw0KcGVyY2VudCBhbmQgU0VDTiAoTE9RIEVzc2VudGlhbCAxNUlSWDExLCA4M1NDKSBhcyBS
UE0vMTAwLiBJIGhhdmUgbm90DQpyZS1jaGVja2VkIGVpdGhlciBhZ2FpbnN0IGl0cyBBTUwsIHNv
IHBsZWFzZSB0cmVhdCBib3RoIGFzIHVudmVyaWZpZWQNCnJhdGhlciB0aGFuIGFzIGV2aWRlbmNl
IGZvciBhIHNlY29uZCB1bml0Lg0KDQpTbyBmb3IgbWFpbmxpbmUgSSB3b3VsZCB0cmVhdCB0aGUg
dW5pdCBhcyB1bmtub3duIHVubGVzcyB0aGUgZmlybXdhcmUNCnByb3ZpZGVzIGEgc2FuZSBMRU5P
Vk9fRkFOX1RBQkxFX0RBVEEgbGFkZGVyIHRvIGluZGV4IGludG8uDQoNCkkgYWxzbyBuZWVkIHRv
IGNvcnJlY3Qgb25lIHN0YXRlbWVudCBpbiBteSBtYWlsLiBUaGUgcGVyLXBvaW50IGZsb29ycw0K
KDEsMSwxLDEsMSwxLDEsMSwzLDUpIGFyZSB3aGF0IExlbm92byBMZWdpb24gVG9vbGtpdCBhcHBs
aWVzIG9uIFdpbmRvd3MuDQpUaGUgZmlybXdhcmUgZG9lcyBub3QgZW5mb3JjZSB0aGVtOiBpbiB0
aGUgQU1MIHdlIHJlYWQgKGUuZy4gUTdDTiksDQpGYW5fU2V0X1RhYmxlIGNvcGllcyB0aGUgYnl0
ZXMgdG8gdGhlIEVDIHdpdGggbm8gcmFuZ2UgY2hlY2suIFRoYXQgaXMNCndoeSBhbiA4MldNIG9u
IExQQ041OVdXIHBvd2VyZWQgb2ZmIGFib3V0IDYgc2Vjb25kcyBhZnRlciBvbmUgcG9pbnQgd2Fz
DQpzZXQgdG8gNTAuIEFueSB3cml0ZSBwYXRoIGhhcyB0byB2YWxpZGF0ZSBpbiB0aGUga2VybmVs
Lg0KDQo+ID4gICAtIFNob3VsZCBMRU5PVk9fRkFOX1RBQkxFX0RBVEEgYmUgYWRkZWQgYXMgYSBu
ZXcgY29tcG9uZW50IHR5cGUgaW4NCj4gPiAgICAgd21pLWNhcGRhdGEuYyAoYWxvbmdzaWRlIExF
Tk9WT19GQU5fVEVTVF9EQVRBKT8NCj4NCj4gWWVzLiBJbiB0aGlzIG1hbm5lciwgaXQgc2hhcmVz
IG1vc3QgaW5mcmFzdHJ1Y3R1cmVzIHVzZWQgdG8gcGFpciB3bWktDQo+IGNhcGRhdGEgd2l0aCB3
bWktb3RoZXIsIG1hbnkgb2Ygd2hpY2ggYXJlIG5lY2Vzc2FyeSBmb3IgZmF1bHR5IGRldmljZXMu
DQoNCk9LLCB0aGFua3MuDQoNCj4gSXQgbWFrZXMgbW9yZSBzZW5zZSB0byBtYXAgdGhlIHRhcmdl
dCBSUE0gb2YgZWFjaCBsZXZlbCwgaW5zdGVhZCBvZiBlYWNoDQo+IGxldmVsIGluZGV4LCB0byBw
d20gMC0yNTUuIFNlZSBhbHNvIG15IHJlY2VudCBzZXJpZXMNCj4gaHR0cHM6Ly9tc2dpZC5saW5r
LzIwMjYxMjE4LWx3bWktZmFuLXB3bS12Mi0wLWYyNTQ2YmRmYTAxMEByb25nLm1vZQ0KDQpBZ3Jl
ZWQsIHRoYXQga2VlcHMgYSBzaW5nbGUgcHdtIHNjYWxlIHBlciBmYW4uIFR3byBwcm9wZXJ0aWVz
IG9mIHRoZQ0KZGF0YSB3ZSBoYXZlIHNlZW4gdGhhdCBtYXR0ZXIgZm9yIHRoaXMgbWFwcGluZzoN
Cg0KLSBPbiB0aGVzZSBmaXJtd2FyZXMgdGhlIGxldmVsIHRhYmxlIGlzIHNoYXJlZCBieSBhbGwg
ZmFucyAoRlNJRCAwKSwNCiAgd2hpbGUgdGhlIFJQTSBsYWRkZXJzIGluIExFTk9WT19GQU5fVEFC
TEVfREFUQSBhcmUgcGVyIGZhbiBhbmQgcGVyDQogIG1vZGUuIFRoZSBzYW1lIHN0b3JlZCBsZXZl
bCB0aGVyZWZvcmUgcmVhZHMgYmFjayBhcyBhIGRpZmZlcmVudCBwd20NCiAgb24gZWFjaCBmYW4u
DQotIEEgdmFsaWQgbGV2ZWwgY2FuIG1hcCB0byAwIFJQTS4gU29tZSBsYWRkZXJzIHN0YXJ0IHdp
dGggemVybyBlbnRyaWVzDQogIGZvciBmYW4gc3RvcC4NCg0KSSdsbCBicmluZyBhbnl0aGluZyBm
dXJ0aGVyIHRvIFB1bm5heSdzIHNlcmllcyB3aGVuIGl0IGlzIHBvc3RlZC4NCg0KVGhhbmtzLA0K
U3Rvbg0K
