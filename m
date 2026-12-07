Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682079;
	b=3jpOVQTIHEKzdXjeqoq/6ln7wwn+qIi5R6fMv7D5uDZt8TRgCgD+c0JnJvmLlvDSU6b4
	 VIDHxAOYBVwJgOeoYTTbPGC4NzHuLMj71HwXE1ZOtoLMy7iNs99IC+lcnC71mUXopmIcb
	 gSnen4yWp/IclGqZwExJdH9k0BKQNlNB2V9zMLT7S/3jeczVZf3t+mB65U2aFua5+P9R8
	 upNva3Ccw3QwQufi9/lvLV9r8N9kabOVVQnvDKN+bP8vE12S9Yh+jBI7xE5SiD8gftuF1
	 FoJHFTkcL5lT+2dxh7i1tonQnlEfvjBpPd3mMwUsRFEiY1F4/T/KZedxbxbtNP3CWtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682079;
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
	bh=dkp6Yq//WtL3IogC1tk9G6PQFIOPTLem/H4bMz3nTcg=;
	b=4RWWw8BMZ6O1FA/EEdEkg3binY/2ewUJ28ZsgxS3XP+11yPTBz+C27SjMDf2Wjjxg4KU
	 J8Yvuc3YR5yDQ5s2VeKYT4FhDzjzK98JrQyRkFx0m3m0G66WiNC3+5AkEEsjrc5poeckR
	 4t1ozLCrtgwG9DfZinttF4L/XGsdgtgNwAmlPdil+Dau9hN7+nqEl8CV0WNPtIqdDTVf+
	 YyOMOZhSmsBnH0VzmLQckStJ9CufvWAxKNVZLFoJvP6mzwPraroIwkTLTbMqrYNsmFuJR
	 OW1idJAyIv/2u8OhuDbjBKW05Co9iEDqVLrWRt0MCEeGguuNlJpAMzdITm24FSriqpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R6rP2SC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010060.outbound.protection.outlook.com [52.101.56.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CD9606A680;
	Mon,  7 Dec 2026 22:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CD9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R6rP2SC5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D/cBcnhorvRfc2qqTRgc9dTjI8zw/bZzuTICiBZbuF/ScApjDlJ1xXHQrSE/gkkH2pN+868ig/Xkg/MWAm/nLtjgu1Itt1UjH5AKeA9p0QrVlfq1EkNVUbDVNCYMiAGJ+gxwb92U2chuW32qF6w/MXQjYeppEdW0sOJxAkYd13dJFFEoONxMdW0Qh44qJB25Zw5AwYqh/Ia28fcGYZes9PbC6dtfPPlC+kYghySbJaWz/pAHF2GzZTe+yu/46jXuxHgKBh5WFCc9CcmEw0bbeW03WB36AjiVL3zcomB7H2ygziFlCa2TLGQzlGfTBF24pstdRwkagt0qhzOW9F4xHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dkp6Yq//WtL3IogC1tk9G6PQFIOPTLem/H4bMz3nTcg=;
 b=krc3NLkbLyIkXOJ7A9Ov0E0gFF3aijcWLDQh3RFC20gI47EJkaXkG+4FI4FJW+jBJaAqxdkmc1CPKH7mbNmjE93I5F4+C2nXma2ODmRJz99DZ1UADAvR//w9b0HdwunpfDJ9jERy71S5s2yw9rJKeIHd7OQITjICisIjYiKIX5McNRJlOslqA6zr+A0BwQ40BI/8Rp/g0ttRIv4tm72waYmPmhve1s6W8IGZ3mUeCsPg+vIve4tI40jkwcSZ7FxiJ0H4oAxLxR5eqn3DB031OuNQSpmqeYuDh4wl/RyF99DrDtJozb7flOJg5WQIKiR3b9kJP+XWEzZIOX2A1OoR4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dkp6Yq//WtL3IogC1tk9G6PQFIOPTLem/H4bMz3nTcg=;
 b=R6rP2SC5nfNfxtiUYciDCSLCI0ArV1KRNNKDdQxaHPWp5nBHgaglCnkSS51Fwg9wHuZWSL6k0GhSYByGAEQKzqHtknmSAAWL+SI04ZSEySTKRCHY8zCSj7Nc1ZvXpEF0tAVbqttlyN/Q22VUmaCPlV0SeBTHa0Y5CsTYnHcVJAkJbAUeHkFbmGNdkiXgkHoy/J8yH1zl0hyuaSuL7sSEdmuqnAWXyP+eDdNJxuvI+sdHUM54zWqw0qOVIhyeCbYdkphuJKNXEPnYP+TUBBnWh/ZanTQEoc7/j8qgrGCSeI2OSOf6ocvasuOt/xb3KpjpXhdaCaCJLoihlfs/ZI0hBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by CY8PR12MB8243.namprd12.prod.outlook.com (2603:10b6:930:78::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:11 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:11 +0000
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
	Brian Mak <bmak@nvidia.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v3 2/9] platform/x86: dell: dcdbas: Add missing kernel-doc descriptions
Date: Mon,  7 Dec 2026 14:19:42 -0800
Message-ID: <20261207221954.74225-3-bmak@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MN0PR12MB5786:EE_|CY8PR12MB8243:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b9ce6c2-d6c7-4bb8-dd7c-08df54b06643
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261102130727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	J68KSNbYeA1JjgBv+EldqSd9LjzvJLXCbE5Ntkmda9WveP3CcwjM47g7REU5ltzydeKCcjObYyUf4STZkIZVE8FTaeEJ20wIxsjp91eB7aqNwmQhbC97pXMzBLPi7WHs7O3T4wWFoIwtLCR4LXJcwMpNcikC3LlZZLsNfI4NKiHVgPxufHq6HAAbMcw/IDwjygkiufZiLgouUW50lvKXlz5LcMVMq+yNerxTmirEBv0PhoDS7G6ZpcxnJdrjIs1823VsQAmVX/uroJjINkUe1IA/M7SARiWbFPLRW0Okbney2gheTErqtTyEg/hYMI5+5ChdzKfHMgsAPeD4Fx7dujpp0a7F9R6DUAvjoduOG3PHwDpgL8Y27ifuhp1j0/hWWHsRS8HlXSzqEaQGL1n0i7GtirjYuty6J2Z7K4DaWUARmvqgUIT0FJRBBFwacRFeBdLlJg00AO3e3m93p5/DUTyNTp0GrwKaCumj8NhbmDLNYmDuyyB3i92HcpZPFlDROlt15by0XRKE+EheQhbj6sirWCPJfrKpNddOYdD6z5MPUAbDj91SO0NveIQGi4ZeZbY7sGZwjpr3RjO7s975YBmy53hbAZNeEEc+wG7Pn5DzvaX0Kj3zdChcHejZ2mW3eJN7W2h5zm5avsV56AsVNQ3av1ZColmt4QvESmNHyu4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?a2xIajinCJ21HI4YtIe/C261IDgUR0McANShz1GhZFXucT4VlKMfYim9m2fU?=
 =?us-ascii?Q?JEOfwRec2+JzUU3uPksa/j6NwZV9xSKVu49wY7CfqT3LlB1selpsDXgQWZ1t?=
 =?us-ascii?Q?mJBjT31RoafRyMLRxYuPBqrhN/0U7mmgJn+qX7ryXErzJmIFzmwctsnQMzyr?=
 =?us-ascii?Q?pKYi8VSec5nbgJMw5Ealxoo0ewzmkYhMnqg5Zy5XDbAElWB1IKWwLHCSOAOD?=
 =?us-ascii?Q?JPrmn4PeXVxfOm2skv8Ez5UqcoMOmrg1O2XbOl5YXgZ+OjpYGp9Oe+mevwVy?=
 =?us-ascii?Q?P+WLCatQ6tiXwU8I0p6z+W6be5DL+cazR0wcEYqnLVV05LtW1euVQudfmzwm?=
 =?us-ascii?Q?flRoKLhwTIzgQAciN6KFa2KMJf04MbQW/agpcIC41a12N6Cuyr61nLdA/H/g?=
 =?us-ascii?Q?C++fyFy/Ook0Z0ClCAf1GmZjyTyXX4SI9zHJ7iN/nLY37Rg16UXtL5WOYLhQ?=
 =?us-ascii?Q?/uH39P8OMuhndzKxiCXfbj3dDGrT/HJ8+RACZjS5fkPpY8QpTc7YF30bZwXd?=
 =?us-ascii?Q?vB8wFgCu3ccJ0jfW8j06Pe7qlt+0cv1X1wD3IF401nlSIZ/mY1UYdehiBl0A?=
 =?us-ascii?Q?xjowzgBLsYOAJT/RIYeSml1f0HlFlkislRuaEnrufRS52q6A54YzEmI4cd2w?=
 =?us-ascii?Q?Qhi2UERoqKkZZkWF6VOo+ryEqmRy9NfpU52Gyqj7Bm6YdDNHP8Ltbul6FAB7?=
 =?us-ascii?Q?1+K1Cv//niaTzx+vx+RsKdi34qwNG6f7l4RgDfRftNvooIgqSebQf9ms5qiN?=
 =?us-ascii?Q?Be1mPjTG3fCWK0XkxFeuoSl7Mk2ggy2poFGjxQCvYY43ebF3Pyzjah1iCr2U?=
 =?us-ascii?Q?f+LBiWCGuBHhUva/ZcSHqK7WY8D9sfinjnSr45N7YKnP3+Ueb5LFsI5PnBvq?=
 =?us-ascii?Q?eGEd42BROSzXAqNuz+KkPrjZ/NH3OtbToJq3X3HxnbgWw+L3RCtzUz93yaGg?=
 =?us-ascii?Q?VVD+61QAv5wg+ogZuibMTEGIlx3fZhIihovcCAPL+qrMO+1oeR+VE60MRULZ?=
 =?us-ascii?Q?kdkfbPLWy5IHYiQEdho4g0mgJaGJ9GSiN8ta+o90pOYTU3eAmlSWQ9DMCv2j?=
 =?us-ascii?Q?hotmXPb+ZKs7OZx4P89GPJFzg5CxcbPngagPGAjK4iLbJwj3uTluo6aNUeIS?=
 =?us-ascii?Q?XLsl80WgkOWS+6cwf2nc5Run7P5N7wRMzYPJ9RfVpWZQ4o3qXadXmIUsdiK0?=
 =?us-ascii?Q?c9SHqcvvv2ADjtUVc17BXTIV/DFqvaRbzlcYXURErUmuL+rVf3NtR1F0SbwT?=
 =?us-ascii?Q?z17YxVU9ZEX9GXErsdThGfSMr2rroioyXVy9JO8wmBwE2lHyx0GksaMEKtuM?=
 =?us-ascii?Q?gqrP4n8M24ZXZ8fNPYpjBgV93wHq3tRT3MESve0iNrTHTjDpuLit3EZ9ZWOb?=
 =?us-ascii?Q?2OnkpS6s0h1ajASrbDAOIgoug9zzfIG23rJ7vaLO+2JEd/BxdsSBF2O0tGV6?=
 =?us-ascii?Q?ivS5PAnlbwITydHECMU6DKeTgGawOGGFRwxWZiuULdRMyVQl4J+sTA8huDRT?=
 =?us-ascii?Q?RfFBKZi/Obn82wC4Yc9a0m9pxR73RINUCpfDp1Doa8nigGfMLVIF3eZVuxi8?=
 =?us-ascii?Q?W7WInTLGRw/VdxVG/a4SusDy3zDoCXMJkzCrFPk8Xj8zRLbWnoSobFGK3MQG?=
 =?us-ascii?Q?7zdERBYNQYkDxs61sQ35MSE6beND0OpUzSohOw3kb5J1yXeO0TFyT5OsJVNj?=
 =?us-ascii?Q?5F1LC5K+gZBM+Og/0q2XbVV9mxw+aHJjiN2dspHcXUQUagqL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b9ce6c2-d6c7-4bb8-dd7c-08df54b06643
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:11.7962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LPtdesx3BGXf6xhcaDo+6BI5woyf6gD1ROsc4JpljTOjQtZ+LSbqoTbMGY4sh92J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8243

Several kernel-doc comments in dcdbas are missing descriptions for
their function parameters, which causes kernel-doc warnings in W=1
builds:

  function parameter 'size' not described in 'smi_data_buf_realloc'
  function parameter 'smi_cmd' not described in 'dcdbas_smi_request'
  function parameter 'dev' not described in 'smi_request_store'
  ...
  function parameter 'nb' not described in 'dcdbas_reboot_notify'

Add the missing parameter descriptions and a short description for
smi_request_store(), which had none.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611211817.BLHa92e0-lkp@intel.com/
Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 drivers/platform/x86/dell/dcdbas.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/dell/dcdbas.c b/drivers/platform/x86/dell/dcdbas.c
index 678f44252a45..62bff0aaba11 100644
--- a/drivers/platform/x86/dell/dcdbas.c
+++ b/drivers/platform/x86/dell/dcdbas.c
@@ -99,6 +99,7 @@ static void smi_data_buf_free(void)
 
 /**
  * smi_data_buf_realloc: grow SMI data buffer if needed
+ * @size: minimum required buffer size in bytes
  */
 static int smi_data_buf_realloc(unsigned long size)
 {
@@ -278,6 +279,7 @@ static int raise_smi(void *par)
 }
 /**
  * dcdbas_smi_request: generate SMI request
+ * @smi_cmd: SMI command to issue
  *
  * Called with smi_data_lock.
  */
@@ -301,7 +303,11 @@ int dcdbas_smi_request(struct smi_cmd *smi_cmd)
 EXPORT_SYMBOL(dcdbas_smi_request);
 
 /**
- * smi_request_store:
+ * smi_request_store: handle a write to the smi_request sysfs attribute
+ * @dev: device the attribute belongs to
+ * @attr: device attribute being written
+ * @buf: value written by userspace
+ * @count: number of bytes in @buf
  *
  * The valid values are:
  * 0: zero SMI data buffer
@@ -610,6 +616,9 @@ static int dcdbas_check_wsmt(void)
 
 /**
  * dcdbas_reboot_notify: handle reboot notification for host control
+ * @nb: notifier block
+ * @code: reboot event (SYS_DOWN, SYS_HALT or SYS_POWER_OFF)
+ * @unused: unused
  */
 static int dcdbas_reboot_notify(struct notifier_block *nb, unsigned long code,
 				void *unused)
-- 
2.53.0

