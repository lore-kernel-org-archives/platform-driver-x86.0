Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075395;
	b=dXYuvm+mmwexSxS1RTZ3ETX6tfjECvTAUuqPsPPqQbPdEmt/EWDFx5oA2E5UEuA05EJZ
	 dUVZjHBuWsoae5NeCcXvJurXIUhgJtqQTBdwiJK4sXjyqtr2NlCftjKWRyQgPN2WJAGxC
	 Uf6zD+LBsylVWI1ew2Bm7cy3qhcLI2pmYtyLefWxaZ5XpTpPg/IleAp3ZRLpLARS7Uqc3
	 snW9B8jj/vtgvRfz49wBm2ljqxsDSa1Al8TJhrbe1MTosKBQA5h8D+f7oVI4dS+sRASH3
	 m4W68G4Rt86QDvrknucMvpXMZprANVR8kfSubr34LK2LFtKh0ssxpiLtFtI/Dv1CYIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075395;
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
	bh=0jAXxaRTse7wRWjd0XqLjNoQwOJHWt7VX5bc2QEJ29E=;
	b=HqwKnEJrSPvsg9cKusOPg9u+kjNIenJl+00ltUSQfJqXUm43oWJOjHcurwbGC9ri5t9W
	 as7gi8ajC4ag4FIWeqIwaUaoHWBM9Qcy0/Ej88u6d9X/HSNFMzFTYbT2CHj1T8cg+1p2C
	 Vy9hzVZoLQbjzvfsorFC9q7fccn+3GK9sOg8yZicjFL30HK6pxDlrtb2CccOhWVh1sKhQ
	 AnHIR6L63xdoO36v16PsZ7Mbx4/aFho4V2b2o9W0lpnV+J/9XvgcAipn/r+76arCsxVSY
	 fLCCxbrgxqm16xolu1Y5GpP9WOKh0Y4NNlfxSkt+j+nt9HLc+cGFkqMnn7JEfie4Ztg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OBfQiXPg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.49
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011049.outbound.protection.outlook.com [40.93.194.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA206606A327;
	Mon, 30 Nov 2026 21:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA206606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OBfQiXPg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=md0rxpPtdSFrX5qtMaZD69ruwMLPxtpox6PwuQoEI9gBl1K+gDpn7exmBnDVD1fKxLOyfdFuiiFPzahnnPMupayaW6x2YkdeFh3WUwzVIZOxPiit8iLAJQ/B57Hg3nmHn+/Krjb4o2Eja+/3aEDAmKb2bryaYRl0j51lY2V/beLrpLCpKWgYvNyDJwSEo9141RwZYXxxQLGyQHlj51p9tmHaUGxNGEfON0XMlRBN2sqIx2G7qm/XJd+jLtb+ZQjmtI6F2zaOTv7m470UfAaB371k4lHcrHHZsqwn0BoZSWXlwJF0TUhqDAjic5N6tdYSLu45iqbdomFmpz6hhVWqjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0jAXxaRTse7wRWjd0XqLjNoQwOJHWt7VX5bc2QEJ29E=;
 b=oyb1voYAqz9g6cwmueHBhTqgP7lhTFL/5dMgrbSYqW902K+tKgFhU30vCGO1ZE378k4TDrgHWYrrA3HGRHkS9TBpDdyQNPdQMHNfx/mbUao+ES7viLQPp5dFp/gXzENMk5Xf6mPdGV2wrb4od3SkKW9F1yQUnpl1CqGC5Tj2tQKIDe7/NaPFLNkYtooppVHD37a1eOm1BEOjCQQ69MuUMKboNaRIzNYtU2+zOy0Tqf9BXapGMsv+NM3JwjMNcMnebQ+VVnW27Rs4qgugCGE7hEzOmVaQQXQe/SSERec2MEiVQ3MJuLZ+gagkIOPILBP06ylTVNdZ+f+6I1jeaqpfPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0jAXxaRTse7wRWjd0XqLjNoQwOJHWt7VX5bc2QEJ29E=;
 b=OBfQiXPgj4e9dgvfuLIR79fP4Q8S+PyvEiKr5jo4uzvQxpINkn7NNDxa42BNm4pQp86BmhWzXVUjMXxEYid4vqg3hhOwhkFoeseguh8dIP0uQRnRNexrNwmmsOqQ+pB4AjphRc8ULcS3O6Px9Ak+R4A4xeDhbAXIkrYubHgRcr4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by CY1PR12MB9676.namprd12.prod.outlook.com (2603:10b6:930:104::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:49:51 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:49:51 +0000
Message-ID: <1d9bca11-0f0a-42a0-bcd7-fc912c6e0444@amd.com>
Date: Mon, 30 Nov 2026 15:49:47 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/10] platform: dell: Move out of x86 and support Dell
 XPS 16 Creator Edition
Content-Language: en-US
To: Brian Mak <bmak@nvidia.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
 Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
 Matthew Garrett <mjg59@srcf.ucam.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>,
 Armin Wolf <W_Armin@gmx.de>, Prasanth Ksr <prasanth.ksr@dell.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 "Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261123230905.13899-1-bmak@nvidia.com>
 <efd2b44c-9503-4b48-835c-75364069fa48@amd.com>
 <7a2e98b4-cee3-48eb-a885-d70f2eae2a41@nvidia.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <7a2e98b4-cee3-48eb-a885-d70f2eae2a41@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS7PR05CA0060.namprd05.prod.outlook.com
 (2603:10b6:8:2f::13) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|CY1PR12MB9676:EE_
X-MS-Office365-Filtering-Correlation-Id: 73aaa2bd-1a3b-40d1-8426-08df4f2bdc83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|6133799003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	vNYIKKo59RVmoxOa448Tg1mWI45YM2JePlwJVB11KwRDnR6xhk0C5FSpY0lw4STWHyYooO9E3tpZi4cl5mCy1g6EUQyAEGhmowN9HxXTEI5HOFSTSyDN4cnmpF0Cw7dOl36yzKXoMQjft8a4cDcFhgSaxQq43moPiIVRetd7clEbczNYtkO9KtVTYc7xWna/jUEcZ+AxhPgXPWZCjETQP5Y84bjG8u4hjzrs+ZQHVgyl58MeNn5fC2k4SF+FIooOTTpiwV5V1JgFfw+jItVIk9uL74le2v/CvOhyHnFsecsur+23yR4hqYuz/V8V+IiHMLNTHmFuVPMZB+OyQNjfZmNFO8AYHLP/e47S0Zb3nUiJZY65G7lZqMlEYCkkOKqMroDSQH8DoLbOOPHYDMOt0WlyVX0vFgr8hninSMhyGB4azbPvOGiLbR71s7m4OJXZbBvMwi/ozqn6kmqVzJjfx4wrwiAsFkGekIMCCpLCaZWhuJZ9Sf4efZn90PQfGmgHF1HNc86lAzV4pKJnpLXmgHbCSlqL0VvP2HvY8CU2t6fkR41OvnZoaqf6aKRABRpYITEXGVxqfFqLi2vOUrdKfU7u/GZzBQo5Byic0+gwOL67R8nrDYN79M742R0pYo0tEqi4jtxDXjwH6rA02m3g6xx3WgGllL9JTivjIniQ/ZI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(6133799003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MU1NSnliMUEvVWZzUVErby9aSC9ZRzdRbzVFbExEdXF6RVZORWZTVnhib2ti?=
 =?utf-8?B?TFpFRkk0a29IaGRZQzZ4K3UvWmpzZThvS3pVZ3FreEZ5b2xsNmJMVlBMZUtw?=
 =?utf-8?B?bkh5VTZuOVdNSmJtY1dCUDlRVFpLaHN2SnRiQmFFVjlUVzYrY1Rkc29EdUor?=
 =?utf-8?B?aDFMdlg0MTZHM2lReElSanpCQWRML2loNzRjMWFaNjc3YXBHWVNXS2hHNUcw?=
 =?utf-8?B?TkYxcEtMQXBDOW5hMVZPOER0eDQ5R0tQU2tqZEtOMU1QOVRlWVNNd3JsTFVp?=
 =?utf-8?B?ZTMxUC9tdHhMK0RRbHMzYlFwc2FGb1U3dkUyalZESmlOSWFHZkpFcXZ6QzlB?=
 =?utf-8?B?ZlVSd1lNVC8rT2ZlTE5XRm1zc0ptaWVJemdsOXFTdGFXMFA2NUNzUExSUVVj?=
 =?utf-8?B?V1N3UmpuTGtSL05ScWk3YWw4YjZUSlduU0pSQ3h6S1NrVzZMcTA0eFovb1ZP?=
 =?utf-8?B?aUpJMjloOEQ1WG9MODFYTk84aGJGd1VldGU4M01lbnRKcmp4ZTQ3ekNiczdm?=
 =?utf-8?B?UDJENkxLa3dhWGJNei9qOGhnM2ZGT3lHakxFbVpBazRIc29JUVRzdUJTU0gy?=
 =?utf-8?B?UEl1SWdzaVdUQlEyYklWT1U4S2xrd3NncExEL0tCTEpJRUZHbkRHQlY2KzJN?=
 =?utf-8?B?YkJGWnZrbVcybnFObmc3SzByb3Joc1Z4SGcyajVEQ1MvSUkwUGtwVWlLa1Mz?=
 =?utf-8?B?elQyUSsxR1lvbWUvTndLUFloMEpubWRDOXpIVytjZDN4QlZSenVsK2Rac3pv?=
 =?utf-8?B?eUhTNmxMQWNYWGtiYUhYTVNtR2E2VU0yVnBSQmc4L0ZESVk1bmcxM3NXd0RH?=
 =?utf-8?B?QzJReTBNdWx1SVUwd3NmRXBBSXBSSE9NZk1yN3QvZ1lrMVdXOEFMTklmNFlK?=
 =?utf-8?B?K3l4N1h2OEtkU3A3ZmIvN1pnd21nWENBM1pZLzFoZUVBZXgvZFhLRFRUWito?=
 =?utf-8?B?NTQ5SS90Q2ZiMmpJNUF6QXNOdjdSY2ZoV3lscFBkbHVVZzFnaWl4YzltSnl0?=
 =?utf-8?B?RFkxTllYZ3dDK2htWVpwUlNWNlg4NmJrYjZYRnRrT2JJVFA0SkQxNEZWSElM?=
 =?utf-8?B?bCtsU3NMa3F1MHBPKzg3RkIycXYxdmxkcHVnTDMxckk1bDdTM3JYTHhyK0wx?=
 =?utf-8?B?TGQrRVE4SzE3L1N2R1RzaG9DNFM4NVRQUmxvWWxVUFhvWTVwenNrN1BXM203?=
 =?utf-8?B?cHVuU1RpOG1yLzR5UUFiYkxkWW84NEQ4cDRxSW1Ha1FpaGRrVzFCMHhueVN3?=
 =?utf-8?B?NCsvMStIdm5jeE9TR2pBbllpSUZWcHQ2MW5MeG1qeEJHNzBBZXloZ1NtU0J4?=
 =?utf-8?B?OHRaSE1BdDRBOTd0UGdBQTVjOFdYbzIySVB3UGlGM3NqK0R2cjNud0FMN0Er?=
 =?utf-8?B?WXpuRlk0U2pLRGRHSENOS0dqR0JtTDRTZ1EwdEZOUlJRT3dGUWZaNkVGMVFC?=
 =?utf-8?B?WFduT1ZUT1lHYitSZFUrWmdXREFJK1BWc01oTUlFWEFzWEJSTVN2RGt5WDN0?=
 =?utf-8?B?NUpwZUlrVjZJcm1yeWRDL3JLTEpnNkcwY0NVaXZqbUdqS29vN2F5ZHE2dGxQ?=
 =?utf-8?B?aHhJUENWQWR3aDM5OFpQd1lXNllxNzM1TG1RdGZ1bmlwZmxLU1ZEZ1ZJbzdi?=
 =?utf-8?B?dEtocVkzRUlkWmNUcUdzZUtSNGhJbVpBMDM0ODZ1RXVvemRUU2VLWWtRSUxN?=
 =?utf-8?B?U0ErenUvVnBYa0Jjb2RMME1uWlRPWDNOcTlrTzhGblNzQndtb1FFQkoyT1Fa?=
 =?utf-8?B?NVRpcTEzcFBrWlJYZnF3Vno5WU1lN1J1Vk9CYTJVMDZtRFVYYTUwblBic0Yw?=
 =?utf-8?B?aHM5U2pxR1Jvc2s2SDJENExGZVRUUmR2bVpacUlUdHYxaFlYVVh2N012ZkF3?=
 =?utf-8?B?OW5TL2ZWRnc3Wk1QdjVLOFBvV1BXMWZTZDFDL05ERTV1RHVYQ0pULzhaSGZX?=
 =?utf-8?B?b0l6UEFqS0hvUHNmWjhBYnlyYmdaZ0FFVXJHYnZRd0ppSC96eWk2M1ZRdVJa?=
 =?utf-8?B?YWJ1TUQxN01tRGFrRW9mUG9BRVc0SGRKaG1OV2M1TjhkMUxHT1VhdUZ2MVNS?=
 =?utf-8?B?V2dtVjNRK000MkR0WnBZN0RLTTFLczJUUmdXYXM3VmdodC9tTkZBQXBiNjFS?=
 =?utf-8?B?ejZTYkIvZjViYkFxSzVpSE9aS0tybVEwMG4yRlB3d0NrVURSelJqNWRtQTFz?=
 =?utf-8?B?UVB4ZVBMVzRxeTd2L3ByRitXZWV5UTc2aXlkalZGekkwdTFZZG53Yk5rbnhP?=
 =?utf-8?B?QjFNWXJpNDNxckI0N0F5ZndieGtETFpUUXM5WU5RNmpuWkRwZkNBelp6V2Rr?=
 =?utf-8?B?RFVjL0xuWW1Md0xsOGJOVG95UkEwZDVscWtFTEl3RklCSXJxNFp4dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73aaa2bd-1a3b-40d1-8426-08df4f2bdc83
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:49:51.5107
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e0mAdpx6zB8oVN1UrG2/0oZZq++tJlapZQbwAmZzB9ydMt9ptd9elUw14qly4uqVRB4CJVzfpMophjCcEu0BkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9676



On 11/30/26 15:46, Brian Mak wrote:
> On 11/30/26 13:14, Mario Limonciello wrote:
>> On 11/23/26 17:08, Brian Mak wrote:
>>> The Dell XPS 16 Creator Edition (DX16263) is an ARM64 laptop based on
>>> NVIDIA RTX Spark. Its firmware exposes the same ACPI-WMI and SMBIOS
>>> interfaces as Dell's x86 laptops, so existing Dell platform drivers
>>> apply to it as-is. Today, they live under drivers/platform/x86/ and are
>>> gated on X86_PLATFORM_DEVICES, so they can't be enabled on ARM64.
>>
>> They work as is?  How is that possible?  Is something emulating the SMI
>> and SMM mode?
> There are two backends: SMM and WMI. The SMM backend is x86-only and not
> used here. The firmware on the Dell XPS 16 Creator Edition handles the
> WMI calls with FF-A messages. This makes the necessary drivers, like
> dell-wmi, work mostly as-is (minor tweaks in subsequent patches).
> 
> Thanks,
> Brian

OK, but the dcdbas and rbu code is being moved too.  That shouldn't stay 
in drivers/platform/x86?
