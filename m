Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797555162;
	b=mWLbXjZ9WSXHcfBXNKIFELZtjVI+JvXkf/pOwijPwK8W06c+byDaztrQBkVaVlTQq6yB
	 gsnDf8D/Hu4D5M4yyr4g0vawX+3e9JxXfM33WfpXl4dEcOYNUzQUx8hcIcftekwquiZ5G
	 v3qbGA6R95Y2djUD+4V4Nb1/0aecU63291YrmA22tAqQYE9PuRYnZgyuVxXBNXTyDOQmF
	 sTVdMWKLLBJRz2YZPsp1t1t4GCbsQROVZk7xTFBKLqhTEcu9/UArtAshlvoY4hB9CwlwX
	 04WDZior1kWL24otDVvUSf8blFuDxbczvbTqGEdWdD7L+o89awMgrUwPe484a5j7i/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555162;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=QfjPRsEHCZpR4CAyg8kkVS43IBb74T5af5Y7iXedSSw=;
	b=R7HxZ1PgU3ngXqfJ6CpP1kklF1rhoAGyDsMVdgne1EluxHLonVT7JZ8hbYPSJi30KpO0
	 34hmJzoOCbPeP0rwQ4K7ukuWnbN+K9tBLb8OhHeNSQG0tEv68jFkhvh4IUbTUnY1RbQnL
	 9cakh9bP0art55/PbXD/+rmY51hU6c2F+Mbo0nwc9kIiEeSmrplCs9PWZuszsYFF3l1zk
	 rIQcrrq8l7QQCFfvsZJFRNPNJrhMMQEhRPoUfRD3hcPEJucE2yssyueKi/RJVq5l/48+4
	 8sDTUM895g2z06Mdp3LcGwMBYVbVKp6YD/XC6XNI4JAdmW2OCZRaHzqkpQ0dhuBYnzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MFvbCVkM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.32
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31442606A31D;
	Fri, 18 Dec 2026 00:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31442606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MFvbCVkM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MCOQVpsbZpWNAJWypNTRJ15rN5vy8Br5dde1EZaExoaTqqQZRFpA/5AdEQCj2ZCgSRtGBcT8lNDRg7NaDueOJ7HvS624Ehtm+wzO4Vci6meFWZJHFG2DUJs7gTdTfw2wezhqlCw98YGAjH1NqfQYG58lZd3djbBWoFF5wd20NFl99rQdX8xdFPUYTIqEJlH+YyZoG96EKkq4ghsFgRigusnwKaCwzxdZaUUhK02RvqJvAwwg5PvE8bo1/egbYUuYYVS8Otu4zYwUuVrGmucvrhBOAMGSeALDzwd+0W7K5D6Y6mGRC+RBoiBXdFCan66wgHXNLjjoEbNTT/ElTMk7XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QfjPRsEHCZpR4CAyg8kkVS43IBb74T5af5Y7iXedSSw=;
 b=jaPcuXs5wD5239DCBqZZhvh6KnhQHYw72UH4nl/qxYAQ5acbawKuTRJuTjq7Nz3lbQPmApMzUyyrSiY00UU5w6w6HJKLgrR9atxhASXmGBrPkCeNoWun5OjeqigkWxk0DHCqKzzRxlaH9PHZWUx675+lDD/Sc1czaMQNhfFHZSbT+bSgb5R5ebUx0tC28w/+YVapR31ss3cqF5pXQU+Bhs58+zDJDK3CVQP3wyBGZyJOveL05ObSdQpAt0/pON43q1Gdz1P1cKkQzcTQXz1AGLKMPet59e5oG0qk7bSF/1YjRpRfJN2DgD+imKg9eLrDZqqP3QmZ0bl0EHJyF3of8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QfjPRsEHCZpR4CAyg8kkVS43IBb74T5af5Y7iXedSSw=;
 b=MFvbCVkMbTC+hHafhh0LXJgDTyClgox+60/fyaIGA+0udYVY0WFbtqoqH6uLKAj6EsqjsdpABL9niLHLmMk6YEIrgOktvzukU6ODwKcEfXZzL5FUJQLa3L4c0J/VSe8XEOQiKxe/AFsI6eqpYG+cqgG2L9rjIEy76Syej/E1oGlprc0pbZ/MaKxvWna19Z+71jMV5fKiz0fYKwSrfLUPsUJOiKLEqOFfmQdabDKr9WMQlaliytMqmJZoUS4caKXg3vwrFxkDkZDdOZJaz2CfcrA0s4wxc4cGuVPH1LsFp4Kl0PanjSRv7J4zTvixp5Qtl7eOvPvnSnVo//jE3Ew2wA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by DS0PR12MB8525.namprd12.prod.outlook.com (2603:10b6:8:159::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 00:52:34 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 00:52:34 +0000
From: David Cemin <dcemin@nvidia.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ciro.pedrini@gmail.com,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/4] platform: lenovo: architecture independent home for the Lenovo WMI drivers
Date: Thu, 17 Dec 2026 16:52:27 -0800
Message-ID: <20261218005230.1161361-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208003109.1218014-1-dcemin@nvidia.com>
References: <20261208003109.1218014-1-dcemin@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0055.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::30) To CH0PR12MB5089.namprd12.prod.outlook.com
 (2603:10b6:610:bc::8)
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|DS0PR12MB8525:EE_
X-MS-Office365-Filtering-Correlation-Id: 82a18a08-0856-46bc-a859-08df5ca1342f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|56012099006|11063799006|18002099003|22082099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8z2KZzFGXF0cr4kv7iTv/fCDjKvM/cqoYQvs14dIevR6RZWoU++GwAhqFtskHSrJV5Sv+HlhaBT5UHrKaKEHwQ4vhTVC+txxHqnuOHnSoYVM+eiBQZYUmzDHJw3zJWeQwjsKRKHnpysmYnuwwZGPEjR+tWXL6COBhAln4lEqi0NSSAaLsVAz1s58MlGftPntezdbNprjiFarffDXg7w1+lskiB8eBX5AveZbzWnUMbuIblJOhYe5xhpG0OMboS3bK0ukehACyBJFd5t3lXKvaV0lz9tks4Qu1A8zgonGSo+J643fjho8EbrJEVPnswvFndBPzrJiYkHZvYhscr8V+8EqiT3B4hMjefAKCwG9wqH2z1BagVeHnXoAV7sqHUvj9K1LabKxbdxt2YiHCBQGTPKySQ9o0s+mJaF7o73qbKrrCGwa2dgUjYDJnUeWT7irXWQnM7cvjiwMlIrPzjtjunlyoKpDoUmmTq+z0Ehz7sWc79J8gS+O7LrkQ+xYb8CR9RITNMVmSVhCZGFOv6kixbeWcaQxwNryBhsbU+1+6ODP1porP3zU1WSs9BziKGKKC5WN9rGPcZb3Jo31kfKFJ1f8O5zYLVbOeE2POZuQapHu6OKPvhDoW60bNR5R7r7F82YK7t5p3LLLEsuZ0yA4aNOWsbKLmwo3HOBKDVFovJs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(56012099006)(11063799006)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OHFXT3Z6NlpkQWVaMXgzL3k1bWUxelNkVzRpa1BiS0hnZFFGdk5DVG56VFlj?=
 =?utf-8?B?emI3T1NGRUZZbWVseUVBVWpoaVFLbFQ2VWZuZG11V1I0NmY1SkRYbGcrbEJs?=
 =?utf-8?B?T2phM1JYNmpZeXJwVkRkTDJ4M1VZN0d4VnJZVFFNWmI1VmUvL2lZOHArUVZh?=
 =?utf-8?B?dFo4OEhVOUsxRWo5U1V3UVNYTmpsVGRuOFZHZXhRVlFnZ2ZMTXhxMjdVQlo2?=
 =?utf-8?B?aWIzeVI3RXRQa0lSdW56ZjB5TDUvN1lQRjRrQUIxcTZQOXF1SXczZjV1YXpw?=
 =?utf-8?B?YXhvMUtJODg5OGx6enVzWE9vZXRkUzM5eEpCdndSZjU3dThWbjIxSFpKWXl3?=
 =?utf-8?B?QWdyOFdHSGoxRGE4ZzkveHFpbDRCbkE2dTh1SFVKZTJ6Sjhjd2JuWGRxbGZu?=
 =?utf-8?B?Kytzb0ROMFZXMTR0NnlJZk8zSXV3WDFBdjFabXcyME5SV0FZdHdyaVlvcjY3?=
 =?utf-8?B?Ri84T0lUM0QraS9Nc29tTXJEM1U2SjJwdXNubzBWclpCaTFXVzQ3T3cvNlhl?=
 =?utf-8?B?NjF3KzFqSkRadkwxaDE5aXoxQk9qSHcxSWZ0ODA4cEVtVzZiTG5GSFROaXN4?=
 =?utf-8?B?ZHZOUEQ3dExmVVk2Ujg5dlhFT2JIdnlXNlN0VEV1SmF6NjR6VnFneVIzK1FW?=
 =?utf-8?B?TVBkMVpRQURTNDhjaVFzK3NpQkFGdEl0b0FrL3hrMk9iMU11N2FFTHArbUcr?=
 =?utf-8?B?TVJYL1Q2YnBiM2VocisrZ05Yd3Y4WGs4bENLT0YxalZUY0VzcDRyT0VneEFX?=
 =?utf-8?B?a3JZdkJPMVk3Skh5cTRKRk10QTU0aER1SG9uSmo1dTNEMlorb0ZQOC9rMjFJ?=
 =?utf-8?B?VHFKYWFRcXZ6VWtZcmgxSFBpZmx3V044WDZ1V0dYS3lJcy9raitRWDJJSTQz?=
 =?utf-8?B?aWttb3BIWDE5azNuZ2hrOXlRNW5aTGFSUkZHelQrT01OSWYvS3YxTUdXdUhq?=
 =?utf-8?B?RTI5Q1MwZDd5YWRLK09mdjVRYVFwd1RVTTVaWVpMaWZCVGlrTWNiczhRd3h0?=
 =?utf-8?B?Nzc5cWJMa0dZOEVtRE1BYnFHNllEbXRqZHhIbUUxS3E1Rk02SnhJYVgwaE1N?=
 =?utf-8?B?a0xWOXlPclMrRWRISHkwWVlVb0FyU2MybmpycExLemFIZitHSHdENGVEVEc0?=
 =?utf-8?B?aFpURzUwZFZSUW1pN0tJb3BTMThXWVZVaU1NR2EvZzh4OFZ3M2tUUGc5aGNy?=
 =?utf-8?B?OUg0YmlYWXB1SjkzaXNDTFdVcWZiZGFJUkVPamtrQ1V5Nkx4VkJvU3lGWjRF?=
 =?utf-8?B?K1Y4eUgyWWJHeTNFMkdMc01HKzBCcW1XU2V1VlV5OU9EYVIyODE5c3d6ZWtB?=
 =?utf-8?B?dzA1ZDB6ODNJNWVuamlsUjlmTDIraWJSMGVUdE9Ed1RJcjVMUHJMbU85Qngr?=
 =?utf-8?B?K0MvK3ExL2NPSFlrVkludGNzQVFpR0k3bHIrQlAvY2RCTjJoOFVTbUMrWGdW?=
 =?utf-8?B?M0RHUXQ1cEdiTU1KWlh5d3VMS1JrK2pMQ1hVR2hYQUZWZHl1Q0lvTjJhT1Vt?=
 =?utf-8?B?YzR6ek1vYzFOZUtDd29MRWtpM09XNXNKYXhKMHJoZVYxaENqL1F0TmQxdi9n?=
 =?utf-8?B?VVdHU0VBTGRrZTlnNWNZWjFnR3BkV0lCem02bUViekVsem1QcFA4dkl1YXpJ?=
 =?utf-8?B?QWxpSTI2aWJQMjU4RXVYWjdXVzFoNDVQUndpcFQwYXdLQUZsMzR5OG5JRWlt?=
 =?utf-8?B?bUtCMExxQjNPMXRJOUNpMVpVU25xc2QvQlpHeFl6K3U5NHBod2pVKy9IRDFC?=
 =?utf-8?B?bE1mTWJwRkg2R0cvSnJuc0F6L1hqcnFBbmFmVDRFaFJRdTNqbS9oNjFnZTZU?=
 =?utf-8?B?Smhqc2pnU1FRU0NvUDBDZXRvdzNzbWRpR2tyUzVENWFucUgyc0JIREJjQ1RO?=
 =?utf-8?B?RmJycUZCMzZvQWVsdWJwVE82SE9xRFBJT0kzeU1HTC8ydlVsb3NUd0NSVjll?=
 =?utf-8?B?NXNhUEZTS3BlYkM3RHFKZ2xLNDZMb2MwdnFhSGpWNUwxT0liS3k2MCtEN082?=
 =?utf-8?B?TnJZRHI2VHlUakw5bnRpWEVzbGgxK0tTa1pJZ0xDZ2NoQktQL0NOZ2k2VWRH?=
 =?utf-8?B?S014RTZjVkNkOFFlMUo5UmxTS3J0OEd0Tm9wdjJMZC9XWEpDRUhrQytXYXM2?=
 =?utf-8?B?bS9mUFY2c1MrMHZac1FTSlU3cmljY1c3UVlwYzF3UW9iVGRCOFdlbmUxSERF?=
 =?utf-8?B?TVV2NWk0SWlWMnFRUHlBRkNJYWNETWZwYkhmdTlDcVBObUZkMzBWTlRoUnJU?=
 =?utf-8?B?enlialBoWlBWYlFzeXJmeXZVUkZIa3dCQjlCZmdPMXFNTk4zdUwzKzdDek9w?=
 =?utf-8?B?R3hIVDVlWVM5YmNRczd3WEgxMnVESk1NQ2x3elprUEkva2ZVUW1tUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82a18a08-0856-46bc-a859-08df5ca1342f
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:52:34.6385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DZ6HRio8Y2yvsswO3iYQuQwM7VK3cdBKC9FvlyLjFH8D+Jhggkg4D+4Re+cPu+loCl6rosF8Wxz4SC4RT7zN7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8525

Hi Ilpo,

A gentle ping on this series. v6 has the fix for the race that you
asked me to check on v5 2/4: the report was valid, and the event
handling is serialized with a mutex again.

Is there anything else you would like changed before it can go in? If
it no longer applies to review-ilpo-next, I will rebase and resend.

Thanks,
David
