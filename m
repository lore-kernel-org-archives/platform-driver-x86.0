Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045610;
	b=euulIyVnb0vqSeP6k8RoLnUlJx6b9QwmC+Ln5UITzIy4bZ5ndvJYeMRI7qtLXiJJg9F5
	 BguxWkP8rJQ0RJx3k8jkbRk9aqxQrVqRuBUiFcwbEDij0DpNvvJ/ddpFNbd2MX2GJkGle
	 +b1sBntJl4SeMgAIqgIeIdfckhuYvIpEs3pzLW4L6LT58Y/PmwkNWlJub5uiYqFTN7EkP
	 uuHhLFnwxP1FJITqbVzu4HjyLBrSMcGUspGQxzjtWm0WTSEfYBUGdRhF8CIE9T3DWP3f9
	 Oyd+sitvd7H3YTQTerWbU6M9TQ+4XBbLFxxSVx8f2DClrn4UtyvTQ1GNDIgCXBFKzLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045610;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=fvcbtNT4Cm0i75hoL6nrAVthdWch0cZmXy6ldooFhEM=;
	b=3fufEMz2xLpi+43cKDSaEXykxt9URT8Ke19+C3WDCqpJomzZvrCfxCMcyltC3f7x8U+E
	 OTges3I+Z6mHRRsGgAc4s7MJFnB9mnPQge/2XfSsfb+rd9davmElVZfM4HbpDzIqmOYTh
	 S0amoAWv75MQLYNW8xLk+5PhjJfZooSa6eObul780loW7V/FNWf7SLrY7b9yFvgFvfxkV
	 /+GCwYnwLATfQdqntIqMEwG2CNkRVpGY40k1T1SfkX01cb128IT9oqzUQoWZdmplT+Eif
	 afMlOtg9RECNFJzMCkpkILm0vMUn8bfpkTCYqcmE52wIIZynsl0UxjFVAVdrINcoDGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o2nft0dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.23
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010023.outbound.protection.outlook.com [52.101.201.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC247606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC247606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o2nft0dO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jeF2ZyeX4O6TmTne+8pCERo49ImeQUJNMmAMjzD+qKuHix+tVW7mUvznxVqnmj/pgo5XduHLBN8zMnkV6Dl1QBHEPOaUoj1cAIFSlZfm9Yam7tPiKWQ41zm/S3mazvuzS8+izqJFRtf7GMvhWKFNjWOQqlPK2VfT3wn0DcVgL6HA40MwKpNzSlB2J1ULmoapGfIMBeGQNG8LZPf+gxeu9CJHrcURaMZvHQLs4TViNuAS44V/PWOZVF5stDEa7/lpU3LhRGJb45/bi90v784cAIbUqhes4GXpXRTvhg5XhwZh9wDY1ZeGe+AdNq9RRI6ymKS6dm6C3X5LEJHy6SZ6TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fvcbtNT4Cm0i75hoL6nrAVthdWch0cZmXy6ldooFhEM=;
 b=Oxg671UU75bgXXJf2Pf2HbESOTHdTO3VM5r9JOtf6PV3IZWek5vDPPiRoW6ok9n5H0mtSv68iJFAy/qQw1NQ8/JYA64oOwL//7dyo4Q/TOJe3Sy4kBfxoX2OmnqqZXp9ol5NFGd2kZwOnC9HMhZ3OQPSQXFf3GLCtwWS3b+NykfTFA5KTKRAYOEHD2lVW0MJVZY5wTaOyEcRZaktLptheE/LVA9P4JrQe4pgICOMT+5MJiMjch/O1WEc8wGsJiGk4a6z06cWb8e+BUoGb0u+TRQARRJQmTWPnDxPz5ln6C9RK4WnX7OlFtPdbVNsHpdFui4vpQme8FOYymUjTNuKow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fvcbtNT4Cm0i75hoL6nrAVthdWch0cZmXy6ldooFhEM=;
 b=o2nft0dOElpOUN2XZsVUuj4mzyr83fkJY9bmP1Fjd3DbC99BBKc1YZQQgJ1bZdYeI8WFhWnWIuhxKALDznoXgtzOWjQ4goGjCNU1r7Dq3gL+XI0VqHCtDFYKO3LRaVBjaBHqsumS0GyTg5hpPUMOV3XXYnXY8FYvsE2k+KSc1Y4=
Received: from PH8PR05CA0001.namprd05.prod.outlook.com (2603:10b6:510:2cc::22)
 by SJ0PR12MB7034.namprd12.prod.outlook.com (2603:10b6:a03:449::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 17:06:46 +0000
Received: from SJ1PEPF000026C9.namprd04.prod.outlook.com
 (2603:10b6:510:2cc:cafe::6) by PH8PR05CA0001.outlook.office365.com
 (2603:10b6:510:2cc::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.3 via Frontend Transport; Wed, 23
 Dec 2026 17:06:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C9.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:46 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:44 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 07/12] platform/x86/amd/hsmp: Rename the HSMP_BIN_ATTR_GRP macro
Date: Wed, 23 Dec 2026 17:05:54 +0000
Message-ID: <e3168c48f22cd04f79062da5358692e35fea719b.1798010065.git.Suma.Hegde@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1798010065.git.Suma.Hegde@amd.com>
References: <cover.1798010065.git.Suma.Hegde@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C9:EE_|SJ0PR12MB7034:EE_
X-MS-Office365-Filtering-Correlation-Id: 66addc55-f6ac-44a4-69e6-08df61172045
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|82310400026|23010399003|18002099003|22082099003|10067099003|261009223027099003|56012099006|261021123027099003|261021121427099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	eEp3TIhysg8ny/JrI3ujsnf6I8z1IK63HT+WODRSJRYG64hw3YqQOUAC3GifoigQLUaR6E25KQ61AMjwyOrCCurKDUfE5tz7p7WCmwIqRnqTDhbNxBMCOX67wUlZjMZWG4Qht0huj0FeIu4tQ7xU7Em5+pDZQ6qFIzY8ujOWDQprpO4kZ5n3najkrRH0UJS3CPqUURGI951b4lZk0PAKRLNci3iMrpB227Wp0QoQF/ejzHTwLf0DyEc/fT7kRdI6ZhNWTuhQE73gRsohvuVV5w3RnCFAxofmbm1yHmT5fJ0X11Y5kfJkgsmc/R0/xpMYud/pmtF2mOpruPioqRBoz+qayVovz3rXEXLyW/c1NYkL4LV8SWeA81aMC5Y3FKI+upUQo7Wkf+NH2ZwKhe129FFblKWzNAkGVmws0q3VXWyuVV16jxvycmKpiMc3DmIuvm1YunC9Fwe1LguYbYVlSBynlNNhADeCLhqYLVcK61ORX0xOcDcDUVlF9xUobcwbQagk/ttgUndb8fwUrrKI8gsyOvgaLNOPq5//396QIBpQOWJp671BghoJMM7CahRkXQx0EuUwzdLsj0U7CMg8LL6zj4W5YVYN7ko265v8wuTErCfFS7tsmCfE2ocGVVdB2I6Z77aj1aFOgINDz+FhF6HnbStsw60QIB4tA1egriOphpM2aoWx/12pWTGwOvbCHcTu1UVLUafgwaPqWTysEg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	10yLp8Gn/2+4hfvVnN4/0Px9VcdTqnZFbYlAhPeyfvjqShlFuHi7kfz3A0KxPbcjs67ZZfx95b+uD4UxP+8w8SS4D0+tZf+CEu8K4DvJCnitkMAplPkS8ZdjDhDG0jI/hNL73C8hvWB3TXDV7zSaHAimf1VHusMSKeitx4Tp7QvkCsnp3LvvoACuo8vzVRdnhbi/DBsvekY/9HAH3Z0glS3mUio/Vd4SbzLBbsk71B7M/syG2UsQ9qar4BMScsGNWC/YQEW0TxtvzJ1irSBDfOpONQGCxOhYAMDKXS2t8zMg3c7Sx2KjhT+mg5hxnnLQN63jbSeytWiyFx1n9SD5WfW0pVuKawJWqAhQzSsDv8UWi3uYXGy6LT+7cgmd6HhBalR3xjDYeff6zJyppS1fbCsRvI51+yp6b68z0LQg6y7iYlWtIgDETgGpPqmFGEHg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:46.2456
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 66addc55-f6ac-44a4-69e6-08df61172045
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7034

From: Suma Hegde <Suma.Hegde@amd.com>

Rename HSMP_BIN_ATTR_GRP to HSMP_ATTR_GRP so the same helper can
describe attribute groups that carry both binary and regular
attributes.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 3/8):
- No code changes.
- Add Co-developed-by/Signed-off-by for Muthusamy Ramalingam.

 drivers/platform/x86/amd/hsmp/plat.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/amd/hsmp/plat.c b/drivers/platform/x86/amd/hsmp/plat.c
index 865aae2f666cb..d6ea125fa2e39 100644
--- a/drivers/platform/x86/amd/hsmp/plat.c
+++ b/drivers/platform/x86/amd/hsmp/plat.c
@@ -121,21 +121,21 @@ HSMP_BIN_ATTR(5, *sock5_attr_list);
 HSMP_BIN_ATTR(6, *sock6_attr_list);
 HSMP_BIN_ATTR(7, *sock7_attr_list);
 
-#define HSMP_BIN_ATTR_GRP(index, _list, _name)			\
+#define HSMP_ATTR_GRP(index, _list, _name)			\
 static const struct attribute_group sock##index##_attr_grp = {	\
 	.bin_attrs = _list,					\
 	.is_bin_visible = hsmp_is_sock_attr_visible,		\
 	.name = #_name,						\
 }
 
-HSMP_BIN_ATTR_GRP(0, sock0_attr_list, socket0);
-HSMP_BIN_ATTR_GRP(1, sock1_attr_list, socket1);
-HSMP_BIN_ATTR_GRP(2, sock2_attr_list, socket2);
-HSMP_BIN_ATTR_GRP(3, sock3_attr_list, socket3);
-HSMP_BIN_ATTR_GRP(4, sock4_attr_list, socket4);
-HSMP_BIN_ATTR_GRP(5, sock5_attr_list, socket5);
-HSMP_BIN_ATTR_GRP(6, sock6_attr_list, socket6);
-HSMP_BIN_ATTR_GRP(7, sock7_attr_list, socket7);
+HSMP_ATTR_GRP(0, sock0_attr_list, socket0);
+HSMP_ATTR_GRP(1, sock1_attr_list, socket1);
+HSMP_ATTR_GRP(2, sock2_attr_list, socket2);
+HSMP_ATTR_GRP(3, sock3_attr_list, socket3);
+HSMP_ATTR_GRP(4, sock4_attr_list, socket4);
+HSMP_ATTR_GRP(5, sock5_attr_list, socket5);
+HSMP_ATTR_GRP(6, sock6_attr_list, socket6);
+HSMP_ATTR_GRP(7, sock7_attr_list, socket7);
 
 static const struct attribute_group *hsmp_groups[] = {
 	&sock0_attr_grp,
-- 
2.34.1

