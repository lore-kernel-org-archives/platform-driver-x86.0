Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797552194;
	b=Jgq1YpcIX3jmcaGtDLTgGG+4N0mC3xxqvWjtNKtTjjkPThxsYnuRP3cDPrKBf33N/zi/
	 wq+YJJf4WJA6POdirIgScvTm11dgmPQHn/kggIza/lw0pFKiHPATiXUzfkhJEpfZwDz8W
	 +QxGEM71so9prWPOqyBX7/LVxV4Q4gYVUZqOJppZ1US8nn3BvFFv1hknp/obdF+9zg9mN
	 1g7NneLc3NihHgNoqtv7Ofwr2Smam5TOXMEYqaWnbE41BmQrCam+lxENDM/kXDl4Ny/Ap
	 rRAmxkUS7N7+mFA83DVDueWuA+USumEsT31ebGzkoFFMIUTKcDTlCInM4MIEZl9/xiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552194;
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
	bh=cv6sVXeYu0ROHsHW92F/jKOGBdplYsJHIqkBW2/j6Mg=;
	b=WbVWL87wIeePmsufpzlCaXCEstK4Tr0urxbCEA3T4lmq/ylN/gmgLMR2B/KzjKXopQRl
	 xMCrl11Rpwis92uNitag4ePCqzbZf6GaRERnsl2gtzhi53lAKqTWFT7O424Vv+lL+kcHk
	 WGSUopgSr2lMu/93UJrla558iZr+aC4bhyL9iSoHZ4kdZ+H43PwXIileYweEGGb9ZMgJR
	 HKGZaZ5i3RR4DmzxtHInQYgBN9aVBNHBzFcGdUoLCC9Mtb60aCFDpkguSpfEftWLoO3vi
	 gJzhAOipuNkOoNSIBk/RE0rMkoaWWsbilLfUFgaZc9xayOVnnyFts/Pq/ruBpndHurA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bxovNrtf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.43
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012043.outbound.protection.outlook.com [52.101.53.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FFA606A31D;
	Fri, 18 Dec 2026 00:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bxovNrtf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=loPmYgcLPZdp86sVRhkhrQCx019kzWcV7Ej+DKRLlV7EWLQfg0RClN8qY15I0Y+row9rzbOxruXzrzqHFarl+t3+DRvUCuM7rq+9oe1eQ52V0niw2smtwIyiQ2Jyjv5lV2/EM/1doDAPQR6UF/y/jE1XYmtDYpYZ3A6Z38Yl05KDXN6zIxznngALpWoTZ07mSsHTnQh8vQ6iz7/kpLnKB0/+aaDa/cOVIkVOZxax5H+vQenWl5cY7OxmCl0hwTBW34IlhC5rKL6DeispVi/eQ4JwZMisu1oUKSriEoGyweqvSHvFAm8rqEXcLDzTSnLvPeHWaI4pY+KnPNTklcHGqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cv6sVXeYu0ROHsHW92F/jKOGBdplYsJHIqkBW2/j6Mg=;
 b=AJnn9EHSEySA7VhqjO6tVJ1D54CZ6Vxhlr9XCm/rYiBKmkqDBWBJQ4XCcZahPv+leMSezlmOILxdTq2I0IAJhy0amtOs2/pog0IY6zbifcl2TVxHjAvtf19/lP6B445PfGCvTwz2gIbmzXIZ/7dBsuSIV1eIOoK/zjM4lNAsIGLURfoHgh+QO7QvpLDIH6AJeiiEwH7d9jKJxAVccAgYvrGq5DnQmMtC6T/bfOyTPG4529kzE6TrDacgShkgX+u33Sr096ZQha3EeX23hbaXoCbc8gKop+dkZE3cAJvyCtilWx03Ud2guwY3T1lu+u9ZCgLx4Om6tK21Zv0JkOTV2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cv6sVXeYu0ROHsHW92F/jKOGBdplYsJHIqkBW2/j6Mg=;
 b=bxovNrtfgRmvx7oT6DpNIq0DmBxto9R+TzBbBY49awYd8wSGgcaTSlpmNdTJJxQ0qSv2nSOAaQffG43C3pMtUc8aGTvwAXTxZnYrF7xtjIKgeOKibnpabe9wX8PI53amCGPAcABQYjtNQmvjkyE/rRuoHR3QeKQilhAKhYIIgJgaWzadccNV7ywB5wM3y65sUbSKNR0oh3Jzp/Q8DLe2syoISBHjbiDQnCOzaGs1QxMmXXwRwuNSgtsIhxo8s9Y4ODrmnL6ff5WgLcNkEmrKputCSEFUJt7xIdvQkEdyr8ssFe4jLS/P1qXNTbF9zXCh+wxtymNfEawFYl4OTCRc+A==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by SA1PR12MB5639.namprd12.prod.outlook.com (2603:10b6:806:22b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 00:03:08 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 00:03:08 +0000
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
Subject: Re: [PATCH v3 8/9] platform: dell: pc: Return -ENODEV if SMBIOS
 replies are too short
Thread-Topic: [PATCH v3 8/9] platform: dell: pc: Return -ENODEV if SMBIOS
 replies are too short
Thread-Index: AQHdhplNNLtawF608UO/K66Ep9Gmn7dh0tWAgAAmSoA=
Date: Fri, 18 Dec 2026 00:03:08 +0000
Message-ID: <ffefae3d-5eab-44f9-b27f-c1a3821c7ba7@nvidia.com>
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-9-bmak@nvidia.com>
 <d5f2a254-7f1d-4494-baf9-55d8be60bbb7@gmx.de>
In-Reply-To: <d5f2a254-7f1d-4494-baf9-55d8be60bbb7@gmx.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|SA1PR12MB5639:EE_
x-ms-office365-filtering-correlation-id: e08a497b-6e7e-4695-a7d5-08df5c9a4c40
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|7416014|366016|11063799006|56012099006|4143699003|261022105027099003|38070700021|22082099003|18002099003|261028144727099003|261022075727099003|261026140227099003|261021123027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 UKm1NVOqjFD/YTnudWmSxuYqkaRyq5R2mzrO6Ch4ePVu+3MoT19Femkprtms6PpspLoC+OWxbZrE1abUPrAcGcDb52DszVBdX+sqpo3A+NcWDL140pUNQuZW05CKUOJ8vmhx1har5pnivKyrLV3a1MV1WWJFUm/mgfu6wNZ3q0rswHDl8utFyEzzwH8GdM6A5uUvsCjOnpK46w5NfZJossRsv5/zsRZ+oYAd3FvsHJ63mA8W/iC9aEVzzc8tLllYcyxHzTCey7B9+vsS76BbKPHdqOPT/tqwjxbRn/Yb4G7hbDTXPShtxhCYXJhf/TXYgNLuJMEGaW/BG7wR/MrE7FvJE/4u7Rrl5BuOjA+gT0XrVlzLC/1bcHNMzCRyUSxN+MKkf3w0VF8rvDrBfciQQRnjTObgMTPxRkmnhUAvESHIwnXVr1C5YWnKobG2lEZ4WSObedOpctB/0ZdJ15hpV0n7Mi9mn1ziEbVT2m6Dk/RATb/DNZO2TeK9PaH3D0WpoeSP/Q0eFhHwTqjwamRxFg04FCqrn5ywC/AbrGiZcuSQzCmva2WspDyym29AxNni6y69tJDUfcW2/Vn+IOHVGBd0E0bzDoSKRT+PAEmO8fX98O2TwiLD+qFaMnCzjnunm4NZdNpxrOPeHqlPpQ2GMy119Aec0sCNbrGgdpMLa+PrUxM1cWRJNTtrZ524YIpafR/za4nNN7EKb5i6wIUw2Gy00SXL8/ehXdaTRvd1jEU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(7416014)(366016)(11063799006)(56012099006)(4143699003)(261022105027099003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SWFMT3F3QmpyaW1McngydTEwdWlRZzhQZGFDQ0ZqdTZYQnNtc2RwL0twQ056?=
 =?utf-8?B?bFlacUF1aXIwWE9uaURzWFJCbnZPcHdveFBnS3ljUk5jZThqbUZqRm52N25D?=
 =?utf-8?B?WTJLQnlxaHNZb3J4SXZhbXVwcXJ2ZFpIRTczOUZERVVVOEtYTlZ6V1krOUhs?=
 =?utf-8?B?WjB5dGxlT3hQdzArbTVmU2VZY2Vuc2haTmgrMHpwbExHaVpCQTdVcEJRMTJs?=
 =?utf-8?B?NE9hZjVaVkovZGlrNnlCODNvazQ3ZXpEVkVlbjRQbWNOTkFVekt6QTJFZis1?=
 =?utf-8?B?T0tzYis0V1NndDErUklzUnVlY1pBVEpOVGJNTE1SZk1XdjU2Tm9jWjlaekV1?=
 =?utf-8?B?eWtxYTRMMHhHcjhJemVUVGRqNUFWUzdQNWdKNnd6UnpsWlJEV3Q2eUU1Z0My?=
 =?utf-8?B?cXdBVHlmZGp3d0tnRFNEelZWdy95eVI4TjE4d29tcDdWM3hVeW9idk5iMHJE?=
 =?utf-8?B?dTM5eHFKUjlDNEtmZGZ4NkNsQ2ZUSHNnZGdsN2JGVUR1cytXd2hFaFBjQW02?=
 =?utf-8?B?aHNTbkZmbHY0K3lYZFgvNlRlY05RQ2t3Yy9LTEJ5OXRqaDBNSVpyRzdaQzJ3?=
 =?utf-8?B?L1BQRnpqMXp6S2Uyd0hReFB3aERiVnJYMTNqcVF0TkV4V2NpNFc1NjlOUU1u?=
 =?utf-8?B?K3JUZ3FkdnJRdWZhcnk3QXJlZ2NmbjBuNHVMUitoclJBak1pd2tnZGpmZVhX?=
 =?utf-8?B?L04vekxwNU15d0puczNmT3dTNlhkN1NOZVM3a0hHRTNKRlVFVFRKR2pNMHFC?=
 =?utf-8?B?RmJUMUFSYVdvOTNWNEdQZkZyejF6M1lEV0RZNU8wVWFtMXhkMmxKK1YyT3Rp?=
 =?utf-8?B?QkhiWUFZaEJsVHIxOFZ4WjVIczlMdVR2enJZZG9OeEVYRmdMdXp0eGl2SXIx?=
 =?utf-8?B?YWhFZGl4SEQ2Z3pRVzZzQUFFWEFodUhLOWJvNkJlYVM1ZGZiYlpmaTArWkdJ?=
 =?utf-8?B?MnVuYXIyTnVNU2pYUEJJUWZyL2ZsZE1qZzIvR2VKc0RPSXJjVjFaTFZkdmhW?=
 =?utf-8?B?Ni8ydjRIRHJDakJJU1BBdjQ3YXU3cTlOS1JxVnBjV0FWZ3E2YUNkWlJDNXho?=
 =?utf-8?B?WDR4b2Y2WmYrSWRNVEUyV096OXVkV3FsQVBSbWkrVDlrSlJhRmEyaXM0ZE5o?=
 =?utf-8?B?Q2NJelRIQkJwcjR4WUtwcFNEc3FIdUtJRzZubFhvam83ODZmckh0R1c3cU9K?=
 =?utf-8?B?eUVDR2FQTkFZV05QWGZFQlRHTWtQU2x5dFVpcmZVSjlmMVVFRnJGcmtiMjhn?=
 =?utf-8?B?MUk4VmJlSHZJWHhqc1lna0p1VGhqK3JWYkt4bkFteU5Fdk82U3JhRlFSb0VZ?=
 =?utf-8?B?K1I5alFscE92eTJiclRkOElJUmRtNEtxTUxqcm02YS82WnRBcnZRWmNjSHpu?=
 =?utf-8?B?bmR2RmJxT1J6ZUt3RHFEWk4zRzVZRGdIeTYzWTc1VU1nWUg4T2Z2VTZJQ3pz?=
 =?utf-8?B?cHZjK0MrQ3ZEZzFZS1kvcWRnMGM2ZC9yblZWSjlMbnliRkYzdUpwSE03MWVm?=
 =?utf-8?B?VnFLSUdZVTBqWjJVQVNNcEZVaGJ6SURHNGFjQ3VrcDRGdy90Qk50cGxUWUpp?=
 =?utf-8?B?TEFLelBpRkJoT01Hc1daM2ZaeUVjR3hkL3NwQUZrSkhOcCtjWnhTWkJrME1r?=
 =?utf-8?B?RnlYcFIwY2FJZndOVitzWkdXb1VBeGR1ZzBITmlJSloxeVZCYXJ3M1VtWko4?=
 =?utf-8?B?aHhUK1pqNXhkVkFTa0kvRDBXejZuOWpzVUNzOVFjUitML0Q0TEs1UGxtNUYv?=
 =?utf-8?B?ejYrbWhpNEN5Mkg4R1VQNWdhb0tjS3hsQXRwUitGUkpDdUVCQTJXMU83cmZV?=
 =?utf-8?B?ZU9zYU9kMTB1QXl5UEhMOFd3SkFpRDJpMjFUR1hRYjM3dDFyN2J5QnY5QWhI?=
 =?utf-8?B?YjFMUGlPTDQrUHZTWFMvVDluQlBQU1ZWa0M3TG1JbjUrbW5QKzdYTk1kc05J?=
 =?utf-8?B?YnVobkNTQnZwRzhUQlZ1aXZKN0tFQTBSV3FwOFBkT1UydTlpbTk2UmpsdkE4?=
 =?utf-8?B?azZlMHkwTm44V1FBTU5JNGNGdGFYYUhVazhReldtU3RDc2tXU2p2dU5BVEM5?=
 =?utf-8?B?dUxOdkpSa21yK0dBSEJPVUdhRklVMW1ldkNCTHhLOERzRCtOQk9iMjBRZGVW?=
 =?utf-8?B?enFnenNrUmdObVlzOUduNVpLTUp6NnlJSjJrdVlPR3FUbmJ6anpXM09ocWNM?=
 =?utf-8?B?ME4yWFM1RDN2WFFDcUh2dmFwNWFhZmhSaEd0eUhBQ0ZPS0podXQ2Q0VrOTdI?=
 =?utf-8?B?ZWh5S3pjb1JpOENMYm1SWDA1V2hOenVuYTBOMHNMY3krZW95WUVldDlYUVcx?=
 =?utf-8?Q?lQff2ilR8WXCUS838p?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9840F9C5D45CD940B856058AFD39995A@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e08a497b-6e7e-4695-a7d5-08df5c9a4c40
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 00:03:08.3909
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /4PaYZ40fahJesJn0rKg3wVsR9+tATu078yaSLUKcP1cm1lbu7vlJdHHb0NWbA33
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5639

T24gMTIvMTcvMjYgMTM6NDYsIEFybWluIFdvbGYgd3JvdGU6DQo+IEFtIDA3LjEyLjI2IHVtIDIz
OjE5IHNjaHJpZWIgQnJpYW4gTWFrOg0KPj4gU2luY2UgY29tbWl0IDZmOTE4ZTNkOTVjOSAoInBs
YXRmb3JtL3g4NjogZGVsbC1zbWJpb3Mtd21pOiBVc2UgbmV3DQo+PiBidWZmZXItYmFzZWQgV01J
IEFQSSIpLCBTTUJJT1MgY2FsbHMgZmFpbCB3aXRoIC1FTk9EQVRBIHdoZW4gdGhlDQo+PiBmaXJt
d2FyZSdzIHJlcGx5IGlzIHNob3J0ZXIgdGhhbiB0aGUgcmVxdWVzdCBidWZmZXIsIGFzIG9uIHRo
ZSBEZWxsDQo+PiBYUFMgMTYgQ3JlYXRvciBFZGl0aW9uLiBkZWxsLXBjIHRoZW4gZmFpbHMgdG8g
cHJvYmUgd2l0aCAtRU5PREFUQS4NCj4+DQo+PiBSZXR1cm4gLUVOT0RFViBpbnN0ZWFkLCBzbyBh
biBlcnJvciBkb2Vzbid0IGdldCBsb2dnZWQuDQo+IA0KPiBIaSwNCj4gDQo+IGkgZG8gbm90IHRo
aW5rIHRoYXQgdGhpcyBpcyBhY3R1YWxseSBhIGdvb2QgaWRlYSwgc2lsZW5jaW5nIGVycm9ycyAN
Cj4gd2l0aG91dCBhZGRyZXNzaW5nIHRoZSB1bmRlcmx5aW5nIGlzc3VlIGlzIGJhZCBwcmFjdGlj
ZS4NCj4gDQo+IFdvdWxkIGl0IGJlIE9rIGZvciBkZWxsLXBjIHRvIGZhaWwgcHJvYmluZyBmb3Ig
bm93IGFzIGxvbmcgYXMgdGhlIG90aGVyIA0KPiBkZWxsLXNwZWNpZmljIGRyaXZlcnMgKGxpa2Ug
dGhlIFdNSSBldmVudCBkcml2ZXIpIGNvbnRpbnVlIHRvIHdvcms/IFRoaXMgDQo+IHdvdWxkIGFs
bG93IHBlb3BsZSB0byBzdGFydCB1c2luZyBiYXNpYyBmdW5jdGlvbmFsaXR5IHVudGlsIGVpdGhl
ciBEZWxsDQo+IGZpeGVzIHRoZSB1bmRlcmx5aW5nIFdNSSBmaXJtd2FyZSBpbnRlcmZhY2Ugb3Ig
d2UgYWRkIHN1cHBvcnQgZm9yIA0KPiB3aGF0ZXZlciBTTUJJT1MgaW50ZXJmYWNlIERlbGwgaXMg
dXNpbmcgb24gYWFyY2g2NC1iYXNlZCBkZXZpY2VzLg0KPiANCj4gSW4gc2hvcnQ6IHVzZXJzIHNo
b3VsZCBub3RpY2Ugd2hlbiBhIHBhcnRpY3VsYXIgZHJpdmVyIGZhaWxzIHRvIGxvYWQgZHVlIA0K
PiB0byBpc3N1ZXMgd2l0aCB0aGUgdW5kZXJseWluZyBmaXJtd2FyZSBpbnRlcmZhY2UsIHNvIGkg
ZG8gbm90IGFwcHJvdmUgb2YgDQo+IHRoaXMgcGF0Y2guDQo+IA0KPiBUaGFua3MsDQo+IEFybWlu
IFdvbGYNCg0KVGhhdCdzIHJlYXNvbmFibGUgdG8gbWUuIExldCdzIGRyb3AgdGhpcyBwYXRjaCBp
biB2NC4NCg0KVGhhbmtzLA0KQnJpYW4NCg==
