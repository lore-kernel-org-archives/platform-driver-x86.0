Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302997;
	b=DDVk5d+gx5QoD6tjTbe5hSLTUE5YqDSru8NSWtJQgezAEeRRi0cvaBmnStOKawG1fP79
	 IH6kZhg7XaP7sfvXOiizZChFwARNNJeLKA1PWHvBiuA+UCAsi0Z9+tNHlgwJ2cySDxYtJ
	 3NLt7U5oUBxGzMFNj/yOH/ukyOlEmMhVCqsQTZ72zV4lWT/9RbgLrbbaS3Jsl8RCZlHQc
	 CkC6pBNZ/u4CdIFXiijeTrK3DJD2GPLZfpOU5hlHY+iN+BCc/NJEr8cbrjDIH+oTEq657
	 P065I7F92DAfGWFTPi3aNZyJXvKfGN4S8ceevbN8AivMXbw7pL39xq1aWGLS14+ZldA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302997;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=mw3I417yFo+L0/p6V70PTKtWih+K17DhLcRK638uYng=;
	b=brMwxTIJFBlZdTsxPYZ0Yi5NvPlvlNglUpqlUIEsAma8ck6zLdL/wrh/ydBoWoQzt6g0
	 MfOYyGVavmmj6DFpiuSK1Jk+qhN+yGCHiZdPy253ngYU6MB5p7qneX49kzTPjP2hcE828
	 NlfzLFn3WdL+wMlSjSnmeAO1QpAyjv08hijVydD/9seX507oX7kxOnCDTBGl2xicJKGoj
	 p82QyUD4zr1vqS2a5mwwb3nXfewAO1C0xeXcY1tRM7Ryh9iVKOEiryIo2ZnOSUUcsXlma
	 6aXcrntqVw5CWndzbCBAzWMdno/jpFAC6/ZirEw+KwT3YdJxQz8bM4y3kOD9vXz+57A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SB1ZL1s6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.70
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19809606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 02:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19809606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SB1ZL1s6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L4bZmlxNtB8qRMORLadEeHljtq/vBSCQjlRKrayUomaVTqgG5ujHBhyJQnQpsav8QMcy+/Ls7xf06OKcQatG4dBt1CQ0zMalkQHbolvSvHTelb5/KQYJGlUHABgxkg2XXf+zwiGjEIoV+Cw4MyPBXsiuSVdshHlHOHC3y2F+E45GUw9QwlIGlVw2YNXjM7KHa5ULAG5RWsrz9diBTMuswDvD3F+FQFzEBZvu/P3RlTZ4sK290vabGXGsLPFw3WR2abFbPiTZ0nTleKOwNTd4KfnLIlYDiDZOyr5dBtWlax7boGrA45N94C9WbVHMh8byxFMUSQd7j0FIQp+HnznUkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mw3I417yFo+L0/p6V70PTKtWih+K17DhLcRK638uYng=;
 b=J5M1Kz5eJmYLZA3lpwkyXiEIxaqI5pasQ24LaSTUYbOsviadkDVlTpKZBvIDPQe3jmhVGaI/6aolGsu7OG7g72MSo1VUexJn8QtjqD82HVMi7vw/m0YiNxxqaprkK7WW2ARrrD2h2o9dVKiu+GnsWC3H8g/Ue3qPbbtqoNityBZl9N2Zj6mkxO+9tSAUvCUKTJckFG0GfEdXk/Xr297QZzijtAiQLDj3C5lMCORJNjF9JbQ4O+sh5UtZVdpKhNDWKwcf/62fkt3OEsxdb68amGqVb0zAdiVx0wEBXhx5afwQ+QX9OrjgRdxnbEfIrD9bu4LpCTcggqLul32gQH5tqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mw3I417yFo+L0/p6V70PTKtWih+K17DhLcRK638uYng=;
 b=SB1ZL1s6hEcO50IlXV8XdvujZYPmzLVkmDfDBM5tU2xYsANpRZInF9o68GJkJHrzowdz9SCye8FckP6FuHE4ms03/3jY4amfm+y3eWk3QF0fXW8lcdVFncXkMg7XowovfxTJCbM3N+4B3waYpR9/n6m+EY99g69k+7l+nrPZVmY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 BY5PR12MB4178.namprd12.prod.outlook.com (2603:10b6:a03:20e::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Tue, 15 Dec 2026 02:49:53 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 02:49:52 +0000
Message-ID: <1124f6d5-735a-41de-a8e9-353773578538@amd.com>
Date: Mon, 14 Dec 2026 20:49:50 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] platform/x86/amd/wmi: Add AMD Overclocking (AOD)
 WMI driver
Content-Language: en-US
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, W_Armin@gmx.de
Cc: platform-driver-x86@vger.kernel.org, mpearson-lenovo@squebb.ca,
 prasanth.ksr@dell.com, Dell.Client.Kernel@dell.com
References: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA9PR13CA0126.namprd13.prod.outlook.com
 (2603:10b6:806:27::11) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|BY5PR12MB4178:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a98c09d-7298-4958-a270-08df5a5617f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|261026140227099003|261026121527099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|11063799006|3023799007|261102123227099003|10067099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	fgyj5v1cawqd+JgAvcqNhv1lVWVKrpqGd4WS/UgUF3TbKcIzOOIFJBgBezMw0fg8I3tFkmwXhjZDw5I5Tmes/f/Naga7N4m4IcXzhNEFN0RMP3AbYvZunjWx/A3seA8fwe2R3DWtU8wvSxOANR3HnQzAcDVZJMQ4RuGwrXQUOk50U9ViGOzps6jrvSEyyoBDnO8+68+Rb+V78rUhCgNSXM7cc6+pE38FFxm/Zei9slzmcXoueqOcN0WnIIiSFZ+c+H7D2GYFbyrGCZozJvuzKYvXUApm8nz8JO+ymNbjsSFuzFl5kJJGudrYvsWibBYSYTh7AIFax6VxdaC+x9vvkTr7jKOowjiOYZHchqs/SO3xtoJAtkYTLKRKf6aGX9uk/AmLag88YqV2z4OJWgD0MrLMllc+VSKyhQb+QID48sCXwM2Oo6FtXUXramUItUol4eNbRkOV+iboeujp9WYGWYKXFaqqw70fPrtazoHAGzI3WSk2jALUtWH/VYJvGz5+/Z7dSxL0woigBNl/ox163EML5MY2vePYm/Nk+fYB1L4EXw859SkQ1IEamH0lNUN/0xiPWVg7zKDgFWy0lLGcXDgukb4HL2LmyHbrGeD5ceCjjgebSd0XMEbImgZb6pQP
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261026140227099003)(261026121527099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007)(261102123227099003)(10067099003)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WjhBa3VFTTY4Y2RSMXBBcjc1L2ppUGRqdkxZOU55VnpNOEpVOEtHZmt1VE1T?=
 =?utf-8?B?ZWRnSmptZDYyLzhmWktOR1J5ek95eTdPQ1I1bnVFcytDRUE1TnVtTk5IUTRs?=
 =?utf-8?B?anFGRCtnTjN6TW01TVVXYXZJSWM5YnlUa3pNOHhSNGEvVHZ6bEh1UGRaSGI0?=
 =?utf-8?B?clN0ME8zTWdOM0h2YVNMc09acEhRaUdlZDRWRWdJWFV4enI0c1V4VlEybEJW?=
 =?utf-8?B?S2lFLzliWXRhYm9FREJja2xpb1NkREJxaUFkRmQrNUkzdkl6Nkwxdk5IVGo1?=
 =?utf-8?B?V0ZBQmxpRS83Y0JnbkFuNzI3OWpjYU15cXAvUDBRN2tDS202czRQbmFUT0Yw?=
 =?utf-8?B?N0pybVJjVGI4L1RlTUxCMUsxMkI4c09rVlp6STh1V1dScDFLZnFKem01cUdv?=
 =?utf-8?B?M1lYcUN3b290RS9ic2lUcURKR1BJSE1OQzZFTGUrQzRiRkM5WlhXaHFWQkRH?=
 =?utf-8?B?c2tNVkl3Q2VjYWFXdk45TzFvWno2VnB2RVJOTGtZQ2lFdDF4UkRueUxlNHJ4?=
 =?utf-8?B?MTV3TEY5dDQ0QlFWZGx5TjVmN21qNEtBbXhJdk8vd21NT2dRUWlBSVhZemVM?=
 =?utf-8?B?aWsyei80bW5xbjBLK2pDK3FmQnF1YmNkQnhiRkdqNGZoTlBTTU9KeE9hRjll?=
 =?utf-8?B?U2h2M3ZveXNtYXZqT1Y2QkFIcGdVcTN5dHJyUEJTVGU0OUtDNHVpblZ0dHc3?=
 =?utf-8?B?S2Z0M3VSY1JUUkJmREt2NlpQcm03NkR5T0VGTDl4TjJYekRablo4SnlXNFVt?=
 =?utf-8?B?cTM2K1Q0b04wbVRyRnBlb0ZRWXRXTXZwUnU4bk1rWEw0cWcyeUNzSkN2Zmt6?=
 =?utf-8?B?M3pqc1doNDltZlU2RVh5TGVxeEQyNkZCK0V1dyt1KzVqa2ZjOTJ6YzZPV2tC?=
 =?utf-8?B?U25KR0N5ckxOUS9SQmNtWUljZWF4UkxSbjVsQlZzNnBaN0NKdTVLNHk3T2pE?=
 =?utf-8?B?ZkdwcXdCRUdjSlVnRWRkdEhWL2o5SkhQUVFML3h2V2hOazVSMkVzVzdKcXFI?=
 =?utf-8?B?eHVOOGoxalNBbDZYQU4rZ2J4bnQ3bTNtWDJRMEI1cG0wZnBoUnRVdHRpZFFx?=
 =?utf-8?B?ZmY0THVxVVN1RG5lOEszVysvb040VTRaeDU4elRpN08xZS83b1ZkdklCbncx?=
 =?utf-8?B?Ui9jdk1ZL3dHWFJTVmhoUS9ObEZhejlJYjJZR3kxVlUwSTQrTmNhVlJiOSty?=
 =?utf-8?B?UTdDSWppNEptRGx0U3dvRUpLRWNCN2tZV0NjdUVwUHVYMFdVZ0RTM0VIWTN3?=
 =?utf-8?B?dDhqYmVWMm1mVnU3NCtVdXZTKzBSWmdOQmpCQnJRK044V0kzZTFQeWZoRWZu?=
 =?utf-8?B?dGRlMGsxanRJVFUxOUY4bmdYMCt3YkliVkpOSG5BOExJQ3h6YlJ2bWhta2ZD?=
 =?utf-8?B?dWIwYTVkaFhNKzh5a3F1cEVaMzcxY3F5UG1JYlRKN29YWFlXTExmZEpIVmFm?=
 =?utf-8?B?TWRxOVEwL0QxZUJ3WStEWmJYd2hWRWdXaDBIb05ESjdsQnViRm5vejFGSTlv?=
 =?utf-8?B?K2JqM0NYWUtlbVFWQ3ZUY1g4MFFZbGxvcGJRVHJncE5ac0c3c3dhaFFac05U?=
 =?utf-8?B?TkM2eXpMVlBGTGZmTm1VTHppLzJRYm5DelZnbU5seGNvRC95dFFmclJIS1ZG?=
 =?utf-8?B?R1FoSTRZUHJsN2krWW0xV0htQjNtUHE2d2FzYXZKbkF0Y3B0VHRFYUExNmFa?=
 =?utf-8?B?SjEyWis0RFl0bStjeXJKb09FQXhjb1pGdHRGeC94Q0VOcjJ0SWE0OWxjS0lW?=
 =?utf-8?B?V3RGREJkQ0JSblU0aGJVbm9uSDhaQ0tObFRQR3hDdCtlZG1zZ3F5ek9UQmdJ?=
 =?utf-8?B?NktLQ2RNQWYrOGZPNVpxTGZXRW5BTkpDc1dDa25uUm41VXFQOWNvT1p1QW9X?=
 =?utf-8?B?V0EzU0Z0WWhzeHQxd0svWElwOVNGeE9KMEZ0RWFpK2pUN2tjVEphT2J1emhL?=
 =?utf-8?B?N3lJdTR2Nks3MkdZeUFEWG5tMm4vWEhUYTNlREhHTGZobHdWakJET0NSc250?=
 =?utf-8?B?RXk2UVIxVWMycVZRTmUvSjNGdmhqSlNMNVhZQi9XZHdMdHJ2cHUvNk50Ly9a?=
 =?utf-8?B?UW9VUFJORE1CQ3RPbDV4cmY3WGlDOHlDOGswU0ZuODE5TEIvT3JhVE9wQ0g0?=
 =?utf-8?B?WmlTQVZtVTZ5ZStoSTgxdG9YZU5EdnJiaGJWOFpCbVZvaGN6TW05L2FJczNt?=
 =?utf-8?B?eGgyN0pXeTNmTHFqRzBhR2VPMW02YVU0ZTg2S2xGai96SFlXSWNsY3cxNGx4?=
 =?utf-8?B?dTZ6d3k3My8xdW5DT0NQY1NsK3hCNlZiNGxOaWpSbnpUYVFaOWhHWDF6bHY2?=
 =?utf-8?B?VDhiSjJYekxHYmNycjkwQS8weitSQ3owZXFpN3o4RWs0em9YVHNMQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a98c09d-7298-4958-a270-08df5a5617f4
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:49:52.6890
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SY5U3tPXfz5UeSdqWpE0ab7Rzbe9KUU0aq710xNcBv0kRZNa7JK7RpUrEe/0b8OqDuaRAmwABBOBPxvYcKU1bg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4178



On 12/14/26 11:31, Shyam Sundar S K wrote:
> AMD Ryzen platforms implement the AMD Overclocking (AOD) interface in the
> platform firmware and expose it through a WMI device. On Windows, this
> interface is used by AMD Ryzen Master to change settings like the CPU
> power and current limits.
> 
> This series adds a driver for this WMI device. This is an initial version
> of the driver that exposes a small set of settings through the firmware
> attributes class, in /sys/class/firmware-attributes/amd-wmi-aod/:
> 
>   - PPT, TDC and EDC limits along with their supported range and step size
>   - SMT enable
>   - current memory clock (read-only)
> 
> The firmware applies new values on the next reboot and does not report
> the active PPT, TDC and EDC limits, so their current_value is write-only.
> 
> AOD and HSMP both touch the socket power limit, but at different levels.
> AOD changes the firmware setup option (the PBO PPT limit), which is stored
> and applies on the next boot. HSMP changes the runtime limit in the SMU,
> which takes effect immediately and is lost on reboot. This driver only
> deals with the former.
> 
> The firmware supports many more commands, and more settings can be added
> as needed. For debugging and platform bring-up, what the firmware reports
> for all commands can be read through debugfs, and any command can be
> applied through the debug_cmd attribute when the driver is loaded with
> the debug_support module parameter.
> 
> Patch 1 allows a write-only current_value in the firmware attributes
> class ABI, patch 2 adds the driver with the firmware attributes, patch 3
> adds the read-only debugfs interface, patch 4 adds debug_cmd and patch 5
> documents the WMI interface.
> 
> The new drivers/platform/x86/amd/wmi/ directory is meant to collect the
> AMD WMI drivers over time, along the lines of drivers/platform/x86/lenovo/:
> 
>   - one driver per WMI GUID, with its own Kconfig symbol
>   - aod.c (this series) is the first driver in this directory
>   - amd_halo_led.c would move here later as a separate series
>   - shared code goes into a common helper file once there is a real user
>     for it
> 
> ---
> v3:
>   The WMI handling, value checks and setting detection are unchanged from
>   v2, only the way the values are exposed changed. Most of the diff in
>   aod.c is v2 code moved to the kobject callbacks, the new code is the
>   firmware attributes registration, the cmds/ directories and the
>   debug_support check.
> 
>   - Expose the settings through the firmware attributes class instead of
>     attributes of the WMI device. Names, units and value checks are the
>     same as in v2
>   - Make all debugfs files read-only: replace get_dvalues and
>     get_minmax_stepping with cmds/<command id>/minmax and
>     cmds/<command id>/dvalues, drop run_command. Writable debugfs files
>     cannot be used when the kernel is locked down
>   - Allow a write-only current_value in the firmware attributes class ABI
>     (new patch 1)
>   - Document the attributes in amd-wmi-aod.rst instead of the class ABI
>   - Add the debug_cmd firmware attribute for raw commands, only with the
>     debug_support module parameter (new patch 4)
>   - Rebase on pdx86 for-next
> 
> v2: https://lore.kernel.org/all/20261118153523.3627870-1-Shyam-sundar.S-k@amd.com/
> v1: https://lore.kernel.org/all/20261010190543.563161-1-Shyam-sundar.S-k@amd.com/
> 
> Shyam Sundar S K (5):
>    Documentation/ABI: sysfs-class-firmware-attributes: Allow write-only
>      current_value
>    platform/x86/amd/wmi: Add AMD Overclocking (AOD) WMI driver
>    platform/x86/amd/wmi: aod: Add read-only debugfs interface
>    platform/x86/amd/wmi: aod: Add debug_cmd for raw AOD commands
>    platform/x86/amd/wmi: aod: Document the WMI interface
> 
>   .../testing/sysfs-class-firmware-attributes   |    5 +
>   Documentation/wmi/devices/amd-wmi-aod.rst     |  458 +++++++
>   MAINTAINERS                                   |    7 +
>   drivers/platform/x86/amd/Kconfig              |    1 +
>   drivers/platform/x86/amd/Makefile             |    1 +
>   drivers/platform/x86/amd/wmi/Kconfig          |   21 +
>   drivers/platform/x86/amd/wmi/Makefile         |    8 +
>   drivers/platform/x86/amd/wmi/aod.c            | 1088 +++++++++++++++++
>   8 files changed, 1589 insertions(+)
>   create mode 100644 Documentation/wmi/devices/amd-wmi-aod.rst
>   create mode 100644 drivers/platform/x86/amd/wmi/Kconfig
>   create mode 100644 drivers/platform/x86/amd/wmi/Makefile
>   create mode 100644 drivers/platform/x86/amd/wmi/aod.c
> 
> 
> base-commit: 08682ae9f796869bd78bb579e5b56d05ff2aca34

I do like the firmware-attributes interface better for this.  Existing 
tooling should be able to then change the knobs that we know about.
