Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796800214;
	b=aZAXQpX1l7vudhsqsjvAZnt3c7qYnGiudSl/PSHKrTod/0djn//Kbc5VFa3y2VGX3ZCp
	 u+kdPjLKp6eq3Fjd7sPS/B3AS2XCe8ZlqjD+iljUYTPR+Xv6qVb7CyafXBeif+6EiA3mw
	 h+ybxxhtzcnVSPSZddEgMAsRSTQujNbWMf4w8vu9pULL9E7WQNuzfiEi2oAN2OcGVBJnk
	 /FG1CC8KrBo+UJgH1B5D/WOCakMkZBCYRkKdk0mXdZRL/o1iuAhJkIf13guxKDEUS4Iiw
	 oyWqYLTA6RxyYmDLeB+nBPpmql8GIZB7L8iMbV+aROxP7S4SyWPOMImyX6ZjEai1HYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800214;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nFTc6ElpUjxwY3xB7kWSyJmJ+btrbAm0HMVvPwYVtdE=;
	b=GBuXe/m7fV5lpruL57WRIrwzbSsbY8SRsvoOrgd5NOxzrX2kSHL+HZE7Qr4s8JQbJwy6
	 Szh9fvs/+qr5ZhoQn+xpQzPkfD6WO0VGh/KsU9u+eVFt31C1xpc/XWbXNNnj9U1d0Bv5p
	 OvRodilqDxozclOGIEVHXesXK6TRfydYj38ydd5X0umHIeQDXnvJuofgKxb8zl73lMP64
	 9YY8+Jr3zabRgE2heOkQdu0gpfsfvzwytNAEzwXF1e1YyVZjDQPi5ScpY0ioNmMhN6TOY
	 Rl0WwU6Xq4DXue+fQin0Nm2991EkrQeQVBD8VCj5LxYx2QtH4hoavG95Ehd1je+xlhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b="CvW6c/6D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.22
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013022.outbound.protection.outlook.com [40.107.162.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBED1606A31D;
	Wed,  9 Dec 2026 07:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBED1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=CvW6c/6D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qiPy5mQ04bX10+KBi7lgwG+LDPJxI8VH3MFeuftv0/1mhCLmYQT7MaJ1QL+P7NuiNWdbNI3Ioh1oOL4fPxYG8Fg6V9nv0mAK03t2l3p4DYqk3fD/VJBbBroZDPQ7XcsjG7UDyCJVuB6WAjc76ggzQwpwI4JjQs1QFxQelz0fcjnJUVUCQBV7fPzFcKZdRUbpmopHzGUnfZzVeGeairWZyA5Gdo78ZvgszIrrt3E8LgQg4UT5YAXzmdb/qtrulWdDYSvJk5Knqsqyn7YaWvqnId2TjBacyowID6y+funQ8URtgfi7nXiz5MnxMj6hGPxV8xOODgaOIl/GVM/CjG5Ing==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nFTc6ElpUjxwY3xB7kWSyJmJ+btrbAm0HMVvPwYVtdE=;
 b=V2/IDtsVf5AI0dv4P8epIon3BDX9gCQe6z3CiCJbsJl4HYNIpfWPxksdN6cropc7kuj2urHNlKH8mkRK5zudD6qPgUyk7dKRd4MOqxi2Xa10vK0qV4RiUksuc6pKps4ZSLKC9YkhJTmPhjCzaDTV144jopl7fwGfKfy9eMBM2fURa+qvLoW71DDppa4SB+cDM/nfOoQx19NUNG1K0dOgcIowrgH6SywRkwo4PzaqaxBmMAP98ApGdRjw+MIpSY5LoRXcfQYqmP6UjXpnI9cZIQqouGYaMvc/m5d+XP9EuBx5kItnAMdGSGqk3rnzkTCCohay65ZSmlb6d1cFQdq/Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nFTc6ElpUjxwY3xB7kWSyJmJ+btrbAm0HMVvPwYVtdE=;
 b=CvW6c/6DU7283T9c2FipNI1AJwq4IwaoD5BHcKojS30VVpOuKZJHASLjPlSIEdZtnPcn7KNnJURd3Rdbx/lvUK7YVeOHER0nuH60rxexXBP4tlZ2siH9NiqDkjBJ0TL8uYBktaPEDomgb6VIXLkJkdFfFi1K1Vc9wviyFm+zh3CwN5gSOzSrd/Rc3UQqgBwNKpltSUQX85NdwI1O1z5tX15gkS6ok1uwbm0SQXC+5ZcC7XD2xfub5YFYOse/J10aiZV5lS38S+mw3KaojMVgQPcaiSjnUXK2/WWEXBaqlYDv0g0gMzjR9l3v/dKjYQL1jGUESCyewv5oug+SopQHuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com (2603:10a6:803:57::26)
 by VI0PR04MB12664.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:10:08 +0000
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012]) by VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012%4]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 07:10:08 +0000
Message-ID: <67a405dd-24e2-4edf-a69b-fb44a68119f3@criteo.com>
Date: Wed, 9 Dec 2026 08:10:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] platform/x86/amd/hsmp: Unify per-socket sysfs
 metrics
To: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>,
 Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
 <3aee09df-b8e3-4c67-9095-1153219d306b@criteo.com>
 <84bf38b6-023d-4a62-851f-542691cb1eef@gmail.com>
Content-Language: en-US
From: Erwan Velu <e.velu@criteo.com>
In-Reply-To: <84bf38b6-023d-4a62-851f-542691cb1eef@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0311.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:395::14) To VI1PR04MB5310.eurprd04.prod.outlook.com
 (2603:10a6:803:57::26)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1PR04MB5310:EE_|VI0PR04MB12664:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8d83f0bf-f81f-4d47-9326-635046c01467
request-id: b92636e4-bd44-444c-c485-08df55c374e9
X-MS-Office365-Filtering-Correlation-Id: b92636e4-bd44-444c-c485-08df55c374e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/22DEmHdajgHAmPJQxj9GI1kiWwG33YbV1Vp3QIL/tjfZXKZnw+gliE8YaUbUPedInhgEmulNe1Dm4ZFbPzx0M/HpB9a5DNwlw5ami9WBOaN/qv0iIDalWA8XbDqT0MbLxCHjbYRn/90b9wU8Ucaj7lbTkSkUTZuEBGeU0PlPtUnZ27Vxq603v1uIqdkLOVURC+CPS6DjyxCEWS1J8aHCh4mpbcIlGpWrHiW3wxs3oUlYWFYv5lBjJgmho/u8NoCMJL1Saz5BZTCORz6+1sNHlbY0+tADCeFiDYzKzubgHxU8/GHMeVk5LpDdI3Z22Y8hatQk5TDMt4gnI5HUxLeAY5vSBSloBGjxQd8DmqAwru3V0mJA4jc8fZNqmVq4vYD02nvgD2317Nd/AbUlx+P3qAT8AR5NHNbHWetae3u61Jks7Vlh0iSvawUmwnO17GUSlAfpffPHSq3q0OUaWUrpJXzG11E646UyYwKUCDzVCd0ZYoZtVlDRJLEqw8AEyFreifBbLm7JAGUSgsoCiIGB/B4LfX5KF2ibn4704Jm8W/YO2pBUdpj6NzaoYgBvT77AkBDbydb8enTH7ONYX/pxWsHsfADzUPdl3AuD03grIln17yKD29yHiUIK6Sh3UjL4PiDnkEoQqkRVOXRZfSvK5g0SWNocXl/zq976DcEjgc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NDRKaUVSZ1hUZ2xjbnQ0QUVNRjJPRFdlSGR1ZFRuZ1ZNVktLa3U2bzhDOVpD?=
 =?utf-8?B?S2puem1LTEZzV2w2bXQ4eFBZRTQwY091TmNRcTJoVVhOTDhrV3pVVGpVYm5H?=
 =?utf-8?B?a1YvTzEwOUhyOE43dnk0ZTM5eGhZMG8xV0dxTW55QUNpWENGV28ySUk0NHNp?=
 =?utf-8?B?VVp5YjIrUmRQalFpY3hFTDZqM3hSUVZueERmcW43cFBvcFJIaFdSaEsrUmhX?=
 =?utf-8?B?V2d1M2gvcXBrc29OYWw1NngzVnVMKytpNXp5R1pDSWl5cytJYzZFSWRaM0VM?=
 =?utf-8?B?Z0RNbGMwVjQwTGQwKzJBcjg5R2NQWEtJTE5KNnMyU3ljV28vTGh4QkZkczgy?=
 =?utf-8?B?aTl3cnFWRUNJdnpCQnpCUW9XMXI4UVJQUDZ2ZkxRR1BRcXBvNEx3V1dnQndC?=
 =?utf-8?B?Z1p6RmllQk5ONWV3OFF0OGxiVFFLU0lOU0s3aVI1YkFOZHdUT0dZb25sVjRi?=
 =?utf-8?B?Vm9TRFhVdWZEWTgyOHY2enZwM3pYOXRQSWplQmNLdUVpNmpLZnB5OENGcngv?=
 =?utf-8?B?UmFTZTM1QXpFemNycTlyalhnZ0pjQXhpWFAzaEh5REVQSmJlTGo4QXB5TVFj?=
 =?utf-8?B?TklCaGhwOXpKaGE3MDRYTXI4eFlRRkp1QVFzeHlVOGNhVkI0elNxRFJzM3lT?=
 =?utf-8?B?ZEdVdFFjQWJ2ekM2S1dQb3ZadjUwdmZ4Ny9tWm9kVHpLQllkU3JmSVF2NURY?=
 =?utf-8?B?VFdWZ2ZWYUtoTmdhWm9OM0ZZRXl4Zk5yRzFyalNGUFYwNUVOVWczZXgwY3Ry?=
 =?utf-8?B?Nm5hdDZEQnBlNkQxbVpBajZSbUZ3YWFUUUhsMHpHY2ZuUHhVTGZ1QndzbGhp?=
 =?utf-8?B?SUUxcTBEK3R0U0JjWnJTVHFYQXhFSXZpTzl4S3gzRWk4MU9JbTY4RCtDdGV1?=
 =?utf-8?B?aVZGU2tXNDJ2OG5ESVBqejE0OE1uZDRQQmxQcnl5emYxbXJwUHJPOWNQQjNB?=
 =?utf-8?B?OW5GeVN3aDRuUnk2eVlGZlBTMklpK0pIc1JiY1dSMW96U28yVXlJYmp5aWRt?=
 =?utf-8?B?dHFQbnNlREpRYWwySWJQNnhaMHRqNmtIcTJwQXFyZHZpanZmSFZNZzV4Mm8z?=
 =?utf-8?B?WlRXZStMK3FFM3Q5N3dHZEIzK1ZiZDIydDZIdVltYS9BZ3EzaENkRkpvQXNZ?=
 =?utf-8?B?Ny9UZGpiL3VGSC9LZkRwVm8reWs1YmJWTnI1MlE0aXgvRERZSnFaTXhHMWlv?=
 =?utf-8?B?Ung0L1htQjNsWXhRWWVLZTFUU1lORW92KytxTDZCWGhQL3drV1I2NS9hR3VT?=
 =?utf-8?B?WFJhYnJVcDg2TUxuODAwMTRVYWRlNVRTL2VXeU1ZMWhkNm9mMzRGNHE5UC9o?=
 =?utf-8?B?U1RDZitwQmI1am1tN09aRG1VamtnSzV6TmpQVmN1dUEwN1RORXpzU2pTenUx?=
 =?utf-8?B?ZVRab1IwL1pnUjdDY0pjQVhtK2tocUFyN3kyL1FHeEdHNThBVXlCd1NWSThJ?=
 =?utf-8?B?cnBIQmhGcnkvTWdGNDZucmtrQUZ0QitPZTBxS0dSVGlqV3phWnNEMjNKaE94?=
 =?utf-8?B?cllvQ0M3MEx6b1VqSFZSNXI2cENSRmpsTGQyN1Mxclo2cWMxSm8xZnBjWjNt?=
 =?utf-8?B?c0VzN2RmY0NWV1pTVkRRdHdiaXZ2c2EvZjBKUFJ6cll6bXdtS1lLazlZM0F0?=
 =?utf-8?B?aGtMa1pmK2RvUVkzTTMydjRNVlBJckJXUkhpY0xWQkMyMnhhWUVYVmtXVEtq?=
 =?utf-8?B?ZUJ1TGpFdzhGTzNVZUE3c1dsM0JPb1pqWktCNjd3aHhSRFRndVM1YTlsa1R1?=
 =?utf-8?B?bTRMNmNMeklsbUdMK3QzMWQ2OEhEQ0FEMDl4bUNFS2RIK0R6Vk9zclZnNWkz?=
 =?utf-8?B?V2NkRWtvakpaOEJxc21kYzJEdmx3RjNRM3FuMnNxdVFNUzk2UWZOYUhDSG90?=
 =?utf-8?B?VHV3VmZZdVRtOHcwZGYwT2JLVXgwNGFpcWx5TGdmUzVlRzJyekJWTlliSGJB?=
 =?utf-8?B?M0R2czJ0WHhKNWticklvSzBPTzFGU25iMGdFNzIrL01EaHRYNkNzdEU5Si8z?=
 =?utf-8?B?ZGpCeG9wMFNYY003SHdrNmN1MnhBNlhLVGkyd0pWRWdIbzVDR1N4cllwa0J6?=
 =?utf-8?B?M3d5QmJNditTMzNzOGorMkovS2x1eCtZclg5dFQrZ2lIVnNUSU9iN29ZMDdS?=
 =?utf-8?B?NVhIZi9LNG5oWGpqZkpOcC9SbXJUdFlYZVNRZXBCbFN3ZWF6SERXTDJTT1Fr?=
 =?utf-8?B?Nmx5YUc3LzdORDVpTnFXd0xObXRvS2ZIY3ZCa1JlTytiRG9EaHhHQUFEdUIv?=
 =?utf-8?B?THlwMjh2OUdudy9aR1o1ZVdCTEwxbytTMnZXRVYyemIxRHd6b0Z5Q1RiNmxp?=
 =?utf-8?B?V1E2VS9veXlPWkFId00yZWh0VnZDRVNSd0EyZHBlaG9hWjBXc3hhUT09?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b92636e4-bd44-444c-c485-08df55c374e9
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5310.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:10:08.0814
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 92ZWxSdQHnwmLV+Oxhij24/+22ehrLOLvSNFGfk2orvtPHNP3wpzWHC6sSBY//eBl6B+RfikYUIOtH5asVFWdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12664

> [...]
>
> Yes, I should have feedback in the next couple weeks. Kernel review 
> can be
> slow, you don't need to ping every other week.
>
Sorry about that, please accept my apologies.

I'll do my best to be patient.

Erwan,

