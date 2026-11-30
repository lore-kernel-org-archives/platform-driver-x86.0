Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075204;
	b=UeJPg6/wnu9NMFSxBCe5QLLD5gtVFemTugQK2Dz+tn5crvCcCYNNTK8n+wbARruvHHla
	 hxtvJhCKXfvRy8XvZqLHMEHtE2mSYeRY01WWkg4zxM+S0XHQYdmT5nvqadDEcHIqGroNf
	 NaMhylBZWQZU5ZPHjnDncIDPfHnAbmjYAC8tkW9uj2OXNIR2msy2p5KcPlH+7rPQScRYt
	 vz4582dwXlWztPXf3Aw8tSB9oJ3AdQEajYdU4LuVhLNk/CGfWU6whX2WIlGxzLAh7xJuH
	 0c8ZijskrrSr+5r7jauzJQtBWpCLumUeIgZt0GjisYLfr1gbvAUymMHhKrObvmzOGGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075204;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BOg8kEQC2K32yoAmtEbjQRnchFfxAqKIVNzfLGr9FNc=;
	b=dlT+7kA24vF24g30UME3eDHnw7dKolrrjh09E4/csh78OedJjj1elj7wPYgzwZdKx1bE
	 QGIWohn+pYiOa7y957Rc5Fd6m/xZM6ztehLx6RPY8WCvlb37MvJgvYJUxLxOGXKPBkcRt
	 8A165qzYjh1p0uQrcXq2RRxKY+WbnvnmONyp9UGhdpBEpMUgq8pDMUIpO1iPGwIjCJil6
	 Vn8KtGoObrOIyC6YHnJIGLtEOgX3eddEk3qjsHj7EMbEm72g9g3JlxOlP1FhmOZCaSp50
	 ffPVdmV8CeNqRj7SDPA0YRPf0ATdcLQrY/wEpC4b0qkgZnXRjNtzUEf8r2U7SBzuzPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EEFZz68I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010069.outbound.protection.outlook.com [52.101.85.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EC2606A320;
	Mon, 30 Nov 2026 21:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EC2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EEFZz68I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ga66qPe5wzwfe+GTVqY7BaalMshbAeB/myuijQ83EFQIXnefZBVCUf0484A3jIWa22ieRxi7OyXQxpqgEqEF8VxolxwOxWIFoOATNsZyBddAkJvckGrE3aD+lL/HDp7YeOGnOKKVfxZcS7I6q8xkkDzI5tf63z4abQj5Ta0eAcirKoDc4phlySTtQJ6lkwIoTNoonwE6KcSCmR08F6epknfttzHAsUVcVdfOIywyDY4NdLWorIPh6fms6TbRA0lbC4+S8hAhdv8x/ANm8tdzrteJO1dJ4Hw6tI2l16ctdTOqVk2HCVjZnNstJdL+mSetv7jREXSH7aJTLkCJ2AbVVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BOg8kEQC2K32yoAmtEbjQRnchFfxAqKIVNzfLGr9FNc=;
 b=PJIFMlfC8T5UluJW5TADbgfwZsa3V5gqftTkmH0zUyfprSN+sT7bpBSa6hH5id54dP9AWg9ep2BjyJjZw8SMVzdsFHRYj4Yh+zKDmEWvF1LYlJSFvgPfErGvEmc2czh/G2s4zXL8EGdF58CN8KDLSTgZDcj3KpgCiAg4hx9KyPebzVdjo69W/Wro91OdBW5i2Fk5hpNNlzACzIivrAwN85G0Wg1aQRbbOWleY61E7ziTXO3EGuRe+Sh/ULKFCBtjouNXadt7lJgd9Ma36y9ZghGNfAk0CNzgiiKEbjbnCfXQBMuxk8e7svZSaBdL7s2wnHeEXmlccq9X2uKitx2+Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BOg8kEQC2K32yoAmtEbjQRnchFfxAqKIVNzfLGr9FNc=;
 b=EEFZz68I0Dzk9fDsb6M2iBVTXmKFXjhUGjySVTUeXTEbWpG8WwMViFVJIMCffZk5PeZZjmUKwhswyDC0IKZbrKal9XVUjzjY+gOhJYyZnmZMMvmes2Ng+IWxDSoN6R9OGmAzL88h4T06lmJddq9tWsl2Nmg1+h/J3xDewNjKQWE3DjDXYKkxAnVH2mP2KHZQOSYLNGL8bfQYkv9vAZiFQDdR8ne85bOxq3ydhTvP1EpMqbL8gr0RWPNwquuuHnZeaWc4baUsbNL6kj2o/6GZyquV4q2cPxTDIQOXPm76mn21MEXrTPit/6gsF+eSqt4OhssKZX2LOnI7wM+trRwx5g==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by DM6PR12MB4043.namprd12.prod.outlook.com (2603:10b6:5:216::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 21:46:33 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 21:46:33 +0000
From: Brian Mak <bmak@nvidia.com>
To: Mario Limonciello <mario.limonciello@amd.com>, Hans de Goede
	<hansg@kernel.org>, =?utf-8?B?SWxwbyBKw6RydmluZW4=?=
	<ilpo.jarvinen@linux.intel.com>
CC: David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
	Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
	Matthew Garrett <mjg59@srcf.ucam.org>, =?utf-8?B?UGFsaSBSb2jDoXI=?=
	<pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>, Armin Wolf
	<W_Armin@gmx.de>, Prasanth Ksr <prasanth.ksr@dell.com>, Jonathan Corbet
	<corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "Dell.Client.Kernel@dell.com"
	<Dell.Client.Kernel@dell.com>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 00/10] platform: dell: Move out of x86 and support Dell
 XPS 16 Creator Edition
Thread-Topic: [PATCH v2 00/10] platform: dell: Move out of x86 and support
 Dell XPS 16 Creator Edition
Thread-Index: AQHde5/BufZnwY1GvEavRAJPiDdBr7dHKFCAgAAI9wA=
Date: Mon, 30 Nov 2026 21:46:32 +0000
Message-ID: <7a2e98b4-cee3-48eb-a885-d70f2eae2a41@nvidia.com>
References: <20261123230905.13899-1-bmak@nvidia.com>
 <efd2b44c-9503-4b48-835c-75364069fa48@amd.com>
In-Reply-To: <efd2b44c-9503-4b48-835c-75364069fa48@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|DM6PR12MB4043:EE_
x-ms-office365-filtering-correlation-id: 74c5b3d0-4ce0-44af-9aca-08df4f2b6652
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 aFVyr92QwASzSDJYtFvL8AG72H6kIPc3mbzbWY/DcrhRc8Sc56Mm3kBhlbLUV35hEE5eVpSRLMUfAD/qKCUSlSe/gh07jAMYVL9RZO6xtU0saaC51mA9K2/eu6dwr7JfQ4n8EXeMOck8ZZ8BdJhAH+gFAAvKKrDg8u7H2ST4obgNghQhlwoSpRACElkniqB/IFLzCD7ESNAjC913BO4Foywg/ui3L7wSneIaarKTFlZhZ/TzumdfZf9pLspCYVOp4eqqq6UQ8LCpHdIp+NZyb21m5pv7qKCLBd61s/gl4zTVQj+I9lSOU8gg3cABlM9pGItYlYl8s7F468VGynwJl5auxU2QDwq1Lolxn3aUNWJwDi3Yk7W39xBwC7Wz61WOK3yChkfT7cf117RMMifUsrcL/FrOph5qRofzuPI2rgvx4u0RBS0QpxyuVYWT6guTr5ypNiCWw2QxJ24XoirWHGiXakjc9j/wGAsf7kUS/KtUQnXVy58/LafLe71oNO61rF98viLabwCbOI5Jg5jMcwyeIw2G+yqrae0FKE3IzFhyb+kKKNUpInfQJoDDsrFGSOQ7BExbDTHOFqPFZhag2eJ2RintuSCDMe/+WlHAPQZvFPN9W/+Ns8ez/UXDRP4z47Rs/KHqIcSgW0biqrALklK46NQDgrue+EussH7hvc8NESMxkC9Dfm2x6atSE64hwGJuZ7u9FEepPnRF0m6j1dtuUTkLlJhdQYtb615sSow=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UWdhQWhHS2pCV1YyOHF4bURaTWR0dUplclVnSlg2UTh6VzExcjJhSGRsWkxW?=
 =?utf-8?B?YUxNOGxFOG9xaHZvMGpabnA5ejRwUCtGSzkydG5ER2JlOEhETHU5U0xqekNs?=
 =?utf-8?B?U0JGSmtNdUdJV3ZEYmx4MjlGQjY2VzhmMzdRczZpM2VDOUF0NjNldnRYTVNN?=
 =?utf-8?B?aUtGMWRwTWVOa3M1dVN6VVNaQ1dKRmNaZjJRYWRxaFdhR251cUNsOW5Wai9u?=
 =?utf-8?B?Q21MbmNhN3ZtUzUzZzkxODgyM2RFVWJrd3hDSkowQXVwZWpOdWZPQ0VsT2p2?=
 =?utf-8?B?U0hvMndBSkxlTjYyKzcxdmVCcGFjcEk4QTQ5MkQ3TkRPNWdtK1I1cXdLM0Y4?=
 =?utf-8?B?UXRVL0xsQXNIZjRvR1RMM3hreVNScFNFc3pGZ21zSVR6SS9XVUNLWjFROWhM?=
 =?utf-8?B?dE5MS3g3Nnc4V2JvMXBsTDR4b3ZGRlJTcmhYSmcrUTRYUnRtMXRrMW9RQ3pF?=
 =?utf-8?B?UXBGeXdZN3RMblJ3TmI0VjY5cFZ0SG8yTjJTLzBNb05Wb0lmUWpxQVFZem9Q?=
 =?utf-8?B?d2V4RVZQNklnNC80YmgrNm5YVnR6UTc3Wk40QlU1NnhVbkM4Uk9yTEExVFUy?=
 =?utf-8?B?bnlOUUhzSHB0RE85ZXFnc1NndG9mYkozMExwU3pydnJtNERCRVA3ZENIM2tU?=
 =?utf-8?B?bDhOeG5KRU9EQjdiQmdnWW9GYkVlYksxNFFsSEI5b2JtcEcybjJFN0U3YTlU?=
 =?utf-8?B?YkMrK21JaGdOZ0g0SzVRZjdJeEt3VVkzUm9tOGRwc29iSlBSRjN5NlZDa2tV?=
 =?utf-8?B?ZmZRSHlXRFZrOXlhdEQ5ZGpXcDJPQWtjdWhheWtuR0R1QmI4MTZPQzk1cGFm?=
 =?utf-8?B?V2JsN1laZm5ma0E2TyticEFJclBWYmFGZFpqMkc3ZmdKTXhYSTlCaTZvSmg4?=
 =?utf-8?B?Znhoam04eVJMQzFhTzZHZSt5QUJYLzR1bEJ4Qk9sQk4vdVBDYjEvYUtrVFlp?=
 =?utf-8?B?TmNnU0VXdEpNNUtNZGE1YlZjeHZxY2ZtZGRZMUJqandUWmZrc1g0dkcxQVh4?=
 =?utf-8?B?aGtEVWRuUEZkTlJ3TTR6TFVMaWdWalR3MFNMTFJWNFBSRDQ3OUlmekVvVjFB?=
 =?utf-8?B?NHoycWhJTk1KZkw0dStCL0lyK2ZqVUIvd01EVHBhbDZ1bVR1NFdFcnJ4MDda?=
 =?utf-8?B?YlZwbVpOYXhJSHhaSDhvcmVuYnV0SGJpMUk2Z3hNWnJ4OEViZzNnTWRzVFdF?=
 =?utf-8?B?dU9vYkZWbGw1ejF6ckI3dEN5a2toVnZMTGxJc0N3VGpnTXRTOWtpSGRHcU82?=
 =?utf-8?B?SE45cDBOZ1dEa01OZ2xTaHhjTHhhdXpIeVVpMkpFNVpXMDhRMFRQZG1mQk1Z?=
 =?utf-8?B?SmFId0h4U1FHYTF1V3RMQ3RwRHZVVGZvSXpGeC9uMHhydUwxTysvTnpWbWds?=
 =?utf-8?B?a093azBkL1RVZ2VydTFnRVVoWlA5WXFxZmtzRGtpaGp5V2VOSEpHZWkyV09L?=
 =?utf-8?B?NGt3Q0hWTTQ1V2VuM2tJVDFtOU1uOTh2S2Fva3V2TXdSOXcvQ29FZHZXSEY1?=
 =?utf-8?B?MzY1QlVuUDZMY0F6YjJyOEJ4VFdzc290WTdpbEM0UnRjY1pSdlkvYTZvdnlO?=
 =?utf-8?B?MEFudXZWMU81Q1VmeStxTTk2U2lFemlxOFoxTXlxMTFGQ2VsTTBNeGJPc09l?=
 =?utf-8?B?cE9OVGdHWUZXVWZnTVo5K29rVFJCdUlhUDNZK2JENTlzT2ZZdnVwc0tvb1hn?=
 =?utf-8?B?MGUxVXI4ODAvbGtNTGkxeElacFJuK3BvaHZTYWRXczhkWjZCbmxoTURrd2lh?=
 =?utf-8?B?d2JRUnlCc0w3RE9oMmxmNE8vV0NLM1g2RDhJZU0wWnRJNStPSzloVlMvcU1E?=
 =?utf-8?B?WjJOUmliWkpTNW9HaUxjRjREM2hCb0FzWjhyb1p6cUJBbkE5RUNlT2hoQmgy?=
 =?utf-8?B?bkszK1pmTTd1cVllSW1rK20vdGZxZzMyVnN4akVKUW5GeE83SWFweCtHZDRF?=
 =?utf-8?B?enVtY0JhU091TlJNQmFrMGpNTzVFNEJOZC9UTThGL1h0dGRnRS9oWFNmOXlX?=
 =?utf-8?B?eWhLL2xFY0pCT1R1RjQ0RWlYcUtQSzNXUS85Mk5xUFBFbVFLdzhSSkM1bFZE?=
 =?utf-8?B?c1JSUXhOUjBWQnZYbVhoUVRjQjE1YjhxdG5QbDhrbFZYbTVGa3JsUkVFYjNH?=
 =?utf-8?B?MlNJY2UxdFlydnhxRmxza2wrL2tQVXAwcXgwUlpQZnRRTzJyK3RySjBOZ3c4?=
 =?utf-8?B?RU1lRWlmYkpDd1lpbGNHbXlZTWRJZW1KSDd0YklNT2owVVErOGtvZlhLbTly?=
 =?utf-8?B?MEhPT0RMT3kwcTlKblNtaDNlcXpFRmJYRkhYdWY1MDVCN3lVY3VxTVVIVmZE?=
 =?utf-8?Q?yAWAGPWE6Po0qGVLl8?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EB9AB0E541A63F45977998DB950BA437@namprd12.prod.outlook.com>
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74c5b3d0-4ce0-44af-9aca-08df4f2b6652
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 21:46:32.8088
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2dbaGE+mMa5Fb1z62IC2aiqQCgjgN6C5tYzl14xSYawwbctHf3Pt3Mk7Pk1qliTl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4043

T24gMTEvMzAvMjYgMTM6MTQsIE1hcmlvIExpbW9uY2llbGxvIHdyb3RlOg0KPiBPbiAxMS8yMy8y
NiAxNzowOCwgQnJpYW4gTWFrIHdyb3RlOg0KPj4gVGhlIERlbGwgWFBTIDE2IENyZWF0b3IgRWRp
dGlvbiAoRFgxNjI2MykgaXMgYW4gQVJNNjQgbGFwdG9wIGJhc2VkIG9uDQo+PiBOVklESUEgUlRY
IFNwYXJrLiBJdHMgZmlybXdhcmUgZXhwb3NlcyB0aGUgc2FtZSBBQ1BJLVdNSSBhbmQgU01CSU9T
DQo+PiBpbnRlcmZhY2VzIGFzIERlbGwncyB4ODYgbGFwdG9wcywgc28gZXhpc3RpbmcgRGVsbCBw
bGF0Zm9ybSBkcml2ZXJzDQo+PiBhcHBseSB0byBpdCBhcy1pcy4gVG9kYXksIHRoZXkgbGl2ZSB1
bmRlciBkcml2ZXJzL3BsYXRmb3JtL3g4Ni8gYW5kIGFyZQ0KPj4gZ2F0ZWQgb24gWDg2X1BMQVRG
T1JNX0RFVklDRVMsIHNvIHRoZXkgY2FuJ3QgYmUgZW5hYmxlZCBvbiBBUk02NC4NCj4gDQo+IFRo
ZXkgd29yayBhcyBpcz/CoCBIb3cgaXMgdGhhdCBwb3NzaWJsZT/CoCBJcyBzb21ldGhpbmcgZW11
bGF0aW5nIHRoZSBTTUkgDQo+IGFuZCBTTU0gbW9kZT8NClRoZXJlIGFyZSB0d28gYmFja2VuZHM6
IFNNTSBhbmQgV01JLiBUaGUgU01NIGJhY2tlbmQgaXMgeDg2LW9ubHkgYW5kIG5vdCANCnVzZWQg
aGVyZS4gVGhlIGZpcm13YXJlIG9uIHRoZSBEZWxsIFhQUyAxNiBDcmVhdG9yIEVkaXRpb24gaGFu
ZGxlcyB0aGUgDQpXTUkgY2FsbHMgd2l0aCBGRi1BIG1lc3NhZ2VzLiBUaGlzIG1ha2VzIHRoZSBu
ZWNlc3NhcnkgZHJpdmVycywgbGlrZSANCmRlbGwtd21pLCB3b3JrIG1vc3RseSBhcy1pcyAobWlu
b3IgdHdlYWtzIGluIHN1YnNlcXVlbnQgcGF0Y2hlcykuDQoNClRoYW5rcywNCkJyaWFuDQo=
