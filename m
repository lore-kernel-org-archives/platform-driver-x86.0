Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564905;
	b=Y2NAEK2eFB1xTdHLwPH/nOnNgh9DkD3pp+gWWmrJxiLEhKqUBBgvhzbhMfUB1IxCQQfp
	 5wWqbnRR6a+nYAOULbZTBMPXwanlVR3mRtCYTPONNLwPjTbrAaUhB5jlkDKEmqE0DByIF
	 JHA/dgWRf5nv7n9vsya45bhWxDuws+5g1vxJ+108jXijAt8erzjMjyB4tuFz8bBGq+gYJ
	 8/72BUUFGXurZVAM/lxnHi9MCuLo96UqoCcNwIDfMeKR7OijtUl5x5HfMwvJEHbXQXnh2
	 HVl83DVJfgetrr78l7uK7XaFOWgsACyT8amg7hY+kRPockV8/2Ac4aLCVzVpazwFUbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564905;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JNJC7cAsa69DhE5yL+Ee57Kdx9QF51Cmrx+NyI+10nE=;
	b=k8cHAcmAolBepB/aEB+UN70ymNc6iXn/syH5+DmMPRLQ0aQNmWTOFGPGoXO7Tn1sYf1a
	 E2d9BDR6iNrSUR2HCs1DqOsgGlwn5sGXMbt9vIGhRGHh16tESCIOOXoviwJguBHZJxwx9
	 hV3BcNjDpcHaHRxRxhFGwVTe3l3IMjynj/l7yDIROF1wTQicv2fp0btKPxMXa4WR2zv2G
	 H/Y/KMA41f6Yo8Bn3/WY4nDx1LkcRPC+9VOqfaA1cEB1PajSrZIoiocEEqk+PP37vZzi9
	 F8gO96E/7gkSFp1NEKEw+uBARFdmDTtLBR1qLBCIpKFhTsi7n1+fmAQi6Zz8hRK/5xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=M0mWdWEJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.48
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012048.outbound.protection.outlook.com [52.103.66.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6D0606A31D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 03:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=M0mWdWEJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FUtKQuMnKjfMuZrKYvhJsiGfqQzEd74NjsPIsTWQrZzsyMH7oOKZqaeg4PX0KwGNtdWr2Z8D8cWQtCY/PAg5NDj8o1J64Ak6OUuu2HkYw2ZOokF5YDMySrhcqT5YC64nPENjY6gTIbaRODcM6KAyZXmrSRw/urn/0yeNYK9CcxIR1UdTHcCYdEVQQVhE/aLqvF4DmjeP8GobJuYhM+8DqFqQqHYuAejZDgjMJ9fQ3UxRmjepCMW/1jyHyRhc2uF8lgJvDV83pyR6j1/3tHjqhka5mMU3IrcmZ6bWUw9tDPPKFsHsLtCApIdmgZOe8rhFupdcB8MtGzDLDcASJpTqWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JNJC7cAsa69DhE5yL+Ee57Kdx9QF51Cmrx+NyI+10nE=;
 b=DcMl+hKycEg1h3JB0PllsTxXysnFhpH78W2xEr2XVIdve+HA41ZTW1jA9wqUZ00P6Lgss8a+wbYhRpnzX6/AtN2iSniFRBTqEOccY9+cOj01KCCZeyaTGZcc47vdedlDLpMz7eZifNfFr+zvm8Y1VR+AGWwmK7ljRNSZ+xlPL7QIzPKXTG6K9Dm6bqrX7CvHtFgmoak5rpC6Nv0oHOfUdLfgLMQrgbM6WI2Fxtv7rdVAvw8RTkE8ePI0Cm7BmAw+xf1BSTm3a813R21qJTmmCBVBT7Mshj1nmSAVKX+4EeSRDU0t/UF3tqHR0k7kyvd7n3bQWhJ/OnrJdKk5SqzA3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JNJC7cAsa69DhE5yL+Ee57Kdx9QF51Cmrx+NyI+10nE=;
 b=M0mWdWEJ5uMSc5etRl31fbR03bAZjZg2pXmVrwcGcBLt96pNv2f8R96CBKnIv5/YAjYyg+I1Vi2AROnKUEeJIHKzXp7eHNgHumSUSjuDRgaBWItHZW1odEc6ww4AmM8TTKg44GFcTQpvQwkxL4/ysqb2lhMexpZgSTm7U6k+g+xyPUWZx3aYdV/x5YHaJMRcExNQu2PvALfaU2qf+uE9/i3F1UUiXN0WminbWqkh2Hz44U4PwV9PZTMHjgIezB005zFLQ+SARLFNLqZzKjjWV8b31690pXmtUmRn23LhQDAlis3qf4DU3WdwoizffqHE9GLlr0jyY8R0bdORsAa9yA==
Received: from OS8PR04MB8354.apcprd04.prod.outlook.com (2603:1096:604:2aa::10)
 by PUZPR04MB6112.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:34:55 +0000
Received: from OS8PR04MB8354.apcprd04.prod.outlook.com
 ([fe80::cbc7:95d2:fbe3:8370]) by OS8PR04MB8354.apcprd04.prod.outlook.com
 ([fe80::cbc7:95d2:fbe3:8370%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 03:34:54 +0000
From: Ruizhi Liu <rliu0@outlook.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>,
	Johan Hovold <johan@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: lenovo: drop extra Yoga Tab 2 fwnode reference
Date: Thu, 17 Dec 2026 22:34:34 -0500
Message-ID:
 <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR18CA0006.namprd18.prod.outlook.com
 (2603:10b6:610:4f::16) To OS8PR04MB8354.apcprd04.prod.outlook.com
 (2603:1096:604:2aa::10)
X-Microsoft-Original-Message-ID: <20261218033434.34243-1-rliu0@outlook.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: OS8PR04MB8354:EE_|PUZPR04MB6112:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50b61c56-91d7-4c26-b0e8-0d5aefa14afb
request-id: 53902da5-fc9a-4103-695e-08df5cb7e1a4
X-MS-Office365-Filtering-Correlation-Id: 53902da5-fc9a-4103-695e-08df5cb7e1a4
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5062599005|25031999004|41001999006|5072599009|19110799012|8060799015|39105399006|25010399006|4140399003|23021999003|24071999003|20031999006|24021099003|15080799012|260925184616899003|3412199025|26104999009|440099028|40105399003|41105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?8Uh6A1Qm/I/0uD3Tt+d2OYJwIQs91bhlHcD+5lZdIxW3PlOZqj8t7MleqlR/?=
 =?us-ascii?Q?5+QFHrpNDwKGsBu259zSMbO36q4Vs5t5yiwTP1jjcCMYD0EZkMvHefKUyatJ?=
 =?us-ascii?Q?5ITwPwanx7rq4N+2c3E0Exazpc3Yk2JkKgM9vmFMSDJHo8LUKsvpXZsGx8cy?=
 =?us-ascii?Q?M2xh3+AwVF/cuC5J4wmaKecoAhyXqJ95wUgPrYhE4rel1S5GRJRquIBCfalX?=
 =?us-ascii?Q?/d0ChYqYSDga/iBz3uhCnQBBYZ7UwlNwQkIUk6GFF9DHEBwMev2Z6H8vuUwH?=
 =?us-ascii?Q?FT17S6JnNOybTwlEXDllOAJurLnslspW1Xsg0aG/JEaT21Z4EQFJBj3K9YJx?=
 =?us-ascii?Q?zzo23tuumfj7q4lCUOXINc7KMOUuZLCshV61yJ1gEpDKu5f5q4ou84rkwHVK?=
 =?us-ascii?Q?5y4IrSeU1KiTff+2Kyp9O0OHrmWj3vrM9Nww5vAcjCLQ/ddtLKdV//qgxKbB?=
 =?us-ascii?Q?zvPnt84CzXzGwUzUSbRvT37w/+0Va6yXDTlcLoRX2Hr9ZkIoI0h6c6fqvTBa?=
 =?us-ascii?Q?g4ryEKvLikbLWcjHEkNGuW5avE1zOLJrgczsokvj9nPG+xYxtMJx/xoetJ2i?=
 =?us-ascii?Q?hg0r6kaKQ2hpmPzQeq0GvaQOyRT0ZJrKvSbYsH3NNdQpek67yExP0/EF2fxn?=
 =?us-ascii?Q?hI7w2bBejtPFQlbBxSbE5WtvLxBxePHOcV/3/wRQqUqJZomOYrzj5WoQfovE?=
 =?us-ascii?Q?7wufUcLn8Fm1pEEWxzQq8rAPQJjKJHS4T5iAldw5wsHR7j81jQx48XNcLmeR?=
 =?us-ascii?Q?9oc2DD6IIFWEF/WG7IBjcwlnSWfvvRJTqOB5TJuJq/voQuwSUlnx+3nur9zN?=
 =?us-ascii?Q?8vyogS94lk+apDt27I9gMitg6zIp+wVOD8Bvir4HdtdMOSezHecdGy2cz7QR?=
 =?us-ascii?Q?PNMUBllLyxqgEHIEK9ooKaY/WdQ/1xSusL3BtIjU7j6qBpQpakTWI+b12YA6?=
 =?us-ascii?Q?lcJWXCQdPUxNhkO6joih2/yO5zRbzlZtZyF1vUpUJ596PPD7eBUNfh6GSkOP?=
 =?us-ascii?Q?TI37Xm7KbSk17AIHleSHeZ+Aydc8Cv1axvV756ZHcVmsXTLm+JinfCuJaW73?=
 =?us-ascii?Q?AOI7rZfSk4iFO7JkksYAIs1Ws1dMqMPLXU8HqPu5wgEg2++gHU03IWE05+eO?=
 =?us-ascii?Q?WwszF+1tZ5Tf?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YBrbP7OC7ulq/aCECfXJaXYHKjK5i/HJJWIuwrLRtXO5eRIbRb8Iwyoxdvfn?=
 =?us-ascii?Q?bKxTntSM3nVDJljeh5mhl+bsEIGN8TM2MJEl2thb6mK4m23A38hJXoLnXhhZ?=
 =?us-ascii?Q?mvSibe5UoRkKkEg08mLTWULFb43kxxvPhQKhneYXH5uMG/cBE3gZYv6di4ZG?=
 =?us-ascii?Q?60jURNG072V5TKKEJslqNo26xyACd2mwa0uRFnJs/5Vhdbr6zEH1DvkYfSMi?=
 =?us-ascii?Q?NN7eaVqAjSWBffg60keYvH+bfCVuGm4AsVU0sesWaox+5JAEJFgx+zBDKvWV?=
 =?us-ascii?Q?prsWh2nZo4yJprS0mjcAIbj0PBj2YKa6duKAg42r7fV7g4iw9SryeAGPr54d?=
 =?us-ascii?Q?SBO6mHKhcFgkr4p7s7I2Y8L47iq/KqeXhvTQUsFd8YY//uucg38cc3HXMqZq?=
 =?us-ascii?Q?LsimEiXTnCbt9pRXbIkAP8pg4ltp93BWEKxT/bUeGrSN3dpqObIziOgTNk23?=
 =?us-ascii?Q?6GRpJGcB2x/5DKAV8jzXvoWoQCk4nNi86NGroEoLmbvpUW0O36ir2QDG8e4v?=
 =?us-ascii?Q?Y5ymXR5p510ONu3uls4cQ1qqgoZGW3bdwLorEL/3NDt98Y9AvkWhph/4BehF?=
 =?us-ascii?Q?yYC7dNtCmpFj40yYgzUULHl4J+HX9rNYUtCkpYqwA6KlvkPrnazHEgwh2AY8?=
 =?us-ascii?Q?5jFwieC2bbsfmQ5ObTRhmzseN/Iz19f4Haxke/uHSOD7tgfPfdUKba3vK0KX?=
 =?us-ascii?Q?qeLBUH2tIk1J3SZzfMH8q70/AFR/oIe5AIGIB2hFn3bz6dKbfgbBFeh67MF3?=
 =?us-ascii?Q?drIPGNXm2XTLr5rf1m6VqPY7Du+ISOKZD2pNLIo7SFLnaSu8Nxv7B0EdRcpR?=
 =?us-ascii?Q?cCOC/soTkkIY69pjH1i63683aXuCIG2Kk/yjAQDLKCoXnpCgPqYF1pqg14c/?=
 =?us-ascii?Q?Gx1kFcma/lJPW8TB8ijiXWeVY9U52wp1RP/wif8aju5ojDp0I8x3RkxswFHc?=
 =?us-ascii?Q?R/HGE9cMXn0yuH37x8hJBz+aX4UTZGttNAbajt3jzbcitJFlGpYQyn/H6HKm?=
 =?us-ascii?Q?2cFWNqHSJCVy/0H3dNAvLx+XpiNOI8L1w5f8WfYDcsEsglyZ3kkkKOZF6Ebt?=
 =?us-ascii?Q?iC6DnAqmDTBxbqgT2GXxQziK2lVGY/anxRti1RDd5oKykqKtX9Q3GFErsegf?=
 =?us-ascii?Q?4OQ/RJOwnMquSucOj8KWTs7xkHtpE3H+oujgO0ZSSVGoTgzUZPZ39QJA9B76?=
 =?us-ascii?Q?ZhVxCDrN+g9823mqt65KY/qr70XLBTtVLqLMRctUKhYIr48aLJmc2plJZZrJ?=
 =?us-ascii?Q?8H+/6PZ5/Bs4DwDxgzVeP+mJxDwUq3jGWTzyXHDs0ZHlU7dDRpU3ZKgWs5Cg?=
 =?us-ascii?Q?zkeJHklVOjSLcW6sumCiJXmklE0Vkop5ad6TvU5elwADWQXtvSiPZ/sDuyhU?=
 =?us-ascii?Q?5mexRFQ=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53902da5-fc9a-4103-695e-08df5cb7e1a4
X-MS-Exchange-CrossTenant-AuthSource: OS8PR04MB8354.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:34:54.8264
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR04MB6112

The Yoga Tab 2 fastcharger shares its platform device's managed software
node with a serdev device and takes an extra reference before registering
the serdev device.

Before commit f8623ce59649 ("software node: only let the owner release a
managed node"), serdev removal also dropped the managed node's creation
reference, so the extra get compensated for that put on the normal
removal path. Since that change, only the owning platform device drops
the creation reference. Serdev removal now drops only the reference
taken by its registration notification. The driver's extra reference
remains after both devices are removed, leaking the software node and
its properties.

The extra reference already leaked if serdev_device_add() failed before
device_add() could notify the software node, for example when the
controller already has a serdev device. serdev_device_put() releases
the serdev device, not the software node.

Drop the extra get and its outdated comment. The platform device keeps
the node alive until serdev registration; a registered serdev takes its
own reference through software_node_notify() and drops it on removal.

Fixes: f8623ce59649 ("software node: only let the owner release a managed node")
Signed-off-by: Ruizhi Liu <rliu0@outlook.com>

---
diff --git a/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c b/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
index 9e2ac80edbed..3e4f5806160a 100644
--- a/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
+++ b/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
@@ -257,8 +257,6 @@ static int yt2_1380_fc_pdev_probe(struct platform_device *pdev)
 
 	/* Propagate pdev-fwnode set by x86-android-tablets to serdev */
 	device_set_node(&serdev->dev, dev_fwnode(&pdev->dev));
-	/* The fwnode is a managed node, so it will be auto-put on serdev_device_put() */
-	fwnode_handle_get(dev_fwnode(&serdev->dev));
 
 	ret = serdev_device_add(serdev);
 	if (ret) {
