Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229876;
	b=c2iCrRADEWYLvyQbP+Bb/CibtD3izay6Wml54K5OhK3HQFqoNypp1S0syucEBtNzzIht
	 4bMNp9y+QejWMpeyzENTkXx74vZX18qvMyy5uQ3lEzy6/YTMYBuyh0xwniRcDaQ7qp7/o
	 93WBOscPTiMfxn3p1u1rpI4X/uS2GyCOdrCkBYtiSJQrhTp+VVpejwVwcCrbtlsttQWao
	 HSB8WGCBEb/D5wYKSvV4blCRqulQnvN6Hc+BOzb4Dy2kvx0l+5AaNJib7MImXDEg/HE7U
	 Y0hb5PnwlYggxB1qNb/Teoip0ulSaA0UUmu4obpsr2nUae8Y8RiF8jCnnS+frwbxG2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=25wzeMHqwnG8lKsEW3W5Gx5oj4tu/7wX+090F6Nr5H4=;
	b=Wic34n48VLJQdyaPdSOT62ws3jwlG6JIyudfDKKLl3QCI5U1JlgtYOTvW96OcjyLxEsk
	 5QCZ1cJgADRMLQpGCgo8M+xwofgs3dgAMzgFdSb50Q4cr3W6elcjRb1fpxZwwg2GxYvpn
	 pP9h77OjvCYQSgX3Wz3mQBKoBe2I35M1BjLiowbC0Z10ejd3lP/c1opcBjh52RZVhiqp5
	 z2FoDRsjUfSLHpl9yX2M7qlgJ3O6Fcg0oZ1Tm5SJ+/ASqWh/dXaJukkWuM9jtGWWrSThW
	 PABSdteSRwskBn6suS4FoIAAXfm7+VdsFV/ztPnh0Wz4Yu8gPwIcJjpgfuIWomu0egw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NcSRxkjl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.36
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012036.outbound.protection.outlook.com [40.93.195.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3E5606A31D;
	Mon, 14 Dec 2026 06:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NcSRxkjl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JBl/p7fxeyinRR5vpuEWior/lHWj73z2KN3SDsXifJ/kRNkKj6n6+BFT53Colr45/JcvDf/B9+Nd/iWyLPkNUTdZNJq39rALGqI45gzNSo04hnlgNKihMuXNkMdJhr+RCto4Z0NfFgzZ3JPf/p1QzJn9LMsJbhd0KAx/uU+yUYwIPZKCU/05LGGEsnnPsW1+4ljZv2EAckRuNMRu1u0bjS2iukIqjB4TZy+kgaTfNg0ujGH0fR38kvNNCXR+eZ8UK5vtiS817yj9PvAIddRDgmba1oSBCsZ30RTIvrFCNh6TlXOqgNme6fP4Er5HyOT1Eg8ULo9mM+1DHWvy/SaX3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=25wzeMHqwnG8lKsEW3W5Gx5oj4tu/7wX+090F6Nr5H4=;
 b=zGqneDf75vhk23vRbEyAvvvbVw8YfHKbithveZlTWRC15T5IfzLAozRVHfkVEoOv6P1bW5BoS4ZSqW+vkC3quiEXYbJnykohlP2Hb6ER6jzsQ0Q5fZureyuA7TAdg3qRcUqPm6eZ8Sa48PCA/oAZclPS377vVAgNPLYujG1ik9Hm5ritUc7NaF1ZLynqPZJo42J6raVNX9MIEU+8u+ov2Ez9zh9Z38z4xgLUnbywODzZ8+h3+C72sLIgZuJC3VBnx4ueV+iaE9/o2QH0y/r9ReGk+Z2JNvg1DIyhnqG37N0grEoh/Afc0AMed8wcjQeRtE5v0Xobhw28Gj2iShdCWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=25wzeMHqwnG8lKsEW3W5Gx5oj4tu/7wX+090F6Nr5H4=;
 b=NcSRxkjlBdlq8SvND38NaYJTaX/7j0cMMzZFymijLNIUrWNG3nuSnPxHuLItQwp/45Kuy4n1LaXtGs7mGqIv0IdIbJMk4QxawqwfT9S48UzCYsFhf2SVKtccz3P0Y+IJwdPFOMTYItAjmkUV02uG2cPJKVl70ATaF68fDRyassE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 (2603:10b6:510:40f::24) by MW4PR12MB6732.namprd12.prod.outlook.com
 (2603:10b6:303:1ea::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 06:31:12 +0000
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235]) by PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235%4]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 06:31:12 +0000
Message-ID: <0c9817f4-d53b-456c-b455-5d111722896f@amd.com>
Date: Mon, 14 Dec 2026 12:01:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox
 status via smu_response
To: "M K, Muralidhara" <muralimk@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Muralidhara M K <muralidhara.mk@amd.com>, ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>
References: <20261201161129.767731-1-muralidhara.mk@amd.com>
 <20261201161129.767731-3-muralidhara.mk@amd.com>
 <5fb9bfb4-a36a-4403-9d1d-7687891ed2ce@amd.com>
 <71826be2-bb35-4567-9b4c-0684729e6481@amd.com>
 <ef8d6266-0eb7-4cc4-955e-db09e6c5d9b8@amd.com>
 <946b85d0-d28f-44f4-accf-b2b8f5e5da9a@amd.com>
 <4b129369-14c1-40aa-9687-9440015b899f@amd.com>
 <c7d6f57c-87ed-4768-b996-164b4c7da066@amd.com>
Content-Language: en-US
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
In-Reply-To: <c7d6f57c-87ed-4768-b996-164b4c7da066@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0093.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d4::19) To PH8PR12MB999319.namprd12.prod.outlook.com
 (2603:10b6:510:40f::24)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR12MB999319:EE_|MW4PR12MB6732:EE_
X-MS-Office365-Filtering-Correlation-Id: d1e3fcfd-5253-4f0c-928c-08df59abd8b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|5023799004|11063799006|4143699003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PbXWkMzCZi00975GQlqR8dFSYUBddQwVvEud0rhLK5PZzb3bu1Ct/fGG3dIJgKc63f06ghWegNFHZch6BKWmmpiBsG+H8FazH4rS173t9PZvm8/PAvtk1DZ9J4+2NW4LXwFWQAwJnMevh7ddbofWJ/iO10WCmW4JdyXKCJgBdgzDIw27THpd4JIjiNZTUjvewOYrc1v59f7JPkvzhmS7Uvh4RE3OhaA8vOw9YO3uOPSy61P69XUjVc+B7cOmUuCO9VTNQdvi2Ym/RXII/YbzvFNmTDDo/bTvkriFGTlCCDDx6o3Ykp8dprebXY08WyhgfVGfWQvpBFWm9D0NpTeH4CLGXGjwTv7EyorYvsj8y4yXWWq1yOca3n45wjZd4A9fXZ2Ws3LG5nkWcfTrTWOU8zaWDsSSrURiEHOBIHQiQTT/tdg+WRzVuo9ivxrA72d8gC9Ph7C3KN73wGh2M2GR73X1MGDYCYXqUvO6wt36EJQ9AdRzOKjRoVrnpMKnY9na+YvZ3V5nNuwKxvpvTekdh0fBbebCbOlJ3jyOzYZ3JI39zItGjHYuVkJNm661Kv1Uw0xTG/scN6LCR3u2zuFphe4Rcd1DnkOJ7fXoT8TMKkkgqRUCscMRQEGpv2IiRkEOiysNWdWXQJrPaPYn8BG1MiA1V9iJEHZW2LrKKbj3jXU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB999319.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WTBkYkxnd2dnd05QdUNsRWV2aXFDVlJGQlZDS0didzhicmxBZDVaeTR3TW1w?=
 =?utf-8?B?TU1pdU1LUDZHS04rRllId3RCbGRnWXhIZmRyWFE5RE44NWVCSmU4RFhyRCtQ?=
 =?utf-8?B?N0ozTVV5ODRXZjJFMFloNUZ3R2wwam1zTnVwVmErMTUwQnpwSDdSUm9OVnV1?=
 =?utf-8?B?cUw0OENTczIrT292aWhpS1pDOGQwdWRVRGRiYmYzTGpuNVRnemV0TTF2Y1c5?=
 =?utf-8?B?U29wckkzZlNCVDNzMFIrbXI5Z2lNOEVZUWJTRndaMXN3Sk9zS1VjZFRKRksx?=
 =?utf-8?B?RzBBUFVoaTRUYUpYaGJjdFQrMldOL1VJb0FaVW5rS2dDODhUSjI4N1J4MHM5?=
 =?utf-8?B?RXlWYlZtZG1tWHN3bXVNSjJmMkpkajVNTEdRRVYzWDVzaVYxMFYycHduYTVu?=
 =?utf-8?B?NlFnbmZZUnNXRnVyZk9ZYWovOThVOEg0R2NnT2JTckpLTnBSWHdza3RpdnI4?=
 =?utf-8?B?T0lxWEREWUs2ay91ZzEzcjRNNkx6WGJzMm1rVCtiMXRUOTdnRkFmS3d1S0d5?=
 =?utf-8?B?VDRXL1NVNnZxazF3Y0lISy9hbTR4UG1XSnVHUUFmdVZybFZGd1h2UUhKUmll?=
 =?utf-8?B?OEp6L1lKdHZDeWtGckVhOHFoQnVHRzJhYWdxcyt0Z0Z5cXkyRXVPOE9qbng3?=
 =?utf-8?B?V0c1UVB5Q2NjdmozTVlZUHNlZ21NbnBwckNackoyTlY4V2w2SmNOTUFPV0Rm?=
 =?utf-8?B?dWs4clN5eG5jcmJzSDJnSGlqNGpENloxbTQ4MFA2ZHRZTlpZZUFMejlCYUUv?=
 =?utf-8?B?V2kxYkdaOVBTOUc3VTRXQUJzcVNGOWFwdHZJN21FM3ZTUkJCY1IzYTBsSG1p?=
 =?utf-8?B?V1ltcU9NcWpXMzNFUFdJeGFNT3BJNTFRNFlpSktrK0E4dFFaK0p5U2tWVzJq?=
 =?utf-8?B?VE1ucTBnbW9vejdray9hMGVNdTkvSHRicXlJNFBUbG40K2FFTi9tYUZFRTFv?=
 =?utf-8?B?MFY4bEY5SzVqZXBES2loZEY2YlJyN3lTUWoySjkvdGxXNzFKTGc2KzA4ZFFs?=
 =?utf-8?B?eWFjVllSSmxOWUgybkZuOUZ4MDVIZEhnOWdHZmduVG1oU3JvOVFRcjBoRVRR?=
 =?utf-8?B?Y0xsRGswQmxkUENROWFLZ3g4ZzJDVnFEdWpBU0xJRUp3TEg1azU2azI2c21v?=
 =?utf-8?B?bUd5WmhKdURhdmwxaFU1WG1OMzBrRkJvcnk2RWk3ZVRHNUR5bTJFZnRYQ0Vy?=
 =?utf-8?B?eUlFRjlWdWhrL2wxMjFRWUxJWEpYRU8xMXF3TWNtKzRLck9tTEJxOE1DWncz?=
 =?utf-8?B?eU4zS2h0bEdDZXdOVU95UWJ4ZUVxdjZEbGtaWGFIK2hkblpkTFJKZDNIcHIz?=
 =?utf-8?B?VjEvQTl5a2RXNkpWbWdrbkN4UnJXaUxvV1RtWFIra1Vhc1NBZ3E2SGlTZTVC?=
 =?utf-8?B?YUh2VS9YZk9qWC80OXpwaTJvOGU0SXBEenBVeHIzYlJ3Zk9GZysvTHl6NlNo?=
 =?utf-8?B?TndLaVVTcGYvaml2OWJqY2VZcVY1NFVBVmRDaFB5OE5TdFR5QkFjOGpvRTlo?=
 =?utf-8?B?c3BmazF0aDdZQ0xzR1ZUdkowYXpiNGk4QUJNaldIODRMQjV3bzBvRUFqTzlh?=
 =?utf-8?B?cFJRUGdZWDl0dWk0T2Q4LzdYSU1TbGU5cW1pcGRyUUtTTUVuYWlYQ0NxVWhv?=
 =?utf-8?B?MXloV0ZWcWRRYnd3SWk1OEJHTm5pZ20vOTNBV09QN2xNLzdqT1lod3ZwRnRE?=
 =?utf-8?B?MEVIL01rTXFabDlCNEVWcWRwdFpOT1RES3YvSmdoMkNzOVQ0ME52ZGYyNHFG?=
 =?utf-8?B?aFdjYVllV1A2WGxaRDhOdHZxTzNYUWVsenkzdU9CS2VsUCtEM2ZsMnNTRzdM?=
 =?utf-8?B?STN6L0EwSi9UUFRBNW1oU2I5RS91UStEc01XQXBTWmlUdjhHeEdHRzdsQThs?=
 =?utf-8?B?bEJKRWNaV3lRQ3g1b2U5UXkyb05LQlpNT1JuZk5QYWRtQXdzRzJyei9oSEdY?=
 =?utf-8?B?U0s3TFcySDlIU3lPVGJXaWdob2lIQVVPcytoNjQzQXc2elFHaFpJcnZYN25o?=
 =?utf-8?B?WjVPMnIrTytJcTJNajV1Z2VlR0N1aDJtQUFJZit4bGZBNnBQSEl1YjlzTHc1?=
 =?utf-8?B?QXJ4Z2Y1aUhzSFB4azNxeTRlRThlRnhDMnhhRXNEKzEvM05ETDNnMk4zSGFy?=
 =?utf-8?B?cEFLSGNiQ3kxb2ZDRDNLNDJtYXhTUzdFUitha0FBd2JjeFk0MHJkMDJBOWNW?=
 =?utf-8?B?dEhHSGNXejBiUXgrb2krYTZpdk5jWW14RnZiRTlxZUV0Qy9QWGtQQWppUjg2?=
 =?utf-8?B?bmhyS3BhNHZvZ1RlUWdwbnpIVFV6YVk2V2tiSjVJRUJna2hZcXZYSDhhNTJv?=
 =?utf-8?Q?1xfyPzLvkccMBvGzFo?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1e3fcfd-5253-4f0c-928c-08df59abd8b0
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB999319.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:31:12.2698
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p3AXw0oJECN0Ge6Hzs1dNjD6zYPBDzQGntr461nWzVHJJz6itoxRuQiH8tLoXNoGWHFt12KOy8sZsf+6SOFnbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6732

Hi Mario, Murali,

On 14-12-2026 11:48, M K, Muralidhara wrote:
> 
> 
> On 12/10/2026 9:13 PM, Mario Limonciello wrote:
>> + Shyam
>>
>>>> You are adding a new u16 member.  How can you possibly have the same size struct?  Is it because it wasn't __packed and the compiler thus had left space for it to be u32 anyway (IE you got lucky)?
>>>>
>>> struct hsmp_message uses #pragma pack(4) — not __packed (1-byte), so the overall struct size still gets rounded up to a multiple of 4. Before this patch, the last field (sock_ind, a __u16) ends at byte offset 42. GCC itself (via -Wpadded) flags that it must pad the struct's total size up to the next 4-byte boundary — 44 — even with nothing declared there:
>>>
>>> BEFORE: offsetof(sock_ind)=40, data ends at 42, sizeof(struct)=44  → 2 bytes of invisible trailing padding
>>> AFTER:  offsetof(sock_ind)=40, offsetof(smu_response)=42, sizeof(struct)=44 → same 44, smu_response fills exactly those 2 bytes
>>>
>>> So it's not luck — it's specifically why smu_response is __u16 (not __u32, which wouldn't fit in a 2-byte gap) and placed as the very last field (anywhere else would shift other offsets). If the struct had been __packed instead of pack(4), this wouldn't have worked and the size would genuinely have grown by 2 bytes.
>>
>> Got it.  Well it's fortunate that you used #pragma pack(4) then if this goes forward.
>>
>>> The six status codes we currently map (HSMP_STATUS_NOT_READY, HSMP_STATUS_OK, HSMP_ERR_INVALID_MSG, HSMP_ERR_INVALID_INPUT, HSMP_ERR_PREREQ_NOT_SATISFIED, and HSMP_ERR_SMU_BUSY) are generic, well- defined HSMP status codes.
>>>
>>> However, unsupported or malformed requests may be rejected by the SMU with implementation-specific status codes.
>>
>> But those are also well defined by the SMU.
>>
>>>
>>> Furthermore, each new SMU firmware revision or CPU generation may introduce additional status codes that are unknown at the time the driver is released.
>>
>> And thus the driver would get updated when codes are made available.
>>
>>> Without exposing the raw SMU response, supporting those new codes would require a kernel update, upstream acceptance, release propagation, and potentially backporting for every newly discovered status value.
>>>
>>
>> Yup, IoW - working upstream like any other part of the driver.
>>
>>> Exposing the raw SMU status allows userspace applications to handle and interpret new or platform-specific responses immediately, without requiring driver changes for each newly introduced SMU status code.
>>
>> Seriously; how frequently are you thinking these error codes are going to change?
>>
>> I really think if you enumerate the error codes available for Zen 6 you'll have a complete list.
>>
>> Zen 7, maybe you'll get a code or two more.  But you'll be making changes to the driver /anyway/ for Zen 7.  So add the new codes then.
> you're right.
> I'll drop smu_response from this series entirely in v5 and keep the
> existing errno mapping in __hsmp_send_message() as the interface.
> 
> If/when a future generation's SMU introduces additional status codes,
> we'll add them to this mapping as part of that generation's enablement
> patches, the same way new message IDs get added today.
> v5 will just be patch 1/2 (the num_args validation fix), with patch
> 2/2 dropped.
> 


Agree with the direction. The SMU mailbox status values have been
stable across our drivers (PMF, PMC and HSMP all use 0x01 and
0xFC-0xFF), so extending the errno mapping when a new generation
needs it is the right approach, and E-SMI already consumes those
errnos.

Murali, please Cc me on v5.

Thanks,
Shyam
