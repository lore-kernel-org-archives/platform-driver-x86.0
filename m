Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797552267;
	b=2lpHr7wBPW5viZSauExKV+CD+nHhVeTeze5i422nKnlg8Yp0nwWTdmDY/EVbU+D+bbkx
	 9UaSaW5gQ/eYB5O3GVlWm3CTlkyW+wbdjRSC93gU4C9zUqx9FUCPFzCgryV3kwWIqBy1+
	 ZRIQ2neq4RuH96T6lqShMm5vKS3dJv9byXbMkWQ/eGcKyJmCpd2eRUukuJkrTwLB7d3N8
	 TY2QUI6quCu+0q79e4H0n/Bhoq/rc3QauRCeTEvLB+mnBIhwvxOCOVynE8he49djEFGgh
	 07SdUlmDTL8oGmGWo1fqAPU/CSh658YLbtuySjph/lTUED72YUFrpuVSR31gFw2jSDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552267;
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
	bh=ZhkaJM6M7Mtk/wpopvuklL1ZSJO1kTc94P9JrmpByzs=;
	b=3MOBN8YG4tVsgeSoH42PKPokvu2sLRUPoLixJmJN9C1sXApSyh6pK+a2JOvJp3QfbIRi
	 O+bJAdiiaq1caBDwZy/hPawipboywj4XJ9PB8a9V59E2nz2sbIHUxnZ0YXsbyVhj6Gj+t
	 Gm+JHUYK1KU7TngVoXd2sWIhScMmno+X0eu0t7RpO0rRWGM24xII2BjXQWx+8DY1WykLO
	 nD9ylJpxO/LhlOJBoQhKVBa6PlBie+66c9HrPaH11ydh5o39Q7glMfQJA6B6s+1vKLmdG
	 a0iDI4gxplXFq7L2QS5TgDsPm8KH56ljJVJhpFtSQ3AcywI6/I1UTRSt3OLVL+d/Ggw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IacdJICG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.25
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012025.outbound.protection.outlook.com [40.107.209.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C09606A31D;
	Fri, 18 Dec 2026 00:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IacdJICG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zN/B8U6mMSwzENMRHKpOiPT143a7EGtpueRoXMGFp1JiM6jy0d5GaDF8RJd0wcSy/cuo9D/WBzKlY3H+2Zcy1ytAS24tRDiiZeYxLKSC0INWrbIkMpSwoSK5U9Mka93FzwJ7aD6TCkjXxtY2opxh4quq2lsUeGKsxEv/M66wrU4oSgEAtqT40D8gVanRxJuxG37yZI6YDo45QVgMPmVsQnayk8lC29lta3iSUia0YSCC9DSKVwuzej48qO8GB5G4Yfyo+tG7duI0KGkk0PZCqyOXKHTMszcl4sPwm7m9vq5m/S/JYop0en1O5TiUdh2kZ6h8/PwC6z4lWQwIahAYTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZhkaJM6M7Mtk/wpopvuklL1ZSJO1kTc94P9JrmpByzs=;
 b=RyfVdmgFcaZs8xbZnlH7sE0NSgQYrKcllLpHjnw7BGLMr+Wmd2T86kD3L05WVcTJqNehG1eKRQ+bEqdDIKnI/NzRytXw8Sko871vIdOjWT7Ec2RHoiaQ6kN1XhZTLRIRwhli6nX48kHGEPDn9jo+j3krKMCZkAGOpmq5hgKofX332POJKw++e7bTcwwhUa/beU6MO8/NGw4Z4ezO5YBQBgOmNIvcHNP1ayz0BOPpOHRek08TJu5D8JrhLDFdmagVohOEZ8hB5PrR+8SQyQ/SxHQP1jFCzT40/DuL9JUzaKb2JcEQRhsDy+RlAPpDnWHg4Ovt4/tcl9t8sZgDaxar5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZhkaJM6M7Mtk/wpopvuklL1ZSJO1kTc94P9JrmpByzs=;
 b=IacdJICGCXmk335bwlvJ0d5JwZp4qUqWN+vUjIMCBXayFfbaTRQ7F42BmqzphsKUwEIrmBB2TRFVg+TYD4BdCac7dgB0mLdgZmpji9BcYbNTUeeCLdESmwQBJ6vtEvkZA2O8J/6K/6BEN/SlKYVAkhcnSX64N5kwiYZBxBMODWN9orj3pZLkPDCOokOgFAPTFxePc7ajLkWGLCu+cAbcVihjWHdC/ckuKMq4DOnWBW4JLwOtNFgYUvw+aYTKl/+uJgz0TrD0NzvtBvZCCVSWTD+SA6WUH5iGzDqKy2WrBmwuWDeseWoZDf0Kp5rk+QqocmrkbUyrLazzXwAyiGm2Bw==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by DS0PR12MB999105.namprd12.prod.outlook.com (2603:10b6:8:301::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 00:04:21 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 00:04:21 +0000
From: Brian Mak <bmak@nvidia.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>,
	=?utf-8?B?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>
CC: David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
	Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
	Matthew Garrett <mjg59@srcf.ucam.org>, =?utf-8?B?UGFsaSBSb2jDoXI=?=
	<pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>, Prasanth Ksr
	<prasanth.ksr@dell.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 3/9] platform: dell: Move out of x86 directory
Thread-Topic: [PATCH v3 3/9] platform: dell: Move out of x86 directory
Thread-Index: AQHdhplFINWgr15X00yjFprbFAOlVrdh1S8AgAAkRwA=
Date: Fri, 18 Dec 2026 00:04:21 +0000
Message-ID: <06d4e232-351c-4af3-a998-c6dc5742763c@nvidia.com>
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-4-bmak@nvidia.com>
 <4013c42f-2be3-4d9a-8e43-bdbf9f8c4b78@gmx.de>
In-Reply-To: <4013c42f-2be3-4d9a-8e43-bdbf9f8c4b78@gmx.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|DS0PR12MB999105:EE_
x-ms-office365-filtering-correlation-id: 3afaba89-5e92-49d2-e25f-08df5c9a77dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|7416014|376014|23010399003|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003|261021123027099003|261022075727099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 jnZuMzmIM1XVcflbMNqj33sUg2MJ6uhFoYejvIr5XrKXA+RxfZd7K1l+IUPnFMte9f5TGYCmAzhUQvEOdvCMgI303CRFCB4RSlRBsZv3DBSXh5HDz6KwkBX8IOMRLCx+InnXjrhAGKE4N6cy901zSyxeUhe5DLInwqSZBPJzi05wJlQXpKU3K0b7lxXyk4VkbHHkgr0uzgZJb5VOUMH6QQCOxRAnO2fMNfc+ZgER2gavjZuAngqH/Tt9MFix3T73NQSDjAhFXoGLjP/n3MLpXF0+KzOIEyMu0G58/ZoOQCJkbpVLFVBZfoAjpWAw0nZDPksIjyLO+vL8oBLIPIVJNE5bx+CeD9uRrUHYlO3eTKepj4owBUcVyCi6BMfARfpT3EO6hAEGa9K17L53S3HfCYflBsbF5q/dXM0EbpWU5IYPkycGPLu7GYK0EXnwcWrbDYpig+s6eof1/EPRc0snAShbTtlO6pJyn+8Z3cN85EXdHBNKj0ASmWet40DdgiXw9AR5BL8O6IZnaaTKPPoMnJQhYqF/yQ9dMa7OxIDRPmMdXo3MKCDWDK67/qEqZb/U2FwW/Qu9oRsT9Bo/Z6dHgN9rJDnGNrixGzcJf1/6gNHyQoGIKRmPnXa5op9YNoFLG1MXe3nDxAVS1TedksS0a5D46VdiGCCLOT0RLSVbeKb51fA9n+NhIe86Tw1AQBye2n2MUhxSe3ccse+e9xrMyQba7nofUWUV6TNStczEU5A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(23010399003)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261021123027099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b2tmaUw3ckpmODMwd01ic04vWDVFVGpjY2hnZ0UrWHcwMTNKanpuZWpBV2Fy?=
 =?utf-8?B?aTd6NTU2M0RZR0FVaVY0U0JqTC84YUxxYmJBZUlSckVlZHVNeDBSYkdKSEV4?=
 =?utf-8?B?NHR3aUpnOHExQTdnQ2VqRjVGVVMzYWoxTFdhTkcwOWZwcmV2dlF3bkFETURv?=
 =?utf-8?B?RTdCU0ZWeU8wOWNwdzVJSjZFeE81MnIxUjFVS09XMVF0MlJGbXhjMm8wTXlN?=
 =?utf-8?B?ZS9ENmM5OXdPRU00VmdiQVVjQWFsQUxxRVYySDdvNWoyWEJsVlNGdzRoU1la?=
 =?utf-8?B?Vy9oZjQ5TkY0U3ZkeWRMVVdGQ0ZVNUVFQXAxajdCTm1ianJLUFdGdlg2VHBi?=
 =?utf-8?B?YitlS3g5bmlkRnR6TGRqM29LTUFiVTRucys3d3NJaUJ1endNYTl3Z2JCRk5r?=
 =?utf-8?B?cUxic1NyaHc0THFWWk0yWEUveTc1S1V0ZStlNFJOZmFRZHFMbFAzWnVTQ3Ev?=
 =?utf-8?B?YzV4bXIrYTF6UFlVd2c1VlgrS1k0MDd4UzRPY2l1N2E2cnUxQ1NWYThNcjV0?=
 =?utf-8?B?bFpNRUlWVTZIS0FaY3lXdG01U0l0QVNvdHRzaWlGK3Z2T0p2QXFWT2Y2eExV?=
 =?utf-8?B?eER3MG80SGMydjUza3NHWHVtWWtDZ3hhNyt3QjlWbjBGUUwyekZJRUYwYXhE?=
 =?utf-8?B?QlpQRmZMV1ErM2hBTlBrN0VzdHpveGk5d3VpNjdGOVZwWFc3MkgxWitzbkVj?=
 =?utf-8?B?bkZOaUhjUVhEcTNpNHQ0WnlTSGZHOGYvNkxXdHFmdTV3dStIRW5UYTRhbGN6?=
 =?utf-8?B?TGdiTkJZU2p0Q2tBcUVKS205S0dsNURUcGtpL3FrYzVDZVMxM3FVU2R4dDhT?=
 =?utf-8?B?LzhpK2VxUTZISEc2ekNlZTdNbW9GU3Z1ZHpjMGlLdGxSQWxLRWE5MHJ0ZjAv?=
 =?utf-8?B?bzZ5aXRVSVZlZ1J3Um50MU5RMXlXcU15UTNkYlFOSG9iUU9ES01vRUhOdTUy?=
 =?utf-8?B?QUJ3NGdFRUhmcXp6aVhLM3A5RTFDaTRPT0crNkYwcjNZelRPRzJZbVhqendx?=
 =?utf-8?B?U2tDRlpMb2lQaThyY3VvTWRFVGRlZUhzS2NxZkQ2RGlCeXdEODdTNWs0Wisr?=
 =?utf-8?B?Mkt0SVJMTWFBZUpuYXlZdVIvbGlnY0Y5K29vYkttODNXSW9OWHQwVE42SVZ2?=
 =?utf-8?B?ekhNUHplbVhqdmgrWkVncVVIZHY3dXNUVUhZYkxDY040dGhaL2xRRjduWEhp?=
 =?utf-8?B?eEI2T0lBY2lCUFFDYzFSNmF1UnA3RE1CU21mdnhZTW8vZ2x0aS92WUt6S2gx?=
 =?utf-8?B?UGVDNTJRTHBlNi9MdXBRRjltc2tQNXNOeXVaM1lhWXhab1NDK3RYSTd3R2Zi?=
 =?utf-8?B?NXlvc2pNRVRXdkFGZmRFczc4WVpYL0MwdXQ1TmRvbE9FOEJDU1Q1dzgxYU83?=
 =?utf-8?B?M0xiOTV2LzdNWTl2L0lsSjdVMHE0Q2s2WEw0aU41SDlqY0lFN2pKbk96M0dX?=
 =?utf-8?B?MldOQzdvYy9DeDdFQVBlRDhnUVBjY0ZIVWc3dUYxRzd1Z3A0UmhLUDJMam1v?=
 =?utf-8?B?YXZxOGpBNjVpd0JubDVwdGVFUXY5c1htSFphNC9CUXBkWnBwM0pyTTB2Uitz?=
 =?utf-8?B?MXB0dzQ3WVJ5SUJFbGtNTDVaZEEwcVV4eGZ0bVpVbmg2UmFUTEhLa2JiUGc0?=
 =?utf-8?B?WEVwU1NOT3B3Rlc3ZXpjWmN0ZmFGTE53VXhaeEsrVnFpaVMzSmtXYzhBeERW?=
 =?utf-8?B?RWZmcWhFWGdFRE15dFgrbUpEUDNVdDZ1SE9rM09tMDljeThoaGQzL0lpTE9Z?=
 =?utf-8?B?OXJOemhMUnJTL0ZvTVoyZjhRdlkwLzVyb0NWNjNma0FZWVFkT2VvdzZiQjBY?=
 =?utf-8?B?K3hIejBoU29pWm02VndzUHRGN0FDdFdNQ0kzL0NqNjB2WkNjazlFVWdlWlRL?=
 =?utf-8?B?ay80RDNYVFZWRmE5UUlGcXhpVHVLckVBckF4Z29CRllTZmRiTmUxWGZud09H?=
 =?utf-8?B?aEZpZlo1MFVRd1hrczdOT1FKSzVIMEZPMysyUmM5bHdJbWptWDlsUkxOaklX?=
 =?utf-8?B?NkhzUnZRci9iU053aWhEbGRzUmxINi90eEtpenNoTnFwUXU3QWRSeXpzMzZs?=
 =?utf-8?B?Q1JtekIxcVI4UUUyL29adW9mMmpwakl6OWRCSzFSU2xXMURMaHJTZXRBc3BT?=
 =?utf-8?B?anF4dTg3eEJtMUg1Vk1KQUdNSHNURzBxQ3hubnF3Vk1reExjWVE1TUFWTnpq?=
 =?utf-8?B?S01KbXVxMm9Dbmx3bXVtdk53REFRcHdraUNmeEdJcHBTY0MySHFBMStaRlRn?=
 =?utf-8?B?MTZWV3dIa2kzZUtYYm9xZW92amxuOVJacmt3T0I0OXpGRU1IL04vZ0NuRCsr?=
 =?utf-8?Q?fPzljkmEUZME1Due7S?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F8E48CE09E65D741BD94A7C3DF27186E@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3afaba89-5e92-49d2-e25f-08df5c9a77dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 00:04:21.5436
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VhDgKt4xMXTpRCCJdxcQ1ELdVH9YVGLWDOrD4Qq+gTmmVXwFmQnlTpI1K21XISiJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999105

T24gMTIvMTcvMjYgMTM6NTQsIEFybWluIFdvbGYgd3JvdGU6DQo+IEFtIDA3LjEyLjI2IHVtIDIz
OjE5IHNjaHJpZWIgQnJpYW4gTWFrOg0KPj4gV2l0aCB0aGUgaW50cm9kdWN0aW9uIG9mIHRoZSBE
ZWxsIFhQUyAxNiBDcmVhdG9yIEVkaXRpb24sIERlbGwgcGxhdGZvcm0NCj4+IGRyaXZlcnMgYXJl
IG5vIGxvbmdlciBqdXN0IGFwcGxpY2FibGUgdG8geDg2LCBidXQgYWxzbyBBUk02NC4gTW92ZSBE
ZWxsDQo+PiBwbGF0Zm9ybSBkcml2ZXJzIG91dCBvZiB0aGUgeDg2IGRpcmVjdG9yeSwgc28gdGhl
eSBjYW4gYmUgcmV1c2VkIGZvcg0KPj4gQVJNNjQuDQo+Pg0KPj4gUmVuYW1lIENPTkZJR19YODZf
UExBVEZPUk1fRFJJVkVSU19ERUxMIHRvIENPTkZJR19ERUxMX1BMQVRGT1JNUywgYW5kDQo+PiBh
ZGQgYSB0cmFuc2l0aW9uYWwgY29uZmlnLg0KPiANCj4gTG9va3MgZ29vZCB0byBtZSwgYnV0IHBs
ZWFzZSBkcm9wIHRoZSB0cmFuc2l0aW9uYWwgY29uZmlnLiBIYXZpbmcgYSANCj4gZGFuZ2xpbmcg
S2NvbmZpZyBzeW1ib2wgbWlnaHQgb3RoZXJ3aXNlIGNyZWF0ZSBjb25mdXNpb24gaW4gdGhlIGZ1
dHVyZS4NCj4gDQo+IFRoYW5rcywNCj4gQXJtaW4gV29sZg0KDQpJJ20gbm90IHN1cmUgSSB1bmRl
cnN0b29kIHRoaXMgY29tbWVudC4gSXNuJ3QgdGhpcyB0eXBlIG9mIHNjZW5hcmlvIHdoYXQgDQph
IHRyYW5zaXRpb25hbCBjb25maWcgaXMgZm9yPw0KDQpUaGFua3MsDQpCcmlhbg0KDQo=
