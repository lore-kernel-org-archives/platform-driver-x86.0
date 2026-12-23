Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045617;
	b=HPDq4VjbEb4w5JF/Ivv6dKzH6oaIFgm8QzhPaMsB9RXTqgNbogs5ipqu2z1UWa3ZehWC
	 GcIRCF69BbklYGp162Dzqt0uZ/znN7QD6/PWL/Vo8srC3rnnPG9bcCBKji7VT/xlj2lRz
	 7hOlRW4XQxD7J8qnSebNN6l7SOd+Dc9ZlRrG4Z6VPoY6Eryw+a/PNZMzPFkQ1R7BS5pkd
	 Uc4t4yaF0AFU0qjwO4tb+WD4w8xGTjVI3UXQMEWelgrKM9StSgWH+X/nwVGyC9nPwKnBq
	 b7aB1euta1NRy10ChsiY6YwFubegWq65MFnOZ//WjvXN/lfyGC6oBl2hFQ6H8bgrZOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045617;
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
	bh=PzJue5YBlvqTGT/4dlviAjjpXmhyQtsYvMEAYf+Leic=;
	b=PaWi8idyQN+U+JU9P6YwKKxIIzzXh9NSlnTOQeUbR4AwkLhgqXzO6B3f9OQ27gX9/qTM
	 AUBACt7YxDLCGn+fRqzSdxKwv1/Ga8vchvPoi2zQu/xwNmaiRIfKfDsFG53vFtwHzl5GQ
	 /+jeUN3n27H5kNHxUtFtPjbQY5fbN3xxA4AMsMoq8xypF44f9eYfRzhyvaECWv87xFM6+
	 s4PqdrvPOYHo/NZqAebgFbbvp1+NDemtzvblO/dZ+dWfl/yP/HJ8wPNHkcA4fIFWw8laO
	 qfcMRf6CuNErBFYB+t4oVBFI267sKQYT77gMymUx+GcB9WO5Asq8+/ddntOkb4JumsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bbrbPdz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.9
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010009.outbound.protection.outlook.com [52.101.46.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70635606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70635606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bbrbPdz5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTIa1kMiFgbIXkTDyoaTjKYz1TkHSUMAmDMrMxZd3i/KfYMfKd03BFR8qQEZ9BFvD48Dltc3T6q8zOZztnSdW/OPshiYkTEQBeYT2965rGutV1Fnhr7R8Gotq5/6ZhOPau43L82EpAgZNGDmy6/qhx2Oly+/3Y475fKGoJ3f6xFv/kEj+Ve7eLOnrBet9+00Dn9jyGPkIdvRKpc6m/H0o6qjjlvk8fCKaY72zRdw72htt0nV3KpEk/DZvUiWmwjVRcfGV+dYu8CtcHZcJhqw2ldHx3WWAK/Fr/xkoJM/jr3fwHTepIQwRwsAuPQNwgH2F0BjdvCtoWso6yfs2O2peA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PzJue5YBlvqTGT/4dlviAjjpXmhyQtsYvMEAYf+Leic=;
 b=ap5KuQcSnjp1qiNWhQRtXD2d7GwoqnYBbpByOsGGxVSCy801PuayPEZJfB+L6X3GeabyR317TCm21clNdcgSbswmk0umrw6jZ/dzgJZBkdMjKX3KwiJz3JYGZSE1NEw1No8GvIJ2ormS1SQNFaUVklimEhOg/D6V+8dugpizmLGFxcvaND2RP+7c5NAIsVbRNRQ62FTddPq9NP2dAqUOr89O1GnnN6DTrBM1DZ6bes3/UYUnMww2bTSFXf9Nci6Zp4lEAQyE0mtsJOzN5y4r5MNMqW9lHlmqwsKGBODqUpRTmEL30NFaY65i9osJbU3KLdckXe5MHQMjneaUl5etVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PzJue5YBlvqTGT/4dlviAjjpXmhyQtsYvMEAYf+Leic=;
 b=bbrbPdz51FN/PeVhmPxYtw0o0+LCUuLritCVlQThdQzgo1f4uGw7P5ol+DKYsHA8D/MHSEZAmMaiXZqxpwwXMy6j7KbSO1XMGeun8p5a6DIlqCxYMeVoYFQMYILQdi9bcVAudhUCdSz2VFcQ6ztESd6+SKz0j0DcCN3pnvw17g4=
Received: from PH8P221CA0048.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::29)
 by PH7PR12MB5830.namprd12.prod.outlook.com (2603:10b6:510:1d5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:06:51 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:510:346:cafe::22) by PH8P221CA0048.outlook.office365.com
 (2603:10b6:510:346::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:51 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:48 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 09/12] platform/x86/amd/hsmp: Add per-CPU sysfs attributes for ACPI and platform
Date: Wed, 23 Dec 2026 17:05:56 +0000
Message-ID: <f2ef5001e3f35f9582b9194a53d35f14e7e79512.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|PH7PR12MB5830:EE_
X-MS-Office365-Filtering-Correlation-Id: 556ee917-bc93-4c73-19fe-08df6117233a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003|261102130727099003|261028144727099003|261009223027099003|6133799003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	pNCzWoEPRPziCvjADiLq0ipswy4qLpG7uLqS0JlGon1CinbjdnfwI1yWGbA7TDuOOj61ZrCtmJibjbhtHarPt4I8Al3KJsSn3NJF8dJdSHx0XCJ9mde/YABDVRUpx75Z6qxq297MQ7gkRD83asmdY9pH4C0wrBRZTAIrKHIoRjCRdjqMbW5t5otXQtf+OiOyiVdxe2Sukf4bvXAWLYTTKp2nl9aHgxACOxfb/J3k2tDNZDqHICLz1SGZZsPqLWC6hQH+C9THjruePNTr+2iEoASxBXQBChZQ/bPxsDi4Bj0C+MMetvdAQDyxzqf377Jjx/r0XR1wOrKxNrnk0X0yGFGO2nBGzHjxTnWIMiAcxlGkIFnuTe1u91b0/TcGG2Yibh42FOFy79f8n5JXXKfo5BFSrhbg4e4HcmzQB97UI6E7iJ8BqFiC+rM8ydT4vAs3Gdhb8cfwtKh/avGummO01cYCF3eBjLevvQHCr1BQAVcYF3ot0Q4zecjFjhrx6D9JBFA0QFbFH+iVczjRBBo2AgyENlHivyx4+y6HBnCi6i6PMY7489yXAv7AiBKmBFFVzMvd6cBWvyPvw2GEqWwQmpqdlJRg+PTf9JdeMrNu2g64l/mnIiTsyHcXYrPUZxGgI3ywxd47BFx3TjJnLgh5WNwW7JSa14O06LpogT3ZTaiV8U4/mXwi75fL6UU7SOWVS095DsIW9wELobtqL3Wd5A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003)(261102130727099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sgFTTJm/+CH407M1dZbj6/goRaJcol7A7DAAeo4zxjZHE0p73y3jZ9CfhvDwpP2jfGSJUihuM9KKxVyP5p6wwTXY57uMbY311aqFSp2ZN7nHKX0R+GYwvE7uP2RDA8tvESX0FlTcJIrxJi/9JkK3WuLeRAjt+2mPivI1Y31+joKYuSHr1B//XgG+ZwBfPYzldsZByvyOf3RiG8SDHbZkLjppVBoG5Ftwe1laEQyIANKrbAegroFIIOqGtPg52KrmOvx8LkEpgfpXWcS2oraG5GPIpDOKBp9ClGFgAn2djvBk4Lc+9L9JjDtwK68SdoU/9d9PgpwsIMrsNz1uQFKn01V++sQsogLowUTANBcf/n9bwEzF+yjY9ZYALQRt0YJ0VxATi1qTOTdC2nqZ0D3In0mVudo1+YAH9Mnp81L3u/C6Dn8y76ISzp9lh/muEzVL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:51.2059
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 556ee917-bc93-4c73-19fe-08df6117233a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5830

From: Suma Hegde <Suma.Hegde@amd.com>

Expose per-CPU HSMP controls from both the ACPI and platform drivers so
userspace does not depend on which driver probed:

  /sys/devices/system/cpu/cpuX/amd_hsmp/ccd_power
  /sys/devices/system/cpu/cpuX/amd_hsmp/freq_limit
  /sys/devices/system/cpu/cpuX/amd_hsmp/boost_limit
  /sys/devices/system/cpu/cpuX/amd_hsmp/floor_limit
  /sys/devices/system/cpu/cpuX/amd_hsmp/floor_limit_eff

They map to HSMP_READ_CCD_POWER, HSMP_GET_CCLK_CORE_LIMIT,
HSMP_GET_BOOST_LIMIT / HSMP_SET_BOOST_LIMIT and
HSMP_SET_GET_FLOOR_LIMIT.

Add them as an amd_hsmp attribute group on each CPU device. A CPU gets
the group when it comes online and its socket is probed, and loses it
when the socket goes away or the CPU goes offline, using CPU hotplug
callbacks. A file is shown only when the platform enables its HSMP
message in the direction the file uses, and the group is not created
when none of its files is supported. The handlers derive the socket and
APIC ID from the CPU device when a file is accessed, and fail with
-ERANGE if the APIC ID does not fit the field of the message.

Remove the groups before taking hsmp_sock_rwsem and create them after
the write lock is dropped. CPU offline holds cpu_hotplug_lock while it
waits for readers of these files, and those readers wait for
hsmp_sock_rwsem. Split hsmp_acpi_probe() into hsmp_acpi_bringup() so
the ACPI driver can create the groups once the lock is released.

Document the files in a new Documentation/ABI/testing file and in
amd_hsmp.rst, and add the ABI file to MAINTAINERS.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 6/8):
- Put the per-CPU files in an amd_hsmp group on each CPU device,
  /sys/devices/system/cpu/cpuX/amd_hsmp/, instead of a cpu/ kobject
  hierarchy under amd_hsmp. The groups are created and removed with CPU
  online/offline through CPU hotplug callbacks.
- Add ccd_power, freq_limit, floor_limit and floor_limit_eff next to
  boost_limit, which was the only file in v1. Show a file only when the
  platform enables its message in the direction the file uses, and do
  not create the group when none of its files is supported.
- Return -ERANGE when the APIC ID of the CPU does not fit the field of
  the HSMP message.
- Remove the groups before taking hsmp_sock_rwsem and create them after
  the write lock is dropped, to avoid a deadlock between
  cpu_hotplug_lock and hsmp_sock_rwsem. Split hsmp_acpi_probe() into
  hsmp_acpi_bringup() for this.
- Add Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp and a
  MAINTAINERS entry.

 .../testing/sysfs-devices-system-cpu-amd-hsmp |  42 ++
 Documentation/arch/x86/amd_hsmp.rst           |  26 +
 MAINTAINERS                                   |   1 +
 drivers/platform/x86/amd/hsmp/acpi.c          |  61 ++-
 drivers/platform/x86/amd/hsmp/hsmp.h          |   2 +
 drivers/platform/x86/amd/hsmp/plat.c          |  25 +
 drivers/platform/x86/amd/hsmp/sysfs.c         | 444 ++++++++++++++++++
 drivers/platform/x86/amd/hsmp/sysfs.h         |   5 +
 8 files changed, 590 insertions(+), 16 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp

diff --git a/Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp b/Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp
new file mode 100644
index 0000000000000..2d61c8331a273
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp
@@ -0,0 +1,42 @@
+What:		/sys/devices/system/cpu/cpu<X>/amd_hsmp/ccd_power
+Date:		November 2026
+KernelVersion:	7.4
+Contact:	platform-driver-x86@vger.kernel.org
+Description:	The per-CPU files are in an amd_hsmp group on each online CPU, and
+		exist while that CPU's socket is probed. The driver takes the
+		HSMP socket of a CPU to be its logical package ID. A read or
+		write fails with -ERANGE when the APIC ID of the CPU does not
+		fit the field of the HSMP message.
+
+		(RO) Average CCD power in milliwatts (HSMP_READ_CCD_POWER). The
+		CPU's APIC id selects the CCD.
+
+What:		/sys/devices/system/cpu/cpu<X>/amd_hsmp/freq_limit
+Date:		November 2026
+KernelVersion:	7.4
+Contact:	platform-driver-x86@vger.kernel.org
+Description:	(RO) Per-core CCLK frequency limit in MHz
+		(HSMP_GET_CCLK_CORE_LIMIT).
+
+What:		/sys/devices/system/cpu/cpu<X>/amd_hsmp/boost_limit
+Date:		November 2026
+KernelVersion:	7.4
+Contact:	platform-driver-x86@vger.kernel.org
+Description:	(RW) Per-CPU boost limit in MHz (HSMP_GET_BOOST_LIMIT and
+		HSMP_SET_BOOST_LIMIT). A write is a 16-bit value. Firmware
+		clamps it to the platform range.
+
+What:		/sys/devices/system/cpu/cpu<X>/amd_hsmp/floor_limit
+Date:		November 2026
+KernelVersion:	7.4
+Contact:	platform-driver-x86@vger.kernel.org
+Description:	(RW) Per-CPU floor frequency in MHz (HSMP_SET_GET_FLOOR_LIMIT).
+		A write is a 16-bit value. Firmware clamps it to the platform
+		range.
+
+What:		/sys/devices/system/cpu/cpu<X>/amd_hsmp/floor_limit_eff
+Date:		November 2026
+KernelVersion:	7.4
+Contact:	platform-driver-x86@vger.kernel.org
+Description:	(RO) Effective per-CPU floor frequency in MHz
+		(HSMP_SET_GET_FLOOR_LIMIT).
diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
index 3a3a5094c2fb9..6e0187be1b8a1 100644
--- a/Documentation/arch/x86/amd_hsmp.rst
+++ b/Documentation/arch/x86/amd_hsmp.rst
@@ -121,6 +121,32 @@ smu_fw_version and protocol_version.
 * pwr_current_active_freq_limit_source: Source of current active frequency
   limit.
 
+3. Per-CPU sysfs files
+
+Per-CPU attributes are available in an ``amd_hsmp`` group on each CPU device,
+/sys/devices/system/cpu/cpuX/amd_hsmp/, for both the ACPI and platform
+drivers. The group is added when the CPU's socket is probed and removed when
+the socket goes away or the CPU goes offline. Each file is created only when
+the platform enables its HSMP message, in the direction it uses, and the
+group is not created when none of its files is supported.
+
+The driver takes the HSMP socket of a CPU to be its logical package ID. A
+read or write fails with ``-ERANGE`` when the APIC ID of the CPU does not
+fit the field of the HSMP message.
+
+* ccd_power: Read-only average CCD power in milliwatts
+  (HSMP_READ_CCD_POWER). The CPU's APIC id selects the CCD.
+* freq_limit: Read-only per-core CCLK frequency limit in MHz
+  (HSMP_GET_CCLK_CORE_LIMIT).
+* boost_limit: Read/write per-CPU boost limit in MHz
+  (HSMP_GET_BOOST_LIMIT / HSMP_SET_BOOST_LIMIT). A write is a 16-bit MHz
+  value. Firmware clamps it to the platform range.
+* floor_limit: Read/write per-CPU floor frequency in MHz
+  (HSMP_SET_GET_FLOOR_LIMIT). A write is a 16-bit MHz value. Firmware
+  clamps it to the platform range.
+* floor_limit_eff: Read-only effective per-CPU floor frequency in MHz
+  (HSMP_SET_GET_FLOOR_LIMIT).
+
 ACPI device object format
 =========================
 The ACPI object format expected from the amd_hsmp driver
diff --git a/MAINTAINERS b/MAINTAINERS
index 0a8ede358e1f9..2eefd4980a0ea 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1194,6 +1194,7 @@ R:	Carlos Bilbao <carlos.bilbao@kernel.org>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp
+F:	Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp
 F:	Documentation/arch/x86/amd_hsmp.rst
 F:	arch/x86/include/asm/amd/hsmp.h
 F:	arch/x86/include/uapi/asm/amd_hsmp.h
diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
index 119f2d51d1edb..b2396b12bf007 100644
--- a/drivers/platform/x86/amd/hsmp/acpi.c
+++ b/drivers/platform/x86/amd/hsmp/acpi.c
@@ -334,7 +334,7 @@ static umode_t hsmp_is_sock_dev_attr_visible(struct kobject *kobj,
  * Bring up one ACPI HSMP socket: parse its ACPI table, run the mailbox
  * handshake and register its sysfs/hwmon interfaces.
  *
- * Called with hsmp_sock_rwsem held for write by hsmp_acpi_probe(), so the
+ * Called with hsmp_sock_rwsem held for write by hsmp_acpi_bringup(), so the
  * per-socket bring-up cannot race a concurrent probe or remove.
  */
 static int init_acpi(struct device *dev)
@@ -550,7 +550,7 @@ static void hsmp_acpi_sock_release(struct kref *kref)
  * hsmp_acpi_probe_failure_cleanup() - Undo a failed ACPI socket probe.
  * @dev: ACPI companion device whose probe failed.
  *
- * This device already took a reference on entry to hsmp_acpi_probe(), so clear
+ * This device already took a reference in hsmp_acpi_bringup(), so clear
  * its sock->dev and drop that reference; the shared state is released if it was
  * the last one.
  *
@@ -562,7 +562,7 @@ static void hsmp_acpi_sock_release(struct kref *kref)
  *
  * sock is NULL if probe failed before hsmp_parse_acpi_table() set the drvdata.
  *
- * Called from hsmp_acpi_probe(), which already holds hsmp_sock_rwsem for write.
+ * Called from hsmp_acpi_bringup(), which runs with hsmp_sock_rwsem held for write.
  */
 static void hsmp_acpi_probe_failure_cleanup(struct device *dev)
 {
@@ -576,27 +576,19 @@ static void hsmp_acpi_probe_failure_cleanup(struct device *dev)
 		/* Remove per-socket symlink from amd_hsmp/socket/ */
 		if (hsmp_sock_dev)
 			sysfs_remove_link(&hsmp_sock_dev->kobj, sock->name);
+
+		dev_set_drvdata(dev, NULL);
 	}
 
 	kref_put(&hsmp_acpi_sock_kref, hsmp_acpi_sock_release);
 }
 
-static int hsmp_acpi_probe(struct platform_device *pdev)
+/* Called from hsmp_acpi_probe() with hsmp_sock_rwsem held for write. */
+static int hsmp_acpi_bringup(struct platform_device *pdev)
 {
 	int ret;
 
-	hsmp_pdev = get_hsmp_pdev();
-	if (!hsmp_pdev)
-		return -ENOMEM;
-
-	/*
-	 * Multiple ACPI socket devices probe in parallel, but the one-time
-	 * socket-array allocation and /dev/hsmp registration below must run
-	 * exactly once. Hold the socket rwsem for write across the whole
-	 * bring-up so it cannot race a concurrent probe or remove, and so the
-	 * probe-failure teardown drains the data plane.
-	 */
-	guard(rwsem_write)(&hsmp_sock_rwsem);
+	lockdep_assert_held_write(&hsmp_sock_rwsem);
 
 	if (!hsmp_pdev->sock) {
 		hsmp_pdev->num_sockets = topology_max_packages();
@@ -654,10 +646,47 @@ static int hsmp_acpi_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static int hsmp_acpi_probe(struct platform_device *pdev)
+{
+	int ret;
+
+	hsmp_pdev = get_hsmp_pdev();
+	if (!hsmp_pdev)
+		return -ENOMEM;
+
+	/*
+	 * Multiple ACPI socket devices probe in parallel, but the one-time
+	 * socket-array allocation and /dev/hsmp registration below must run
+	 * exactly once. Hold the socket rwsem for write across the whole
+	 * bring-up so it cannot race a concurrent probe or remove, and so the
+	 * probe-failure teardown drains the data plane.
+	 */
+	scoped_guard(rwsem_write, &hsmp_sock_rwsem)
+		ret = hsmp_acpi_bringup(pdev);
+	if (ret)
+		return ret;
+
+	/*
+	 * Created after the write lock is dropped. This takes cpu_hotplug_lock,
+	 * and CPU offline holds that lock while it waits for readers of these
+	 * files, which in turn wait for hsmp_sock_rwsem.
+	 */
+	hsmp_create_per_cpu_groups(&pdev->dev, dev_get_drvdata(&pdev->dev));
+
+	return 0;
+}
+
 static void hsmp_acpi_remove(struct platform_device *pdev)
 {
 	struct hsmp_socket *sock = dev_get_drvdata(&pdev->dev);
 
+	/*
+	 * Drain the per-CPU files before taking the write lock: their callbacks
+	 * hold a kernfs active reference while waiting for hsmp_sock_rwsem for
+	 * read, so removing them under the write lock would deadlock.
+	 */
+	hsmp_remove_per_cpu_groups(sock);
+
 	/*
 	 * Serialize the kref_put() and any release it triggers against a
 	 * concurrent probe, and drain the data plane for the whole
diff --git a/drivers/platform/x86/amd/hsmp/hsmp.h b/drivers/platform/x86/amd/hsmp/hsmp.h
index 1d2f528e33e6a..21592b34efaa3 100644
--- a/drivers/platform/x86/amd/hsmp/hsmp.h
+++ b/drivers/platform/x86/amd/hsmp/hsmp.h
@@ -81,6 +81,8 @@ struct hsmp_socket {
 	struct mutex metric_read_lock;
 	char name[HSMP_ATTR_GRP_NAME_SIZE];
 	struct device *dev;
+	/* Set while this socket's CPUs carry the amd_hsmp sysfs group. */
+	bool cpu_groups;
 	u16 sock_ind;
 	u32 proto_ver;
 	DECLARE_BITMAP(enabled_read_msg_ids, HSMP_MAX_MSGS);
diff --git a/drivers/platform/x86/amd/hsmp/plat.c b/drivers/platform/x86/amd/hsmp/plat.c
index c2b4d31cd91ec..ba9cf782a9c53 100644
--- a/drivers/platform/x86/amd/hsmp/plat.c
+++ b/drivers/platform/x86/amd/hsmp/plat.c
@@ -18,6 +18,7 @@
 #include <linux/device.h>
 #include <linux/dev_printk.h>
 #include <linux/kconfig.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
@@ -315,6 +316,27 @@ static int init_platform_device(struct device *dev)
 	return 0;
 }
 
+static void hsmp_destroy_cpu_sysfs(void)
+{
+	int i;
+
+	lockdep_assert_not_held(&hsmp_sock_rwsem);
+
+	if (!hsmp_pdev || !hsmp_pdev->sock)
+		return;
+
+	for (i = 0; i < hsmp_pdev->num_sockets; i++)
+		hsmp_remove_per_cpu_groups(&hsmp_pdev->sock[i]);
+}
+
+static void hsmp_create_cpu_sysfs(struct device *dev)
+{
+	int i;
+
+	for (i = 0; i < hsmp_pdev->num_sockets; i++)
+		hsmp_create_per_cpu_groups(dev, &hsmp_pdev->sock[i]);
+}
+
 static void hsmp_destroy_socket_sysfs(void)
 {
 	char name[16];
@@ -392,6 +414,7 @@ static int hsmp_create_socket_sysfs(struct device *dev)
 static void hsmp_pltdrv_release(void *data)
 {
 	/* Sysfs callbacks wait for hsmp_sock_rwsem; drain them before taking it. */
+	hsmp_destroy_cpu_sysfs();
 	hsmp_destroy_socket_sysfs();
 
 	guard(rwsem_write)(&hsmp_sock_rwsem);
@@ -434,6 +457,8 @@ static int hsmp_pltdrv_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	hsmp_create_cpu_sysfs(&pdev->dev);
+
 	ret = hsmp_misc_register(&pdev->dev);
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to register misc device\n");
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
index 9237a05945548..1f3ad159f6ad3 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.c
+++ b/drivers/platform/x86/amd/hsmp/sysfs.c
@@ -7,14 +7,23 @@
  * Common sysfs helpers shared by ACPI and platform HSMP drivers.
  */
 
+#include <asm/apicdef.h>
+
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
 #include <linux/device.h>
 #include <linux/export.h>
+#include <linux/kstrtox.h>
 #include <linux/limits.h>
+#include <linux/lockdep.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
+#include <linux/smp.h>
 #include <linux/sysfs.h>
+#include <linux/topology.h>
 
 #include "hsmp.h"
 #include "sysfs.h"
@@ -260,6 +269,441 @@ umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hat
 }
 EXPORT_SYMBOL_NS_GPL(hsmp_sysfs_attr_mode, "AMD_HSMP");
 
+/*
+ * Per-CPU attributes live in an amd_hsmp group on each online CPU device:
+ * /sys/devices/system/cpu/cpuN/amd_hsmp/. Handlers derive the socket and APIC
+ * ID from the CPU device at access time.
+ */
+
+/* Widest APIC ID each per-CPU message can carry. */
+#define HSMP_APIC_MAX_FLOOR	GENMASK(11, 0)	/* HSMP_SET_GET_FLOOR_LIMIT */
+#define HSMP_APIC_MAX_16BIT	GENMASK(15, 0)	/* HSMP_READ_CCD_POWER, HSMP_SET_BOOST_LIMIT */
+#define HSMP_APIC_MAX_32BIT	U32_MAX
+
+/* HSMP_SET_GET_FLOOR_LIMIT args[0]: op[31:30] + apic id[27:16] + MHz[15:0]. */
+static u32 hsmp_floor_arg(u32 op, u32 apic_id, u32 mhz)
+{
+	return (op << 30) | (apic_id << 16) | (mhz & 0xFFFF);
+}
+
+/*
+ * Map a CPU device to its HSMP socket and APIC ID; dev->id is the CPU number.
+ * Fails when the APIC ID does not fit the message field (@apic_max).
+ *
+ * The HSMP socket index is taken to be the logical package ID. The ACPI
+ * driver reads its index from the _UID of the AMDI0097 device, and the
+ * firmware interface gives the driver nothing to cross-check the two.
+ */
+static int hsmp_cpu_dev_info(struct device *dev, u32 apic_max, u16 *sock_ind,
+			     u32 *apic_id)
+{
+	struct hsmp_plat_device *pdev = get_hsmp_pdev();
+	int cpu = dev->id, pkg;
+
+	if (!pdev || !pdev->sock || cpu < 0 || cpu >= nr_cpu_ids)
+		return -ENODEV;
+
+	pkg = topology_logical_package_id(cpu);
+	if (pkg < 0 || pkg >= pdev->num_sockets)
+		return -ENODEV;
+
+	*apic_id = per_cpu(x86_cpu_to_apicid, cpu);
+	if (*apic_id == BAD_APICID)
+		return -ENODEV;
+	if (*apic_id > apic_max)
+		return -ERANGE;
+
+	*sock_ind = pkg;
+	return 0;
+}
+
+static ssize_t ccd_power_show(struct device *dev, struct device_attribute *attr,
+			      char *buf)
+{
+	struct hsmp_message msg = {};
+	u16 sock_ind;
+	u32 apic_id;
+	int ret;
+
+	ret = hsmp_cpu_dev_info(dev, HSMP_APIC_MAX_16BIT, &sock_ind, &apic_id);
+	if (ret)
+		return ret;
+
+	msg.msg_id = HSMP_READ_CCD_POWER;
+	msg.sock_ind = sock_ind;
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = apic_id;
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", msg.args[0]);
+}
+static DEVICE_ATTR_RO(ccd_power);
+
+static ssize_t freq_limit_show(struct device *dev, struct device_attribute *attr,
+			       char *buf)
+{
+	struct hsmp_message msg = {};
+	u16 sock_ind;
+	u32 apic_id;
+	int ret;
+
+	ret = hsmp_cpu_dev_info(dev, HSMP_APIC_MAX_32BIT, &sock_ind, &apic_id);
+	if (ret)
+		return ret;
+
+	msg.msg_id = HSMP_GET_CCLK_CORE_LIMIT;
+	msg.sock_ind = sock_ind;
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = apic_id;
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", msg.args[0]);
+}
+static DEVICE_ATTR_RO(freq_limit);
+
+static ssize_t floor_limit_show(struct device *dev, struct device_attribute *attr,
+				char *buf)
+{
+	struct hsmp_message msg = {};
+	u16 sock_ind;
+	u32 apic_id;
+	int ret;
+
+	ret = hsmp_cpu_dev_info(dev, HSMP_APIC_MAX_FLOOR, &sock_ind, &apic_id);
+	if (ret)
+		return ret;
+
+	msg.msg_id = HSMP_SET_GET_FLOOR_LIMIT;
+	msg.sock_ind = sock_ind;
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = hsmp_floor_arg(2, apic_id, 0);
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", msg.args[0] & 0xFFFF);
+}
+
+static ssize_t floor_limit_store(struct device *dev, struct device_attribute *attr,
+				 const char *buf, size_t count)
+{
+	struct hsmp_message msg = {};
+	u16 sock_ind;
+	u32 apic_id;
+	u16 val;
+	int ret;
+
+	ret = hsmp_cpu_dev_info(dev, HSMP_APIC_MAX_FLOOR, &sock_ind, &apic_id);
+	if (ret)
+		return ret;
+
+	ret = kstrtou16(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	msg.msg_id = HSMP_SET_GET_FLOOR_LIMIT;
+	msg.sock_ind = sock_ind;
+	msg.num_args = 1;
+	msg.response_sz = 0;
+	msg.args[0] = hsmp_floor_arg(0, apic_id, val);
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_RW(floor_limit);
+
+static ssize_t floor_limit_eff_show(struct device *dev,
+				    struct device_attribute *attr, char *buf)
+{
+	struct hsmp_message msg = {};
+	u16 sock_ind;
+	u32 apic_id;
+	int ret;
+
+	ret = hsmp_cpu_dev_info(dev, HSMP_APIC_MAX_FLOOR, &sock_ind, &apic_id);
+	if (ret)
+		return ret;
+
+	msg.msg_id = HSMP_SET_GET_FLOOR_LIMIT;
+	msg.sock_ind = sock_ind;
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = hsmp_floor_arg(3, apic_id, 0);
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", msg.args[0] & 0xFFFF);
+}
+static DEVICE_ATTR_RO(floor_limit_eff);
+
+static ssize_t boost_limit_show(struct device *dev, struct device_attribute *attr,
+				char *buf)
+{
+	struct hsmp_message msg = {};
+	u16 sock_ind;
+	u32 apic_id;
+	int ret;
+
+	ret = hsmp_cpu_dev_info(dev, HSMP_APIC_MAX_32BIT, &sock_ind, &apic_id);
+	if (ret)
+		return ret;
+
+	msg.msg_id = HSMP_GET_BOOST_LIMIT;
+	msg.sock_ind = sock_ind;
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = apic_id;
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", msg.args[0]);
+}
+
+static ssize_t boost_limit_store(struct device *dev, struct device_attribute *attr,
+				 const char *buf, size_t count)
+{
+	struct hsmp_message msg = {};
+	u16 sock_ind;
+	u32 apic_id;
+	u16 val;
+	int ret;
+
+	ret = hsmp_cpu_dev_info(dev, HSMP_APIC_MAX_16BIT, &sock_ind, &apic_id);
+	if (ret)
+		return ret;
+
+	ret = kstrtou16(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	msg.msg_id = HSMP_SET_BOOST_LIMIT;
+	msg.sock_ind = sock_ind;
+	msg.num_args = 1;
+	msg.response_sz = 0;
+	msg.args[0] = (apic_id << 16) | val;
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_RW(boost_limit);
+
+/* Hide an attribute whose backing message is not enabled on this socket. */
+static umode_t hsmp_cpu_attr_mode(struct hsmp_socket *sock, struct attribute *attr)
+{
+	bool rd, wr;
+
+	if (attr == &dev_attr_ccd_power.attr)
+		return is_read_msg_enabled(sock, HSMP_READ_CCD_POWER) ? attr->mode : 0;
+
+	if (attr == &dev_attr_freq_limit.attr)
+		return is_read_msg_enabled(sock, HSMP_GET_CCLK_CORE_LIMIT) ? attr->mode : 0;
+
+	if (attr == &dev_attr_floor_limit_eff.attr)
+		return is_read_msg_enabled(sock, HSMP_SET_GET_FLOOR_LIMIT) ? attr->mode : 0;
+
+	if (attr == &dev_attr_boost_limit.attr) {
+		rd = is_read_msg_enabled(sock, HSMP_GET_BOOST_LIMIT);
+		wr = is_write_msg_enabled(sock, HSMP_SET_BOOST_LIMIT);
+		return attr->mode & ((rd ? 0444 : 0) | (wr ? 0200 : 0));
+	}
+
+	if (attr == &dev_attr_floor_limit.attr) {
+		rd = is_read_msg_enabled(sock, HSMP_SET_GET_FLOOR_LIMIT);
+		wr = is_write_msg_enabled(sock, HSMP_SET_GET_FLOOR_LIMIT);
+		return attr->mode & ((rd ? 0444 : 0) | (wr ? 0200 : 0));
+	}
+
+	return 0;
+}
+
+static umode_t hsmp_cpu_attr_visible(struct kobject *kobj, struct attribute *attr,
+				     int idx)
+{
+	struct hsmp_plat_device *pdev = get_hsmp_pdev();
+	u16 sock_ind;
+	u32 apic_id;
+
+	if (hsmp_cpu_dev_info(kobj_to_dev(kobj), HSMP_APIC_MAX_32BIT, &sock_ind, &apic_id))
+		return 0;
+
+	return hsmp_cpu_attr_mode(&pdev->sock[sock_ind], attr);
+}
+
+static struct attribute *hsmp_cpu_attrs[] = {
+	&dev_attr_ccd_power.attr,
+	&dev_attr_freq_limit.attr,
+	&dev_attr_boost_limit.attr,
+	&dev_attr_floor_limit.attr,
+	&dev_attr_floor_limit_eff.attr,
+	NULL,
+};
+
+static const struct attribute_group hsmp_cpu_attr_grp = {
+	.name = "amd_hsmp",
+	.attrs = hsmp_cpu_attrs,
+	.is_visible = hsmp_cpu_attr_visible,
+};
+
+static bool hsmp_cpu_any_attr_visible(struct hsmp_socket *sock)
+{
+	struct attribute **attr;
+
+	for (attr = hsmp_cpu_attrs; *attr; attr++) {
+		if (hsmp_cpu_attr_mode(sock, *attr))
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * One CPU hotplug state serves every socket. hsmp_cpu_refs counts sockets that
+ * have per-CPU groups; the state exists only while that count is non-zero.
+ */
+static DEFINE_MUTEX(hsmp_cpu_lock);
+static unsigned int hsmp_cpu_refs;
+static enum cpuhp_state hsmp_cpuhp_state;
+
+static struct hsmp_socket *hsmp_sock_for_cpu(unsigned int cpu)
+{
+	struct hsmp_plat_device *pdev = get_hsmp_pdev();
+	int pkg = topology_logical_package_id(cpu);
+
+	if (!pdev || !pdev->sock || pkg < 0 || pkg >= pdev->num_sockets)
+		return NULL;
+
+	return &pdev->sock[pkg];
+}
+
+/* Failing to add the group must not fail the CPU coming online. */
+static int hsmp_cpu_online(unsigned int cpu)
+{
+	struct hsmp_socket *sock = hsmp_sock_for_cpu(cpu);
+	struct device *cpu_dev = get_cpu_device(cpu);
+
+	if (sock && cpu_dev && READ_ONCE(sock->cpu_groups) &&
+	    sysfs_create_group(&cpu_dev->kobj, &hsmp_cpu_attr_grp))
+		dev_warn(cpu_dev, "Failed to create the amd_hsmp group\n");
+
+	return 0;
+}
+
+static int hsmp_cpu_offline(unsigned int cpu)
+{
+	struct device *cpu_dev = get_cpu_device(cpu);
+
+	if (cpu_dev)
+		sysfs_remove_group(&cpu_dev->kobj, &hsmp_cpu_attr_grp);
+
+	return 0;
+}
+
+/**
+ * hsmp_create_per_cpu_groups() - Add amd_hsmp group on this socket's CPUs
+ * @dev: Device used for warnings (may be the ACPI/plat device)
+ * @sock: Fully probed socket
+ *
+ * Adds /sys/devices/system/cpu/cpuN/amd_hsmp/ for online CPUs of @sock and
+ * registers a hotplug state so later onlines get the group too.
+ */
+void hsmp_create_per_cpu_groups(struct device *dev, struct hsmp_socket *sock)
+{
+	unsigned int cpu;
+	int ret;
+
+	if (!sock || !hsmp_cpu_any_attr_visible(sock))
+		return;
+
+	mutex_lock(&hsmp_cpu_lock);
+	if (!hsmp_cpu_refs) {
+		ret = cpuhp_setup_state_nocalls(CPUHP_AP_ONLINE_DYN,
+						"platform/x86/amd/hsmp:online",
+						hsmp_cpu_online, hsmp_cpu_offline);
+		if (ret < 0) {
+			mutex_unlock(&hsmp_cpu_lock);
+			dev_warn(dev, "Failed to register CPU hotplug callbacks\n");
+			return;
+		}
+		hsmp_cpuhp_state = ret;
+	}
+	hsmp_cpu_refs++;
+	mutex_unlock(&hsmp_cpu_lock);
+
+	/* Hotplug callbacks run under the write side; this is exclusive with them. */
+	cpus_read_lock();
+	WRITE_ONCE(sock->cpu_groups, true);
+	for_each_online_cpu(cpu) {
+		struct device *cpu_dev = get_cpu_device(cpu);
+
+		if (!cpu_dev || topology_logical_package_id(cpu) != sock->sock_ind)
+			continue;
+
+		if (sysfs_create_group(&cpu_dev->kobj, &hsmp_cpu_attr_grp))
+			dev_warn(dev, "Failed to create the amd_hsmp group for cpu%u\n",
+				 cpu);
+	}
+	cpus_read_unlock();
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_create_per_cpu_groups, "AMD_HSMP");
+
+/**
+ * hsmp_remove_per_cpu_groups() - Remove amd_hsmp group from this socket's CPUs
+ * @sock: Socket previously passed to hsmp_create_per_cpu_groups()
+ *
+ * Must not be called while holding hsmp_sock_rwsem.
+ */
+void hsmp_remove_per_cpu_groups(struct hsmp_socket *sock)
+{
+	unsigned int cpu;
+	bool was_enabled;
+
+	/* Removal waits for running callbacks, which take the rwsem for read. */
+	lockdep_assert_not_held(&hsmp_sock_rwsem);
+
+	if (!sock)
+		return;
+
+	cpus_read_lock();
+	was_enabled = sock->cpu_groups;
+	WRITE_ONCE(sock->cpu_groups, false);
+	for_each_online_cpu(cpu) {
+		struct device *cpu_dev = get_cpu_device(cpu);
+
+		if (cpu_dev && topology_logical_package_id(cpu) == sock->sock_ind)
+			sysfs_remove_group(&cpu_dev->kobj, &hsmp_cpu_attr_grp);
+	}
+	cpus_read_unlock();
+
+	if (!was_enabled)
+		return;
+
+	mutex_lock(&hsmp_cpu_lock);
+	if (!--hsmp_cpu_refs)
+		cpuhp_remove_state_nocalls(hsmp_cpuhp_state);
+	mutex_unlock(&hsmp_cpu_lock);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_remove_per_cpu_groups, "AMD_HSMP");
+
 static void hsmp_sysfs_dir_release(struct device *dev)
 {
 	kfree(dev);
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.h b/drivers/platform/x86/amd/hsmp/sysfs.h
index c7b727e7d9106..27cbe98cc8d66 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.h
+++ b/drivers/platform/x86/amd/hsmp/sysfs.h
@@ -14,6 +14,8 @@
 #include <linux/device.h>
 #include <linux/types.h>
 
+struct hsmp_socket;
+
 struct hsmp_sys_attr {
 	struct device_attribute dattr;
 	u16 sock_ind;
@@ -60,4 +62,7 @@ struct device *hsmp_sysfs_dir_create(struct device *parent, const char *name,
 				     const struct attribute_group **groups);
 void hsmp_sysfs_dir_destroy(struct device *dev);
 
+void hsmp_create_per_cpu_groups(struct device *dev, struct hsmp_socket *sock);
+void hsmp_remove_per_cpu_groups(struct hsmp_socket *sock);
+
 #endif /* HSMP_SYSFS_H */
-- 
2.34.1

