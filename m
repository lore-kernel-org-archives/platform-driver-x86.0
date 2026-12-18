Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628534;
	b=IeBJ6hVT22IzU4X2kjWjCmJy4tznXkiT3bYrsTxT1WIhLXNIIir+7u8HqTQ4bfDSVUj/
	 ImKTlud23SVE0E3VLo0kgLoxFYfAvCFpzS1Pfg8vE7KaemLKt/TDvb2y8KS3UhogbbDBz
	 HfvSZKoYgcj2vhuRSNzxWiQsCp0tm0gFkZnEFzg0H2Hghdnb8u/GkesmVCWkcBFHOYFL5
	 2aEOBV0iiLSvc3VeY+SEzkEWYs76KVbanguQiN/GIQOzW/XqhN1b9O29t+fC8xHlJ2fUK
	 r0dQ3Yc/1TKVQAhI3PO93YDd9tpaNdEIRhW8p6jhVqV9t8lxCrWzKcTQdxqpsMMTd7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628534;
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
	bh=ZhJtQw8rPE/4R275CLckvYbwYuBMxPEuE5TiWWJJ17g=;
	b=Yy0tdLHIHD555ky4EZVHUfNhtHhInbjbFMdox/kTwFeB4VLtmRYgXnAS7TgFMe1Xic+H
	 twkihxX1v/Smmo8kmRr3R6xfos3dMprq9y4WrrgClXDPrZIjNKaXdXwGxEAyePI2Hsd3K
	 HpxTWKOKqvjoxPpEsaqQ1SsxeHC6HmIM0dq11u3NiTIpqNhTI6UHJ2rnIHSj3gPkVw4wP
	 k+6DzhlOjVQDZ2B7aRFUQoghPC0uNVcoKJLcdebYALz8PvG5jgIG83Ku0g9+7gTA3DXpk
	 P/HUL4j2l+mrx+imAoDM2KIhb6rWescMGtw6Yj7pYPRdpQryrtx5AdD/VtBfB8kGWNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hkt8407p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C49606A337;
	Fri, 18 Dec 2026 21:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C49606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hkt8407p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tftJUGXdTndux4BeVmXO60XdSgsa5B9lO7ehHe9XO6u9r6BoS0Ji2fqi87qWS16j3Fbh/g3M5XLcrlr7phg+PTqTQtx40JRZ9j51Ql6yLVuiRS8gcjqboykRBTlhk5CPHB3o4WA8LohWgac0jyvOur+a+4EYQI55E8j/GFy0aMpWVVWF6VRTF3cpA+ZiBKJgeHbeZEs2IdiboixIHmyxRJMm5iKgZ0byiE5btgQ9f9vgnS1QhhOMDgUXWb86uJVPCUF2mQk7gj3SaN1G6fhXpGIpAGzRN+pao1MOLyL+5TxHC0gV3/pBMNppztUhAU2PnkM19scasaXqD61XtshKnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZhJtQw8rPE/4R275CLckvYbwYuBMxPEuE5TiWWJJ17g=;
 b=QJsHOtyHcHR1MCQBKzr9E+J/ZGHhoW/slKbPihscOdsaIRf99+DyIoJihC8E55T+X9b6Ldyd++i76AP3Y9CJjedwoTgUg/5RMtJxd4200LtIL8Ma/qW53NPCqvjXoXs2tqoKGoLmq2olxYeB5XyihJB3/daySxPGuUjdjI/oR1qMugLXH1Nj8gxQOKhdlVwU2zYzFqYJwJ3prhOuaSsxR68jfbBG3+DTLiGtHiGS6f9kaMACYle33tTO6kgDgCWrKfLgCjU6E7tAQfBRdHbHHTq+xNUK+CSyD4Oze9ZZyGhsU/zjk/xKLmZW5JSnEdkPFsybTn0V4qs7mi0TYgxZlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZhJtQw8rPE/4R275CLckvYbwYuBMxPEuE5TiWWJJ17g=;
 b=hkt8407pgSBRZ6eWUsvJgM3P3OlybTRAPZYXM5zar9V5nMqq+Cdh+2XnUnUIJ1uaRqWhTpFfZRYVGj2HH9MaILMDTksdhibjNLf6MekISqRAlmXbtdfxT7jVLy7eXJt7AwRrKnUs2rLU8uXld8S0V807oskaapBHOaqWT6a9oNIdGxz4/BuUSvb8Mn4lmOAbHCSkHfVXQgihTQeur1f4hU4yi0UpWHOAgF7/1lrDAPEU+5+VfSUGGSiLB4Rgq29xukZ8Rb9ptUdplhx9gXZhuz6VfbACpF8w/jnwDWbq8lnoBh7Zg7cYuewdrztTzpDFn2JrZlFV0m7IK4YJ4AelfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CH1PPF4CBE7339A.namprd12.prod.outlook.com (2603:10b6:61f:fc00::60e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 21:15:24 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 21:15:24 +0000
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
Subject: [PATCH v7 1/4] platform: lenovo: move the architecture independent WMI drivers out of x86
Date: Fri, 18 Dec 2026 13:15:16 -0800
Message-ID: <20261218211519.1993558-2-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218211519.1993558-1-dcemin@nvidia.com>
References: <20261218211519.1993558-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0071.namprd05.prod.outlook.com
 (2603:10b6:a03:332::16) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|CH1PPF4CBE7339A:EE_
X-MS-Office365-Filtering-Correlation-Id: 595191df-efd9-4876-f83e-08df5d4c07fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|261026121527099003|261102123227099003|261009223027099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261021135927099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	bYiiWjy4Lf0avaALGeSr/rbxEt9c3avNvec+oiSJcn7MwVLJLgS79WNMxn1fHg369XQTsN7C2jD7fsNOJXT5NwbL2SxQQW3uU9jKSMf3ngGMZvnGtUCYwpWUxTYJgXYIuZHQS/3+T7b5R5Ej5LegzwadsWBbSw2qloz9Fxtn2H/aWVZ7J6tlyo2W298EPXOxKb4v6iwXX2sqL4Xc62cafonb1ct7dDqMISqhQ4s7uHigctT9tBFFlVK29uIK3+zU3+0BrYibWFTng8WIKy7Rb5S2hqBgMdnw0hRYYdcQHUTgylUFo+Q/N4FpXlKJ6/zZfSCa386NH5m8Mbbps0CtLykY5NCiFEpKWOw5ZpaqgGll1/Xu67yBroeiT2pkpRQ299MhyMrwoP2WmPKECp8rNTrLybVFXWhlQv/8VtKwT8XYWyuEO6H1POSdYyVxoSezl8S6sx+Ef8NruVZZw5lD1PtvphZMJNCA80otr9kf17+gLY+DKKdkXzfxZuq+np/OG7X++3Nsw8KRcZknLaW//8p8zHhpBf7IQ1WbjIlx31cnt1jvEAs1/IywbO4ObFrj74EFP2f574YhWDM0HPBOSInhzj+IfjTmgu3sPuAJW3N3zhnMUlE/eDkieGZO2M++59eRxwt5fPte8bwP8NcK2oz4Qv3uTSC5TMZjy0jFtys=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261021135927099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2e37QYgrZiC/u0f0n+mElAnjdJScdMA6NGiilRBl5q0Olu3N6uFHTt5Ks04N?=
 =?us-ascii?Q?gJfhIuvn9u9xYbb4oP3p+2DnvizP44T32APf8tbStkgzsJnNP6apPSOGAsqk?=
 =?us-ascii?Q?kCJt2j7he1Q73Zd0+DHCUjgV2JackjGySJa2Z0h46wUGlnGC7wF6s0dxA7/L?=
 =?us-ascii?Q?2OxQ84xzEKrNTPhAHTrPjC/yxxfQQfPHXBPaMSdjd2FM/Z+XTBaji1i/Rmb1?=
 =?us-ascii?Q?ogRIkVGzcmflItbUEudRG+x3gNoOa7COswWelKGKa6eFUAyXTuHWRdJBc2bf?=
 =?us-ascii?Q?wyewgNGWTE2T6EA3NhT4DdlEeCUxLktnLzJgi1SMMWyB9LJWBY2R9ZweiQG9?=
 =?us-ascii?Q?a50A50CDauEpx1NWnzvjU6iEJSN2d6ea1QmXGd+hq862t6Q23uHzLsBSkryJ?=
 =?us-ascii?Q?hen0d0AG7TwWb92UHPrNBrWPkPW2WSjfB6Cjk8nFjEqnU8Oa96JlZEWFdMg5?=
 =?us-ascii?Q?m0X51hH5bGPYaajjtPjAyMOPh+oECvPo2YXbb/q4Lx+LjilcmixDYYFW4lZV?=
 =?us-ascii?Q?bTW0yByLVlxxQOq3CE0rZGFbYXb8jyJARkpgRvEildPI9eZhmyWNVvjFGGdJ?=
 =?us-ascii?Q?pXfiO1Cm4HfHT1M8smjqZUKQEaja4Rq7/ynHVfa8SYp8e/RKBOq/t60T9Ft7?=
 =?us-ascii?Q?BvrRVLXtu1WPbjYurmJkQl4HhP3TOjwgBfJZ+/SppuOa3a632RA6zWs2qQnD?=
 =?us-ascii?Q?bLZ1zFsL501FrXBiP+cnIXzvKAbe6JIzezMsLwLsgCd+zgzls0txVrF/TXdy?=
 =?us-ascii?Q?0gHLk3mHvgOtWa9ddhVpMwQD2Fd2QGeNWcE4VZyH9wwV+h1IeUZrweM7qB/Z?=
 =?us-ascii?Q?YhvKkmfzbeW5nOICH9oMMav5dSZjKDr5IHmxDFy6dqADl6seLVkVNOyNq/RH?=
 =?us-ascii?Q?ygEzFvnUJBqoWauu0A6m1ASeETwp6hsDiSRVtctwVM1CEJLji1R9tpR0YdBj?=
 =?us-ascii?Q?MAfMno/p9wU+U3tVoYDkkFXZDNT8OkuABr3DgG3+RVF+LLryus6mw5vxUX6R?=
 =?us-ascii?Q?r0k/wmf1w98LH9IhxrswC411zHFcVrXyK2EW0+wy92IKaeikNV4C5WLE/eHo?=
 =?us-ascii?Q?G7P89+Xg56X7mzKzATnU99LvXCwq6/6kJn3X2rCMVVtgDahcd2cxInsDdy2v?=
 =?us-ascii?Q?kc/jgpmGWEMU54LDlzj+qgorjuBLHkhA8EIC3WKz9saKOFTyr1QegTpEM9n3?=
 =?us-ascii?Q?yggsTSA0poF+nqUY/V/DDVarVb9q45hD6gv8hwY6P9VAo2799nqsRTyF2r7T?=
 =?us-ascii?Q?LMpvwLbdZPrQz1cj5Xc4TqXg+gqJKm/p444es7GU4y9dCbloKqYLRsJJ29w9?=
 =?us-ascii?Q?KBn9yoOeQNJG23RRwXzgTUqxlM+qwBqlZvuYQi2XCi+K3QzN9JTOoaln+P0T?=
 =?us-ascii?Q?rvmkNzJWUVo8jQYdswp1/HQKgrCRxnjflgyAKDQgmVOXaM3JIsCHpOq3RR9i?=
 =?us-ascii?Q?UGl8XyXqsEX1QVEtQCUsnsQfpoWlKALk8pr1KYAdq6MJWXoqveqlmsNyLOAi?=
 =?us-ascii?Q?Lb22cpFz9AdNu9C+QO9w9JavaK4z4PoR3JFFFlKDtuqSPnAt5vkVu7IH/6WJ?=
 =?us-ascii?Q?Y5+Fs8GhwNrlkhSViDGOkaQLQXeO/3HZVnXwsRopoghhAfUMtLWmmWlL0Qok?=
 =?us-ascii?Q?BLHsDHTzguCYWtnzY2AYHq9SGYkoOMqfGziSPvVyQRFD+xqaOoHsHXV5Jxe8?=
 =?us-ascii?Q?sNyN/Q2ZVhROe//AXAh/z3pgTEsAUfcyLjULx/fJC+E0lmral7UZc6NmfEZq?=
 =?us-ascii?Q?Y7w1eii5Xg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 595191df-efd9-4876-f83e-08df5d4c07fd
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:15:24.4462
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8I7OyMAxepzqqKvUN3M6rrfE+GC78CdpTPdpP1TEZEIanGZqx4N9YeYMoLU6OFKE907mqrTIcVUqKMKenO5ERw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF4CBE7339A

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

lenovo-ymc stays under x86 because it depends on ideapad-laptop, but it
uses the events and helpers modules. Make it depend on LENOVO_PLATFORMS,
so that its selects of LENOVO_WMI_EVENTS and LENOVO_WMI_HELPERS cannot
bypass the new menu, and include the two headers from their new location.

Apart from that this is pure code motion: the files, their Kconfig
entries and the module naming scheme are unchanged. MAINTAINERS entries
are updated for the new paths.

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
 drivers/platform/x86/lenovo/Kconfig           | 68 +--------------
 drivers/platform/x86/lenovo/Makefile          |  7 --
 drivers/platform/x86/lenovo/ymc.c             |  4 +-
 18 files changed, 117 insertions(+), 77 deletions(-)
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
index 7545efddd014..1e4e516a9b08 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15178,13 +15178,14 @@ L:	platform-driver-x86@vger.kernel.org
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
index aa004b0e4406..6db1757baa52 100644
--- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -15,6 +15,8 @@ source "drivers/platform/olpc/Kconfig"
 
 source "drivers/platform/surface/Kconfig"
 
+source "drivers/platform/lenovo/Kconfig"
+
 source "drivers/platform/x86/Kconfig"
 
 source "drivers/platform/arm64/Kconfig"
diff --git a/drivers/platform/Makefile b/drivers/platform/Makefile
index 34e694e6da14..52d05b2301b7 100644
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
index fa1f1bc07dbf..9e4cc4850b3a 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -21,29 +21,6 @@ config IDEAPAD_LAPTOP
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
@@ -63,6 +40,7 @@ config LENOVO_YMC
 	depends on ACPI_WMI
 	depends on INPUT
 	depends on IDEAPAD_LAPTOP
+	depends on LENOVO_PLATFORMS
 	select INPUT_SPARSEKMAP
 	select LENOVO_WMI_EVENTS
 	select LENOVO_WMI_HELPERS
@@ -253,47 +231,3 @@ config YT2_1380
 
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
diff --git a/drivers/platform/x86/lenovo/ymc.c b/drivers/platform/x86/lenovo/ymc.c
index b2bb8ad9de0c..45d8c5956c51 100644
--- a/drivers/platform/x86/lenovo/ymc.c
+++ b/drivers/platform/x86/lenovo/ymc.c
@@ -20,8 +20,8 @@
 #include <linux/pm.h>
 #include <linux/wmi.h>
 #include "ideapad-laptop.h"
-#include "wmi-events.h"
-#include "wmi-helpers.h"
+#include "../../lenovo/wmi-events.h"
+#include "../../lenovo/wmi-helpers.h"
 
 #define LENOVO_YMC_QUERY_GUID	"09B0EE6E-C3FD-4243-8DA1-7911FF80BB8C"
 
-- 
2.56.1

