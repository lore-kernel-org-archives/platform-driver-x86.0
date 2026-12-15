Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797296532;
	b=SzQNJinkODl+1ede+4oBSJK7GjjHT3EpKCGIEV8KJWkN/0RcwSEHoJHdUWAojTcy0UXZ
	 EDzBUe+WoCyuc8aZ2mT3CstZQl5E7em7Dfme5mdnRuuZMWy7vqu40znW6EXOnoQVwMcxN
	 DQ0og9Npgh1sWyampHB2MCaCeXRoqymoZsr135WH6NYwl7uTOVNfPwj0eJZtKBR6jc2cS
	 SydB/fO4f8dRNdu7dZTwjgmPOEcy2OSZ09UMSBDzd+zqzbCy8KX5u+3pfRcL7XlkEA0ot
	 Edd6HDw5ZJWYniLXeGos09V4GJSS2yIvqTYLWZqx54UhMYaEseLIOz5YaPVSFC4KAJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296532;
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
	bh=lJAPBmHDdsrqopkSGBWBKRFRNJ3r+6sZ3sLkPiSjtOc=;
	b=OuqeHpNjSwFW6F95BuUtjunZuXAn37FpuCg3pGA6YOhSng8HEk55+cpZTbKm8aGeQhLq
	 2sSntHO7f6BjvIlArGCh21BeuUSqMv+NM25VcS4+Jngy4TCdZHs2T2NA7BeVHgY9ey8ui
	 ynlEdmYHOyOns6Q+XsnVygttujtnQr/BeYXpxhas5UgkC99BNHLIRkE1eRQWW5qs5tlJz
	 d9a2XN6+IHCvqonyaubGkIuSh443ElDerUPqKtEZARvn7OpZLzepkmj5SsvvCFv7JYe1J
	 tW5wNVuLUzukbXjhCqR7/88ttT2n3zwTjxlEh7K39PZjaFauWAJNoDy/kSNAm/dL6zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jeujyc8d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011046.outbound.protection.outlook.com [52.101.52.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA033606A31F;
	Tue, 15 Dec 2026 01:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA033606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jeujyc8d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tvstb5iNXs6ynJE5d76w2XeD9GLuajPzleV1N5Dact3V/LQO74OJ9Qave0nPgFdnv9PC0cXwyF6jiOKYz4+r9OyxTWvwxpjzNHTI+a4rINWamHq2/1WnbRKMK8qjLkjG6ygy86AhCM2AIC0uU2TW1xgWrT0LdccavtCDM6dxYMWYlz/WMDO7EIygbmalqsnUARNIkC2rvDeoLfEszs8g68NZsIeY+wED0oV6SdyxtX0sMbvCWYzbSQb8zJ05qhYPwcGRglhEMLDXLgCPUEh7+b4yK98HJK2EE9BKkOQNHyNO120MCM5XiXp8owCRrNI+TAEcD7vY/vS+I7aIdEWjJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lJAPBmHDdsrqopkSGBWBKRFRNJ3r+6sZ3sLkPiSjtOc=;
 b=BRCq/y5V6PQVMNmztymrwgEjFl2iN7V9CTR8nuY/yQ9LYs8LXGua1oUBiqUZgY6WJeCyKpwYWD8v/llZ2cLBZgsOsEms1HFF8TvUNfr8GuHCiMl1Efv9ONfEa1Uwa2oVXWrJdpmYzBCt+nnuV+Tj1k+//QpswATjN2EcVdMkC5hYlMjvUTLhdHarA1nrBH+xKTKqqDDls665WoVwMHB+KCpg6tqKisHxUuqQFsVdhxvcKxhsOt3a9kvgl2hpDYOAMFPAeUfbOSRr3rO5U1uonWkrDgjlcZdeuB/y1IOPh8nL4G9rnOA7w7MMY+IQC76wGeZFi6XtMMWiEN7qPt2v0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lJAPBmHDdsrqopkSGBWBKRFRNJ3r+6sZ3sLkPiSjtOc=;
 b=jeujyc8dZsT4MNa26AWFGHtkEngJUiIqPqhQNFKLfg2Xi17AHwRhGsvJSiI8M6qNQx7po4tQU61tZd7/Xivsod1X6d/7NZbtVniMpSfIhK4n9t4oHYRYwz6QcIVWtX+u5P7BiTu5zVsgLrVdo6pK2H+WMu/xy3cuXNzPP4QQo/Q6cp/TmXboxwNOMkL9P4GwJaWMvRhcpXOwZ7XYu/eJZgv1UHJEAz/gU0LXkXYxGl/DzEQgsRzHhP716bxa3I5XWcrh/rUNUuw8KnDlhaCY6RBNqg17zUQCjX/JA0H8rTi5oFiKTemh5k5py/HaB2LdBaMyPjf5pcL/uOJkQYgLkQ==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by SA1PR12MB7411.namprd12.prod.outlook.com (2603:10b6:806:2b1::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 01:02:07 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 01:02:06 +0000
From: Brian Mak <bmak@nvidia.com>
To: =?utf-8?B?UGFsaSBSb2jDoXI=?= <pali@kernel.org>
CC: Hans de Goede <hansg@kernel.org>, =?utf-8?B?SWxwbyBKw6RydmluZW4=?=
	<ilpo.jarvinen@linux.intel.com>, David Cemin <dcemin@nvidia.com>, Lucas De
 Marchi <ldemarchi@nvidia.com>, Kurt Borja <kuurtb@gmail.com>, Stuart Hayes
	<stuart.w.hayes@gmail.com>, Matthew Garrett <mjg59@srcf.ucam.org>, Lyndon
 Sanche <lsanche@lyndeno.ca>, Armin Wolf <W_Armin@gmx.de>, Prasanth Ksr
	<prasanth.ksr@dell.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS
 replies are too short
Thread-Topic: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS
 replies are too short
Thread-Index: AQHdhplOoj12gRmCrUOM36mR2kULYLddHeUAgAA0tgA=
Date: Tue, 15 Dec 2026 01:02:06 +0000
Message-ID: <bf54a232-4704-4a5c-990a-03891d9466d5@nvidia.com>
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-10-bmak@nvidia.com>
 <20261214215326.kz7bfj6fkrwmigrx@pali>
In-Reply-To: <20261214215326.kz7bfj6fkrwmigrx@pali>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|SA1PR12MB7411:EE_
x-ms-office365-filtering-correlation-id: 725aa076-55a1-4d65-3e5c-08df5a470a17
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|38070700021|261028144727099003|10067099003|261009223027099003|261022105027099003|261022115727099003|261022113327099003|261021130227099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|6133799003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 5YZfhvm+cwI0aDkwAGoG3kyVo0XE1f0WRsv0iz176IfKYYfpmpHgYRK92lEgTVjwa+MtXFQoEGBoGWEdE/ulapcKCttn4YVfUiA8cfn4Tvgrul4Ceh64n0qXcGDLs7XztuKz6iItEAyJAnydg1iWpSQ3e4FCoD4paLSuFGwlfuT7CUd2ltjfDu0GlzGacrbKyv3VXDeJnW8GbVxdSjHXMwoLuAtuQowiaSh+pn29TvDi1V57UmA9jfMspaOBymhqXxU4LDGFHmCAuVrZiiegvkbj7rCT2qL266LImzcIOIZCswM900gt8MT2sFQKUqPhfbh2juN4qzu1DvE3wWwXPHepWCN5bXiUk0+urXnNHfSGRKBkJeydDXKxPE0Tvy9vqGy/rneAqNF0vtp+bIGrz8Ci8wtW/P9LkWewYoBp4P4ptRERj+hM+LCUgfrWWz5lDKTQ1STXJKpH2fwDqVaL7tQb3VviomQOk9+xHQinhvCRfhiONx2/Pe/njg+qt7McSCE6sPGqIwrO/S9nc2AU2xVaXquQfhq7nf9piURa18zpOCGRJhhGEGfNBI4ZRuQfS8x8SXblaDQmo6EU92ysacZMmjh3Kny70e3PYE1yNbmNAUUyDrVOnWCZq9pyE/pLcBCVreNK1g3e9+9Z7B6L0Vd06iCqCg5Yy5mZGfmwBgfxnTncUF4r6k5IZZtqURVDsnoyUDIj1FMfnvWNllWlHMTaIETXRkRllZZEc/o4j5Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(38070700021)(261028144727099003)(10067099003)(261009223027099003)(261022105027099003)(261022115727099003)(261022113327099003)(261021130227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TzlvWUxEdVdheFFCOUh6NkFvRHBkUG5zSmlEVnJ0cGVtWDhtd0psYVdPWEdF?=
 =?utf-8?B?bG5nVlJwZEQybFkwWWZNYnNuOWt4OXBIcVM1R0Nia0VUb3AwRVVLdWlkOFg0?=
 =?utf-8?B?dld5MGRuNjZQL2svR3NoZVVYUWY2c3JrYVM3YzJmUUZVRmtJUG15N3VnUVR6?=
 =?utf-8?B?Y0QzQTNGY2QyeFluYWc1dnpZOW5NNlJwRUIzVDVMSEdJNTMxYVFKQlkvQ0lo?=
 =?utf-8?B?OVpYb2VJNDZMUXZKeWUzcGJYVFVkb1VjK1kvTC9hOGJiWFRKcEprYzFtZVVz?=
 =?utf-8?B?M2hlQy9IdkROZENJTmx4Qkxqck9XdnBBVDMzTWdYbEJ6aTBpR0R4REZEZStn?=
 =?utf-8?B?dVZ6ditkYlVUWHFFWXNORHlwZ2xVS0VVMktrd3V6ZFRkNzZ5aERzT1V5elQ3?=
 =?utf-8?B?UWt6RnZXYU1JNVFZVmo2dHF4QndXRDQ3R0dwUGM4T3FpRVl4ZEN0OWRXUGJW?=
 =?utf-8?B?SDRPUThzZDNtMmhWOVR2UlpiSVJIZmQxcHAveXJPcVlES2pGZGJNeG9tMldE?=
 =?utf-8?B?S0lMNmZzblVjQ2NiRDFCQXc3TWNnRXQ2Ny9jMzloWTIvRVBSL0Z3ak83UjlG?=
 =?utf-8?B?TG0yYU9DaDg3ZGlIK0kreWQ5VVJBb0h6VlhtYWJQVUV2VkVTeXd6TTE3bm1B?=
 =?utf-8?B?cjNnUEhmOWs5UU9ZWmFUeUo4Z2xUT2w4RXk3S3E5VDB3djZlS3MvUU5yS1Fj?=
 =?utf-8?B?Ump4Rm5Ud1ZLYWhjZHRTOHh1Vy9saE1xVThRVEVCdi9aT3QwazNxS2JOV0xv?=
 =?utf-8?B?Z2Y4bHZWNHVTSXVYOGJtR1pZcXFUdmpReFdRYTdjQWVQZnpURUJGdVhEa05B?=
 =?utf-8?B?Q0kvandxL1FCc0QwN25Md1NNS0gxNjNMakNwLytqYTFoWE16empmZDJxeG50?=
 =?utf-8?B?NEpzS1lIQ1VIbzcwVEozL3NLdHVTM0hsZ2RGU0VGN0tKYk1ITFFxbDBGVmFi?=
 =?utf-8?B?a25pRmdMQ1lOVXNOQkVLYm5iWmxMUU5JZFZqa2xEOXkyM3ZoM2c4R1U0NHlh?=
 =?utf-8?B?aUR0L0k3clBkNTY1ajFDSnd1QkEzcU94bEtRQUlndStsU2dPN1VXb2Z6R2Z3?=
 =?utf-8?B?TmRmSGk0REkzZUJzeFg5cm41QThwbnV1STZ1ZFpCcHFyVi9sUWhZdHJVSWNw?=
 =?utf-8?B?RTF3UktiaFdJcEFyS3NBaVA0cGU3WS9Qdi8vRXIrVG9RMzdlbjJlV3RQMTI4?=
 =?utf-8?B?Sld3a0kweDM5UHo4djB1ZHlCaVVNeEFyQUlXalpkSnRjd2tkbWtlZzg1WmZW?=
 =?utf-8?B?bFRrUEpVSDJ1M1A4TUNheDlUM3QyaVFlaXc3TTF2MkRYZVJ6Y2ZyWjdFQmRV?=
 =?utf-8?B?SGdjcEdlc2VGR2hSb2VzQWw4UzRzb1pEVnJpaThzbXNjZGx3ZjVCdkRKYzBz?=
 =?utf-8?B?Z2FkblVlRFNzYVU0N0FOWkVFbkhQTXRBNUI2U1R3VVJvL2ttV1VkMmFmMmdT?=
 =?utf-8?B?eFBGTElSVnBQcXhSNzhQZEhMNkVPbmhWWmFlYURUNzdkK1hlOXJLdkQxdGpZ?=
 =?utf-8?B?MmFFU2wyRVN0eXZsRmxsZllOeklObzZaNDdtSitkb0pPRko4Y2dDTmxGMXdE?=
 =?utf-8?B?MGo2WHJFRS9JT1ZIVmR5SUZ3REFKZHFSbDFjdDdvNUFFc0VFS0VIMjNWLzN5?=
 =?utf-8?B?UjlMaUp4d0lRZTluVFhpaXZMWUFPSVk3L3FweEpYR1lZRnRnWUc4SjBBOGE3?=
 =?utf-8?B?NkptMEhvZnpjSVlxci9DZjJQckpqNENzVUVXckFpdlhmTjZ5NDBWWWJqU0pM?=
 =?utf-8?B?VmU2TDBXckJXbFZEVk5PK3JlVEE4bFZ3N3NWS0Jzekl0MTJDam9lY2YvWEhW?=
 =?utf-8?B?WHhoYURuamRYVElOZTdsbmFvZjltd25lV3QrTDNscGF6RndncmlTcUNwZkVD?=
 =?utf-8?B?YzVSd1I2ano5ajFGM1ZmY2Fqb3NwcjAzY2JqaGM0MW5oVVcrdTRiU1YyTWRM?=
 =?utf-8?B?Yk5XMUtxdEwyUmY4YVJCYTJHd3ZsT1E3QmxFc1B6ck9rL1hFSyt0UVRybDFH?=
 =?utf-8?B?cWd0ZFpaUGk4a0FXeXBCdEl4blZlM2tkQkkxWU9JMXgwdXNKbFNaSjA5OGt4?=
 =?utf-8?B?WmU3cUNDL2dRdUlRd3hpalpvUjM2N1Nqd2t1Y2lIQzRaUXQ3R2hpUkwza2My?=
 =?utf-8?B?cW9SVkVJSk5qamVROW9ybVk3RHlUNWJpc1JONURjbnoyTHE2d1IzYmFLNFRu?=
 =?utf-8?B?ZHIxa2lGaUZ2eUFVSWp0MVQ5c1V1dUE1UnpBc2RxN1ZuZUR2VTlBVFI5SHNP?=
 =?utf-8?B?eGJJS0tDakJQVlBBMndpbGtwRFBvZlVEa044NHF0WVlxVmRhSmVFSEFVKy9R?=
 =?utf-8?Q?EBWtPUuAcRgzvDL32m?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <129F0A5C29968B4F8B0EEEF5AEB612EB@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 725aa076-55a1-4d65-3e5c-08df5a470a17
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:02:06.7831
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W63GGZV77DxZMl/vNt+BFNS+Zja/bTRU7IRWSizsoUiNQuCaRX03VygFex3QeUY7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7411

T24gMTIvMTQvMjYgMTM6NTMsIFBhbGkgUm9ow6FyIHdyb3RlOg0KPiBPbiBNb25kYXkgMDcgRGVj
ZW1iZXIgMjAyNiAxNDoxOTo0OSBCcmlhbiBNYWsgd3JvdGU6DQo+PiBTaW5jZSBjb21taXQgNmY5
MThlM2Q5NWM5ICgicGxhdGZvcm0veDg2OiBkZWxsLXNtYmlvcy13bWk6IFVzZSBuZXcNCj4+IGJ1
ZmZlci1iYXNlZCBXTUkgQVBJIiksIHRoZSBXTUkgY29yZSByZWplY3RzIFNNQklPUyBjYWxsIHJl
cGxpZXMgdGhhdA0KPj4gYXJlIHNob3J0ZXIgdGhhbiB0aGUgcmVxdWVzdCBidWZmZXIsIGFuZCB0
aGUgY2FsbCBmYWlscyB3aXRoIC1FTk9EQVRBLg0KPj4gT24gdGhlIERlbGwgWFBTIDE2IENyZWF0
b3IgRWRpdGlvbiwgdGhlIGZpcm13YXJlIHJldHVybnMgc2hvcnQgYnVmZmVycywNCj4+IHNvIGV2
ZXJ5IFNNQklPUyBjYWxsIGZhaWxzLg0KPj4NCj4+IGRlbGwtbGFwdG9wIHN0aWxsIHJlZ2lzdGVy
cyB0aGUgbXV0ZSBhbmQgbWljLW11dGUgTEVEcyBhbmQgdGhlIGJhdHRlcnkNCj4+IGNoYXJnZSBj
b250cm9sIGF0dHJpYnV0ZXMsIGJlY2F1c2UgdGhleSBvbmx5IGRlcGVuZCBvbiB0aGVpciB0b2tl
bnMNCj4+IGJlaW5nIHByZXNlbnQgaW4gdGhlIERNSSB0YWJsZS4gRXZlcnkgYWNjZXNzIHRvIHRo
ZW0gdGhlbiBmYWlscy4NCj4+DQo+PiBCZWZvcmUgcmVnaXN0ZXJpbmcgYW55dGhpbmcsIHNlbmQg
dGhlIGtleWJvYXJkIGJhY2tsaWdodCBpbmZvcm1hdGlvbg0KPj4gcmVxdWVzdCB0aGF0IGtiZF9p
bml0KCkgYWxyZWFkeSBzZW5kcywgYW5kIHJlZnVzZSB0byBsb2FkIGlmIGl0IGZhaWxzDQo+PiB3
aXRoIC1FTk9EQVRBLiBTa2lwIHRoaXMgb24gbWFjaGluZXMgd2l0aCBxdWlya3MsIGFzIFNNQklP
UyBjYWxscyBhcmUNCj4+IHByZXN1bWVkIHRvIGJlIHdvcmtpbmcgb24gdGhvc2UgbWFjaGluZXMu
DQo+Pg0KPj4gU2lnbmVkLW9mZi1ieTogQnJpYW4gTWFrIDxibWFrQG52aWRpYS5jb20+DQo+PiAt
LS0NCj4+ICAgZHJpdmVycy9wbGF0Zm9ybS9kZWxsL2RlbGwtbGFwdG9wLmMgfCAxOCArKysrKysr
KysrKysrKysrKysNCj4+ICAgMSBmaWxlIGNoYW5nZWQsIDE4IGluc2VydGlvbnMoKykNCj4+DQo+
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9wbGF0Zm9ybS9kZWxsL2RlbGwtbGFwdG9wLmMgYi9kcml2
ZXJzL3BsYXRmb3JtL2RlbGwvZGVsbC1sYXB0b3AuYw0KPj4gaW5kZXggNTE0NDQ5ZmE2ZTA1Li5l
MTA4OTI4NGMyYTUgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL3BsYXRmb3JtL2RlbGwvZGVsbC1s
YXB0b3AuYw0KPj4gKysrIGIvZHJpdmVycy9wbGF0Zm9ybS9kZWxsL2RlbGwtbGFwdG9wLmMNCj4+
IEBAIC0yNDgwLDYgKzI0ODAsMjQgQEAgc3RhdGljIGludCBfX2luaXQgZGVsbF9pbml0KHZvaWQp
DQo+PiAgIAkvKiBmaW5kIGlmIHRoaXMgbWFjaGluZSBzdXBwb3J0IG90aGVyIGZ1bmN0aW9ucyAq
Lw0KPj4gICAJZG1pX2NoZWNrX3N5c3RlbShkZWxsX3F1aXJrcyk7DQo+PiAgIA0KPj4gKwkvKiBT
ZW5kIGEgZHVtbXkga2JkIExFRCBpbmZvIHJlcXVlc3QgdG8gbWFrZSBzdXJlIFNNQklPUyBjYWxs
cyB3b3JrLiBPbiBzb21lDQo+PiArCSAqIEFSTTY0IHBsYXRmb3JtcywgdGhpcyBtYXkgZmFpbCwg
bGVhZGluZyB0byBicm9rZW4gZGV2aWNlcyBiZWluZw0KPj4gKwkgKiByZWdpc3RlcmVkLiBJZiBp
dCBmYWlscyB3aXRoIC1FTk9EQVRBLCBTTUJJT1MgY2FsbHMgYXJlIG5vdCB3b3JraW5nLCBhcw0K
Pj4gKwkgKiB0aGUgcmV0dXJuIGJ1ZmZlciBoYXMgZmFpbGVkIHZhbGlkYXRpb24uDQo+PiArCSAq
DQo+PiArCSAqIElmIHRoZSBtYWNoaW5lIGhhcyBxdWlya3Mgc2V0LCB3ZSBkb24ndCBuZWVkIHRv
IHNlbmQgdGhlIHJlcXVlc3QsIGFzIHRoZQ0KPj4gKwkgKiBkZXZpY2UgaXMgcHJlc3VtYWJseSBr
bm93biB0byBoYXZlIFNNQklPUyBjYWxscyB3b3JraW5nLiBUaGlzIGlzIGFsc28gdG8NCj4+ICsJ
ICogcHJvdGVjdCBhZ2FpbnN0IHJ1bm5pbmcgdGhlIGR1bW15IFNNQklPUyBjYWxsIG9uIG1hY2hp
bmVzIHRoYXQgaGF2ZSB0aGUNCj4+ICsJICoga2JkX2xlZF9ub3RfcHJlc2VudCBxdWlyayBzZXQu
DQo+PiArCSAqLw0KPj4gKwlpZiAoIXF1aXJrcykgew0KPj4gKwkJZGVsbF9maWxsX3JlcXVlc3Qo
JmJ1ZmZlciwgMCwgMCwgMCwgMCk7DQo+PiArCQlyZXQgPSBkZWxsX3NlbmRfcmVxdWVzdCgmYnVm
ZmVyLA0KPj4gKwkJCQkJQ0xBU1NfS0JEX0JBQ0tMSUdIVCwgU0VMRUNUX0tCRF9CQUNLTElHSFQp
Ow0KPj4gKwkJaWYgKHJldCA9PSAtRU5PREFUQSkNCj4+ICsJCQlyZXR1cm4gLUVOT0RFVjsNCj4+
ICsJfQ0KPj4gKw0KPj4gICAJcmV0ID0gcGxhdGZvcm1fZHJpdmVyX3JlZ2lzdGVyKCZwbGF0Zm9y
bV9kcml2ZXIpOw0KPj4gICAJaWYgKHJldCkNCj4+ICAgCQlnb3RvIGZhaWxfcGxhdGZvcm1fZHJp
dmVyOw0KPj4gLS0gDQo+PiAyLjUzLjANCj4+DQo+IA0KPiBJTUhPLCB0aGlzIGRvZXMgbm90IGxv
b2sgY29ycmVjdC4gSWYgdGhlIENMQVNTX0tCRF9CQUNLTElHSFQgZG9lcyBub3QNCj4gd29yayB0
aGVuIG9ubHkgdGhlIGtiZF9sZWQgaW50ZXJmYWNlIHNob3VsZCBiZSBza2lwcGVkLCBub3QgdGhl
IHdob2xlDQo+IHBsYXRmb3JtIGRyaXZlci4NCg0KVGhlIGFzc3VtcHRpb24gaGVyZSBpcyB0aGF0
IGlmIHRoZSBGVyBnaXZlcyBiYWNrIGEgc2hvcnRlciByZXBseSB0aGFuIA0KdGhlIHJlcXVlc3Qg
c2l6ZSBmb3IgdGhpcyBTTUJJT1MgY2FsbCwgdGhlbiBhbGwgU01CSU9TIGNhbGxzIHdpbGwgYmUg
DQpicm9rZW4uIC1FTk9EQVRBIGlzIG9ubHkgZ2l2ZW4gd2hlbiB0aGUgRlcgZ2l2ZXMgYmFjayBh
IHNob3J0ZXIgcmVwbHkgDQp0aGFuIHRoZSByZXF1ZXN0IHNpemUgZm9yIHRoaXMgY2FsbCwgbm90
IG5lY2Vzc2FyaWx5IHdoZW4gdGhlIGtiZCBsZWQgDQppbnRlcmZhY2UgaXMgbm90IHN1cHBvcnRl
ZC4NCg0KRGlkIHlvdSBoYXZlIGEgZGlmZmVyZW50IHdheSBpbiBtaW5kIHRvIGNoZWNrIGZvciBi
cm9rZW4gU01CSU9TIGNhbGxzPw0KDQpUaGFua3MsDQpCcmlhbg0K
