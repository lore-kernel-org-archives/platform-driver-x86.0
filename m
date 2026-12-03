Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293777;
	b=Zx4YzAKlxntpp2bfj3TcFzrA5GO2pY1Qbfbv1BrBj0JdACju1wxyoa80UaFEATJAPFVB
	 YkV1wYCiMO/7DAZfhRhaB1sP15TAb6TfOcO5pvJqJXw0rSRq8Dj6KJ0pO+XWpCz76/nqz
	 GDneLYbSo0Gfmlkt4fIo5aWDNUcxwMAQ1MuWGCEnbDiHxkUaKzeXWZv3XThFIM+S4d/ZQ
	 yhcqRRPqny8sqPrM85SmOrT5A3QKk0uxmJnCbHnGpRhCz+2t548FpQZNjjpvcOeHMq3gX
	 JvoMuK7wQT2jipkOFPdRH/LMo4lCm9NzmVvQvbwrmRZ3HB5x/kmjrt2tuNXrcB+PwPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293777;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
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
	bh=p8hUp4jrql/eBQSLuxuKMP2gNzvjmuCt2zDzw/yqETY=;
	b=xJ6/ikC2FT6SoNdT9SPCLf6wLJSlSipbAlyjkgot2UOXnFwjt6WtHL0P9DVTBwuDKzbZ
	 d2ks6Bjtxr6ygDm6wam5m4SpydIq+2vNbXgUDRdpVlJgaajgMqgNdnt6XLTa8/nFY7c9G
	 FKyLPLY0OWBEjhfYAnsxSVz4GyVHI15eQnl6CYv+dJBxlK6/2aiGs7XCHmWLyIYi+LdFm
	 nBHeuFbLki7voxLYbs+BMDmbvUJ28Wq+bEZa/WGU31DsG6ca7ERd1/M5ikuc5uP2Ff2nK
	 lcLomLoPvTJQA1CT7vaIczzzm8gGOYERHMY0mPOI2jei7y+os48SGz1EGzTYJykSmOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=OvspDXuK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.73
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013073.outbound.protection.outlook.com [52.103.7.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7668606A322;
	Thu,  3 Dec 2026 10:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7668606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=OvspDXuK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zep3A4tYCgiVJ1j4KnneWgNkrf1UzEbq2D0PBmmdWWwYtnzNacGw/RWGmC2oTVSwbSr/zgbD9JgUhzGuBFa+WNAV7UfLPs1w7lp8W26XBY6V5jDmnNfX+dkUEdrdDSuuiP/6Q50T0FvrPI2ydE10+g4/sbRgmp7a0XlHCN9ALAkJKiu5YTvimrbGcbYYuQPsgr7XFRkpoOnSlZBlogp6tvtVCT/RrnDc8veZR0zHQwN/G64QF0WRddtx3UGFyG9Gm4EUYW2aWx/+QIqHPpS6RhXqug/8CANQNaLUPJZ719HfwFTLcH8SFonIZ+b4D2IvzQv9h71eE6Deg3ZuJ7488Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p8hUp4jrql/eBQSLuxuKMP2gNzvjmuCt2zDzw/yqETY=;
 b=JIuWB7TTtAZA1YYWUDaQt1Z0AsIhSL5rvKMDV0VLC14F1mx4GW9rJMSXoaANLmceSJlk5GGHQeLBiZlbferSSzRm2PKyBp/M8DybBnwQTdXaXvqNottdaSkTPPod5bypdKTHVYEBfmLq1aoEIMrX8Yxw+17gX8DAJFbwLb49cJSf5ot0MTslXLLhFFnZZ28nHwYq7UkveIZsW7Gu+guGL4YaKIgCK8SJmOwjz/4G3CgrcXWwbzHTA6sImuYcAyP3XsS+oV/4OFJNverfUwuOZI1D/l3c4J5otIRY8JGSp+iGJuzkgWhOqmG3M7KvkpFSO7+6mh3OWgo+D2KImpeWiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p8hUp4jrql/eBQSLuxuKMP2gNzvjmuCt2zDzw/yqETY=;
 b=OvspDXuKsAOEjgOKFxmoJaTxXCBShgX/LXA6Q/JdPulwqT+3Dakh/za3ljuWscoxAmDyxv5R4KNfZ7Ej3Tc7mB8q5532hQ0z+QMVWQB31OVyLVKBT1y8uSZu3b7ERH56PufAJECYUMCggG30E+MMa3AHNXLqClXI0YZS9jjNqSr7YWXlCPreza52ad0PIEaZ/A0bZks+hFvMy5YrppDO6rXus7qCrYSpH65SCZfe/C6dWBP0dc3w70JGO4RGv3z3If2BoIU90HyGAb8WuEvY9wxC/nszCECqsJKLeuexB4zdMAPRZuO+Afo1n5Fz7yp93f2ajxf0MIqzYYdWddCvTQ==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by PH8PR19MB7045.namprd19.prod.outlook.com (2603:10b6:510:227::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 10:29:33 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 10:29:33 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: dcemin@nvidia.com
Cc: W_Armin@gmx.de,
	ciro.pedrini@gmail.com,
	derekjohn.clark@gmail.com,
	hansg@kernel.org,
	i@rong.moe,
	ilpo.jarvinen@linux.intel.com,
	ldemarchi@nvidia.com,
	linux-kernel@vger.kernel.org,
	marco_giunta@outlook.it,
	mpearson-lenovo@squebb.ca,
	platform-driver-x86@vger.kernel.org,
	xy-jackie@139.com
Subject: Re: [PATCH v5 4/4] platform: lenovo: wmi-fn-keys: ignore all Legion keyboard backlight events
Date: Thu,  3 Dec 2026 11:29:20 +0100
Message-ID:
 <SN6PR19MB230393D4F637949EFFB6A2DBFC4B2@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203000251.1006053-5-dcemin@nvidia.com>
References: <20261203000251.1006053-5-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF00000AE3.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4ad) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261203102920.11086-1-marco_giunta@outlook.it>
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|PH8PR19MB7045:EE_
X-MS-Office365-Filtering-Correlation-Id: 634f7655-1294-45cf-e5c0-08df51285254
X-MS-Exchange-SLBlob-MailProps:
	Z68gl6A5j2981iOqa3TIFE7v3cGH1r/4jAPs6I8kQONaBiaJ8dKn6QyAbGSfki4HJdsKL9A5cm5S7smWisY7QsXFEN39JtwXIcCi0cAZpLbwGwWZk15AVd+YRl6L9luLRush6TkcxOoyfPHBQqBWm72jTi+vVnHWzVU/blAc6e8IJSv+bTwal1EDcemkTQVLcyS7Mm+6+9/7YREGxk3JZOZcE9qtyEUdyBsF3P2kmzZu+IY9mY3ReJ9qvPrjO2pTWfyVucTYeFZvxh5PWGUoX7SL9EhKmOYaTWy8+H0ThFdah54Xzk0KYBxxxSKjBsWYEp2eVdMxzKVYK/V/lpDSlAP4G4PYMiDcX8gQz5wjl/B95L6fY/ayBnirBVelxfJFUbM0GTHL0HxtRNRfmaYnrUCmhhm+Or3MUVMXAC5L57gOVIb2O3Qf9ai9jEDeKcxkDKxSwgj/vzC6FoXLI09UCfqXMW/BJb4Uo0DxGHSBQe8bGqd+iRqXWurDXNpsm0BmQ/W3Ry0qCWGi2W2mtPVKqfyGuomubOsPoGcX9q2YJ7yJRZ3hxLve5gQQ677WvaUOuP8K/5Nygg0h0tRGdyuVGsk9iur8hSHuyDaodIhGfYGrMyZ12QGm05ussu252zy+fvvtiKhl9xAj2Sn5O5GjYLzeE+2ClshiMupKcaD3c6rXJo/dQjjXkhcZs8kCMR0Zb2T6w5vgccTGTKADHF9lAa1CK+q91aiDjX3F57bqkNxCiLyJqHOBQsgvuWcXkou3KZMvSgoLzrWxtvNsst47EubtKYNPYVU3t7PFerD35ZU/oa859gcGTJ4WjwsEkixS
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|23021999003|260925184616899003|5072599009|55001999006|24021099003|25010399006|51005399006|19110799012|8060799015|440099028|4302099013|3412199025|1602099012|12091999003|40105399003|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?7yzF0Pr0g8uS+WEAfAJ+DyYh2vbOfSt3PE2NZtcDMGujbjFPoAup+PRnl2gs?=
 =?us-ascii?Q?YeglvWJItPK3i158BwI1fnXGrj1FcEZ/Kps/4bYHp1I4mX5wElbiWSz+BGSn?=
 =?us-ascii?Q?7zSDNekvmzi6iDeAX89Sk06r2ehQonifElVBmjcRXKBZ6yUJzybBJ25LhmIi?=
 =?us-ascii?Q?yMTCQUu1tlZoo/kN56uwxDyI0INMQk5sqdRHXte6V3D637JSS8t0dQcw/tXp?=
 =?us-ascii?Q?w2nea4exy/jXmIBaTcoqJmhIAkr+rVfk+zXx1nqHE2V/GZMQP23Ktbzl641W?=
 =?us-ascii?Q?jCtxFW1xYNacUeduShe7r8LlH125SinvLfGWanpQ45ndXywRa/5b5GpYc4w8?=
 =?us-ascii?Q?aNxRPaeOwkYIJ3uwWL6+W+y/nbDubSGHHXn2XKmTiJ8Lr2k/3yxtV7aJpQuA?=
 =?us-ascii?Q?vRikYsxNtmK4SOJOXjXOLVaR4jIUL+UiO4wEUZu+go59TRj35jn7RiPWoZ+6?=
 =?us-ascii?Q?rvZqo+ejO9drSwKkq7f43fymzWCLLh8E+uzuBy7XCXQbcZZw1Z/IgRR6fllM?=
 =?us-ascii?Q?IsvAIXDnxB7dt1yt99Md5VjemdMwSFvr+Tyhw2rOnjDh1sn7S+LBom5ufY7b?=
 =?us-ascii?Q?b6ocvHj+Exo6HQUIfK0kZJn6e5OJmkUuw7NVnabLQUx0gR7Q+aZoy9w1cT8+?=
 =?us-ascii?Q?F9DRFXtYGcQ5c73OhXr2CFf+FQeXwv29n0u0rZPbqfS5oZBQPWWBBdaiNuDA?=
 =?us-ascii?Q?TcJSIoUkTBIDZpUT9LYXLmIHzfrDEfUNFMjonNZzMwSFtdErPsXY6TluirAF?=
 =?us-ascii?Q?LZ69nYAEqlfIJLhKiqlh8ihY3HLEm+wGw9e3jIKrYrtkdPMLqEEbOyOCcrD4?=
 =?us-ascii?Q?y8qlc6CFbFRbLoQZ/XmiH+zTpdQG3hruvb9HbUboL24TIisSynlFPyLm0Kgk?=
 =?us-ascii?Q?sVM1/mUy1t0xeZy6CVkwh/Tc+Q23uqC6PH5U3jg54O/4aYB32KUllAqUc6jc?=
 =?us-ascii?Q?XQC3Xw/akssjLc7LJ745kYaMnSNZ95SrJ2hu4LmkE1tlmCm1VurPnjbOlvnK?=
 =?us-ascii?Q?aD4ua/KkVROftVk17GR38XcApoTrVhho5AbN6H/YLjd1Bg6UFvFVq1qkzWxe?=
 =?us-ascii?Q?dQPrw5pO?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ApLZT3AeDvBAvz2r4WOPS2SigxfAvb1hrDRmeA6G9wJt+ysNAiiIzqD/aL2G?=
 =?us-ascii?Q?s8HrcNfX568P6k5yvnxADgG04p0Ajo0OmrIy8e5Paz2WRAlfUt5J7BLmNLU2?=
 =?us-ascii?Q?9sb30sNiZ8p/DWEkrJNUHDgG+Ytz1UYtjL+e1K+opykkQZmG5t/3fDw16IjN?=
 =?us-ascii?Q?XFNBE+r4ye/Ik4qXgfpLn/drjQqqsXpTQ7BkLe00QedMovnaPpyWAA6zYH9M?=
 =?us-ascii?Q?bd0xMgGcqjetXW6KORMOtPs4BKUxpnCnEm4DypHJtylLqZCnQlPythJWBjSn?=
 =?us-ascii?Q?fIltLJe+JVICkQXqONzbG6GGn33eOzlzC9KaMAe/DJLKf+XgAJEDvGPaETdl?=
 =?us-ascii?Q?B78L6gXwr/PvSGdNfvm+lV0rIPCCYDhhvLawKsjjsK0Mxp6CMmQQU0XfLI1A?=
 =?us-ascii?Q?0mWCcunjpnyO5td81PfKgNxhYyckDLWDjmVMw3S0j1iFsN6ayZt8qZkntD6f?=
 =?us-ascii?Q?XQNGI24krzg1i0iGzPyeDof0VTicbT0f2BIxqyw4mPASHi94U8M0IfSbzifZ?=
 =?us-ascii?Q?VydYCu/iCt3US9gvgO0m+v5fXe8mbb+7Jko9qlx8p+Y6Rp8YnD39PqCtRBS8?=
 =?us-ascii?Q?9DZ0NfI0ZQN8kRDguGdrWjCa7bF1c9FmEYv2SXTalxHdsBQ5qzHxOQgfI04S?=
 =?us-ascii?Q?kF3d//pLVw7Y/++IedzZKOzYLXiRAVJ+8hvS9P5s/gtc6nbX7DSALbLfBBYT?=
 =?us-ascii?Q?SKQhfhLypkeTnIIzK8/v1ENBfl3Ht78xs5ub/lPiKV0P0jk+8SoF2sHCBQl+?=
 =?us-ascii?Q?lTD//gJMJ3xl7fQh1yKrneBShMuHujY5VPasW9kq3mJmIahq8dIdXbnoD0mx?=
 =?us-ascii?Q?vWlm57A76Lf8hQ8MdFRZiWDgogN3fvdxV4s9ToiK6hpMA2me18qYun7Tw6FC?=
 =?us-ascii?Q?OFbhNpeZoEMjnTyLi7CKn6ofiHp3ttPnN7enqG8U4nDZmuTwachonXIjZ4AI?=
 =?us-ascii?Q?IM2/EONcEQJDCtqBju7fiF7NBWQmwfHDbO57gm8/wSetdNmgA0IhFFcosthu?=
 =?us-ascii?Q?Mk0724PMnZGIoKDCKhTXCh7hx7wNfwsJTbCCEbGodlNbMqMkoRNsbwiaiiN7?=
 =?us-ascii?Q?WcjQFxNlSsEJ2y+CE8jXMsXYY88NRXWjgn3TtCQq80aA36zMgXRIKqU4UH/v?=
 =?us-ascii?Q?ZYRo5sShM1MyiSXwD3rHkM1dzv1IiLMixtl/MY1LL5Oz0rnGBdbbbj5qd1Ov?=
 =?us-ascii?Q?EkvPfqoH/C1q5icR3gGgAAkKwz7e7ZP8xR9H9AHJ2qKLO4Iec7CqVu90J6KX?=
 =?us-ascii?Q?6Zu9N7oAkBWFdaRsFkgy8twcF9f2Ze4yt9KFM/scp60K98++KV59pk7KZRlx?=
 =?us-ascii?Q?Dbn7FJj8VpiDtX6cCuPiPVKyriH/VWVVo99SPUu/2RZvwuv2zbmSoU79fi57?=
 =?us-ascii?Q?x2UGE7yzv8HPXGH3DQ1RggunqM8S?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 634f7655-1294-45cf-e5c0-08df51285254
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:29:33.6620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR19MB7045

Hi David,

thanks for picking this up, and sorry for the late reply.

The patch looks correct to me, so if you prefer to keep it as is:

Reviewed-by: Marco Giunta <marco_giunta@outlook.it>

Alternatively, since the commit message currently reads a bit like a
second-hand report, and since I wrote these KE_IGNORE entries myself after
gathering the data with evtest on my 16AFR10H, I'm also happy to
co-sign the commit.

In that case something like this might read better:

    platform: lenovo: wmi-fn-keys: ignore all Legion keyboard backlight events

    On the Legion Pro 7 16AFR10H and 16IAX10H, the WMI events emitted
    by Fn+Up/Down and Fn+Space do not name a key, but encode the state
    that was reached: Fn+Up/Down report the new brightness level (0x18 off,
    0x19 low, 0x1a medium, 0x26 high), and Fn+Space reports the new lighting
    preset (0x20 to 0x25 for presets 1 to 6).

    Commit eb119fefaae6 ("platform/x86: ideapad-laptop: Ignore keyboard
    backlight hotkeys") ignored only 0x19, 0x1a and 0x21, so the other seven
    still reach userspace as KEY_UNKNOWN.

    The keyboard controller handles these keys itself and reports the
    brightness on its own HID interface, so none of these WMI events
    carries an action for the OS. Ignore all ten.

    Fixes: eb119fefaae6 ("platform/x86: ideapad-laptop: Ignore keyboard backlight hotkeys")
    Co-developed-by: Marco Giunta <marco_giunta@outlook.it>
    Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
    Signed-off-by: David Cemin <dcemin@nvidia.com>

The message above is just a draft based on your current commit message,
so feel free to reword it, drop the Fixes: tag, or change anything else
as you see fit; what matters is that you have my consent for the
Co-developed-by and Signed-off-by should you go with this option.
I'm fine with either option, so pick whichever you and the maintainers
prefer.

Note that Ciro also planned to send these seven codes as a follow-up
on top of Ilpo's branch [1]; since your 4/4 already carries them and
Rong asked for it here to avoid conflicts, I guess Ciro can drop his.
Ciro, does that work for you? If so, a Tested-by from you on the 16IAX10H
(and/or a Reviewed-by, if you like) on this patch would be nice.

[1]: https://lore.kernel.org/platform-driver-x86/20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com/

Thanks,
Marco
