Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797176110;
	b=rQwGFoEkiutxdQohgRerD3LHCPbm+mOka3TF3o1Nk0PCKK1KIw6aU2evip1zx0ezqpji
	 833G3gtqr1RN2o6yYOWpU+KJkT9CSUrRaLwkBVQ/6lirAAgFjYR3wXpO2l+Li/hP95q6q
	 H8ZdEVWn9sdQi9L2qwpyZtX7bO1HQOqApYgTa0K87w8UOGhkiRwbmOJnLn8ffjmUAOWLn
	 Es74OiaeT9KI1c24HIGjVQk3aroqimaTcTz6k/paZVSuADtMkULUKxpGep0mIQEafR5Ry
	 E2GQnMkTuiicbtdG0eV6jrwrW1fQLU2DZRNdAAdYgfWFyQp1v6otp/5pa36+tA6t57w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176110;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VsxSZA5zqCjmWFZ25AN8nmszWNr4u8P2qfZSEb+BdWw=;
	b=EkA45i2cKD6B6pXZh4sMXVLici8qtk4dy4UkKkUcTve/LIK5BVbgyAwNbjXE1r6AsNWg
	 YfwcgS5fdI9M2Ahc/kRc1M1nbDU1OnVON2gGcGTGFv7MSTSY7FLsA4wV+SxlbjKyI0e55
	 g1zfCscHhauxo+pM0YkQ1PGjaHzQNCifMR+307rlOZILKuYFqZYgl5FlzvBXuGaVDvwyW
	 ql0EBh8MNIG3+RRcQMnMG6TGkMK0+e2zBaexAn0+IL1KlMxzWBXV7HZ7h7sT+R2LyqxGg
	 WzxwdesqC8GS/yUzeOCboA694QfgB52PMGmwZbTiGsMpQmeJXCKxuWo/aIJlzUiBDMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sRlWekE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012017.outbound.protection.outlook.com [52.101.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F86606A31D
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 15:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sRlWekE4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zUrmkFDeO3Ce8nVuWg7MX9mIKbX4LQI1pJSaCGwho30hGq/UskqLOTpuJieiLGhC88vR7bfvd5Qo+Ffc0J7oWlh6MnvIrUU/kiTJ7/plxq1OScdu6ppJPx8pgcHCv/x2kO6THrvuL4iBG2bm3wIfe8skk4I4WaaiFchMZiNd6uatLO7jinkfdzp+NJwO0C5p0YS5f+6J0CEqDcqiCi1H6dCGsOn1sgBMpWEKl3sUjapwWN0cMZC1+Y8dLSVUex5JrtmjT5d/ymRBbuTYpi7oZWBqSug8A0PgMKn5eKwN6vgXTviNH8dYJw1usmo/hq/UejN4VLfeHG/Bfnzmn5ELVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VsxSZA5zqCjmWFZ25AN8nmszWNr4u8P2qfZSEb+BdWw=;
 b=tbyo778YXQGpy8GgXGelBIB2QSaibGmkzQYYxO4PODRWfOfNoI7uQCvPxO+I5GvwvNfnJt8bTls5/rgBjqAuB0Bw+SiQIZ1/R2ibOkyFbMwwYTC8i/2OtrcF0mEmw2ONHvoigpQN9tHTtT4xCOvt9LkuDiME/9LTxjklLP7ZSGGZjzX0olqLad6YNE1EU7ZCvmF2/NzEwWXSq0AgVlwCt+BMCR72TefzhddCG6NQJ/xtYr3uCUCJzwuZavWedYVyeIZRN3gLocfZ9usgcLJSJKa4YcLV3VbvF0pCEWcAh7skB9HOxICGx6XoTxDbTxf4SEcZckadX3uX7qmnSOOuCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VsxSZA5zqCjmWFZ25AN8nmszWNr4u8P2qfZSEb+BdWw=;
 b=sRlWekE4TfZNUMGdl08TvHgzBQ++Zniuz66hxmpyoXkIhY2RgWve8oaXMCLb9WZK3SI5EtgRCJg+u93Gavrl4C15BNe4WXbTw1B0qUTbnPHNJiXOzefL58JfD5NmYYNjxy5QrEORdYH1JtVASJP5OlKVCroOfm0Q8S4cWP/4rFs5lX6tJJmMi3nIiWLn1EUoNOimI7d/BGDW5hRJXi23lFMDYAAO+AFEs7jKRBfGDiiSHAse8T+WXfajWEt7w7H37eFKWgyj8rZhRrOvyOUPExr2QboZWT5/D6Fl6vjFNXcQIk0/w9s49Wk7Jk2MY89LN/NEBPQqXdj0SlcQl+u7jw==
Received: from PH2PEPF00003848.namprd17.prod.outlook.com (2603:10b6:518:1::65)
 by SN7PR12MB7228.namprd12.prod.outlook.com (2603:10b6:806:2ab::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 15:35:01 +0000
Received: from BY1PEPF000264B4.namprd02.prod.outlook.com
 (2a01:111:f403:f800::) by PH2PEPF00003848.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 13 Dec 2026 15:35:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF000264B4.mail.protection.outlook.com (10.167.242.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 15:35:00 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 07:34:48 -0800
Received: from r-build-bsp-06.mtr.labs.mlnx (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 07:34:45 -0800
From: Felix Radensky <fradensky@nvidia.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, "Hans de
 Goede" <hansg@kernel.org>, Vadim Pasternak <vadimp@nvidia.com>
CC: Felix Radensky <fradensky@nvidia.com>,
	<platform-driver-x86@vger.kernel.org>
Subject: [PATCH v5 1/3] platform/mellanox: nvsw-core: Add core driver for Nvidia switches
Date: Sun, 13 Dec 2026 17:33:53 +0200
Message-ID: <20261213153355.2406352-2-fradensky@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213153355.2406352-1-fradensky@nvidia.com>
References: <20261213153355.2406352-1-fradensky@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B4:EE_|SN7PR12MB7228:EE_
X-MS-Office365-Filtering-Correlation-Id: dfbd6dd7-928f-43c0-3f2f-08df592ea6bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|11063799006|5023799004|6133799003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261009223027099003|261102130727099003|261102124527099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8OM0xhCwPrGtJ6x66PKx2FzWgKUNDsYF333X90kLiMId6BXBWEf9XkVa4UzgilBs23Tsdb8UvMasGkuyl+Jx3uYXGcVwVyWHAm+jLx3zQwwgHYlrrQinz6uwg7HIGAsUv4X4tWFqF8kPbVZ7ssCJv855E0PRX928y9VDGaEMKvhJzoF+DOreIjSPU/G3lNfwu57RoscYVeV6QMrZMvmfpJ1jwkD0rpcFYjYIKgrelemKbjYiNVpSgwfRmXJnm+Hdv6c7c+nJRbxfUu/cnq9/eqR4RMcnx0uwYk7Zk8VI6RMtGt2KI94Z/J44wT+ubn7t6lOPr8lokHmPsxU1EQ6t65QC1ZSt3fqn1otShTjlWDicb9QLu6hv65813kgF7JmMhCC9mcXsyWsf7CgBE6H8ffZtc2YJ4jovTtf9Qi2VQpylLcXA2Q0RlXHffz4ms/kr7EujjhrGIh9VQafgjuMfVOeRhx3mPwFhiOnRtfD7ef5bp4MLGuz7yV6hV0dJ5aLuVRLOESsOY0uKrxsPjqHfvAJ819fP0jq1DL/lBO2loqMKnm9FtFvdHjJUwKwqUf6cePIwq3qUnapCyO8inX/BD53RKyXhUw00wefrU0CejfyrUgdRBIQMQl8R/IEqbJGGfVxbOirRrjl8z3GRgdvEcWRy0cxIm4Hh3LwqW+ZTcTQ9pbHhq6HJJ4NJSMI8x5AJ8IL76g1pKZZRCLk0lAbHxg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(5023799004)(6133799003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261102130727099003)(261102124527099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GWmi4ysPWH1zkZxsoUJBTTfNZt1r7BxVvert9AYGz6CgMlDXHK+oZM1zX3PhdKcFmhJ8FurQxHdcWDduzNjwHLzXk/VHuq2WK9reWwmKqZcsoYYC3H0tZ+SYcY5iey2lt9C658H9rjCnpE8wFJHolQCJO4q1N/6Xv7KQKcHwiYQOZOLuPS0osFOdW7Dtm1e+ZQHbnjy3PCSvzn1HNB7mlqynnr3izO1G49KukNcLpY+HII5566dbmiqu++DiDeJotIKHj5Z+J90FotCuHEtIfgUt1V5kmisJWvSBP6Gpj2J76/7oKBYi2AA73+B+iN296pnB5YjFlq6ouHpmzECjhGXXZ62Dg1+XSmPK4W/S2RjXTsCCcVApzFaAoQK3T7rgS+YPCZ7Br132QOS8cCpnRMz49NpUplyjCDht3T6GXzeKAxtz/aIuyivdsmUqSo2X
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 15:35:00.9997
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dfbd6dd7-928f-43c0-3f2f-08df592ea6bb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF000264B4.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7228

The Nvidia switch systems expose system control and monitoring through
CPLD/FPGA devices. The register layout and the set of mlxreg-* devices
built on top of it are common across switch generations, while the
description of which devices exist on a given board is not.

Add nvsw-core, which implements the shared part: creation of the
register map for the I2C attached CPLD/FPGA, and the registration of
the mlxreg-io, mlxreg-hotplug, mlxreg-fan, leds-mlxreg and mlx-wdt
platform devices from a board supplied description.

The register map gives access to the registers the board drivers
describe. For the status registers that can carry hotplug items, it
also covers their event and mask registers, along with the top and low
aggregation registers and their masks, since mlxreg-hotplug programs
all of them when it probes.

What remains board specific is supplied through optional callbacks,
which the core runs at fixed points. set_reg_default writes register
defaults once, right after the register map is created and before any
device is registered, and restore_reg_default undoes them once the
devices are removed, or when initialisation fails after the defaults
were written. mux_init and mux_exit create and remove the I2C
mux topology, before the mlxreg-* devices are registered and after
they are removed, since the mux layout differs between boards. The
board keeps track of the mux devices in its own data, as the core
does not use them.

Board drivers provide a struct nvsw_core describing their hardware and
call nvsw_core_init() and nvsw_core_exit(). Both symbols are exported
in the NVSW namespace, so consumers must import the NVSW namespace
explicitly with MODULE_IMPORT_NS(), which modpost and the module loader
enforce.

The core does not write into the board's platform data. Each device is
registered with a copy of it that carries the register map, so the
platform data structures can be const. For hotplug, the items and
their data are copied as well, since mlxreg-hotplug updates them in
place, and a fresh copy at every initialisation keeps a rebind from
starting with the state left by the previous instance.

The core is selected by the board drivers rather than being directly
selectable, since it is not useful on its own.

Signed-off-by: Felix Radensky <fradensky@nvidia.com>
Reviewed-by: Vadim Pasternak <vadimp@nvidia.com>
---

Notes:
    v4->v5
    Comments pointed out by Ilpo:
    - Leave the board's platform data unmodified. nvsw_core_platform_init()
      wrote the register map, and for hotplug the interrupt, into the
      platform data of the board before registering each device, which
      kept those descriptions from being const. Each device is now
      registered with a local copy that carries them, which
      platform_device_register_resndata() duplicates as before. The
      platform data pointers in struct nvsw_core are const, and the
      kernel-doc and the commit message say that the descriptions are not
      modified.
    Issues reported by a local sashiko review:
    - Copy the hotplug items and their data as well. Copying only the top
      level platform data left them shared with the board, while
      mlxreg-hotplug rewrites item->mask and item->cache and the state of
      each data entry in place, so a rebind would have converted the
      already reduced masks a second time and started from the cache of
      the previous instance. nvsw_core_copy_hotplug_data() duplicates them
      with devm_kmemdup_array() at every initialisation, as
      mlxreg_dpu_copy_hotplug_data() does. The commit message and the
      kernel-doc now say which tables are copied and that the others are
      passed to the drivers as they are.
    - Drop the NULL check of the I2C client before hotplug is added.
      nvsw_core_regmap_init() already fails without a client, before the
      devices are added, so only the interrupt of the client is checked.
    - Drop the mux device array, its size NVSW_MUX_MAX and the mux count
      from struct nvsw_core. The core never used them; only the board's
      mux_init and mux_exit callbacks did, so the board now keeps the mux
      devices in its own data, and the kernel-doc of mux_init says so.
    - Start the two multi-line comments in nvsw_core_platform_init() with
      /* on a line of its own, as the other block comments do. The nvsw.h
      header comment is split the same way, with the SPDX tag on its own
      line as in nvsw-core.c. Patch 3 has the same change.
    
    v3->v4
    Issues reported by a local sashiko review:
    - Correct the commit message, which said the core implements the I2C
      mux topology. It only runs the board's mux_init and mux_exit
      callbacks; the topology itself is created by the board driver. The
      message now describes the callbacks and when each one runs, and the
      struct nvsw_core kernel-doc says the same.
    - Stop calling set_reg_default from nvsw_core_exit(). Running it at
      teardown wrote the probe-time defaults again rather than restoring
      anything, and mlx-platform applies its defaults only at probe. The
      callback now runs once, from nvsw_core_init(), so board callbacks
      need not be safe to run twice.
    - Add a restore_reg_default callback, paired with set_reg_default the
      way mux_exit is paired with mux_init. The core runs it from
      nvsw_core_exit() after the devices and the mux topology are gone,
      and from the nvsw_core_init() error paths once set_reg_default has
      succeeded, so a board can undo a default that is only safe while
      its devices are bound. Patch 3 is its first user.
    - Drop nvsw_volatile_reg(). The register map has had no cache since
      v3, so regmap treats every register as volatile and the table was
      never consulted. It also listed exactly the registers of
      nvsw_readable_reg(), so adding a cache back would not have kept a
      single register in it. With no cache regmap reads every register
      from the hardware either way, so behaviour is unchanged.
    - Drop the definitions in nvsw.h that no driver in the series uses.
      CURRENT_TEMP_RO and SWITCH_IC_QTY were defined but missing from
      nvsw_readable_reg(), so an attribute over either would have failed
      to read. Patch 3 no longer makes them accessible, so the defines go
      rather than the register map growing. NVSW_REG_MIN, NVSW_NR_NONE and
      37 bit masks, mostly interrupt and aggregation masks, are dropped
      along with them, so the header holds only what nvsw-core and
      nvsw-host-spc6 use.
    - Drop the ASIC2, ASIC3 and ASIC4 health, event and mask register
      definitions, and their entries in nvsw_readable_reg() and
      nvsw_writeable_reg(). Nothing used them, and on SPC6 they are not
      what their names say: 0x2553 to 0x2555 hold the ASIC thermal warning
      and shutdown signals, and 0x2582 and 0x2585 are combined ASIC3 and
      ASIC4 status registers on the four ASIC systems and VR alert
      registers on the air cooled ones. The health fields of all four
      ASICs are packed, two bits each, into NVSW_REG_ASIC1_HEALTH_OFFSET,
      which a comment above the ASIC health masks now says.
    - Correct the commit message, which said that exporting
      nvsw_core_init() and nvsw_core_exit() in the NVSW namespace keeps
      them out of the global symbol table. They are still global exported
      symbols; the namespace only makes modpost and the module loader
      require MODULE_IMPORT_NS("NVSW") in each module that uses them,
      which is what the message now says.
    - Make NVSW_CORE depend on I2C. It selects REGMAP_I2C, which depends
      on I2C, and the core calls devm_regmap_init_i2c() and uses struct
      i2c_client itself. It was only safe because the one driver
      selecting it, nvsw-host-spc6, already depends on I2C.
    Additional fixes added by Felix:
    - Drop the 69 register definitions that no driver in the series
      uses, and their 110 entries in nvsw_readable_reg() and
      nvsw_writeable_reg(). They cover the power good, board, health, VR
      alert, EROT, power button and FRU interrupt groups, the CPLD debug
      LEDs, UART baud, safe BIOS, PWM control, configuration and
      capability registers, the comex aggregation registers, MUX0 and
      MUX2, TACHO11 and TACHO12, and GP4_RO. The register map now holds
      only what the SPC6 driver accesses, and what mlxreg-hotplug needs
      for its status registers. The CPLD part number high bytes and the
      watchdog TLEFT registers stay although no table names them, as
      mlxreg-io reads them as the second byte of the part number
      attributes and mlx-wdt accesses them as the high byte of the type 3
      timeout and time left.
    Issues reported by a local sashiko review, against the above:
    - Keep the registers mlxreg-hotplug programs at probe. The first
      version of the cleanup dropped them too, so mlxreg-hotplug would
      have failed its first write, to the aggregation mask, on any board
      setting hotplug_data. The top and low aggregation registers and
      their masks (0x253a, 0x253b, 0x2540, 0x2541) stay, together with
      the event and mask registers of the status registers in the map:
      ASIC1 health (0x2551, 0x2552), PS_DC_OK (0x2569), fan (0x258a) and
      leakage (0x25b0, 0x25b1). The commit message says what the map
      covers.
    Other:
    - Rebase onto the current platform-drivers-x86 for-next.
    
    v2->v3
    Comments pointed out by Ilpo:
    - Return directly from nvsw_core_init() when
      nvsw_core_mux_topology_init() fails, instead of jumping to a label
      that only does a return.
    Issues reported by the sashiko.dev review:
    - Drop nvsw_core_reg_def. The review pointed out that it was unsorted
      and that its entries never reached the hardware. Neither register
      is relevant on SPC6, so the array is removed rather than fixed,
      which leaves .cache_type, .reg_defaults, .num_reg_defaults and the
      regcache_mark_dirty()/regcache_sync() pair with nothing to do.
    - As a consequence linux/bits.h is no longer included here. The
      GENMASK in the dropped array was its only user in this file.
    Additional fixes added by Felix:
    - Drop NVSW_REG_FU_CAP_OFFSET from nvsw_writeable_reg(). The register
      is read only in hardware, and the only attribute described over it,
      jtag_cap, is 0444, so nothing could reach the write path. Found by
      checking every register in nvsw_writeable_reg() against the CPLD
      register map; it is the only mismatch.
    - Rename the remaining nvsw_core_platform_init_fail label to
      err_mux_topology_exit, matching the err_* labels used elsewhere in
      the file.
    
    v1->v2
    Comments pointed out by Ilpo:
    - Add the direct includes for the macros this file uses instead of
      relying on them arriving transitively: linux/array_size.h,
      linux/bits.h, linux/dev_printk.h, linux/err.h, linux/export.h and
      linux/types.h.
    - Return platform_device_register_resndata() and
      devm_regmap_init_i2c() into a local, so a struct nvsw_core field is
      only ever assigned a valid pointer and never an ERR_PTR.
    - Drop the NULL assignments from the error paths and from
      nvsw_core_platform_exit(), and make the rollback in
      nvsw_core_platform_init() positional.
    Additional fixes added by Felix:
    - Sort the include block.

 drivers/platform/mellanox/Kconfig     |  10 +
 drivers/platform/mellanox/Makefile    |   1 +
 drivers/platform/mellanox/nvsw-core.c | 412 ++++++++++++++++++++++++++
 drivers/platform/mellanox/nvsw.h      | 188 ++++++++++++
 4 files changed, 611 insertions(+)
 create mode 100644 drivers/platform/mellanox/nvsw-core.c
 create mode 100644 drivers/platform/mellanox/nvsw.h

diff --git a/drivers/platform/mellanox/Kconfig b/drivers/platform/mellanox/Kconfig
index e3afbe62c7f6..34deba4670c2 100644
--- a/drivers/platform/mellanox/Kconfig
+++ b/drivers/platform/mellanox/Kconfig
@@ -105,6 +105,16 @@ config MLXBF_PMC
 	  to performance monitoring counters within various blocks in the
 	  Mellanox BlueField SoC via a sysfs interface.
 
+config NVSW_CORE
+	tristate
+	depends on I2C
+	select REGMAP_I2C
+	help
+	  Shared register map setup and platform device creation for the Nvidia
+	  switch CPLD/FPGA drivers. This symbol has no prompt of its own and is
+	  selected by the drivers that need it, which are built as separate
+	  modules against it.
+
 config NVSW_SN2201
 	tristate "Nvidia SN2201 platform driver support"
 	depends on HWMON && I2C
diff --git a/drivers/platform/mellanox/Makefile b/drivers/platform/mellanox/Makefile
index e86723b44c2e..22e40759dd49 100644
--- a/drivers/platform/mellanox/Makefile
+++ b/drivers/platform/mellanox/Makefile
@@ -11,4 +11,5 @@ obj-$(CONFIG_MLXREG_DPU)	+= mlxreg-dpu.o
 obj-$(CONFIG_MLXREG_HOTPLUG)	+= mlxreg-hotplug.o
 obj-$(CONFIG_MLXREG_IO) += mlxreg-io.o
 obj-$(CONFIG_MLXREG_LC) += mlxreg-lc.o
+obj-$(CONFIG_NVSW_CORE) += nvsw-core.o
 obj-$(CONFIG_NVSW_SN2201) += nvsw-sn2201.o
diff --git a/drivers/platform/mellanox/nvsw-core.c b/drivers/platform/mellanox/nvsw-core.c
new file mode 100644
index 000000000000..0475de5d318d
--- /dev/null
+++ b/drivers/platform/mellanox/nvsw-core.c
@@ -0,0 +1,412 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Nvidia switch platform driver
+ *
+ * Copyright (C) 2025-2026 Nvidia Technologies Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/dev_printk.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/export.h>
+#include <linux/gfp_types.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/platform_data/mlxreg.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/types.h>
+
+#include "nvsw.h"
+
+static bool nvsw_writeable_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case NVSW_REG_FIELD_UPGRADE:
+	case NVSW_REG_GP0_OFFSET:
+	case NVSW_REG_GP1_OFFSET:
+	case NVSW_REG_GP7_OFFSET:
+	case NVSW_REG_RESET_GP2_OFFSET:
+	case NVSW_REG_GP4_OFFSET:
+	case NVSW_REG_AGGR_MASK_OFFSET:
+	case NVSW_REG_AGGRLO_MASK_OFFSET:
+	case NVSW_REG_ASIC1_EVENT_OFFSET:
+	case NVSW_REG_ASIC1_MASK_OFFSET:
+	case NVSW_REG_LED1_OFFSET:
+	case NVSW_REG_LED5_OFFSET:
+	case NVSW_REG_LED6_OFFSET:
+	case NVSW_REG_PS_DC_OK_EVENT_OFFSET:
+	case NVSW_REG_PS_DC_OK_MASK_OFFSET:
+	case NVSW_REG_FAN_EVENT_OFFSET:
+	case NVSW_REG_FAN_MASK_OFFSET:
+	case NVSW_REG_LEAK_EVENT_OFFSET:
+	case NVSW_REG_LEAK_MASK_OFFSET:
+	case NVSW_REG_SPI_CHNL_SELECT:
+	case NVSW_REG_WD2_TMR_OFFSET:
+	case NVSW_REG_WD2_TLEFT_OFFSET:
+	case NVSW_REG_WD2_ACT_OFFSET:
+	case NVSW_REG_WD3_TMR_OFFSET:
+	case NVSW_REG_WD3_TLEFT_OFFSET:
+	case NVSW_REG_WD3_ACT_OFFSET:
+	case NVSW_REG_PWM1_OFFSET:
+	case NVSW_REG_MUX1_OFFSET:
+		return true;
+	}
+	return false;
+}
+
+static bool nvsw_readable_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case NVSW_REG_CPLD1_VER_OFFSET:
+	case NVSW_REG_CPLD1_PN_OFFSET:
+	case NVSW_REG_CPLD1_PN1_OFFSET:
+	case NVSW_REG_CPLD2_VER_OFFSET:
+	case NVSW_REG_CPLD2_PN_OFFSET:
+	case NVSW_REG_CPLD2_PN1_OFFSET:
+	case NVSW_REG_CPLD3_VER_OFFSET:
+	case NVSW_REG_CPLD3_PN_OFFSET:
+	case NVSW_REG_CPLD3_PN1_OFFSET:
+	case NVSW_REG_CPLD4_VER_OFFSET:
+	case NVSW_REG_CPLD4_PN_OFFSET:
+	case NVSW_REG_CPLD4_PN1_OFFSET:
+	case NVSW_REG_CPLD7_VER_OFFSET:
+	case NVSW_REG_CPLD6_VER_OFFSET:
+	case NVSW_REG_CPLD6_PN_OFFSET:
+	case NVSW_REG_CPLD6_PN1_OFFSET:
+	case NVSW_REG_CPLD9_VER_OFFSET:
+	case NVSW_REG_CPLD10_PN_OFFSET:
+	case NVSW_REG_CPLD10_PN1_OFFSET:
+	case NVSW_REG_FIELD_UPGRADE:
+	case NVSW_REG_RESET_CAUSE_OFFSET:
+	case NVSW_REG_RESET_CAUSE1_OFFSET:
+	case NVSW_REG_RESET_CAUSE2_OFFSET:
+	case NVSW_REG_LED1_OFFSET:
+	case NVSW_REG_LED5_OFFSET:
+	case NVSW_REG_LED6_OFFSET:
+	case NVSW_REG_CPLD7_PN_OFFSET:
+	case NVSW_REG_CPLD7_PN1_OFFSET:
+	case NVSW_REG_RESET_GP2_OFFSET:
+	case NVSW_REG_GP0_RO_OFFSET:
+	case NVSW_REG_GP0_OFFSET:
+	case NVSW_REG_GP1_OFFSET:
+	case NVSW_REG_GP7_OFFSET:
+	case NVSW_REG_GP4_OFFSET:
+	case NVSW_REG_AGGR_OFFSET:
+	case NVSW_REG_AGGR_MASK_OFFSET:
+	case NVSW_REG_FU_CAP_OFFSET:
+	case NVSW_REG_AGGRLO_OFFSET:
+	case NVSW_REG_AGGRLO_MASK_OFFSET:
+	case NVSW_REG_ASIC1_HEALTH_OFFSET:
+	case NVSW_REG_ASIC1_EVENT_OFFSET:
+	case NVSW_REG_ASIC1_MASK_OFFSET:
+	case NVSW_REG_PS_DC_OK_OFFSET:
+	case NVSW_REG_PS_DC_OK_EVENT_OFFSET:
+	case NVSW_REG_PS_DC_OK_MASK_OFFSET:
+	case NVSW_REG_CPLD8_PN_OFFSET:
+	case NVSW_REG_CPLD8_PN1_OFFSET:
+	case NVSW_REG_CPLD8_VER_OFFSET:
+	case NVSW_REG_FAN_OFFSET:
+	case NVSW_REG_FAN_EVENT_OFFSET:
+	case NVSW_REG_FAN_MASK_OFFSET:
+	case NVSW_REG_CPLD5_VER_OFFSET:
+	case NVSW_REG_CPLD5_PN_OFFSET:
+	case NVSW_REG_CPLD5_PN1_OFFSET:
+	case NVSW_REG_LEAK_OFFSET:
+	case NVSW_REG_LEAK_EVENT_OFFSET:
+	case NVSW_REG_LEAK_MASK_OFFSET:
+	case NVSW_REG_CPLD1_MVER_OFFSET:
+	case NVSW_REG_CPLD2_MVER_OFFSET:
+	case NVSW_REG_CPLD3_MVER_OFFSET:
+	case NVSW_REG_CPLD4_MVER_OFFSET:
+	case NVSW_REG_PWM1_OFFSET:
+	case NVSW_REG_TACHO1_OFFSET:
+	case NVSW_REG_TACHO2_OFFSET:
+	case NVSW_REG_TACHO3_OFFSET:
+	case NVSW_REG_TACHO4_OFFSET:
+	case NVSW_REG_TACHO5_OFFSET:
+	case NVSW_REG_TACHO6_OFFSET:
+	case NVSW_REG_TACHO7_OFFSET:
+	case NVSW_REG_TACHO8_OFFSET:
+	case NVSW_REG_TACHO9_OFFSET:
+	case NVSW_REG_TACHO10_OFFSET:
+	case NVSW_REG_FAN_CAP1_OFFSET:
+	case NVSW_REG_FAN_DRW_CAP_OFFSET:
+	case NVSW_REG_TACHO_SPEED_OFFSET:
+	case NVSW_REG_SPI_CHNL_SELECT:
+	case NVSW_REG_CPLD5_MVER_OFFSET:
+	case NVSW_REG_CPLD9_PN_OFFSET:
+	case NVSW_REG_CPLD9_PN1_OFFSET:
+	case NVSW_REG_CPLD10_VER_OFFSET:
+	case NVSW_REG_WD2_TMR_OFFSET:
+	case NVSW_REG_WD2_TLEFT_OFFSET:
+	case NVSW_REG_WD2_ACT_OFFSET:
+	case NVSW_REG_WD3_TMR_OFFSET:
+	case NVSW_REG_WD3_TLEFT_OFFSET:
+	case NVSW_REG_WD3_ACT_OFFSET:
+	case NVSW_REG_CPLD7_MVER_OFFSET:
+	case NVSW_REG_CPLD8_MVER_OFFSET:
+	case NVSW_REG_CPLD9_MVER_OFFSET:
+	case NVSW_REG_CPLD10_MVER_OFFSET:
+	case NVSW_REG_CPLD6_MVER_OFFSET:
+	case NVSW_REG_MUX1_OFFSET:
+		return true;
+	}
+	return false;
+}
+
+/* Configuration for the register map of a device with 2 bytes address space. */
+static const struct regmap_config nvsw_regmap_i2c_conf = {
+	.reg_bits = 16,
+	.val_bits = 8,
+	.max_register = NVSW_REG_MAX,
+	.writeable_reg = nvsw_writeable_reg,
+	.readable_reg = nvsw_readable_reg,
+};
+
+/*
+ * mlxreg-hotplug updates the items and their data in place, so give it a
+ * fresh copy of both on every initialisation rather than the board's tables.
+ */
+static int nvsw_core_copy_hotplug_data(struct nvsw_core *nvsw_core,
+				       struct mlxreg_core_hotplug_platform_data *hotplug_data)
+{
+	struct mlxreg_core_item *items;
+	int i;
+
+	*hotplug_data = *nvsw_core->hotplug_data;
+	items = devm_kmemdup_array(nvsw_core->dev, hotplug_data->items,
+				   hotplug_data->count, sizeof(*items), GFP_KERNEL);
+	if (!items)
+		return -ENOMEM;
+
+	for (i = 0; i < hotplug_data->count; i++) {
+		items[i].data = devm_kmemdup_array(nvsw_core->dev, items[i].data,
+						   items[i].count,
+						   sizeof(*items[i].data),
+						   GFP_KERNEL);
+		if (!items[i].data)
+			return -ENOMEM;
+	}
+
+	hotplug_data->items = items;
+	hotplug_data->irq = nvsw_core->client->irq;
+	hotplug_data->regmap = nvsw_core->regmap;
+
+	return 0;
+}
+
+static int nvsw_core_platform_init(struct nvsw_core *nvsw_core)
+{
+	struct mlxreg_core_hotplug_platform_data hotplug_data;
+	struct mlxreg_core_platform_data pdata;
+	struct platform_device *pdev;
+	int i, err;
+
+	/* Add registers io access driver. */
+	if (nvsw_core->regio_data) {
+		pdata = *nvsw_core->regio_data;
+		pdata.regmap = nvsw_core->regmap;
+		pdev = platform_device_register_resndata(nvsw_core->dev, "mlxreg-io",
+							 PLATFORM_DEVID_NONE, NULL, 0,
+							 &pdata, sizeof(pdata));
+		if (IS_ERR(pdev)) {
+			dev_err(nvsw_core->dev, "Failed to register mlxreg-io driver\n");
+			return PTR_ERR(pdev);
+		}
+		nvsw_core->regio = pdev;
+	}
+
+	/* Add FAN driver. */
+	if (nvsw_core->fan_data) {
+		pdata = *nvsw_core->fan_data;
+		pdata.regmap = nvsw_core->regmap;
+		pdev = platform_device_register_resndata(nvsw_core->dev, "mlxreg-fan",
+							 PLATFORM_DEVID_NONE, NULL, 0,
+							 &pdata, sizeof(pdata));
+		if (IS_ERR(pdev)) {
+			dev_err(nvsw_core->dev, "Failed to register mlxreg-fan driver\n");
+			err = PTR_ERR(pdev);
+			goto err_unregister_regio;
+		}
+		nvsw_core->fan = pdev;
+	}
+
+	/* Add LED driver. */
+	if (nvsw_core->led_data) {
+		pdata = *nvsw_core->led_data;
+		pdata.regmap = nvsw_core->regmap;
+		pdev = platform_device_register_resndata(nvsw_core->dev, "leds-mlxreg",
+							 PLATFORM_DEVID_NONE, NULL, 0,
+							 &pdata, sizeof(pdata));
+		if (IS_ERR(pdev)) {
+			dev_err(nvsw_core->dev, "Failed to register leds-mlxreg driver\n");
+			err = PTR_ERR(pdev);
+			goto err_unregister_fan;
+		}
+		nvsw_core->led = pdev;
+	}
+
+	/*
+	 * Add hotplug driver. Hotplug events are reported through the interrupt
+	 * of the I2C device the register map is attached to.
+	 */
+	if (nvsw_core->hotplug_data) {
+		if (!nvsw_core->client->irq) {
+			dev_err(nvsw_core->dev,
+				"Hotplug requires an I2C device with an interrupt\n");
+			err = -EINVAL;
+			goto err_unregister_led;
+		}
+		err = nvsw_core_copy_hotplug_data(nvsw_core, &hotplug_data);
+		if (err)
+			goto err_unregister_led;
+		pdev = platform_device_register_resndata(nvsw_core->dev, "mlxreg-hotplug",
+							 PLATFORM_DEVID_NONE, NULL, 0,
+							 &hotplug_data, sizeof(hotplug_data));
+		if (IS_ERR(pdev)) {
+			dev_err(nvsw_core->dev, "Failed to register mlxreg-hotplug driver\n");
+			err = PTR_ERR(pdev);
+			goto err_unregister_led;
+		}
+		nvsw_core->hotplug = pdev;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(nvsw_core->wd_data); i++) {
+		if (!nvsw_core->wd_data[i])
+			continue;
+
+		pdata = *nvsw_core->wd_data[i];
+		pdata.regmap = nvsw_core->regmap;
+		pdev = platform_device_register_resndata(nvsw_core->dev, "mlx-wdt", i,
+							 NULL, 0, &pdata, sizeof(pdata));
+		if (IS_ERR(pdev)) {
+			dev_err(nvsw_core->dev, "Failed to register mlx-wdt driver\n");
+			err = PTR_ERR(pdev);
+			goto err_unregister_wd;
+		}
+		nvsw_core->wd[i] = pdev;
+	}
+
+	return 0;
+
+	/*
+	 * The devices below are optional, so the pointers of those a board
+	 * does not describe stay NULL, which platform_device_unregister()
+	 * accepts.
+	 */
+err_unregister_wd:
+	while (i--)
+		platform_device_unregister(nvsw_core->wd[i]);
+	platform_device_unregister(nvsw_core->hotplug);
+err_unregister_led:
+	platform_device_unregister(nvsw_core->led);
+err_unregister_fan:
+	platform_device_unregister(nvsw_core->fan);
+err_unregister_regio:
+	platform_device_unregister(nvsw_core->regio);
+
+	return err;
+}
+
+static void nvsw_core_platform_exit(struct nvsw_core *nvsw_core)
+{
+	int i;
+
+	for (i = ARRAY_SIZE(nvsw_core->wd) - 1; i >= 0; i--)
+		platform_device_unregister(nvsw_core->wd[i]);
+	platform_device_unregister(nvsw_core->hotplug);
+	platform_device_unregister(nvsw_core->led);
+	platform_device_unregister(nvsw_core->fan);
+	platform_device_unregister(nvsw_core->regio);
+}
+
+static int nvsw_core_mux_topology_init(struct nvsw_core *nvsw_core)
+{
+	if (!nvsw_core->mux_init)
+		return 0;
+
+	return nvsw_core->mux_init(nvsw_core);
+}
+
+static void nvsw_core_mux_topology_exit(struct nvsw_core *nvsw_core)
+{
+	if (nvsw_core->mux_exit)
+		nvsw_core->mux_exit(nvsw_core);
+}
+
+static int nvsw_core_regmap_init(struct nvsw_core *nvsw_core)
+{
+	struct regmap *regmap;
+	int err;
+
+	if (!nvsw_core->client)
+		return -EINVAL;
+
+	regmap = devm_regmap_init_i2c(nvsw_core->client, &nvsw_regmap_i2c_conf);
+	if (IS_ERR(regmap)) {
+		dev_err(nvsw_core->dev, "Failed to create regmap\n");
+		return PTR_ERR(regmap);
+	}
+	nvsw_core->regmap = regmap;
+
+	/* Set registers default values. */
+	if (nvsw_core->set_reg_default) {
+		err = nvsw_core->set_reg_default(nvsw_core->regmap);
+		if (err) {
+			dev_err(nvsw_core->dev, "Failed to set default regmap\n");
+			return err;
+		}
+	}
+
+	return 0;
+}
+
+static void nvsw_core_restore_reg_default(struct nvsw_core *nvsw_core)
+{
+	if (!nvsw_core->restore_reg_default)
+		return;
+
+	if (nvsw_core->restore_reg_default(nvsw_core->regmap))
+		dev_warn(nvsw_core->dev, "Failed to restore default regmap\n");
+}
+
+int nvsw_core_init(struct nvsw_core *nvsw_core)
+{
+	int err;
+
+	err = nvsw_core_regmap_init(nvsw_core);
+	if (err)
+		return err;
+
+	err = nvsw_core_mux_topology_init(nvsw_core);
+	if (err)
+		goto err_restore_reg_default;
+
+	err = nvsw_core_platform_init(nvsw_core);
+	if (err)
+		goto err_mux_topology_exit;
+
+	return 0;
+
+err_mux_topology_exit:
+	nvsw_core_mux_topology_exit(nvsw_core);
+err_restore_reg_default:
+	nvsw_core_restore_reg_default(nvsw_core);
+
+	return err;
+}
+EXPORT_SYMBOL_NS_GPL(nvsw_core_init, "NVSW");
+
+void nvsw_core_exit(struct nvsw_core *nvsw_core)
+{
+	nvsw_core_platform_exit(nvsw_core);
+	nvsw_core_mux_topology_exit(nvsw_core);
+	nvsw_core_restore_reg_default(nvsw_core);
+}
+EXPORT_SYMBOL_NS_GPL(nvsw_core_exit, "NVSW");
+
+MODULE_AUTHOR("Vadim Pasternak <vadimp@nvidia.com>");
+MODULE_DESCRIPTION("Nvidia platform core driver");
+MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/platform/mellanox/nvsw.h b/drivers/platform/mellanox/nvsw.h
new file mode 100644
index 000000000000..f6a06961ff53
--- /dev/null
+++ b/drivers/platform/mellanox/nvsw.h
@@ -0,0 +1,188 @@
+/* SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause) */
+/*
+ * Nvidia switch platform driver
+ *
+ * Copyright (C) 2025-2026 Nvidia Technologies Ltd.
+ */
+
+#ifndef __NVSW_H__
+#define __NVSW_H__
+
+#include <linux/bits.h>
+#include <linux/types.h>
+
+struct device;
+struct i2c_client;
+struct mlxreg_core_hotplug_platform_data;
+struct mlxreg_core_platform_data;
+struct platform_device;
+struct regmap;
+
+/* I2C bus IO offsets */
+#define NVSW_REG_CPLD1_VER_OFFSET	0x2500
+#define NVSW_REG_CPLD2_VER_OFFSET	0x2501
+#define NVSW_REG_CPLD3_VER_OFFSET	0x2502
+#define NVSW_REG_CPLD4_VER_OFFSET	0x2503
+#define NVSW_REG_CPLD1_PN_OFFSET	0x2504
+#define NVSW_REG_CPLD1_PN1_OFFSET	0x2505
+#define NVSW_REG_CPLD2_PN_OFFSET	0x2506
+#define NVSW_REG_CPLD2_PN1_OFFSET	0x2507
+#define NVSW_REG_CPLD3_PN_OFFSET	0x2508
+#define NVSW_REG_CPLD3_PN1_OFFSET	0x2509
+#define NVSW_REG_CPLD4_PN_OFFSET	0x250a
+#define NVSW_REG_CPLD4_PN1_OFFSET	0x250b
+#define NVSW_REG_CPLD7_VER_OFFSET	0x2510
+#define NVSW_REG_RESET_GP2_OFFSET	0x2519
+#define NVSW_REG_RESET_CAUSE_OFFSET	0x251d
+#define NVSW_REG_RESET_CAUSE1_OFFSET	0x251e
+#define NVSW_REG_RESET_CAUSE2_OFFSET	0x251f
+#define NVSW_REG_LED1_OFFSET		0x2520
+#define NVSW_REG_LED5_OFFSET		0x2524
+#define NVSW_REG_LED6_OFFSET		0x2525
+#define NVSW_REG_CPLD7_PN_OFFSET	0x2528
+#define NVSW_REG_CPLD7_PN1_OFFSET	0x2529
+#define NVSW_REG_GP0_RO_OFFSET		0x252a
+#define NVSW_REG_GP0_OFFSET		0x252e
+#define NVSW_REG_GP7_OFFSET		0x252f
+#define NVSW_REG_GP1_OFFSET		0x2530
+#define NVSW_REG_GP4_OFFSET		0x2532
+#define NVSW_REG_FIELD_UPGRADE		0x2534
+#define NVSW_REG_AGGR_OFFSET		0x253a
+#define NVSW_REG_AGGR_MASK_OFFSET	0x253b
+#define NVSW_REG_FU_CAP_OFFSET		0x253c
+#define NVSW_REG_AGGRLO_OFFSET		0x2540
+#define NVSW_REG_AGGRLO_MASK_OFFSET	0x2541
+#define NVSW_REG_ASIC1_HEALTH_OFFSET	0x2550
+#define NVSW_REG_ASIC1_EVENT_OFFSET	0x2551
+#define NVSW_REG_ASIC1_MASK_OFFSET	0x2552
+#define NVSW_REG_PS_DC_OK_OFFSET	0x2567
+#define NVSW_REG_PS_DC_OK_EVENT_OFFSET	0x2568
+#define NVSW_REG_PS_DC_OK_MASK_OFFSET	0x2569
+#define NVSW_REG_CPLD8_PN_OFFSET	0x2573
+#define NVSW_REG_CPLD8_PN1_OFFSET	0x2574
+#define NVSW_REG_CPLD6_VER_OFFSET	0x257c
+#define NVSW_REG_CPLD6_PN_OFFSET	0x257d
+#define NVSW_REG_CPLD6_PN1_OFFSET	0x257e
+#define NVSW_REG_CPLD10_PN_OFFSET	0x2580
+#define NVSW_REG_CPLD10_PN1_OFFSET	0x2581
+#define NVSW_REG_FAN_OFFSET		0x2588
+#define NVSW_REG_FAN_EVENT_OFFSET	0x2589
+#define NVSW_REG_FAN_MASK_OFFSET	0x258a
+#define NVSW_REG_CPLD5_VER_OFFSET	0x258e
+#define NVSW_REG_CPLD5_PN_OFFSET	0x258f
+#define NVSW_REG_CPLD5_PN1_OFFSET	0x2590
+#define NVSW_REG_LEAK_OFFSET		0x25af
+#define NVSW_REG_LEAK_EVENT_OFFSET	0x25b0
+#define NVSW_REG_LEAK_MASK_OFFSET	0x25b1
+#define NVSW_REG_SPI_CHNL_SELECT	0x25c3
+#define NVSW_REG_CPLD5_MVER_OFFSET	0x25c4
+#define NVSW_REG_CPLD8_VER_OFFSET	0x25c8
+#define NVSW_REG_CPLD9_VER_OFFSET	0x25c9
+#define NVSW_REG_CPLD10_VER_OFFSET	0x25ca
+#define NVSW_REG_CPLD9_PN_OFFSET	0x25cb
+#define NVSW_REG_CPLD9_PN1_OFFSET	0x25cc
+#define NVSW_REG_WD2_TMR_OFFSET		0x25cd
+#define NVSW_REG_WD2_TLEFT_OFFSET	0x25ce
+#define NVSW_REG_WD2_ACT_OFFSET		0x25cf
+#define NVSW_REG_WD3_TMR_OFFSET		0x25d1
+#define NVSW_REG_WD3_TLEFT_OFFSET	0x25d2
+#define NVSW_REG_WD3_ACT_OFFSET		0x25d3
+#define NVSW_REG_CPLD7_MVER_OFFSET	0x25d5
+#define NVSW_REG_CPLD8_MVER_OFFSET	0x25d6
+#define NVSW_REG_CPLD9_MVER_OFFSET	0x25d7
+#define NVSW_REG_CPLD10_MVER_OFFSET	0x25d8
+#define NVSW_REG_CPLD6_MVER_OFFSET	0x25d9
+#define NVSW_REG_MUX1_OFFSET		0x25db
+#define NVSW_REG_CPLD1_MVER_OFFSET	0x25de
+#define NVSW_REG_CPLD2_MVER_OFFSET	0x25df
+#define NVSW_REG_CPLD3_MVER_OFFSET	0x25e0
+#define NVSW_REG_CPLD4_MVER_OFFSET	0x25e1
+#define NVSW_REG_PWM1_OFFSET		0x25e3
+#define NVSW_REG_TACHO1_OFFSET		0x25e4
+#define NVSW_REG_TACHO2_OFFSET		0x25e5
+#define NVSW_REG_TACHO3_OFFSET		0x25e6
+#define NVSW_REG_TACHO4_OFFSET		0x25e7
+#define NVSW_REG_TACHO5_OFFSET		0x25e8
+#define NVSW_REG_TACHO6_OFFSET		0x25e9
+#define NVSW_REG_TACHO7_OFFSET		0x25eb
+#define NVSW_REG_TACHO8_OFFSET		0x25ec
+#define NVSW_REG_TACHO9_OFFSET		0x25ed
+#define NVSW_REG_TACHO10_OFFSET		0x25ee
+#define NVSW_REG_FAN_CAP1_OFFSET	0x25f5
+#define NVSW_REG_FAN_DRW_CAP_OFFSET	0x25f7
+#define NVSW_REG_TACHO_SPEED_OFFSET	0x25f8
+#define NVSW_REG_MAX			0x26ff
+
+/*
+ * Health fields of the first to the fourth ASIC, two bits each, all held in
+ * NVSW_REG_ASIC1_HEALTH_OFFSET.
+ */
+#define NVSW_ASIC_MASK			GENMASK(1, 0)
+#define NVSW_ASIC2_MASK			GENMASK(3, 2)
+#define NVSW_ASIC3_MASK			GENMASK(5, 4)
+#define NVSW_ASIC4_MASK			GENMASK(7, 6)
+#define NVSW_LED_LO_NIBBLE_MASK		GENMASK(7, 4)
+#define NVSW_LED_HI_NIBBLE_MASK		GENMASK(3, 0)
+#define NVSW_UART_SEL_MASK		GENMASK(7, 6)
+#define NVSW_FU_CAP_MASK		GENMASK(1, 0)
+#define NVSW_WD_RESET_ACT_MASK		GENMASK(7, 1)
+#define NVSW_WD_FAN_ACT_MASK		(GENMASK(7, 0) & ~BIT(4))
+#define NVSW_WD_TYPE2_TO_MASK		0
+#define NVSW_WD3_DFLT_TIMEOUT		600
+
+#define NVSW_WD_MAX			2
+
+/**
+ * struct nvsw_core - device private data
+ * @dev: device;
+ * @client: I2C client device;
+ * @regmap: device register map;
+ * @regio_data: register access platform data;
+ * @regio: register access device;
+ * @hotplug_data: hotplug platform data;
+ * @hotplug: hotplug device;
+ * @led: led device;
+ * @led_data: led platform data;
+ * @fan: fan device;
+ * @fan_data: fan platform data;
+ * @wd: watchdog devices;
+ * @wd_data: watchdog platform data;
+ * @set_reg_default: board callback writing register defaults, run once from
+ *		     nvsw_core_init() before any device is registered, or NULL;
+ * @restore_reg_default: board callback undoing @set_reg_default, run from
+ *			 nvsw_core_exit() and when nvsw_core_init() fails after
+ *			 @set_reg_default succeeded, or NULL;
+ * @mux_init: board callback creating the I2C mux topology, or NULL. The board
+ *	      keeps track of the devices it creates in its own data;
+ * @mux_exit: board callback removing the I2C mux topology, or NULL;
+ *
+ * nvsw_core_init() does not modify the platform data. Each device is registered
+ * with a copy of it that carries the register map. For hotplug, the items and
+ * their data, which mlxreg-hotplug updates in place, are copied as well. The
+ * other tables of entries are passed to the drivers as they are.
+ */
+struct nvsw_core {
+	struct device *dev;
+	struct i2c_client *client;
+	struct regmap *regmap;
+	const struct mlxreg_core_platform_data *regio_data;
+	struct platform_device *regio;
+	const struct mlxreg_core_hotplug_platform_data *hotplug_data;
+	struct platform_device *hotplug;
+	struct platform_device *led;
+	const struct mlxreg_core_platform_data *led_data;
+	struct platform_device *fan;
+	const struct mlxreg_core_platform_data *fan_data;
+	struct platform_device *wd[NVSW_WD_MAX];
+	const struct mlxreg_core_platform_data *wd_data[NVSW_WD_MAX];
+	int (*set_reg_default)(struct regmap *regmap);
+	int (*restore_reg_default)(struct regmap *regmap);
+	int (*mux_init)(struct nvsw_core *nvsw_core);
+	void (*mux_exit)(struct nvsw_core *nvsw_core);
+};
+
+/* Platform core init/exit functions. */
+int nvsw_core_init(struct nvsw_core *nvsw_core);
+void nvsw_core_exit(struct nvsw_core *nvsw_core);
+
+#endif /* !defined(__NVSW_H__) */
-- 
2.34.1

