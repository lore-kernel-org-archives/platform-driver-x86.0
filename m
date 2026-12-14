Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269537;
	b=Pzz+E6soalkwBVddgXrxqwxD9sWKkEggv6chSO5hJrWbfpRZSQIJ8WNoD8ez3fJTSAPu
	 zQAVJYACaYJLzx3+I0Rl47pBqXCYDlGwDzT/Bp/ZOIWIAQRYgT4MKzhybTQQ8Xh0yGtF0
	 tQ8E5rBm552TkQvRJn/73cEUkLAmCN6WXmTBiKFcgVuVFXIQG1iiqRJgWFPlC3NCqKwbU
	 4qCaidKNC48CgJCW7BbPtQz8H6kyKXz8vMiq5WjubQrViUTyASMrnFTU/OzpO+atpYndv
	 DOr8ytJaZ1uASf+LyElnTvYQ8lN93iscks2kpSCREYEQJ8PwusDYw/5Xbg0gIAK+TDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269537;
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
	bh=16THh6IclCL+ysudV+pgooHH6xgDcQehsta8ytlRya0=;
	b=WZVIPogFpje80wHVX5Uog1bq1uxo/mMMg0BxXjq+8GtjCs8D0BR3TbSgjIjWm/oKPmVf
	 /nlouM4nxGndH2hEheLauUZ7FlwBZrc2wjWOOQK0L/HnchKdTLMN0VvI8mdQgNYOvqla/
	 Wh9A1klix5BnSfF1jjECB2jskFY/pC5BL9GzrPJkxlFwIB7lzHb6VOZfc9af3JQ55T+ZF
	 YMYZ4+a7Fu8Ee2ag6y1bNSAm7nsAllWk217hStmTlI1kTNowVAVHTTijahSoTMOSYwuZs
	 8XqEF6myxCid7SAtdpUVdSl/+kfsHbv/LCpqx+esGnH6q8J3GI8yOcO9vtAXeBe6MJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3la3N98V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.1
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013001.outbound.protection.outlook.com [40.93.196.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47471606A334
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 17:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47471606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3la3N98V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AKrxFfrJs3XgrnY5Qe3EONrdNuz9NkMWVjDAmETzLXt3sY9t/1xLfVi0pOBjDl65LLoHYFP9w8eI8vItZIU4KgmQM7RLXfJ3LTSsAVAQrJzqcttdjRRxGvG6/vODH86YpdyjBLkjfCs80xz582WeaEqs/dwzgefpC41plKAjhd8JSK7XI/CHlJlIcg7W0C4y01vL4KQIy1zC5o2cIxL8zSvZYm9DDpJNkdq5BxYi8VfdFxvMNItQj893AVbdhjba1QgsqBhsJTbkvkGvXBFMT/+xqfalgB1zO79Q2xO1uOCDCpDIcZY2zR3n+G/iw2zIKS+9JnhTzhIEDLbukXD0gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=16THh6IclCL+ysudV+pgooHH6xgDcQehsta8ytlRya0=;
 b=wbTnK3MLjZCQbu09DAGYl88NlqSIpR0CcjSU5n5DEhzTQvRHES5i+fjM3s0ESsOL0wrRmQQLQrWkLbeWLhCxRm1r43lD4A9SI4hd6iWyC9zQvEoo3i3ho2vKQ9D7SkPYZ6U5Qy5v1kvTVfP62BJ+Eu8IKJpwci7xhSodmQvoXByokwX11gD5UZ+3qnMoj5Az3ZAYK6GnEnrKE47lN4QGlXZpIyv40fBe+n84lHRpolSFgvN3POVLxQLN2I+VEcXbjsQHXm84e6Ho7q3JPXZoiAndfSUdj8FksHonUXxZpsO0OXEwClgHxfit1hKnxdDj+nVDN7gWeKx6HwNO2snqhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=16THh6IclCL+ysudV+pgooHH6xgDcQehsta8ytlRya0=;
 b=3la3N98VTp+4jIl2aLmXH5kytn53yBi49Cjsej+twEmHLK4LQfd2ujGZMewHhkpGTeFF7lnXf47JjzJuS89rHyjzBdYKMwQ/i0/uF/Udeyg9PWv6EqunaGFwCz//FBYc86lbvpD9c4b1ftZbrEAkt53f0j6qFlM4rbGXNAlfKqU=
Received: from BL1PR13CA0008.namprd13.prod.outlook.com (2603:10b6:208:256::13)
 by SA1PR12MB7442.namprd12.prod.outlook.com (2603:10b6:806:2b5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 17:32:09 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:256:cafe::8e) by BL1PR13CA0008.outlook.office365.com
 (2603:10b6:208:256::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 14 Dec 2026 17:32:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:32:08 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:32:05 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <W_Armin@gmx.de>
CC: <platform-driver-x86@vger.kernel.org>, <mario.limonciello@amd.com>,
	<mpearson-lenovo@squebb.ca>, <prasanth.ksr@dell.com>,
	<Dell.Client.Kernel@dell.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v3 0/5] platform/x86/amd/wmi: Add AMD Overclocking (AOD) WMI driver
Date: Mon, 14 Dec 2026 23:01:39 +0530
Message-ID: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|SA1PR12MB7442:EE_
X-MS-Office365-Filtering-Correlation-Id: d42522fd-bb19-42a6-55df-08df5a082dfe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261009223027099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	iwzykIHDAvAwlIwPRUEJJt5GpzZwOcQKk/DCUHzzWHzABWUEycM2Dqc1VcmHdU/4o10lQ8ZN33fCST4oOOybAORQb71BOQOd7twu4mYPQcffN86xmHfCBN0v/jeG7ckSS7sRtnyt9QkArygficHLTH9FPk2RhrPMhIY0i/ZELIBvEqiWj+CFeTNzLfXPmIhP7hV7H5n5xvn8CwiJPIM1KmLkibAGlCXr4Nopj7GBh32YyN3q9o7F2wNVd8z+IBW46oRo+PC+sBGSeN7E7+Ib4+Hh043DwXCC2XW9Kwl+d6SbOQLX9Fru3u6w+8zwo5g81+BEQGFFqs9TmBpAKq8mLUFSNZi/9wjysp4PsrgSN6LIalZ2E8G3Q52GpzARGHHyKYkoB28KFifwQ55CZUIOqoZqyCfULu3ZwS72yATg2FxhDqwmVfhPGETSGBt+998czVM1HamUA1VcDQL7j640GBSHL8ymKAbYE1tmFN7FxkTp7b8PPMllzgsJsJaiVLp0f06YrLfy5IVUjujc5qjP8BXtIBqQNyygFBzZopo/1UGdIr9G20+4mxuQc8DjBillhhFEpJv4i1lDAj8nayMhic6zlFUzg08If1eNdqwyHuBIFUzb2J8xt91x+dAys4J/ZMytXHDFGLvxi8IP1R7NJw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RglQM6sUmf8MkOAyhlZU+LIySSGn3Mj1Q9eo0U9hYAJw5woM+ACnYYY9U/ovFpY4TPMCEqt84/eyJf3GDJB5Eq/mPO9YkVs03aLR4xwqTzevWGjWbS77NZ/nQaRPEj+VjhmE77dVrLXgE6lRKd0VPAyjEhj+ddE/mE2vcSS6/rHL4xP9XUZYD1PuoL+SZoGpO2e6xQSubrhzaJ1txB8T0Wz3Zr7eNKCguriPejnEoySfjSjXWSPxPMZLyXz5W4hbUe4DyFYG/Qc1XVQPtPSIj3D5W25YC2bYBJBqHXGJwTy8ZstlxRsPQIz+Yqi4ILlRpPpIMc8H4BhDSv/EbASDFiGqy+WCi+15kxJ4SMy2DrMHTpPyNnUZl2OC9Yx47MgPr46BCYzep5nuN+5L5MJNDH0kGzvOHHxNo+zfCqRtAaJX8WIGcZxNR3/dYh2EgDWt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:08.7343
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d42522fd-bb19-42a6-55df-08df5a082dfe
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7442

AMD Ryzen platforms implement the AMD Overclocking (AOD) interface in the
platform firmware and expose it through a WMI device. On Windows, this
interface is used by AMD Ryzen Master to change settings like the CPU
power and current limits.

This series adds a driver for this WMI device. This is an initial version
of the driver that exposes a small set of settings through the firmware
attributes class, in /sys/class/firmware-attributes/amd-wmi-aod/:

 - PPT, TDC and EDC limits along with their supported range and step size
 - SMT enable
 - current memory clock (read-only)

The firmware applies new values on the next reboot and does not report
the active PPT, TDC and EDC limits, so their current_value is write-only.

AOD and HSMP both touch the socket power limit, but at different levels.
AOD changes the firmware setup option (the PBO PPT limit), which is stored
and applies on the next boot. HSMP changes the runtime limit in the SMU,
which takes effect immediately and is lost on reboot. This driver only
deals with the former.

The firmware supports many more commands, and more settings can be added
as needed. For debugging and platform bring-up, what the firmware reports
for all commands can be read through debugfs, and any command can be
applied through the debug_cmd attribute when the driver is loaded with
the debug_support module parameter.

Patch 1 allows a write-only current_value in the firmware attributes
class ABI, patch 2 adds the driver with the firmware attributes, patch 3
adds the read-only debugfs interface, patch 4 adds debug_cmd and patch 5
documents the WMI interface.

The new drivers/platform/x86/amd/wmi/ directory is meant to collect the
AMD WMI drivers over time, along the lines of drivers/platform/x86/lenovo/:

 - one driver per WMI GUID, with its own Kconfig symbol
 - aod.c (this series) is the first driver in this directory
 - amd_halo_led.c would move here later as a separate series
 - shared code goes into a common helper file once there is a real user
   for it

---
v3:
 The WMI handling, value checks and setting detection are unchanged from
 v2, only the way the values are exposed changed. Most of the diff in
 aod.c is v2 code moved to the kobject callbacks, the new code is the
 firmware attributes registration, the cmds/ directories and the
 debug_support check.

 - Expose the settings through the firmware attributes class instead of
   attributes of the WMI device. Names, units and value checks are the
   same as in v2
 - Make all debugfs files read-only: replace get_dvalues and
   get_minmax_stepping with cmds/<command id>/minmax and
   cmds/<command id>/dvalues, drop run_command. Writable debugfs files
   cannot be used when the kernel is locked down
 - Allow a write-only current_value in the firmware attributes class ABI
   (new patch 1)
 - Document the attributes in amd-wmi-aod.rst instead of the class ABI
 - Add the debug_cmd firmware attribute for raw commands, only with the
   debug_support module parameter (new patch 4)
 - Rebase on pdx86 for-next

v2: https://lore.kernel.org/all/20261118153523.3627870-1-Shyam-sundar.S-k@amd.com/
v1: https://lore.kernel.org/all/20261010190543.563161-1-Shyam-sundar.S-k@amd.com/

Shyam Sundar S K (5):
  Documentation/ABI: sysfs-class-firmware-attributes: Allow write-only
    current_value
  platform/x86/amd/wmi: Add AMD Overclocking (AOD) WMI driver
  platform/x86/amd/wmi: aod: Add read-only debugfs interface
  platform/x86/amd/wmi: aod: Add debug_cmd for raw AOD commands
  platform/x86/amd/wmi: aod: Document the WMI interface

 .../testing/sysfs-class-firmware-attributes   |    5 +
 Documentation/wmi/devices/amd-wmi-aod.rst     |  458 +++++++
 MAINTAINERS                                   |    7 +
 drivers/platform/x86/amd/Kconfig              |    1 +
 drivers/platform/x86/amd/Makefile             |    1 +
 drivers/platform/x86/amd/wmi/Kconfig          |   21 +
 drivers/platform/x86/amd/wmi/Makefile         |    8 +
 drivers/platform/x86/amd/wmi/aod.c            | 1088 +++++++++++++++++
 8 files changed, 1589 insertions(+)
 create mode 100644 Documentation/wmi/devices/amd-wmi-aod.rst
 create mode 100644 drivers/platform/x86/amd/wmi/Kconfig
 create mode 100644 drivers/platform/x86/amd/wmi/Makefile
 create mode 100644 drivers/platform/x86/amd/wmi/aod.c


base-commit: 08682ae9f796869bd78bb579e5b56d05ff2aca34
-- 
2.34.1

