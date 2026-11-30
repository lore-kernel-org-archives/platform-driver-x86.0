Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032295;
	b=VkMgOnxotEf/NB+JEuhnXy/rSvMovVViIRL4ZTeVY5vWQvJiiLve53n/kIt5RQA9r8fR
	 JfyxlNcDyM4cdje057+8B8Iect9KCv9LLapV/21MeeCG59su36ygYqNMQP6UWRcbsYgz5
	 14P7Zlv20o8iwBt0tBFFcszDMxGSW7oDgG6l195BAEP2apZDdMl0vnCEn6der9OW8W9K1
	 NA8z1gg+dYHEs1JRR+AegugYe6bKHlNmRYdQFLl/1lP59tMDGWAZyepQ5tBIjUi6IWxwN
	 JoQJhshKduUKlj9+VzLlC5zNBsLkqQwEuW/Oa2RL+9VjMmi4FmsVmKo7xGrxs4RlMCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032295;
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
	bh=Dkp4Nx32I71eXOjlPhelza9hfR1nE+hXSb96KVMEdrY=;
	b=PzrmcgPx1DlRC0gKgK9RbC9mrHQdz/bXu+RG4hlOynLRXEet/d+6oca01M+nBrDqGtZZ
	 Wh2GrQEGtW8+exD2jTiDb5jIYZhD78nMBIqeVs9MEgJm6nd2Jxx8WKhO0pNfiwp4JncQp
	 yNI8pl8S7BB0Awbzs3T9jutNmvZ+hLYJvcaPi2fWwvhOzLAijbgY0aja8yirDc0P1r6AO
	 gFUr75N2puUaFY3KKaFzI50k82ntVsmA7yUmUsDtq1O4MT3HYwAbCPJbnO38hG9AHIzFd
	 hmrPw6jYiNfom9wYhtOFhESAGrZ4FrUFAI78iZwBIEbHkSdLFm/fi5cfUdpuebDdfuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wis9D6+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.15
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011015.outbound.protection.outlook.com [40.93.194.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E1D60A261B
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 09:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E1D60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wis9D6+c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3xYHRW5jPwmBsnypefVBAT9ydGUKhnPIi4p9W98xeHfrWZm32oX+B9iptAX//X5e1YQ55BAD7xFoNxJNH2Kho20WjjjjhbApX31A5TAlsQjDyD+Ay/1GaGTJYR75EvpwqpVJL4mdXBQS2tgO85x0Lq0mkaD6nALHDc9E1Ma5JkeL2xsE6zhxWkZiCD26UGGLVgaMaogNZfsj9dL1HC3gyuB/7bW4Wd+hTsuPs2OTmjis0rTn4giP/u7xKBZEkl4bdVFlEkD7omg8RX50rNu4/GG5PfBy6IqoGTaTIGmQXyT9GqboQoH9h7ouNXgCS3oWTEFBAQjAJhAcxkO6K6j4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dkp4Nx32I71eXOjlPhelza9hfR1nE+hXSb96KVMEdrY=;
 b=vC8LGX5dYdp/r9795epIQEy3c8nF7OAIchB1NZHy1S0t+2aPneLYzAJvOoUpNKLrpwqLkWLTZG5bSIqZPnJH1txMLWobNa3qmFXPQoWCWscNbCryrALY1/BhH7PssqtZ2zcEC4s52+xzgz2WEEKEl0k4SqzDMgB/rkRHOXiPrwrAGZSh2zKKO4+U7A4P/kau515+W0yb11ZeegZ6qbOyr9/cCPzN/LdgrA6qQz12lmZFj94pqkSEtk2zg8hqsdQD+oU5UlB2KMgwnCb38ZTOlIZ0mvhpmq6YzseWMZbOhyL0TyhzwKJDOdFkU65nVYy/vVzC/DIyYuatHuh2dGxmpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dkp4Nx32I71eXOjlPhelza9hfR1nE+hXSb96KVMEdrY=;
 b=wis9D6+cDuytFfx1KcMoAO480oRTqts9O+EwW/B5pSNv6y6Akw9zOTSbg6uJG5R5xMLvv0QqYeit0ySRtfqI6KEQDSKGKeITGX+pY1eBOusHIXxUySPaTFCmsxAB/nxV2iRnNOerNGoFvc7A+rfC8IO4y1EjuLCHnS7SKpZGAKw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DSVPR12MB999308.namprd12.prod.outlook.com (2603:10b6:8:423::5)
 by DS0PR12MB8441.namprd12.prod.outlook.com (2603:10b6:8:123::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:51:31 +0000
Received: from DSVPR12MB999308.namprd12.prod.outlook.com
 ([fe80::ccfb:c43:8c16:5864]) by DSVPR12MB999308.namprd12.prod.outlook.com
 ([fe80::ccfb:c43:8c16:5864%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:51:31 +0000
Message-ID: <8a3e4c60-b319-4a7e-9b25-73a9ad163e4c@amd.com>
Date: Mon, 30 Nov 2026 15:21:25 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] platform/x86/amd/wmi: Add AMD Overclocking (AOD)
 WMI driver
To: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, W_Armin@gmx.de
Cc: platform-driver-x86@vger.kernel.org, mario.limonciello@amd.com
References: <20261118153523.3627870-1-Shyam-sundar.S-k@amd.com>
Content-Language: en-US
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
In-Reply-To: <20261118153523.3627870-1-Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0063.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::14) To DSVPR12MB999308.namprd12.prod.outlook.com
 (2603:10b6:8:423::5)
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
X-MS-TrafficTypeDiagnostic: DSVPR12MB999308:EE_|DS0PR12MB8441:EE_
X-MS-Office365-Filtering-Correlation-Id: 5592cd4a-af68-4c69-51aa-08df4ec7830d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	IPNDDUFIkzyVwObAhmpsiymlaQXYGbX8cRH7Rq+hUUVhUs1GMV2ru7hjrKA532sfvaIUqaWscwu5/1Sg9MsXYUsqCJDCXlffzpr7pISai6DXkI3aJz55dxIaIuqFI3jei+aUr3ihm51nH6KF1rIScSBnUzYVo8FgcgsFRR5KGfHAeA77crEJ28OqkjRIhOL2fpCFncxZ778XzWu6RfrbyDLbkReUamEzrDPggZPvNeUHSymr/pGjxhY8JjHTaLGMWKhlRm1zKVKEd0h0xYwQBOW/sHcXR1Lk2jSWhaJIOKBsBM7iXwI2/D99cLSvmyVOSg/BBiZe8sQ3k6ezak9bZbvUGuCX/nPbWyJLJmByhvHRWllmJd2crB7cYtgVsWgCLhPcu7IppfzVcKzP/8tQZEskPfsoqTle+v4Tpr4b5U8y6SN7YOdMbR8KvTh8Ww7XLFL56m2mV9Xdo2R35pOHJF4MLmkpm6SZdYmxvIkMGC0JtvtLxKDCpD7tXxB+Lhj1n2u1MqFPc03PIS9CW5bT5Hkchrqo22/wGGiAxYhWq654weMAz7TD7WSaHuT4Q14ZMD4+Xmd5qyl2jXzDK958RkwadkJTSmtClLvcgjT3AOc71VmZco78dx562TC6BYsYVuIwSDbiN8gNdjHM4Ry8i8KqsWycZx0NnhWXXZ7+2LM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB999308.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZW9tOUp3OGxoTERrczB4d0k0bStPM1R0WEdoT3lIQmlpQURBR2ZnUmFjM0xP?=
 =?utf-8?B?dlZjRGwyM2U2U01oc0RhNEFPNXV3TndMMklLVU1mV1lSdEVkUnQ1ejlPRTVK?=
 =?utf-8?B?K1FjT0VyZHBKSkN6QlFnUXllTm41S21xcHBtRzJUY3RHc3JkU3VQbWdnSmd1?=
 =?utf-8?B?YllNT0hDYkRncCtyMUgvWXNtcXo0SDNUTEFmQTlYYzVkMjdFeXBZd2k1SlpT?=
 =?utf-8?B?RVlqeWMveWg4Y1RsWGNGK0FSbDIxOThUOGszQlhGUklNTWlGTzltVEtpMDVz?=
 =?utf-8?B?VzFmL3doVHpsMEJJK0pSTnBWTGVZUjVCcWlXMTRKMTlNUHY4ZktUczIvT2Uv?=
 =?utf-8?B?NnNtMVBOL1JKMEFVMnJXbEMvRnBRSVlyOGlJeWZ4dHMvbVRoWTNWdzdIRjcy?=
 =?utf-8?B?ZTdLcnhvNlhpempKdkhJZ1d6ZEdnNGtvblBNYmNzU0w2Ujg3amFxNGZwZWM0?=
 =?utf-8?B?QVVkYXBZajJ2Njc5MUs5VlNlMzU3MmZWaUJwdUdER2EvQ2xUcVhmNkZsdG0w?=
 =?utf-8?B?NFJBTjg5cXo1WkNZZzRBNVJYdVR2MmJodHJUYlBFaHdtWUxiOFE0aThiQjRq?=
 =?utf-8?B?U1dzVnB3cnJqd3V6Wnp2KzNrdk5IWnZqSTBVQjhVNUppcmdCSHJ0M1loejM3?=
 =?utf-8?B?eHJ6cmk1ZC9meEpoRVJoamJ4WlU0VUs0NWpTVUNqcFlTUnVqUzRxNnd1UnY1?=
 =?utf-8?B?ZVNCdnFzWWkvODk4SGRmSzBIM2FqZE10UDRlR050bHVqOEc2aC8yNG0rdlNH?=
 =?utf-8?B?cXNRNlFzZVAvMWV4ZjIwTVZqM3F2S1NDRWd0ekN6Y0RGeUhmdnFMTXdqQUdK?=
 =?utf-8?B?QU52UjdYVDlkS0MxcS8wMVYzSUM0bm1BbTNBc3hiTU9ESmkyZkxOYkR3WEtE?=
 =?utf-8?B?VWIrdHNvSWU0SjZXZGRqMzR0MXpGalRlMlFXcDF3M1hUTHk4NjNlcTc0TFI1?=
 =?utf-8?B?dCtrekx1c21KMzhWMUx4aGl6STgxVUVzY0dYMTlORUgvRk5zOElVMHp6UW1B?=
 =?utf-8?B?QnU0a1p6YWNJTHJpWVE3MFM0ekVBSllnblEvUEc5MmZwMXdFV3gzblc5a3VW?=
 =?utf-8?B?YzNybEZnbmdvRW9iVTY4M3YvWU10TStrUUZtQmxqUC9IejNjRi82MkUxeTRW?=
 =?utf-8?B?OXFGVU1majNnRUF1K2VldHlUaEJWWFd3QW5Nb3ErbnR0QjU4U0Exd3p5TW50?=
 =?utf-8?B?T3FLOGlJb2ZCRzM0ZGJvNHZuRFRlRnk4elV0TGtuYzhIZERHTTdRVFBGWE9Z?=
 =?utf-8?B?RURtdzljNm8ycWUzNmZmSWNRMXF3TGJVVldGNGVVeUVTRHhod24xV2hsVHpW?=
 =?utf-8?B?cGdaQUZiV2dtaWNySTB1Y1UrRVV1SG5jbXNXVjcxUTdtUTVNYzJSUjFRL1N3?=
 =?utf-8?B?RUJkckwveWlIUCtCVzUxWURad2RHWVpaZ0VJNnRaTTIrMnlpd0tobllpRVNn?=
 =?utf-8?B?ci9nbEg1VmY2NzlYMU0xTk8zNGFUY1lHRG1UU1FYUGkxRjhDMEZ0ckhkdlY4?=
 =?utf-8?B?WjVVWWhLTnMxWFZQcWNZRkhSNUVDQllSYWpob2I0MzBBNTlCNzg1eXpFcldH?=
 =?utf-8?B?YmgyQmVibWJCVThMUDdQYzNQUWVyNFdKOWxqSy9hemFBaW5Vd3RGbVpqNWlw?=
 =?utf-8?B?Tk5ReXlLR3YyUFh4Y1gwN282MFBhVzV1TUw5Nmo1MTJ2bndYeEhOVG1yaFBN?=
 =?utf-8?B?MTJ2dlBYelBFRGpJOU1PRU1rRE4xbDExUERVb1pYQ1hxS3d4WkVqejJLM0JG?=
 =?utf-8?B?U1pHd29wU3lwMTRCZW1jN0tDbWJiSk1ZTXNnbTArSFhwNmtKNUpKRUU3WE1k?=
 =?utf-8?B?cUJjTjdmV1gyNi9BS3VZam5lQ1g0SGNwdlI5RTRGdVBZaFJWUlV0MmRxSmZZ?=
 =?utf-8?B?RUtIbldZSk1yQXJiU3I4Vi9GUDRrRTk0VXBoRzl0dnZleURaMkJyVjU5S2Ny?=
 =?utf-8?B?ekt5czFzaUdUZVlSejA5ZTAxMy9sUlVmV2pHeWZaRFRCZHB3YVd2TmN2MDRp?=
 =?utf-8?B?SEZITkVBNGdzbHozcWhaOEFnVmZVdVlXa2pOdEJEU3N6Ni9zVGZPRFZ2NW1K?=
 =?utf-8?B?SGd6dHB6Z0tOWjBJbFV1ODFmSFNKSm9SNUVMTHpwTmwrN2E5V2JxZWlPZG5L?=
 =?utf-8?B?NXZWdHlsVTdtck5WdmpRL1psZlV1SUhHNUVjckNPT1A5cG4xTnJOOFpjZktB?=
 =?utf-8?B?NXJTR0l5V01sK0Q0c3U2SUNaR3JtUEVKclZzMEswWXJpVy80S3FseHJvRTcx?=
 =?utf-8?B?NEpwc2pKby9yZzJML2NmZlJrdHVjZDBMYzhUM095UWF2RHZMM0ViVVo4eHA5?=
 =?utf-8?Q?4Xwm7gQmjcflGA7NFD?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5592cd4a-af68-4c69-51aa-08df4ec7830d
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB999308.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:51:31.5089
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e7f438gzElOLEXE4WIRqHH1Dg6TGH/FRnkWFyuT90Kx1qpD5Ww4xwwhSmGWwth2YMfRcUM2I/Y5H3ThX9B68bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8441



On 18-11-2026 21:05, Shyam Sundar S K wrote:
> AMD Ryzen platforms implement the AMD Overclocking (AOD) interface in the
> platform firmware and expose it through a WMI device. On Windows, this
> interface is used by AMD Ryzen Master to change settings like the CPU
> power and current limits.
> 
> This series adds a driver for this WMI device. This is an initial version
> of the driver that exposes a small set of settings through sysfs:
> 
>  - PPT, TDC and EDC limits along with their supported range and step size
>  - SMT enable
>  - current memory clock (read-only)
> 
> The firmware applies new values on the next reboot and does not report
> the active PPT, TDC and EDC limits, so these attributes are write-only.
> 
> AOD and HSMP both touch the socket power limit, but at different levels.
> AOD changes the firmware setup option (the PBO PPT limit), which is stored
> and applies on the next boot. HSMP changes the runtime limit in the SMU,
> which takes effect immediately and is lost on reboot. This driver only
> deals with the former.
> 
> The firmware supports many more commands, and the sysfs interface can
> grow as needed. The raw WMI methods are made available through debugfs
> for debugging and platform bring-up, this is not a stable ABI.
> 
> Patch 1 adds the driver with the sysfs interface, patch 2 adds the
> debugfs interface and patch 3 documents the WMI interface.
> 
> The new drivers/platform/x86/amd/wmi/ directory is meant to collect the
> AMD WMI drivers over time, along the lines of drivers/platform/x86/lenovo/:
> 
>  - one driver per WMI GUID, with its own Kconfig symbol
>  - aod.c (this series) is the first driver in this directory
>  - amd_halo_led.c would move here later as a separate series
>  - shared code goes into a common helper file once there is a real user
>    for it

Hi Ilpo, Armin,

Any feedback on this series, please.

Thanks,
Shyam

