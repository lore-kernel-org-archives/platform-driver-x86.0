Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689894;
	b=uzsYK3y6xI1OuD08GimaR2fAHBshF9eRWNGc+wm6tqtfX5b7hz20A0kbsLoPM5BLeLUn
	 8L9eqQ094tEEdBUUZbgoHKJVMjYteTEzZIR0JpNbj6CXyA8AWRH2s7kw4LmegPVVplWAb
	 cJK9uIxwzqORN7/cf+86fPvobjCXD1eP2r6X07SW/oS9RFnVEJWn0ciIMhOPl5uwxG2Id
	 g2WQ9++UWUydqp2A3bN5k6PtmfzpFYBmfsyk//Zh1SMnJcGcEFbd3X4vGNIYQRJqIR3j0
	 y5YJet+JuVmnXVLiE1eehvHB7/LZZa4YNSfsjQyk2NnJ5Ph9xUKKDGvECVfAtMzGVBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689894;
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
	bh=MNWgVq4pXRzMraUu+oRr22inacD89MUPcvPm6oLjsAQ=;
	b=4IRZgIcoKOaeJBbywpgjdbO+5ZD86C8u0xL03a+/QJs4OBjV+qg+XYbTjLRduSab/Fi2
	 K8USLZAmvYJhlYn4lsO7vTPAdNeJg22XeGxI8GCraxKTLUB8CRFykd2HdYmyyiQnaq6FA
	 oJRi2NfZAuE3AobrHNLnJOq6aq83DmIXLRILBQlZm4Isu7WxCDTu8js72DgMGB93YvxVe
	 xZMT5a/UKrX4vB+F15mXpJkBtZ8tLKgHwF4YtptQF7jHxjR+UAVt/0audTv+K4amz2SEp
	 jje49S/HHTJhsXWtiED8kUd9QXwQOsGbSneckGpswQDClvYf6KEjtCf/RGbxEjQQrDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j34JXztG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012056.outbound.protection.outlook.com [52.101.43.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7A2606A334;
	Tue,  8 Dec 2026 00:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7A2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j34JXztG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JyTL6cxrGtKw5ToFK64MKyemCcENP5hX+VAqKwhABBfE0WhiQQnG5sPZS6hT61ZTJK3apROICwpLNMmVm5BRL2TC31agIyIWPs5AaMTYrv/zNu6w2Uk3kRgCkp7SmKy6nP68mJbJP1pGudmQSSAjnYS9jzXxeZ/TcXZw1Mm30TQD+4DrJmLdYpg0Wcl+f5ZZjLB4i1ZqoPZYsKn5Szempq8d2YZL2rc90whfKvi76DOPiAXsSS5tvmPtjNNxPCrn+QQv3ZtQQypwP3AkadDfbjVuRM5qbkRI+YTKJ2xnppR42vz1EHVpqP40I8MJu7krxMtr/yBVkuZjfRC4s4u35w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MNWgVq4pXRzMraUu+oRr22inacD89MUPcvPm6oLjsAQ=;
 b=kGkUdmgYoBqiQcLR7GNNW3jMdP+/PsXFfHj7POUIt4/JAdUHdv4ub0y71xFs30Jk+eEG3S57yxF+WNhwlMvzdtB0JwywJ2EtHexjoXn2ptp6OKRRSPEq7Gv0YkIRILGcGxh5YELc1E1uYcYAliFGQVWkSHJq4yzpObvewsgdbt6x2CZvLJk3nWg+uZQua/oPXGlA3iDkZ+rE0NdDnxNKtkAHmfjh/jl+yAbF9Nyd9sfc4yb79nrpUfR7OMxdlNPxyX69qAxq1HVS28KDqAuYO4UjFqCL3rbDKXOsUTpmVqx6TfEPRP0h+NOnu2yGeoSVW2AosrB/xZo5MrtzQgF+dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MNWgVq4pXRzMraUu+oRr22inacD89MUPcvPm6oLjsAQ=;
 b=j34JXztG0vEw1hEK+qHHugj0PG3KHYG2ZX2QLy0Q2/n7B0ZyIGM4q01byAjjKg4WmuIHf2DS27xe8LO8Iv/MJKJ0sDO1q/1jTI45cBe2ie+hlusfnD6RzTsj03I8SDROZyfHcyEs0H0GDRKKrGYSjIX6wFANxGcfk2zYIpS9DbaFrWdWzK7Dj7ACTtHk5Dr2Z3d6+uAA8AdjcbkURuhZIHorQtGzTKDTYZSCStuMbxkwQYBja0zj7eLkSWhfHdRZ6DeMRaMXa3SegqHONhKHbpDMIgMFtz8pON8gk5f854lOSsmHy2/utu4gtsjnPdHPBWtvRJTg6E/97RrcgK2wIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH7PR12MB6561.namprd12.prod.outlook.com (2603:10b6:510:213::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:31:20 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:31:20 +0000
From: David Cemin <dcemin@nvidia.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	W_Armin@gmx.de
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ciro.pedrini@gmail.com,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/4] platform: lenovo: move the architecture independent WMI drivers out of x86
Date: Mon,  7 Dec 2026 16:31:06 -0800
Message-ID: <20261208003109.1218014-2-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208003109.1218014-1-dcemin@nvidia.com>
References: <20261203000251.1006053-1-dcemin@nvidia.com>
 <20261208003109.1218014-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0002.namprd07.prod.outlook.com
 (2603:10b6:a03:505::25) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|PH7PR12MB6561:EE_
X-MS-Office365-Filtering-Correlation-Id: 1cbc8b92-1200-41bc-68df-08df54c290e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	sBOISOT56+oC7e8D2xaEpADxATss84rBY5T81Bz9AAB6EnxHrtLK8sHSEV/AxR3ZRy7tHmbntq4L9y42kT4oAQGH0ZG9OdvfejkOkZG2mtN97aFypoVF3MNqtaD8LHopYlMMKDJcND7u61UjBlPgFrHggfQGYsg3I8k7dOaq9Lk9ukaESuaJezmQKljyQcJI6LLk0bDyAxDfHV9eZ3xCPP9yxekDsCPGxvY6Gya8dXcu6rIIMlBwLwU16V3geP0R3JN3GbHtQjCzzilVkxOAEnMWfoBFt+kb87wAQJ9UoOzvu2JYRcEQRYlWR5xhDS2BzKMe+7+xVvOgAd2yxzJ7zjhfxOg7RxBJMNtp7h3vHxa7a97uWZaYVNSI3hiemE/SF56BhB97lUERD0FE3XTq3AMD8r/YpMfOVqxRMv3u1Yw9NX0nZ7Bbz1bT0PGQWBuhdwOlyMSgX6WoAH9sYeXmteb6tNIjH5mimTF602mG+Be7/Ob2zQdRwVLl2YbP25AHd13YY+f82G+AwKmNRAkjP1s8uW6F+Xl49QPL7rqGo3tu9xHdeCAbl9ksxPncRbiWrNNen9UfhdGHHKpGx6gwAxd3P5icP+5Hxss+h1qKwvYWUkngtx2jVUD6T1T4MSIAfR1XILDQzDUiEXwFs6gPHUy4EmZRXe2QnhQKmGatKXo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gFmWdrczOh0JJ3+BAH4wgxV03Be39yGSs1Ll+cbCW7RLDGF9LAFvhvZUHGnG?=
 =?us-ascii?Q?vmvIV2XzlXrTxmL4v/D2YxoRTCij2h5Swq9+znIVCPjTLkAS4nNb4z9EE1IG?=
 =?us-ascii?Q?cPHCO1rzEv8TH66zt1Phl7U+4yT8rYZnPSozp799mkArYvJi2k7sbvCIme3p?=
 =?us-ascii?Q?JD++SVcpB1pUDyR3LLNNBm/M6bWy2hplptmyOo7LSfmUZg/5QmL95Nk0Ihfu?=
 =?us-ascii?Q?ZWjynkVHlQXa+zMrGnA/8bC8Szi4iixlhjq0lqEvpBFlNGzdBL2O1JqRR93o?=
 =?us-ascii?Q?UPJJwFvut+h8FvlOynRJeTcLfCuaZx+HBDK5IINwP1uTruesrc/fD72vc8Ir?=
 =?us-ascii?Q?55EsTHFuQE7dPBcOSDEQ+8NWZ4UlSPP998aRGeh9QYQcO71KxTpAZtu/mDNp?=
 =?us-ascii?Q?Ktb4SyU7+garCmYvHLposQcTCB6D7jiE+VRsoFuAAAKVrN1VhorNL6VvfK1j?=
 =?us-ascii?Q?v4qskNzymLHf7btn8EdvyUC353ELi3uRvAdz9/vBXsAUJmzSS1EnCEz8BQ/3?=
 =?us-ascii?Q?y7JiHmeEkxOFiZIYxWxmazPVr7mDxaVyJg+ORYW1zp1OrdoMiIWiY34qonAO?=
 =?us-ascii?Q?JC8/fit1Z68fnxyXtCb8v7PLsbhgarDTI3FC8CAmLuzyHSHXivHqgLdC+3/E?=
 =?us-ascii?Q?FP6ebJUr5yfY25F/y3uHTbQHKjjwzbi5LxQlRN+AfGfaeC2Zye932Npg4xW4?=
 =?us-ascii?Q?7YTjV4MA+HnCqQFTaeePKxax6gPz8tXAYjZKfNip2Gilmu2CDb/nfuulUHkH?=
 =?us-ascii?Q?bxxexsLco1uzIMRy0eDY25rEShk3YmgjThYDA2R/lbXi4bpAOhAYZNRDKuLh?=
 =?us-ascii?Q?jYcaeVxWdmU0C3Nxr9b+DTALrLkw6Epek4ROu81S0r8+iAX0tRo//bwwt1p/?=
 =?us-ascii?Q?76g7toyaVF7KMj9NUCn9JYQxIB2Zdpx1HXW83in7/JSZHBu5pnZBZVpMlHhi?=
 =?us-ascii?Q?QLbk/oSdV8x9X69o6ocXyj0rrtxzMpwiS5qV3pxjUw0nlD2jGSJKzqszLLiO?=
 =?us-ascii?Q?r2bktD0/AArtQ+2obUklkJ9qcqxexatFEap/tYB+avlsUgcDzNgMkGGVzVKG?=
 =?us-ascii?Q?EyhhyllrRcKXOUVRzz4+S3jmgDb4DMeogmWxndM7ziMxLMAFDoxzL3LE19mO?=
 =?us-ascii?Q?40UGl3n7nceO7+R4jTuROOpEMtfuIu4UtCDdttmiiFGSGzMvePg5/DiwXlEK?=
 =?us-ascii?Q?9AfED/XzpUPQIpnlmBxqe5+RU5xeS6dMNdr0LG+xOY7uPhX+34aC74TNSEUg?=
 =?us-ascii?Q?4jmYXKBd6lEd/EugBowa34B9gRY0Yl+8z3zlAOqPW/hpfF2AoLFyLRO/ksIe?=
 =?us-ascii?Q?GT0tmXqxj1WL9q4mOsR8R8fgldl32fxYrmfDPu1/XK1+mI/D/VaPzsqHCT7A?=
 =?us-ascii?Q?HipbMG30hs/9PCl3B75QNnVLCHKIPSoVluauPsr8aMpnnJwdoAcrVmBNEdGE?=
 =?us-ascii?Q?8BE473W+KkJeGwgkFYeZw77qdyj3tb7sQbwTjb65GyBfRfpgh1fySQepZ4NM?=
 =?us-ascii?Q?ajsujcXdJlPijTUBjNPyjX/iq8MGX6aTikCv3MHH1axczL2s6q9xH1j4BQLD?=
 =?us-ascii?Q?0Y4tHeHyBmWPdFmQDj0igkZHTPWK3nNe5ZJV8R7lvgcabWHqOjRGPI6Gb6fK?=
 =?us-ascii?Q?R//du1nqKAwa+iR2VdjVwtU4BBt9rtcS640kx9vSVd1qIBqbggiavatj2Qnd?=
 =?us-ascii?Q?MXFTXWegI56qRZ2DtbYDfik6S6AgMxtaMoBBaK5KU1qbow3mywTyDIbQ+dIm?=
 =?us-ascii?Q?F1ibKl2nUg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cbc8b92-1200-41bc-68df-08df54c290e4
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:31:14.2883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l/5HYYrj5PZNynRNDaBQhb8qYaNE873Iauqy3qe9gsOsFteCrVzwaFaEsPhfPP8j3PwMSNOO4d3ixiFkxCtRXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6561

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
index ba7650cb86b0..b8356204a0ea 100644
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
index 8054383d49a3..140f8acf7cc0 100644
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
@@ -252,47 +230,3 @@ config YT2_1380
 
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

