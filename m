Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229093;
	b=kVvyzjdei/yeJWqbgQ7bBWO17XqvJheXeIX3sr86MV4eHX58KSWwuMiZTLbNi4qfbmso
	 jsbvgY6rvNvX4lGCULqkgaT3A8jI2FvduQ5TXiXtGDLcvPjxPk2LQ1LeLWLIfaTvyBM5T
	 +4EUD5NuCy1qUGClCCvBwd0xCvuNcA3Mlj8GRRCA9GSxvdKPoRrK0MB+ButFvvDPpgj1l
	 zF5ZmHxVD2IciUNXaIK301sAdo24scaBDBrPFO9mtjZ95LwUYNvx2qoM+wHZF9k9z3daM
	 pMdUg7t7P2tlciXUuJDb/BWbTQtHhY2KIsoe/gKBPb7IHvlX39alEjQ6x1RxB9JZZJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229093;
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
	bh=CLzGKuVxS19KoirDNSIQC2qoW3xB55TSMGULOJw3pf8=;
	b=h8H8p09rAl1LMLtX1imIXw94xKwiwivtgrFWPcK/JcwuY1/0ckC2+oQ+f0lBAD5csfMp
	 ZfJNw2N+RqsRi+vctrwGo3jhXl6G4fJSE4nDYiYiTYSeNDL9hT0N0Ys5LGkDmYh1D0WzG
	 79+eJsY1iDyUMtkaG/qzY/lIhRhGvJfHztl9ymVTVlcVKAm6kQUaxNgg3rJMsKLHCH2/a
	 WjhxuIgjzDhRjEcioLWf0IQJV/KsOF8EqGv9TFpjYcA3A0sz4ZjhqXcpoHkksUSKPwizh
	 rewUIYhKgqVXZlIVtH6pveHXDwoL2C6/7ZwEe2HFkMyI2nFLI4hGly4GWewgfsagNYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MnRIgcuq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.15
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013015.outbound.protection.outlook.com [40.93.201.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F9F606A338;
	Mon, 14 Dec 2026 06:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62F9F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MnRIgcuq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wvmZ7VojAxlP/giJhIw7eUo2Ak18T/rFOtXYxB2K4KtnsYCEKu1D0tleeeCf26U3pIuKQ+5T69ptWGE53ePukvdwtlvyc4Vp7ot+fWEE856cR09a4vz7XKIM0eJ8y48AEMMOSzdt4AyWgJpO28k51J0BwIvVjOtf3b2RijWLAlZVAOF3Y2QRhpPAtYJ8QkHg0jy/xK9vg0ZbRagJcROlZNjNwQpl47M02hI2g8sPBvrv0gpYsdbqTCDtdiQdUaLAq0rqUFQwe7BDHM9HbU4WJIyhiEy32Huggt+ejnEb+yse7DWjOtGcFNFlys48sG+FKeeuoegAJ3zmW1zdUY1oAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CLzGKuVxS19KoirDNSIQC2qoW3xB55TSMGULOJw3pf8=;
 b=Okl4O0S8e/wgmehShO2WoC72uXdtl0D6oZqcUO32V4Tr/JQtioQg3iP9huqkq7OcWUmk7VL4zc+VDCjDoBbPKgeKZSPyA6O8/ESSUFTxBAIhPznI+3Jt9qNJsRyPZcYsgQ/8Dtj/LU7axfnVEs9tImZILGXRPi4PdtIsIT1vvCdhXejQ/8NRknzYfJ4+s9pdrhHeo3ZwLwy4vGcVtZ6b5oPAYxHG4mznlDoFo0H/z1/DPxMqdF+gwQW2jR35fy6oWnwNYs41QaZdiMpSeQozwHMA3FP5OiW4IiCMIJAxe7yW8ByU06Kw5lsZqjZJGr9zWpeB3PN8j9fzr5dlRg1Hkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CLzGKuVxS19KoirDNSIQC2qoW3xB55TSMGULOJw3pf8=;
 b=MnRIgcuqeZkiZi+0nEd8labAIpL5flv2P3MFe8FCU7TcKtXfX6jlYxVLUEkIT6f5WjIfhASWT5/jOOqcgV7d91pUq7AdSN5LGNCqxP8Hpi4pJlXU5tbyHegkNrwpGs9sjV3lojowB54h7rwqCmTUwLuKkmuOszYkr8Qa1B48ZQE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH8PR12MB7325.namprd12.prod.outlook.com (2603:10b6:510:217::19)
 by MN0PR12MB5833.namprd12.prod.outlook.com (2603:10b6:208:378::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 14 Dec
 2026 06:18:10 +0000
Received: from PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc]) by PH8PR12MB7325.namprd12.prod.outlook.com
 ([fe80::8024:a7ee:b29c:a4fc%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 06:18:10 +0000
Message-ID: <c7d6f57c-87ed-4768-b996-164b4c7da066@amd.com>
Date: Mon, 14 Dec 2026 11:48:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox
 status via smu_response
To: Mario Limonciello <mario.limonciello@amd.com>,
 Muralidhara M K <muralidhara.mk@amd.com>, ilpo.jarvinen@linux.intel.com,
 Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>
References: <20261201161129.767731-1-muralidhara.mk@amd.com>
 <20261201161129.767731-3-muralidhara.mk@amd.com>
 <5fb9bfb4-a36a-4403-9d1d-7687891ed2ce@amd.com>
 <71826be2-bb35-4567-9b4c-0684729e6481@amd.com>
 <ef8d6266-0eb7-4cc4-955e-db09e6c5d9b8@amd.com>
 <946b85d0-d28f-44f4-accf-b2b8f5e5da9a@amd.com>
 <4b129369-14c1-40aa-9687-9440015b899f@amd.com>
Content-Language: en-US
From: "M K, Muralidhara" <muralimk@amd.com>
In-Reply-To: <4b129369-14c1-40aa-9687-9440015b899f@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0047.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:175::9) To PH8PR12MB7325.namprd12.prod.outlook.com
 (2603:10b6:510:217::19)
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7325:EE_|MN0PR12MB5833:EE_
X-MS-Office365-Filtering-Correlation-Id: a0f8bc58-b504-467b-72a7-08df59aa0695
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|56012099006|22082099003|18002099003|6133799003|3023799007|10067099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	FGvSBfq/Vvr23AIl0OUBzMQYUish3c60MxW6uw64exQutIo2BjtfMGDMeTLNhpJxkJJ30CczVFcObV33x0KZXQs2T4n0O29bZ1q/zui4X59OmixjKoM0YRWmCQwDtvC8ojqVnHDEAUEQ/b5mskiHZJGLLLJtCPpLcY73Cn/CQz2oB7EtkKuL6lbpjNonV6aTXfyaub6zEUltCJWUS54RoyjTy9rv+0evt5bAVX0nqPV+0Ylfk58mldp2yJyFxq7Lw+jXhi17jnA6kSXZz2gMo672nNlXvQBTcvxZydlQXI1WXsWe6DIy4ktx1jyn3Gf/GF3lgV70n8GOw2J8aRHjU/zwSa2hQ0rVL+EumGLzoydz5tWezP2R5Jk3QjOYVQU1923v3xlW7tBIthT5tGSG1fjj57SXTQxYX/SA2N3msM7crVKvZ8qQTx+ePX9yVKOvjS9XOJvXsov8Mm4dHSQsft5gWeQ9pmb2648AAI17F/VVc8ZO8hAtW4EuOdlT2QTjpgRkmPtEBzzdOmXTRti8s/P1HhbuM9ERPvj64Krr8pbwjIMe01qsoRFV8ZzcJhwBhkrhSf92nH78WGbtfcKhtqNBnyu64lna5hr9hOjXGxreUFa+b5QEWv6jbJKOxq+7Ow+ujrFGA3I9YwBV+ApTzlIbNpYS1wbXWGSAFMLjJLM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7325.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(56012099006)(22082099003)(18002099003)(6133799003)(3023799007)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVNRUGw2NFhmTkNQWnFWNk80d3EvZ3V1OWpIaE94N0lFdFl4cHU0NFlwcEpw?=
 =?utf-8?B?VFhrUHd6Nyt2T0JWVnlaNkY1RUZlZExRaFUvTlRjallta3g1UTBuZ3Z5ZGg0?=
 =?utf-8?B?MW8zRDV4Q1dCOGlrL2RBaWFXR05EankrcTJKdTZibER2MFlvRUgrRnYyY01S?=
 =?utf-8?B?OEZic2lXZGMvbXJvbjFhUmtQNDJzM2RtT1V4NndZcUo5b0l2OGVSRzgwbDNJ?=
 =?utf-8?B?YXZoUVNMQjhMTVVWa1dzWjNiZ0hxMEY0RENaS2ZrMmRYRmFFdWpGNzdTWnhE?=
 =?utf-8?B?ZWVsZzZ6b2xpNkJyTVJtWWVobkhMaTh6Vjg2ejhCTnljTWJ0dm5QWm9LalJI?=
 =?utf-8?B?OEp0ZlVVTXhSamVjM05MU3hwc2NwOVh3VExlWG5HUU02c3ZwL1ZEbUlNQkQ2?=
 =?utf-8?B?NE5vYmJ6NUN3SjNnRUFnamNyVUJyUUFDb0Y1Q3Ewbm80dmk4UDNETXlQUEti?=
 =?utf-8?B?NFRNc1ZtQThORXVFQTY0cHVIdTdROGYrcUxIdWhkRHFpamRheTNEdWRvWUha?=
 =?utf-8?B?Ukl4TWpBeE9YUndFNlJjQmtMcHZ2RXdKVnl1dlU5WDBuU09nMHR5K3IwYlNl?=
 =?utf-8?B?akFoOXZYdTgvaldwR0t1TlpSSDlhVE9hS3hCTjRLcXozcS8rVUt5ZHVMbGV1?=
 =?utf-8?B?bVFLVVhweUpDcUNZVGhLUjh5Uk9pT0dYQjRWdjB5bzh2dmd1cWdxbCtueXhR?=
 =?utf-8?B?MmlkU0pzQXFvcFJKbU1NVEZLQjV0UzRRd0x3NVp3elBES3N5YjZMekJoSmVH?=
 =?utf-8?B?RS9NT2JLYzJweEp3MFNRakR6WlUyanJYTmdlMk9tYlZIWE1FYXBnVE4wT3J2?=
 =?utf-8?B?N1FMMXZnYlIyLzhqMnN1aGh1SExKd2NtVE1tMzNoTzBLTmlrR0xON1lNdFk0?=
 =?utf-8?B?RUIxM0VCdmZmdngvc0RldWhSK200Y2I3a0I3YnJnekVoNkhkeHE3Wmlab1NX?=
 =?utf-8?B?TnNkNS9idXAySTJzS0pWSXF5dVZlL3ViMzVqZklYYVpuZlhGRWxGdnF1MXRo?=
 =?utf-8?B?djRNTlU5dkp4S2dMWXhoTWtWNk9EdzhuRnBnaWo4QUZDcy8rZ3Q0USs5OWVy?=
 =?utf-8?B?WHEydE55V2RxQVBsMFhNSDZ6M2hyWVR5bVpnZHNObGVTVHltVURieFE1U1Z0?=
 =?utf-8?B?TGFHMkVGVno5TG9iSXdUeEhjU3o0K0VObC8zSFFGMStIZnFkK0JvR2FxeG14?=
 =?utf-8?B?ZG5aK29xOGJlaDRVVTR0LzFQVHo5TWZFdWd2aDZscEVaQXdMOEwraHdXVFhY?=
 =?utf-8?B?K0hUYXh1Vi9RMExab2tYbVBORzJPNkZTYjRvbW1CWXIweUs5RUpqdS9vWG9L?=
 =?utf-8?B?K0hkNmNQQVkrcDdFeWhRN3hqSmFvSVUyWWN4QWpmRFJ4SnVuWi9Bcml5eEs0?=
 =?utf-8?B?WUhXcmhKNHBiUEVyNjZ0c3Y1L0ZBNTlid3ZjTS9HamNhaE5nYUk1M1A1Q1l1?=
 =?utf-8?B?M2x3dzV3UHV2eWRVcUNSK3VDaFRDOVVHc1RqS2xsZ1gzYklaS3gvZXpMRTN1?=
 =?utf-8?B?YkFEUVpHSEE3WlprcitDRXdrZkxrQ3RiTS9waWI1TkEvMUUreCtNL0R3ekZ2?=
 =?utf-8?B?Ym9lbzdNY09JT0p3dU02cGJqM1ZNck45TEFlcm5tMEpZTzFSZFFCZnVCREN3?=
 =?utf-8?B?YjB2Uys0NUJxanFDdjNsZ2h6ZHJ6YTFCWkFVbDdTbUxJZlZYdHJVcENHRkhi?=
 =?utf-8?B?NnVkSlluRjA1RjdnWGc1QzFsc05zaWx3MUYvRERCOVdqUTdlcnZFRDMvVWY0?=
 =?utf-8?B?cXNXbStBbmlFYUUwUUlOZFJmYnBvczdDMWhYVjM5Sm5CeHlFN0t3SnI5VjhK?=
 =?utf-8?B?UzFmSE5PZ05mV3ljRDNUU2lYSWNZZ2d5dGI3Q0VvNnZBV2dlYkluNlI2dysy?=
 =?utf-8?B?RE5pOWdIWkZiM2hiT1crMVp3c285Y3ZZVm9JSjArOUloR3owd0FvSHE3VjRt?=
 =?utf-8?B?VnZpTFkwOXQ3alJ1VXpDSEZZM0FRL1BhUUVCSlNWV3BaK3FubWJodHNsMkh3?=
 =?utf-8?B?K0ZHNzZ5cUhsV0IySHB0RnVlTTVpbkRBc3JoYVB3UWR3cTZtZHpJMnhMZ25J?=
 =?utf-8?B?S0dsNDNhT2szU3U3MnBhSU9WK3ZGTFlSMi9NYXRETjRaYjhNR1pqL0FEc3lq?=
 =?utf-8?B?RzBFY3RzeW05ajZubkFuQ3l5U0ZobS82SlFlUXkxNDlNMndoaGloQTJlOGJ5?=
 =?utf-8?B?dXdMQkZLNWdHZXN2MndVNTg0dXF4Y1FtMHU3RTBGSGhpaEM5RSt4Y1RvanMz?=
 =?utf-8?B?RXVXMkE5NG5nSG5Dc3JuWkhYWTluQTlPRk82MzhLdXViak9kSjBLVEtSMGxW?=
 =?utf-8?B?b2lzTHJST2M1SGxGVlFuUldnTlVZeE1mNmtuRGZVV3d6ZDNKNTgvZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0f8bc58-b504-467b-72a7-08df59aa0695
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7325.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:18:10.5322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SQbtfXEf/ofiudW9jlNHfHozAyMxQX6sDlaDp58Zbws5pmSVWskzLwqDG7b9WgQRLQvnQyPuwsoi8IlmsTEvTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5833



On 12/10/2026 9:13 PM, Mario Limonciello wrote:
> + Shyam
> 
>>> You are adding a new u16 member.  How can you possibly have the same 
>>> size struct?  Is it because it wasn't __packed and the compiler thus 
>>> had left space for it to be u32 anyway (IE you got lucky)?
>>>
>> struct hsmp_message uses #pragma pack(4) — not __packed (1-byte), so 
>> the overall struct size still gets rounded up to a multiple of 4. 
>> Before this patch, the last field (sock_ind, a __u16) ends at byte 
>> offset 42. GCC itself (via -Wpadded) flags that it must pad the 
>> struct's total size up to the next 4-byte boundary — 44 — even with 
>> nothing declared there:
>>
>> BEFORE: offsetof(sock_ind)=40, data ends at 42, sizeof(struct)=44  → 2 
>> bytes of invisible trailing padding
>> AFTER:  offsetof(sock_ind)=40, offsetof(smu_response)=42, 
>> sizeof(struct)=44 → same 44, smu_response fills exactly those 2 bytes
>>
>> So it's not luck — it's specifically why smu_response is __u16 (not 
>> __u32, which wouldn't fit in a 2-byte gap) and placed as the very last 
>> field (anywhere else would shift other offsets). If the struct had 
>> been __packed instead of pack(4), this wouldn't have worked and the 
>> size would genuinely have grown by 2 bytes.
> 
> Got it.  Well it's fortunate that you used #pragma pack(4) then if this 
> goes forward.
> 
>> The six status codes we currently map (HSMP_STATUS_NOT_READY, 
>> HSMP_STATUS_OK, HSMP_ERR_INVALID_MSG, HSMP_ERR_INVALID_INPUT, 
>> HSMP_ERR_PREREQ_NOT_SATISFIED, and HSMP_ERR_SMU_BUSY) are generic, 
>> well- defined HSMP status codes.
>>
>> However, unsupported or malformed requests may be rejected by the SMU 
>> with implementation-specific status codes.
> 
> But those are also well defined by the SMU.
> 
>>
>> Furthermore, each new SMU firmware revision or CPU generation may 
>> introduce additional status codes that are unknown at the time the 
>> driver is released.
> 
> And thus the driver would get updated when codes are made available.
> 
>> Without exposing the raw SMU response, supporting those new codes 
>> would require a kernel update, upstream acceptance, release 
>> propagation, and potentially backporting for every newly discovered 
>> status value.
>>
> 
> Yup, IoW - working upstream like any other part of the driver.
> 
>> Exposing the raw SMU status allows userspace applications to handle 
>> and interpret new or platform-specific responses immediately, without 
>> requiring driver changes for each newly introduced SMU status code.
> 
> Seriously; how frequently are you thinking these error codes are going 
> to change?
> 
> I really think if you enumerate the error codes available for Zen 6 
> you'll have a complete list.
> 
> Zen 7, maybe you'll get a code or two more.  But you'll be making 
> changes to the driver /anyway/ for Zen 7.  So add the new codes then.
you're right.
I'll drop smu_response from this series entirely in v5 and keep the
existing errno mapping in __hsmp_send_message() as the interface.

If/when a future generation's SMU introduces additional status codes,
we'll add them to this mapping as part of that generation's enablement
patches, the same way new message IDs get added today.
v5 will just be patch 1/2 (the num_args validation fix), with patch
2/2 dropped.

