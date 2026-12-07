Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682091;
	b=4BqLDhk1Kc07a7Rm/nhBLP7giUlgBHU3h6NevJQHKN3KoBibYOq5EpRdBT9NoEyR27Gl
	 E69lKUfNvWYxhC92lk11gGcQz+fQ8gzS2h2CbNZhkq3YVZJfnNvFoQgylpa/T8o+BVlL1
	 4t8Leo6CloCFwngE2Bj3YvIKeT6xnvFTITKmAGojE7Yne9qA002pFTZFu4JNhECY/6CsZ
	 As2Qugez/ydbnf5Q3Wdyoc87PTb15ZNkMQX7+nkOaLJZEAAuNT/dfQne/+NFAboOiEIwG
	 dRZRALu88kS+4PLDTUvWwnPQ/Mdb6qIDH4UgiMEobkPn7r++bBlWnmf8H1e3weFOu3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682091;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wc+wYeFULRJcDkUkV/MTfHvvCKM1JJbN9cM3vZ846hs=;
	b=eyY9edgN1cOs69g2qm0BV46VkCLhVVHvxa0XC7jOKbpK7GbuxEqwVddCkpXiBBzWDfTW
	 GRwY08XP26+6eko8T+NHk1zyHcfJ9SqINl9YaO+z4STfE/9YXyCWY56cjOXZQWoVAawHo
	 B5lJDzrpJ8g4Fh+MRGL0nYwntcscVu52HrUEtCgFP3yQxdtsWxArUGNm1vG8WYnG1iYJS
	 cZb1FnjV7zz4hRfWId/o0PCfHsacfART+wyXtGUTgdDdIpguvtf2wOe7wp4FZOjtGJqh0
	 y2wpJAQ51hkYFU6Aj1DLPJwftTeRw0GR+WbhFCLEK+qLTc3DKZnVkYimU4uzDHYKuWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="D+5xloV/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8065D606A696;
	Mon,  7 Dec 2026 22:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8065D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D+5xloV/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fyHQTGdeHmffri3gQdiUE5KgUjo0tip93WKaeo5NxbdQe7zeELKsLbl5tKOaehzIlv03NXXdAwc/PPtPdAQKm9rDXeeCgMgvNjnYVupWOFpM+cNPv/o+s0Gp2KhzO9gQpYb5vXRGdKxsqabMWAWFfq5p8jSU3T6gAcbY/EfhqkO0jVZ8yTJBvTt6AvNHBHG0fABD96X890iFbIvMnAcaGHT4TsC81oP5KHkWsymIcUIwVorJsMBHlte/++jyoHOKCcN8ihP9WG7Gj2LA4xbWoowA4SrRV2T9FjscfS/VNeOOqBKlFawz+GrKpT0otbHNq2wHE3WlDYgWxBHyVospPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wc+wYeFULRJcDkUkV/MTfHvvCKM1JJbN9cM3vZ846hs=;
 b=OUMOvaTlV6enh4thsW3V8V+c4LCLJ0tY9EebsnES/1pMGIVqlpFKCLWk7tkXZSpcEir3gGkwGPqVW9DsNgE7NBqsRywSck+DvW6nQWJY9RCmQby4u08WMUJrKIU58KHT6scffe6vzyqzjSIOfdLUnLLz4kee4eBHw0UWObc2/cdQauKAqEPgQGPL4fLXxVtIcwZWPPvFTJfKAv3V76yDhpxhdm+UrrWUS66c3vC1RtOuslBAFpUon0ipRVxPLKagG/U/5bHVqq2uyBViMNXv21m6ENfVUsjb0wjxjvtRk7K0N01zDVTwFmJMuAU7FSZzcR88IZMBwO/7TeHw4hdHUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wc+wYeFULRJcDkUkV/MTfHvvCKM1JJbN9cM3vZ846hs=;
 b=D+5xloV/20d8YpgmbXxetzGqQW90A5dg0fsnSe6/5JmsQoga7hbXv3A999oZVxOuPfHLE8E8GauDMcjsAM/te59wWKYj7W5B7wADVy0/RfL033iZoxKONbThrob5JmAk58Jzwree8msQP4JVSp+QbHicEv0f6yNer9HZTPIlQ6WmF2vT+AgPXm1mrWFuQqmYJscTMi0YtjaRzorilOFm7owdjCqaWbIhU5OH6GHuDxLzrx0nBx2Vm1ILx0Re+66mpgZTtdlBG6qXx93etivdZU/Gb/CUdEbfTEeIQtjKwbutBveH54Gse4J1koaoZu+DQ69kdH+yHGVN/GGOeyxtCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by SA3PR12MB991115.namprd12.prod.outlook.com (2603:10b6:806:515::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:27 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:27 +0000
From: Brian Mak <bmak@nvidia.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	Kurt Borja <kuurtb@gmail.com>,
	Stuart Hayes <stuart.w.hayes@gmail.com>,
	Matthew Garrett <mjg59@srcf.ucam.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lyndon Sanche <lsanche@lyndeno.ca>,
	Armin Wolf <W_Armin@gmx.de>,
	Prasanth Ksr <prasanth.ksr@dell.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	platform-driver-x86@vger.kernel.org,
	Dell.Client.Kernel@dell.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <bmak@nvidia.com>
Subject: [PATCH v3 8/9] platform: dell: pc: Return -ENODEV if SMBIOS replies are too short
Date: Mon,  7 Dec 2026 14:19:48 -0800
Message-ID: <20261207221954.74225-9-bmak@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207221954.74225-1-bmak@nvidia.com>
References: <20261207221954.74225-1-bmak@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0027.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::37) To MN0PR12MB5786.namprd12.prod.outlook.com
 (2603:10b6:208:375::13)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN0PR12MB5786:EE_|SA3PR12MB991115:EE_
X-MS-Office365-Filtering-Correlation-Id: ecfe4cb0-8daa-4a17-11a4-08df54b06fa6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	meV32ok4r3DHm1y74LtVG01FYWauygpRJoiE63VxmJpKZz+8HrEo9h/3B8UxgCxOFYu62suKfHh6TYc4ppLYfYCg91Ls7c9WYiWxEuo8ZrwUVQgDZyIrmrX3g0kA1g349nTpBPbaSEVZnS9mL7R1DjY4twOIw2h2I/4xNFZac6388Pn2eWHapdTHAASUJyEtl6FU0UYXgEhOECniWfWnfVJac9QG5L+10zoY8fqPH9fbjn+6lJjD5OQWI0n7AqvbPQRX4bL7WKv9wLklZgcU1YV5hidfHBPHqI+L/drW64B3XpREyqjdRh3dqkaFpfxJNv798KW3nvxcgSmqJALYC1HqkP1a2jsuoF68RNxCE4m+hmPERiA+NgR1erf0UrJem6bsB0gYJFR4iH0ty/7i914YG7FgNJhhW31VV4NjTk8gABs/653lTa7P+IV9v21TNRgM/7Q5YZENtQsWKZClT9St6iHtfNCBEFAspAOxPzPYa9hMjBK1KCZTLxMMULthbIFyNSeh7zrkX6Ndb586+bPxjmWSgQeAKa+BcuXyCD4offd74JNWnSEiw12bkZDmhGnC7OMWUm7zR8WWz7he2kcsbhO76OauSsEYZJNV0Ba3Ny2+bgE/L9eo6vGII4fBrdqEWtMo+b0nxfS2XVanXGKmO7zszCiOzwHG0FxPyGY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0O0RPj0FA/DnY4Q5j8GHNkMi4Vj2O6+x+zKVwYan1Ym5k6o1MUsBRKcYKxPB?=
 =?us-ascii?Q?5coJX3sWd/HzCDdD1yugqU+b4SEdbR4V7U47O+Nc3aH9s7eT1Hg+HJLiayTR?=
 =?us-ascii?Q?x2lOT9A8AsFBqwi02WBO4KofEL0KZkha5nI9BUkRlGPVf1x6ZF2fanNIBnfY?=
 =?us-ascii?Q?waQh/dlwy1coZ/UTomrF9WgEKLmb9AsCJIofddx75M/kTAESqSfjjB5mtR4r?=
 =?us-ascii?Q?VEWW3tAB+XqKuin39ou1Roc+GkLUI4ZueVZHYkaCG1FarTa9BgpvE2PRzLKm?=
 =?us-ascii?Q?zjEHpg71/XgD+VmmUapTfe0RDA8mrsB4CmdG65dnMmcbSF+MtWHc1rZRA/Rx?=
 =?us-ascii?Q?7SMwJx//Xa30Q52MDpncJBzmTwLB8VTSzm6FrZDogpFEoU1kCpNNgX82+hr1?=
 =?us-ascii?Q?cT7vE2NnLeVpWyC9+5dxuMd+BPJPDqZbinsCFU8zyh/7rcVvIkw1daWgOb2F?=
 =?us-ascii?Q?XEY4WVfE7LWVi6Z7tGg0w2io9mAB87S+8kqlMiVAiwPTPnStBztWcXLTOswG?=
 =?us-ascii?Q?bsEKJMGEwiBwAAUym4+v/cGkCDn02YJpx4mJoM3IZC+61Bu7SVkC7rbip3jg?=
 =?us-ascii?Q?A/KQ8FSNkBE69U6KjqKadxfnyEbug43eFAHm4JWjevZp7MCLu7iW6Yfi/NR/?=
 =?us-ascii?Q?vSwGphasI06NVS7Kf8zGkw2L4Mm+fPF3TY/Z13Kykdi+5TyEsUA26RGdSyiU?=
 =?us-ascii?Q?wKLQqoAuukkptmah+4tdrbdYGDX1542pYGX731/Dg+QzKJT+T2+uVzQdfjYM?=
 =?us-ascii?Q?U+0XSEAkuJG9cKFPZ217Bo+m5XmPR8iecpcN8J7Tynl7gFQv8R2YVywrzX0J?=
 =?us-ascii?Q?kY079ZSPJG23yhO2/Fd+luRA3fJHHPk9wpG6Hw9ND71fk3eRHpXZ8VmWHTVw?=
 =?us-ascii?Q?8VseYA5cwaO0MQJLZavmETV/0H14M7I1xY0qlnCtfh0bES06B+DcAOwzrabI?=
 =?us-ascii?Q?PVPWoE+7S8/+izXAS74jgwf7kK9LtJIxFqw9fi7uR9VCRd9YioXH95FRc4XC?=
 =?us-ascii?Q?slFHGGUU6cB9XDR7EGV+GcEgGEN4/MoFin2LzKxLmODycqgM16Rw8Da470mq?=
 =?us-ascii?Q?P7qWRgqkWwEVqET2OsZvkD2SiyG+v+Ak2CpgXjq2/crWgSWrxc36F6g1YlT5?=
 =?us-ascii?Q?sMA9qRjquRXzdBaP/CwioNS/Qlg5TpaVzXC/U3oxyycGMln04mgLNj3JyTEq?=
 =?us-ascii?Q?mxjQ2RW20szljtBmknT4fpxkz+Zkd2lH15Ae2oHci4HTlNnq0KGvI8Gvk1NC?=
 =?us-ascii?Q?n3KBIjsLPDpH8IGpFlkjv9zQz/g0hqdecDIqvAPGTFsBezX0uNF/KZXPzNha?=
 =?us-ascii?Q?tfkG8zkkuAvWxqIYBiKPChK/RwejUv8yyIeT6HytrTFzNzJnmfYeuSMC355C?=
 =?us-ascii?Q?G3sJNAwxbGT7ZCkPd3nTYy1MdWiXwKjQQGkQjuo+5u3rVN/KHcaSBYf69bFn?=
 =?us-ascii?Q?4PWfBVgOsXNUVMeXZaXD+uaRg/GqiNf8MS0WPTbS9TaKnPD7GHpZIfjGSm58?=
 =?us-ascii?Q?l/pr1e8QwvfgTjnOySLOSRHl3CSV1k6a1UBtE+3iP0tBZtyIQFrZJDlY/tgx?=
 =?us-ascii?Q?AAz2hKuA07zu3b9WYFlxbkpjtala8h0R9eTIzECMR1CKyqHOq0LZCHzQe352?=
 =?us-ascii?Q?r0W00+ZOtanedZ1bGnlEOg/rRepMz/7XI3C/toaawQZ8czqvd0Zz/2W/yiLv?=
 =?us-ascii?Q?NwjCTQ2dQOQOstAcsfhttQXz4bNs1/Xp+u+UGpkj8RzAQobGgvReYOWZsQf1?=
 =?us-ascii?Q?FE7Nd5VzGg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecfe4cb0-8daa-4a17-11a4-08df54b06fa6
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:27.6511
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PE6R1VJq7IaDZj2Vsdj8Q2DGNScr+4kK2gCcR8E2lLQ+FHSgddHyEQItiwQ9qiX1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB991115

Since commit 6f918e3d95c9 ("platform/x86: dell-smbios-wmi: Use new
buffer-based WMI API"), SMBIOS calls fail with -ENODATA when the
firmware's reply is shorter than the request buffer, as on the Dell
XPS 16 Creator Edition. dell-pc then fails to probe with -ENODATA.

Return -ENODEV instead, so an error doesn't get logged.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 drivers/platform/dell/dell-pc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/dell/dell-pc.c b/drivers/platform/dell/dell-pc.c
index becdd9aaef29..f8a265172fb8 100644
--- a/drivers/platform/dell/dell-pc.c
+++ b/drivers/platform/dell/dell-pc.c
@@ -264,6 +264,8 @@ static int dell_pc_faux_probe(struct faux_device *fdev)
 		return -ENODEV;
 
 	ret = thermal_get_supported_modes(&supported_modes);
+	if (ret == -ENODATA) /* -ENODATA if SMBIOS call reply fails validation */
+		return -ENODEV;
 	if (ret < 0)
 		return ret;
 
-- 
2.53.0

