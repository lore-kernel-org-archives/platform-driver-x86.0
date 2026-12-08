Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689830;
	b=ta7AGwetQefALquT0miCZCsoDg9W5iyg/j75bWWhobo8p34uJBJwyWk5j0FKNk4dve/K
	 GH+WgtZBNRbWoKOhuVew+PhPP9vVHTwKiUQ6RyzjWQFOQR0XjxLj/Ammp0XttFL1RJ+jW
	 6h524uqZS39f1dId2EEFk7D14Yi68O8ZUisPslMHqBPU9J1kICp8ql+d6yZ7wjhYXcWTJ
	 DS0aBaRxffCK/y1n+KVNzDsoFyp7DUyHTXUmPhfDn4G10sFUuRd23/wNWA6SW6pi6/EFn
	 +7DqCmvFNjWMg0jAmE0KvedNea6e1vXGtRKA2Yrjk4G7M9hAQ+0qbhcIbKh/OQFerdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689830;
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
	bh=c6EUfQ77nTOunzUT9WiztC3vU5oGa7lUxl8x2wqjFf0=;
	b=j91sdUhPBPL2zcxedMOv1ZTqyluGVRwvz6ZaNbzYt2U13B/GmbpktXXibFp7qy1kFGJp
	 RMC8/00P3kUyu5lmlsyxFOVYbXx9/VJp73gP2RBUD1nyqAwjDLqgtIVkMhDLtZFPxtXYG
	 MnyxZ25XrUOkpnhIeTWHh8zLfC72ONPCsTEDwInpdbltyr7vdns+igmZlY1Fre62CahhW
	 waPhDU77MlIiXvv9vTi6TzTElMgvZY7b/WmQf2cBqmzbJcBC8cXmQIE91BC50R8TPgap0
	 Z7gchWLmlMY55833hlQs63mSSbahlbLrtmkreB4HVq45VxLXSAQEfo9go4ZpPwlhJHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ewqV39be;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778C3606A32D;
	Tue,  8 Dec 2026 00:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ewqV39be
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j7NkAjU9mBb34FETRbLP4T1jotgiA0LPuutqKH/JSV1Px4uTcJ+tKuBeCzNy4DMQp95ithHf7WpjkqRAJ+IzfJDB5KUnMf8Crp6OYLzxo9tutQVzzFQ2417B6T+uwLETaEP14Fvlg/drh4RjCdbFe/MTXvplp1hwNPhGF1FtXcFHoHXGDgR4KSf8I4CAFtqgW31h4Q3pCqpkElbwkuTUTQ/lf+SiQYRu3yZmZgvk00X+Pqj04qX+4AGbDazbYK4iq/MI42qV0c4DtMxZfzoSgXb60FmvkNJZK5nqOo1a1SgxgiQABFD9eI3q7Rgn4jTwIeZ5jKkbgAr9HC56TJZ/eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c6EUfQ77nTOunzUT9WiztC3vU5oGa7lUxl8x2wqjFf0=;
 b=giU1SsBJuFPr68kYaFXEhotP/KYr5i42H9a5PcSH2KFe9h0F14SgYeQc9s6buG/vm7h6WlS6wnKMC+/0gBsX1OccEhjmLaz9xxmcuAzB6LyVzKsPmXs0R9iy1Yicguoub1AoP7tP97OszDzw6ZYOnKy3ui86+cm6xbYQ5fGndaqg9e5PiFltjH8MJ6KDRgZcJwgG4TqHTEkZzWuAjIDyWVb3wiA2zvVDVmzT5pRXPdI42eP5U5sC/0JVD6dJrsbbR79p6nySNmRhC12jlDHly6UvIibpdqlms1egBbdwPGdsPrx2F9kMRkkhY/mW89oYzVC7H9G8MTFwyEwhe8yIlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c6EUfQ77nTOunzUT9WiztC3vU5oGa7lUxl8x2wqjFf0=;
 b=ewqV39berxdmYxx3s4b9uBVPsM9FoDVNJTMHUfqDH3TvH3x/zx91Ljd7X2oEBodA0uiv5YA10I2qfXIHOJnlH0M5qiNoky+EMURrshlbgsk7eR2gGNot8J032z/Zsz8VZBML7f/nVg2b+WM76jXFXfqvkEMbGXMn3xcsTFPYly63p17R5e5lLfZ2nUFt7DQyn51JHseN0XZxPSp4uIJ+hy5Jfrg3LEzSrTkg4gzFHC5Q9S2SN4ZsipARP52y9+hHuqMMvn/gyFLATcG5gPPmSc4hYjr4kL5oKKUTON5zYo89JEE0veJsW1zfiGQmcdR9WH22kutEitqWBkcaOwbOlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH7PR12MB6561.namprd12.prod.outlook.com (2603:10b6:510:213::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:30:22 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:30:22 +0000
From: David Cemin <dcemin@nvidia.com>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Jackie Dong <xy-jackie@139.com>,
	Rong Zhang <i@rong.moe>,
	Ciro Pedrini <ciro.pedrini@gmail.com>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/4] platform: lenovo: wmi-fn-keys: ignore all Legion keyboard backlight events
Date: Mon,  7 Dec 2026 16:30:16 -0800
Message-ID: <20261208003018.1217455-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SN6PR19MB230393D4F637949EFFB6A2DBFC4B2@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <20261130043245.758932-1-dcemin@nvidia.com> <20261203000251.1006053-1-dcemin@nvidia.com> <20261203000251.1006053-5-dcemin@nvidia.com> <SN6PR19MB230393D4F637949EFFB6A2DBFC4B2@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0103.namprd05.prod.outlook.com
 (2603:10b6:a03:e0::28) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 4e247aa3-a43a-4f43-3956-08df54c271ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|4143699003|11063799006|22082099003|18002099003|56012099006|261102123227099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	j+Z/xiFGj7TSDatuv4aklI99MHcmd+uosuMqFAoGiw/e+EZ8wsYiuvOFrvNi9RaOLl8L3KOzHcud/+zBnp6Ramid1nXOPnopxM3lfUvK1SugzG4gRuiTHar2WHEvZ+pkE18Z7lLiJIcxO/qw/lzA60Nzxh0kkcfBcQCHp2LvRZIG5DF7VjFzHnpZNQ63goMDGZQ/fO9CLxvRRuVnVgkMSeQ2jg2e9bNmzn71ze4SM2fQVm9qZHlGiDLQkn8Tiz1CSi4rUd10tFm31VF9+jAQKVun8nvwM0a7YTvhjCgKWnpDr5Dy54+pGMsWQ6xdvgCLbF8rlxBE8piQr1DrIbj/DnV/JEzIgmNRHQEMa8iXEQeht4R03qn2slIJSDeH7NJTibMcUfw6LBa2SCneTXhFg8a40vuWG3bVswKJRtNQ72XhA9BfFlhuikA+hgat13LcD15DZS8K+m6A0FpS5/v2JbmceEaE95f03Dk1pEhsGYhCi0er8l0TxbdTBnNJlGbnDeLLXdY48cSm/pxmF8qBSJQN85sPOKNYeEp1589/rKAQgS/EW6P7UxHovCutjzY/Jhf2ht6YicdRJjrQSxq8MF8FUcHXIthPPRmAox5pfWSd2Vi9xczkaWG9tz3wT2RW7h95WdV60nP7pLMILQvE+G8D183+KGreu6sQoSwCHcs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EJXEYq7/sTOZPfZ+qy9v701r44PF/wZLBwvljlEtFsYBP7c4aH5NhyfF8eVJ?=
 =?us-ascii?Q?3aN1s5bxX6bXFGex088Pfyp1hs2w4kpZlGpvLAQUdlZkxZuZtUd13VzOL3jd?=
 =?us-ascii?Q?6Y55WsgdEI990VYG7TZWbvwqGetToIUqzg8mBQSgZgzOn/nngYDxOyUvGRS4?=
 =?us-ascii?Q?k41CFbSoTxn5bBqcmS39DNCeRh79ud3OrOmC0cVksYt5LzjfEL9jUmZVW9bA?=
 =?us-ascii?Q?OHPVo+WdSFGiTElkdTY8Spem2wGjOqbG2tEIpDXel/ZJPtjpcqRwa0JNGTtC?=
 =?us-ascii?Q?6Abe/wGrBjxz9QhTFil1sxYmy7IbB+XROKW5mdWQWCkj0XI825erGBDn1W9q?=
 =?us-ascii?Q?IMrsUST8B/QuGTqkH32629z7hp0NskS6TrvnhREiLQHyVYYV+r25sd2759Ta?=
 =?us-ascii?Q?WuD8iCBdEQeaQYXIpD1EYCuKs1HZ7oIHWA1hbMoy414tPaFt7a2UJTDy+Pk4?=
 =?us-ascii?Q?9EzEPPDzqQnCJMFHjttGRMNNyQk62tbATCGAmaRhPds05O7yfdeC2Tm+S7Ec?=
 =?us-ascii?Q?payPEGEW6h820XMDiCQK9PnR/Ru3Id6JFSSTXrX95+8MeSHgAv1QkO6trsvW?=
 =?us-ascii?Q?sYgeihsE1KDJQQiPvK+YvGR+uA+E34+Yub1n5Xq0/oXSH5ycA2sXFeb7tGrB?=
 =?us-ascii?Q?m2p0+WUcaywrbfgonY5b8q1SMZ5i/9zieLSCeAatVWoDNtapDJvLIUcJBCzb?=
 =?us-ascii?Q?F+JzMak6QJjQLBuzTmBjCL3HkCEVsoP2p4uYXovtnX+EJG2Mo7wTBAk64LsL?=
 =?us-ascii?Q?GrVECX1NdmjGEmk7fHOUiwD+1j/fboMChGpv01ffwBpNBRRIEJ/8xGd9nwFz?=
 =?us-ascii?Q?6PB2W2GzKVBVpbv0YkiqlYc6yACVw0VVNjkVmvfZAWgRAsojFr2ogZ2/O4em?=
 =?us-ascii?Q?sppUlExu6MZOi2dIj+DygyP7nejWL1rtuLi9f54RcYR1KpGiaNLQE0Y6k9tU?=
 =?us-ascii?Q?wxuV6xBlFKSEdLo3AKg+scUzGzo3AGlu530aaTauQTY7RxIG0NfDnqtCUN6Q?=
 =?us-ascii?Q?Ve3ECaPjYLbmbhvUK+qAn20jmZOAUfMBWJEZxYjZGeX+OHGowMNfqRX1QniJ?=
 =?us-ascii?Q?X5Uyr3HF+jetR9qgCuakuaARAEFB0XULSgMwRcPkHt1U4ihpaCAXDpmJyNnM?=
 =?us-ascii?Q?vBwqiWika+ttI45la3iDGuWXgteX0qipyjmE151Q1u0ubOS8C2PDLcEpmDAz?=
 =?us-ascii?Q?QQiL4E+b5i5rkoB8vMmOiZMg0j6etm6f2FRPMwgYBzMPsq4+ry1pybrmEuhD?=
 =?us-ascii?Q?EXCT6gDFrS6eUM6jNhu8ic7dYyrkqU4xC0UIf5+eXDBUMHhw5kxvjk5h4v1o?=
 =?us-ascii?Q?T60IudBdmOnMmTRrJMvDz4xTHQBMEYsYSodj3qdMo7MyUeogaQBH4f51ZCUe?=
 =?us-ascii?Q?2I+qYoZwHT/23YRQyT2npda/Y+rAjl3aXdTmn86JA9zMtrlIBBhuz4QPOrsh?=
 =?us-ascii?Q?hwl6cjT59FA1PWXrTU9h4FBDr0FRq/jn3YEy1CKxdQuhzssbn81CZkmNjPMw?=
 =?us-ascii?Q?OHfSNedyUD4b8mDOq+lWR0fHCBO0TPuagPMo89C2mvvJ36IayXOdTD6wVZtK?=
 =?us-ascii?Q?BUlSL76/5rritu6oO/T/zrp8p8YvEmFYhEpKF5h6HoeZx6KtLpT2VCpaTQIj?=
 =?us-ascii?Q?7lXIEu2WIESObPcZI1khZxV7GEFiisvkzoxsvk9nqK98FuYOaZegNv6cCTiQ?=
 =?us-ascii?Q?cL8A5BC1G+xlqeLPMe4jsdXivvA0ak4KJViZ1N2MKpKqMNSYtdMaqTxIxWBI?=
 =?us-ascii?Q?odl/0mDgwQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e247aa3-a43a-4f43-3956-08df54c271ad
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:30:21.9818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 10AFU+AwSqA+DKp+u+jww7KGStHylj0vtI26xhWjzoJk8iUu9SD3FN/cJdodHoM5VgzTkveCoEqnhEzVPuUNmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6561

Hi Marco,

On Thu, 3 Dec 2026, Marco Giunta wrote:
> Alternatively, since the commit message currently reads a bit like a
> second-hand report, and since I wrote these KE_IGNORE entries myself after
> gathering the data with evtest on my 16AFR10H, I'm also happy to
> co-sign the commit.

Thanks. I take this option: v6 has your commit message with your
Co-developed-by and Signed-off-by, since the data is yours and the text
reads better first hand. Rong's Reviewed-by is kept.

One change against your draft: I left out the Fixes tag. eb119fefaae6
changed ideapad-laptop.c and this patch changes the new wmi-fn-keys.c,
so a stable backport could not apply it. The commit is still named in
the text.

v6 also has a locking fix on patch 2.

David
