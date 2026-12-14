Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229602;
	b=I2yJjn0fNEAhW9K8jYo5TIS3xaCFRRilFKDB6qHg6C4M91cK/mU6phtFgroI6E8jQA/3
	 /Ir2Liha1u4ULJSqinY7T0gN8WStVjRbeXsZANlP0IoQt6fscUb6TVUqUeD8z25dQtwmb
	 Mtl1fuhwibrqnZBnhplL7c00IBniO8+MH8P7v9Q3m2SwTmfrOMe8qk+eyDdDFc1ZYtRNl
	 oU3rQIp6l2MawFKH2EVad5GdYMR+8w1VHbnaQh0rNgGm/Xjj1pGWK9FZK2+hZ7Crt6ijI
	 YUYeRozLYTinT6laXvz9Enu0YKB2ry9i+3GyhisAHPt30QV8XngtsHxm5GErVvydaGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229602;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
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
	bh=G6sWokTU+Jrk712+u4ZBHvzPOcjaPISN78CZaQe5r+E=;
	b=cW9kSYtCCAOI9pUYYE2UGvv69BBySQd1mXsklje0FI1lm+3bTcT+TE25JRzrI+GtAWWy
	 NjoD6wbWYS2KhQtOmr12/aUnddsicgfsxtCAGEXBhkuF+eTXJtXRF3fCqrh1M/9Pa0N0W
	 APCU7rijkwJS4m+hl8WSCR+ga0Oello6HkShTZpynT4BF+sXDUQxGn6greEJ8wAG4djOb
	 byhSk/BBFFs9rrp0xjQfnGBJNOXUrECZ9Kuc/bPwZ0efFcUsFjUMa/o5wvNzJFJZrJk2D
	 n5TvxPwrZNRQM1Qz7gSlOfWEoVtMHOU4CttQG6s6lRNgXL6hM7zCZHXX2ebENyhla1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mHsqoxTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.17
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013017.outbound.protection.outlook.com [40.93.196.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54341606A31D;
	Mon, 14 Dec 2026 06:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54341606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mHsqoxTA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R/OVr9mnawtC065z5D+/NNxhp+R/aynL8Q5GlA7hcmjn/oJ0SYq7PwDLxkh9Zl1SSZ9Ec+BDjziYbX9plMTAf3VwccuPfv15XQY5n+7y+8zGIOBChT754dz2KOdMMElyniVzPZCFPy6cQbdozZ4gez+QdltJDxhcEgtGkSi9ISkMWELSVrwckYh+TZ8+LtbyS8W3eqogH/olGxNB9Q7dKLK4zJ/1GThewP04uLGUwxIiHtMYdeRyRNSMuKuJ7gOM6lNzSqim6KOpdgcOsu+klwgnPmdOuHWpwyMRvnuHUaB+t/aTw+BVDH+MbC7KG7C2k+9cNzySGupi1twSQnbqBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G6sWokTU+Jrk712+u4ZBHvzPOcjaPISN78CZaQe5r+E=;
 b=ZOEf8z5nzzzu17iB5ahB9jcfEFieOPlwVPFq+YlnaeTmqBKfRKsmPV828n0uPIwtGDjGdikMUTNmh730Aco5N9Q/zOY1DCyU78kwlbvc5qZ5llCQsA+06B9SYNmXU7EuXkaSH4GiXLwURAGaplVyIQt+SkRkMnyPhbMGIYeUj814tgCTOPMxKWBAY7aQ9tvHhmuu4oOExneUH31x1hEf2RxkBn2q/yQJb/L3lMnzXo/05DAx4lkDVWBNexM/KFUuYFVxkWtPjJNMb+zInN9E8HT+ofGnY4KNPUN9WGqhaUeWn2lmsgJdDR94R/eqMPFMt/IJhZZWaEXWz9XsH1autg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G6sWokTU+Jrk712+u4ZBHvzPOcjaPISN78CZaQe5r+E=;
 b=mHsqoxTA1ybW4P+yGC84zver7I3ulcGguZviUjAzETL9i7bMW0Aq2lVgvI9VWf1pTyOwSIQmCD+Dq2hHgpPHbkPwFGIK1TgRGHsscBG8E2XknGLak3d22vEk8+n4SpQ8rNJjwSvGq9IVrPCFRL1MzohwsHwrqLcIqL2OFvF5NYw=
Received: from BN9PR03CA0880.namprd03.prod.outlook.com (2603:10b6:408:13c::15)
 by LV3PR12MB9353.namprd12.prod.outlook.com (2603:10b6:408:21b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 14 Dec
 2026 06:26:39 +0000
Received: from BN7PEPF000000A9.namprd05.prod.outlook.com
 (2603:10b6:408:13c:cafe::11) by BN9PR03CA0880.outlook.office365.com
 (2603:10b6:408:13c::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 06:26:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN7PEPF000000A9.mail.protection.outlook.com (10.167.245.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 06:26:38 +0000
Received: from dcsm-trdripper1.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 00:26:33 -0600
From: Muralidhara M K <muralidhara.mk@amd.com>
To: <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<muthusamy.ramalingam@amd.com>, Muralidhara M K <muralidhara.mk@amd.com>
Subject: [PATCH v5] platform/x86/amd/hsmp: Validate num_args before the fd-mode gate in hsmp_ioctl_msg()
Date: Mon, 14 Dec 2026 11:55:39 +0530
Message-ID: <20261214062539.3017558-1-muralidhara.mk@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A9:EE_|LV3PR12MB9353:EE_
X-MS-Office365-Filtering-Correlation-Id: 8443371e-9c46-4f92-4997-08df59ab35c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|10067099003|11063799006|56012099006|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	+ILUJu3lvUPR4AwqeyqV1YccomS3wfT3dgQg/zqPsw078OVCbxpSvVRVh5nb37caqfqg0HgyN0HiIbz6Oa9HizBUdzjzna5pSTbXDX/JU1hekfrLJW4wk4938HVHr+qlrgS8QfTeDgLLtUEVN/XWIoEBeoiAL3uR/fNBhK7HQLaeeLXMO25wTOXRb7/JpUJybgBypfB1eNAzce5TLCm9A8380Bu2tmFjRdbkQOyEwH/sNfS7kqTUdtfdnKlmZUPuk9uLPuqlRVPrROIl3E/tDnFuSSNYDpAnrRWlUA7FFTDp73NbE7JCf0XLfxsJDdfFJX/FVkoPDKuefX4BEXg4UiYBtdmLnUobMkD3wcVNLhnQXaS3mu5tf9+Iw96CGVIbsWWvc4dQry2Q5tSyqn9fqsBnt+6kPmd8YMFgaN1z5MLoChH1StQqwB8zaMW8674ZJ+WQ4ZLb7AQ225uqQWZN3ac19fV0qsplkBHW9tSjXrPDpHWQZGesiF73xrK7UixrflHcCc5IQE2dLnQY7kc4oSAr9lVzR8K3wJYeK1fj2c9aD0CXJIRjXfxyvMPradusz7cGYJ43t5LCeBWJqKmV2TO4SzrMnFwovIsB/Ghqj9iS/qcaCpHZBTjudBGdS0fs/d6XVF7eY3ub/+muTX3eskJWFLUoS7o1dnSyQbs34qtQ7o5MGOxnORjwuVDWFxN9JwQ/Hnn5V7xBoc9m3B0kTQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(10067099003)(11063799006)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aH+2ewYoXN8jspjqnPxkWadu9D+1gBkVcEmbv+tCRZRe8TkJN52ghL7Lwy+96mjF1ENzLbunKd1T7q2biSuvsrMYhk1oeF0t57iId8D4ncNiH5WldAuS2SHdnW+vIiJob2gt/LLQRUNi05sQ2++Idw+xIfGksNnFALf/KWsYwyzqQG8OB4dtDehni7sFuv2EhvYTvm1Kw2YKviTPedM5NPN3WaAxcHVJ8th2juJYKBrdYi4Q9FZKVY/6tU8xVo0AaU28KTTjJxnHIanZBNZ5z+yeI7Q7FEPZp+WwgZAldYiP6lkcRq7m7MfgQUUg/D+m32qOSLzUPrCeMH0MiSw0jHhq4ZChz/26R//OGZ/Xs47lvAqKX/JAjBKtqWDgbvzW9I7ZFymuLtpj2w+QpymBBP6P1iRkB0Z35wXwFS9TVjFXFJd88hNWdljWEq2gytmh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:26:38.5903
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8443371e-9c46-4f92-4997-08df59ab35c5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9353

is_get_msg() reads msg.args[0]'s CHECK_GET_BIT to tell GET and SET apart
for HSMP_SET_GET messages, but hsmp_ioctl_msg() calls it before
validate_message() (reached later through hsmp_send_message()) checks
that msg.num_args matches desc->num_args. A request with num_args = 0
for such a message reaches is_get_msg() anyway, so args[0] is read even
though the request does not carry it.

Check msg.num_args against desc->num_args before the fd-mode switch, so
a num_args mismatch is rejected with -EINVAL before is_get_msg() reads
args[0], rather than surfacing as -EPERM from the fd-mode gate.

Signed-off-by: Muralidhara M K <muralidhara.mk@amd.com>
---
 drivers/platform/x86/amd/hsmp/hsmp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/platform/x86/amd/hsmp/hsmp.c b/drivers/platform/x86/amd/hsmp/hsmp.c
index 45d20beda946..635e6d5723ac 100644
--- a/drivers/platform/x86/amd/hsmp/hsmp.c
+++ b/drivers/platform/x86/amd/hsmp/hsmp.c
@@ -485,6 +485,16 @@ static long hsmp_ioctl_msg(struct file *fp, unsigned long arg)
 		if (!desc)
 			return -ENOMSG;
 
+		/*
+		 * is_get_msg() below reads msg.args[0] for HSMP_SET_GET
+		 * messages. Reject a num_args mismatch here first, so a
+		 * malformed request fails with -EINVAL instead of letting
+		 * the fd-mode gate read an argument slot the request does
+		 * not actually carry.
+		 */
+		if (msg.num_args != desc->num_args)
+			return -EINVAL;
+
 		switch (fp->f_mode & (FMODE_WRITE | FMODE_READ)) {
 		case FMODE_WRITE:
 			/*

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

