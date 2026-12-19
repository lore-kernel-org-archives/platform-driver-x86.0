Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797665658;
	b=4dmU+Si6k5zJqfWcqH7Vm4p7i8YXw4iFk5APLVeUDRSo001dpBcVQKs2Z9B6w+fBBTWs
	 tyqf187e27pcR89pQr37k3SQPKdDz89Q5n7tmGJ3BUgUEXa++x03a9HGHlXFhTOj3N4ER
	 Oos2ZTVJca4bkL1rm0mGe10vUAJE9NE4IH8p+cj5CLnerRvJKR7MAvnlGNie38Q71BK7o
	 u9ld44ooRHUsre64EAq5FRDTYohbDCdffFre5u6I6ZTe5oI4rsclSsUbGAKIRL0MkvIrb
	 6GaEu0IFmzw8U32n+oasr5Z6gqYz6HofiK/GFQQBtgLdcZw4zVlh1pWCc20/urOqR+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665658;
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
	bh=vKd+d+AnqRi1a/qj+3iXHrjfLH5h4fuog5AeHkPNmgc=;
	b=QxlgcbGivKnDPjb9E3DIHGCA2dBUHu81lBWEEB+tSKBThLEyitGEXnglmT2/7Wj5BLdg
	 kt0A0w9b/VtfU1kkHPFp4vbklhOOr500MfXOVD7KcB7mU+AwIM1kOcroXuVGp0aFeXw4Y
	 Jq4iWp16mqLp4P720Rg7Ozo+iduJ1UWMUkjAt4NCjrERxSI4JPeWUrG60JAC19Hb8BmDQ
	 Ynzi0A/ueAMsUwzlLNSs+4fixXhnejU2PFDNGKYQOubcC+8jfSyHSFETVN4xBUG3Nv6cB
	 2RJfd5oODLepCGpqvA9s4F4nQ9gRzGtg/MnA8CL3Ft6T8s4X8XIEHYxKm1/mIJybG8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QnfRzrXi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.12
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011012.outbound.protection.outlook.com [52.103.66.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B949606A32F;
	Sat, 19 Dec 2026 07:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B949606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QnfRzrXi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fhQDnvpJjZ2Fs7RW6I0xCNPl2i4TWUGE+/rWO7br6WG/N66sW58mpxiOX4gu/heVghCthkGNZeex1Z/E1aXJpxTqlsWHAt1pCeHXE7tg9es1JfzgFrH5P/s+gE2+EAFeHMQoe1McbHCo23rhzoDGQGc3veTGPO2isNR2DnlhhAugBKbb/FQReds2CDREKyu0b2WsNJwNluHuXcN6xiXtxoQ/1ZO7AiiO5KiMsbTeXMHuFrjVCSuVF9rOSAsVlphjkybxCeybteZ0Gw/9e+OGSMo6MW8algDVSq76dsyZI85rKgtrKFRWSMWyj6yQCWK70xGPntqnfMs0uny5Be3wMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vKd+d+AnqRi1a/qj+3iXHrjfLH5h4fuog5AeHkPNmgc=;
 b=IX2tZMlVs6d3zZUNxvzQBbB/pxS2NaAQLTgNeo4hsYCH9LJQYP0aX+L3GIYoOcot4Fq012mi2Uk1WnRJdByEHmtZolwiMgy4Gm2V2rr7Y1qI9kl5ytBg6Y4cDg8UqJmiDHlfz0WBx5K5LKulCRiEA5HzyAhJD+VaeDf66iu3+FuQxVf3KufL2ATTvw3qcPRSdnbDP0q919KOV4Bdk6v0OXZ6of4v9vsx4ONu9gbTjvYrJ9nPlhQORWZzU13c8HDUy0iZDxT70XHvy3mzTAr5g7wqID3bdp8Ab21FcJLcR1cRfbwODJNCsWB547+j6DdayaQ4W6rik1r3wgknR930VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vKd+d+AnqRi1a/qj+3iXHrjfLH5h4fuog5AeHkPNmgc=;
 b=QnfRzrXih9BWabSJyx3w19ORfgEq9IhsB2lY5sZkKZI2coCHHKEKL3cmPWgTdsNLOKbhoMjyVyfAN6TBfPLYkmX+GhS+MxYMRMCfMCfEgFrL8SQG3bgmu6lNWb3rwfuMKIfGwhGRS4SCmUHANN6Fv/2rWZtJLvu6lIW8HM4y8jTo2H9XyuATRlWEFHQ5WxEU+R2z94yGak7Ypwb733Pu0HFG1npk0cwGAuZpu4xU0R7IWJl05sK9UKcnPXBNzb+wfyUNlLf2aa93DSzQcgwmwgROVVXessfKyRESdw+CDOi3XLKAYBDGjypo0l75O2bb5YFRrGy/MxtearY1yAp7RA==
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com (2603:1096:400:1ea::9)
 by TY7PR01MB16903.jpnprd01.prod.outlook.com (2603:1096:405:32d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 19 Dec
 2026 07:34:13 +0000
Received: from TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1]) by TYCPR01MB10038.jpnprd01.prod.outlook.com
 ([fe80::faab:468d:d266:12b1%5]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 07:34:13 +0000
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
Thread-Index: AQHdjrXRPwQGb/Otu0GZmukBbpaEOLdi+nCAgAAMjoCAAPI1gA==
Date: Sat, 19 Dec 2026 07:34:13 +0000
Message-ID: <179766563957.698886.1396578015787091085@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
 <179761362567.524388.7867011146823368110@outlook.com>
In-Reply-To: <179761362567.524388.7867011146823368110@outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB10038:EE_|TY7PR01MB16903:EE_
x-ms-office365-filtering-correlation-id: 9c4cfa21-a87c-472b-064e-08df5da27aa0
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|8062599012|31061999003|38102599003|8060799015|19110799012|15080799012|24021099003|25010399006|51005399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?TlVrZ3lkenZka0ErMUlpMWg3ZFFTSXB3ZWVXdkNUOG91RDlFYTFEVWtBd0Rt?=
 =?utf-8?B?RlhCdHFEcGVzWmFxWCtsd1dFZGdydDZnU1JRSjhqV2wzbk5xWm84bU5PM3lu?=
 =?utf-8?B?RHlRNGRhckh1a2g3WXoxdVhUdHBQR2NWY1c5cE9iZXJHSnVjcXZLbnUvcm52?=
 =?utf-8?B?WllwY2hYRi9MaGlZdEx1NTRhQlppaHMzdHhyMTJvak1tZU1YZkVBRk5UdFl1?=
 =?utf-8?B?RXQ3OGRWVjVUR0VXQ21aYmRwYytGb0srb0x5M1hOVVNWeFo1ck5McklHMTVw?=
 =?utf-8?B?cnY5ZVRGYWtJNVlTSEJjMURnVlVlcDJoajNZekFpbCtrSWpmMUFTKzh6TG9o?=
 =?utf-8?B?QitLbUtpL3pnVncrVXV4NElSckVQWGJXdC9PdUVzRFB5OW5FUWErL1VWWHly?=
 =?utf-8?B?OWpwQmRkSHowNlprMlk0cFlURGVOSmh5eWpnU08vMEZia3Vra3FNenU1RnF3?=
 =?utf-8?B?UXNYQlc5RFl5bGZCRHVNa2dPT0xINHBPZzFPYXk3VnlGdVk0MUY4dXhkT2tL?=
 =?utf-8?B?M3pmYk5YVVluUStYUzZoR2J3VS96Y0sraVE5SkVSM0hDYXZhUW1oRFB1QWdm?=
 =?utf-8?B?K1MweEdhcHU3SEZ2b1pmVVBmSzhzWUpsRTdyMEZub0M4WkI2YS9GZkRJeXBN?=
 =?utf-8?B?L3ZRUVlSSFlkbG1IbVhpbkNsTU9GTVJzOGtvS2FzdXFWSWlsUmNyNy9KcDdh?=
 =?utf-8?B?VXdFbkptRWRZVTdzRHNRY01YUGovbW9MU0JIMytFNTJKNnRRR0FwZmNWVXRM?=
 =?utf-8?B?Y2dSVlJrUmRJQ01HM3l0aXgzbkVjMFdWM3hOL0hGSUt4TWlKSlVieU5Fd09S?=
 =?utf-8?B?TVg1WEJsNGZBSTJXUzRBendYMmRJRHZUSUx0UXBrZ0N3MkVta0V1OVNvb09m?=
 =?utf-8?B?WVRqbVhJYmpTYUxhOEFkTlhOeWZFL1A0Vmt0RUF1VzdWRmR0U2dSQWZqck5l?=
 =?utf-8?B?TFFZdHlKNzc4K2pGdFp5Y2tITzJoRnN5RHpMd1llMk1SaElzYUlmZmt5S0x1?=
 =?utf-8?B?WEdBYlVrckNzNlF4emNnaUNjeWJVZDFoTXNyNEl5dGx6cEVDdlZOa3lOYm5w?=
 =?utf-8?B?V3M5ZkJSOXM4bUx1dU5QdlZERC9rbEwyTEFpQjJacFFGaERDeWhxUnNQVVZB?=
 =?utf-8?B?dkdxbTRvaHVtQnJjUVB2eGFPaFY3Q1BlbnlnWjBLOFV1b2NVeGE4SEpjeVVo?=
 =?utf-8?B?ZDU1VDgwcGNFV3RFZmpwUUFrbUJvbHNUQ1RRMDdxZStIZmYrU0JRTldHZ0Fs?=
 =?utf-8?B?RHFxdXRFZExZQ1ZMM3BiZ1gxRVNXZHc0KzRuQnRneUVpSDlWNW5DNVNDQXcw?=
 =?utf-8?Q?pq0askxTO4J4YRuo1Rk1SYTP+/7AKhKdFN?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?d1hiMWFYam5Ta1ZkNW9TdkJZcmpXcytuT0F2bm9ZZlJvRlBKSytQTTR6aHpY?=
 =?utf-8?B?SkF0U2NldnkzU3VyY1lPY2hLNUEwM1B2aG14SGFQWERHU3hlUnZvNStnWVFK?=
 =?utf-8?B?cWNFK1kvYlRwVDRuWTd4TkNSQzE2aG1PT09GUkdsbnpEZ1BoWTZpUE1FMVIy?=
 =?utf-8?B?MzdtUkxMTWN1S1g0S0tJR1F5OVJraVZIZmdUOUwxWE5vZnB5R2xhSnZZM3Zi?=
 =?utf-8?B?NUxoMFJxUGdtaU5HeGFScEdKRThkT01UYlhVMkxRTUpnMjZHOVBIM08zZWRy?=
 =?utf-8?B?RkxyQ2tqWjgwOFBCVUZKYTdFOGxSenoyNExVK2ZDZ2IwRFJpWnpYc1hFOXVM?=
 =?utf-8?B?S1FLUmJjK3lFY2Z5QjAyWDFyTFRVeWlJZHVYVnRKRkhrK1VTWkh2SXNXdzVt?=
 =?utf-8?B?T1NFTTFWU2VSSU94c2xPc1hxdkpqclVuMTFhdlh2V3BHR2xwL3NYNStoaUdW?=
 =?utf-8?B?WXBYRFFVQW0rQzhyc2FtTlpWbXNtU1lGTGZSb2tOR3dMSW5ZbGJaUlhEVHBS?=
 =?utf-8?B?aFpzclVvZHZjK1ZJWFA3YUZjcnQrWDQ1WGptQU8wR1BTSFVld2xnMExSVmds?=
 =?utf-8?B?QTJoVDZ4OTlWY1Z2ckdLcEtVRkNTMzZRQUpOckFibStYYXhXa3ZDcFMzL0Ru?=
 =?utf-8?B?ZE8yQUpFRFVuVUJOVVMwL0gvdkpuRGhPdDRWcDMvZXh5Qm1LRmtqeTRnSlp6?=
 =?utf-8?B?VUphRXVkT0FDWHZWejEwN3drektEMlJsVnEwUjNmek5pUVpScHJ1OHdhNk15?=
 =?utf-8?B?QlJmWVgwM1J5Y0NTUFRQcG4wSjB5RzJmVTIvWjl4Z3dNazd6ZVZiR1R3cGdG?=
 =?utf-8?B?TnIvVWJ4UlFHMHBSZTNIZEpKUEl3SkI2SWJkNGhXdnp6dXNPbm92a1B4cS9W?=
 =?utf-8?B?ajJqZThwb3lQNDZsd1JIRW40OHJXZENXajVkdDFHR2RxaGh4K2dFYmg3d0xV?=
 =?utf-8?B?V0dScVBMSzQ3Tmc4T0xTOG1MUlZFOXpnZXdJOGhmTXJ5bGJaallsYWZmZDlj?=
 =?utf-8?B?NGdxaldSZjRISUxvalFsWlVmMUdBdWowUzFxdGphQ1JkMTAyR0w4bXppeVhT?=
 =?utf-8?B?WVNYbllGSCtaNDE5NTBYUVh5YnU1ME1ta0s5YVF4ZXR0STMyL2VJYzN0SW9T?=
 =?utf-8?B?UFRxYVFOQ3FrVGY0WElOanFWWHIxOVZubU5Oc0U3MWlxb2VJN1lnUFA3UHVX?=
 =?utf-8?B?M3hWUVhhcHhqeGJ5MVpnbHFaQVJPdDJaY00raGhGb2dCUDgyT0FpU1VTUk1P?=
 =?utf-8?B?RHpINUhSRUhZTUg3S212VkhrVVdUcVBTVXlyZW9RQ0Q1ZEE2NVl5T1FUVzBq?=
 =?utf-8?B?dVlad3dBSEJPWTF5NVludU96VVhXWUE5SS8vNHF1NFh6M2M1aFFOMFdlNkFE?=
 =?utf-8?B?VTVFSzBZR1pOUHo2YWpZeG1iall5S3NWeUQ2Rk5CSlNqeXIyZDJOWWc3Y2Qy?=
 =?utf-8?B?QU5SWnM4SDlkZDNOVUNTaVU5SHJyeU96NnRKZEN4aVZxcDdBQ2FUZ2MvRFcy?=
 =?utf-8?B?RXdPcVZVTThPamNkUjBXRHdnd3I3R2ZlU1IzcVUwaDV4NVRZbjJlQjFYUC92?=
 =?utf-8?B?QTFta1F0TWIrbEMvclVMYVhFNlkrY0lFNXhqc296RWd4VHZSd1lrVmwvb3lx?=
 =?utf-8?B?M1FkVndqNTdSUmRVL0J4OVcxbmR2ZklIbmROUzRPb2RUWGUwUE9DQXgvcEIz?=
 =?utf-8?B?QmkvdzZrcmN6cTQxYU9FTXRtS2xKaGZmSm90WmFqZDNZdEpZV1B0czJjcnZI?=
 =?utf-8?B?ZTdCTmU4UEdXRjljZysycTNLcEE0Y09aaGZFcmN3L1YxK205UDlSWHdhbkx6?=
 =?utf-8?Q?NujF4ZWBwHhTyaATbKwMKrAC/dydfu7aHawIY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6F4F60993C73634B85BCC93D49B61B9C@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c4cfa21-a87c-472b-064e-08df5da27aa0
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 07:34:13.2863
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB16903

SGkgUm9uZywNCg0KQSBjb3JyZWN0aW9uIHRvIG15IGVhcmxpZXIgbWFpbC4NCg0KT24gRnJpLCAx
OCBEZWMgMjAyNiBhdCAxNzowNyArMDAwMCwgSmlhIFN0b24gd3JvdGU6DQo+IFR3byBmaXJtd2Fy
ZXMgYXJlIHN0aWxsIGhhbmRsZWQgZGlmZmVyZW50bHkgaW4gb3VyIGRyaXZlcjogTjJDTiBhcw0K
PiBwZXJjZW50IGFuZCBTRUNOIChMT1EgRXNzZW50aWFsIDE1SVJYMTEsIDgzU0MpIGFzIFJQTS8x
MDAuIEkgaGF2ZSBub3QNCj4gcmUtY2hlY2tlZCBlaXRoZXIgYWdhaW5zdCBpdHMgQU1MLCBzbyBw
bGVhc2UgdHJlYXQgYm90aCBhcyB1bnZlcmlmaWVkDQo+IHJhdGhlciB0aGFuIGFzIGV2aWRlbmNl
IGZvciBhIHNlY29uZCB1bml0Lg0KDQpUaGUgZGV0YWlscyBoZXJlIHdlcmUgd3JvbmcuIEkgcmVj
aGVja2VkIGxlZ2lvbi1sYXB0b3AuYzoNCg0KLSAzOCBtb2RlbCBlbnRyaWVzIHVzZSBGYW5fU2V0
X1RhYmxlLiAzMiBvZiB0aGVtIGFyZSBoYW5kbGVkIGFzIGxldmVsDQogIGluZGljZXMuDQotIFRo
ZSBvdGhlciBzaXggc3RpbGwgc2VuZCBwZXJjZW50OiBOMkNOIGV4cGxpY2l0bHksIGFuZCBHOENO
LCBLMUNOLA0KICBNM0NOLCBNNkNOIGFuZCBOWENOIGJlY2F1c2UgdGhleSBmYWxsIHRocm91Z2gg
dG8gdGhlIGRyaXZlcidzIG9sZA0KICBkZWZhdWx0LiBOb25lIG9mIHRoZSBzaXggaGFzIGJlZW4g
Y2hlY2tlZCBhZ2FpbnN0IGl0cyBBTUwuDQotIFNFQ04gZG9lcyBub3QgYmVsb25nIGluIHRoYXQg
bGlzdC4gSXRzIGN1cnZlIGRvZXMgbm90IGdvIHRocm91Z2gNCiAgTEVOT1ZPX0ZBTl9NRVRIT0Qg
aW4gb3VyIGRyaXZlci4NCg0KVGhlIHJlY2hlY2sgYWxzbyBmb3VuZCBhIGJ1ZyBvbiBvdXIgc2lk
ZTogUzlDTiAoTGVnaW9uIFk3MDAwUCBJUlgxMCwNCjgzTk4pIGhhcyBBTUwgdGhhdCB0YWtlcyBs
ZXZlbHMgYnV0IHdhcyBsZWZ0IG9uIHRoZSBwZXJjZW50IGRlZmF1bHQuDQpUaGF0IGlzIGZpeGVk
IGluIG91ciB0cmVlIG5vdy4NCg0KVGhlIGNvbmNsdXNpb24gaXMgdW5jaGFuZ2VkLiBJIHN0aWxs
IGhhdmUgbm8gZmlybXdhcmUgd2hlcmUgcGVyY2VudCBpcw0KY29uZmlybWVkLg0KDQpTb3JyeSBm
b3IgdGhlIG5vaXNlLg0KDQpUaGFua3MsDQpTdG9uDQo=
