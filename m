Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034043;
	b=vf6QfPhN0EhGs19PZLuT2xz0slWE7dDJHaR0GxGzzs6SiWJo70v1x0bgku7J+xDpig0q
	 bm8KojnFdzu46tVx3v8/75hxSY2Sm+tDIoEQUdYZihiLCJEUdh8rFyDjJudtzSmkrCp7x
	 sCq3HznKO0hAT4QjaSJH2lPrMD3V8ppaQP6TDgBulOO6TzMmVQj8t0IUxwsD30ZPgc28e
	 L3urPm1mBrB6ZF01fNOBrGFVbd3uM7XpkYWsYUeFZQIB4Rsj6WDBu1b9NrBQAb6r01XUw
	 /eTDJXgdblq/ZDRCNd05pHdeG2AN1P28m5iSXd8xuj7GQj3TNah31f5e3q8wxQKEbfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034043;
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
	bh=xTWtOis+BvZ4g0BAUbYOZ4VJ601NBB34hTiyXxX6N+M=;
	b=POCPWLYxjNWNV+LFPDr+r9QTYHvPQrOkbcUv3LQFXjdkWZHHXD3TuKWZF02jdYmZzU5K
	 aUBR2tc5DK7Zt2yfLYDN0o1kwB9qVH8AMcuTM9Y4XltV70YKDPHbXPMvIM5hdDay9zmJF
	 1122PLdkLNL0Ko1wB2R/5+YXoxdRkYL34gGbz0rcoJn9GbfGVzb4H68//5gV8Qnbq9CD1
	 ZRH7qIjiXYoD0rxOz60Lp9A48j9YXcwXCP5i17EKA+V/ruuUQTM5fnDZytpoZ/Pi4xO6X
	 FNzPv3wbbkcEqClcrBnBuT/IjCZ6n71ct8sAhIWw7iBaiisCdKYGhzXOV8PO5ZEqD5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B4XT90da;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.18
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013018.outbound.protection.outlook.com [40.93.196.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F55E606A327
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 10:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F55E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B4XT90da
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C/OBwFLSAsrFPQTaHtlbgAn+DKMvvOkA7HEMHK/XbH492WaJRVTOBSszOU/Cq68JJrP6s67r9Qdg73lQjzNqlCPc6YfmeSJw71A99607PPqxHh84oOLklBqHk78P5cHsFGMkeuRGKS/6DWGejMgC/NqYydwrD5p76PN2IrzaKLia2dcyRrKWU6W2G3RJY41ZKayd8x0dR6/JVwUOJWkCSiEZ5wGFk2eRCCKucJ7FiKLdZhIWwVs1xutRMgX5g11HvHwEm213PRnTv1utkXEdfZPTcUC0+H1+wNCxbZSeZ7NGAOAzN+PRoujMe9zOaivKcU3BrM84NbyJ7G05gzAgDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xTWtOis+BvZ4g0BAUbYOZ4VJ601NBB34hTiyXxX6N+M=;
 b=uMr2AnCM9yxMk31kSBSEgw63HWz7kBCP3aGrb4WRhdj7Kni5UzbsFL1R/YvdW4tbHNXzxtnD64hecyzndFd3hOHfHNy5DgTg8JiciUuTBU+VizHRiY5CWl58iZ9Nl52qm0Y95nHiD7o1Jj1cegKHJolPcUwS7MA4jZzrXPig76zSHQ5Fbv2EuHmzp42vofHoouPRlokV55SxVVqyduXeTCDgSHT1bx+1vAS+PSNFvXerow5PZ+ToYkQXSFbC0aXHTyKCD5ZJDelNBrd2cK+paWMxf/RUf6/mdyiy4K6jdYSf+3IAP84d+ADqtDunzdGFmx14TYHxj6LbbBHukb9jOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xTWtOis+BvZ4g0BAUbYOZ4VJ601NBB34hTiyXxX6N+M=;
 b=B4XT90daP+5+3gVfIHOKC2FrgTArTWHsYt/afp8W3iuwlg8kcdtaFSdEQYVfCuUXMLqdvlN9+RrbEij42+TvKar56mO1lHJdkqdnLJiXCCv6W7DZgw5vJIuNJj+U8sKQ8g+iyzBCqleGodQfijIS/PCcmnrxy9oQuthkCh+35jM=
Received: from SJ0PR05CA0106.namprd05.prod.outlook.com (2603:10b6:a03:334::21)
 by SJ0PR12MB6853.namprd12.prod.outlook.com (2603:10b6:a03:47b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:20:39 +0000
Received: from SJ1PEPF00002320.namprd03.prod.outlook.com
 (2603:10b6:a03:334:cafe::82) by SJ0PR05CA0106.outlook.office365.com
 (2603:10b6:a03:334::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 30
 Nov 2026 10:20:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF00002320.mail.protection.outlook.com (10.167.242.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:20:39 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:20:36 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH 2/2] platform/x86/amd/pmf: Fix use-after-free in amd_pmf_set_ioctl()
Date: Mon, 30 Nov 2026 15:49:58 +0530
Message-ID: <20261130101958.3655850-3-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
References: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002320:EE_|SJ0PR12MB6853:EE_
X-MS-Office365-Filtering-Correlation-Id: ecefb080-5bd0-434e-b632-08df4ecb94d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	Jks5MPEJFqYpux03vOTAEU8zJ6NQLvHfFIJcO7aFCGZ+Mk8zJGinRm0U87BdudlKqRpp9x4SV7f3KTr+hA+Prv6NYYmgcz1EFuEuH0QDz5gsVHSN0dAxZOD1JkCyRdzamTyS/CfSFPpyco2O97KgKsuqlEo6MDGBSgaPYNypWlxEWc/64mXuFQe/sLSw+MpV9ACLOt+tk2w9yH7/egFnevvAxkClnbnxhh9vgj9ladUlNdvQV3H6Ri9NExdVxCZf6W0MZQED44dzKj8P0iXhIfYJAiyYJ68UlT0aziBRIgTiXeLIdCZi59kGNywtRYq+H8eArghXiJLhqWqNE08nhuc2uTSZsmM96Z8qkes4pEyx65PoMzQh8GKtKlDN6bpd3NseJiBrrKlGfXUxEV2WkY2WL60ws/1F5pS05wk4kGm3WyKQro5BxesTHWYqXIw6RtCJTypvcKH76jHSLxNNpYOIMLV+4prQVDYm4AZSF8vVRoosKg783Qmk0euJS6uUDIc1341sggIPOK0kIZzvQbSrwO7Jvr5O77z5E2XcwBLpMXSUQdw7vwgHitAel3YgeWbYoAxxNIThZwULT9W8et3T196dlryLudPOH7OMLJgL3h4EZjiZAj6fUlOiR9sb15kxVWsVx2ghXnWs+SeiYdRQwekgaEWKnAE7ialyrR1pXDl1d8XvqHKJeg3suioGN6wwCRiJ9s704RgT7Cbgcg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	y0ksnohmWcHdxIkbWGgaAk+/hwwosdWjr/uAj4W9/GwYb8Yh9gqTJQB1cxwMQOgWnb5JoavlgPcDenFpEBqeEITxZStXmfOCYSGfzNWC3P556p+dLwwG5rjSQvPxYhBdIVcihDX+pRqkYzKUkMgxiIJ05wSj9/mrZiIPfmKaDHbGJC6rfaQhZFiTR1WZ1/FGH5zSWzyWapyMeKbpfXY4LM6K62YFP2dUWl3dUD//XdZDzXJ9CBIKpvKQukDtUT5IKDkRPFjRzKXkVLdn/ogLPVAgc5N8Wipd9KvG/S2/6de0O2L7zBgOGDjMiP4Up3+OcMpTTS2ogW+UtQ6Oz0xkmm7OrILM+CPAdpVXlkGS7bZjOX8b9TYQecmnrQVdLDQPVnTnf4z7HLD2mXv4crnqFm/k7sI6psjIzjhMiqjY8s1LkcPN0stII4ZPNJNdtKbK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:20:39.0917
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ecefb080-5bd0-434e-b632-08df4ecb94d0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002320.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6853

amd_pmf_set_ioctl() takes the device from filp->private_data before it
takes pmf_util_lock. Unbind clears pmf_dev_handle under the lock, but a
file that is already open keeps the old pointer, so an ioctl issued
after unbind uses the freed struct amd_pmf_dev.

Take pmf_util_lock first and use pmf_dev_handle under it, and return
-ENODEV once the device is gone. filp->private_data is not needed any
more, so do not set it in amd_pmf_open().

Fixes: 5bda82c797c9 ("platform/x86/amd/pmf: Implement util layer ioctl handler")
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/util.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/util.c b/drivers/platform/x86/amd/pmf/util.c
index 2befc1b14842..1d604fe7d778 100644
--- a/drivers/platform/x86/amd/pmf/util.c
+++ b/drivers/platform/x86/amd/pmf/util.c
@@ -79,9 +79,9 @@ static int amd_pmf_populate_data(struct amd_pmf_dev *pdev, struct amd_pmf_info *
 
 static long amd_pmf_set_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 {
-	struct amd_pmf_dev *pdev = filp->private_data;
 	void __user *argp = (void __user *)arg;
 	struct amd_pmf_info info = {};
+	struct amd_pmf_dev *pdev;
 	size_t copy_size;
 	__u64 user_size;
 	int ret;
@@ -94,6 +94,10 @@ static long amd_pmf_set_ioctl(struct file *filp, unsigned int cmd, unsigned long
 		return -EFAULT;
 
 	guard(mutex)(&pmf_util_lock);
+	pdev = pmf_dev_handle;
+	if (!pdev)
+		return -ENODEV;
+
 	ret = amd_pmf_populate_data(pdev, &info);
 	if (ret)
 		return ret;
@@ -115,7 +119,6 @@ static int amd_pmf_open(struct inode *inode, struct file *filp)
 	if (!pmf_dev_handle)
 		return -ENODEV;
 
-	filp->private_data = pmf_dev_handle;
 	return 0;
 }
 
-- 
2.34.1

