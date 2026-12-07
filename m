Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677643;
	b=nwCpHhIiRms7m1WMJV8UPlqT3JeOzghhwFU3q8tP71Nap5OpTqeDmGAVnfbixutK0WkF
	 kqkb9LzASSfqiYKiRkL0khOVL/6ui4UJD/PKhPQ5eUqpyQNBT+xqz5chVzcFVtMYSWle9
	 odB+iCC+mqF9z07d527dtbcDQWbH28GXo8t0wlXUs6V2RgCv4Vo0EypbEEStwvU06i3sC
	 bWt0cgqsrqIF/8AKDt6CUY0G1iO565JOnD/+clxuy4X7+fklTt1HYPwrbzF3SHRAa43Rx
	 PO+rdZVL/4wg2YtNjbc/QDUeVaYU3DMrgDHgSmmWi/2qmZ25BqGMU/FldvAzU+2MmTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677643;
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
	bh=MwSXo6janHsywH4YoVLW4TrC+dVVRnW/40RFpPIpFbM=;
	b=bZi/NxljIoJUTURFtHSABF5ADguXPp18/Cev8uAkGf55/bPkV1nnnNzMFXPdfyiKcrYa
	 gvLPfWL13X+p3ThOUaWEborJ0fbQKRvx7QDjdFyM63MgipKEB0uIR9dSML5a7yLyVG1g1
	 HC1kqmsKG/WFPYx1Yod3HaAFh18stLQZ2rkKozzIW33FLQ8DUOXxNpSWdD0LjgrU3+AUt
	 j4CwnhUbHlyRf6pQFonfeuABc7nsJLulo7GDf9ZdKdHwAwoPviMAwdBGhk9CJ7Q3RR+iV
	 +A6O5ORyUTz56fbo2FJ76bdhoVNDhvtFoGxn6y0RU03IrzC5KqCuQAjymRNH7AFH0Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lJTUHaCy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.30
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012030.outbound.protection.outlook.com [40.107.209.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA63A606A31C;
	Mon,  7 Dec 2026 21:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA63A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lJTUHaCy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QHyRZg74NdxK7pChP1udM7Uh1/t44XogEEPfodM1Y0LtAIXo7jgX1vB1UIBlMepo859oq28dLWaXaJtmDGS+9X9bI0HEBb/1GIX3/rC5tVxoqWDawtiV7cHabI3ebb69LPEfi2DvLqW0y+QgPV+7Q9ZZuP6714KMernp1oYpYfSfIljkAOqFbBqv0PojiVJXzWoKC+l3+WKUD5uupMauNmX02z/uoKCFv3Ablf/ZZmJM6Afnopz+XgRF+SvOk9I/cFp0cYfaUdh85uPK+3CL5f2JFfDQ3u9gTm08mrRlCtoBrhxFQ4gUgyb2H+6JMV3R37Xz3yaL07aItZ54hCfOmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MwSXo6janHsywH4YoVLW4TrC+dVVRnW/40RFpPIpFbM=;
 b=H5K2tTX24DF3TuVlYR7vwfYPdQW1+VT/uc/jTnGRXGwSHxHhE1J5SSSeDxM1AFZEM34t/Y/xHZDGyf56Q7ae0awJA0qkK4Gq41Jnd1FCwHCzc1EyLlqehQGsJk3EcVZWOYiJo9bzI6p2hNHuNhgf/AbZqgoalc2tyaPaDFf7yXGxoSvFKIotD5q8E5pQ65AGtksJ7a89R/MkT6gy5zEuTtYJg2FZB/yCnde8sKtXnmFhyhKeNHYpeshS5JPL0+YP8HeFawHAdrcExRvGVCdAxCxBiHeVu8XiDlLAvF6oLDk8ZfyZlk2JHr35ierJKeSuIjApeTXFd6IrQa0VtSLKmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MwSXo6janHsywH4YoVLW4TrC+dVVRnW/40RFpPIpFbM=;
 b=lJTUHaCyihv5931ec/cxA2FH6sb01GpgYV3oMf3Fw0xR4bcBIRzHHR7sJRjNxtlkYLfs6UTAWTKsvPcyyy7efFzJFPb4Flliyt0YRR/z2322NoIzRTKfQaXCjmvn3+rpsNtTc9rMkiGDf8YOSrLjOk5zTL/LNCIaUPa5lvBBTgM0zObnwoF/hGSqQGF8XafO0tkC3bHR7fzrAlCfXJYOxH/8ivS+zHc6OGKzv0jklzsZ9LVIuRBPdK6dVQkGLSfYlMkA4dzMcMEdmvG+JA6vjCu1tca0/glLxba76p2klpWBbc2/rOdYVyLeTQZda2xGr5rxmmB2DNiWdO8MEwYS4g==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by PH0PR12MB7487.namprd12.prod.outlook.com (2603:10b6:510:1e9::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:07:18 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:07:18 +0000
From: Brian Mak <bmak@nvidia.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>,
	=?utf-8?B?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>
CC: Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
	Matthew Garrett <mjg59@srcf.ucam.org>, =?utf-8?B?UGFsaSBSb2jDoXI=?=
	<pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>, Prasanth Ksr
	<prasanth.ksr@dell.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 6/8] platform: dell: smbios: Add quirk for non-functional
 calling interface
Thread-Topic: [PATCH 6/8] platform: dell: smbios: Add quirk for non-functional
 calling interface
Thread-Index:
 AQHdeUxcJjeWavWmSUeVzbExQlxH3Lc4i6SAgAPKggCAAPelgIAAB+2AgAAuFYCAADcXAIAJxamAgAKOKgCACByRgA==
Date: Mon, 7 Dec 2026 21:07:18 +0000
Message-ID: <910af409-b6c4-436a-8345-743424ced87c@nvidia.com>
References: <20261121000556.173028-1-bmak@nvidia.com>
 <20261121000556.173028-7-bmak@nvidia.com>
 <f3dc7e25-9c22-4b1d-9555-e83db82d05a1@gmx.de>
 <792a7fdd-b2a0-4a2d-88b3-7aecf1af3d7c@nvidia.com>
 <12ff3c7e-0425-42ea-9994-69f9d56a4591@gmx.de>
 <a851c757-3110-4ecc-b920-a98736b190b5@gmx.de>
 <f95b8efb-1719-4b39-9c23-5313903d1d4e@nvidia.com>
 <a6458b0a-125b-4df7-b41e-a4975fe8905c@gmx.de>
 <01c1d888-327e-4b6d-99d3-d8d9d3a5cc18@nvidia.com>
 <ff7761ad-6455-4489-9037-acd5aa329935@gmx.de>
In-Reply-To: <ff7761ad-6455-4489-9037-acd5aa329935@gmx.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|PH0PR12MB7487:EE_
x-ms-office365-filtering-correlation-id: 65a7ce74-505b-4d8c-3242-08df54a613e2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|38070700021|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 zPPthFpfjZgxlTIaqtjBjHz30rPHgsntzGojgOiaUiYOY3hKa4jLW0K+NAOIj79vM3mJy9ji5zpVqLAlTc3N2J7uJTJVihBEHCTmxbIoOluhR1swwNxAMLCHzaFV/WeirkSlSOypGd1B28lHAHyjMvFTxMWOnHn7TlQpZUxerkvs7pn5IuRNjAYXKsxqMa3rJ8tbM++Bd6YHEmL7NH2rTbgfnBSe/j5tsdVwi974sB+OsaoxpRhs+PFucM1m9eg8KY6rYZRV9Z6Jg8qsPtcwTE2/5cP+MYTVtkvGfm1kjOIFrG25/TE9dpxVRnzIaIqvgtMaTG6i0fA7KqJJE3dvhR+CVDZhfeLMWD3LH9I/zsHwjHsP1kRtez2CtjwuyrrvX6+WL2bU5byhuTfJyek7J7+1J6XKvIwOO8bry1fEF9yBzdvnAsKssQAUWo9Pg7JPReOeG5VBjhkDHWaYzt64B/xXDV/Y9hMBbYo24oBB+GpHFMrRJzFKkCUIyGfFLoyQVWYJzwdRE2QKhG7xKpdkv84Z0Sv251z7d/GU4dBu9ifCIsZeyz3gDllWMuZItLk9oYt6cmo8Hpd0+CNMrSG1Ku/LGO15Ile+75y8kwGUcOb2II9OeZGotvj7a1ZOtN0IH9/Ak41P3KE8VS/IjQ3WGJ6WoGKM78n7UvAGA8Ut3+z/COHT33QFE0TKwFFIEy7FuzYJMbdVzZbM+RNs/1GxCO6BwEDE8CDUwS3RElWtMQE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MEN6WVhRVzF1NE1wUERCUWR6SW9kbW1Ra3lyT0RJTU5CU0VJek00ODVBU0Ur?=
 =?utf-8?B?OUZWbHhUaVpFSnlQU29YM0RaTXloaDRaL1RPWE9iWTZOaExQZ0xXVjNIYzEx?=
 =?utf-8?B?VlRxdVZxUHJLZmtQSVd0Nyt6OE0rWWgxTWpMaDJOSVU4dGJhanI1UVdVdTNX?=
 =?utf-8?B?RHVRQThpSFlqOGpsaFY5VnI3NUw1NnB5NEhZd1BTV3lEQmp4aU4rOTM1WDFO?=
 =?utf-8?B?dlJ5ckFuTHpUMlNCYVNweGcwQjVIcnM1MWdTdUowOFZ2ZnBSb0ErZ211SHp0?=
 =?utf-8?B?QXhTb1BuUWhmWGJ6SmRaNmVEcENYLzAzc05QUTFvb3l2d2ZDa2pxM2NHRjRP?=
 =?utf-8?B?a0pOWERPdFFPdlVWd1FsQUFsaHBhbTkwVW84aTc2SVZRQ29heFcyYm4rdUkz?=
 =?utf-8?B?bVhvYnVjM01GUmY4Wm5YVHRwUzd2RVBRc0Z0TEJDK1NWa3VQQTdXREhjTjRa?=
 =?utf-8?B?R0VwSzY4RXB3dzB0NzNlWUZ2TmVzNW5CMW52UVIzSko4NXRNTG8vc2Y5Nzhz?=
 =?utf-8?B?M3FmNWxpNG1KL3F6RmU1Z1FERzBDLytzM2ZqMGNxdXpWaU1RZ3BOZkJnMUpG?=
 =?utf-8?B?Z1JIaUdkR2hDM2d5dWRFU1ZHYW12SWl4dmpFY3VkU0Q0ZVpPS3Bqc2h3N2xh?=
 =?utf-8?B?TXVqUGptQVRybG1XUTVtSWFFblpkQ1NWUFVQNjNheXc1d2hJTnVkdndrMzJO?=
 =?utf-8?B?YXV1NXExcXNSOG5VRE90MTdBc2VmbTlFQXhTdDFnS2szOGh2N0RNMkhJbkN1?=
 =?utf-8?B?WTJzelRaK1ZEeTVBNUw4N1JQWHJKeHBYUmVGaWE4OWw1bjNwRHpGMzBqSEY0?=
 =?utf-8?B?cDZuSGRzZjgySVVwMjRadlpnNFhrZjlqYzNyZjJQRys4dHg1N00yTG1MNkl2?=
 =?utf-8?B?b3UrWU5xby9nWWlKSVFjWkFKK1NCN1FLa0x3am96dVJhM3dWWnA1ZGZhNFli?=
 =?utf-8?B?aVdGMmEwWWZRRmpQYlVQMmxJT3lDY3RhdG4wTUw2SEYrZUIya3N0UXBRbk50?=
 =?utf-8?B?WGxSTVFLS29wQnRwQXV1MkRwbnUxK1Iza0lVYThnRWgzZU1MQ3QwSXdXaDE5?=
 =?utf-8?B?OHdISjhaOExBZjlLT1BKVGhkYmRPWVRNS1Rvdm1RRGM2SitMNEx1UG40bVI4?=
 =?utf-8?B?cDcwMkxDZkx6TG85M3lpaFBsVUF1QTN0bnZuY2RyeEl2Z2MrVTFQRzJJcnQy?=
 =?utf-8?B?SWYzSUYwcVZYdVFpOFR5dEs2OExROWdiMXBSZ1N1eEtySWozOHNmUXZFWXVm?=
 =?utf-8?B?dm5iT0VRNmFxeGhZeTBCSkxtQU1jZU1QcmZUSHUvelFsQW5aTStXSndsV0Fi?=
 =?utf-8?B?K2xmMWtMODlzUWZoNWxQdmY1aCswMGwyTDVpYUMvY1VhTTFmRkUwRnZkOTZ0?=
 =?utf-8?B?T2ZaREJFbmR3OUdTLzVGRm45OElrTGIzVERHWTM4d2pLMTNZVUxOWlZDdDJi?=
 =?utf-8?B?ek1LMTBUQVVFamIyNmwxV2FTK2lUMURvcUY3aUxURStVWmlweXJDUTNzMjRx?=
 =?utf-8?B?Y1dwN2ZHZnlRKzBvamxuYVQwcnA0bm1veGFmd3p2S1pQSXNSZUx5TzJpY2dr?=
 =?utf-8?B?M08yNTNRcC9DU1ZxMDZpN3pSa3pUUzJCVi92dGJERWtuWXJPVUp0MkliUnBS?=
 =?utf-8?B?VEkyK0ZOWHM2WncrUDNiNUdwNG9wUVdSeXRaSDBVMmUyN0tEcVlDUjJZZzZI?=
 =?utf-8?B?Y1hpN1o3Y1ljanVYM3B5bjV1OVkzWmdzSGVyUGk1b3lNU3NBMlNQQzhMSS9U?=
 =?utf-8?B?K0dVK0tDRkhORVFUT21SNGh2Ui9CVndjODVWSUxMbFZRcTk4cVMycXFUckxs?=
 =?utf-8?B?RndVa2phY3l5Ylh2VjNZTzZ6eCtLcXFaVk9wTzMxSXFWeitlVC9qZW4wOHds?=
 =?utf-8?B?UnFkWEI1U3JqdlN1MVBnb1BOcWRPSkM2aHRoVzhSMHJvR0RpRk1iNVBoc1Qr?=
 =?utf-8?B?OU1hVE05dmhtbFE1am4zVG1lK2kvRnBOelhCRFh6blB5RkNHcXhmNndIMGpB?=
 =?utf-8?B?eURBblZwT0t1TFVaaThlWTFzRGxtTHN0aVNYZ2pESDZzbFc0UGYrUE9ucHRi?=
 =?utf-8?B?WG1sdXp0T0NTOVlQVGgwUlJYdnd1ZlI0RmVuYlZBVDMzZURvZlNsaHNHV25P?=
 =?utf-8?B?TmNEWVNNcEZMUWpueHNOSnRxcnlhWmxOaXoveXU0NkhQSlAyNENVRG9jZHJs?=
 =?utf-8?B?eTI3N3AzdXBBOEI4Nk5NQVI4QzdBaVBRdEI4V2o4SzdLWlFDUDNmUk5FUk0y?=
 =?utf-8?B?d1VTMWRacHE1eW5ZS1RkYkErc2h5OXpxM2ZhZ3ZMaWZPL0U5ODgxdjEzWmla?=
 =?utf-8?Q?azH2oS2hU4nZft0Ag9?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <40BCBFE395645842B4959BCDE98B5E13@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 65a7ce74-505b-4d8c-3242-08df54a613e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 21:07:18.3685
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hNWZIa3M6K3j+ey3vdPYuTo8NquRJ470lOMjLf2qYC2LCrKGK7Qog5VYJJePXwt1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7487

T24gMTIvMi8yNiAwOToxNCwgQXJtaW4gV29sZiB3cm90ZToNCj4gQW0gMDEuMTIuMjYgdW0gMDM6
MTMgc2NocmllYiBCcmlhbiBNYWs6DQouLi4NCj4gSSBhbSBub3Qgc3VyZSB3aHkgdGhlIEFDUEkg
Ynl0ZWNvZGUgZ2V0cyBhd2F5IHdpdGggcmV0dXJuaW5nIGEgDQo+IHVuZGVyc2l6ZWQgYnVmZmVy
LCBidXQgaSBmZWFyIHRoYXQgdGhlcmUgZXhpc3RzIChhbm90aGVyLi4uKSBidWcgaW5zaWRlIA0K
PiB0aGUgV2luZG93IFdNSSBzZXJ2aWNlIHdoZXJlIHRoZSBsZW5ndGggb2YgdGhlIGRhdGEgYnVm
ZmVyIGdldHMgaWdub3JlZCANCj4gZHVyaW5nIHBhcnNpbmcuDQo+IA0KPiBDYW4geW91IGNoZWNr
IGlmIG1hbnVhbGx5IGV4ZWN1dGluZyB0aGUgV01JIG1ldGhvZCB1bmRlciBXaW5kb3dzIHVzaW5n
IA0KPiBwb3dlcnNoZWxsIGFuZCBjaGVjayBpZiB0aGUgY2FsbCBzdWNjZWVkcz8gSWYgaXQgZG9l
cyB0aGVuIHRoZSBjb3JyZWN0DQo+IHNvbHV0aW9uIHdvdWxkIGJlIHRvIHJlbGF4IHRoZSBzaXpl
IGNoZWNrIGluc2lkZSB0aGUgZHJpdmVyIGEgYml0Lg0KPiANCj4gVGhhbmtzLA0KPiBBcm1pbiBX
b2xmDQoNCk1hbnVhbGx5IGV4ZWN1dGluZyB0aGUgV01JIG1ldGhvZCBpbiBXaW5kb3dzIGFsc28g
ZmFpbHMuIFdpdGhvdXQgdGhlIA0Kc2l6ZSBjaGVjayBpbiBMaW51eCwgaXQgZG9lc24ndCB3b3Jr
IGVpdGhlci4gSSB0aGluayB3ZSBjYW4gc2FmZWx5IHNheSANCnRoYXQgdGhlc2UgY2FsbHMgYXJl
IGJyb2tlbiBvbiB0aGlzIHBsYXRmb3JtLg0KDQpJJ20gZ29pbmcgdG8gbW92ZSB0byBhIHJ1bnRp
bWUgZGV0ZWN0aW9uIGFwcHJvYWNoIGluIHYzLCBwZXIgUGFsaSdzIGlucHV0cy4NCg0KVGhhbmtz
LA0KQnJpYW4NCg==
