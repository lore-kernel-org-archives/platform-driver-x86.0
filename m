Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325876;
	b=zXHllgD6CI7OTJitExc6gzSxKAsn37NU77N5T8uqXrfpHLeM7caazGBETXwFS9V5jyW9
	 98XFh10CFqXdP6XRo0AtFI0zKxqXPICirBpbhc9glGZaIGyS0ErO3Ki/0TfpngTDCHIj5
	 /Khph4q4sZz732saVKr0OyukPUWhXI6oM4gcJfzcvf0DS9N7qqGzVznWPiTY8SPvqV09D
	 piA/VVWFUEGXLGf/jsoRejLt97vloFPZ+XEAOR5M9qF2i4jMQ505CF2zSlt/X6HN5R+hx
	 U8bDugCUzdkHHuIzhFjhlgi5UNiuaHj8nEEI8D1oa0olatCEORnfnKPg6TtF/d8M8eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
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
	bh=uTUL6JTViIBCpG6uD5PQCcjTfC75Guuhsp2Bw9Bb13I=;
	b=Up+1hAOFXSz4yzW399Yo05Y7OYnT1ZyvdJf9cuyEbnZdWKjprsbjU6jQw28mnOPLUJSg
	 /1sE662YsaupqlO6yRClHhHR2vCY9szGDpO3WP25b1TlQfaI3rPR8kl3EjPJFQn/uBzrf
	 hsoAvTOEuI6PKYtZh3bQflq5fp8rAxJSiAzsnoEwnsnZNGz83/ifOwTC5zIJIs6t8GZRt
	 631UUGXl/cM56Z9H2cKr0E5ZQIWdGVzl7b7zmOBwm2R+/ShlbNtgl5KIUX3wCsPP22blr
	 KhrgNzVez3c9YqqoZ+8mhyG8Su4f5tiIUwxM/MpWAVC7tSTzN+iBzW1CAHI2g1BPoJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oTN8zWcS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.59
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazolkn19012059.outbound.protection.outlook.com [52.103.43.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A34D606A32E;
	Tue, 15 Dec 2026 09:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A34D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oTN8zWcS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NEH10Rmk/3cyjfaYcSbHf0yLYFtacsra2JolBT0Q+ASloBjOaiSsHGSnLGVabCVhwGRkpugLZTbnFF897KmjIWKQTcjqMBowX9nLjpvuyXeJdhM+vHNzk97KgKwdl28nXni6Rmkg1IGy2N9sb/K3l8zGIKxDgVmVvTpmzAkftcjb93nf6rsEhfRFlKOk54PU+G/+nMVvTLChzV32ZuOjXFEZgVSleLu03yukq8H0715FtvytZ0EHPwX4nJNjFtG7cAWBP0Bf04nUvJXcLJCb8GsdAWhhK7kO0GQTX6YMZ8Jp1IE/dzUu5sdP/q7qi40AnyUssTw5PJg/nL1zEmW8Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uTUL6JTViIBCpG6uD5PQCcjTfC75Guuhsp2Bw9Bb13I=;
 b=UO3xr6zAturK/kD7/jFIqz8DxW4Sxm0Q6YqaILJRFbShd1Rwid0GRwBCDMVRS77KewGpixdSHL4gLBwq16iqU0OifPNPirK5U9Vh1p6pW045I3/8Ek/vEemdOv7BRxKzqsStToTUGm+X0dYKF0diexZIA33g1+nSutHOGUsU+ol+pBL+fiKxMwmWfctU2KcFBkIMR9wXkDuZ4xIyMokBh0ETAE8mNdB90tt7vQe1y+xJPyYqozi20h6yYZ8hoKh/SfXGk7eN+hVhVXR/MLvLwmf0TuWqgPbAeD3pSHLNcts1iYERpDn6UFCNZg4IxwqIPVxcasMq+OO7zfUKOQBfmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uTUL6JTViIBCpG6uD5PQCcjTfC75Guuhsp2Bw9Bb13I=;
 b=oTN8zWcSd1THj707UJqbRz9RoE5K0Hbyr/8nlFkd2czJKMu3VUCugiq47mcWk5tayWKOrwze4VBEdPixDK/A5CX7RC52WxCPPqIAY6ZwWzL3Ov6zGoZFqFQ4tRM1HQogeTTBqyap9jWQj60gJmeGtZatufo1TshTIUy0YBjQF3P4bIRKx04nxuQNRZQWSn8EK5wEFvUXV9heaeBBhwwVpAM5PQVC839SzkGqkrmLuegpFgBk9ldN8qr0/PYGsB4WLexF46joVbMRCO+qA+OzEIv0UinZ+hrZ9lEMEwN1SoL0aIzCtw/wOEzoxeevai2xoozo8JUvppr7+KhLCT6nuw==
Received: from SI2PR04MB5895.apcprd04.prod.outlook.com (2603:1096:4:1eb::6) by
 OSQPR04MB7739.apcprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec 2026
 09:11:10 +0000
Received: from SI2PR04MB5895.apcprd04.prod.outlook.com
 ([fe80::eca5:8fa:ae90:10b9]) by SI2PR04MB5895.apcprd04.prod.outlook.com
 ([fe80::eca5:8fa:ae90:10b9%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:11:10 +0000
From: Shuwen Bao <baoshuwen2013@outlook.com>
To: ilpo.jarvinen@linux.intel.com
Cc: baoshuwen2013@outlook.com,
	emreleno@gmail.com,
	hansg@kernel.org,
	hello@kursatabayli.dev,
	krishna.chomal108@gmail.com,
	linux-kernel@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	radheykalra901@gmail.com,
	technosfan14@gmail.com
Subject: [PATCH] platform/x86: hp-wmi: keep platform profile alive on OMEN 16-am2xxx
Date: Tue, 15 Dec 2026 17:10:53 +0800
Message-ID:
 <SI2PR04MB589587B66BBC4F82507254D4A25F2@SI2PR04MB5895.apcprd04.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0017.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::22) To SI2PR04MB5895.apcprd04.prod.outlook.com
 (2603:1096:4:1eb::6)
X-Microsoft-Original-Message-ID:
 <20261215091053.9051-1-baoshuwen2013@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SI2PR04MB5895:EE_|OSQPR04MB7739:EE_
X-MS-PublicTrafficType: Email
client-request-id: bd3d35ef-7069-44f7-8d0f-90066844a04c
request-id: b555d5d5-87b9-4244-d399-08df5a8b5bc2
X-MS-Office365-Filtering-Correlation-Id: b555d5d5-87b9-4244-d399-08df5a8b5bc2
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5062599005|5072599009|22091999003|25031999004|23021999003|41001999006|6090799003|19110799012|8060799015|25010399006|24021099003|15080799012|51005399006|260925184616899003|4302099013|440099028|3412199025|1602099012|40105399003|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?dlcvWjc2TEVNQ0Vrc0FIMFN6ZWdyMEk3SGRNRGtaNmx5aVdobmd1dDlXSGZl?=
 =?utf-8?B?SEljVGhhMGo1N09wdHRYQTlzdGl6QVowR1VLL2hsWW55SXVxYURlY21XS0lP?=
 =?utf-8?B?TFNPVmY3Y2dKLzFLN3ZleUsxSzEzdmhhU3lDblF5dXk5V3lmUml1NnhQSlhK?=
 =?utf-8?B?dzFMSUhNK1NMOVAzMm9KWmlBbDQ1TE0xVHZRam1YUzZ0Ty9KVVVqVTFwL25s?=
 =?utf-8?B?QTF2Q04wQWhjUTdRN2RFSTZaY2wzbTduRnQreW5xR2JHeGh1d3AyVW45cDFP?=
 =?utf-8?B?MTJtZC84N3plenJ1N0NsQWFrVHN1U04welFIdU52K1ZEZzE3U0VqK2lDMmh4?=
 =?utf-8?B?Sm1wRDlZSVJVWEE4Ykd3Y3JFSXRxMXVSK2VBWUZLcytQdzJGRFlldzFsdTQ5?=
 =?utf-8?B?d045STlRN3VJVTVLeENHcDJLSlZIVHVVR3A0ZWM4VzZTcm5RWXVjaDRrNnh3?=
 =?utf-8?B?UENTRngzWHdUYVgrWGU4bVRjcHdBR0Q4REo0YmlIcy9qUmFjTUJRbWhlVkFS?=
 =?utf-8?B?SEZzYzZqeGM5QU80ZFRaNlRoRTVSVHl3NXREckQzbUEwYW5FcVVSOElxSzNW?=
 =?utf-8?B?WnJBdkExUnV6Z0N0SWtMTys1T0w5UWVvMVVJL3kzNklueU5hVzRDczdFbFJm?=
 =?utf-8?B?elJ1T3FmQXNyYVZxZ3JHVU5pRlZtOVduUDhRNDBWTjMwdXRKcVVqMTdYbHQ4?=
 =?utf-8?B?UGpXMmsvb21xdkF0TTlvOFFrRlp2d2Y5M3NpSmxuMmZJb0ZMTlJmZG82MUlT?=
 =?utf-8?B?ZHlVU2l6cnVPbGdlY2hXODdYa2FRSll1MkFyaXpOY3BJTUdwbm1XK1pxKzBm?=
 =?utf-8?B?VXBXZWNRRkdQc2tieEc1V2V4SlE1dTBNdjFQVWZ5Um5Uc1cyYiszaGduK09O?=
 =?utf-8?B?NzhqUmhJRnlhZ21GbnFETE8vODdNSU0vS1pLRzlGbXlocTJvZENpNHBMOWZw?=
 =?utf-8?B?eEpVQkUwQllpQldqU0dQV3JTWHBSZGlpaGtnc3M5aDkxanI3WVY1ZVpHc3Fs?=
 =?utf-8?B?RzE4Q1hDbmJkbU5hRW1UM3pGc3JaSWtBQUF6cEdkVW8xaERCOGxVWm5UT013?=
 =?utf-8?B?UkpiRjhaTyswckxnVUlyOTZNWm4wSnBvaTZlQ01kV0Z4ODdWUWZOVTZWcXlW?=
 =?utf-8?B?OXJ2OURYNEdCbTJMcnkvaFpaTm1qRWhsU3hTUHRQbFU3cTBtMjZHcFFRTlpD?=
 =?utf-8?B?RmNGWVVzZUhiaXlaanhFKzh6RkhkMGJmK3lXZzgvSjUrUUxTNDZhc0l4WHFF?=
 =?utf-8?B?ZWhWWjhJR0VXZU5QNUZJS0VyUEtET0ordzVSNGZsVitoamJ1R1N2d0t2Nm9t?=
 =?utf-8?B?clFJNGVncUhGM1lrVUlpZkd6RmRwT0FDMEVRTW1Db1hnYkdxdjV6YklnVkNn?=
 =?utf-8?B?TU4zMDBCV2R4aHZ6dTlkVGRjL2cxdjFFZVVETWJVUk1DYWkyaGlxeEx2dzVs?=
 =?utf-8?B?UHRETEg5ajJMQkdOdTc2b2JIR2dyb0JHTmVXQjVRd0xvOUNOcURCT0FRTFFT?=
 =?utf-8?B?V0xoNEZVWFNOOWxLL3hFamVLdXk0TDhVaE53M1BMNElNUldaYkgvamV5TGNN?=
 =?utf-8?Q?yzEG1EieEyNyOxnukTi+spCbk=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czF3SlJCc1QxL3NhSVFmZHpDdnpJeWdYQ1YxbGlmQTRlVEtxejJBbWg0U0FZ?=
 =?utf-8?B?YzlUbVdjVGh3aDArWHE2MkVJOFMrN1NTUTh4M1ZkcWoxSEhhT3Vhdjd4R0w4?=
 =?utf-8?B?QXFtZ0hBMGJMWGczblphYk9UN2dpOWVQUUpkS0xkWjF6ejVWZlhlQWd2VlU3?=
 =?utf-8?B?TzJLeDZvb1ZKbS9EZGhNTmoxSytGR3RLeXRCeUhxWnU0a3VEYzV4RTBtaGQr?=
 =?utf-8?B?TXhjZFB2YlRDakpGakdWZk5uSHQxR0tRQktBSFk2S21JUGhESGZlcVVSUkg4?=
 =?utf-8?B?a21UaGFFUHR3Ni9ZaTBEclZScitkTnhyVEt5dWtmaC9wczlWM2VDSm5iaFBw?=
 =?utf-8?B?Qk1EYlN3Tm54K3NjU01ZVHZYSEY4cTF2bnFCYldVMHhMaHo4MGY4WFQ0SGtv?=
 =?utf-8?B?eVNCaFA2SWd3cmRObTZjVlhuU1BPeHBmbU94Mk5SbWdkK3lvVms5OSt2cUg1?=
 =?utf-8?B?SzU4eXQ4Nk4rWmFmdVNOYVNRRmRUK1BHc245WWNveHZnNnJZcEtjeDQwYkY2?=
 =?utf-8?B?MDdlcVFyR3VlcW1VbTR3cHd3WnlZNFBPRW1rU3ZTMTJVTlBWNTh4Z09mbFFP?=
 =?utf-8?B?ZnRQL3FqNkZXRUxwVzFTaWFpbG03ckpxU05GbzIwNmlmYWlkTndmTlJWSEgv?=
 =?utf-8?B?SUJxTEhQdzBQZFdXMVlScHVpYitvRFQrYzRGMDg0aGNNb0pyaWgrdzhvVzlv?=
 =?utf-8?B?ako1YW4vNk1VWXhGeGFDVy9Ebk56dEdxVk9vR2xiVlVxR2xUNjh4WmZLQlkv?=
 =?utf-8?B?U3JNaHV6S25hVmwzOUtQUWhoejQwL0Z2MWFHeTNyL2VLZDVGc2pnclVUbjNL?=
 =?utf-8?B?a1RpdEZqV1FRNldCQ0wyV0ltS0ZUeXg3czJOZ3JNNmNNdmVmbk9pbmRQQ1A0?=
 =?utf-8?B?bWxuWGRpYlE4RTBZUzRZa0FOYmhaN0FtYlFYelNKZmcwTDZaQk9wZFhjaEdt?=
 =?utf-8?B?Q2NwNDdjcmFqTk9ab0c2Syt6TE5MYnI0OExVNW0yMnpsa29BZHZ2M0xvTGRO?=
 =?utf-8?B?VDlLblliZlVKTVFNUWh0RW1UY2F4azd1dk1nZ3Q5NkQxV01TcjU2VCtkY05m?=
 =?utf-8?B?aUJCZiszNUVuOStuajJJSVJkSHp3VGhqUjl5c0o3Z3JrUXhJZzFEMlk0U0Er?=
 =?utf-8?B?OVo2eGZDSG4xdkgyTUFmTllpNFNBek5zOGJnMVpJeVgyM3NUT0tsOERpZzJC?=
 =?utf-8?B?WFkvKzBPY1h4K3ZGZFR2S09HMy9OK2R0cWtxV2dUY0lkMkpSRWZnOXk4b3Vv?=
 =?utf-8?B?SlJ3ekVNeitJZDEwMWg2bWRPRG9RS0oyYkpHbU1WajFZQkU5REIzcW5Sb2Vx?=
 =?utf-8?B?aXZQR0FYYnQzK0xkcXNGYWc1a0Y4cktETDhTVm1WbEN2eEx3R2pHM1ZMTGdo?=
 =?utf-8?B?ZUgvb0FwMmdVV0p2ejRWNnBuOHhaeEloTG1OU2ExQVIwUnQ5RWFmN21acGQ0?=
 =?utf-8?B?SXdJM0N1S1I2ckt5ZFNXdHhlWUJjZnJ2OGQrQUdHT2Z1dmlKUy83aWF5Rmdl?=
 =?utf-8?B?ZnpMUC9zeDViRGdIdE4vRXJTVXlCMVdWa0xHVVVxa2ZBUVBJUjhIOW1tbmdx?=
 =?utf-8?B?WFpyWDc4NWcyMnY1WC9xRW82TkpaekIyNmNoS1pNWkVjaW5oVitCN21HSHRH?=
 =?utf-8?B?ekc2RHNqc3diTzA3TEthZ0tRdDdlbXlackJUTVluY2pBVFI2YnpRQ2o2MTdE?=
 =?utf-8?B?TGRWc3ZlS3NOcDhVb0pSeHBWeDBTc2JLcmIvRld3ZmIyMmZPRG1Mb3FreXIx?=
 =?utf-8?B?VjNEVDc2WnU0TWpuTFF6dmhFd0dUeHBTaHZERmxDOStzbmRjMUlZVFpKek45?=
 =?utf-8?B?ekVSQjlNNWY3VWlsZHk1T0NCcDJDRFlqZVVxZnMyMi9NbW4xQjc3UTB2QmZV?=
 =?utf-8?B?VjVZL0dIdks0OFZyb2ZBdC9mSmtHZ1BibE1RWk9CSTUrWmN2aGgxaXVGRnJY?=
 =?utf-8?B?R3ZjcHdXVWxCWDJ1OXRZb2VuNWRIM2psTFlCQmcrWHdrb2o4OVpCRDF1QXFG?=
 =?utf-8?B?VlpocnF5SkdBPT0=?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b555d5d5-87b9-4244-d399-08df5a8b5bc2
X-MS-Exchange-CrossTenant-AuthSource: SI2PR04MB5895.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:11:10.4069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR04MB7739

The HP OMEN 16-am2xxx (board 8F1C) embedded controller resets the
thermal profile to balanced when its profile timer expires, about
90-120 seconds after the profile was last written.  When the
performance profile is active this silently drops the CPU and GPU back
to their default power limits.

The existing omen_timed_thermal_profile_boards[] workaround cannot be
used here because it is only consulted on the is_omen_thermal_profile()
path, while this board is handled through hp_wmi_feature_boards[].

Add a profile_keepalive quirk to the board data in the central DMI
matching table and a generic keepalive that periodically re-applies the
active platform profile, well before the EC timer expires.  The
keepalive is stopped when balanced is selected and is restarted after
the initial profile setup.

Set the quirk for board 8F1C.

Fixes: 2cd10a35f3f0 ("platform/x86: hp-wmi: add support for OMEN 16-am2xxx boards")
Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Link: https://lore.kernel.org/platform-driver-x86/f7612110-b309-2c81-690f-0f43e0520ab8@linux.intel.com/
Signed-off-by: Shuwen Bao <baoshuwen2013@outlook.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 80 ++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 0069af868..b22108dbd 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -154,6 +154,8 @@ struct hp_wmi_fan_profile_params {
 struct hp_wmi_board_params {
 	const struct thermal_profile_params *thermal_profile;
 	const struct hp_wmi_fan_profile_params *fan_profile;
+	/* The EC resets the thermal profile to balanced after a timeout. */
+	bool profile_keepalive;
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
@@ -178,6 +180,12 @@ static const struct hp_wmi_board_params omen_v1_legacy_board_params = {
 	.fan_profile		= &victus_s_fan_profile_params,
 };
 
+static const struct hp_wmi_board_params omen_v1_legacy_keepalive_board_params = {
+	.thermal_profile	= &omen_v1_legacy_thermal_params,
+	.fan_profile		= &victus_s_fan_profile_params,
+	.profile_keepalive	= true,
+};
+
 static const struct hp_wmi_board_params omen_v1_no_ec_board_params = {
 	.thermal_profile	= &omen_v1_no_ec_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -193,6 +201,11 @@ static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
 	return active_board_params->thermal_profile;
 }
 
+static bool hp_wmi_profile_keepalive_supported(void)
+{
+	return active_board_params && active_board_params->profile_keepalive;
+}
+
 /* DMI board names of devices that should use the omen specific path for
  * thermal profiles.
  * This was obtained by taking a look in the windows omen command center
@@ -375,7 +388,7 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
-		.driver_data = (void *)&omen_v1_legacy_board_params,
+		.driver_data = (void *)&omen_v1_legacy_keepalive_board_params,
 	},
 	{},
 };
@@ -581,8 +594,8 @@ static const struct key_entry hp_wmi_keymap[] = {
 };
 
 /*
- * Mutex for the active_platform_profile variable,
- * see omen_powersource_event.
+ * Mutex protecting the active_platform_profile variable and serializing
+ * platform profile updates, see omen_powersource_event.
  */
 static DEFINE_MUTEX(active_platform_profile_lock);
 
@@ -594,6 +607,53 @@ static struct notifier_block platform_power_source_nb;
 static enum platform_profile_option active_platform_profile;
 static bool zero_insize_support;
 
+/*
+ * Some boards reset the user-selected thermal profile back to balanced when
+ * the EC profile timer expires.  Re-apply the active profile periodically to
+ * keep it alive.  The timer on the known affected boards expires after 90 to
+ * 120 seconds.
+ */
+#define PROFILE_KEEP_ALIVE_DELAY_SECS	60
+
+static struct delayed_work profile_keep_alive_dwork;
+static int (*hp_wmi_profile_set_ec)(enum platform_profile_option profile);
+
+static void hp_wmi_profile_keepalive_update(void)
+{
+	if (!hp_wmi_profile_keepalive_supported())
+		return;
+
+	/*
+	 * The EC only reverts to balanced, so there is nothing to keep
+	 * alive once balanced is the active profile.
+	 */
+	if (active_platform_profile == PLATFORM_PROFILE_BALANCED) {
+		cancel_delayed_work(&profile_keep_alive_dwork);
+		return;
+	}
+
+	mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork,
+			 secs_to_jiffies(PROFILE_KEEP_ALIVE_DELAY_SECS));
+}
+
+static void hp_wmi_profile_keep_alive_handler(struct work_struct *work)
+{
+	int err;
+
+	guard(mutex)(&active_platform_profile_lock);
+
+	if (!hp_wmi_profile_set_ec ||
+	    active_platform_profile == PLATFORM_PROFILE_BALANCED)
+		return;
+
+	err = hp_wmi_profile_set_ec(active_platform_profile);
+	if (err < 0)
+		pr_warn_ratelimited("Failed to refresh platform profile: %d\n",
+				    err);
+
+	hp_wmi_profile_keepalive_update();
+}
+
 static struct rfkill *wifi_rfkill;
 static struct rfkill *bluetooth_rfkill;
 static struct rfkill *wwan_rfkill;
@@ -2111,6 +2171,7 @@ static int platform_profile_omen_set(struct device *dev,
 		return err;
 
 	active_platform_profile = profile;
+	hp_wmi_profile_keepalive_update();
 
 	return 0;
 }
@@ -2492,6 +2553,7 @@ static int platform_profile_victus_s_set(struct device *dev,
 		return err;
 
 	active_platform_profile = profile;
+	hp_wmi_profile_keepalive_update();
 
 	return 0;
 }
@@ -2508,6 +2570,7 @@ static int platform_profile_victus_set(struct device *dev,
 		return err;
 
 	active_platform_profile = profile;
+	hp_wmi_profile_keepalive_update();
 
 	return 0;
 }
@@ -2703,6 +2766,12 @@ static int thermal_profile_setup(struct platform_device *device)
 	const struct thermal_profile_params *params;
 	int err, tp;
 
+	err = devm_delayed_work_autocancel(&device->dev,
+					   &profile_keep_alive_dwork,
+					   hp_wmi_profile_keep_alive_handler);
+	if (err)
+		return err;
+
 	if (is_omen_thermal_profile()) {
 		err = platform_profile_omen_get_ec(&active_platform_profile);
 		if (err < 0)
@@ -2716,6 +2785,7 @@ static int thermal_profile_setup(struct platform_device *device)
 		if (err < 0)
 			return err;
 
+		hp_wmi_profile_set_ec = platform_profile_omen_set_ec;
 		ops = &platform_profile_omen_ops;
 	} else if (is_victus_thermal_profile()) {
 		err = platform_profile_victus_get_ec(&active_platform_profile);
@@ -2730,6 +2800,7 @@ static int thermal_profile_setup(struct platform_device *device)
 		if (err < 0)
 			return err;
 
+		hp_wmi_profile_set_ec = platform_profile_victus_set_ec;
 		ops = &platform_profile_victus_ops;
 	} else if (is_victus_s_thermal_profile()) {
 		params = hp_wmi_thermal_profile();
@@ -2758,6 +2829,7 @@ static int thermal_profile_setup(struct platform_device *device)
 		if (err < 0)
 			return err;
 
+		hp_wmi_profile_set_ec = platform_profile_victus_s_set_ec;
 		ops = &platform_profile_victus_s_ops;
 	} else {
 		tp = thermal_profile_get();
@@ -2776,6 +2848,8 @@ static int thermal_profile_setup(struct platform_device *device)
 		ops = &hp_wmi_platform_profile_ops;
 	}
 
+	hp_wmi_profile_keepalive_update();
+
 	platform_profile_device = devm_platform_profile_register(&device->dev, "hp-wmi",
 								 NULL, ops);
 	if (IS_ERR(platform_profile_device))
-- 
2.53.0

