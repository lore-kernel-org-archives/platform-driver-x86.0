Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025193;
	b=1UW4hB70Is0q/Tq+KKlqZ5eFCnBArU/xZyB7zXrro0+pMELVcbxPDcoivt7EhOMqyPZB
	 EFUXtJoIH2+xS56t8En3ox4fj8mrMOposEYTUDMn6D7iCWqDJfWL1ScEfBsbZkLcCiSfr
	 dxyvTrRC9s4r/EFIXnvobasBFFsTgD3K2FlJHAaaXRtLwzZX8ZXOBYa4QH9ZfZekelaev
	 AYc6D0hzV4VXPMkR4hppmOwPbDkanrSi6JBAObacZWez4nc5ebquSYeWpzu5o+6eiiC5F
	 6oYKtUjB536IooPVjWiv+Dezh/ROFl+vlb481ZxQnbpA9BKaYQRp7GWq8yehVJcWOig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025193;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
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
	bh=C6FLthaj/nZMJKh8UDmhCsePG5WZtnYpsLx+LoP491o=;
	b=Vagwv90SINIB/hV4+CsEgl0OnrxN7S101yxNLFlfERxkwTAlT71yviM5LDDTZtt2M841
	 ezp9Wz3OJ4PLKgxMv0aCraWCiFx4Z05OeM9HGse3Ns/9wYq6IJQTU42P2qXS9kx1oc79b
	 OxmZ+bt4UAd1d0GAsshzVCuBdxDkjwWlvAGOHdqec8CAv2Jom39Ov5xOatGhP4OvrncQ3
	 iv8MxMfiWIHCtIn+LauujAuK5NOtFSekLzOV/2vFzDmTL9vCiaG346SplDraMDAUli0D6
	 6oul4/hdXw4uhvznUnrInY9Wzyh9xStUJYdpLQQSHJiewV1hsYoqqalL/6ZOaYc7Kqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2PvdTHXJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.58
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010058.outbound.protection.outlook.com [52.101.56.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A31606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2PvdTHXJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G6XomHC6eT+qMGNFrveXVVJaOjVOEO6YVvzStND5/lce6cJAgejmL5gfkwzdZrXsAElTmJA7m0vXztxb7Qp68SE9mhmcX3hLPGlchodFhDRDVam1l7PbUR6wllZclr0PJ9FTAcFDFVfWdd6ecF51WlI8SWrHFGJx/+HQ0cYkbDctPETkN5T4pBOQIdToReEg7vwRxNAdSPU+0i2mVazB2/M593too68Hu7w2al4WJMRQbg+ZtQyev3Asrvr5MSca1AocB1ww8YPTrrSz1QuOg/Tj69V/k164Nf5AdQT66z8/WIlUryqYqgBcvz9rlHOQNDea1MHe7p5IqmjWppcL6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C6FLthaj/nZMJKh8UDmhCsePG5WZtnYpsLx+LoP491o=;
 b=WqMz9C5mS+nAzF0Sw40Am/uZJEEYVVwvutJFsA2TSa/NDz4qStxoy3+aiF1Zlww1S7u6G55AI6Er1g4KcEuRjq0FmZc48NSD+MPwxCMDXXYJIHBjYVjF5R3BpPGY8VCDJVodxr4Htg8c/cIOnzbYIMtEvRkSoHZucsyR2HGS336Zk6YTygfOJ3fQoxUa87T7n+ps2TYEVV8rJ7ktSpgf8LUXqbiRna38pNk9tY7aMfKJmj/8xbZjheaC4pyAO3QSoMdmxbI4nVIInZpYGFkANf4w8Qtk4FHvvdbpq/K6eOb+QuEY2FYofmagv65udSj5RQWBRFpu7dxHKnZIVZkJVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C6FLthaj/nZMJKh8UDmhCsePG5WZtnYpsLx+LoP491o=;
 b=2PvdTHXJdEedyzJhnmNRCzKo02asyLyhfoT6RLmg3hiJXzDfrlizOuTHxLwmhB9vUxmZQDoHi8yjOGOIZy4RF1eTWPPCXAmeL59NkMZj0E5ulR0PvT3SEymvkzST01OzvjmMeL4ykbBkEXTuQJaoYczVuI5p6Sr37tsnzZeE7b8=
Received: from PH8PR05CA0004.namprd05.prod.outlook.com (2603:10b6:510:2cc::23)
 by SA1PR12MB8597.namprd12.prod.outlook.com (2603:10b6:806:251::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:53:09 +0000
Received: from PH4PEPF0000B60D.namprd21.prod.outlook.com
 (2603:10b6:510:2cc:cafe::a8) by PH8PR05CA0004.outlook.office365.com
 (2603:10b6:510:2cc::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 07:53:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60D.mail.protection.outlook.com (10.167.243.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 30 Nov 2026 07:53:09 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:53:01 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v5 01/12] platform/x86/amd/pmf: Fix clamping of Q10 accumulator values
Date: Mon, 30 Nov 2026 13:22:14 +0530
Message-ID: <20261130075225.3173698-2-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
References: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60D:EE_|SA1PR12MB8597:EE_
X-MS-Office365-Filtering-Correlation-Id: 28a5514a-0696-4cec-1543-08df4eb6f9e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	muWl0VY8j+QdEWk3W4+Dt6gYTIroyK6+6EY60tiFqgnY80l2bdjXweSWuo47eouyu80hbJW50u3+spz1sQaPIn8zRIi4FNNAcuOs8dB4SJfVGZccxRuP0UPXAU2buc6dsPYuC5tSAi1tA09UbZ85lf+DbPqRx0CHuBvn+ryiIrWHlX20xOqUP4RY4n1HaOuRHi9uh8TjxmeU9nTdRsgpxBraAAZ9D9ERWV8LXxbtjN7o03mOCMiJmILQAWf+deagvOlZuFM1KG4OI648vUwBngKkylsjUO7LjHc6Nhrx2qtXKfwruMoHf/lciHSakrWZuLRU2Rl+Dylr3VM56zLTTZPTFxxTUXwdcR1XNPDTxkzjNrY+DxKTCd8eIweqt6Yym0y26zXPoSjRRgNLaDzrr84QwehV4K9PrHL6o1cZ9T0y1Ap5q4k+hTjfdp27eVElJ5thgaWDHFknGB8fLnpJ070wO2YNywj+IAbRpwD7KfZEZozk1rak1V+tyTdf6mMlJ8RgPR8gXNuPNpebZY3l8nfq7AjR+I6fWI4zMFf43WOacPa+GikpXAmkk3OtJEOfLf2LU8m2HHJWUGi7cJ566GtvhOGLxWUbPKMrH+9QFb3a5cZuo/W+GoXg8eFeiaYLnQ/BQamzI5rjpfp6vkiCX5tNy2G063PVXAQ7Fsvcy1PpfOVqn91gv2jrDZQ8ewjDI8QAgN7Ge461ecpAjEgTTA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jUEBdzb1zdq+bQaGCXB7k4r2ZacH3qfLFegr1CIqRo5vsj6ubPCSeyI0IWSYSdxfr/lAb1FJxQtpi8KdPRh3N4caHj/SXnniSFK3IDloCVCf/lF3YvoIRZ3csTj3wAQEwuie6n9LyEUU97F9uiriHkPEUNv57vgKM35I9b1eoCKpmdDH9fpR6G1nSeq1F/aYpu4EUQDv5882zwWZpWziX8Zsr0BiAr2Bp8aM4iHTqu9kZb+YofhC29cm9Go/+gPOu40Rr3LSCKO6nhO54jJM3bqfakbwCq45oGR6O8riHVZThGSfmg7SSQRV2RwC0GmXkf5SZBIaeZtRYWHxtK0sNhNLRP/p1kAT2kSYMOj/TyWzxP72Hqqjvam05JA1494K6/oSQASyRhqCQ7EQ7pjFmkSib7KHsMa8ueO4Yi6Ol//YgTzspVRlQP8mIdMITXPU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:09.2909
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28a5514a-0696-4cec-1543-08df4eb6f9e8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8597

min_t(u16, val, U16_MAX) casts val to u16 before the comparison, so a
value above U16_MAX wraps around instead of being clamped. For example,
an NPU power of 66 W is reported as 464 mW.

Use min() so that the value is compared as u64 and clamped to U16_MAX.

Fixes: 641b41a7a125 ("platform/x86/amd/pmf: Add 1AH_M80H metrics table and NPU metrics support")
Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/metrics.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/metrics.c b/drivers/platform/x86/amd/pmf/metrics.c
index 6bad7a409ddd..43064d8e1eef 100644
--- a/drivers/platform/x86/amd/pmf/metrics.c
+++ b/drivers/platform/x86/amd/pmf/metrics.c
@@ -32,14 +32,14 @@ static u16 amd_pmf_q10_acc_to_mW(u64 avg_acc)
 {
 	u64 val = DIV_U64_ROUND_CLOSEST(avg_acc, 1024) * MILLIWATT_PER_WATT;
 
-	return min_t(u16, val, U16_MAX);
+	return min(val, U16_MAX);
 }
 
 static u16 amd_pmf_q10_acc_to_int(u64 avg_acc)
 {
 	u64 val = DIV_U64_ROUND_CLOSEST(avg_acc, 1024);
 
-	return min_t(u16, val, U16_MAX);
+	return min(val, U16_MAX);
 }
 
 static u64 amd_pmf_avg_acc_metric(u32 curr_counter, u32 prev_counter,
-- 
2.34.1

