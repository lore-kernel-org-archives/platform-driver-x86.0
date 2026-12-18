Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797552641;
	b=47KNE94neI2aGN2n84JoUrtJQSdNSXHQIugzWJGic63g+yr0PYl1AA+9FJM8AANnmiPQ
	 S5dr4l2ebMYhIwH1ER8gnkZjl6X/yE3gYvvaUi1YZuoQj8qykzN+Hymkhq/1X9rwuXjQa
	 JaQurJlRRUo/gAwYJZY9MPsdmldt0K+5WeUA8R2HHSvCHphohBtHlDNTnzytp0d00un89
	 gYGBwaihKPtttelJb1qgTRGBmSAMz2eUCvN4s8+p+oVDOIyaQ7ZWB4j3noFgHE4R9NX2+
	 ek/bXshK3s6y800YSY9wFh3aw6JmLSUsiVPiYZl8xniCqcbD3pFH1fdnWEOAk+Yu/lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552641;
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
	bh=yEh7AJ4pupwO5nS4XM+BzoEXKCpzrMZcn0PYM8kswWw=;
	b=HuP6LUdDU3GMwOzQq75VpuYExZ8MHIxeACbRsSxbVBQx8wz3kaqooxn58u+IkUT1riPQ
	 PoZLcEWISuQnvBiZ5yVe/euD/7pwp/WsI7ovSWhEFMWGjtdId4WWihCNSO65jOOXqO62m
	 oGaTjP8VhPcKzSeLQLLLy8coW9IW5M/ptvdZq6vIodQc2de8jbswEn+pAgn9UuW0yCBtY
	 9T638RH25sH9qQblQlG54V1/vhR3yObW0YSZ9T3ps8miWtD+9B0PV4l0GOHj+d6NsYx6C
	 En/7+8o9XZnKw7vC78bjWI0sIOjrl0CG2q1WxC9gvaiIli5sOg3/IIblrQl+3c9SYHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JWRAOd9w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.13
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012013.outbound.protection.outlook.com [52.101.48.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5114E606A31D;
	Fri, 18 Dec 2026 00:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5114E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JWRAOd9w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NlYI0ys/TVRJkOaOV2Jj0FiqZv3xltBbSw+bfTxulXVv5GEYXrMB0LGnb7y4tAj+B6vnHqQwpQo9w4b7XPCB9fXb4didHvUUssA4RQMCgTyvuFlQ2CBxAQdhfN07oZypHvHqJ/Ru+/QkWgJ9h+bZMGtlb8K2CtcAmgEsZKNqFyEUCICjq38huDnG1RzJ63ebh4b9v2ROyNNFLI5sL+tBjYbRu/dh+RqgFC85IJ5lPsV/5QkgYIxxRSf3YQE2T2i5wgJFhbzuMab7j28zffFoqvKRCcxX1Tr5RaLPu+sWyx6RrBAM0VUPsC+6pDjgKq0r+yRhL1CG3YZinbN/pydwqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yEh7AJ4pupwO5nS4XM+BzoEXKCpzrMZcn0PYM8kswWw=;
 b=ufsqB86UhoC2YHXRqHFnjdEKCDd/F4Rb2Fi4UjjhJS57aD+LGGhgUyS9c+4O/t3G+0UV3jh7tGP3On8HzPFu2EpXOwQ1czsY9SqtfrFUx1NEkCZTdqALenBFp2P6hAfg9vBekaXFXu/dIKGJLx6pHcveGOPuJSNsS4ILcL6xvgdMv9ZiKL2KEZpV0A2Oz6wGHcMKFweW8ATLjhGaZekEwBwq3JT08oPa6JUKi+x+j7tHf9Fp9LbsVD94KRyp1FqodfB7B/fiK4+LzCU6X82bIhSGHsaYoUTEWoRp5YGeuxe5fmcBfL64l9IWC7WHu78pTe9rG8/i9OuLzSCh1tBvzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yEh7AJ4pupwO5nS4XM+BzoEXKCpzrMZcn0PYM8kswWw=;
 b=JWRAOd9wk8lZ0Dv/4IrbuxqTmP7uVzrK/nA3u2PyxkLc0a5RMO2XnE/rKZlwdtUiPHsQCVEqPYIeV/exHOXZ9al25p2mW0P5VY//SXcdKrfkUte84t3mLWmK25NSilTTN44B0YAg8LKHgYefPPwugbqLppujadAO2yzuxhh9lpDnAvVoQMlkZar5j9MkOv4F76dlv3wPKGY9l0MlKW8x6i61k6W0XpK6EZkhcbKdMXFur5Chq28ndikl6CFeZAtOg9AGX5R8jtb9PBTFe0W/CE/NcRaZqbvb+axReJg0P3SNdNKEiZSgMJ0KVUCVFQKEgazACo3GfIrbOMWvz6aQsg==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by DS0PR12MB999105.namprd12.prod.outlook.com (2603:10b6:8:301::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 00:10:37 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 00:10:37 +0000
From: Brian Mak <bmak@nvidia.com>
To: Armin Wolf <W_Armin@gmx.de>, =?utf-8?B?UGFsaSBSb2jDoXI=?=
	<pali@kernel.org>
CC: Hans de Goede <hansg@kernel.org>, =?utf-8?B?SWxwbyBKw6RydmluZW4=?=
	<ilpo.jarvinen@linux.intel.com>, David Cemin <dcemin@nvidia.com>, Lucas De
 Marchi <ldemarchi@nvidia.com>, Kurt Borja <kuurtb@gmail.com>, Stuart Hayes
	<stuart.w.hayes@gmail.com>, Matthew Garrett <mjg59@srcf.ucam.org>, Lyndon
 Sanche <lsanche@lyndeno.ca>, Prasanth Ksr <prasanth.ksr@dell.com>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "Dell.Client.Kernel@dell.com"
	<Dell.Client.Kernel@dell.com>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS
 replies are too short
Thread-Topic: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS
 replies are too short
Thread-Index: AQHdhplOoj12gRmCrUOM36mR2kULYLddHeUAgAA0tgCAAlxMAIACJWWAgAAm6gA=
Date: Fri, 18 Dec 2026 00:10:37 +0000
Message-ID: <77097694-6701-4dfd-bb2f-185e99b353a8@nvidia.com>
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-10-bmak@nvidia.com>
 <20261214215326.kz7bfj6fkrwmigrx@pali>
 <bf54a232-4704-4a5c-990a-03891d9466d5@nvidia.com>
 <20261216130458.apugwgjzekzsgehi@pali>
 <b8b79e8f-81cf-4a54-99b9-ccbe37f52876@gmx.de>
In-Reply-To: <b8b79e8f-81cf-4a54-99b9-ccbe37f52876@gmx.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|DS0PR12MB999105:EE_
x-ms-office365-filtering-correlation-id: c9dd9f78-4e0a-493d-59f1-08df5c9b57b4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|7416014|376014|23010399003|11063799006|56012099006|4143699003|6133799003|38070700021|22082099003|18002099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261021123027099003|261022113327099003|261026130827099003|261022075727099003|261021130227099003|261102123227099003|261009223027099003|261022115727099003|261021135927099003|10067099003;
x-microsoft-antispam-message-info:
 xEAjb4zF19sD28Xpt868HkFG0s5YhvzRM2ILdgRGUnTuM4jMPxSIj6xpQEfc5JmNA0TNV8Z+niZik7CPYmeMNDbtAZ2d4mAKBG/m+SH3j80E3kPmhAorROVNVlIDyJzr7cy16jjeKhcyCf5c3hyBoGseSDAlQ2Mm6vhNAkHmrZMyrEv07WiL7v1ci/Bjen7LNMOxdp3vZpTd6KJTRedwmw/VJmNXV4QwpwL8ck4gfG9Y9CGz0TexZ3z3f2RV5lP30Nx2LOQWLrZjmakpHoVzAdTdTC8BGRn+d0YNv1NxXBsYWMkNkcK/fV0R3p1/fSzYMEzHUeiYwgZHNpidzgnBolIIJ2Y4/7NlQoVWnqyEz4lNcRr+5Uc7/X8oy1vqX3zFWGiOSjH2XvdAR2I7g7y1LkDphW1t+zhPfkMoPlzpfF0oIVmDjmn1l2BWKjYqJLru3JdcfpxuHBS8gkmjUCbzkVPiQ22eU0n+92ur4utv6rPZmsJ9lu9DFtPZCfwA9xI24b8gTTsjJJzYG/MD902kfWKRVtmqTOQ0Y0OXvs6WVLGUw6XpHlSYOvE53eyZOa5IU4qEuZs050aEtjcMfEDo1dqUqB7/9NJiLXd0kaFsb10nfVgIHX1rMazKCP3nJj5TvWPoqe8EXo59dnDxX0TB+G/bsO14ZmZExeUZ6qKNJtLRgkun9tzmjS+I7XaB1gy/vEgeB/PWwq3/EYk/mJFCp3wcBX5uJR+Vup8bKdcuikQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(23010399003)(11063799006)(56012099006)(4143699003)(6133799003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022113327099003)(261026130827099003)(261022075727099003)(261021130227099003)(261102123227099003)(261009223027099003)(261022115727099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QzFMcGwrVm51bjFkaVNJMEI1NUVpbnhHMVVFdzBCMFlkS2RXdW9lbWE2dTQz?=
 =?utf-8?B?Z1NKcmhQSXhOd1hXa21zUDJEUHFwbnNsMll2bnFHNlFzNWN2YmhoVW1VNEhT?=
 =?utf-8?B?SmYrUkl1R1R4WloyU3NYTVlSWXJpanUzanlsQUt4UnZRWGY3ZExRUFRlWU1F?=
 =?utf-8?B?cUU1MnFraG5WeDBoOWU2U3grcE9saUpoT2xCV0JQN2RBR1Ixdm1qN1hSK0dH?=
 =?utf-8?B?M1MxS2hESUhlRmtIWU5uWFRPUjUwVmlVMld6blFyQnF5YmxGSWdYNFhnS1BY?=
 =?utf-8?B?Z1ZoZ2NvdW4yUnFMSlk4bkJkbmxGdXBMN1lQUGVTam5VcVVWcXNBb1JZeUZs?=
 =?utf-8?B?aUtabUlYQ0JSUDV6L1ZuNWZwWVFNcUYxc28xNTloYmtyY20rVkdQQ251ekNZ?=
 =?utf-8?B?TkRwalZiMExVbmxZNmhTa2VmMjdEUTVZL29vcnIrbHVZM2RwSmROQ3JyLytm?=
 =?utf-8?B?Q29RbG5MVWd0Mm4vUm9CRUM3ckdCaHVmc3hjalB5RlZVaC9oc0xlcEZnZDEz?=
 =?utf-8?B?ZHQyT1BpSTkybTRNSGZxVE1kVWpiQ2Ezc2oyZ0dpSVRUQmYwNVdLczRzdDBG?=
 =?utf-8?B?eER6ayt2V1lnREF1NGR3dXZQSkwxU2dyRUhuYU5CalB4RnJWbWk3Zm9TUFdS?=
 =?utf-8?B?cjdKWjJLRCsrOXZBZEcwUzRtcHJ6QnpDR25CenVXaWZjT3ROM0ZKRzhtWFd3?=
 =?utf-8?B?TWtScjNuaFBGUGMwdnFwd2VIVmlqNC9WWlVIUW5KckduU1l5U29zcEV2MldG?=
 =?utf-8?B?TDlobHE0QjlqWjM0ODQ0R01CSGxLZ01UM2hPaFEzSGRYdU9kTkZ0L05QTElm?=
 =?utf-8?B?ZjM4WklVNzJ6U3pJYTI3My9qUVliMGtVTlh5TTgyUnhRYWlIVEp6TjNMQlU5?=
 =?utf-8?B?aEJDUVNsZWZKU2JGc09lSzZ6ajJvUUVwNTZ4RGl5dFlCa1VrbVdVdVZnM0Qr?=
 =?utf-8?B?SnNxclUrNzZMYnc4V2FOV2treDk0UWFVSUVoZy80QmFjUk9yaTN4L0FFS3Av?=
 =?utf-8?B?bXVOQlBhanlnVUlZQ09uTnRCQWUwSDY2Uy8weHBYOFZPSWswc05vUjUvT2F6?=
 =?utf-8?B?S2p5MmZNTUQva2wwd2poc2RFRGRyR2tVYTNaVmI1SnN3dkk3LzFkaTUxU3RK?=
 =?utf-8?B?SFQ0ZmppeVdsbnNXY3prb0tLbmRVMjJMY0k2R1ZPellGK2YwWVV5NTZtZG01?=
 =?utf-8?B?ZXYreVdiN3FmSWFTOHdvM2ZKYU4wdE5zdHV4ZDZrTE9lbVRPQkdHSCs2bEs2?=
 =?utf-8?B?c0FQNzZNOVB0NExiT2ZzZG4xUTg4K2ZySG5UcjRKNHFvakFlY1l0N3gzRHFj?=
 =?utf-8?B?SURKWWx6MDdWZGlFK2tvN2NXZEtpSWtYYkZvSVd1UFFtYVBZVnV3NnhVQ1cr?=
 =?utf-8?B?UkhOVEJhUDBwcXEyS0JOa2NIaUVZNFBRYkYxR0dzZ3crMWo0U3gycDZSZjhl?=
 =?utf-8?B?K1E5c0EzUVo1MXJwRjBCZjJkZDU0QS94MmNrK0lVdmV4azBsekt3ZWVhRmps?=
 =?utf-8?B?VkZpWmFyVkxabnRkTzBpV3RnR2F2dDVBeG1RZGtacHJzK2k2T0gwSUE4eXZI?=
 =?utf-8?B?UU1Gejh5TFhla1RkdUZYbHRkWlpyUVo1ZUlHczh0Y3BNVDl5dUUyNFRwaDN2?=
 =?utf-8?B?ajhmNm84SDZzYWkxMXBVUGdHaUc0emdHMTFCeS9sMzIyckRhcmR0SS9pb1Jm?=
 =?utf-8?B?SnllaVdUbVpIYmV0a2IwRmEyM3MrRldDeERCbmFKR0RIQ291bTE1Nmg2R2Fm?=
 =?utf-8?B?d2VxUDBZNmp5emFTWEFDNXFZQmRuZlI1NHUxZTdrQjNkblZGR1pkT1lCRkJC?=
 =?utf-8?B?cFpjZ0UyTFduZUQ4Q2VvdzV4SWRTUE1SRXNBZVlsRUNIMnRySVpUMlpQczB4?=
 =?utf-8?B?U1h1SEFCS3lCRVZIVXE5d0laYWs3ZW9VY3FSaG5lVXRrL2dsb0pqalVPdmpK?=
 =?utf-8?B?bjVIdytxa3ZNTVJEbGtCN0V6K2pldWY2ZFF5YjdVbHMySmpKTjRhNldqb3gv?=
 =?utf-8?B?c3FYeVZ3NHEvZElqemVlRk1MZ2lsbFcrVFF2QkNEcUFKUFloellTOE00T1VR?=
 =?utf-8?B?N1pqRkVMb2FqOTYwVkdMUlVIMGhLcmE5QUE1T01xc2RzaW9kTUdsSk1zaGs1?=
 =?utf-8?B?Ylpxajd0RHJnaHgxM1NhdllvejNBRmVMN2dCQy9pUy84aVRraU9oaTc5ZUVW?=
 =?utf-8?B?Z1ByTFMrUlVIdThDNzFQQzlqUmVzbnFuY3B4MkVVRUxsYUVlMDRWVEt1ZUtI?=
 =?utf-8?B?M0NRY0p4dFY5ZlNHYVQrWWZhanNDdlZGZUs0MEZCZzBRTVRlMEFMaWJvNU54?=
 =?utf-8?Q?GDxXk3GpFIV56VeMCF?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DB8B4C688366DE468A45712AE9EB2474@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c9dd9f78-4e0a-493d-59f1-08df5c9b57b4
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 00:10:37.0790
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6Ym8N6dYJ2hAfrzVZL4f+/gafe864bvPin51/6Op3mdM48U0M97s9YZ8F0zvgP1g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999105

T24gMTIvMTcvMjYgMTM6NTEsIEFybWluIFdvbGYgd3JvdGU6DQo+IEFtIDE2LjEyLjI2IHVtIDE0
OjA0IHNjaHJpZWIgUGFsaSBSb2jDoXI6DQo+PiBPbiBUdWVzZGF5IDE1IERlY2VtYmVyIDIwMjYg
MDE6MDI6MDYgQnJpYW4gTWFrIHdyb3RlOg0KPj4+IE9uIDEyLzE0LzI2IDEzOjUzLCBQYWxpIFJv
aMOhciB3cm90ZToNCj4+Pj4gT24gTW9uZGF5IDA3IERlY2VtYmVyIDIwMjYgMTQ6MTk6NDkgQnJp
YW4gTWFrIHdyb3RlOg0KPj4+Pj4gU2luY2UgY29tbWl0IDZmOTE4ZTNkOTVjOSAoInBsYXRmb3Jt
L3g4NjogZGVsbC1zbWJpb3Mtd21pOiBVc2UgbmV3DQo+Pj4+PiBidWZmZXItYmFzZWQgV01JIEFQ
SSIpLCB0aGUgV01JIGNvcmUgcmVqZWN0cyBTTUJJT1MgY2FsbCByZXBsaWVzIHRoYXQNCj4+Pj4+
IGFyZSBzaG9ydGVyIHRoYW4gdGhlIHJlcXVlc3QgYnVmZmVyLCBhbmQgdGhlIGNhbGwgZmFpbHMg
d2l0aCAtRU5PREFUQS4NCj4+Pj4+IE9uIHRoZSBEZWxsIFhQUyAxNiBDcmVhdG9yIEVkaXRpb24s
IHRoZSBmaXJtd2FyZSByZXR1cm5zIHNob3J0IA0KPj4+Pj4gYnVmZmVycywNCj4+Pj4+IHNvIGV2
ZXJ5IFNNQklPUyBjYWxsIGZhaWxzLg0KPj4+Pj4NCj4+Pj4+IGRlbGwtbGFwdG9wIHN0aWxsIHJl
Z2lzdGVycyB0aGUgbXV0ZSBhbmQgbWljLW11dGUgTEVEcyBhbmQgdGhlIGJhdHRlcnkNCj4+Pj4+
IGNoYXJnZSBjb250cm9sIGF0dHJpYnV0ZXMsIGJlY2F1c2UgdGhleSBvbmx5IGRlcGVuZCBvbiB0
aGVpciB0b2tlbnMNCj4+Pj4+IGJlaW5nIHByZXNlbnQgaW4gdGhlIERNSSB0YWJsZS4gRXZlcnkg
YWNjZXNzIHRvIHRoZW0gdGhlbiBmYWlscy4NCj4+Pj4+DQo+Pj4+PiBCZWZvcmUgcmVnaXN0ZXJp
bmcgYW55dGhpbmcsIHNlbmQgdGhlIGtleWJvYXJkIGJhY2tsaWdodCBpbmZvcm1hdGlvbg0KPj4+
Pj4gcmVxdWVzdCB0aGF0IGtiZF9pbml0KCkgYWxyZWFkeSBzZW5kcywgYW5kIHJlZnVzZSB0byBs
b2FkIGlmIGl0IGZhaWxzDQo+Pj4+PiB3aXRoIC1FTk9EQVRBLiBTa2lwIHRoaXMgb24gbWFjaGlu
ZXMgd2l0aCBxdWlya3MsIGFzIFNNQklPUyBjYWxscyBhcmUNCj4+Pj4+IHByZXN1bWVkIHRvIGJl
IHdvcmtpbmcgb24gdGhvc2UgbWFjaGluZXMuDQo+Pj4+Pg0KPj4+Pj4gU2lnbmVkLW9mZi1ieTog
QnJpYW4gTWFrIDxibWFrQG52aWRpYS5jb20+DQo+Pj4+PiAtLS0NCj4+Pj4+IMKgwqAgZHJpdmVy
cy9wbGF0Zm9ybS9kZWxsL2RlbGwtbGFwdG9wLmMgfCAxOCArKysrKysrKysrKysrKysrKysNCj4+
Pj4+IMKgwqAgMSBmaWxlIGNoYW5nZWQsIDE4IGluc2VydGlvbnMoKykNCj4+Pj4+DQo+Pj4+PiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9wbGF0Zm9ybS9kZWxsL2RlbGwtbGFwdG9wLmMgYi9kcml2ZXJz
LyANCj4+Pj4+IHBsYXRmb3JtL2RlbGwvZGVsbC1sYXB0b3AuYw0KPj4+Pj4gaW5kZXggNTE0NDQ5
ZmE2ZTA1Li5lMTA4OTI4NGMyYTUgMTAwNjQ0DQo+Pj4+PiAtLS0gYS9kcml2ZXJzL3BsYXRmb3Jt
L2RlbGwvZGVsbC1sYXB0b3AuYw0KPj4+Pj4gKysrIGIvZHJpdmVycy9wbGF0Zm9ybS9kZWxsL2Rl
bGwtbGFwdG9wLmMNCj4+Pj4+IEBAIC0yNDgwLDYgKzI0ODAsMjQgQEAgc3RhdGljIGludCBfX2lu
aXQgZGVsbF9pbml0KHZvaWQpDQo+Pj4+PiDCoMKgwqDCoMKgwqAgLyogZmluZCBpZiB0aGlzIG1h
Y2hpbmUgc3VwcG9ydCBvdGhlciBmdW5jdGlvbnMgKi8NCj4+Pj4+IMKgwqDCoMKgwqDCoCBkbWlf
Y2hlY2tfc3lzdGVtKGRlbGxfcXVpcmtzKTsNCj4+Pj4+ICvCoMKgwqAgLyogU2VuZCBhIGR1bW15
IGtiZCBMRUQgaW5mbyByZXF1ZXN0IHRvIG1ha2Ugc3VyZSBTTUJJT1MgY2FsbHMgDQo+Pj4+PiB3
b3JrLiBPbiBzb21lDQo+Pj4+PiArwqDCoMKgwqAgKiBBUk02NCBwbGF0Zm9ybXMsIHRoaXMgbWF5
IGZhaWwsIGxlYWRpbmcgdG8gYnJva2VuIGRldmljZXMgDQo+Pj4+PiBiZWluZw0KPj4+Pj4gK8Kg
wqDCoMKgICogcmVnaXN0ZXJlZC4gSWYgaXQgZmFpbHMgd2l0aCAtRU5PREFUQSwgU01CSU9TIGNh
bGxzIGFyZSBub3QgDQo+Pj4+PiB3b3JraW5nLCBhcw0KPj4+Pj4gK8KgwqDCoMKgICogdGhlIHJl
dHVybiBidWZmZXIgaGFzIGZhaWxlZCB2YWxpZGF0aW9uLg0KPj4+Pj4gK8KgwqDCoMKgICoNCj4+
Pj4+ICvCoMKgwqDCoCAqIElmIHRoZSBtYWNoaW5lIGhhcyBxdWlya3Mgc2V0LCB3ZSBkb24ndCBu
ZWVkIHRvIHNlbmQgdGhlIA0KPj4+Pj4gcmVxdWVzdCwgYXMgdGhlDQo+Pj4+PiArwqDCoMKgwqAg
KiBkZXZpY2UgaXMgcHJlc3VtYWJseSBrbm93biB0byBoYXZlIFNNQklPUyBjYWxscyB3b3JraW5n
LiANCj4+Pj4+IFRoaXMgaXMgYWxzbyB0bw0KPj4+Pj4gK8KgwqDCoMKgICogcHJvdGVjdCBhZ2Fp
bnN0IHJ1bm5pbmcgdGhlIGR1bW15IFNNQklPUyBjYWxsIG9uIG1hY2hpbmVzIA0KPj4+Pj4gdGhh
dCBoYXZlIHRoZQ0KPj4+Pj4gK8KgwqDCoMKgICoga2JkX2xlZF9ub3RfcHJlc2VudCBxdWlyayBz
ZXQuDQo+Pj4+PiArwqDCoMKgwqAgKi8NCj4+Pj4+ICvCoMKgwqAgaWYgKCFxdWlya3MpIHsNCj4+
Pj4+ICvCoMKgwqDCoMKgwqDCoCBkZWxsX2ZpbGxfcmVxdWVzdCgmYnVmZmVyLCAwLCAwLCAwLCAw
KTsNCj4+Pj4+ICvCoMKgwqDCoMKgwqDCoCByZXQgPSBkZWxsX3NlbmRfcmVxdWVzdCgmYnVmZmVy
LA0KPj4+Pj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIENMQVNTX0tC
RF9CQUNLTElHSFQsIFNFTEVDVF9LQkRfQkFDS0xJR0hUKTsNCj4+Pj4+ICvCoMKgwqDCoMKgwqDC
oCBpZiAocmV0ID09IC1FTk9EQVRBKQ0KPj4+Pj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmV0
dXJuIC1FTk9ERVY7DQo+Pj4+PiArwqDCoMKgIH0NCj4+Pj4+ICsNCj4+Pj4+IMKgwqDCoMKgwqDC
oCByZXQgPSBwbGF0Zm9ybV9kcml2ZXJfcmVnaXN0ZXIoJnBsYXRmb3JtX2RyaXZlcik7DQo+Pj4+
PiDCoMKgwqDCoMKgwqAgaWYgKHJldCkNCj4+Pj4+IMKgwqDCoMKgwqDCoMKgwqDCoMKgIGdvdG8g
ZmFpbF9wbGF0Zm9ybV9kcml2ZXI7DQo+Pj4+PiAtLSANCj4+Pj4+IDIuNTMuMA0KPj4+Pj4NCj4+
Pj4NCj4+Pj4gSU1ITywgdGhpcyBkb2VzIG5vdCBsb29rIGNvcnJlY3QuIElmIHRoZSBDTEFTU19L
QkRfQkFDS0xJR0hUIGRvZXMgbm90DQo+Pj4+IHdvcmsgdGhlbiBvbmx5IHRoZSBrYmRfbGVkIGlu
dGVyZmFjZSBzaG91bGQgYmUgc2tpcHBlZCwgbm90IHRoZSB3aG9sZQ0KPj4+PiBwbGF0Zm9ybSBk
cml2ZXIuDQo+Pj4NCj4+PiBUaGUgYXNzdW1wdGlvbiBoZXJlIGlzIHRoYXQgaWYgdGhlIEZXIGdp
dmVzIGJhY2sgYSBzaG9ydGVyIHJlcGx5IHRoYW4NCj4+PiB0aGUgcmVxdWVzdCBzaXplIGZvciB0
aGlzIFNNQklPUyBjYWxsLCB0aGVuIGFsbCBTTUJJT1MgY2FsbHMgd2lsbCBiZQ0KPj4+IGJyb2tl
bi4gLUVOT0RBVEEgaXMgb25seSBnaXZlbiB3aGVuIHRoZSBGVyBnaXZlcyBiYWNrIGEgc2hvcnRl
ciByZXBseQ0KPj4+IHRoYW4gdGhlIHJlcXVlc3Qgc2l6ZSBmb3IgdGhpcyBjYWxsLCBub3QgbmVj
ZXNzYXJpbHkgd2hlbiB0aGUga2JkIGxlZA0KPj4+IGludGVyZmFjZSBpcyBub3Qgc3VwcG9ydGVk
Lg0KPj4+DQo+Pj4gRGlkIHlvdSBoYXZlIGEgZGlmZmVyZW50IHdheSBpbiBtaW5kIHRvIGNoZWNr
IGZvciBicm9rZW4gU01CSU9TIGNhbGxzPw0KPj4+DQo+Pj4gVGhhbmtzLA0KPj4+IEJyaWFuDQo+
Pg0KPj4gSSBzZWUgd2hhdCB5b3UgbWVhbi4gVGhlIHBvaW50IGhlcmUgaXMgdGhhdCB0aGlzIHBs
YXRmb3JtIGRyaXZlciBpcyBub3QNCj4+IHN0cmljdGx5IGJvdW5kIHRvIHRoZSBTTUJJT1MgYnV0
IHByb3ZpZGVzIGFsc28gZmVhdHVyZXMgd2hpY2ggdXNlDQo+PiBkaWZmZXJlbnQgQVBJcyBsaWtl
IFBTLzIuIFNvIGl0IGlzIHF1aXRlIG1pc2xlYWRpbmcgaWYgdGhlIGtiZCBsZWQgQVBJDQo+PiB0
ZXN0IGlzIHVzZWQgZm9yIGNoZWNraW5nIGlmIHRoZSB3aG9sZSBwbGF0Zm9ybSBkcml2ZXIgc2hv
dWxkIGJlDQo+PiByZWdpc3RlcmVkIG9yIG5vdC4gUmlnaHQgbm93IEkgZG8gbm90IGhhdmUgYW4g
aWRlYSwgd2lsbCB0cnkgdG8gdGhpbmsNCj4+IGFib3V0IGl0IGEgYml0IG1vcmUuLi4NCj4+DQo+
PiBJZiBzb21lYm9keSBlbHNlIGhhcyBzb21lIGlkZWEgaGVyZSwgcGxlYXNlIGxldCB1cyBrbm93
Lg0KPj4NCj4gDQo+IE1heWJlIHdlIGNvdWxkIHVzZSB0aGUgZGVsbF9xdWlya3MgbWVjaGFuaXNt
IHRvIGFib3J0IHByb2JpbmcgaWYgYSBnaXZlbiANCj4gbW9kZWwgaXMga25vd24gdG8gYmUgZ2Vu
ZXJhbGx5IGJyb2tlbi4NCj4gDQo+IFdlIGNhbiB0aGVuIHJlbW92ZSB0aGUgYXNzb2NpYXRlZCBx
dWlyayBlbnRyaWVzIG9uY2UgRGVsbCBhcyBmaXhlZCB0aGVpciANCj4gQUNQSSBpbXBsZW1lbnRh
dGlvbiBfb3JfIHdoZW4gd2UgZmluYWxseSBmaW5kIG91dCB3aGF0IGtpbmQgb2YgaW50ZXJmYWNl
IA0KPiBEZWxsIHVzZXMgb24gdGhvc2UgZGV2aWNlcyB0byBpc3N1ZSBTTUJJT1MgY2FsbHMuDQo+
IA0KPiBUaGFua3MsDQo+IEFybWluIFdvbGYNCg0KSWYgSSB1bmRlcnN0YW5kIHRoaXMgY29ycmVj
dGx5LCB5b3UncmUgYXNraW5nIHRvIGdvIGJhY2sgdG8gdGhlIHdheSBpdCANCndhcyBpbiB2MS92
Mj8gV291bGQgeW91IHN1Z2dlc3QgYW4gLUVOT0RFViByZXR1cm4gb3IgYSBkaWZmZXJlbnQgZXJy
b3IgDQpsaWtlIHN1Z2dlc3RlZCBmb3IgZGVsbC1wYz8NCg0KUGFsaSwgc2luY2UgeW91IGhhZCBv
cmlnaW5hbGx5IHJlcXVlc3RlZCB0byBkbyBhd2F5IHdpdGggdGhlIGJsYWNrbGlzdCwgDQppcyB0
aGlzIGdvb2Qgd2l0aCB5b3U/DQoNClRoYW5rcywNCkJyaWFuDQo=
