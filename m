Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052693;
	b=bLYoEKB38OqHvZ/x0mKl6I0XARBgTNOnGvii2FoITDvsQ/GJ5z7vt534BUwFejDdW3on
	 QPHqPyVClOiTo0YDlp0ISiPUKAQ/D/l7CWNKjFnq+YZG0zyeO5bG0HpGEqjzszENZ4GuA
	 ek9ebtkwW9sM1Ft42rL2eGIFgVanFXp2uQS7vLx+9TZ4JpKnVWLoc8GaQUlMF2t3la6hx
	 hQz4DXNWxwkWC8ZZmafRuRSybbS/gumoFW7W/jbUxwJLHcoJUOMO9fWuDVtKtjJZUGnMc
	 rG5sYGDVSH1Dodrikg3GrQXwShpzoEQ17ro5U1+Kreoztv0Z6PfHS+1qiifg837bgxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052693;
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
	bh=ojKsauIZa02iox5fdpt9UGvRYWykqqdGxualZD6kKxY=;
	b=mn31TIJgbsRvrXL+GgDHWyTXWyop8H8F/pD+F7+fcG7YKhoLJD1v/20vJDT1Iy34BXc2
	 m7M8k9k6psfvd7XbGJceCjdpQfW0Qp92hR5UubasfSHJ6tTYfxAqoSHixMPIfHU4XIXay
	 nH87QzEF869X5rk5KFirvB6URf4NYhmGlTEXpnT7+0UCJzPpQxOGW14LwB0yFJUiRFO6T
	 nTtSWTH7Izd2qZbFnFqMNDXwy9Z17QNDVu/pnFP0ks6gxzdq6Pghr84pfYfSCjSNxM0iT
	 uNhdvVX6WrHMW2ahh0UPG6hOrkfRk5/ExNXdeGfkxNZpM3x2TFxPGQ62fh2KtwJkxvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dv1X7DcU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.63
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010063.outbound.protection.outlook.com [52.101.193.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8E5606A31C;
	Mon, 30 Nov 2026 15:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8E5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dv1X7DcU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fSeBokH+yqc8q5TbFse5ZRfTgDUO1oXWfEvm9qdGlG7nNaCGM275TSj+GlBgr4YYFT5j+GHzaGEThU4Kjnfv5pSWCVY1x6JiBkjMMtMj8Iy9i5IFDM8U3nN9JNP64EoQ1+C2nwwJzWByu0EKhSEewnKrl3S5UggMKT6V/AeQqM7Q95XdJAmuiydENg72SPTrfhAsGiscRildq1h5aw064q1jw1rWGfJ6AWBSvULidBiPQ8aJIQaANr7gx2ACK7Mhd6qZrMomGT5b0oUsjFG16QP//ju+gSXMxa20hQ8sOHchcO0dMDJSuXXRB44swL6+wLqVI3B0v5y5uPB0ERdssw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ojKsauIZa02iox5fdpt9UGvRYWykqqdGxualZD6kKxY=;
 b=Me/k4LLJbtNcbmAR/Opko5alMZLX6awnhN9Srx8dp9fyrQ9vE2qocItv5UQtnyjkJ9o1eYsZw5Vx7dtYa6i3AqVy5yR73FwrAwmGnwiL5qr/XeQb4+opUqG1nvYHvj7wSjjOzFuupgc7qBaoExpVLZ+rOyKzNBlC75JMOUT+yU/iUjQUUy9xEUpCCBsWusBs9kBbTlaniGiVckrL7DbwktBhtY5SrfuVsMVSeq2MehsxLnnQJBVAtd4kErsHWJWD75IfzTBY5zAI9AXsEdvVB7N1OTYG2n3tUFdXoA8KJ0e8tEEGdclEL2FhapUNb0mV9UTksmUymfDkKZvkin7RWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ojKsauIZa02iox5fdpt9UGvRYWykqqdGxualZD6kKxY=;
 b=Dv1X7DcUZPBeAmE30BMpnxU+772NO2/EecKsWuOkBwLj41jzsFDr4xd67ZJvaboA5vJ10rnFzdPl/2DOp0ubUquP9HqgoFKXWIxqBUiMDdixazWgVB3DM5yIbecdPpN3o5zuepjw0oXe6g19znZQNFQT1AG/CXHK38jIkxfaWhM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 (2603:10b6:510:40f::24) by PH8PR12MB7028.namprd12.prod.outlook.com
 (2603:10b6:510:1bf::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 15:31:25 +0000
Received: from PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235]) by PH8PR12MB999319.namprd12.prod.outlook.com
 ([fe80::582a:6d15:9b75:5235%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:31:25 +0000
Message-ID: <e56efe4d-099f-4bf8-8902-da1e921b1abc@amd.com>
Date: Mon, 30 Nov 2026 21:01:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86/amd/pmf: constrain ACPI button linkage
To: Pengpeng Hou <hppiscas@163.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130122800.70908-1-hppiscas@163.com>
Content-Language: en-US
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
In-Reply-To: <20261130122800.70908-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0300.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::13) To PH8PR12MB999319.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB999319:EE_|PH8PR12MB7028:EE_
X-MS-Office365-Filtering-Correlation-Id: 2060670f-28c6-4056-8685-08df4ef6fe72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ybvoqiOCREmCuQ66xMWSWynTSqVWgJ/z3V4nVx7qrt2OzoSYyAtC9wRoViHS2wHQNbKUfamH+8gJE/39KaRw7ye1rTK2J5zg6JpKb3UJl3W6CagI+LNTTwkcHe93nZKvoP8dl7l+ik5mJz7Uzf/qeO0TI9jJtusGPL60nXgqC3IBjrAfAMtIt+ln5qu++Mwh86OnIdAPQ/2XOsM0znstDUxqNGY/gAZa1NhXkcduMgBcQzMgJm9O5WK+aqOcTdfS8ejKRTCR7I4DA7kkYGZyinCrIkexaamv9/iyPQXSIAHSfRKsx3U+SEfnkBOcXxAJl1Ro0L+JJhWizxaS4zdM23ZTt8afhss5Zk64zHAkPUyT3pSp0CSRnqfc8PdE6F1Fw+z3MtDk81EFCIO8wADOGx4eJkhAiKWCIC2L/VTZ+joizbI5k62H7v20wIJYoCMXWgOvGV1+Z16lltF29vscUTw9YL9XxOnZHYpLSkJUzAKaLhSnnxDoyP+xtdkAv/xvWwrBad6+zRVkZlY1Q7A5KopaxD9zxJPRnkdOczoUrWiR1WUI0GQcE1rZCH4FLpRhfPjwOk9ldU42X9JoeDoO7JDbsyJejij5sU2y+rFo4ijVuSgL+dZz6MOcQXVGVFmNYqfnqwuxXcntTImXP08u/wBzEETY8IJJu+9YqwDO9+4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB999319.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzhLT2tWZjlOVDZ4TTFSZWxEWXBMR1pYYzNNaUdHdS9QdkovQnpVRnZkVW94?=
 =?utf-8?B?SDc5enpxVENuVWNPWVJIdGhQMUF1ekdXTzAvOTR6cE1adGhTYWZMUEc2WFFU?=
 =?utf-8?B?NmZCY2U0RU1tUUhlRzVMcDh4Y0JrS1dtMWlKUFhqVE42VDFPUHp0ZGVuaGFX?=
 =?utf-8?B?N2pCakcxSUNXeFJzVkxqZDRWRDg4QUtJcHZGd3hPdlhjdmpZT3grTnRBZUlw?=
 =?utf-8?B?NHMxbC9uZ0tMTEkvUE9NSERVWWg4UDk2R3d5czE2U1BleiszSE83eE5QUWdp?=
 =?utf-8?B?NkhMRm5KMFBPZ1ExTjdmWDVSOE9PREtPQVlOSUR5MWxucmsrcXdmVTBjWXZn?=
 =?utf-8?B?YVVqNDAzcTExSVNYbXNINGV3NmZvU3loVFNZRXVheGhYK3ZhYjZ2Wm1MN3NK?=
 =?utf-8?B?TFF2NTVGUHhXZnY5dURwcGRwZEY4b1J1emdIbEVDdEpnM042dmxNTWtKVS9i?=
 =?utf-8?B?eVRVOTVaUktGOGc1cEVITVNKcXQ3MlhWaHhGN2dOYVNUbjA3MGR3SWU3Zmtx?=
 =?utf-8?B?Qk5nNkdxNWpvdzVjVEVyUnN5RHF5YWFPSzVSdW1PdHdUVDNBK0dmbEdxNW9J?=
 =?utf-8?B?ZkdQQ3dNc2RQU3dBSmJaeldEMnJVWlUrUFl3UHhsajljdmpuZGpKL0RkU01a?=
 =?utf-8?B?SjhTbDI1WXZuMTFlT0ZwZnhYWUtwNUJQM2NBdjdhUFF1TndWN3NCR2o2c0Zo?=
 =?utf-8?B?VUVMSDVyc2xMQVpQTldwWkUraGJqV2loKy9nTUtRQUZHVWF4WmFyNyt5Qk0w?=
 =?utf-8?B?RXRxeEpoelNKendKb0NJUVoyYkoxRFVHRnFpR3FLUFRJaVhIZmdmUjZlVHFs?=
 =?utf-8?B?RnVnNFVTMHgrb1VIRlJtQXFqL0F5NklsTCswTXBadW5CWGQwUXVQOU9JcWd5?=
 =?utf-8?B?TlZzZld3LzJNTDdKNlNYclFQbkluLytwTmNXaS8vQmlPWmd1K0NGWS8wUjZF?=
 =?utf-8?B?cVF0cnpiZHM2THRrZU8wZEl5R21iMEUxbVMyK3R0TzNjanRhaE1LbDNkc2xa?=
 =?utf-8?B?K0MxTVVORjYyWkRlclJmSWFiWmU0NU9ySEVKTi9qUkR4WHhZMlRiUWg0Wjk3?=
 =?utf-8?B?S3A1Z3FpME1wc2h3M0hEczgrMWdhSzJnbndOMmdIQjJQRnZkQ2UzNzVnRG9X?=
 =?utf-8?B?TDY3bGR4R2k0dVFFeE5pNEJHUXpDZnZMYnkrZW81SW43SDNyckk5Z0ljSmlF?=
 =?utf-8?B?cXc3TG1hTERhZkNWeDlvM2NXNVJkSzh5V3krc1h4ZGtrQW5sQTFNd3FOWkZZ?=
 =?utf-8?B?YWhLSkZ2MWdOZ0hvdVdvVzZsSmxZTndBRGQ5UXRCNXhta1IvWW93bUdidnRw?=
 =?utf-8?B?RENNcUlqMEVhVDBXQlNxNUNpOVVMa0x0U2o2TlFVdUp3d2pzMW1Lck1aeWtm?=
 =?utf-8?B?Wk1RRG8yc2MwWjdib3p0Tkcxc25QVERrV2dMeHZ3Q3g4TXByck94cXhtOHhR?=
 =?utf-8?B?QmZqM1MzTUw2dG5vZGlCM0dndFdFVEhyTGF5TWplVkJ1djUxYXR5VWlJcGg0?=
 =?utf-8?B?U01qRGtJUWxRdk5Gdi9aNld4ZmRWSnA0S3lkNlp6cTFZeGYwcWpJeGlhTmhN?=
 =?utf-8?B?VE1hVkEvZnI1ZWI3ZnFwK1lkclhmY3A0UjFhVEhKczR0NWY1V1lHYnpEMVFI?=
 =?utf-8?B?YUpMbzRxZ0NnN3BiRzBVU0llV2tmU2xkd0IvMjBCekJrMTNrbWFRU0tGbXlX?=
 =?utf-8?B?OUxHUDl3TFdaTDNPNy82OEZMTGc4NkRVSXU4U25qbkoxazAvT1NtYW1ESVIx?=
 =?utf-8?B?eUNuNFQ3RFdpc3QycGdjcWp1TEJuZHZERm1CQ0U4TkpuSnVuZjdhMFBTZ1Nv?=
 =?utf-8?B?bFFkSU9sdG1jQjBkYVhIaU5LakwvZCtsSUxuVmljUTJ0SVFvTVJMNnAySy9t?=
 =?utf-8?B?Z05wSVE1a3F5bUs3L2RpZW5QT2I2U0lPMmRKZnIyN1E5NldlVnZGMDkweWNU?=
 =?utf-8?B?YlF0bEd4M0huWVhmRGlueFArMVlTWXVSTi9jUTNmSmMvY2dMZWRtSGZrSXRO?=
 =?utf-8?B?MnB0ZHIvRmZBNVp5Y2VucTg1bXVSWktoTW81RFE2VkZZbzQ2RDUrY2FJTHZB?=
 =?utf-8?B?ejFYblJ1SHRnN1llSy9CRG1MVXh5dzRoQzdyNUdLL3RPdDJyMzJGN2dxakNO?=
 =?utf-8?B?ZUdlRXFyNDhUUTBwb3RmU0Y3QksySjVYNVNSZHUxL2VtYWQ2K0xwdlhnMERO?=
 =?utf-8?B?bW5DNm8xOVNRampsV2hiWWYzTlV3RXZrUFJGT243ZUhyWk85d0JUbkFGMXJN?=
 =?utf-8?B?dVdJOWRGbUdFMXZSK0V2NGxHMkdEdlluT2ZVYytPeHRFTmxCUlVnaytNbFpI?=
 =?utf-8?B?QnFYU2YzaUFoMUJMTktyK3YraVQvOW1HN25NNmZDV1pDa1hhczlydz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2060670f-28c6-4056-8685-08df4ef6fe72
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB999319.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:31:24.9369
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: waPF0QFfJCZtbccA/vNBzvFvlnIgv/hKRPPCF+XmPfgZWNowglhVGuk1y/zcrWWpstjT9jcdnYoUMq2cg2WDVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7028



On 30-11-2026 17:58, Pengpeng Hou wrote:
> [You don't often get email from hppiscas@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> The PMF input collection calls acpi_lid_open(). With AMD_PMF=y and
> ACPI_BUTTON=m, button.h exposes the external declaration, but the
> button implementation is not linked into vmlinux.
> 
> Constrain the optional dependency to exclude that combination. Keep
> ACPI_BUTTON=n supported through the existing stub rather than
> forcing the button driver on.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: f4627dfd0e19 ("platform/x86/amd/pmf: Add support to get inputs from other subsystems")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Thanks for the fix. I could reproduce the link failure with
AMD_PMF=y and ACPI_BUTTON=m, and the change resolves it.

Acked-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>

Thanks,
Shyam
