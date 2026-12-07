Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677497;
	b=tkBtFEYOK/doKg6YCPoQvfaG3wWXZ7Lon8g7g/Oi0qnruAHSufBfq1zaowPs+BDvX5eM
	 zShDNfQ8Nfd8XDxKuIYlFQBCG2MW8A322zGaKJsgjpzXEts9/z+6khDmYdN5nPtVfHnce
	 fJT0EWPYNS/DYIwcI8VC1ZYiWhsttQwmh59w9QUuBspdFQC7eYPo526fVh4/sMEiHmdFG
	 u+Bk3vQrQ89JFVF3EJEd2WFazcaKdhiu0uJCIUlVN8kbpXKC7PgxDPXaPTbOHXBh8q3pr
	 Lnp8mhe/Hdleu9F7voFCfaNWXGsyz/DN79gJQnJVT5AlChR/8oEPGkW2We8NF4sTjCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677497;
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
	bh=qHTMCwcD4jB4VY3y8l2TeRkOy5EYz+G0H7pE3rt+o4Y=;
	b=ohjv0d1BiUjz8DdZgytyHynIkD5AGlWt7LaO8HD5ZN0Rqdtuv/uDsWBkJXnGcgdWfSbI
	 KCth23lXVVF202p28NA3MniaXDtAF1aH0xTjmvHe4qmszYChdC85RiJJkiDf+K7qlEUdv
	 21Gzs9I0ZvuTH4HYGZB7g5ZGgc3RpJpHH64NqmCiif3it910z9kF5vJOYvLusiTWNQ/xr
	 uwffakmhHdDHRNaPn5ZcSkVgch0yv5ORPk96TFP8FJbpOk2QDXNnGRRMjGL5/+S7HhR5j
	 tpGjodc9rSD/NMWccGc6NpgUa1gkZBve0lUIwsy8GjYYCqELB+4LiJxcM6U1LGMsvpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="AV/jQ6E9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.16
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012016.outbound.protection.outlook.com [52.101.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D70606A31C;
	Mon,  7 Dec 2026 21:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D70606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AV/jQ6E9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sUfoKGfFDb7BmVPpWBiVfJ/aeVhzAZcf7VRZbEvZx2GFo3R4TovOW95Y5Q/tWqpwmS4I3b9xpEXTefZkanwhe9P2npTeE4ZDBe4/FSWq1bk92KOSeAsXis+S0u9N6nlIXOo6QtF1VH9od1rHj1a4qJ3jpPr4Xu9rvo0RnLYBuG2g3zNMaSb/ouXmnP+igjG4iaS49UQWNiU6036fRsdF7Iajs76SPZuFODSJ2+XcUGOOskRhOUTa8yeO4YwwYHdlyv+KuKKtdH9fjHIWHqXT2UtCtwQDURJSqtt6NQHkcDCsBsCNj00wJBPDAOiVMqJWFZFOynuwW9FieLiuu3uszg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qHTMCwcD4jB4VY3y8l2TeRkOy5EYz+G0H7pE3rt+o4Y=;
 b=Rpwwk4el3nNRLJozjizbUMRbO7y5o0uAxfe5a8Jw9M4TU38xGHYk0jgZrAOtkDC50fTDXp91CJqz9OvBgnx3ksUVnYeB1RONPRBxBOp4fPLkqiXN4IdqAE4fF6zpkmoEezSx+Q6OwjtDGK7/H4+5/fyzirFLnPxmPMsIPWPivgKrxB6BGUHWOf0UkW2/cDgfDKIwtKpAjClwAxGAZCbm5LfViQM0d6e4Te9MEvFeZE8fDa/pU6RhfZRaOx9R4WgRdjR1aYu0UDZkRQkyL5CfaY5MF86B87LPpVE839PpsF2PtWAoCcKHS2Bpb+TpdGmEeDqDleSCaUbGLhETNvNFrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qHTMCwcD4jB4VY3y8l2TeRkOy5EYz+G0H7pE3rt+o4Y=;
 b=AV/jQ6E9WnCWscDx7ukA/eaCgRiwRhfMclAfP2H+jHlzrGvJ83Mz/ySjY/LBX8L8Yf7bDeu1wEJ0YEl9baDs29e4q2ar78Leyd8sJiySCGpV5s9wr1osnRQJwUBRJ9Z2z4uSAmCOXFGHe3auEdoYcBSyYyxi1uZpkXSPptRU9+Wn6GSXNKVILlQJocIT3z5TPc/KmAGDO+gHsNF6TJSIGzrPLvDByOa1H0O057ATsjKoc71GYzcN+CrfcPSPtERI8/ECHlYmWT524mNOoupyRz5R/d7oScCtPkPRtB0ulagL64HQh7FwMyrLLv/XOCfB4whX1/1eU2IRn0p83Q+iWg==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by DS0PR12MB7629.namprd12.prod.outlook.com (2603:10b6:8:13e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:04:51 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:04:51 +0000
From: Brian Mak <bmak@nvidia.com>
To: =?utf-8?B?UGFsaSBSb2jDoXI=?= <pali@kernel.org>
CC: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>,
	=?utf-8?B?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, Kurt Borja
	<kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>, Matthew Garrett
	<mjg59@srcf.ucam.org>, Lyndon Sanche <lsanche@lyndeno.ca>, Prasanth Ksr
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
 AQHdeUxcJjeWavWmSUeVzbExQlxH3Lc4i6SAgAPKggCAAPelgIAAB+2AgAAuFYCAADcXAIAJxamAgABtVoCACjy2AA==
Date: Mon, 7 Dec 2026 21:04:51 +0000
Message-ID: <ae17d2f7-c770-4e5b-b855-32d1446b16e0@nvidia.com>
References: <20261121000556.173028-1-bmak@nvidia.com>
 <20261121000556.173028-7-bmak@nvidia.com>
 <f3dc7e25-9c22-4b1d-9555-e83db82d05a1@gmx.de>
 <792a7fdd-b2a0-4a2d-88b3-7aecf1af3d7c@nvidia.com>
 <12ff3c7e-0425-42ea-9994-69f9d56a4591@gmx.de>
 <a851c757-3110-4ecc-b920-a98736b190b5@gmx.de>
 <f95b8efb-1719-4b39-9c23-5313903d1d4e@nvidia.com>
 <a6458b0a-125b-4df7-b41e-a4975fe8905c@gmx.de>
 <01c1d888-327e-4b6d-99d3-d8d9d3a5cc18@nvidia.com>
 <20261201084457.jtkhdocvar6yjj2o@pali>
In-Reply-To: <20261201084457.jtkhdocvar6yjj2o@pali>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|DS0PR12MB7629:EE_
x-ms-office365-filtering-correlation-id: e16f5ba2-efee-42cc-b1e7-08df54a5bc25
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|4143699003|11063799006|38070700021|18002099003|22082099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 iPHrUJd90nmtgPrFsG71miQE9qS9hffvbasQk4HGIihksg0eYDl5yh4ocz9gfVpWSiZzZvAQhxDEZ8zu8avByTIZo1Wu7Chgvh0ES/oICVu9p+snoBLVnQD37wPEOwGe1GKKv6GGEhwK52HZqTpY+G4grZGhDVxjTJxC1LgaLMWcr7kjhDAFRYerqDmCIA8scwFKAsHFSKHIFFwIl8htqlEWPcVN/ndhK2SK8nfpEO50gvRZyIQr6mRgEQSQKzJ84ZLeg2f5OnliAsDiE8UG7vup0waHv6Mbsb3aKNNkm2rRlqjJ43Q3SDCrmXrfMTai96JTY1ZY13Ut1fnX8148w/1pQt2ua/NK58y+CkiIQaJmpv12VbTgrwVQV82Hq0AmSUcVYIxvklrlVzzjJQbdkSZs3IUnYrvcwSD1yFRn1qoskIbkmGSVZ7D4rgdm4uf6H5GNT8LO7MfYPkYZVSeMH/Ad6Yld+EFL3fwki9vy3bXXmqvSdTJaDv3SW4lIQGPoq7hg3MKqOmXbndwTnz8av6fnb4ARt+e2TLAZ0f920gM6seWEgCjN5JibxcdCtzqfQWwY55LzY/uYPwaGfRkHC+SQ0H8QWXNf8/k2gnj6g3PEthoVnE2M2ACyoNfsbWDtGHkp6ZRhIrX7gd73RqTMmtIF+bRH0OSgFaiyxjlPwLqoztMkCENrFUt4B3lKLX2osPz2+aq77ItQkQqwhCY9XrEyw2THovaDHP2dcwmIHzc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(4143699003)(11063799006)(38070700021)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bUR3ZHhCNmhRYjZQWU00Y2dJcS9aZmJZa2Zjek93eEx2YW1MMWdVWUJqcmJp?=
 =?utf-8?B?S29qc211UEUveGFhWm0xVzlPK3ZTVCtMcElHdDk1SVYrZncyaVZ2bkovRjN6?=
 =?utf-8?B?dHkyUlI5Z0FmdUVoRUNiMEpIdlh3U2dFS1I2YzBvdnR2dk5JV0FKMnRRa3Bm?=
 =?utf-8?B?bzdsbFJNUHpuWmRNVTdRelBpMFJDb0IraVRXSUNHOTMwZ09FTk1CSmVSb2Yx?=
 =?utf-8?B?SlhSSDRVSXVvMTlrY29HRTN0T05Cemp5c2drVnJQdGU2alk2SHd6Uk90ZHU3?=
 =?utf-8?B?blRSUm5yY3lHc0g0TEN3Mk9RSFh4VkRDM01UOCtVVjg3KytMK1pvdVZMOGVu?=
 =?utf-8?B?QkY2UGVybUhMRU9VSFBvZzdNeXo0bEF6d0poNGZwR3BYRmxqTVpSYXFvVURG?=
 =?utf-8?B?TXJid2U0dnNZRXcwdDhnWmZjT3d3NTFGdG9qMEhUNzF3VlBrYlJ4aENpNTIy?=
 =?utf-8?B?dDlPdDRlZ3QzbzJ6WVd6cmIvSXJOR3VKQUxlendGc1EwR1FaTGUvdC9KdFor?=
 =?utf-8?B?U0tOTnpkb1pOYjN5OTFOUW1aampxdUdiekJRYllWVnBCaXdpU21WNnhWbmo3?=
 =?utf-8?B?alczc1dPWThZM1AzYjFsdUNEUFJodkVMd0lJOGhRcG5wY1lRbE43OTUrM1Ax?=
 =?utf-8?B?TFVMUUhyMmhJUWE0dUxTS04rWmZIUk1ZOHNaZVFuMEhnelorbWh1bUpZdUZz?=
 =?utf-8?B?REpTZUFPdDloS0hySEZYT3V1YUZkajl4ODcyeDhWbU9DRHZZSXk0RmtOQnQx?=
 =?utf-8?B?Mk05akRsNXVDY3BhSnNJSHpGTFBmUXUwb2w4NjJZSEh2cDVlOWU4QnU0TjdN?=
 =?utf-8?B?dTJJazZFclFyQ21nblFaYjVVd3NESlNNcE13Q1htTTdrOEFZRTV3M2dJZlha?=
 =?utf-8?B?N0laYU51RGtSOEwrRjNZMHZKV3RyNFBjcmFYazJTdllGaVlLZEEyQnFNYncy?=
 =?utf-8?B?YTd1eVVnWXNDUG5MbDl1dWxTWG9qeWI5eHlad0pGZXk3cE5hR3l6S3JyKzRW?=
 =?utf-8?B?bE9NdDhaRkhKMFRqVlZ6eTF1MEZRQ0VoaWFMNTBhZlQxTlBEK0hLWFpyaEtH?=
 =?utf-8?B?cEsyOFdxc0Z6UzZFSjZEZzE1VWhwL2Y1VUpvZ0FpUGJ6MUNGdlNnTGFZUW1V?=
 =?utf-8?B?Mk1BVHhlcjdnR2NjWVlhSzNZZ21oQXN3WUNQV0NrR3FaeHRHWVlrTkt1aEJZ?=
 =?utf-8?B?b2twalIyUXQ4cjExbWpINUM2aFFGbHZyeC9uY1FnODFpWHRWM05MOFYvNnF2?=
 =?utf-8?B?clBncWdwbjFUNmE1QnJkeWhrSDZvajV0UUJrWWtWbnNpbmJNUjF0elFXalJ4?=
 =?utf-8?B?SGQrVmtZQmZlbE5lZEFWMGdsamFpOTVad2NHYUpNdDdwN25VU09HTDE2USsw?=
 =?utf-8?B?alRRMjVqenRSWDZRS0VGYUNTdXhKaUZaazFYOU1tZ0Vma0VIcGV0QW0rS2Vj?=
 =?utf-8?B?NkxlOS9GN0FvYlM2VHBKSDRRbkp1Z3krTW9kcGhZMHh0U3BnWVVKZ3NlRGdh?=
 =?utf-8?B?NXlYZXBtVU1OMVlScW1kdk80TDlIYTdSM2hKMTVydWN3UXpncmY0SjZFbGww?=
 =?utf-8?B?RDhFbkNmQTBXdHpOWFRmTThhZFg0OVo0Nk1LY1IrNzUzMms2V1dVUHYzc2xQ?=
 =?utf-8?B?UzBFT0ZtWC9kNDdQWTVUNEwrV0c5WXRFMENHUy9WdmQ0NUJJMUI3c1gvMU5J?=
 =?utf-8?B?emJNbXROWjRtYVlFRWpuZ0dYcWF3ZjNDV1hlM2dtMnBtSFh5WThHZjEvVldS?=
 =?utf-8?B?NWR1VkRFUE1ObnlBMEt2Sk93aC9GWWlOUC9DbWxkUDdoVjEzK1JoczFzak5L?=
 =?utf-8?B?b3VpeVdKcVBNaVVzQWNrdHdrWjZDZzl3aERUM3k1d2krbWxJd2MvOFhQNTJH?=
 =?utf-8?B?TjlxYWFxc1JSSmlaQnJTYmh5V3FpZUVNVnVtZVNHNWhSdFY3QThmTFMvWnhs?=
 =?utf-8?B?TWd2U0U4OFZEQU1rNS9ndFFuK2FZdkpWU3NqRXhMMWJDd1g2ZXBOeGhFT3dB?=
 =?utf-8?B?QVFEeEMrN25CcDZBQ05SbVRSWEZienc1R2NtajhUdGNLSVpyV3BFcXhCL1JY?=
 =?utf-8?B?SFd5NCtvdXVKNiszaGU5MTRlelYrNzBDZ05qckYvazlNeVVsdVVsdW02Vk1r?=
 =?utf-8?B?TXY0NEFqSE9BTXlRbk1NZGRGdjNmaUhGL2E4aEhuMmpnWngxZGYwb0JlbTVK?=
 =?utf-8?B?L0tFcG9OZURxdUpJMjBDSXVFRTQyUzdKMm0ybEZ0VFNLZWJsSlZqa0FxNklK?=
 =?utf-8?B?ekpRbGd1a2ZrWVNNc0grVVc5bjQ1dTVweGdONGJ6TUs1UWl5eVdMZ2ZFSWNR?=
 =?utf-8?Q?SNbAYLlhiJMYsYlGZw?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <56C0E30121B07E40AB18D3C2E79D759D@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e16f5ba2-efee-42cc-b1e7-08df54a5bc25
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 21:04:51.2438
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4QGc03HQ8yEqIRzPSApcs8sOyy8ljAhIlQks123PT4jbg4p8Qt3g4IeEcYS/aOc1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7629

T24gMTIvMS8yNiAwMDo0NCwgUGFsaSBSb2jDoXIgd3JvdGU6DQo+IE9uIFR1ZXNkYXkgMDEgRGVj
ZW1iZXIgMjAyNiAwMjoxMzozOCBCcmlhbiBNYWsgd3JvdGU6DQo+PiBPbiAxMS8yNC8yNiAxMjo1
OSwgQXJtaW4gV29sZiB3cm90ZToNCi4uLg0KPj4gSSByZW1vdmVkIHRoZSBkZWxsLWxhcHRvcCBh
bmQgZGVsbC1wYyBxdWlya3MgYW5kIHRyaWVkIGl0IG9uIGEgNy4zDQo+PiBrZXJuZWwuIEkgc2F3
IHRoYXQgZGVsbC1wYyBmYWlscyB0byBwcm9iZSB3aXRoIC1FTk9EQVRBLCBkdWUgdG8gdGhlDQo+
PiBzdHJpY3RlciBjaGVja3MgeW91IHBvaW50ZWQgb3V0LiBIb3dldmVyLCB3aXRoIGRlbGwtbGFw
dG9wLCB0aGUgZHJpdmVyDQo+PiBzdGlsbCBsb2FkcywgYnV0IHJlYWRpbmcvd3JpdGluZyB0aGlu
Z3MsIGxpa2UgdGhlIG11dGUgYW5kIG1pYy1tdXRlDQo+PiBMRURzLCByZXR1cm5zIC1FTk9EQVRB
Lg0KPj4NCj4+IEdpdmVuIHRoaXMgaW5mb3JtYXRpb24sIHdoaWNoIG9wdGlvbiBkbyB5b3UgdGhp
bmsgd291bGQgYmUgYmVzdD8NCj4+DQo+PiAxKSBLZWVwIHRoZSBkZWxsLWxhcHRvcCBhbmQgZGVs
bC1wYyBxdWlyayBhcy1pcywgc28gdGhhdCB0aGUgZHJpdmVycw0KPj4gYm90aCBncmFjZWZ1bGx5
IHJldHVybiAtRU5PREVWIGFuZCBkbyBub3QgbG9nIGZhaWx1cmVzLg0KPj4NCj4+IDIpIERyb3Ag
dGhlIHF1aXJrLCBhbmQ6DQo+PiAgICAgYSkgbW9kaWZ5IGRlbGwtcGMgdG8gY2hlY2sgZm9yIHRo
ZSAtRU5PREFUQSBjb25kaXRpb24gYWZ0ZXIgd2hpY2hldmVyDQo+PiAgICAgICAgY2FsbCBpdCBm
YWlscyBvbiBhbmQgdHVybiB0aGF0IHRvIC1FTk9ERVYsDQo+IA0KPiBJIHRoaW5rIHRoYXQgdGhp
cyBpcyBhIGNvcnJlY3Qgd2F5LiBJZiB3ZSBrbm93IHRoYXQgaW50ZXJmYWNlIGRvZXMgbm90DQo+
IHdvcmsgYW5kIHJldHVybnMgIm5vIGRhdGEiLCBpdCBtZWFucyB0aGF0IHRoZSBkcml2ZXIgc2hv
dWxkIG5vdCBwcm9iZS4NCj4gDQo+PiAgICAgYikgbW9kaWZ5IGRlbGwtbGFwdG9wIHRvIHNlbmQg
c29tZSBkdW1teSByZXF1ZXN0IG9uIHByb2JlLCBzdWNoIGFzIGENCj4+ICAgICAgICBrZXlib2Fy
ZCBiYWNrbGlnaHQgaW5mbyByZXF1ZXN0LCBhbmQgcmV0dXJuIC1FTk9ERVYgaWYgd2UgZ2V0DQo+
PiAgICAgICAgLUVOT0RBVEEuDQo+IA0KPiBkZWxsLWxhcHRvcCBjdXJyZW50bHkgZG9lcyBub3Qg
Y2hlY2sgaWYgZGVsbCBpbnRlcmZhY2VzIGFyZSByZWFsbHkNCj4gc3VwcG9ydC4gU28gSSB0aGlu
ayB0aGF0IGNoZWNrIGhlcmUgc2hvdWxkIGJlIGFkZGVkLiBBbmQgdGhpcyBjb3VsZA0KPiBhZGRy
ZXNzIGFsc28geW91ciBpc3N1ZS4NCg0KSSB3aWxsIG1ha2UgdGhlc2UgY2hhbmdlcyBpbiB2My4N
Cg0KVGhhbmtzLA0KQnJpYW4NCg==
