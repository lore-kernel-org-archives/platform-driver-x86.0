Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796013130;
	b=C8svva0UFvbYjxdAvIXO5Wk/Y3dZUhYCf55/uQJXo7ADgW0/ZsATkULWlyqFQUw8vw1P
	 M9vg6acO4QXuNWGDT3xTJK76j5DOJaU9NxKo/kXmQArFzxMTGUthQDXsMGC8WFHqdf9w2
	 Tjt1I/UaWCqIEx4g1Bqsh3VMBviWiEaSgCy55i2va9a1SXznLK11H0IYvCp/8+tag+SQ1
	 ZJUnrkNQfqjdLIVZNFs9FvlHy4zg4l96UnR4NgNlcoLmitjx35A7OkGxNP+xT3W+3Fbzd
	 IWlXfuZmQaE4SKahI4YaShnoezPkmPLrpRYwGksl7HuKvr+D4QWoKS0Kayy9HLF4DLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013130;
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
	bh=MjEmjUMgEEwQWChlCPqAZjBfEvmCSqbuGVqakmp41Hs=;
	b=K8Jx8kiiUDdMZB6wRjsY68POLCXArDccNIcp6AqUtlN8X/XKuacnJl/t4BLJn01FEo61
	 WJCPDwllaabD3VwWThNeDpbD7agMP3bmHF6WgvOLHE8vCgxGTAnBEV12EZNnVZBfi+qXd
	 vgstlaHWjonJyY7ZQB2KU9OsqXRVEzCncTZDO9jJ59xwcSPM+e6zy/VLEZf5Tv3n79FrD
	 i1nl3bH8kzUs6dRFDUYWhM7zJ+RAOlTUX5cHsNOjkl9JrQl33MN4YDB+bI78l4QGuj6Ss
	 0rDJUSGB/j6T0ZJAHQUs7BNvUEdFCjxXmqwtDnpeNbql2fsOmaAYCR7Qr+msTSwRGuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Oa/ciDON";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012003.outbound.protection.outlook.com [52.101.53.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B254B606A32A;
	Mon, 30 Nov 2026 04:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B254B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Oa/ciDON
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lvl4SV0mNTNgglnpS8+0SX7rRBGjPn25XiCxZyNlMar5QlgJ0AX4FiMrvEaF46sg6d1mhFm0OWS1lLEMyneTQUDMqDR/i8C3A8fgILZPHNK8v0gRVdcs/69bHIRit+HZP03AeCJYcZSiOlH3VuQInLeDbkP2kloDe1QmpQCgp4pPTEWN4lAIOlbVwKbUlWm3seYn6sOlCr/LbOvLqdmAoz3iZoN8+vy0rlWq9XN0BZ5Xrx/0yj9o+vB/v/rDBJ8yssT7xQi/XeTWg/QNigqlCl+QcfaO7OjC21ZM6CTcfTde6ko8DAcjEUdWZrFOy6pJ1f4Wa53pcAlfKbXly2rNoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MjEmjUMgEEwQWChlCPqAZjBfEvmCSqbuGVqakmp41Hs=;
 b=RJ4fEjCJhEgtJ7+A4yLrSPxNZQ7Q4uGK9X5ifalUmWR4o1PSN4TjGXfOvFhVIT/CTjNLN/q4v52klpnG2w6wbSHfz2yCdDq4jvq38nq54UXJYSMUEzR9HaRdZliXjjisTaYUd1a8Lbi4k2qkUmvtLSLZrJmLc6CJKbbV1gXuwk5/52ACt+bZnmAcHxz2rx6mkF8aK3rTLKktHWRfiq0nC9R6MLQifoiLtWm5YluyZb3/L0XGoeJQhHJNXm0F8W4c510HZnv9mygxF9woLQFLd/FTiDZCxr6vp5YnOWTzSZGvFDobSuqu624VaEIlaJUkI9RYCzaALoytB2YsJHCIFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MjEmjUMgEEwQWChlCPqAZjBfEvmCSqbuGVqakmp41Hs=;
 b=Oa/ciDONotIYfn25nXCOOnJOxafklrYEsBhi43oXd6SPk5dAybZukpAacZ0+bjm4C0byH+3GjLvhRteg4/m7rpc/PI9mbM4SE5pEHHK7rxoQ+IyuDRtLIPEn8vaHm1r/QHvxROxPzn5am7DgS87uwfVEM6SiOXNoqT2WgPjK5hCCp+RB+yZvqYLJ/8nU8NRA056aB8Dh6GHYhRVaKSM8g2nXKe4h1AfCIp3mf7DdWOJhfv91A3ILVgRotKlpR83VnqjVJAAvRf7yX9CIqyJIyzAK4/x686Uj3a8kdHGH2b9sViKh43pxTXRJDVRscoTHDtemBR7I+OsBTzyZEzW5eA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5102.namprd12.prod.outlook.com (2603:10b6:5:391::21)
 by SN7PR12MB8436.namprd12.prod.outlook.com (2603:10b6:806:2e3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 04:32:06 +0000
Received: from DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4]) by DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:32:06 +0000
From: David Cemin <dcemin@nvidia.com>
To: Rong Zhang <i@rong.moe>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Jackie Dong <xy-jackie@139.com>,
	Marco Giunta <marco_giunta@outlook.it>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] platform: lenovo: wmi-fn-keys: ignore the keyboard backlight level events
Date: Sun, 29 Nov 2026 20:31:58 -0800
Message-ID: <20261130043200.758423-2-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2066ef36b62fa875914753b43124e668d8de47ea.camel@rong.moe>
References: <20261119022719.3089229-1-dcemin@nvidia.com> <20261121033322.974635-1-dcemin@nvidia.com> <20261121033322.974635-4-dcemin@nvidia.com> <2066ef36b62fa875914753b43124e668d8de47ea.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0021.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::26) To DM4PR12MB5102.namprd12.prod.outlook.com
 (2603:10b6:5:391::21)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5102:EE_|SN7PR12MB8436:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e551858-5fa6-4c95-8d9f-08df4e9ae380
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Kyp3nqlaPifWS5YqrLQf9MR0AzE55jQ/X4pg3NlZcXUU7DOpL9ZlT2IAtYgdCVgJt6hzSzroHadAj2BX7SMTDyxjW96fIEDQqZApLVew+GXzpz1ucrbRo/tDbf7nUMEjk2raPi8yBIhf0gbYF6WsEPbjVmWDJcuEkehtUKnWZUkVPD9dHhA389/It8PjrBdPZJLed7nkTNtC9eFeNmQGfqAVpNCig63MMVxj93ZN79dTNlMsJ3DyLieShou9Jm6bp5U14qyTlJ+xoO9bAR5ULTUv0aflJdprQGqwoRTceQipeKEoIoCV5jfDhhZ52l2/zW7uCMQYjSVLFN8xuI3NczNDBi9LHV5Zg9jwArnJRi5UpuV0LtP5ykF6graq8QkSe9jIJ80ePAYHgdVKSLkoRUkunQlTR8YL4wUGmJF6lbZzLAugqnx+6383+HDpagiBs2pcBUupGOu7TJ8rIJ5eTP9mLLBE/9Sx1c2vZKjpP5BSA5fVO4BG8F2d5af26t7rZKn9erMA5/C+YNMoA+fBavkZvJAXj0ioOjPWeGOeETzE44OXSY2aWQo+rMTBCtICprT9+Lf0xXZC93zorIVB2culGmddu0n5lGFOItQJyob+O32w8uSk5NKrAvDaBzcFb+UQXO0gaaF7FgFdtgDTkaKcjOtEnnQwTpSf1cPQXC4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5102.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CJ4wW46kfwG8bjF3O1YpmSzPdbaK+JBhd5xvmk9sVDrmlZXDgCLtCIow1ZkK?=
 =?us-ascii?Q?nBQS+fRM0rhGp+PjPbtRroarUoVz9pVjOJko6W0i9Eh8mbRLLSkPZk8TtQpI?=
 =?us-ascii?Q?lJTI0qai7Stg77a/l37u9k8xGg44xEeYsHYHfwudZV4cFBCpcothwv/Fd+Ti?=
 =?us-ascii?Q?DTt1TAy88PhS081wjEr/ZRVRR/RDf0hihS6SXndgu4K44Pzm9VHhMqZhjVD1?=
 =?us-ascii?Q?MbX9YPNuuD19X84xP9oGv429Rsl38sZaIZe688jtTsvaEHa2jgrdHuO8Myei?=
 =?us-ascii?Q?2DlR8JMIvu2VwBEvPxaB/vylYcxhDu41NmTu6db2P1ybjGwfMdjLwXiDdxeu?=
 =?us-ascii?Q?PRl7xCpRS2HHwiD8js9yQ8+Y9Hc6DN3T6gWbPGawOEGkHdRYKFdacXpTWLGC?=
 =?us-ascii?Q?n975wpzWc74PAGfysZbfnI+NcVQh5HBkBBAetceX1nsKIpXiA6K5feE1UYTT?=
 =?us-ascii?Q?uYSjiBYomHWoZF7/qxTfqnat9f53vRULUVIkOp9ZMpRGzf+t4JTZitHiSe2o?=
 =?us-ascii?Q?/Vv0HLme0ZzhSYlgpuAeJDr4D2OZPMhs9cn2Cv7RswdoMrPkQ5wrRw8YuQf7?=
 =?us-ascii?Q?dGOjnpifnVuvSL5oNsfIPaGhXrijshOwGnVOB1ueL5s0bCWPmli1K4q6qPxR?=
 =?us-ascii?Q?Q3cehMTF3QPP/mSOwWU/M1WVa1SlBzbqQ0T4wsFW7v/jAzZNF2X3e9Y7Y/CN?=
 =?us-ascii?Q?nV6aHoX/fXWipyg6j1BFx6pkfDsSeAO3H1Ui+VXz6BhoTpAAxCWeRGP8DzWJ?=
 =?us-ascii?Q?AdrVkupGpPPh/dCsT+w9L2OA9wg69Egg8vkAHKpMLMebjiRhnCBkdZYtesSI?=
 =?us-ascii?Q?0nR4gC1UlFQVOiPm59/q7oujKxlXxZWcxPkOiT3TyFVs5gITQqxFrVaCYXZm?=
 =?us-ascii?Q?jzp23xtxuaBBaiQTrqwFEaZnN+kQ5JGdvdLYRJuqeZ3V5WCCWSHGv7i8OSRP?=
 =?us-ascii?Q?UhXYuDPf7drW5dZEeq4nV8lf2Q3d5jwBcM5bebtsfpC5NfyVW6noid8gwhyh?=
 =?us-ascii?Q?1XbldrC6YB7+1Rr9QkfZOqcPyLNfLw9M7J0IhRNkqHT44BAZZnyHAwSWV4Go?=
 =?us-ascii?Q?w/pneWSHh1VivPjSrCRJQyJ5hYwTj4TWZgy0lpaOedkS5YXNksbBXrFm6mgU?=
 =?us-ascii?Q?38/So+Na0+kNnDAM53UtJKnr449wQX9+FgikpHlon0fNrBMf37KKybE7gHSr?=
 =?us-ascii?Q?2uF/GStI7E7lcUxo4xdAjGoU6TMQnpfsr3uIYzfBGMCJ2CwPy9UkSereubUm?=
 =?us-ascii?Q?u43xEYQBtiruypS68Ob+NEtnuuzfq/haRMPA9YsDCDGblvxm1XqBwy9SZKt1?=
 =?us-ascii?Q?uDdrUjIDr41U4BHO8EGdVvryK29GggVSsG7OfVVbKOexsit6cdU9f4TJZDS4?=
 =?us-ascii?Q?vuRk62Zi5Oys2vf9YRVtkKmn8qFC0tQ3eQwAynaHZsZFXiEtMz0R4ycWp0ho?=
 =?us-ascii?Q?18MqWWyxEq3yzi4RnH8Cfb+wRBkNoATXW9H9VdiVAuhhucqW7L5UUs1VSdkD?=
 =?us-ascii?Q?qI9hZajai63hs8E5OdFuVDH6/QYpvWq1DR4eF+k6Fba8QJf3gbKv3Q0rlRei?=
 =?us-ascii?Q?KgnD58K122cUKVE6GmMBTnI4t1ztE+EsSCx5SWpvWc9DR76B59nBmaaRzTF+?=
 =?us-ascii?Q?ldNJ1Z5Ro+yL4oR9ZaY+w/DmJO5nAFAS6Bt7Jz2VHLNGeDZnFu2TWK9U38qQ?=
 =?us-ascii?Q?u+gvwn/A93/d/arDEOeX69LuGb1f4pb5VPH3OJ7rhBPVy4HTn7vMnGJ/ASxn?=
 =?us-ascii?Q?2XtgRY9QKQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e551858-5fa6-4c95-8d9f-08df4e9ae380
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5102.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:32:05.9722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EGEIQ7xGOtRuv9yEEOXQqCvwhszTk4SSp1pUh6znaSZyLTrWGN68zRPCP7Ih/151ykd2HjPeIt4AAj9FYQK5uA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8436

Hi Rong,

On Sat, 2026-11-21 at 18:44 +0800, Rong Zhang wrote:
> Could you please place all KE_IGNORE entries together? I.e., following
> 0x03.

Done in v4, the four entries now sit right after 0x03 in the ignored
block.

David
