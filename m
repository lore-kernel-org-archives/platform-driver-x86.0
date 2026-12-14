Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241037;
	b=qROwugU0L6yvc8MIL91Ih79KqE2MY/WkFY79W5G7IpbtIdd+On7yl7c6vhI7EQGlw7rV
	 V9IKt+1cHe1oXem0NSxKEDDwSWg0ehZ6mkNbk7F9fwWjIrmgIGf23YRNldvRN+gWEIBOD
	 tR/x9016LaoFYe0rpPZGrLw4ltlpMAqJFydUgq+QliG7jLb14R8k5d/Yo3nmQELLKCfUa
	 JVqOVUoKCHL4k4LuSqB1BOQbvdbST1Svva2Z8Kdz79TA4fPQWiDV85qhsdjJJ19SEeDH2
	 hBZsczm2TEo9U7BKLbnJT8omYcxMHRLoLEV/1cep40GIzeh2pXjcl4yb0d7HABHoscA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241037;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CAPZgZ2CqH6VD5wFKyMgBdUBDghlQ2sUGllFHhAKFWY=;
	b=vILcfOiQF+YMo7G4UC6XsiNg6994Mt3e/P11a8NMhRBUlU5QQ82tZMW27FKlrStJh8fo
	 XJRzYJuDb5sbon0IC+McA5yEOs3C+m4nFhr75XfFQvPnS8wkOdtELil4mGVtKRQI8tLYS
	 B2bXOJnpnHHZJu9bmG371RL5ZIvPPiS4X3eiQGEAVCYyOji6Mz5s0GxruYJAAmvviX+h4
	 WJW2HgjK7Jkk6TQzdzmBj18JhLSPOXtWDfMURZRNhndCh3oL4JO7ewymtt8pRjVXrRS6b
	 Ke1A6W02e5j9i/8ZGUf89TRFrQKs4LXN1MLktxFyUtmGlFtUUH2zBtxTecJbdrtLUMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=tbL+E6CK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.37
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012037.outbound.protection.outlook.com [52.101.66.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673D9606A31D;
	Mon, 14 Dec 2026 09:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=tbL+E6CK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mjB1bpPAipgRbOek+KwE/wnYUsMnf9noE7/LD5CXWyx3S52qt98gfxEUXIQX2TsLN98bnqu+gnca28iIV3n+/wMf81LEonqkop0VypJYvCL51a8FFKJDzuobTBv1byqvXU9R8b0seHlUTvZ7u7UBghe9QcZe3+bYrNl15Dko5mgF8vJ1I/gLu+MQDTkJeUBobdX+7tX4HLtL0m/Qqf/D9fflYMQQ+nIJTj78cKwnhV3kdKjJwsZKTqEKbiKwWuB+JMx+p6nmPkoFv7YCRw0ZsL/VV2USnm7waY/4IFrMRf/JC6TUh/op9SCHwOG6VNVHvI1YZfwnIL5rsaUJhQuZwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CAPZgZ2CqH6VD5wFKyMgBdUBDghlQ2sUGllFHhAKFWY=;
 b=VD5r8euh2AeGuxSf5imxvq8EjMS/18cUSSaPYCW59VldVWyKOo5hZ0wv6zg46/GDD45fl2+BBOJkRE2JTXd/duCIfhJMF1k0OrVduGXx9TJV4Wk3qj2lLe8l+IlMttjXVAAksQo85qizmplYDlKIDXYtjw2jaCAPbZryBC07kXbw67WSQCZoyTc+hannvh9ldorg8dTbfd1woYcYMJJOIg9Z/wRP5FzagsCLj8HeQjywbTBcpsvBJncOxSML6WuQnIWXGl8vipCTWU0vnN+NIMEvvEaPCjzmZ8HPd6Q02a9nDfyYOGZws4cAnjf/tOoLEpG0SGNRD3XPZncw/lSQvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CAPZgZ2CqH6VD5wFKyMgBdUBDghlQ2sUGllFHhAKFWY=;
 b=tbL+E6CKSrYRl0f/ObcFRZASidGtb+BweC8yhcO47qzQ/GlxhcowFLCbTip6qmDZQuaflTFVKktqIbHKEXefF84zy/DXIZ2S/EEqEjpA+X8EmdnJoO2xizrROB6ZjCdXVVJXD0jlzPP7gaIsEhXddI6JZ2Oggqz9bjQUuSEEdgScyQtxIKvSZYg49CJbdjxq/7hYKyj2ZQcmLxDRVJ0Vz+oGI7BANg5O30LCX9JiekMSeGYQYlgmIo2sIv95lForvnazERd0jLTXTqLw+gYSHmm4WgOrLUVm0nOrOnjyjFu5ZKgTntQyP4A4fOmj/zTfNZOP0vV5PBsaSU9T9ph66Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com (2603:10a6:803:57::26)
 by MRWPR04MB12355.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 09:37:12 +0000
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012]) by VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012%4]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 09:37:12 +0000
Message-ID: <b434a6b6-9384-44ab-8b22-d7e45413786e@criteo.com>
Date: Mon, 14 Dec 2026 10:37:10 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] platform/x86/amd/hsmp: Unify per-socket sysfs
 metrics
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
Cc: Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 Hans de Goede <hansg@kernel.org>, Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
 <3aee09df-b8e3-4c67-9095-1153219d306b@criteo.com>
 <84bf38b6-023d-4a62-851f-542691cb1eef@gmail.com>
 <7959c329-b677-af47-a2d7-3624c3dfc44f@linux.intel.com>
Content-Language: en-US
From: Erwan Velu <e.velu@criteo.com>
In-Reply-To: <7959c329-b677-af47-a2d7-3624c3dfc44f@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LN2PEPF00020242.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::536) To VI1PR04MB5310.eurprd04.prod.outlook.com
 (2603:10a6:803:57::26)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1PR04MB5310:EE_|MRWPR04MB12355:EE_
X-MS-PublicTrafficType: Email
client-request-id: d555d585-1835-4531-885f-18842195036b
request-id: 18c7b427-aee4-42ee-f8d0-08df59c5d4aa
X-MS-Office365-Filtering-Correlation-Id: 18c7b427-aee4-42ee-f8d0-08df59c5d4aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	V6ONtDLR3kjQ0Md1Jh/ht6DunzoiYhpcLWkiV+6b4zbUlDi2gnebSqL7VJQ+HaFH35XUT/59S5TCTyCGlLNbxNcI1bJNnGRZT5PZKEYhkxVXn9HWfrxLukLDZVWSQIaYfqBDyrpTFkdfUfnzTH/OZJ7CL12jfjx/Amryzl1Mp5L+UAcoFlWhwWP2ZWdY7yd/x5LjHp8IUU0nD8l059e3SIjwcgG9qDPY7k15L7xIpt7jtENL/v7JcdBY6MMUqLpUTRxQzp1PF4Fpy374aMX6qvUBr2cLvJCzp9GPvYDuBeUIqMPSVaFqmax4bGeJmMg9izYchqoY08xpnpgfVEI807ygk3Ve2yIebWS5j/+Ddg7yGHg/fDUmF24C46P5oHbZnLca7z0/TDGwVCXKqFw/Q1xqQs8z6/HeRA+MfhLSmCPQPCiPIJ+NPiLQtRugGB2ysnuEI/9mwOVFWAuj7zKhAY/ilIr3RtGiClhx1n4FyYm8UJXOwGyGVXiKap0qqvSDDbRwQAiomCk+e9UbdTT4IFMTkostjsAKTlcYQGb5BGo7eJwNF1bJoaDh5nGbgGOaol3FChwuclOnD9wC3uXUbGjNo2VUnPxBD0+Tt3r1Z1C8Mmed0Q5k4BSYoFa6a3azefdtbMc1HXEI8F0SQlTzZIeko90qlaV0b7RsAriCiyc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N2tHdlRzQzBpMkN2SndXdE9xdWFYQkR3NHZkdXNuM1pGbnBQcGhyT3hTYnVC?=
 =?utf-8?B?TzFiL0oxanV2c2RMZWVrc3ZIM0RpZEN4bmZVZG5QNUszcVdnR2xHV2krdDZQ?=
 =?utf-8?B?dVVhUGFNSnZrY1VxblgxeTJxYXh6K3RnSG5Va1JNVHc5NHRtSlFkSmgxalQ3?=
 =?utf-8?B?dEZZY2VjUG8vRzk5Tmp3akdBeC9aNU9rRVpab0hadmdNSFFIejN6bzhPYkE1?=
 =?utf-8?B?YTFqdkZia1pzenl5T1pNNHVTTFIraDlsUjFBNGhaREdqYjBVbHhHWFRQTGtH?=
 =?utf-8?B?SitNY1RGR1RvTUlLeFVLSEI1WFVqbG43N2VkOVpQcld6RFIrOTlVQkJwSkxI?=
 =?utf-8?B?MnplVUU3WUdjRU1hSkFtL1lFMXlMUmhJQmlJcXh4SXV3amJRS2cwczRTUWJW?=
 =?utf-8?B?SEI2dkhRYVJ5bVY0L0JFQWE0cXU1OGhrRjVjcTN3THhPMVZaT2YzOW02aGJm?=
 =?utf-8?B?VjZxWVozR1Q4YzdaZDJJc2lZcE1GS3ZVdHdBNk1uOUg2SXdzZlJDR2lVV09p?=
 =?utf-8?B?d3RiWXhDQ3krblYwbFFqeFFzM01CU1VCVjlJMm9QSjFGemNZbE9iS0V3ZnRr?=
 =?utf-8?B?VmtiSnVXSm1QMnNqVUp0TVJWUXF1N21GN1pvSnljeDhpWmY4RWFrRUhCdW42?=
 =?utf-8?B?VTUxZ3NpUi9Nd2pJRUYyNEljb2lUcE92Tjdjb3p3MTE3dmlrZVg2cHJ0c2lD?=
 =?utf-8?B?ZXJMbEFuajZxc2pIRFJ0ZHY0QU01ZTlSSlhkdFZVWTVvWExPV3Q4Y3MyQkdH?=
 =?utf-8?B?eVBFNzlUMkpsRmNtU1RHOHBSMkFsQnVkSXhzWUM5UHpNRDFOWEZibmNPZlRT?=
 =?utf-8?B?Z00xV2hRM2VIN0ZqY3luSEhjajdJOVEvUEg4Z0hIcHRlaFZTU2hMWFRuM1Nr?=
 =?utf-8?B?ZXNXOVRYK2RqZkZKS0pVemgyOGJ6RTZESUo5d2JHOEpDS0E3TlJZZnNWaVd4?=
 =?utf-8?B?QkJVSkxYejFoVkZBRmd4bDRFWk43eXRVWDk3RHVteEZHUmhmczhzdXk3ZEtH?=
 =?utf-8?B?azFOSFZHNFU0WUhDQVZKaHJjRUFhYWlpcExJU0EzSDdMV0xub1MxVkVCNCtZ?=
 =?utf-8?B?MGFORlcwdEpvZFJaQ200VHNWYjJhUWRTaEpON0lnajFVR3paOVRQSzQxVjhM?=
 =?utf-8?B?TUVqQSt1U1N6ZFpPeXdFSXVYYU5QUnM5WHVES1FWazlQaFZaSDVmcmthcjhL?=
 =?utf-8?B?eTd0RFZrbGZVWFRkNWNGNjRHekR3c2RFc2xhUzB5Z1cxelVzN2pKL0NqTzlq?=
 =?utf-8?B?a1JtazhJNnZRZ1l0SmFDRlY1MGxtVmp2UmQ2WFY5Nm9mS0NDN0c1SERKYVIx?=
 =?utf-8?B?dU9oTlVvQkhPZVRzZXlha2NVTDBIUHFJQ05OSzlSR01XZm1CZ1dsaks0Lzcr?=
 =?utf-8?B?RUs3R0NFVjE1QzJ0bzluZzJlY1ZrTzh1MlFVcFBybWVCWEpUbjhhRHVzWCtk?=
 =?utf-8?B?MTRhS045T0JaV0dHUnN4NGx5ay93eTZGMjVWdWdRRUFMMGlRZUhwTjk5dFly?=
 =?utf-8?B?WDkzMEpOQVZnc0FLc1BERXVCYzh0VGJmaU51NkhFeUlLUmxUSmhwaVJOMytk?=
 =?utf-8?B?aDJjN015NmtjK3Q1OGdWNWRURDVPRjNNNm5IQ2EyOEtIdEZ6SFdGQklIWUh4?=
 =?utf-8?B?M1ErVHZHMjR3RDFhb2tDeDdNY2dhMlYrcG9ZTHV0U2FQaGVrZ2lRbXZGdmFl?=
 =?utf-8?B?dEk3MDNSZmJ0cEtlYUN3WXpkUkxYQm1lWVZPTjk3aHF3a0FKMTlLMFp0eTRH?=
 =?utf-8?B?NmJVd094L1pRL1VTTStYY3pXcHFUdkhaUWZxUjlEVVhzRm1LM2xXVW9MS2Fa?=
 =?utf-8?B?cjBMSHo3ZGR6bGxoNnhGbldxRG1PUDFJWElqczNsY3dwZDNqelY5TjdrZVN0?=
 =?utf-8?B?cnhnbWxsMFVVcEZVQm5hWTFrV1A1SHozUnFMRHJ0VVlDbEs1YlZ6QW50UVB2?=
 =?utf-8?B?dDlENVhseVlDR3QzV3pCVXNJeEhaSVNpN09UdE4rNUZVdUtOM1lLK3BUcFk0?=
 =?utf-8?B?bG1tdUh3SDFFVi9sWWNpVWhET3dhUXFqQmMwVEdIR1VjY1RCUVlSQ00rNHpX?=
 =?utf-8?B?N29CRXg5YS91cDVubXk4MjVvYTlXY2F2TVdRZGRnbWwxNEEzcnYxRVhHYjRN?=
 =?utf-8?B?VW43Zi85UlJsUm1zaGxkWmpDOWNJVVFQWkpwam5uVFp0eUt4Q1AwSlMwS3JK?=
 =?utf-8?B?QmxsTGZXNDFPRjkwUUtsS3JSRWhHMmtIVnpjVWl5SnZDSEtlaWRWdTRzdmxW?=
 =?utf-8?B?QmgwUU9VYjhVQUhJVEo4ZlY2YjNKT2dGVXFHRWhUcG1ld25FR1BnSEVoWUFN?=
 =?utf-8?B?SmZuV0Z2aGJ0NlNFZmpCbUNjNnJHZHYxLy9zOW44anEwalhvRUxNUT09?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18c7b427-aee4-42ee-f8d0-08df59c5d4aa
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5310.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:37:12.2857
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V2D6YUv7VqNUu921GuRuW8KjyWtgHddiDsrXuWo+UYCIEc1fDpgQTDfLlObVVmWV8muER9TblveGLQzoY59lPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB12355


On 12/8/26 18:43, Ilpo Järvinen wrote:
> Extra challenge here is that there's overlapping work in the Suma's
> thread, which makes the process even slower...
>
> ...From maintainer's point of view, it would be the most optimal and
> smoothest if the submitters sending on similar things would end up
> agreeing to sending just a single series which contains no overlap of
> contributions, taking what's best in both series.
>
AMD will push a new version of its patchset including some of my 
proposals here.

So I'm retiring this one in favor of an incoming aggregated one.

Erwan,


