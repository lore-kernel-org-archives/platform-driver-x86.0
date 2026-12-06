Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560250;
	b=vMIEGPdVqQD1jJbXkqNQZYvRGtUEeMVdRdYoXGr1psvovsHDyyZVHNXzIVgvYqqzowFN
	 hFIvLG+nuhLFsJYqzwP/VnCvagR75HpDfF7ZpbLqCF41WBP0Eqt0x6lx1BHZgg5O5maue
	 7r6IPC1OUdVhIeOweq8/TRj4Js3XlAB2dNDQb68xHT/wMxaRpcJtvn+HxTyQos6uhRGqT
	 kzT/tCK00DP7l8e4RhTtle0AfWb0O5QsvgiGoxoyDyEWTPz82FCx0l93sqHDMpOZZtohz
	 RjmeNlQEHmvZPoJyBLyRx0NN8hOJoBXbkyBjBzCWyqRIoyGThQ6+UOhn/5nAXp+jfpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560250;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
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
	bh=DBZ9afdSZWREPnkY7RcvyFkwSo1DJ23APKJlV+CgPtM=;
	b=3P9fUBDwMJVBEba3jvp+yT+vsh8MquJ6iDsk1/Dt1EqujJDwVAXyPrvEJ4rkGZZsmjln
	 IwNisYhm6si6yQYkHilAT4TIrG4HHjTPuEtDhb/bSIcaTU2vbZU22x0LaOl8t1LzMyeUp
	 nNluxaXE46Vj5Ax6bzq5CvUSjgsC0t1cCXIx4b4NXwbJ3hLJDJ++C59XQarX/HHr40st1
	 W16oIJFBbIZTVcI1Jd8ywXsUJyS8raDKzNe9gEomGxGDhk9PG8Tm/xNfculxxoqhhZf6+
	 ov6QgRCY5w20+4VQn7A4YPAwYjGFeLi8x4lCwhncvfT9n0VIV9STbr5zcVI4FCRG0uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oSuT4jBt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.14
Received: from SY5PR01CU010.outbound.protection.outlook.com (mail-australiaeastazolkn19012014.outbound.protection.outlook.com [52.103.72.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55286606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 12:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55286606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oSuT4jBt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IId0XoFvmImgAFqPGaQlv5DM5mpAUOpY6jlewGNRFFWT+GRpMx6nY1n71GJ4SAZcnHSy5TMzyU8RIaa7NKYNcjfwtWZzaAOyR6n/yF8bSNA4suMWEaetv61fd0gGfmklioAPfmeAlwi0a3A4rn/M5VuNdD6fvLLXK6ENme6iAybNY7VpcGtzTfTHg9aVe1LmprA1F08BMfrcNzw/TAVeZf3+lHoLuriz0tVwN2kKGj8+3Qx37SFfLWYMjtKc7DlaNxY8BtKBqfRM2nzWaZQCpxkemQXftbu8+8RJqkY00zkin1kMfFZHbvSEHqQPZNk5HRBsqcP3Moqsx6uWYkFsrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DBZ9afdSZWREPnkY7RcvyFkwSo1DJ23APKJlV+CgPtM=;
 b=qi9M+hnCmquUHGILK9EmK9bmPtNNZCz2mBO/FZsE1T33C5ntqYdTSY3++gUyqzPxg0hDpYg1Le+RgNvEQdt9TYNMFWnMVLJUJxmrtaWgojcBqioNHjdimAUBMF0kronFiuFN9cDzvaeXFkdPsfASmxnxgzsI6YM1WQ2nhBgWPY3UHgYfzE7OfHZoKoTHuGDPrbpDPB1FOGm1i9XpC9FGz9KVRuzMg9RE1hgisN8q/MwePkiUkr7OWiBO38E/BVE+eixjHQmmn54oJEp+nyrMeUiqKQT4+CIcZiPRI0IxCL/Hs0ZZ6EJVFDKKsuy5fPgWsO/dPSIdZW/Cf2fX02AZhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DBZ9afdSZWREPnkY7RcvyFkwSo1DJ23APKJlV+CgPtM=;
 b=oSuT4jBtPSbJT5bD+gqslB7lnpQIMP0yzL7kUCjkwWOtYmGnUnEf9t/eXt1jlSZLotSs5izVj6r8XCcrQWmoDDv2dMsUoirGUEXSyJ18+WLLz00Y314cd6q2mlUcExEJnk4a1tLKZnAoJt2HnYQYpgWD3WzMxZRrOETpfmNz0kusvRRjmQXCJ3XnY6hX20i3n9tZAwfPA8k7tRwieGZoVb+HeYP5GiGigZU2gFbzeKoRJfqKiH0qlI3SlvHpq+ubT7NwZC0yYUH/ZymuSxS9u/5lX/qr8XFVEk3bpHAHvrJfijrke4CauYLAFu0QJaMXa/98j64pl1hZ36f74fFySA==
Received: from ME6PR01MB11252.ausprd01.prod.outlook.com
 (2603:10c6:220:282::22) by SY0PR01MB10987.ausprd01.prod.outlook.com
 (2603:10c6:10:33b::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:30:47 +0000
Received: from ME6PR01MB11252.ausprd01.prod.outlook.com
 ([fe80::2836:56e4:951b:4533]) by ME6PR01MB11252.ausprd01.prod.outlook.com
 ([fe80::2836:56e4:951b:4533%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 12:30:47 +0000
From: Guo Jinwen <guojinwen2016@outlook.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>
Subject: ideapad-laptop: report working DYTC v4 platform_profile on Lenovo
 XiaoXinPro-13ARE 2020 (82DM)
Thread-Topic: ideapad-laptop: report working DYTC v4 platform_profile on
 Lenovo XiaoXinPro-13ARE 2020 (82DM)
Thread-Index: AQHdhX2eExQtSKyOmEevsud2BbpFlg==
Date: Sun, 6 Dec 2026 12:30:47 +0000
Message-ID: <cffa74c8aa19e7fd31c050e6b1f59faaf7b331f3.camel@outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ME6PR01MB11252:EE_|SY0PR01MB10987:EE_
x-ms-office365-filtering-correlation-id: 4468dd25-af5c-4e9e-d411-08df5394c126
x-microsoft-antispam:
 BCL:0;ARA:14566002|24071999003|25031999004|24021099003|15080799012|8062599012|19110799012|38102599003|4140399003|6050399003|8060799015|31061999003|20031999006|39105399006|40105399003|3430499035|102099032|26104999009|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?YXlvQjFpSmJlS1BQT0VabFgxU2RockI1YmtGNXRncEpJQXRNVjVTTEJVWVN3?=
 =?utf-8?B?UDNYd0huTUI3RW44SmhVT2V5cTFsWGZUVW0rWU5ZcjBJRUJBa28vR1gvU0Vo?=
 =?utf-8?B?Yi9rNlpHK0MvSWc2WnNzOTc5MUwwakFuQ0NRTnpzeFYxcmZUVzduNVJVY01K?=
 =?utf-8?B?QmJsM1N1MDNvd2J0bHdDVHlaYkRwNlE2UFRFN1lxZE5nMnN2U0RuNWFCaGxK?=
 =?utf-8?B?V2V1TmhDaGd2Yk0wclBVTFpYQlN2MUZvSlVzeG1mUjAzNjhUNTNFajVzUGY3?=
 =?utf-8?B?RElUekdyeHRxVU9aWkY0dytlTDU3VDM2c2E3TlBVTmh1NThZR1dMYUR0UVF3?=
 =?utf-8?B?M05MSDlPNjMwUEUvd3F3NEpwVnR0dUloQ2VwMjI1N09JSm1uT0lHMXcxK2JH?=
 =?utf-8?B?Qkl0OVNaTTljUlgybjQ2c1h5aGoreTVmSTVKaVRSbkk0N2taU0lrSTFoOW1r?=
 =?utf-8?B?czZ5YkppbFFIWld0Zm8rRVp4a2hsdUdDRGZNdHQrcDBEYnlrUnV0MnMwSEww?=
 =?utf-8?B?emdNTnhVdzY4dTZJZFNQYlpRL3ErbzV6SVhIbUdXei9KNzJKeEl6YTNjLzZo?=
 =?utf-8?B?eFUvbk1KM01Jc1RIN1lzS3ZvSDk2ckpaZkNpemZ5Z1hZVVQzNnY3TzRWNHFS?=
 =?utf-8?B?cjdkUmEyQ05DK3JxZzZZRHBNaGkyd2VWRUZTbHd3M2I1cU1qUlpRWHc1cURK?=
 =?utf-8?B?WGtIcWREOUFXbmo5a1pkK09LMUxGRkc4NXJCUTdtcit5YjJRK29vRlY4Uks4?=
 =?utf-8?B?ZEtnMTQ5a2k1Yk8rT3NuakdZYlpPNkcvRnBNWG9KTFd5Q241Um5KbHRBZUVF?=
 =?utf-8?B?a3ZlMWtGcDNJRFlBT3dFS3ZrSE1OMzBpVlFDRjlEODNTTEtPc3RpSG0rZkZS?=
 =?utf-8?B?UXJMV3A4Y0dPdGtpcXIwV1NRMmNJMXI0WGVhbzlML0pTQjVTYXJCMGxCTml0?=
 =?utf-8?B?alFmU1lVOWN6cXFrVEkrNHIyTmhTcWdScytBM3BGUkNwYW9UK1Q1eFBzYWp5?=
 =?utf-8?B?Smh2aFVLanRUZFlJM09MaXpnR0dwSFF1ZERUTmptVGJJWTVVcTNGTDBWU3BK?=
 =?utf-8?B?bkw2cW1mUlZod1hHbXh6K2RvVVlQWGFkYjFFTTEwTC8rUm50RjYyTjlnZ3NL?=
 =?utf-8?B?NDZJK3R0WGx3dW5hUkZsNUwwWEp0THBlL0pPL3U1TllhQ2poU1ZhUll6Z0ZL?=
 =?utf-8?B?c09XcjNpQktNcmVxQktTd1VaYXpybkRYQTlVYzB2UERSYTZzMDZhN0RYSmRO?=
 =?utf-8?B?emdJRVpYNGhKWnZUY0lOaGhmZHQ2dHRZOVNLZERySS9wKzM3NW4vZFBvWC9j?=
 =?utf-8?B?Y0tVVTNwNldyWjJBakhjQXo4ajJsdDhRa1JVNXNlKzhxdzJMTHBYWThDajE5?=
 =?utf-8?B?WmxET0VnZzdGTDJpR2YwMTk0MHFkSHAxcnhwSGZOc08rZVhjWDFMRHc5czdu?=
 =?utf-8?Q?7j9KqMdu?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NEc3WUJBOWdXMnZ0VFFIRUdQOGg1b2xrWC9wYjRuMFlyRm1KbmFGb2cxR1Nw?=
 =?utf-8?B?V1ZPRGRhbWIwalA2M0xQYjQwLzQyVUNNTlIyN1JlY0dXTCtwRFVON2RYSjRq?=
 =?utf-8?B?R0owdDlhWG93VUlrL1pRQlkwbUNaQmZreVRxMkM5dzdlVHhBY3prU0s0WGxV?=
 =?utf-8?B?K2U5bTJ4YlpKVWpvRWtaNXRBMFJ1bFBlVFp0SjVSRDk4dyt6bkZFS1VDcWhE?=
 =?utf-8?B?KzF5RDdwNWFJa3gvcWRwUEJSZmprTlBIRjFUbTFkZUNTTW81ajY0QWRYQWZ0?=
 =?utf-8?B?VitPZVZseXF4Q3B0NlgvTnUvUkwxeHI5bGl5bHVQS1F1bTZRTHE4TGxKOU9q?=
 =?utf-8?B?Y210UWlPNGpTUzBmZG82TG96RFNzU1FRQUR4Zk1wNTAyaHR3OTlsVmpXYU9m?=
 =?utf-8?B?bGpDVUJHTzltd08vNE1YY1FOTHZ5bCs3N0dWY1BIM2FzSnZvWHUwUVNUVXBn?=
 =?utf-8?B?RG5FbDB6Q0p1YzBxK3lCdm13eHZpSUFkT0lMaThFZnVjbGJ4WGU4RGpjV3pk?=
 =?utf-8?B?dzRVcndVWVZ4akRNTzRFVXl1T2s1WE1YdnNucFZzYVkzTUVzMzlDU2I2Ly9m?=
 =?utf-8?B?L2NSdGQ0ZjJXY0xhUkkxY0o5eUVRLzcrZXlPMFJlUkNLSVhtVTFJTXNFRVg1?=
 =?utf-8?B?MVBzb0w0VE5ZRTlwYmtKOFU1SzdrS2xYU0YwUDdpNnV3NGg4VEZWaFpGSSt1?=
 =?utf-8?B?K1lNMkFES05hanlheERCWEQzZ2MzWUloQU1JM2dLb2VyRmVZQ2VFQUhoSmVM?=
 =?utf-8?B?d055dXY1NElTVGxKaTAvdlR3WDBZNDd3cE8wcUZ2ZU5OaDBwc3VGd2NVVmJI?=
 =?utf-8?B?cWIvTlBPUHl2bG1keDVZM20rcnV0U1lnSytUZFVGTUhxZGgrNkM1Vi9kN1Nv?=
 =?utf-8?B?MUE1S3EraExqSitMelJpS3gxak1MM0VQQmJnTkN2Wkc3MUZwa3pUbXhBZUV0?=
 =?utf-8?B?SjRBWEcrRGg1aXBUMytWS1UxNTNhVzBNRERweWl4RWdxSU11L01WZmNOZTRM?=
 =?utf-8?B?UXBEWWpSVnlDeFNUd1J0Mmt1UEJxTnFTREY5MWxVYzhXY3VIVTFUR21iMU0w?=
 =?utf-8?B?dmcxUUlYa1FSVE9XRTRaczQxMkFrMUQzTEhLdmJDRHNTQXRIbnpjS01UdERJ?=
 =?utf-8?B?QzJBOFhiMWgxQmF0Vk9SSXVaYTRoall4UTU0UkgrT0lERnBXeUlya1FITDJ6?=
 =?utf-8?B?d0V0d2s0ZVcrSloycDRON1BMamhUTVd4S2NGNGpmQUcvQ0V2U3kwU09vZGNo?=
 =?utf-8?B?eEdGZ0pXVjJNQVF4K2FaaExNZThSeW5SOUwrbU1wYUhwKy9DU1EyUlRhRi8z?=
 =?utf-8?B?QW9aNWZQTFJ4NUl4MVRZYUdVK0NDS3JMK2lXMlUwSWFiTkxMRE0zZ29MaTZr?=
 =?utf-8?B?Y1lpWUZDNGdGRUlxZElPUXFiZkdUbUtCWFl0ZkZXK1BRYWRhQ2VmMXBqQkg2?=
 =?utf-8?B?bHBraGkxaUxiVjIxTEo5RFFHajVhTy9HZnlFQUg3TjZqUWFRV1MxVGc3dEZI?=
 =?utf-8?B?UVRaM0VxQlNqVlZqc3prWS9CYXRRME1LOUpHVWNzczhiR29wTG9yUXBKNU5s?=
 =?utf-8?B?V1JLY0YxckZTRGhoVHFOODJzWHdkT0ZzRVlqd2swcytsSkVBUFJraklxSXVG?=
 =?utf-8?B?SzBXb3lMNWJoTDVqVE83TFh2dXh2eS8yaEw1TE4wWjZuQW1pdTZxL0UzbSt3?=
 =?utf-8?B?emRpTnUrNFQrTFllUFNtbHFTa3EzWHp5cGtVWnZNK0VGdkdMZ3R1bTdPcjdY?=
 =?utf-8?B?c1hjMUtOL0hrSGRjclZScWJ5OEhsRkhRa2wyeFpXTGNEaVZaejJhNGVrb3o0?=
 =?utf-8?B?MHowb3dKeDlMTFlyYjZMMEt2eUp2TjRLbHU0NkFnVGs0NkIvUFpKTFAva1A1?=
 =?utf-8?Q?2yWarqZGEE8N/?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <55761E7DA3F6C4469BBF1E7F5C3ADE06@ausprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-AuthSource: ME6PR01MB11252.ausprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 4468dd25-af5c-4e9e-d411-08df5394c126
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 12:30:47.0227
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY0PR01MB10987

SGkgbWFpbnRhaW5lcnMsCgpGb2xsb3dpbmcgdGhlIG1vZHVsZSBwYXJhbWV0ZXIgaGludCBmb3Ig
aWRlYXBhZF9sYXB0b3AgKGFsbG93X3Y0X2R5dGMpLApJIGFtIHJlcG9ydGluZyB0aGF0IERZVEMg
djQgcGxhdGZvcm1fcHJvZmlsZSB3b3JrcyBwcm9wZXJseSBvbiBteQpsYXB0b3Agd2hlbiBhbGxv
d192NF9keXRjPVkgaXMgZW5hYmxlZC4KClN5c3RlbSAvIERNSSBkZXRhaWxzOgoKICAgS2VybmVs
OiA3LjMuNitkZWIxNC1hbWQ2NCAoRGViaWFuIGZvcmt5L3NpZCkKICAgc3lzX3ZlbmRvcjogTEVO
T1ZPCiAgIHByb2R1Y3RfbmFtZTogODJETQogICBwcm9kdWN0X3ZlcnNpb246IExlbm92byBYaWFv
WGluUHJvLTEzQVJFIDIwMjAKICAgcHJvZHVjdF9mYW1pbHk6IElERUFQQUQKICAgYmlvc192ZXJz
aW9uOiBGMENONDFXVwoKT2JzZXJ2ZWQgYmVoYXZpb3Igd2l0aCBhbGxvd192NF9keXRjPVk6Cgog
ICAvc3lzL2NsYXNzL3BsYXRmb3JtLXByb2ZpbGUvcGxhdGZvcm0tcHJvZmlsZS0wL25hbWU6IGlk
ZWFwYWQtbGFwdG9wCiAgIC9zeXMvY2xhc3MvcGxhdGZvcm0tcHJvZmlsZS9wbGF0Zm9ybS1wcm9m
aWxlLTAvY2hvaWNlczogbG93LXBvd2VyCiAgIGJhbGFuY2VkIHBlcmZvcm1hbmNlCiAgIFN3aXRj
aGluZyBiZXR3ZWVuIGxvdy1wb3dlciwgYmFsYW5jZWQsIGFuZCBwZXJmb3JtYW5jZSB2aWEKICAg
cG93ZXJwcm9maWxlc2N0bCBhbmQgR05PTUUgU2V0dGluZ3MgdXBkYXRlcyAvc3lzL2NsYXNzL3Bs
YXRmb3JtLQogICBwcm9maWxlL3BsYXRmb3JtLXByb2ZpbGUtMC9wcm9maWxlIGFzIGV4cGVjdGVk
LCB3aXRoIG5vIGVycm9ycyBpbgogICBkbWVzZy4KCkNvdWxkIHRoaXMgbW9kZWwgKDgyRE0gLyBM
ZW5vdm8gWGlhb1hpblByby0xM0FSRSAyMDIwKSBiZSBhZGRlZCB0byB0aGUKRFlUQyB2NCBxdWly
ay9hbGxvd2xpc3QgaW4gaWRlYXBhZC1sYXB0b3AuYz8gSSBhbSBoYXBweSB0byBwcm92aWRlCmRt
aWRlY29kZSwgYWNwaWR1bXAsIG9yIHRlc3QgYSBwYXRjaCBpZiBuZWVkZWQuCgpUaGFua3MhCg==
