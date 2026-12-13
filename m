Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167600;
	b=jrTFcVSF8RaJo3Rp5ZtAZZNheaURTJ1XkzePlZGfgSLJojCSR+a7S4cLqfF+p2Kb7TTN
	 m/clOeAeatS/qaAwhDpv+Pa4MePIfNMhdZ7YHfxFd6e9ClaSwLLXsznWdTQ1mkGxP275z
	 v1kzmEqQ5l7m9RTYJbZF6C+wNjHC9630sZR8gU7L/DXrZPrqmW+PnClUCnGYZNRCqN/sO
	 aUgxNFmn8kkmdv/1ECcUFrdLniagwSdmHBpfS1zJnoqSYRHekBoj5fRNt1Ng4xbj0AbMz
	 2K4ZuVvg3vDrY8CthW1lZvav+ayZnN7iEKlFUkpRZKAtGsGRdolZRD6HidsG+bPGKMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167600;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ri2UTB5qVxpN3n0KGGM7uRi85NpKldLpODswDegLpKg=;
	b=mEFDFAYqJPj0JY1L2E3deeoJ8Et16qc0rpvBLLxkYUt+DCzESpN9fGWLXf10YkZ9mhQw
	 v8gwOc4xn/vSEfBb2zumRo6gjdTiETwMn/+9g5SbGxQgLLIEwc6TzhvyBQK//e+/KzGZK
	 Vv+dREOfGtm2XXMjtwtz31IO0zvwwIiLgZezi/c147jxfRlPAGAesxDaT1NAmWopWBofz
	 HD68QTHdSoUg2s5lAaqei8vlBmHd+5vrTQ3xVBwSaHvFJFf4BA4gYIf4ocs4sp5PL1pRN
	 g5HpNNX48LXNK9cvFqKq/diDg419TOF5nV5HOxjRFzk8h2T3CglU+ZWaQzxhKrIzcuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KftQssXK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.17
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010017.outbound.protection.outlook.com [52.101.61.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CE4606A31D
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 13:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KftQssXK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n9YlSBUBnWrf4oS2GpamomwIiTrn7tkl1f3VAx6+yaspmHEh+l9paYpWMQhK5Gep9Uf5zqSG3OvkKFg505ncvXhjZX1tbDm+hBUxaqtTACc2SaaaNDqxUKDm7c+UNOIvzqp6ePXfGbLK3oCh44mpd4Xx0nhbmXquI5N37lIc99TeETb1jtm9ksAtbS5hxXRqVtraUuSVvLMq20/UALZkK3D3Gz/23Y/oPuSkMoAJOMXcIt5OxL25aMk5tkq1AGKqK3h4eDuGSfamxtPAUrlRts1NPb7fpnckLM7s27cqxxxLOfAcfJm4SpnubSkH6kn4UYco3EZtMeAYOE3WL2dODQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ri2UTB5qVxpN3n0KGGM7uRi85NpKldLpODswDegLpKg=;
 b=Pa7tfSPXF1PWeAxCLekXoUUmP1ontE8qysH5L1b0/W4sPWXw+zSIoIagC4oJ9OHOgJsqh4D7r22f2h376449290G9ulAl6B4CLs9tpXSvMDvrWR6ZpisKah48ktqRRvdQ35YVkOl+siSyM36v0t5aRlCz/mGmap1LubWjB116nhfysTb9JwqaihBWfkWtQ34GHCu10DZExjJTX/m8JVUATTUQZpNybcubI+BbH/vC9xBIvT/EBHiTxQhH4s2yuI3N2WPAt3flDZAJj5Cgzz/nOavPeVmqH6R3uPL1hc6wCUl8klz8azDpnawt8MKCHu7f2IQ/tnjTe6CFrEyC5Q5tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=redhat.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ri2UTB5qVxpN3n0KGGM7uRi85NpKldLpODswDegLpKg=;
 b=KftQssXKKrDUSd5kQON7YA4AnpNkthWGNOzHKZZaQUC3lNzyFDD81xg4DM45+XghLB3TY7f1TRWJeUQ5eTFo3RI404NlDEHVL3Ykp7ulzYZafTImb01xNTbv5e8YnouMVpWX44CJl3BSZIqu+RLKzK71iaxbzZfkqtuBJyMLh3urBByB96YUqGDLGqTddisGO6J/mQdHf9A25Mx7TwGfzgl1s1S+1+zFAmC4zbb4FqrOnlo/TgF5Sut6DyqgCc1eSSkxTrW35tlrF3Klw7G1Xfls3D3FGykxsT4xcPQJj6XbUCoilSuPZW0N+z/EWbTwYsT+ChImpS7Pnf1bWr0Rug==
Received: from PH0PR07CA0044.namprd07.prod.outlook.com (2603:10b6:510:e::19)
 by PH7PR12MB8779.namprd12.prod.outlook.com (2603:10b6:510:26b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:13:12 +0000
Received: from CY6PEPF0000004D.namprd03.prod.outlook.com
 (2603:10b6:510:e:cafe::4b) by PH0PR07CA0044.outlook.office365.com
 (2603:10b6:510:e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:13:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY6PEPF0000004D.mail.protection.outlook.com (10.167.247.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:13:11 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 05:12:59 -0800
Received: from r-build-bsp-02.mtr.labs.mlnx (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 05:12:57 -0800
From: Vadim Pasternak <vadimp@nvidia.com>
To: <hdegoede@redhat.com>, <ilpo.jarvinen@linux.intel.com>, <hansg@kernel.org>
CC: <fradensky@nvidia.com>, <platform-driver-x86@vger.kernel.org>, "Vadim
 Pasternak" <vadimp@nvidia.com>
Subject: [PATCH 0/2] platform/mellanox: Prepare for new Nvidia BMC drivers
Date: Sun, 13 Dec 2026 15:12:32 +0200
Message-ID: <20261213131234.2422244-1-vadimp@nvidia.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004D:EE_|PH7PR12MB8779:EE_
X-MS-Office365-Filtering-Correlation-Id: cd06ab28-11e8-4692-4210-08df591ad6de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Ix4/63ohk66NtFpErOd2wweO7e6sAPFq4AhJitd7q+5dD1tzue0PRe8is9RY7N072BQIcr8qk47aA3NAXQ1o7oJRRYO+pf50STW1pI5tfIRVV//uxzRYE0JjcMtaJ5Z/HCkrSwkTVFYFogBZfIxdZQMrp+WLGViNS22dFp/DaSKs/MRVE46p+uJauZcKzWEbcnUxbpslUdjY5+k7L65+85VkFGyfxWuGO9CRF+tHKC3yfzGzJlrQxReQoZkVluO2BnhwGQxMJCmKSto4MKBQGHuCe4SYCp7ORj1kAp5epV9nwyz+DRow0Tz8pFcUp5DiuIIe6nc8A7nVir8GyRHc0LDZqgTxwNS3WAS2WUAPocIgwbghF9Mgdw4BaqGh8lCcYJYMvnmtsvwykE1HVdyanmlQWzf7yLooEZ2lIH9PYAuieR20gdkbsNe2HidfAXgq9vXS9uO8TzCoqDg7HH+6gpPZctE9iHbzaA0Odr8v7adhujY/z3xZjeln3W9eoflJNN3P1YuWqqrHiJ/n4kv/mV4r22J/kcGLcGPe+16UWYyEtUXiiN1PfIWPyB8qv3RraG8wxRiyaKLXE3S4/u3n35MyAe95YuxI234bpYFvVRBZ8dsMwi4HwlPHBVlRsnzbA9Z8kn4Im5FiUsDAo2H9YUvO5qrbdsu+/BjxRVH0DzveMwfOjEMLJRougkhneuPKACOOdUEidzCf6FcDtgFUuA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ESf31kDhHZGWOsBCkJORxgElNcumhpRBOrrItBtVBDc5rWJbQ5OIOptU3rn1kKLr4ntQ+ct06FzK8Yxhp93MmlVDHTTRML9qQxjCEJMmbBd4sQvqamAwDPNc1dTB5DB0tJOg1s3AQ2gQIzUY6Gzre5h2si50RU1QHuNQFYg1xgKwstmindn47aHXBOa0Eb/tzNz/KUi8GV/klpHN1UVLE/dCz8xcY/Sg+rxt29nd0tl0m5RbiRBLmEnbYmOUtgJGoPzFfisz6bihfRhzi9XaEibPXtoW/CtDucWxJDiNCUYQissVvC+mh5JJmNj+RocJ/p1Xwi0yHlppqsFCXQOg22pqin265DpAxlD9mIbeJCKa8YK3aZl1fBpwQR/uxetw5q9C4tDz05l70xCXZuAA3f4P3N2O7geJw8Fc5rOngOfKNBw6+GnzyLJe3ZAM5kwu
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:13:11.7798
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd06ab28-11e8-4692-4210-08df591ad6de
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8779

Patch #1 prepares infrastructure for new Nvidia BMC platform
drivers.
Patch #2 fixes the lock issue.

Comments received from Sashiko, reviewed and decided not to be handled:

- [Low, pre-existing] mlxreg_io_attr_init() passes the platform-data
  label to devm_kasprintf() as the format string. No in-tree label
  contains '%'.

Vadim Pasternak (2):
  platform/mellanox: mlxreg-io: Size attribute tables from platform data
  platform/mellanox: mlxreg-io: Initialize the I/O lock before registration

 drivers/platform/mellanox/mlxreg-io.c | 51 ++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 22 deletions(-)

-- 
2.47.3
