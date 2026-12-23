Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045622;
	b=Udpgy6ilNuqBoF1mRpC4M0GLOH1Yirs9USmO+M2hrLyXdD47TXZl2fbn63P9AzA4Ms6O
	 sbeCCnLuHOaSgiUZHiJjkShXAq60faAojNel6Jh9ET/zk2AmFQL5mJJy1iQDb4Fo+E+vU
	 pVjAfGtwx0ngKYfowZoCthFB2B2R03JgIG4v0rpa5Eahp0q7k1O897Z3IcETNqNaMdlEU
	 fotXzeYqzZCLtyN+sQ5d3UTOwOY3KDC1BY7nug17zq7KfFKZnPdzR2RlYUtMJ4hYvuvew
	 p6FdvsfVxJ9KpXUxFA2sGXm1bwgcR0Wa52uomIPaq+F1B2NkRzZKFppmEUE8IQNE9XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045622;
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
	bh=3yBfrf+Oc5aLyvyxDNRpgaQ3fpzm6I2+lwmVhxhDEhk=;
	b=ssem90u4nHpFObqQqpz7vlR8oniCLzjjsbZvSMWJoqQPvV6P86arF4sGfyPsuMBy3srw
	 o4gaS/wn4fUc/Ysh2TcsWHIPCY51r3JtxXpSkIAcIbBMDCnVw780IdtPtXxDhdd6Lgepn
	 nIbfuqdY3UR+DGCCgpZABv+D17kvX/f9duv77B9U7MevenyttJtWknSUeKu3OHGeMHCzy
	 IfdHQvghy/6biNgm6LKjAWgxyfGCLDqMKHK2iappAr/C0EYmGfdocvvoG/UTZSWW59HTz
	 Y1d2CMCOmiMdjQsoEViUHIIGguRhKZDUO2F3Adc3SD9dR9jw4ahpJgzJjO8jr6zmYgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u+6ddhYG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.42
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012042.outbound.protection.outlook.com [52.101.48.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6E4606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u+6ddhYG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hQHjf2SZjzw0WvPuKzw7KYuLioZEmPIL5go710lNtxiEubcvWCqRhFmbTEpP4yBtWs5TJ0SeMXe6Lvzc1bigrZc383LT+fWDhbMdz82jo2EvA0FLQhKZG9NR9lPaaBHUMnhyo/nOCnpj3LD+lXKz3kER6GAnob6Mc0uI2klzVlQHvO9umtN5cw0pra62VRDezpSXsXtc+QR1dZsfx9t4DoT+UuP1KfUYPLsAkHu0uY8Nsp5TKGEwidx82Gi3RZc3cy+xjB58MI3gMECDKSRdva8J7VmfzJ8HgPvzVpdpBMqjw8yhZoj2M685aPwtIoVbtYWIiOpQahipWSX1zSNb4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3yBfrf+Oc5aLyvyxDNRpgaQ3fpzm6I2+lwmVhxhDEhk=;
 b=pRI2Xbsyt5+L+35jD2nMDfipzpu12XcaP6CrduGGcw7LufC9il7TnpVvu3OfQsXadLCWzIQMuLMv61i4P9SZ5rB7Zz/TmVLDciNfJqWuJzb9k7ft54CkCE7kqAjkK4MbP0pq04e3ZwHnjTimXLLtQAzgPr1wmXfuvk15wEWuEPwedLoauO9zyLeYOWxRH60jMBL5MV1decJMdBW9dDIVYsqF1xM81lEv4QyXAuGz1adncrjlUeSHWc5t48RRs/X0QCaQCtKxoKdYxmc2PA3huaNp+YcjC37Acn9yefUNSWFLPQv4Wvl1T8T7E7xz4Y5IWdBi1266acR7xm+Q5GZBvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3yBfrf+Oc5aLyvyxDNRpgaQ3fpzm6I2+lwmVhxhDEhk=;
 b=u+6ddhYGJSKbFthkvpVqyS3a7j4LjROBR55D6dGezVtHzkvQKQdH+uYIQVu+GwpyvMl8iTXUWv1Wfhc96ERgUXSI0HWOXB3BuPBVXztP2u5av5J+t1nHApvirVVuIUA23S+nUGUY0S1GkuMjZqHmpkYJ4iFIj6uA8uCKUcLr/ls=
Received: from PH8P221CA0036.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::25)
 by DS4PR12MB9706.namprd12.prod.outlook.com (2603:10b6:8:277::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 23 Dec
 2026 17:06:57 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:510:346:cafe::8d) by PH8P221CA0036.outlook.office365.com
 (2603:10b6:510:346::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:56 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:53 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 11/12] platform/x86/amd/hsmp: Document existing per-socket sysfs ABI
Date: Wed, 23 Dec 2026 17:05:58 +0000
Message-ID: <e5df8661c561483251dfb24bcb9ac7fe1e80d138.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|DS4PR12MB9706:EE_
X-MS-Office365-Filtering-Correlation-Id: c4cce3aa-f9eb-4f04-f2cb-08df61172680
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|82310400026|36860700016|18002099003|22082099003|261102123227099003|261028144727099003|10067099003|261026121527099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	FlGQpeb/yPjgUh15YX4RHSvxzwr9MK4AJoA1OrFOjp5dZXSikMu3ZxdkYUy1bPn6xyzqUBzpUpj3sXm+U0d4sOxA1yfqvtvvyHgDfeuD/7Ud8NIvA6WOOyhdoCoPE95eZMEA895l7uV0nxcl3zzZWFK7PkSytIglm8C+rtaOZgz5AlVYlXUivmX+nJjDcKAZPzgEWi1hWYlqHMti0whYcF0Fc/XExlMclt2huidyvvmS4wBz6liVoeiTSiWdVVvroLXBV1sgrL0BUNqPwkvnHs54jSX26PonNKJODRmsJ97IryKp+vn9hUAayKbTyXmlcXaFfA539Bayier2WBN+T2q44EdsbcwoIl7Rye7qu+mKGi2Cz0/eeo45C6r/jSem9UmDEJN1B+r8ZwMsdoYfzIBDL0D7Vywh3trf1GTPNzwqKQUIvARJRpwJsZDa4lSTiI8nahttrTWxAV5hII8F8t70fMfuG8LiivtIrJrh+AytTPkn6ElfUKwvDaS0bARwTBnVg8D1C/kQBzUHJNcb/bwlDYiGDhgHA4iJv+AkgrVqjRSSX8JQYf/SRbvp1hijGrNg/n33HqY8r5Nw41PZj2FFjMvq0BhR5l/Zn71Wk8zgj4o6NnML16KCinbkdsOUcQkBVzN51UTUocNH4SxclckUJ9fAB58fC0REJspxASSwBvb5KrJv0G+oxIJgJbFruTkTlZpIElUAemL6obtN9A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(10067099003)(261026121527099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B8Z9wW6KUk+LoEdSF5b+CCdV5cNB+oWEasRKxkRJUoxXVLGUKcatxRLQJOpZVL6nRls2tDEw2JjIFR1jlbyKh6k4/xZMh95AFBraTx63znMv/shRp1cEVBrJH22vxZo/8Xa0CpYa36nroDoS6gQ2aay2W20NKEid1EqNDpw6EtC7UB2dX6wyoF2R10I4rBeBTzptJenPeXjSyy6hb8SJ5mllNxp3dkSRvPcXhEql6WX6VtuRN6JzUGV7XpRkDZqqxV496t8g5f2CJe9YHS4zZSrn/kvTvo036cPNFSXQRV484bRsRzoGHdCIEsh/tyhoeEW1Qzjy5ym7amIQvXydMvAPAOhy6ZUdqQa0V1NuFgOJf8A4995yKXt9KsmeGCSWvjLlu8vKOAusO+m3THuPgHGwW9Zn6/fz3CvVT8Ybw5wDCDCNHJ6LZEPAx6kdyI9H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:56.6728
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4cce3aa-f9eb-4f04-f2cb-08df61172680
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9706

From: Suma Hegde <Suma.Hegde@amd.com>

Add Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp to
document the existing per-socket HSMP sysfs files and the amd_hsmp bus
devices, and register the new ABI file in MAINTAINERS.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1:
- New patch. Add the Documentation/ABI/testing description of the
  existing per-socket files and register it in MAINTAINERS. v1 only
  updated amd_hsmp.rst.

 .../testing/sysfs-devices-platform-amd-hsmp   | 66 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 67 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp

diff --git a/Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp b/Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp
new file mode 100644
index 0000000000000..5a66f64ba1056
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp
@@ -0,0 +1,66 @@
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/metrics_bin
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Firmware metrics table as a binary file. It can be read only on
+                HSMP protocol version 6. The ACPI driver also creates the file on
+                later versions, where a read returns -EOPNOTSUPP. Use the
+                HSMP_IOCTL_GET_TELEMETRY_DATA ioctl on /dev/hsmp for atomic reads
+                on any version.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/c0_residency_input
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Percentage of cores in C0 state.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/prochot_status
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) PROCHOT status: 1 if the processor is at the thermal threshold,
+                0 otherwise.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/smu_fw_version
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) SMU firmware version as <major>.<minor>.<debug>.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/protocol_version
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) HSMP interface version.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/cclk_freq_limit_input
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/clk_fmax
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/clk_fmin
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Socket core clock frequency limit, maximum and minimum, in MHz.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/fclk_input
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/mclk_input
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Fabric clock and memory clock in MHz.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/ddr_max_bw
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/ddr_utilised_bw_input
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/ddr_utilised_bw_perc_input
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Theoretical maximum DDR bandwidth in GB/s, current utilized DDR
+                bandwidth in GB/s, and the utilized percentage.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/pwr_current_active_freq_limit
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/pwr_current_active_freq_limit_source
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Current active frequency limit of the socket in MHz, and the source
+                of that limit.
diff --git a/MAINTAINERS b/MAINTAINERS
index 2eefd4980a0ea..e012aa0987a5f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1194,6 +1194,7 @@ R:	Carlos Bilbao <carlos.bilbao@kernel.org>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp
+F:	Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp
 F:	Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp
 F:	Documentation/arch/x86/amd_hsmp.rst
 F:	arch/x86/include/asm/amd/hsmp.h
-- 
2.34.1

