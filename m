Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273940;
	b=CkyUdRyaNLTG3QemGBoBP4sDf/zYwsgrryEmKHn72ka/vC1hhT40L4R8a1mDi63WvOyJ
	 LjQd02NWshgnOCwScXnRy0BiKSyi3i2g+efTARzGUt/NNfs3DF2taqkWpLoXPr2V1KqKu
	 fAOvOv/I32U6d7B5vHNab+dIYtEDopWQOtqfSNvvkXO0SBH3fjieMFGjDMqjpHjPrrCBM
	 0JEER5zYo5LwV0riv0vcUixpE2DyOGmf5mdfXgHARVrmsI8iud0LUEEB9rcViTyRdJxWA
	 mRKxLCDPeoK8ypKovYdq0bmrhExzgEbm+CVW73vQh8NawA4mS09cvSvhNtMAXhJfe/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273940;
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
	bh=p9ShF5cPBBzxHEhNFS4xn6fqf/Ytdo1JQo128nRyrn8=;
	b=EY8kQEZ6bRBLwarD4bWlBRgfZeMZAHhPJynwC6YLgwDYMtb9WF6DpCjHLn3PoENUQge3
	 Ldbc7KaU/UskxJrntijx90rXflgaXWN3kmad4OwNIh0DRjsH3/ETp/k9Dd/JYREL7Q+SI
	 DNK7vE3IkL8y9wDPw1XwIiwOCpVVWvjIEvQ3CjHzHP9aRl3jZEoPt3y0PDWNc/1CHlpwY
	 D7/fp4TsNaXv+cVpGKmYalpmBJMktRHTvr87it4S9sBot7wzh1aTmBH7zgVfNYReaMZ4Q
	 fh6w2T+FXVXAde89aJr9j3eo65FHd8LPbM8pNX9vpsJ+FC6+S+eVSTVWSAhnq+JpchA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uh0O+Rsu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.57
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012057.outbound.protection.outlook.com [52.101.43.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBAF606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uh0O+Rsu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VFCXEeEoYbl8SbNiC4L/IEfxFxh2ByFULjFL5l8oQhiakOyRlVxG04rzxZYgpcTfCkeF04IWggY0v1k9qr9WKja+S1B+GHaAzPnvQlFkSOZ7rqWqDoXnLI2CNfZ391vTTlEr2jNlNMSB0VvG3zmvJHWpN4JaJPjnWjTYai5QH9H16oIAHNCqJZ/YsaIdnKJ+La3wbXhGr466OmMyY1OM08ikk7sHmjbAMMEOWw7aYOYS5UW9kbbwcxc6zMjp94X8y1+25NfQJCC6Sb6zlWVs921wmlBRb5CGj+1fiZb0SzEc2Wp/lgiTCoLCU5kfuEVILY3p4Lbs5KwKCSMpJzLYIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p9ShF5cPBBzxHEhNFS4xn6fqf/Ytdo1JQo128nRyrn8=;
 b=TpJ5nmoUSV1YySHnxbpcgaM9DsqraVD21vaHClq9eCpgfmuUEO0deZAsCvfUMYJQb+RubZWHkHYFe6sDn7g0x5NAvEM8E2KZ1TtTnZlqsKwcx7KaWxLgW9wk/LdnRr81TD5FSZRvzimXgbMwpVrLjsAVQayxuf3b6Ta+aLVUZlTxzOuE3eocYoDXsNLC3unosIQD7J8EyvNQPSjurzPkAqITrJGPbDSICiKgS372yW/PGeyvBgIAje7pcpJSXZF96JQqHp8ZANp5GwA2xFCCVgIjJsHeVNEkFGw5vDlmsK7xwqITg5B0qssbhP21QSH88DMnLfcT5LKbvnV+skKqrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p9ShF5cPBBzxHEhNFS4xn6fqf/Ytdo1JQo128nRyrn8=;
 b=Uh0O+Rsuwh1jv3dZXBH7I+p71TK4ZEaupTw72Smwb5uIRB38ChxsZgWXUPeDp5JhJaIkTtRqv+tI2K5Z9qm9QChb16eA+tkBFYNtASGet0GYKfJnZg1Y7841RCZHIuaFGEsEQrNAs/KvRQdELx1dwgGn6LhUY7eaSmT5ftU4bkU=
Received: from DM6PR12CA0005.namprd12.prod.outlook.com (2603:10b6:5:1c0::36)
 by CY5PR12MB6371.namprd12.prod.outlook.com (2603:10b6:930:f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 04:58:55 +0000
Received: from CY7PEPF000000F7.namprd05.prod.outlook.com
 (2603:10b6:5:1c0:cafe::1a) by DM6PR12CA0005.outlook.office365.com
 (2603:10b6:5:1c0::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 04:58:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F7.mail.protection.outlook.com (10.167.247.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:58:54 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:58:52 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v6 01/13] platform/x86/amd/pmf: Fix clamping of Q10 accumulator values
Date: Thu, 3 Dec 2026 10:28:23 +0530
Message-ID: <20261203045835.2332883-2-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
References: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F7:EE_|CY5PR12MB6371:EE_
X-MS-Office365-Filtering-Correlation-Id: eadc1113-4b35-44c1-80be-08df50fa21b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	lWAZEdo1qT/NJvh/3lcbDHPdex0Av3lmu+mmj681LxV5Fh5r24WziLKx/sQIutwF1nwvepY5fsrtgFfEGJfFp57hpo3lOWlwYnt5ApZ7zDIsmd3ZbeIrXtS+cxw4jTHWbdBAC+MBU4oVWYllLE4QDQPD3+tlqxYXl0lJtE7dqM4eGPKRImjLk42/JZo3x1PVsM3XlMj9KKRfB6feahHYgWH7gNlHrDxL5u8aarlolArRbuclY0d+Zif3VNfEfNTzYtA3B2FVzXSGWuGV5nqtWVBkNZ0hQHAIGYZwp8OnvE3Hv8rPDIkH3uNwQIBtRYGnj59n/1fDHUprSuGXFb8w0dyNMvA1iE4GT0ME1rs6SbGmFMyjqJSawxnGo1vTtxzmpZostPZTxY2AhW5YQKZ3fI8GCd5LLfgUFRSFES8hJRMhkbsHgoWzpQ3bOLXN8t5bHI/82TrGBkj8x73NODpcElJUcaKihtHUccj0IQDqxd4AF8K1YQyDtf+zh4DfV3zu4apbWU70tbCeb4aH56poCIvj3FkNeotidTdk9pY1kZ+ks6TbJwNOpTi9LjbK7bj+V1Cjx8ecuJbgSwyjBeeL4UGYb2OmMvjKWaHaCTJA6i0TvazOFqcv3Sfx1Tdcw3apRBQbWnW1WKIoEvxVWQP0rTUcvirv4PQVr5PcpIBApWG0E5JbRKNkuALD9Qd4XGd+qHCPgur/saPe49O9OvAI2A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	E4f04VHLRZ9xLw/zybSpOXN9vG0vgGAn9s6kzyvA0P96JZU9Ih1k5bcylETENoVOPUzMiHSThTG6fkDUqiZcUs0eWph4VWKCuvrjYvBsEVr1IAaKu/Dk+g8/hBaRS+AwnvLegcE7Rj0XFzElHENBkVn7whwsNp6H6gldkDj6+G07ik47HJ4ej54gpFlW732YPXTUOQ6t6jzxqNaxLQn2vlZXOj5bBy6nseowhKPaNU0q81JzOLaqFIB5HExsk1RtwnfGeQcb3BHEwU2hx6z1bgDw8TqKO6oPKcTPT9vxWqD57pnM+TF1kMav/KzSmpswIEeMibra/bOJd33yJrRt0fxSIpBhBTcm8YT6Pqc+spG8N8YN2P0qwW/Kp4+JS/f53RcYP0CAEjE85xTU7ubWnPCUb4r7K2bQSC0ORF0J5LQUFYV/mF1ksbkdOF0INBSv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:58:54.6843
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eadc1113-4b35-44c1-80be-08df50fa21b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6371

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
index 375f4fb994b9..acf29cac8998 100644
--- a/drivers/platform/x86/amd/pmf/metrics.c
+++ b/drivers/platform/x86/amd/pmf/metrics.c
@@ -34,14 +34,14 @@ static u16 amd_pmf_q10_acc_to_mW(u64 avg_acc)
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

