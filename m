Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796091227;
	b=qdne8ws4c7TH9L/fzQomryJO5Jbe6NkkxcBALG/8fv0InRGSoR2hGBc7wmmOzqn1Jbe7
	 uJNz0NUZ1MXITPubc2wHgCkiE4Lb9PZMyvo+xNiqhqs5O0YKZB1RVrWJPH9UPce+CKlfd
	 9bd5U9RbdVlcn1cwsNjCBuUWKVliaGHcBSU1+hRBXDgaTVsfCwvMBLGp3HBtQ6lPvmqAU
	 ib70+Y0tAC9IP4A0Wua4DS6luox2FiaKstaTsu3OPkeQJBjxwvRN3k2Mb2UI+y6xXvTjn
	 rZ20d+uYmNwDbtxr6fqkw1BI+/FmfKLPLjkAUjBG/IIGdElhPAa7+abUISVDPkyfcGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091227;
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
	bh=NZ8ba3JSK/124JFMdib2c36BKJUtbMG8IvGk8pB+U0o=;
	b=DIkuhkDQlozr61SuxS8Y5KobDk0QpWxd9pd0yi6reiHokfZBMOQvJ/klxoIOu/ujJDXS
	 oy29BlkORnArnYLp0V2KtcPdfU+pGuXhQQh/HZ1+5Off8Cr+pcpukqAbh4ud7Eqw4dRxO
	 FAeyrlqiaQUoKl72u5MoXoB2A5DncSyTqMvqXQdo0ECzKPmLYGeWy60TD/h2h5sit7sG2
	 5inoZK3iS4uf6Pn+oZ81vhXE5MCjKnPTC3CRVSu/9l19m7OSXmIUXSB6cCRTtqpRaBfel
	 DGVDnVwq1jNbxTaYABK6X0QuAPXHkRI7zEwgoY31sBoYcvRt4wSp300Dgm8nhNZ4kxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PbODlPDJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.22
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011022.outbound.protection.outlook.com [52.101.52.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217CE606A31A;
	Tue,  1 Dec 2026 02:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PbODlPDJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mzzKkAgAcoqVF6HbzHD973CUMZaacjY8r+KgJ5plOHnygcRRo/mj42GRtYoHr78dTE88yDXmnyt4gyNtnJ1fXVc4CAxHspAuA/2cpl4aI2HAuRm81WHJHmdeQREY4HxS5C857RP3ahge/e+rkaUNaDxBSF35XD8+e5FPgsqZE2XKNdqARWoXEzNR/DmtjiXJKa5DQqgq0/lNKMKz9pY8oRwpTRNRjMbftsoV/gqXqv3XUjQ7QK1zKvyeQO5/bAHkyi1HjkEkKRydoO/2aDS/cvLRjTdGJrlC2XQ5XbQ3g9/OaH5FCq0ekeZY6v6PDjj88L0HZ3A7ummHn4/qHXU7Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NZ8ba3JSK/124JFMdib2c36BKJUtbMG8IvGk8pB+U0o=;
 b=j1p/cchdPnAwoGB8NhXYdSIiG7jJF0t6olhb+wxbXq/HrGz0bcN5CwkeRffoZ7t0xPY8zEG8MbXUgkrGPcpuaiSS9WKRftSMVTWSugLISY2P+NQzEU3OpzURpNHigq7zlJKDcetMzIEs1f0nR77SDgqxoJzDGXoVTioAesDVTm4zXEF5vV4sFJYN38FPUQg5BNoe6ERmRJH5noHSthxQnDfi4cZnLqSE0Emj7lgDXihY39vw1/IlPl9T5bnUEebfW8RTXmXE/O8Gq7jNsMTM4AVNvMwbQTioBaFlGxYxrgmaVB+FOYI1tRVpCkSQk1PsYMFRPyPZicHT+LcafBaAfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NZ8ba3JSK/124JFMdib2c36BKJUtbMG8IvGk8pB+U0o=;
 b=PbODlPDJBcC9w1qsz/Jd0R1nBUNCiYhEKxWMmEUDCGyx+6WfYFjjp2sy1szgT1LPKzjIZDx2dNiVi+WwOfZ0s5c4XLRavZYGKoHhaO85G57WsmbWiiZbh2rtk3L7xCH+dmlM2wICBS5e3Fw7fXplRJB9Vska1pvRMA0Ie9X4jtmw7+1u+a/HBA84PuZNlWWJvfrLYaYuHPsdauBQ/aMcQ1NxQaLHhyy+7YKTqG4VAmH0N+9bYR33Ie7M5xz7DSPF3rBBuRfHVuRpf7NryEDZkTnTBfKcOvOB2vRFfeBMs+5alybBZyWzqnBhRwEyIvcAeDAJcm5BYFS7z6s4CcAJ0A==
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by DS7PR12MB6007.namprd12.prod.outlook.com (2603:10b6:8:7e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 02:13:38 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0662.004; Tue, 1 Dec 2026
 02:13:38 +0000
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
 AQHdeUxcJjeWavWmSUeVzbExQlxH3Lc4i6SAgAPKggCAAPelgIAAB+2AgAAuFYCAADcXAIAJxamA
Date: Tue, 1 Dec 2026 02:13:38 +0000
Message-ID: <01c1d888-327e-4b6d-99d3-d8d9d3a5cc18@nvidia.com>
References: <20261121000556.173028-1-bmak@nvidia.com>
 <20261121000556.173028-7-bmak@nvidia.com>
 <f3dc7e25-9c22-4b1d-9555-e83db82d05a1@gmx.de>
 <792a7fdd-b2a0-4a2d-88b3-7aecf1af3d7c@nvidia.com>
 <12ff3c7e-0425-42ea-9994-69f9d56a4591@gmx.de>
 <a851c757-3110-4ecc-b920-a98736b190b5@gmx.de>
 <f95b8efb-1719-4b39-9c23-5313903d1d4e@nvidia.com>
 <a6458b0a-125b-4df7-b41e-a4975fe8905c@gmx.de>
In-Reply-To: <a6458b0a-125b-4df7-b41e-a4975fe8905c@gmx.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5786:EE_|DS7PR12MB6007:EE_
x-ms-office365-filtering-correlation-id: e832829a-532e-472b-d5e7-08df4f50b617
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|261026140227099003|261022105027099003|261022075727099003|10067099003|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261026121527099003|3023799007|38070700021|22082099003|18002099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 rFOnanXn5ymFRyiu0DFlb5RUtxp6Hux4dHY7AD4U2emWrcpcG2wQIgRvKjfv4To5wad67I+QyPyde6L235Y0k8GFCv4PpT0O3lOleq8Q9ISLy+Ki7CFMTMESxlgt3xhHHNm4QEv6BOWR5A2ia4yW6RrZ6dvvumof1hHAfLhYNBEyPDWiqfAZxvIKohF86/U25ZmHislIX/Zp+pXHWZBjBzVhEYfnmVBd5AjhNRfmIAZCHeuK2fI1TAm8moNqdjPhBgHj491UwE4Zqf6onNpdMQF/zQoeanZ9+L1EAAF0KTeR2fjfkYoer+5/8iRNBWJInJkwIBF+TPBv1cYmgPm0/eZbFMudpsgqnSmqwfB18zmufrL319IErEQozFivniRBNsCRgmZvxEQACh9tvEaqyxMfcn25ebimRN9wbrHrrGmpScGg1QoafXi+/9HLAlygMqx688Gxbma9m1BpyT69gWE7zOTo9ndRdrLZponQOq6Ib2VIfZFkpA6lW45o89UVqX8ClTgSOc8sYhUoNx5042IbwTPanYCmLSbA8QvBhTqyoDCqaKoAWx7H0cP1vdla1JEfiew6ygumME+waF4EhTcuTrry7VGRoqNp13ZO8C6t/DRHGa1/xPred1Nmw1cGSd8AqkkXY2yac6l0+0CWZ7kdQsx96GLnnxYDaDfDKYPamP+LctxDqltPQUReuzMHuBvwKIfN2l9aLwZszKw3ELRCdsBXfh9A6eYJ5aiInqc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(261026140227099003)(261022105027099003)(261022075727099003)(10067099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(3023799007)(38070700021)(22082099003)(18002099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eVdLYVlDODZ2akt4Y21zekJJN0hJUHk3dFdpZVp4WFR4dGJGWGFwcTN2R1ZH?=
 =?utf-8?B?VHNCbHZ1bTRoc1pyNWc0OElRRi9STTJrcG9adFg2VmFDK3FLTmhNblhobUd6?=
 =?utf-8?B?SytEaGxpVEJWaDlBdnNWUUlXRkRWMnpSbldobmZZZWcwdG1VV0ZDa1pEaFRD?=
 =?utf-8?B?eGtydzdvbVNHQkdMdHNlNERvZ2dNRjVhWkVnTjBLb1JmdDJhRk9YdWlENTYz?=
 =?utf-8?B?TCtwMTEyQlNvTWt2eFdNTnY2VmcwY3pMRHhLRFQzS3BNNDJXb2s3RnN2R2JY?=
 =?utf-8?B?MWJjWWswaTVONURMU1gvTUtIdDJseVFtMzJ3dTlkWGNtSlJTUGs1R3dHUll6?=
 =?utf-8?B?dHduY1Z1OHZ3VHVkK255SnRMNWprWlNVc2VCQWNvc0JmTnhIT25FdGdiY3dR?=
 =?utf-8?B?dUlpdGVyTFZ3YWoxcllabFM2QXVScEVxVG1TU2hCYkJPTkhTVnh1LzRzQjRv?=
 =?utf-8?B?ZndYTkR3cmoxU0ZBKzFIQ2wrMzF5Ump6ZUFJT3BqRlM4WnNVMkdocE9zcHRP?=
 =?utf-8?B?Yk8yRndmUlk5WnQxZmIzTytCTk51VlY5VFljeEFURHcvQ2ZiVCs0WW9QeWdn?=
 =?utf-8?B?ZUxwcDdTKzI4SUQ0YWUxSXIvRWFHR1VlRTNneUw1dzFDZ3dObnVrL3BLbEtx?=
 =?utf-8?B?dzcrQlFUcUh5VEVKUHhaSnNsUFRWRDB4bldFSWg0N0gxRXc3T3E0dHVQMnhk?=
 =?utf-8?B?YzIxNFNzbURjYWprSDlmTFFnbGMyWXVEaGNCUkFQeVpXaTUrK1NrSEo0VzZS?=
 =?utf-8?B?anJBU29yNW85R2pCOVVNMnRjRVhOZkZ1YTFOb3Rqb2ZiNzNUNU4yVmE4TkVv?=
 =?utf-8?B?YlRFZjNYSlgvSEZyd0ZMbndoYStCVWxZcGxEbSttQ21ndXcwTWNjb2Z5ZnpF?=
 =?utf-8?B?cERtMDl5QzNuUW52YWFEWEJnVlNPK0txSU9VWENyQW0ycmZTRUhaUFBJYzZY?=
 =?utf-8?B?Y2V1bEhBMlJDSkVieWo0QTU2MmZiOUJMWW8wL0dnbUpncjRKWnY1RFR2U3Vz?=
 =?utf-8?B?TnhNY1NNNU5uTXllYjBoZm5jUWVVSjJtZHh3TW9EcWdvbllPQ09ldVdFKzlL?=
 =?utf-8?B?cVYwQU9BWkJCWWZkT0R6M0tRdGoxME00RlZmWHRBd2JqaENQTGJ1VmlDRm9L?=
 =?utf-8?B?dXRNQ05kRDJ4QzVLMHJERkllRU9CRndRQmxsOU9HNGFWS0NMZlh5WlQ0UjRZ?=
 =?utf-8?B?bDFrQ0lSUnh2bUgvcE4zZWlldlNJcDJKUmVxeEs1c0JNRnFndUR5dlBxZ3A1?=
 =?utf-8?B?Sy8yNWJEU29PcVFiOHkvUkUvaVJtVEpCS1hmWCtJaEJpN0J6M2NhY21QMjZu?=
 =?utf-8?B?QkpsVVd4dmtwak9DSitXV3dlVDgvVmI1UDM5NHhmSEVwMkttZGFxR3U4bElJ?=
 =?utf-8?B?ZGhDSjJLUzNQRjQwdWJGbDJEcUZKd0xjMVVWRkhKa2dvdyt2OTl1M1FqLzRm?=
 =?utf-8?B?bm54b0IzNVJkOXh3M252b0NBR3AvdzE1YWt1cmxueWxJUm5kdW1RVjFiTUpK?=
 =?utf-8?B?S1J1U2s3SG9meUM2c0UxNGtZQ0dwOEVJc0l2T0diRFZMekFZMzF4SnVES1RG?=
 =?utf-8?B?TVZMcnN2NUFGREtzZ0RlTG9YZ3loYTViMVBQVHloSjdhcG9CdHJ6VjVNc3kz?=
 =?utf-8?B?bFpUNzlSUEdtcmdoT2V4bVVDZGhjVGJSTytqeXBrVnczbjdDWEt0RHVlMnlV?=
 =?utf-8?B?NkpzVXg3a1FWN051cHFUYnMxcGplOXJGcUk5cTh3VWdmaUljWXRUQWNqQVR5?=
 =?utf-8?B?YzdISWJWbS9EcFlCYzdhdlBiR0MwNCswSXN2VTlPQVcrNFozTVpCblNXQW9Z?=
 =?utf-8?B?UWpRayt1elZWVEhBK1o3ZW1kdkU2VGZiem40WlNyVXpueTVzTWg1T1JEbmMz?=
 =?utf-8?B?NTVSWG5CYW9QbzFpMHJhckYwNUpjUnVmcDlPejBqakdYb080ZERaT1ZEcTBB?=
 =?utf-8?B?bzhTckthZStXWlZTN0ZpT2RlcCt0MDdTck5DdlJUdmdESXFobWJ6VzgzWFda?=
 =?utf-8?B?T0tWcEFhUUNGdHNXOVl4bWppN3lNRkpQMmh2M3lPS3VlQVN3ejZwNC9TVDUx?=
 =?utf-8?B?elVQcVJKMzUxYjIxMkdJQi9WT1lvanNpdWQ5clBQcVg2UjI2bmFLbkNxdXVE?=
 =?utf-8?B?dHJhcjhIVDFIdHpCZjFXYUZjdWVnTUY3NExUaUw4ZWdDeHpLMG5icWY4QjVr?=
 =?utf-8?B?Rm1zbGpmTlhxL1RlREY4WDVCQXdNTlJFd1FUZ3FQZUtWSzgzWGN3aWttV2Jn?=
 =?utf-8?B?eGdMcStzU1JyYXpkbDduYWk1UHNuellwWlV1SERsaG84aUFoNUg3Vzc2eVQw?=
 =?utf-8?Q?1PSHXRiGzPKKzOoNn6?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DAE0DA65EB3DA44B98CD606AE11700BC@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e832829a-532e-472b-d5e7-08df4f50b617
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:13:38.0250
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 00eISeDCyKMEYl281s5CWNZapQpDQCgepy5DxpSu80+6nVSYu3yFkwdsdXFRljCq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6007

T24gMTEvMjQvMjYgMTI6NTksIEFybWluIFdvbGYgd3JvdGU6DQo+IGkgdG9vayBhIGNsb3NlciBs
b29rIGF0IHRoZSBBU0wgY29kZSBpbnNpZGUgdGhlIFdNQkEgQUNQSSBjb250cm9sIG1ldGhvZCAN
Cj4gKHJlc3BvbnNpYmxlIGZvciBoYW5kbGluZw0KPiBTTUJJT1MgY2FsbHMpLCBhbmQgaSBub3Rp
Y2VkIHRoYXQgdGhlIEFDUEkgbWV0aG9kIHdpbGwgcmV0dXJuIHRoZSBvdXRwdXQgDQo+IGJ1ZmZl
ciB1bm1vZGlmaWVkIGlmIHRoZQ0KPiBGRkEgY2FsbCBmYWlscy4NCj4gDQo+IEN1cnJlbnRseSBk
ZWxsX2ZpbGxfcmVxdWVzdCgpIHdpbGwgaW5pdGlhbGl6ZSBhbGwgb3V0cHV0IGRhdGEgd2l0aCB6
ZXJvIA0KPiBiZWZvcmUgcGVyZm9ybWluZyBhIFNNQklPUw0KPiBjYWxsLCBzbyBhIGZhaWxlZCBj
YWxsIHdpbGwgbG9vayBsaWtlIGEgc3VjY2Vzc2Z1bCBvbmUgYmVjYXVzZSBvdXRwdXRbMF0gDQo+
IHdpbGwgc3RpbGwgcmVhZCB6ZXJvDQo+IChha2EgInN1Y2Nlc3MiKS4gTWF5YmUgYSBzb2x1dGlv
biB3b3VsZCBiZSB0byBpbml0aWFsaXplIHRoZSBvdXRwdXQgZGF0YSANCj4gd2l0aCAweEZGRkZG
RkZGIHNvDQo+IGRlbGxfc21iaW9zX2Vycm9yKCkgd2lsbCBkZXRlY3QgaXQgYXMgYW4gZXJyb3Iu
DQoNCkluIGxpZ2h0IG9mIHlvdXIgZmluZGluZ3MgYmVsb3csIHRoaXMgd291bGRuJ3QgbWFrZSBh
IGRpZmZlcmVuY2UuDQoNCj4gSSBhbHNvIG5vdGljZWQgdGhhdCB0aGUgV01JIG1ldGhvZCB3aWxs
IHJldHVybiBub3QgZW5vdWdoIGRhdGEsIHNvIGkgDQo+IHRoaW5rIGFsbCBXTUkgU01CSU9TIGNh
bGxzDQo+IHdpbGwgZmFpbCBzdGFydGluZyB3aXRoIGtlcm5lbCA3LjIgYmVjYXVzZSB0aGVuIHRo
ZSBXTUkgY29yZSB3aWxsIGVtcGxveSANCj4gc3RyaWN0ZXIgc2l6ZSBjaGVja3MNCj4gZm9yIHRo
ZSBvdXRwdXQgZGF0YS4gQ2FuIHlvdSBjaGVjayBpZiB0aGlzIGlzIGluZGVlZCB0aGUgY2FzZT8N
Cj4gDQo+IFRoYW5rcywNCj4gQXJtaW4gV29sZg0KSSByZW1vdmVkIHRoZSBkZWxsLWxhcHRvcCBh
bmQgZGVsbC1wYyBxdWlya3MgYW5kIHRyaWVkIGl0IG9uIGEgNy4zIA0Ka2VybmVsLiBJIHNhdyB0
aGF0IGRlbGwtcGMgZmFpbHMgdG8gcHJvYmUgd2l0aCAtRU5PREFUQSwgZHVlIHRvIHRoZSANCnN0
cmljdGVyIGNoZWNrcyB5b3UgcG9pbnRlZCBvdXQuIEhvd2V2ZXIsIHdpdGggZGVsbC1sYXB0b3As
IHRoZSBkcml2ZXIgDQpzdGlsbCBsb2FkcywgYnV0IHJlYWRpbmcvd3JpdGluZyB0aGluZ3MsIGxp
a2UgdGhlIG11dGUgYW5kIG1pYy1tdXRlIA0KTEVEcywgcmV0dXJucyAtRU5PREFUQS4NCg0KR2l2
ZW4gdGhpcyBpbmZvcm1hdGlvbiwgd2hpY2ggb3B0aW9uIGRvIHlvdSB0aGluayB3b3VsZCBiZSBi
ZXN0Pw0KDQoxKSBLZWVwIHRoZSBkZWxsLWxhcHRvcCBhbmQgZGVsbC1wYyBxdWlyayBhcy1pcywg
c28gdGhhdCB0aGUgZHJpdmVycyANCmJvdGggZ3JhY2VmdWxseSByZXR1cm4gLUVOT0RFViBhbmQg
ZG8gbm90IGxvZyBmYWlsdXJlcy4NCg0KMikgRHJvcCB0aGUgcXVpcmssIGFuZDoNCiAgIGEpIG1v
ZGlmeSBkZWxsLXBjIHRvIGNoZWNrIGZvciB0aGUgLUVOT0RBVEEgY29uZGl0aW9uIGFmdGVyIHdo
aWNoZXZlcg0KICAgICAgY2FsbCBpdCBmYWlscyBvbiBhbmQgdHVybiB0aGF0IHRvIC1FTk9ERVYs
DQogICBiKSBtb2RpZnkgZGVsbC1sYXB0b3AgdG8gc2VuZCBzb21lIGR1bW15IHJlcXVlc3Qgb24g
cHJvYmUsIHN1Y2ggYXMgYQ0KICAgICAga2V5Ym9hcmQgYmFja2xpZ2h0IGluZm8gcmVxdWVzdCwg
YW5kIHJldHVybiAtRU5PREVWIGlmIHdlIGdldA0KICAgICAgLUVOT0RBVEEuDQoNCk9yLCB3b3Vs
ZCB5b3Ugc3VnZ2VzdCBhIGRpZmZlcmVudCBhcHByb2FjaD8NCg0KVGhhbmtzLA0KQnJpYW4NCg==
