Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269547;
	b=yClvUe468m0dpGx+OCSGuzrmhNw+UhqMSzZpkMovari065fiJt4oTwqOyh+JquAs728A
	 LU5OdyF46NXZctZ9JlZne/OXS9w5VowaN1TvMUBSZgalux8PZ6B4X8NILEzNcl2ASfp8L
	 lKLs6tSq1Pxl+XOkUkiKhSDi4N9yib7cC11QUhFagEbbFHbm2HaX7SCEYcVViRwJQ1Hul
	 XW8Tb4K+NpRYb3/ckR4Y05ENbq+gleOG5mwttrGWZHfXTmFMkd16h6mCgTQs5yb2aOEIW
	 xqNVzlzuVdUhN9ntsc/yp11TLf1gziRamWOukvoX44jKjVRtckLA80jPXlCzJCZ1now==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269547;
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
	bh=M0EofQK6Y9yos+kMqBK2tUyJLAqOnjS7H3rNeTgWBF0=;
	b=cou38ootWenpVyoRk7QRjjzHtPWfP28W3phE7LCQpICzijiMh7hiCk124jlxnzZ+owAq
	 2dqjTvxSnH0yRDIDD1s3hUIaiCOQ9ldVFqLajfue4rPdC8KuHxKb8Y0mRI4CmgSssBz4v
	 BCAnxL/frpZcY/Sm1cirSRs/OjOtye8WW6vERzMWlvK2I+12SflTSC6fZSeNkduZbwT48
	 v576xJ3Btesg3NFFxXhIaI9rquZTW0kuUQQW2SLEZxlX/687ieKOvyQK6KX00Qjp6ZSWw
	 Q0r01ML0aZYUbFsXA2rmAWQZuQEVTQVSRdwa8rDTe9Kzpf75PsPkpZZRz5bDPniBjQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DpievsjG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.70
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011070.outbound.protection.outlook.com [40.93.194.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE32606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 17:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE32606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DpievsjG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=locC5aETPBdqr7NtjBQjWya1TpOBy7iImbefaSFw7dH5kqJQwoYZvWvrWJB8Agw3qaZiCRcRvCC7V+Fk120sDvo9x12xHEJY8pfo1UO7c5DtF4rZoj3YMSdM3HryUz/py625BEKW7FUZXEHm8ubz04gcH8NXinb2mvoidR8eAdoj5GmAIW8uKOYPSul605WlXXxYkxddO3UL6QpGQzcmhTmzOLZjrUpN/SZCv3EcnB6WWcnS+i0xO06nmonn6EJQ1S6qL9SAM0iOaxDDa4KDAdsh7w3GWlqntNcZ5cMxXgH0Sw2M/R9smuqUjaXZx0KkOLRMdFljaiCGC6zfK0Oc0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M0EofQK6Y9yos+kMqBK2tUyJLAqOnjS7H3rNeTgWBF0=;
 b=jo0sD6SAOePWyb5IraCszBQ/Zh8oUFM1VlrQaJm07d8b7xKcfUfoHDdQKNZ8P90Oewwefxe4QofIiIis/b5q5H3Fos4iBSX9RxR3jo+6ulVcFc0OiU80wL/WTB5crzvB5Bqe6+XJPNIHnbNMkzNqFqXK8+MYM7EiXdOjEWkt8wFtcFeZaskabiE7AmRb/44U7wW9T+g/8OK/D6wdYJuzjMSKP1aWLdHywTaCCa4SWc7EPNzEDavbgaHJcmduFR7lD7/TZe4vVCqonNXJV6gx4a7qvemDeWXiZXHIHiool2itnvtKDwMMPyFOPmyuBkbUlNendlM1wW/VYmz1dnK0Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M0EofQK6Y9yos+kMqBK2tUyJLAqOnjS7H3rNeTgWBF0=;
 b=DpievsjG1mfqN1mVpkgLaJjSnn11e5hcjHNV7nF0+/X5Q57qrUdJzIdhgVGVjDhLqhogPLRowq9SLAuqdwEIrvNVWei0y58mMSI3tyQRV14Yoo5QTaP1SGOnEz2IZTOJDW0xjfXqWiSGrF2CTrBIQu7l70/9sAm+bd2+DKmOqUc=
Received: from BL1PR13CA0006.namprd13.prod.outlook.com (2603:10b6:208:256::11)
 by SN7PR12MB8027.namprd12.prod.outlook.com (2603:10b6:806:32a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 17:32:23 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:256:cafe::40) by BL1PR13CA0006.outlook.office365.com
 (2603:10b6:208:256::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Mon, 14
 Dec 2026 17:32:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:32:23 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:32:20 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <W_Armin@gmx.de>
CC: <platform-driver-x86@vger.kernel.org>, <mario.limonciello@amd.com>,
	<mpearson-lenovo@squebb.ca>, <prasanth.ksr@dell.com>,
	<Dell.Client.Kernel@dell.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v3 5/5] platform/x86/amd/wmi: aod: Document the WMI interface
Date: Mon, 14 Dec 2026 23:01:44 +0530
Message-ID: <20261214173144.1762957-6-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
References: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|SN7PR12MB8027:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f7901e2-3370-464b-29a2-08df5a0836b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|82310400026|23010399003|22082099003|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	8a19X1m05xdewmOmn8tSJ+ytP7eYMKSOCdMjwwMCyv6joaZQGC3JMs4/ZmnMPGbgpqWgWzshclKWgDD0VJI5/U7Rcg3lHMRfJwk96m2bJ6XXCuDKEtb646QTMso5mXC1//5EjKKrxMGu6XZ3oFJAzNcpWmFmAqSuizy5TEsFGFHsyQeI5o8h7XncQFd4TFTHjXjHpLbeQwQ4vVdQ0pIZnSAr/FQfBTsofrJKe82JAe8Sw9qKgUENGioXyBKZmVVOu/sK/Z5u7ICUqqsK88dP0iDjsdWMPIj3157F3d5pn2UYtwT5I/9COkboKdo/4gLddGMFycV0gI4eOktZ7KwPNzTPvxK2ImSHbbrDvEfLc5Mg+/5X4hDNE1DPqMQQyw6ZZERpOhmRO51I4gIhFxW1wQylbX/CqUaeO+uM0fL1FW3EVJLGqNUr5EI9cKOv7MiQGG77a+UYEJJdX7ousH9uvl4AAtpdrX5IXhvmL/p/JPPgHLs0bCaDG0HmDHNyLJZLCXYpID3YGjSiCICC30oynzzrL0688+lRvDUXTMvEGcZUxV8imo7QLlzFQ/qtcYCVkF1Iva/XFVx9n6u6JkTv0nnkXRTQkYbWLaNVxGgFGOkdffSStdD3ks5sI0R49Eh0OaBWi5RhNaBBi1eiX7xSbFKz466oBasiVuHt2618NaMUA2T/JMhRlhqH9a7dH9rf5cZN+0XtpAVlUHveKnD9yw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0Pus6HNkkJ+a84qdx2Fu7l4OXZkOOKYmkBYUsVqzc3O/tv2ZVem6N8QM8fz4xI13S8IU+pK3045U5s3j9nfcTPpSG3/Jz8wcv95QvVT8mZW3gCxkM0z+FvTN0q3UWGei9bEJPfdRuJnSNrBtquxEpLfRRtW4SJu7pn7wpckj2aYLYg+EMCnTpBVSe/tjq7VwBGJyPwq2FT0p6JOFNZH4AkHKsptfLRoIVD8w6TgWs+Ev0mQZF6HKNf+m/veDALZEPjoFqUO4Ga60qF3ivudOKaHD6UK98Lji/4PCJstJ5FG4QbD7sqTsCwsf44XnuCU+mAiLi4gLseh0IH7343VSVZ2CYqyHyAyK0KmIXo/5HSQhji6G1r88A+OPyDbMOoaEXYSp0PeOE51lJtS1APx4OqR0Ev0LndbyY2a1vA17R0cRfcjC4phOTjVPazJ+Tv9T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:23.3278
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f7901e2-3370-464b-29a2-08df5a0836b1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8027

Describe the AMD Overclocking WMI interface, the firmware attributes
provided by the driver, the debugfs interface and the debug_cmd
attribute.

Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 Documentation/wmi/devices/amd-wmi-aod.rst | 458 ++++++++++++++++++++++
 MAINTAINERS                               |   1 +
 2 files changed, 459 insertions(+)
 create mode 100644 Documentation/wmi/devices/amd-wmi-aod.rst

diff --git a/Documentation/wmi/devices/amd-wmi-aod.rst b/Documentation/wmi/devices/amd-wmi-aod.rst
new file mode 100644
index 000000000000..e30f044f5a61
--- /dev/null
+++ b/Documentation/wmi/devices/amd-wmi-aod.rst
@@ -0,0 +1,458 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+=========================================
+AMD Overclocking WMI driver (amd-wmi-aod)
+=========================================
+
+Introduction
+============
+
+AMD Ryzen platforms implement the AMD Overclocking (AOD) interface
+in the platform firmware. The firmware exposes it through a WMI device with
+the GUID ``95F20B61-3D44-41F8-87E1-03CBF94C4E8F``. All platforms that
+implement the AOD interface use this GUID. On Windows this interface is
+used by AMD Ryzen Master.
+
+The interface is command based. The firmware reports a list of supported
+commands, each with a numeric command ID and a property flag. Commands with
+a linear range of values (property 1) report their minimum, maximum and step
+size, commands with discrete values (property 0) report the list of values
+they accept. A new value is applied by executing the command.
+
+The firmware stores new values in its setup variables, so they only take
+effect after a reboot. Some commands also report their current value, but
+this depends on the firmware: on the systems tested so far the memory clock
+and SMT report their current value, the PPT, TDC and EDC limits do not.
+
+The driver exposes a selected set of these commands through the firmware
+attributes class in ``/sys/class/firmware-attributes/amd-wmi-aod/``, see
+Documentation/ABI/testing/sysfs-class-firmware-attributes. A setting is
+only created if the firmware lists the matching command. All attributes
+call into the firmware and are only accessible by root. More settings can
+be added later as needed.
+
+WMI interface description
+=========================
+
+The WMI interface description can be decoded from the embedded binary MOF
+(bmof) data using the `bmfdec <https://github.com/pali/bmfdec>`_ utility:
+
+::
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of the package used in other classes"),
+   guid("{ABBC0F58-8EA1-11d1-00A0-C90629100000}")
+  ]
+  class OIDPackage
+  {
+      [WmiDataId(1),
+       read, write,
+       Description("Number of ID")
+      ] uint8 Length;
+      [WmiDataId(2),
+       read, write,
+       Description("64*4 bytes of data")
+      ] uint32 ID[64];
+      [WmiDataId(3),
+       read, write,
+       Description("64*4 bytes of data")
+      ] uint32 property[64];
+      [WmiDataId(4),
+       read, write,
+       Description("64 strings")
+      ] string IDstring[64];
+  };
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of the package used in other classes"),
+   guid("{ABBC0F65-8EA1-11d1-00A0-C90629100000}")
+  ]
+  class GetdValuesPackage
+  {
+   [WmiDataId(1),
+       read, write,
+       Description("ID")
+      ] uint32 ID;
+   [WmiDataId(2),
+      read, write,
+      Description("Current")
+      ] uint32 Current;
+   [WmiDataId(3),
+       read, write,
+       Description("Number of ID")
+      ] uint32 Length;
+   [WmiDataId(4),
+       read, write,
+       Description("100*4 bytes of data")
+      ] uint32 DValuesBuffer[100];
+  };
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of the package used in other classes"),
+   guid("{7BF6AE1F-85CC-4ee5-94FD-394B5FE7E710}")
+  ]
+  class OutBuffer
+  {
+   [WmiDataId(1),
+       read, write,
+       Description("ID")
+      ] uint8 result[200];
+  };
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of the package used in other classes"),
+   guid("{F7B20E14-30F4-41FA-BDF9-77DC09CFFFF1}")
+  ]
+  class DimmSpdBuffer
+  {
+   [WmiDataId(1),
+       read, write,
+       Description("ID")
+      ] uint8 DimmSpd[532];
+  };
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of the package used in other classes"),
+   guid("{ABBC0F63-8EA1-11d1-00A0-C90629100000}")
+  ]
+  class GetMinMaxSteppingPackage
+  {
+      [WmiDataId(1),
+          read, write,
+          Description("ID")
+          ] uint32 Value;
+          [WmiDataId(2),
+           read, write,
+           Description("Current")
+          ] uint32 Current;
+          [WmiDataId(3),
+           read, write,
+           Description("Min")
+          ] uint32 Min;
+          [WmiDataId(4),
+           read, write,
+           Description("Max")
+          ] uint32 Max;
+          [WmiDataId(5),
+           read, write,
+           Description("Stepping")
+          ] uint32 Stepping;
+  };
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of RMP data"),
+   guid("{ABBC0F66-8EAA-11d1-00A0-C90629100000}")
+  ]
+  class RMPPackage
+  {
+          [WmiDataId(1),
+          read, write,
+          Description("Is RMP available")
+          ] uint8 IsRmpAvailable;
+          [WmiDataId(2),
+          read, write,
+          Description("Number of RMP Profiles")
+          ] uint8 NumberOfProfiles;
+          [WmiDataId(3),
+          read, write,
+          Description("Basic Info : Profile Enable State in RMP SPD ")
+          ] uint8 IsProfileEnable[2];
+          [WmiDataId(4),
+          read, write,
+          Description("Basic Info : Profile Memory Clock units MHz")
+          ] uint16 MemoryClock[2];
+          [WmiDataId(5),
+          read, write,
+          Description("Basic Info : CAS Latency in CLK")
+          ] uint16 CASLatency[2];
+          [WmiDataId(6),
+           read, write,
+           Description("RMP SPD Data")
+          ] uint8 Data[128];
+  };
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of OPP Profile data"),
+   guid("{CDD45862-4A60-4B6F-81CF-F9A826756408}")
+  ]
+  class OPPProfole
+  {
+      [WmiDataId(1),
+        read, write,
+        Description("Profile data")
+      ] uint8 Data[192];
+  };
+
+  [WMI,
+   Locale("MS\\0x409"),
+   Description("This class contains the definition of OPP Header"),
+   guid("{E0DB04D9-AF36-473A-85B2-AE31B851406E}")
+  ]
+  class OPPHeader
+  {
+          [WmiDataId(1),
+          read, write,
+          Description("Is OPP available")
+          ] uint8 IsOppAvailable;
+          [WmiDataId(2),
+          read, write,
+          Description("OPP Revision")
+          ] uint8 OppRevision;
+          [WmiDataId(3),
+          read, write,
+          Description("Number of OPP Profiles")
+          ] uint8 OppCount;
+  };
+
+  [WMI,
+   Dynamic,
+   Provider("WmiProv"),
+   Locale("MS\\0x409"),
+   Description("Class to Query/Set a CLKValue"),
+   guid("{95F20B61-3D44-41F8-87E1-03CBF94C4E8F}")
+  ]
+  class AMD_ACPI
+  {
+      [key, read]
+       string InstanceName;
+      [read] boolean Active;
+
+      [WmiMethodId(1),
+       Implemented,
+       read, write,
+       Description("Get version")
+      ] void QueryVersion([out,Description("version")]uint32 version);
+
+      [WmiMethodId(2),
+       Implemented,
+       read, write,
+       Description("WMI function init.")
+      ] void Init([out,Description("status")]uint8 status);
+
+      [WmiMethodId(3),
+       Implemented,
+       read, write,
+       Description("Get BIOS ACPI support function table.")
+      ] void GetObjectID([out,Description("Get BIOS support Object ID table")]OIDPackage pack);
+
+      [WmiMethodId(4),
+       Implemented,
+       read, write,
+       Description("Bios request data")
+      ] void Getdvalues([in,Description("ID used to identify")]uint32 ID,[out,Description("status")]GetdValuesPackage pack);
+
+      [WmiMethodId(5),
+       Implemented,
+       read, write,
+       Description("Command Run")
+      ] void RunCommand([in,Description("In buffer")]uint8 Inbuf[8],[out,Description("Out buffer")]OutBuffer Outbuf);
+
+      [WmiMethodId(6),
+       Implemented,
+       read, write,
+       Description("Get Min/Max/Stepping values")
+      ] void GetMinMaxSteppingValues([in,Description("ID used to identify")]uint32 ID,[out,Description("status")]GetMinMaxSteppingPackage pack);
+
+      [WmiMethodId(7),
+       Implemented,
+       read, write,
+       Description("Get DIMM SPD data")
+      ] void GetDimmSpdData([in,Description("DIMM Index")]uint32 Index,[out,Description("SPD Data Buffer")]DimmSpdBuffer DimmSpdData);
+
+       [WmiMethodId(8),
+       Implemented,
+       read, write,
+       Description("Get BIOS ACPI support function table2.")
+      ] void GetObjectID2([out,Description("Get BIOS support Object ID table2")]OIDPackage pack);
+
+       [WmiMethodId(9),
+       Implemented,
+       read, write,
+       Description("Get RMP table")
+      ] void GetRmpData([out,Description("Get RMP table")]RMPPackage pack);
+
+       [WmiMethodId(10),
+       Implemented,
+       read, write,
+       Description("Get OPP Heaer")
+      ] void GetOppTable([out,Description("Get Opp Heaer")]OPPHeader pack);
+
+       [WmiMethodId(11),
+       Implemented,
+       read, write,
+       Description("Get OPP Data")
+      ] void GetOppData([in,Description("Profile Index")]uint32 Index,[out,Description("Opp Profile")]OPPProfole pack);
+  };
+
+Newer firmware versions may implement additional WMI methods.
+
+WMI method usage
+================
+
+All WMI methods use instance 0. The firmware reads a 32-bit input argument
+even for WMI methods that take no arguments, so the driver always passes
+at least a 32-bit argument. Unless noted otherwise, all integers are 32-bit
+little-endian values.
+
+QueryVersion (method ID 1)
+--------------------------
+
+Returns the version of the AOD interface implemented by the firmware as
+a single integer. The driver reads it once during probe.
+
+Init (method ID 2)
+------------------
+
+Prepares the firmware for the other WMI methods, for example by clearing
+the buffer used to pass data to the firmware. The driver calls it once
+during probe, before any other WMI method. The returned status byte is not
+used by the driver.
+
+GetObjectID (method ID 3) and GetObjectID2 (method ID 8)
+--------------------------------------------------------
+
+Return the list of supported general (GetObjectID) and overclocking
+(GetObjectID2) commands as a package with 193 elements:
+
+- the number of valid entries
+- 64 command IDs
+- 64 property flags
+- 64 command names as strings
+
+The driver uses both lists during probe to find out which of its
+settings are supported.
+
+Getdvalues (method ID 4)
+------------------------
+
+Takes a command ID and returns the discrete values supported by this
+command:
+
+- the command ID
+- the current value
+- the number of valid discrete values
+- 100 discrete values
+
+RunCommand (method ID 5)
+------------------------
+
+Takes a command ID and a new value, and applies the new value. The
+firmware returns a 200 byte buffer, with the 32-bit status of the
+operation (AodSmiStatus) located at offset 2. A status of 0 means
+success.
+
+GetMinMaxSteppingValues (method ID 6)
+-------------------------------------
+
+Takes a command ID and returns the range of values supported by this
+command:
+
+- the command ID
+- the current value, or 0 if the firmware does not report it
+- the minimum value
+- the maximum value
+- the step size
+
+Commands with discrete values return all fields as 0. In the same way,
+Getdvalues returns an ID and a length of 0 for commands with a linear range.
+
+The WMI methods 7 (GetDimmSpdData), 9 (GetRmpData), 10 (GetOppTable) and
+11 (GetOppData) are not used by the driver.
+
+Commands used by the driver
+===========================
+
+============	================	==============	==============
+Command ID	Attribute		Firmware unit	Attribute unit
+============	================	==============	==============
+0x00050001	ppt_limit		mW		uW
+0x00050002	tdc_limit		mA		mA
+0x00050003	edc_limit		mA		mA
+0x00020001	mem_clock		MHz		MHz
+0x00020026	smt_enable		0/1		0/1
+============	================	==============	==============
+
+Firmware attributes
+===================
+
+The driver registers ``/sys/class/firmware-attributes/amd-wmi-aod/`` and
+provides the following attributes in its ``attributes/`` directory. An
+attribute is only created if the firmware supports it.
+
+``ppt_limit``
+  Package Power Tracking (PPT) limit of the CPU in microwatts, of type
+  ``integer``. This is the maximum power the CPU socket is allowed to draw.
+
+``tdc_limit``
+  Thermal Design Current (TDC) limit of the CPU in milliamps, of type
+  ``integer``. This is the maximum current the voltage regulators can
+  deliver over a sustained period.
+
+``edc_limit``
+  Electrical Design Current (EDC) limit of the CPU in milliamps, of type
+  ``integer``. This is the peak current the voltage regulators can deliver
+  for a short period.
+
+``mem_clock``
+  Current memory clock (MEMCLK) in MHz, of type ``enumeration``. For DDR
+  memory the data rate in MT/s is twice this value, for example 2800 for
+  DDR5-5600. ``current_value`` is read-only.
+
+``smt_enable``
+  Simultaneous Multithreading (SMT) setting, of type ``enumeration``.
+  ``current_value`` accepts a boolean value as accepted by kstrtobool() and
+  reads 1 if SMT is enabled and 0 otherwise. Depending on the platform,
+  enabling SMT again may need a power cycle instead of a reboot.
+
+The firmware stores new values and applies them on the next reboot. It
+does not report the active PPT, TDC and EDC limits, so ``current_value``
+of these attributes is write-only. Values outside the supported range or
+not a multiple of ``scalar_increment`` are rejected with ``-EINVAL``.
+
+Debugfs interface
+=================
+
+For debugging and platform bring-up, the driver exposes what the firmware
+reports in ``/sys/kernel/debug/amd-wmi-aod-<device>/``. All files are
+read-only and the firmware is queried when a file is read. This interface
+is not a stable ABI and is only accessible by root.
+
+``query_version``
+  Reads the AOD interface version reported by the firmware during probe.
+
+``get_object_id``, ``get_object_id2``
+  Read the command lists in text form, one line per command.
+
+``get_object_id_raw``, ``get_object_id2_raw``
+  Read the command lists as a 4612 byte binary structure: the number of
+  entries (u32), 64 command IDs (u32), 64 property flags (u32) and 64
+  NUL-terminated command names of 64 bytes each.
+
+``cmds/<command id>/minmax``
+  Present for commands with a linear range. Reads the result of
+  GetMinMaxSteppingValues for this command.
+
+``cmds/<command id>/dvalues``
+  Present for commands with discrete values. Reads the result of
+  Getdvalues for this command.
+
+``run_command_status``
+  Reads the status reported by the firmware for the last command applied
+  using ``debug_cmd``.
+
+Raw commands
+============
+
+When the driver is loaded with the ``debug_support`` module parameter set,
+it adds the ``debug_cmd`` attribute to
+``/sys/class/firmware-attributes/amd-wmi-aod/attributes/``. Writing
+``"<command id> <value>"`` applies the command using RunCommand. The
+driver does not check the command ID or the value, so using this attribute
+taints the kernel (``TAINT_CPU_OUT_OF_SPEC``).
diff --git a/MAINTAINERS b/MAINTAINERS
index cbf2bda8fa8c..0a7aa178d942 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1368,6 +1368,7 @@ AMD WMI AOD DRIVER
 M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Supported
+F:	Documentation/wmi/devices/amd-wmi-aod.rst
 F:	drivers/platform/x86/amd/wmi/
 
 AMD XDNA DRIVER
-- 
2.34.1

