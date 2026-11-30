Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796013173;
	b=2ZBEUWBnur/qBtSJpAzNkYb0S87qSpEhS6r35+HGPMM3QSn1AkuPp6NW0VdNszoX4mNo
	 /25IVYAtv9rlvhIgWJJOzh0fmWTX0GxTRxpSuQUeXM8QpeTiVx7Qvsq5Ut0dFjaDmul2G
	 2ok3JUg65kaH33xw1sJmzRNTMe6FWIUDQv+EoL+0cpf9nPC0avDXaq9zcpHlt5DibcD6T
	 TirVCwqn86wb7OxXMef67Ybyg4EzD0G5vgp9j+8hHMn/Vtes7ptZllHzD5pTxZWvos6qU
	 2+J9VmBqAraDJb75CqATaGxzm8JDhpDJk4CbFsnCMFnvQXZlaJRfZMzt51vxFTR0H5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013173;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=JjNMX0g9Vr6cq9jpe3tugLTkaiKvaNMdTMU1AmAMAFk=;
	b=4EFNWY/mpdpWD9WbrNwdJdv2Wrhv76I+Ry9VdDQRrDzCuZH0WAgXcMNc0VPVJL8kdjeC
	 PB45f3BcdaqzzJ/wFQDTBOxGJPnqli00ayRcskJOIREZZLHumoBYALwlIw8cqfak37VFs
	 2sVe6tAr5UHUXdhI5wou3lpJ8GVTCR57Np16sYhiNDrwXIZzYI1pzUTrCcFQmIX4uX4jx
	 JYFY1XldnkVzckG5Lho3Qs4xzXght9GQ+w4UO2OqmABe/43Diz38TxhKXgfFNcD3WZQsM
	 TtwmAanM6djSU3tvZhUbwv+7MzNMP3OIxCGwTIOTc99ZfsLEQnb7SPUK1GDZ1Ha/pxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hx6gcEij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.45
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013045.outbound.protection.outlook.com [40.107.201.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABA1606A32E;
	Mon, 30 Nov 2026 04:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hx6gcEij
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywRk4SS43wVNfizBO9Ci3zunk4gegN2GveB2Yg4jHyV5acWgFk2k/TYiaKI+uu6loRFvTYtTQ4/vC/d7Ts/84UP5w5zFrMiWGGAalnr+FBmCME5orgbc5P9pODv0h8emh2nNrxbD8Ak0MdMOuIcx1u1Chj6VcpibW/sYSbVQWhIMe4/Gg5CE6qZGMXdx0k60U6g5Qrcae5F6Z+SfcbTKSS6FKFDY9AiGZBeVM1Hh2MrTvHTsFTdTnky1nw+C989J9WgJ4mEtwaJJukbbxuFaITQeYnywxYltYq+0pmVqTXi0t+H1YrDEI7Kgr+aFAVaU+PLjSaZjhZJ7gB3HLA7YSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JjNMX0g9Vr6cq9jpe3tugLTkaiKvaNMdTMU1AmAMAFk=;
 b=wIF0oi1MDigK0sVGsciwPQw33P7CSquRSQUPsrcRSruYeY/MDVgmJefQ6caZoKfQAgT2lI8o6R8LM6utaGc+GsNVREseO1RMG8Bw1SCU0gVsZ1ltp2yiG1/NWP+HObd0b4uub44SDTrqGMHW5g4p7AcpeQ0gcnREheSWN7CNrqHVyKpTOSpG5ZW2MzNBWcygstHmGVddF1Ac0TyeHHUczCRnhMv5C4mtjNo4kuJ2D6SEZxoOi/jjyGKoSp6wrHrbXhDb6Ass89+o4gbUG9cI06quihT6k/KQfOsLxvfOa00e8KpQ+uP+pPZwHUZodC/7ZQNXCEVwipGJ7LfByjlHFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JjNMX0g9Vr6cq9jpe3tugLTkaiKvaNMdTMU1AmAMAFk=;
 b=hx6gcEijEvZriJVvQPDvPiKgmASgxxzmqeIEPLPWnCt7Bsn8hOYW5Q67QbbMBbNTgKN07loSJl24YSiHsjHBNQu3bn2lqguT0tGjbPHxB0dtcIq7ozS+g9KpXo+Xs463MtasYHqTPfLFM1DGNkDCcdFKJtJCRrBQCJT+CyWRlyHastHd5wB0aXmCk33xFM5DU54/u0Gr9fjnnLauJyeyOzp1Raoj2YuSjqayBQSbIVFIpu5WV2oCuRk7HXlUYsJug89D8trX2mcxbOpLyMjDvjDFs2X2gKFiC7YP6itrWYN2j0bsyo3i6meorWgv6NmBTlNdMHbwYK810+8Dhl2ZGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5102.namprd12.prod.outlook.com (2603:10b6:5:391::21)
 by SN7PR12MB8436.namprd12.prod.outlook.com (2603:10b6:806:2e3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 04:32:50 +0000
Received: from DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4]) by DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:32:50 +0000
From: David Cemin <dcemin@nvidia.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	W_Armin@gmx.de
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] platform: lenovo: move the architecture independent WMI drivers out of x86
Date: Sun, 29 Nov 2026 20:32:43 -0800
Message-ID: <20261130043245.758932-2-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130043245.758932-1-dcemin@nvidia.com>
References: <20261121033322.974635-1-dcemin@nvidia.com>
 <20261130043245.758932-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DS7PR07CA0002.namprd07.prod.outlook.com
 (2603:10b6:5:3af::8) To DM4PR12MB5102.namprd12.prod.outlook.com
 (2603:10b6:5:391::21)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5102:EE_|SN7PR12MB8436:EE_
X-MS-Office365-Filtering-Correlation-Id: 39d46703-cf34-469e-e1f6-08df4e9afdb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	GImRuS3onq8q1OqdolxcsK2TNqybq8OPTD948WmfPARQtQtOTaTbsfIayTDPeUyEwINhnZ364mVSsjCyOmjbUYQLmi8z5UUeBn+d+lCRrRFLMRpmCWFwLXtKuK1hS4oEmdBxktHwdKDvp0LygvPej95kAmnv7DCRcHUFvUm+m7tMAsOVgREaF2BEpu9a15OFihKtqxsGFGdeUqB8OPvOGtMYtL6JtTBixfgMOif6W0YBR2ukuUBQpg9wbmI1UKYr4wURj54MGhVIW1IuxtsEbl+7GIb+DsAA9YX/T+DmdpzVeBEcx8G3seZD7K6ecgxA7k2ySkeqBIGLNigP2FZC2q11h05mE1QWvNlD332GSWPxWtvtUzQAsuJPQ8ONjtRVkzs+p/ZD7QJGVATpxGCU+i9JyL2ALPQNoAo8CcuvKNLFcXqK1ahwTH6uFA+iN+TgInpOm7CfKJIzAwoeL/dx9UTPtQ3fcErMLEvqIhTgNTN7AwNIT7ShCEGO/epztTvYJeEmsQJ8IF5lOyL8LMtWAa0T0iIN0ab95w1TwZ661lW+GmktcTK/qNBdxyrXKGxbJpFEHiHUWRKyjyWJfuu0lxM6vGovjPdV2OqmYoVXGN9x0CXiMBGt1fNvxgVAypCIrWWIQbr3DltjBhoPgRY0LfQznoEVB01rpHP0jWN8LQ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5102.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Q4iGYHfsxlMCLurXSgQf5B0D0oV4o/9Z9AvbUhJgRftMhEMLku5a/urQDz0H?=
 =?us-ascii?Q?ejYTZBLJavwNN/kaa3WDESjrm4s9fGVF28g2vJrafAu6s+5svaAEKHu3xQnT?=
 =?us-ascii?Q?YfhGZK9wbHwFxr95Je12mt5B2HevIvE85p/DVZNdxphHP0BOkgCVG0SlAxFb?=
 =?us-ascii?Q?Z1p4P4XxDnvwCWonK03otif6t6OyImFe0RtDegydoGyiOht9z6nnBJf1q870?=
 =?us-ascii?Q?RKg1qqP5fpRvBZLxYWHi6TvUjODT1SJ30XODoH4tHhY0G5LG7D6+KKK3bnVf?=
 =?us-ascii?Q?qLnCyrgQpZ2XD8qxdqUIik/kPv9U6qlOjVT6snBPsbkXt69QRFt0QgQMQn86?=
 =?us-ascii?Q?V5AV82HuPAtWcpok8qsSBskyBSU0FrXLBKSpsz8xWg8GonsQqza8abnyUwDE?=
 =?us-ascii?Q?MvAoXOSgm4gRrJkIJ6SKjfNZgm9Q6ifW84uLAfDwvSxnSByV5HR43hFHmZVj?=
 =?us-ascii?Q?sGEQ2uU+1y1a58hSObJ8gedet8D9OSz3cJ3SkPo/8TvEWLAlzB8V2XP2mhmp?=
 =?us-ascii?Q?FynB1zP+kAtWUOK+OlHTo4/R7GawcZKkL5H8wcyjBDxOafQYP6U8Ww2IsanI?=
 =?us-ascii?Q?/H3fcmHjBsUwRs2ynmnTus/UiGeGb5mF5XxIv4PzzsoRLRm0Xj08LlJj/zkk?=
 =?us-ascii?Q?z3IVT+erCxZBV6+VhdP+S+SqdA+W6ggNXsTvLo33270OSNM04FgPHzfJVyPk?=
 =?us-ascii?Q?djuOOY3/6+z51GmY4kBY5iJ3z7oEMjBUU9dza5hPWlEMDwf3hg0eQ/UqIzaC?=
 =?us-ascii?Q?EZLTqCnM8eFMhZxva6Tv6O63S1/rVx9btCmdbGxWc/hzUx+MMXdmwCmDisAJ?=
 =?us-ascii?Q?edO5XW20NxDmmdI4Qb1zHO5AOND4ExuQJpaE3IwiUdVGaB7kD2U+Gni0+/Lz?=
 =?us-ascii?Q?iq18Nnsrb3FVTsgT7jkPg1thb4PhP6DmTz9SXej98PgrI3Vl/1a2ql674+DQ?=
 =?us-ascii?Q?6stIUNGVtjoWLHNYB1LCeDepfJUgzy45NKkhJnidWxPw7bqxIAg2KEtMzhUK?=
 =?us-ascii?Q?SqbqIRyHznSdPERUl3UOIb0NmqicaR9l5JVk6yl9wL+A+AeB5YWAjNtiw8u5?=
 =?us-ascii?Q?8JE+YMbbkShuEUMc4FGfrE+o2oHK4Ow196IpErRWHnrsQMGXb3yOzxtRJEUc?=
 =?us-ascii?Q?Q5hpq0xJy47OiUkWV+RKLXFF0N2Y8t/A4PFRFGyH/4UwpWcqdW+q6aWaWdh+?=
 =?us-ascii?Q?XVeCy3jdoulucNT6ySf3ehEf5OONc/FJDNqgolw2gRIVAcaXrO5oipXUpTfh?=
 =?us-ascii?Q?w/zHO0SXJmI5z032QwLDUcefe1q86+0tsT6X1DRWcdXZSOetbXqkQx/VWWbW?=
 =?us-ascii?Q?FGGtY++VQitG8pku9zwWHv7do29HVfuWuQvyGt13qv4IsdXG/cKNKTYh4Gyk?=
 =?us-ascii?Q?8CHagxbiG6gqCGuSSE1V0w3ASSIC3edp+5SdhIfbX1W7SDAU3cXhfP2kA1Qh?=
 =?us-ascii?Q?8Mnkj6Ss4ivV6qxFthj3UtbUqwLgVv01AWAd0uYnytOrjIYGeeoQnm13e0EI?=
 =?us-ascii?Q?6mZOgwv4K98SBysWwhGSF1UUxCd6ZSuf+vtzPQDTqtzzckD8on21aQCz16lI?=
 =?us-ascii?Q?C0OlfB9pJAQtsGurFipkaa4sKfgg2U+Q4B2j1wktT1+FuP5d6n0L0/bFrnkV?=
 =?us-ascii?Q?rq0RJ0iN0TmDe+X6nCAbO/TevXTKAvjPHtFsGraMkIA0cmxd8rDoMXeZOkYP?=
 =?us-ascii?Q?ngyqgZkG+SyE+ZIEbf98anm5tFCPZIW1wjavbz56q6BlxUYSveJYp1JstPLe?=
 =?us-ascii?Q?nwv2CngifQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39d46703-cf34-469e-e1f6-08df4e9afdb6
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5102.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:32:49.9609
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3f4n1wdRhFnJ+xL+OBj3kDxO+162EmbML3asqotpJLdyuWWJ/SG+7wGjZvQy409YIAcKt3BQvkzN6z7NycP6yA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8436

The Lenovo WMI drivers (events, helpers, capability data, GameZone,
Other Mode, hotkey utilities and camera button) contain no x86 specific
code: they talk to firmware through the ACPI-WMI core only. They live
under drivers/platform/x86 because that is where Lenovo drivers were
collected, and X86_PLATFORM_DEVICES keeps them off every other
architecture.

Lenovo now ships ACPI based arm64 laptops whose firmware exposes the
same WMI GUIDs (the Fn key events, the mic mute LED method, GameZone and
Other Mode). Give these drivers an architecture independent home,
drivers/platform/lenovo, following the layout of drivers/platform/surface
which exists for the same reason, so they can be built wherever the WMI
core is available. ideapad-laptop, thinkpad_acpi, think-lmi, yogabook and
the Yoga Tablet drivers stay under x86: they depend on i8042, port I/O or
x86 only ACPI devices.

Pure code motion: the files, their Kconfig entries and the module naming
scheme are unchanged. MAINTAINERS entries are updated for the new paths.

Signed-off-by: David Cemin <dcemin@nvidia.com>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Jackie Dong <xy-jackie@139.com>
Reviewed-by: Rong Zhang <i@rong.moe>
---
 MAINTAINERS                                   |  3 +-
 drivers/platform/Kconfig                      |  2 +
 drivers/platform/Makefile                     |  1 +
 drivers/platform/lenovo/Kconfig               | 87 +++++++++++++++++++
 drivers/platform/lenovo/Makefile              | 22 +++++
 .../platform/{x86 => }/lenovo/wmi-camera.c    |  0
 .../platform/{x86 => }/lenovo/wmi-capdata.c   |  0
 .../platform/{x86 => }/lenovo/wmi-capdata.h   |  0
 .../platform/{x86 => }/lenovo/wmi-events.c    |  0
 .../platform/{x86 => }/lenovo/wmi-events.h    |  0
 .../platform/{x86 => }/lenovo/wmi-gamezone.c  |  0
 .../platform/{x86 => }/lenovo/wmi-helpers.c   |  0
 .../platform/{x86 => }/lenovo/wmi-helpers.h   |  0
 .../{x86 => }/lenovo/wmi-hotkey-utilities.c   |  0
 drivers/platform/{x86 => }/lenovo/wmi-other.c |  0
 drivers/platform/x86/lenovo/Kconfig           | 67 --------------
 drivers/platform/x86/lenovo/Makefile          |  7 --
 17 files changed, 114 insertions(+), 75 deletions(-)
 create mode 100644 drivers/platform/lenovo/Kconfig
 create mode 100644 drivers/platform/lenovo/Makefile
 rename drivers/platform/{x86 => }/lenovo/wmi-camera.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-capdata.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-capdata.h (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-events.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-events.h (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-gamezone.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-helpers.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-helpers.h (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-hotkey-utilities.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-other.c (100%)

diff --git a/MAINTAINERS b/MAINTAINERS
index 056408bc086e..3b0ad5a3debe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15170,13 +15170,14 @@ L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/wmi/devices/lenovo-wmi-gamezone.rst
 F:	Documentation/wmi/devices/lenovo-wmi-other.rst
+F:	drivers/platform/lenovo/
 F:	drivers/platform/x86/lenovo/*
 
 LENOVO WMI HOTKEY UTILITIES DRIVER
 M:	Jackie Dong <xy-jackie@139.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
+F:	drivers/platform/lenovo/wmi-hotkey-utilities.c
 
 LENOVO HID drivers
 M:	Derek J. Clark <derekjohn.clark@gmail.com>
diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
index 312788f249c9..80b2b83b69e5 100644
--- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -15,6 +15,8 @@ source "drivers/platform/olpc/Kconfig"
 
 source "drivers/platform/surface/Kconfig"
 
+source "drivers/platform/lenovo/Kconfig"
+
 source "drivers/platform/x86/Kconfig"
 
 source "drivers/platform/arm64/Kconfig"
diff --git a/drivers/platform/Makefile b/drivers/platform/Makefile
index fa322e7f8716..0144f88ff6db 100644
--- a/drivers/platform/Makefile
+++ b/drivers/platform/Makefile
@@ -12,6 +12,7 @@ obj-$(CONFIG_GOLDFISH)		+= goldfish/
 obj-$(CONFIG_CHROME_PLATFORMS)	+= chrome/
 obj-$(CONFIG_CZNIC_PLATFORMS)	+= cznic/
 obj-$(CONFIG_SURFACE_PLATFORMS)	+= surface/
+obj-$(CONFIG_LENOVO_PLATFORMS)	+= lenovo/
 obj-$(CONFIG_ARM64_PLATFORM_DEVICES)	+= arm64/
 obj-$(CONFIG_BCM2835_VCHIQ)	+= raspberrypi/
 obj-$(CONFIG_ACPI_WMI)		+= wmi/
diff --git a/drivers/platform/lenovo/Kconfig b/drivers/platform/lenovo/Kconfig
new file mode 100644
index 000000000000..8222322ca671
--- /dev/null
+++ b/drivers/platform/lenovo/Kconfig
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Lenovo Platform-Specific Drivers
+#
+
+menuconfig LENOVO_PLATFORMS
+	bool "Lenovo Platform-Specific Device Drivers"
+	depends on ARM64 || X86 || COMPILE_TEST
+	default y if ARM64 || X86
+	help
+	  Say Y here to get to see options for platform-specific device drivers
+	  for Lenovo devices that do not depend on the CPU architecture, such
+	  as the ACPI-WMI based drivers used on both x86 and arm64 laptops.
+	  This option alone does not add any kernel code.
+
+	  If you say N, all options in this submenu will be skipped and disabled.
+
+if LENOVO_PLATFORMS
+
+config LENOVO_WMI_HELPERS
+	tristate
+	depends on ACPI_WMI
+
+config LENOVO_WMI_EVENTS
+	tristate
+	depends on ACPI_WMI
+
+config LENOVO_WMI_CAPDATA
+	tristate
+	depends on ACPI_WMI
+	depends on LENOVO_WMI_HELPERS
+
+config LENOVO_WMI_HOTKEY_UTILITIES
+	tristate "Lenovo Hotkey Utility WMI extras driver"
+	depends on ACPI_WMI
+	select NEW_LEDS
+	select LEDS_CLASS
+	imply IDEAPAD_LAPTOP
+	help
+	  This driver provides WMI support for Lenovo customized hotkeys function,
+	  such as LED control for audio/mic mute event for Ideapad, YOGA, XiaoXin,
+	  Gaming, ThinkBook and so on.
+
+config LENOVO_WMI_CAMERA
+	tristate "Lenovo WMI Camera Button driver"
+	depends on ACPI_WMI
+	depends on INPUT
+	help
+	  This driver provides support for Lenovo camera button. The Camera
+	  button is a GPIO device. This driver receives ACPI notifications when
+	  the camera button is switched on/off.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called lenovo-wmi-camera.
+
+config LENOVO_WMI_GAMEZONE
+	tristate "Lenovo GameZone WMI Driver"
+	depends on ACPI_WMI
+	depends on DMI
+	select ACPI_PLATFORM_PROFILE
+	select LENOVO_WMI_EVENTS
+	select LENOVO_WMI_HELPERS
+	help
+	  Say Y here if you have a WMI aware Lenovo Legion device and would like to use the
+	  platform-profile firmware interface to manage power usage.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called lenovo-wmi-gamezone.
+
+config LENOVO_WMI_TUNING
+	tristate "Lenovo Other Mode WMI Driver"
+	depends on ACPI_WMI
+	depends on ACPI_BATTERY
+	select HWMON
+	select FW_ATTR_CLASS
+	select LENOVO_WMI_CAPDATA
+	select LENOVO_WMI_EVENTS
+	select LENOVO_WMI_HELPERS
+	help
+	  Say Y here if you have a WMI aware Lenovo Legion device and would like to use the
+	  firmware_attributes API to control various tunable settings typically exposed by
+	  Lenovo software in Windows.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called lenovo-wmi-other.
+
+endif # LENOVO_PLATFORMS
diff --git a/drivers/platform/lenovo/Makefile b/drivers/platform/lenovo/Makefile
new file mode 100644
index 000000000000..1cac115dd735
--- /dev/null
+++ b/drivers/platform/lenovo/Makefile
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Makefile for linux/drivers/platform/lenovo
+# Lenovo Platform Specific Drivers (architecture independent)
+#
+
+lenovo-target-$(CONFIG_LENOVO_WMI_HELPERS)	+= wmi-helpers.o
+lenovo-target-$(CONFIG_LENOVO_WMI_EVENTS)	+= wmi-events.o
+lenovo-target-$(CONFIG_LENOVO_WMI_CAPDATA)	+= wmi-capdata.o
+lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
+lenovo-target-$(CONFIG_LENOVO_WMI_CAMERA)	+= wmi-camera.o
+lenovo-target-$(CONFIG_LENOVO_WMI_GAMEZONE)	+= wmi-gamezone.o
+lenovo-target-$(CONFIG_LENOVO_WMI_TUNING)	+= wmi-other.o
+
+# Add 'lenovo' prefix to each module listed in lenovo-target-*
+define LENOVO_OBJ_TARGET
+lenovo-$(1)-y := $(1).o
+obj-$(2) += lenovo-$(1).o
+endef
+
+$(foreach target, $(basename $(lenovo-target-y)), $(eval $(call LENOVO_OBJ_TARGET,$(target),y)))
+$(foreach target, $(basename $(lenovo-target-m)), $(eval $(call LENOVO_OBJ_TARGET,$(target),m)))
diff --git a/drivers/platform/x86/lenovo/wmi-camera.c b/drivers/platform/lenovo/wmi-camera.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-camera.c
rename to drivers/platform/lenovo/wmi-camera.c
diff --git a/drivers/platform/x86/lenovo/wmi-capdata.c b/drivers/platform/lenovo/wmi-capdata.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-capdata.c
rename to drivers/platform/lenovo/wmi-capdata.c
diff --git a/drivers/platform/x86/lenovo/wmi-capdata.h b/drivers/platform/lenovo/wmi-capdata.h
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-capdata.h
rename to drivers/platform/lenovo/wmi-capdata.h
diff --git a/drivers/platform/x86/lenovo/wmi-events.c b/drivers/platform/lenovo/wmi-events.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-events.c
rename to drivers/platform/lenovo/wmi-events.c
diff --git a/drivers/platform/x86/lenovo/wmi-events.h b/drivers/platform/lenovo/wmi-events.h
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-events.h
rename to drivers/platform/lenovo/wmi-events.h
diff --git a/drivers/platform/x86/lenovo/wmi-gamezone.c b/drivers/platform/lenovo/wmi-gamezone.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-gamezone.c
rename to drivers/platform/lenovo/wmi-gamezone.c
diff --git a/drivers/platform/x86/lenovo/wmi-helpers.c b/drivers/platform/lenovo/wmi-helpers.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-helpers.c
rename to drivers/platform/lenovo/wmi-helpers.c
diff --git a/drivers/platform/x86/lenovo/wmi-helpers.h b/drivers/platform/lenovo/wmi-helpers.h
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-helpers.h
rename to drivers/platform/lenovo/wmi-helpers.h
diff --git a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c b/drivers/platform/lenovo/wmi-hotkey-utilities.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
rename to drivers/platform/lenovo/wmi-hotkey-utilities.c
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/lenovo/wmi-other.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-other.c
rename to drivers/platform/lenovo/wmi-other.c
diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
index f16b09bab082..4d9a25d0e3b5 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -20,29 +20,6 @@ config IDEAPAD_LAPTOP
 	  This is a driver for Lenovo IdeaPad netbooks contains drivers for
 	  rfkill switch, hotkey, fan control and backlight control.
 
-config LENOVO_WMI_HOTKEY_UTILITIES
-	tristate "Lenovo Hotkey Utility WMI extras driver"
-	depends on ACPI_WMI
-	select NEW_LEDS
-	select LEDS_CLASS
-	imply IDEAPAD_LAPTOP
-	help
-	  This driver provides WMI support for Lenovo customized hotkeys function,
-	  such as LED control for audio/mic mute event for Ideapad, YOGA, XiaoXin,
-	  Gaming, ThinkBook and so on.
-
-config LENOVO_WMI_CAMERA
-	tristate "Lenovo WMI Camera Button driver"
-	depends on ACPI_WMI
-	depends on INPUT
-	help
-	  This driver provides support for Lenovo camera button. The Camera
-	  button is a GPIO device. This driver receives ACPI notifications when
-	  the camera button is switched on/off.
-
-	  To compile this driver as a module, choose M here: the module
-	  will be called lenovo-wmi-camera.
-
 config LENOVO_YB9_KBDOCK
 	tristate "Lenovo Yoga Book 9 keyboard dock detection"
 	depends on ACPI_WMI
@@ -248,47 +225,3 @@ config YT2_1380
 
 	  To compile this driver as a module, choose M here: the module will
 	  be called lenovo-yogabook.
-
-config LENOVO_WMI_CAPDATA
-	tristate
-	depends on ACPI_WMI
-	depends on LENOVO_WMI_HELPERS
-
-config LENOVO_WMI_EVENTS
-	tristate
-	depends on ACPI_WMI
-
-config LENOVO_WMI_HELPERS
-	tristate
-	depends on ACPI_WMI
-
-config LENOVO_WMI_GAMEZONE
-	tristate "Lenovo GameZone WMI Driver"
-	depends on ACPI_WMI
-	depends on DMI
-	select ACPI_PLATFORM_PROFILE
-	select LENOVO_WMI_EVENTS
-	select LENOVO_WMI_HELPERS
-	help
-	  Say Y here if you have a WMI aware Lenovo Legion device and would like to use the
-	  platform-profile firmware interface to manage power usage.
-
-	  To compile this driver as a module, choose M here: the module will
-	  be called lenovo-wmi-gamezone.
-
-config LENOVO_WMI_TUNING
-	tristate "Lenovo Other Mode WMI Driver"
-	depends on ACPI_WMI
-	depends on ACPI_BATTERY
-	select HWMON
-	select FW_ATTR_CLASS
-	select LENOVO_WMI_CAPDATA
-	select LENOVO_WMI_EVENTS
-	select LENOVO_WMI_HELPERS
-	help
-	  Say Y here if you have a WMI aware Lenovo Legion device and would like to use the
-	  firmware_attributes API to control various tunable settings typically exposed by
-	  Lenovo software in Windows.
-
-	  To compile this driver as a module, choose M here: the module will
-	  be called lenovo-wmi-other.
diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
index 12816d8d5e24..758c36cedee8 100644
--- a/drivers/platform/x86/lenovo/Makefile
+++ b/drivers/platform/x86/lenovo/Makefile
@@ -7,17 +7,10 @@ obj-$(CONFIG_IDEAPAD_LAPTOP)	+= ideapad-laptop.o
 obj-$(CONFIG_THINKPAD_LMI)	+= think-lmi.o
 obj-$(CONFIG_THINKPAD_ACPI)	+= thinkpad_acpi.o
 
-lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
 lenovo-target-$(CONFIG_LENOVO_YB9_KBDOCK)	+= yb9-kbdock.o
 lenovo-target-$(CONFIG_LENOVO_YMC)	+= ymc.o
 lenovo-target-$(CONFIG_YOGABOOK)	+= yogabook.o
 lenovo-target-$(CONFIG_YT2_1380)	+= yoga-tab2-pro-1380-fastcharger.o
-lenovo-target-$(CONFIG_LENOVO_WMI_CAMERA)	+= wmi-camera.o
-lenovo-target-$(CONFIG_LENOVO_WMI_CAPDATA)	+= wmi-capdata.o
-lenovo-target-$(CONFIG_LENOVO_WMI_EVENTS)	+= wmi-events.o
-lenovo-target-$(CONFIG_LENOVO_WMI_HELPERS)	+= wmi-helpers.o
-lenovo-target-$(CONFIG_LENOVO_WMI_GAMEZONE)	+= wmi-gamezone.o
-lenovo-target-$(CONFIG_LENOVO_WMI_TUNING)	+= wmi-other.o
 
 # Add 'lenovo' prefix to each module listed in lenovo-target-*
 define LENOVO_OBJ_TARGET
-- 
2.56.1

