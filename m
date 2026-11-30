Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075659;
	b=MBcVaGFPfKDxRpO6KvWUSCSTLojqRYZiMnzN7DY92JNYlPsrtFHgYwqwHFocfk37J/5k
	 QmmCjszTUZibDlwTPEu3H5WcmS8mYJEX/r75g4HAHOoo9dgVx5oMv4Es9w3c52TMB57hw
	 EP05MMNrN7SqHwEVfMfQwOHL1iHZlG6g4K8fl7sdOcIm4FNE+2GDzPA7UOVQnc3qlKkwC
	 at2Evm7ydRL+4z3dpGuiFadiYl7J2uJ454Ys1hwggvOuqpYkHMLs8QBxSUN8Sx8B7SUik
	 7gZWqM2EfbUt9yjpuzyFZaodzPEeppLTdUPRXtvUuja6w6UUvZvXwZn/MWGyryiAOnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075659;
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
	bh=ga6m/KqrbkAoiN7VuGpgvRzRg2LccY8lXiphc53l11E=;
	b=EPVXl3/KH1bJkHb1VSPvNiQO7D5mftLqYlkZWhe+FzkqGaU3BpHMvlsG2Kgel1njIUHv
	 /TlU0BTzvr9KnrOdbH2vFK0IQ4v7q4jywwxVRbZhf5X5pVtp4c0gxNgYhwfe3zlXIkAbL
	 5E1IVar3jGPqI1iYnmZBATzew0zETYb/Mn2HodrMDUE5+QSvg/ZhvYjDbZnuAAsQWn009
	 DaXoyLiRnVqOAiOcZTag1dfuX4kBsks0sdJnDwMhArjAbmfvrkWAlyFx9R5C91BpfTwGg
	 pTmBBMlXry4VTQ7clEjyyXqCU2jk99vgTGlhNTiIWyx2+WdNXFE86ZypczAf7KByFpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FIRkNPw6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010038.outbound.protection.outlook.com [52.101.85.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBEF606A31A;
	Mon, 30 Nov 2026 21:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FIRkNPw6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yd292P5gdJw2dYpOuqQ8xFrjyzwDq2WQDm7TWC9BlgzEhMTZuzRnDF60ky4t0bo3ea7sypSga3egy00iBXMw2p8v2zx5zc5EnkV683wvN/yV9jR2ykb7ri0Z52FosBVId1YFnUOo2rmdLbB5vBa6slNOrnWlYjHH0yZaInPGVI6pObjbXAG4KYxZ5xPMJG7fo5XGmYGH/lvSVu0K/8ttiYpa9UdxpAnn0YPpPBebHzQuY0dIrJtPtXulsEJVcHKumY3bGcIBdh4JJObFGZXBkR9Ux91AFLxjBgN/fNbUMuQBML+BZdhudPmYs9Us69qJuIQpgEDAGCSNpq6yAo7i2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ga6m/KqrbkAoiN7VuGpgvRzRg2LccY8lXiphc53l11E=;
 b=ZRasXrnxmfGEVyCfN2iielTDERNDO5CL3lbYCcMSiAryqbmSniplNukjo+DwEMBEZtQlp4TaLo+M8ASSQTXEprA2HK53B76ASLErXeFg7j0vofNbuj0WI1HftgnEihK6cw/N9yIUD8O21rSpUX7MG+VlRwYshfau/YeHfM8uVTXWwHxksntQ9Gq98pw93CMwnaT73l0wHCCVynJM6TUyqvij6yf18mTTK3TT5XQ1lKAwjXa0MGSgdYKGPQIxVoU8TMGQ79/rVB9dVOvDDpyUNJXXtRy/2+K+fX443+wDhMafc8PV1gLcZcDzDatKh9qCJpSo02+oYSFHm3JEbwNcrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ga6m/KqrbkAoiN7VuGpgvRzRg2LccY8lXiphc53l11E=;
 b=FIRkNPw61BO4nVyHgSEzWlLfSJqvFALytqsbnlY+L5FAKWLtyxfZ16rsaPv7rnNLUcLPKtRj2STpx3K9KZpa39WXxdwZSzDDn9MSfOJmU/eu6ziEfS79yOEiXy6ZncF80i3MRBaT51AAoCf9Qb94eZFM+Jgivn6NcvHUx2AUp7x1Ks8SHY6z/g0LqJoe1jOcpZSIjnuGJ6IXoTL4m2iDcY1ho0TAx6rmZKI+AABfDgKd4aUojmk1/8nl8OyrS/nhdj76AA7ctRssF1ujl0UdSwHmE51yvYfcFKfgKtDNuwKz0PlntIWbyW4E242Dd9zfEjgHA901x5Hfz39YFu37ZQ==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by DM6PR12MB4043.namprd12.prod.outlook.com (2603:10b6:5:216::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 21:53:04 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 21:53:04 +0000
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
Thread-Index: AQHde5/BufZnwY1GvEavRAJPiDdBr7dHKFCAgAAI9wCAAADogIAAAOkA
Date: Mon, 30 Nov 2026 21:53:03 +0000
Message-ID: <692be2f7-634f-46cf-845f-40beea1fa07e@nvidia.com>
References: <20261123230905.13899-1-bmak@nvidia.com>
 <efd2b44c-9503-4b48-835c-75364069fa48@amd.com>
 <7a2e98b4-cee3-48eb-a885-d70f2eae2a41@nvidia.com>
 <1d9bca11-0f0a-42a0-bcd7-fc912c6e0444@amd.com>
In-Reply-To: <1d9bca11-0f0a-42a0-bcd7-fc912c6e0444@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|DM6PR12MB4043:EE_
x-ms-office365-filtering-correlation-id: 4333c318-a41b-46b5-cb55-08df4f2c4f77
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 gIqy5jjUlfVSScNbYymO670SGEl5iv+xlulMClH4/m2UZog+y02bZ+YPVJFo2nWpt8Y5XDDRPn1QTTwrIB1EcQV+FTFrqc8hp98bDfMGMt+z/0vdoGA3r3lKUApHJmVVG9FSmiccM8fiJzMxwpIbxBNAKCbFFIFucYSdZmv0rdjE2SvMUUAfZPNlv23km+I3iFpPGspbMxrn+7WzF02Gz6QpczSJ7aqH/UbqWErETjOFmV1ZzTsoBDG+RSBO/GUMPrZom4gKWCIpRAHiq2UC7zTaKTRpnsehrxwKRMhopf9/X9YnNGFfKbAb97YD5bAFApTYth3dmtj0O08mm/IhwoEFs1gsmcr3YFomSDvkQDRXDonp7r6xX5G6C1I8DrQa4txE5jPce1f5wMFvmm/KWW8RE4tD/MNZ892TuGjJAYmkjnPI2zEn9VqmCk2Vg8cyxg+2noNZVwyV62+eFkT3VJrkYDtugouS/b+7U4LIvZHHuD6s66g4FVxYRJlF9BcNeJvY8XN8zlN15RJkdCvZ8cd5jgRwfHeDJMlQTpYun6CFzaGpUaTJXWdHbYrtCb4ELm717EsHV+rcOgm77q7nJNVyUDUseS26Yo2x8ScPQUxYNiGJCa277vqbWAC1DDQ88iIbZY+pkTJ7cItuW0GlypILGrMknpANKas6MZfyPc7JA1cw0a6bQQx6xKFCFVBQzcZZfUw1OEjd0t9kIIZRU0kbWyBxks0W7R7yHr/uB8s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZmdzVW83UWdYMHVtL1pLb1NNN0JFVjczVWJqTGdCSmxOcllLRlRIaUd2OTV2?=
 =?utf-8?B?UWx2bC9MV05XOG1HaEViWU1pNDEyT2xmR1VrQ1U3SkVrMENuWGRJbVdqajZD?=
 =?utf-8?B?N2IwVEo4aUorRThMKzI2RUl0Sjhia2hJeDlpeFJ0cEord3NNdThFNG8zNmZo?=
 =?utf-8?B?VUxIc0tqQlY4TTVMRHROdHZLUnBVYm5KNEp6SDN0ZEp0NEw0MmVUdEw3bjdE?=
 =?utf-8?B?UjdScWR1WE9KYXpKdkxNSytVN0V4WE1vVXRYbmxvM25vTHliYVNRajhEcHly?=
 =?utf-8?B?cnZEem96MDExMUlLSjBTUHY0OW1pUExUV3Ezb1BIb1A3TEZLaENuNDVuQTBP?=
 =?utf-8?B?M0xVaXRzSmVCWUViRFhXZWdyS3FDSGtUOG0xckZpenY5d2F3bmplNVRIZkph?=
 =?utf-8?B?WXpweFJvNHdZTFAxbWk2Rkk0Uk1uclpXWExLKytrelVGRFlGV0tLbTFFYTFz?=
 =?utf-8?B?alBaZjdmZVFYd2JPWUpXL1gzR3FMeW83U1hBcGdtZGhjeDRCQ3o0Sy9la0ZH?=
 =?utf-8?B?ck5xOER2b21hbEpFa3AxUjhHeHczTTZLVXJxTzZCS3paUjBEU0dFOXVpNjZW?=
 =?utf-8?B?L1plU3Y1ZHR1Qkx2eHZhYnlIdmZSN2dqOC9OOUpqTlkrM2lRSlkvNUxXUkNM?=
 =?utf-8?B?aHhPOTBsOC9Tb3pJWDlKUG9JRHBOSmFVZmZRalBOaHJWR3JsdkRmSFBzaG5T?=
 =?utf-8?B?OUh5SWF6ZktONTN2REhCSnJiRitKNk1RQXowajNreUJIY2QzN2FjTlFQUzE4?=
 =?utf-8?B?RVhSbkhpSDdGQmpGMm9qRm9DbysyaUNwOVNuYTV2YXg0dlk1R0txS0VpQW9W?=
 =?utf-8?B?d01YWEEwKzJweS9BZys0bjE4MmIxMGRCYXRVWWxDMldOLzFwQXYwdCtRY1ly?=
 =?utf-8?B?SW4zNUxXSkZPSWpEYjB6Y3hoV085TUt1VzhDZCtOZDZEVmtMdUtDY1FZeDVj?=
 =?utf-8?B?MW5lUms4K3V5MDVhaHBTOG9HbEFkNzIzcmlBMFRZdlVBQ09JZmtrS1dYbURN?=
 =?utf-8?B?WUcydDZucFpDQlFVWjZXblBTWW9tMmJBWCtuKytESkd0ZHEvMGI1T0tWSy9z?=
 =?utf-8?B?MWQzalBxL21MUWlYTWZBTEFUcjFlRjlnMXVUTkExK1pycUZIaXBNTDcrVkIw?=
 =?utf-8?B?V3M2R1lYZzV0N1BPWlpiUDBYUWw1TWk0aDFZT1NMeklhQ0hhV1BRNEY2SmlL?=
 =?utf-8?B?cU5tNkNtM1BobFNuekhKWXB6YUkwcmN6ZFo3engyVm5Cb3BrWHdoZXZCRDBN?=
 =?utf-8?B?cjVNQXVBVEN2TzdUVCtncE44QUFkN2w5QmVVOXg1NC9UdkpkYU9zQTkrRS9T?=
 =?utf-8?B?YmU5K2Jvak5ESW0rLy9YZ3l3cUxaalp3aG03N1pyNTdQVHd5L1NQR0dGZlpD?=
 =?utf-8?B?bDN0ZWxXSXo2S1pVV0dybUdja29VcjMrbUQvOElpZExocVNJTmx3Z0NmdURO?=
 =?utf-8?B?cFU3cG5qbTdCSzgvS0FFRE9aWSt6M3JYSlFjN01sQUFkNnNybnlFZlMwUnpP?=
 =?utf-8?B?dTFyeThxWit1T0RScEZEOGpqNnN2eTZLZDNIdzhrbWxFc2JEbXRPcnAxdEpt?=
 =?utf-8?B?Mi8xZkxYcVNYOWdxbExKeGVHVGN1azRnUEZBSkU4UGlaVDBxd0VRc3dTM3hP?=
 =?utf-8?B?VVZ5VDJyKzBiRi9GdmhOL2N0Nnc4VmtLYnk0a2wxeVFpQ1U0bUhjdERQN0tm?=
 =?utf-8?B?U2JyVjRPbmdmSkE2LzhvamhVaHBmdEx0U0tKckt3cVVLMkdEalFYUkRTWE1G?=
 =?utf-8?B?S0lLeVEvZFR1NnN3VDE4RVhKN2FUWlVQYzdaY1BrNm9NL0N2UHhwWlM0VzI1?=
 =?utf-8?B?cjZQMGtEd3gveUo5c2llc01iZlFjYjNMS2hqWG9xUk5ZYVFNdkU5VjlCblM5?=
 =?utf-8?B?STNoSkwxYXhmZElEbmg0ZjhrbkszL1A3YlJPMFhQam5vNlJ0TzFLTElHM0N4?=
 =?utf-8?B?QXRYbm5TWDFCbC9OaGlMRXZVdnQ3MVBBZ3paTzBteFdlbk1oQ3ZPdmhNZU1Z?=
 =?utf-8?B?d3lON0VVVmdpdlk2MXM5TkFoY00vMVM3Q1lJZnFXTXpYSzZBTkM1MXd5VUow?=
 =?utf-8?B?Q3ZXQlkvSGluRVFpYzM5S2dKdGlXbHhjVWNnN0dacG8xMEowN2s1ZTFKeWtI?=
 =?utf-8?B?bzFFN2xHZ3o2UlBvbE5GQUNWUkh5SXpUZklva0pVamZQckpnbGJBeVo0YWZv?=
 =?utf-8?B?K3hBSkJ6MmFQYTVTczRvUENzRnpYWDJiZHhTb0l6aUNtU0l6OXpCUUpwWGhq?=
 =?utf-8?B?dkhGVWRsN3Ivam1JMkN2T3lUUGJGazBHcTNMaVhLMUJMemlXdUQwUGhNUExJ?=
 =?utf-8?Q?ZeE6j/64arm0rreNWV?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1DC85C3F9354254BA1D3BAE3B1A0D585@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 4333c318-a41b-46b5-cb55-08df4f2c4f77
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 21:53:04.0033
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: r3rULI00UerERDdEo1GTN+TVzE5d2s28UA8N842r5RqV2R83nGTyt2f37+TTDiU6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4043

T24gMTEvMzAvMjYgMTM6NDksIE1hcmlvIExpbW9uY2llbGxvIHdyb3RlOg0KPiBPbiAxMS8zMC8y
NiAxNTo0NiwgQnJpYW4gTWFrIHdyb3RlOg0KPj4gT24gMTEvMzAvMjYgMTM6MTQsIE1hcmlvIExp
bW9uY2llbGxvIHdyb3RlOg0KPj4+IE9uIDExLzIzLzI2IDE3OjA4LCBCcmlhbiBNYWsgd3JvdGU6
DQo+Pj4+IFRoZSBEZWxsIFhQUyAxNiBDcmVhdG9yIEVkaXRpb24gKERYMTYyNjMpIGlzIGFuIEFS
TTY0IGxhcHRvcCBiYXNlZCBvbg0KPj4+PiBOVklESUEgUlRYIFNwYXJrLiBJdHMgZmlybXdhcmUg
ZXhwb3NlcyB0aGUgc2FtZSBBQ1BJLVdNSSBhbmQgU01CSU9TDQo+Pj4+IGludGVyZmFjZXMgYXMg
RGVsbCdzIHg4NiBsYXB0b3BzLCBzbyBleGlzdGluZyBEZWxsIHBsYXRmb3JtIGRyaXZlcnMNCj4+
Pj4gYXBwbHkgdG8gaXQgYXMtaXMuIFRvZGF5LCB0aGV5IGxpdmUgdW5kZXIgZHJpdmVycy9wbGF0
Zm9ybS94ODYvIGFuZCBhcmUNCj4+Pj4gZ2F0ZWQgb24gWDg2X1BMQVRGT1JNX0RFVklDRVMsIHNv
IHRoZXkgY2FuJ3QgYmUgZW5hYmxlZCBvbiBBUk02NC4NCj4+Pg0KPj4+IFRoZXkgd29yayBhcyBp
cz/CoCBIb3cgaXMgdGhhdCBwb3NzaWJsZT/CoCBJcyBzb21ldGhpbmcgZW11bGF0aW5nIHRoZSBT
TUkNCj4+PiBhbmQgU01NIG1vZGU/DQo+PiBUaGVyZSBhcmUgdHdvIGJhY2tlbmRzOiBTTU0gYW5k
IFdNSS4gVGhlIFNNTSBiYWNrZW5kIGlzIHg4Ni1vbmx5IGFuZCBub3QNCj4+IHVzZWQgaGVyZS4g
VGhlIGZpcm13YXJlIG9uIHRoZSBEZWxsIFhQUyAxNiBDcmVhdG9yIEVkaXRpb24gaGFuZGxlcyB0
aGUNCj4+IFdNSSBjYWxscyB3aXRoIEZGLUEgbWVzc2FnZXMuIFRoaXMgbWFrZXMgdGhlIG5lY2Vz
c2FyeSBkcml2ZXJzLCBsaWtlDQo+PiBkZWxsLXdtaSwgd29yayBtb3N0bHkgYXMtaXMgKG1pbm9y
IHR3ZWFrcyBpbiBzdWJzZXF1ZW50IHBhdGNoZXMpLg0KPj4NCj4+IFRoYW5rcywNCj4+IEJyaWFu
DQo+IA0KPiBPSywgYnV0IHRoZSBkY2RiYXMgYW5kIHJidSBjb2RlIGlzIGJlaW5nIG1vdmVkIHRv
by7CoCBUaGF0IHNob3VsZG4ndCBzdGF5IA0KPiBpbiBkcml2ZXJzL3BsYXRmb3JtL3g4Nj8NCg0K
QWxsIG9mIHRoZSB4ODYtc3BlY2lmaWMgbWVjaGFuaXNtcyBzaG91bGQgYmUgZ2F0ZWQgYmVoaW5k
IENPTkZJR19YODYgKG9yIA0Kc2ltaWxhcikuIEkgbW92ZWQgZXZlcnl0aGluZyB0b2dldGhlciwg
c28gdGhlIERlbGwgcGxhdGZvcm0gZHJpdmVycyBzdGF5IA0KdG9nZXRoZXIuIElmIHRoZXJlJ3Mg
YSBwcmVmZXJlbmNlIHRvIG1haW50YWluIHR3byBzZXBhcmF0ZSBkaXJlY3RvcmllcyANCihvbmUg
Zm9yIGFyY2gtaW5kZXBlbmRlbnQgYW5kIG9uZSBmb3IgeDg2LXNwZWNpZmljKSwgSSBjYW4gZG8g
dGhhdCB0b28uIA0KSSdkIGxpa2UgdG8gaGVhciBvdGhlcidzIHRob3VnaHRzIG9uIHRoaXMgdG9v
Lg0KDQpUaGFua3MsDQpCcmlhbg0K
