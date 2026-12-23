Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045602;
	b=U6kkbk4eV4hOOcnZkiQt+ALpNN7NH5X3N1DYzyoIV4eI/XC7ECiCBUQk+wlLnaMgF7vg
	 54LUqQcyFjrJLaws5MoQik+v+v0pl0y+Ts9CE9h7C3SdqBj2ji5ndLGg6Y5ERy6b813gL
	 SUd9DD8NtFbAT2XCIzMDDFx/Q0PgHQsNagh9T/3bLgRYXVc3q0DIe5ertFswxElUGAR+7
	 NFA8M4/cd+UuWVFYf2NN0oJf7WpHNUi00huj1TkCYgdSrg7NZM3NWGIV+HQjCEWAc2i5y
	 6l0uO1FVTSIoLUIKnRpwbdmSLSs7Y5UP7uX3X6QGnR5yXDusrRPABYbfjwpHT3st1gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045602;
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
	bh=9AjR0L4b2fuTsEC6zFJq1pvqJdJH/2tl7womKm6pg9s=;
	b=VV2xzHn1txW8PXDfAnP9A4Nym0n9H6B7djJWlrgeIKwE6WWwFnvsbJr7nclw0mAob5BP
	 Oim6DP/lbILsLE95DjGjwivGsYJNzvJWu0/1ThcTbD1UUPvqqxUeGkdZTuLvTXfEwh6rw
	 PL3ZiF30+VQndY71YUj3GeT02uw+s9SbeXFIFuSFcN8Re0eYLoultxEr+2nxq8QJqJE5o
	 l8RMfT+hLnw69eL3sHWzcbeDs1DT21hqPx3XLjjf5Wtfw5VBtpFB5g+T8gwDcQN8y94Nt
	 RC5yOUe2ffcnBpMc7LGcRbl+mrmaOx9t4XJ+tZTRgZFjV/W/omK3nij/5CvTh6h+FrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zB1ktBzh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.5
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012005.outbound.protection.outlook.com [52.101.48.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE35606A337
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE35606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zB1ktBzh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X36QMlDhmxbJ500gjSE7X3726mLxwww04Qi9J91Kel9itTL4RCRBKukZtRVc+6Emw6VAo1S5uoc7NNdzj7Dk92yUoPw1fVJszNj35Lc9fQuYFM4kDOu/XDCGIaA4QO0g5wv/nXEA8RpAbmhAALPQaV1DtAVQ2oxIeFW78V0055XmqapwmD3WNuRn1KCLk1dAHjMTEOdhl5Nb3rDe3Z1xIPN7cA0ko3HjKkUJFzp+mGh307H+f/GRdEEfL0XrD+oq+/qjalL1WMX17NVVs4orNPviR8N7IOXvm6WuW3ALdNF0du/VTjnxPJWCvVi18wiX3SHWJKlGN7LVWh/JbB19Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9AjR0L4b2fuTsEC6zFJq1pvqJdJH/2tl7womKm6pg9s=;
 b=ZrqAm702PNWV7APXWJJMgqLpmgceHp248MRPyWX50UlxyM5PCn2fB9qeuf/CYc6DHpDHmvOShRJJNYYDhL24fEElExwzxx5yv6Pn3dgVjOsI6X5WLTPEyBH6xpfUBYbrHQX95yRTGlm/c7X4J9K7TkXOcSDXRVX8CCPEtUlOTMKlAh//jBV9hB99X80jpl2VFJygfDmQYgFQeFaGD6mg1cPDWcu5wlPcr5aaMj7x1QUwLooy+t1qeOJkIuQbLtEhq9YhzQmhdRlU0Wr3QQjJVuwdtne4amwtuCeNyR7zuDkUn2xSMZO7p3AITdEBZIzcYeOTupF+fD5/CqMJkOzppw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9AjR0L4b2fuTsEC6zFJq1pvqJdJH/2tl7womKm6pg9s=;
 b=zB1ktBzhga8L/a1d93aRIHqMHm4qQzTil+AhwGBolb1pYgHMvxtwAwcXcIcpmzlqA26Usy6GWWsC5Sxjath/o/TArjiQFPvdxgrlnag6UivvNXU1yUurVUKmXPk2CquEg6F55o0DD8Pj6l41ZB04yIwHMvyBAXb/Sf7OLswBzsc=
Received: from PH8PR20CA0012.namprd20.prod.outlook.com (2603:10b6:510:23c::10)
 by MW4PR12MB7483.namprd12.prod.outlook.com (2603:10b6:303:212::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:06:39 +0000
Received: from SJ1PEPF000026C5.namprd04.prod.outlook.com
 (2603:10b6:510:23c:cafe::ad) by PH8PR20CA0012.outlook.office365.com
 (2603:10b6:510:23c::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C5.mail.protection.outlook.com (10.167.244.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:39 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:37 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 04/12] platform/x86/amd/hsmp: Create socket sysfs directory in platform driver
Date: Wed, 23 Dec 2026 17:05:51 +0000
Message-ID: <b518e43dc91da0f2207d1288309bcc811448fba2.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C5:EE_|MW4PR12MB7483:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fcb35cf-bb10-4c21-738c-08df61171c4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|18002099003|10067099003|261022075727099003|261102130727099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261026121527099003|261009223027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	dVCvTzu8LrxA8HVIxCaWB0yWQFsIep0TqRKpBxDdWpwCbqseTLTOSRmznokJzdrf9pGTFsDb6YZl0I+E02MDtfFrz1AvIZJu6tvbTQAnwUpLAzvBU0ms4HSSh1QGDfVP11dhBhL5ntFTZoi+eEDWDsQ/i4rATTITNmhbpq1szFq6sCdWp5yQUSkG5h07lTil8zuvuRwlC/tnbEeWC5ff7mG0l9GO5EObZV76Kis9o+F6DcoaNjrzcjqgzgrivqyBaGcJuj0rn7BYjJXbPHNmTCWLwx3qia2PZO6yG6IPsCin5+l76SXcSGbdkp/Qf8hoknshrE9zpuu4UgIjElkLjIAQvx2jQ1Kll8JizZINJdW0LjdsEytTz/a6W+HY7m24udr8Rt5EzeJ46f73yLZYazfwvhXWYcEad55vXlWUKsx2ZgKwklngyOVw6ivJtmk6//qUwojpMjMPl5exSjHmG+WrixOC6kAlQGWgmefaCZDO/VgXKWom2SJqtIU+v26fqq3ptebpYDTh+wQuzwy/a7SqJscrIS97+273szR+hGTX4CVaP/WvgN5He+gY9Ld+2LsfY3XW3c0W2sGc3UehfWQSNhoeCSdbnDiK1tsC5/wq7MjXxK/MgRvKpmsAWV6PrVkKMnTz+Qp8P9fQmloRGhmgT73F32uEgnWHQ4K+itHSbPD8s0sqNePqRhU9/vApuuEGqH1iiwD6/hernBwhZQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261102130727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261026121527099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lStOEhZPpcfD7URSW+vVgiq3vf9dnUl80nxcjV7kbu6RMojnRJS8evM3qNkzi5r5xn2eCYqFnEFbQLAOFQ3DtfMjI7efEq4UCLuwxmxiwpDgXJlUWRRRGs8OTpQutfypLMYCQdKRLIwp0Oj+FuBFLGROubcTA1qid3qy8GH7mmEL3tK36+8D0Tz1uWSNCPk3k6yfEMdpI4d7dzyIDv/4RqPGySuo8yKIa0/0Vb4bQHEEc6TpE/tGpb/UGXwLZz31cV3+vRNVwo+avcZ9jVEagDlNXYbta6xrrcaRT0l2svVNb5odcNiDwd+iGzw8L65SOaPX0NqSYfuy5fr4aCQYBs4AVNzYKfkA0asPCYoMU2XFH9K6lft+jgAkjqzdZk5qPjWiWPYPh/ag8GGX88sQbO7bS/px69IM7J2jB2myDcCY7nPSasyyS89UI55jS5El
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:39.6019
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fcb35cf-bb10-4c21-738c-08df61171c4f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7483

From: Suma Hegde <Suma.Hegde@amd.com>

The platform driver exposes per-socket attributes directly under the
amd_hsmp device as socketN/. Attribute groups can only create one
subdirectory level under that device, so an intermediate socket/
directory cannot be expressed through dev_groups alone.

Create a socket/ device under the amd_hsmp platform device and attach
the per-socket attribute groups there, yielding
/sys/devices/platform/amd_hsmp/socket/socketN/ as the common layout
for both drivers.

Add hsmp_sysfs_dir_create()/hsmp_sysfs_dir_destroy() to hsmp_common for
this. Backing the directory with a struct device rather than a plain
kobject gives the show/store handlers a valid device, creates the
attribute groups before the uevent and removes them in
device_unregister(). Remove the directory before taking hsmp_sock_rwsem
in the release path, because device_unregister() waits for running
sysfs callbacks and those take the rwsem for read.

Keep the earlier amd_hsmp/socketN locations as compatibility symlinks
to the new directories so existing users keep working. Describe them,
with their removal date, in a new Documentation/ABI/obsolete file, add
it to MAINTAINERS and update amd_hsmp.rst.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 1/8):
- Back the socket/ directory with a struct device
  (hsmp_sysfs_dir_create()/hsmp_sysfs_dir_destroy() in sysfs.c) instead
  of a kobject, so the show/store handlers get a valid struct device, the
  attribute groups exist before the uevent and device_unregister()
  removes them.
- Destroy the directory before taking hsmp_sock_rwsem in the release
  path. Sysfs callbacks take the rwsem for read, so removing the files
  under the write lock would deadlock.
- Keep the old amd_hsmp/socketN locations as compatibility symlinks to
  the new directories, and add
  Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp with the
  removal date, a MAINTAINERS entry and an update to amd_hsmp.rst.

 .../obsolete/sysfs-devices-platform-amd-hsmp  | 18 +++++
 Documentation/arch/x86/amd_hsmp.rst           |  8 +-
 MAINTAINERS                                   |  1 +
 drivers/platform/x86/amd/hsmp/plat.c          | 75 ++++++++++++++++++-
 drivers/platform/x86/amd/hsmp/sysfs.c         | 49 ++++++++++++
 drivers/platform/x86/amd/hsmp/sysfs.h         |  4 +
 6 files changed, 153 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp

diff --git a/Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp b/Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp
new file mode 100644
index 0000000000000..dbdb4052f8408
--- /dev/null
+++ b/Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp
@@ -0,0 +1,18 @@
+What:		/sys/devices/platform/amd_hsmp/socket<N>/
+Date:		November 2026
+KernelVersion:	7.4
+Contact:	platform-driver-x86@vger.kernel.org
+Description:
+		The per-socket directories of the platform driver used to sit
+		directly under the platform device, for example:
+
+			/sys/devices/platform/amd_hsmp/socket0/metrics_bin
+
+		They now live under a common socket directory:
+
+			/sys/devices/platform/amd_hsmp/socket/socket0/metrics_bin
+
+		The old paths are kept as symlinks to the new directories so
+		existing users keep working. Use the new paths instead.
+
+		Removal date: November 2027. The symlinks will be removed then.
diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
index c483c68dcfadf..f446ba38e5561 100644
--- a/Documentation/arch/x86/amd_hsmp.rst
+++ b/Documentation/arch/x86/amd_hsmp.rst
@@ -72,7 +72,11 @@ most of the system management information from SMU in one go.
 
 The metrics table is made available as hexadecimal sysfs binary file
 under per socket sysfs directory created at
-/sys/devices/platform/amd_hsmp/socket%d/metrics_bin
+/sys/devices/platform/amd_hsmp/socket/socket%d/metrics_bin
+
+The platform driver also keeps the earlier ``amd_hsmp/socket%d`` locations as
+symlinks to these directories. They are deprecated and will be removed in
+November 2027, see Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp.
 
 Note: lseek() is not supported as entire metrics table is read.
 
@@ -90,6 +94,8 @@ The same is defined in the amd_hsmp.h header.
 
 Following sysfs files are available at /sys/devices/platform/AMDI0097:0X/.
 
+The platform driver creates socketN as a directory under amd_hsmp/socket/.
+
 * c0_residency_input: Percentage of cores in C0 state.
 * prochot_status: Reports 1 if the processor is at thermal threshold value,
   0 otherwise.
diff --git a/MAINTAINERS b/MAINTAINERS
index 5d08f3c2eb502..0a8ede358e1f9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1193,6 +1193,7 @@ M:	Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>
 R:	Carlos Bilbao <carlos.bilbao@kernel.org>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
+F:	Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp
 F:	Documentation/arch/x86/amd_hsmp.rst
 F:	arch/x86/include/asm/amd/hsmp.h
 F:	arch/x86/include/uapi/asm/amd_hsmp.h
diff --git a/drivers/platform/x86/amd/hsmp/plat.c b/drivers/platform/x86/amd/hsmp/plat.c
index ef42e5da2cd74..865aae2f666cb 100644
--- a/drivers/platform/x86/amd/hsmp/plat.c
+++ b/drivers/platform/x86/amd/hsmp/plat.c
@@ -26,6 +26,7 @@
 #include <asm/amd/node.h>
 
 #include "hsmp.h"
+#include "sysfs.h"
 
 #define DRIVER_NAME		"amd_hsmp"
 
@@ -42,6 +43,9 @@
 
 static struct hsmp_plat_device *hsmp_pdev;
 
+/* Parent for per-socket attribute groups: amd_hsmp/socket/socketN/ */
+static struct device *hsmp_sock_dev;
+
 static int amd_hsmp_pci_rdwr(struct hsmp_socket *sock, u32 offset,
 			     u32 *value, bool write)
 {
@@ -223,6 +227,69 @@ static int init_platform_device(struct device *dev)
 	return 0;
 }
 
+static void hsmp_destroy_socket_sysfs(void)
+{
+	char name[16];
+	unsigned int i;
+
+	/* Removal waits for running callbacks, which take the rwsem for read. */
+	lockdep_assert_not_held(&hsmp_sock_rwsem);
+
+	if (!hsmp_sock_dev)
+		return;
+
+	for (i = 0; i < hsmp_pdev->num_sockets; i++) {
+		snprintf(name, sizeof(name), "socket%u", i);
+		sysfs_remove_link(&hsmp_sock_dev->parent->kobj, name);
+	}
+
+	hsmp_sysfs_dir_destroy(hsmp_sock_dev);
+	hsmp_sock_dev = NULL;
+}
+
+/* Old amd_hsmp/socketN location; remove after the date in ABI/obsolete. */
+static int hsmp_create_compat_sock_links(struct device *dev)
+{
+	char name[16];
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < hsmp_pdev->num_sockets; i++) {
+		snprintf(name, sizeof(name), "socket%u", i);
+		ret = compat_only_sysfs_link_entry_to_kobj(&dev->kobj,
+							   &hsmp_sock_dev->kobj,
+							   name, name);
+		/* A socket whose group is hidden has no old path to keep. */
+		if (ret == -ENOENT)
+			continue;
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to create %s compatibility link\n", name);
+	}
+
+	return 0;
+}
+
+static int hsmp_create_socket_sysfs(struct device *dev)
+{
+	int ret;
+
+	hsmp_sock_dev = hsmp_sysfs_dir_create(dev, "socket", hsmp_groups);
+	if (IS_ERR(hsmp_sock_dev)) {
+		ret = PTR_ERR(hsmp_sock_dev);
+		hsmp_sock_dev = NULL;
+		dev_err(dev, "Failed to create socket sysfs directory\n");
+		return ret;
+	}
+
+	/* The old path is ABI until its removal date, so it must exist too. */
+	ret = hsmp_create_compat_sock_links(dev);
+	if (ret)
+		hsmp_destroy_socket_sysfs();
+
+	return ret;
+}
+
 /*
  * The socket array is devm-managed and freed by the driver core, but the
  * metric-table DRAM regions are mapped with plain ioremap() during probe and
@@ -236,6 +303,9 @@ static int init_platform_device(struct device *dev)
  */
 static void hsmp_pltdrv_release(void *data)
 {
+	/* Sysfs callbacks wait for hsmp_sock_rwsem; drain them before taking it. */
+	hsmp_destroy_socket_sysfs();
+
 	guard(rwsem_write)(&hsmp_sock_rwsem);
 	hsmp_unmap_metric_tbls(hsmp_pdev);
 	hsmp_destroy_metric_read_locks(hsmp_pdev);
@@ -272,6 +342,10 @@ static int hsmp_pltdrv_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	ret = hsmp_create_socket_sysfs(&pdev->dev);
+	if (ret)
+		return ret;
+
 	ret = hsmp_misc_register(&pdev->dev);
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to register misc device\n");
@@ -292,7 +366,6 @@ static struct platform_driver amd_hsmp_driver = {
 	.remove		= hsmp_pltdrv_remove,
 	.driver		= {
 		.name	= DRIVER_NAME,
-		.dev_groups = hsmp_groups,
 	},
 };
 
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
index ebe4412d39615..9237a05945548 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.c
+++ b/drivers/platform/x86/amd/hsmp/sysfs.c
@@ -13,6 +13,7 @@
 #include <linux/device.h>
 #include <linux/export.h>
 #include <linux/limits.h>
+#include <linux/slab.h>
 #include <linux/sysfs.h>
 
 #include "hsmp.h"
@@ -258,3 +259,51 @@ umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hat
 	return enabled;
 }
 EXPORT_SYMBOL_NS_GPL(hsmp_sysfs_attr_mode, "AMD_HSMP");
+
+static void hsmp_sysfs_dir_release(struct device *dev)
+{
+	kfree(dev);
+}
+
+/**
+ * hsmp_sysfs_dir_create() - Add a device-backed directory under @parent
+ * @parent: Parent device
+ * @name: Directory name
+ * @groups: Attribute groups created before the uevent, or NULL
+ *
+ * Return: the new device, or an ERR_PTR().
+ */
+struct device *hsmp_sysfs_dir_create(struct device *parent, const char *name,
+				     const struct attribute_group **groups)
+{
+	struct device *dev;
+	int ret;
+
+	dev = kzalloc_obj(*dev);
+	if (!dev)
+		return ERR_PTR(-ENOMEM);
+
+	device_initialize(dev);
+	dev->parent = parent;
+	dev->groups = groups;
+	dev->release = hsmp_sysfs_dir_release;
+
+	ret = dev_set_name(dev, "%s", name);
+	if (!ret)
+		ret = device_add(dev);
+	if (ret) {
+		put_device(dev);
+		return ERR_PTR(ret);
+	}
+
+	return dev;
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_sysfs_dir_create, "AMD_HSMP");
+
+/* Callers with attributes in @dev must not hold hsmp_sock_rwsem. */
+void hsmp_sysfs_dir_destroy(struct device *dev)
+{
+	if (!IS_ERR_OR_NULL(dev))
+		device_unregister(dev);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_sysfs_dir_destroy, "AMD_HSMP");
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.h b/drivers/platform/x86/amd/hsmp/sysfs.h
index fb11247e4f151..c7b727e7d9106 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.h
+++ b/drivers/platform/x86/amd/hsmp/sysfs.h
@@ -56,4 +56,8 @@ ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute
 
 umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hattr);
 
+struct device *hsmp_sysfs_dir_create(struct device *parent, const char *name,
+				     const struct attribute_group **groups);
+void hsmp_sysfs_dir_destroy(struct device *dev);
+
 #endif /* HSMP_SYSFS_H */
-- 
2.34.1

