Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903883;
	b=iiounDYLp3Gd5Q2gmtX4niwNua5C9sngCMDBpQlKLYkVNVcm64RblQHG99lmtr1Qdjzk
	 cSk0SIYL1VID3S9HWLaw8J5varVnfKw2+OcNpsYiDl9dSeG9HKCLBYyXLp+t2wRKO2pPt
	 mhmzvGiFPsB34Y7g5fpMzNmh8Ztko+b47fac2Gt51Qe3dxB+bbgnBmkT9q8HZQRutTnzH
	 3TmgfGJ4YuEkBmt2MSI4iJt5wMcxoBDUr8txKbnJr6ZAlY9djLQb5Fdw1E48DLDkKj3RZ
	 tJpjLxA0XPeTvcnG/evo68L5uE+RPOZTEKUN9yrbU2UDk5Ivb2OPElMI/O3SnjFC5Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903883;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=bM+XKku3KS8RmfoKx9/c3TdQ8YCbqcyRhNubywFX9IY=;
	b=eqY8ot835aFk570MtnryIIZATyXuLJ9tl3qBU++tt5BGt5HwIYnC1joswpOkcWojimIL
	 zNC5nQhHLNtAuD2GA6fViihKKCgZYhsHrqXGku1S/vfMfyHPyaB9+GGq+Sv6AK0nY01AX
	 SzRE/gwjvtPuG9TZO1O4/jwYN5pJ/aNpKZYmeNvysyFi7vlb2MEpBtfd195mU4//yhJci
	 bgaxtjF15rL0xUfo2hOcdzIrv9j0q3aJhokxPXHTgBNm20cl7ZGlXt6W0kzKzC+3W3GJh
	 MrxfbQLc8DNwuonzb2YpZat23s57MBylavFZom8FtianxmcBxx6Ki8pakDlFmZZMniA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=J9MJvQkm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.56
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012056.outbound.protection.outlook.com [52.103.66.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D651F606A33B;
	Thu, 10 Dec 2026 11:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D651F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=J9MJvQkm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TTPAWCFIch/g7dl4oVAYrW+tIwDJxp554Uj8nOe2poGeJ6g5N8c7DqKmMS9+XoS6xCOW0+xXCoVESPmgF9jFeXS244yYyRIuIi0340AfKCdCiB21u+hRpW7/nBR5Fwg1d609u5cybvSiDg9PI4lDE45ihtgtI/OiuQ2/RqCvK1cCgdxXXPhkk5wjAL8fmu4Vt5cFhFd4VzpUkCtO/GzH6DPUxnL8OLL9fF9K2ZP/qejA7BxPD1VCa6SnHkMLDZZ1pgcUGDD8/Hvu0UX+Lg5iwzA8NgGObz4v4NuK8PinvghQ6s6GQFq81xPiToiiCObcS7rIItPvHUHgONHOmcgioA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bM+XKku3KS8RmfoKx9/c3TdQ8YCbqcyRhNubywFX9IY=;
 b=o22iR8Hy08HqjL8VJ+dUIsQXX3R/R8M1hQUwkNp0INUkQ7np3GPEcIhiZssMpYXYH83aP1zUPjLiGMShEwlRyESCEU8GmPP1QY979y7okaufMlqGUnhq13KTWCmj4TusrQY2tQt/xKEin/3z0hU1asOTeWd2aZG3XnT6S7DC6Xl/xw0TRkAlnS50wueras9Cm93eGrpiIhQ6D0kgyPmyPFwnGpuDPfYYblOraEE7bC3IPEoyCm1rLKT6uAPi4UjUjFR5FPsfbmgL2eeEtHdt9PJK5GcqFqCDyNRAZBvrWqajKLk0RL7a1/bmyYF4B6rEz4hXUSpAJq2hq9VQmdw6kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bM+XKku3KS8RmfoKx9/c3TdQ8YCbqcyRhNubywFX9IY=;
 b=J9MJvQkmPx3bB+fuX/dDyUWFiGN46HfBxQylVp76JjSgg3Zocl3oJHVB/i7q9+eQ+qFvvaZFKPqF1dgxTOOMKRZvTNLVE5uy5sJLW5fD/2oEo74RriO0J+4Xx2QA/nwncfGfPry0qEhC3cmgGTaOf5Gx5y9iC0mIQR8/+p4/oogLr+m6fpdXTwRYtpPxpes+a92+B6TMSagratPYKjRetoJ7Nh3MNceoFxebHhOJ643oluKO8pnlbGLrsp6qDaW8PhycDwe0yZ9j/4cTDECjokp4jn/BGJYLHJLcaNY6GnJw4qhqORNcp2uUgkb6yHEAPyJTuCAFBcAJkx3f3+V40w==
Received: from SI2PR04MB5895.apcprd04.prod.outlook.com (2603:1096:4:1eb::6) by
 OS8PR04MB8162.apcprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec 2026
 11:57:57 +0000
Received: from SI2PR04MB5895.apcprd04.prod.outlook.com
 ([fe80::eca5:8fa:ae90:10b9]) by SI2PR04MB5895.apcprd04.prod.outlook.com
 ([fe80::eca5:8fa:ae90:10b9%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:57:57 +0000
From: Shuwen Bao <baoshuwen2013@outlook.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: "Hans de Goede" <hansg@kernel.org>,
	"Krishna Chomal" <krishna.chomal108@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>,
	"Emre Cecanpunar" <emreleno@gmail.com>,
	"Suryansh Singh" <technosfan14@gmail.com>,
	"Radhey Kalra" <radheykalra901@gmail.com>,
	=?UTF-8?q?K=C3=BCr=C5=9Fat=20Abayl=C4=B1?= <hello@kursatabayli.dev>
Subject: [BUG] platform/x86: hp-wmi: PWM_MODE_AUTO pins fans at minimum on OMEN 16-am2xxx (8F1C)
Date: Thu, 10 Dec 2026 19:57:42 +0800
Message-ID:
 <SI2PR04MB5895DA144154198DD0C218B6A2542@SI2PR04MB5895.apcprd04.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0004.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::15) To SI2PR04MB5895.apcprd04.prod.outlook.com
 (2603:1096:4:1eb::6)
X-Microsoft-Original-Message-ID:
 <20261210115742.49705-1-baoshuwen2013@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SI2PR04MB5895:EE_|OS8PR04MB8162:EE_
X-MS-PublicTrafficType: Email
client-request-id: dacb4a63-254d-4a1d-bd6f-4008bdd38810
request-id: 04df8172-8fe6-4c7a-d2f4-08df56b4d442
X-MS-Office365-Filtering-Correlation-Id: 04df8172-8fe6-4c7a-d2f4-08df56b4d442
X-MS-Exchange-SLBlob-MailProps:
	AlkLxVwsndm0VyxXF8Qt58maZsxVls0aZhjqXfOIr4d9fI00ETs0oN7C/8xsueSfXR2HT3kBrkHUTBEPV7qO60WiRB5E+cOuTjOe+CXLEsJRFi9Q2+rve1VrnjOVBmW6qYAeSby+TwaGA4F8MHIHDBMApXvFgIod5al66mZEORXbh5yPe8EHH7HLzZTPHyoz4I9HK3RtU9JFjq+ce6Tvd28ljFDTb8zRTvQXYodQmqJyIx3ZKZ5AfP1cOv0a7Q+ZpajhBuc1TSVRmDQ1p1vtagXQR+6YcZ956umkZhBys12+K6lFLfEpx8Tie+ixWoH5Lfoa1Dp7h77eReyX34bCPvtmhUpIBvW2SVkYYQevpSqA/fkV2437FvqnDpVsqVYQGTZd9Sv8NtBsztw3oQBIoO//Ry1bC93ahZtq05ol9bktNZ0BX/gqmd7D0vOGNTUeEuFhFix/XsaLJLxnpyDOvJm7DR/dbWvfcx77N2URWQ46TBsb1ePPVMiVt4RiIlx7TRja0hXH3MTq+MJTDeriWVhBCoH3atGqZDVaZr4d1k8iKQ0FJpZxDRMcCtXSqI0R/QfFx9RMoqDdslb3UUB5uav6J0KDoMMb6kQW2YXVU+mMiM0IaiA3f8fJRyW4mpEekKbwsqW+y93muqvFYg2ssosg5gkwd5e7i0ZrTKKbuiAzXc5OdMu3yc/Ujm44XmqohICOYrhG5wnr3iAdhCBujYbckJq0E3MH187+j/NIc8NspQCNzH2W/LXuj0X2tQApogkwcvQWCyqBVRVrLC1ymeO5WMYXHkeh
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|22091999003|8060799015|24021099003|51005399006|5072599009|25031999004|15080799012|6090799003|23021999003|41001999006|19110799012|25010399006|260925184616899003|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?bWZoUWJUd1U1TEgzUFgrSlR4QThvRFA4aDFZc0lhWlpXaTA3Y1hic1ZyS01C?=
 =?utf-8?B?VWIvLzUrNDhEbmtjNkZtSklUTDZRVlAwalJOVVRXdDBvek5objlNakgxRC85?=
 =?utf-8?B?KzczQUUwYVdWZ2M0OEVYVmVzUUo1cXFMcDYxNHdTTGF6TEZmU1A5UmhYU2tu?=
 =?utf-8?B?NUc3TG1aTkpkdlBtVkpNUjNiV1N6Y0xPWENDSXBuUDFPZ29RakZwOHBvcHBk?=
 =?utf-8?B?Y2ZNUmNGeTBZYU1vSHh0Zm5GUkx1K3gycmowcjBJemMzd1VyNjFxYUM5OXF4?=
 =?utf-8?B?b3pzUm5JMEtjRS9nYldpRW9Sa0ZybHVDSEU3OVpua0lmK0YrVjZ4c25la3lC?=
 =?utf-8?B?eTBjUTE5YXZVN1dPMlA4aGczOGRZVTE2WmdZdGlmZUNlMHZZZWJGZlV5Q1hE?=
 =?utf-8?B?eDdPSWhXbWNHSzZNZkFLWGJoemZ0VWY4aStvMnZXTVl2ODUvaFhVREwwVVF5?=
 =?utf-8?B?ZHZIU1J5NmYzU3lGbFl3OTVLUnljdFJ2VkZyaDRZd1lYRDhxdUFmOEwrRFRv?=
 =?utf-8?B?UjdXM0F2UVIrVHp4VW11ZThWUlIyZkpZank2bUxDUnVpOFNoL2hSQkRQMzJT?=
 =?utf-8?B?RjQrbTZINVJVNXJXdmkwU3NKTU9uQW5uM2F5QW40bmZXTlBDaWczbEhMS0I3?=
 =?utf-8?B?T0VQd1dZcm1DdGMwcHJmQzFxOWpFNlVxS1hVZlV5OEc0NlR3ZWhKZTVaTGNj?=
 =?utf-8?B?T2gzTWVsT0lhZXhOM25ZK29XZXRUWG10aFVncE0rOHNGRjZycDVtMkIvSzhR?=
 =?utf-8?B?Q0RVMU91N0d6S0FBZ1YzZHdxUFJEZXhndktuR1NmTkNOa210amNZbnNabW9p?=
 =?utf-8?B?anRNVTNHcUliSmhBRzM4VmI5RmdLWVdodndyWFY3bHJiM2NPNFpRZWI4Y2pv?=
 =?utf-8?B?dDZIMEF0WUF0ODVZTTN4ak5BRDNUOGVla0FDYVh1ZGNUNWJnT3d1L3F6RTdN?=
 =?utf-8?B?K05hRGdLMi9jZGxWTGtZMTFTakZJLytBa3ppdExSait2V2g4bGpvZkRjN2xI?=
 =?utf-8?B?aUUybS9Ya2pvanNJQWNXWG53c0pKRkhJdHdlQ0FOQWlpWmFjU1B6UFc1YUZP?=
 =?utf-8?B?dXpZZHVPbDNaMkRyamVxb2ZmZmtqRXBQcytNeks0MFFwcG5Wbnp0YStRR1d0?=
 =?utf-8?B?OFV1YVVhRnU5WXlkbnBNdmFCQlBWcDlhbG9WVUdIeERqZGd0MkhqZkd4U1Nm?=
 =?utf-8?B?bldWYm1KNTZKMDY5WGhmR1NMRk5yS2ZlR2hKYUI4S1FLSVJJSXRoNmllaGRz?=
 =?utf-8?B?YXhwNThoWHJOQzdGSS9OZ3V4YUwwbThtUFEwRGMrZmtqSDNkV0FudDgwQ3pa?=
 =?utf-8?B?SlVOOS9TdDNma3h4aTBwRm91VzA1dExzeG1PWEJuOUhWRXU5WGdUYTRyU2wx?=
 =?utf-8?B?aUJRQjFhQnNXSjlSUW9IWk1seXQ0cnJpOW1pVjR0Y2dDU3kwZzlxeHNGcnQ5?=
 =?utf-8?Q?lKMLKXRi?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TzZxZjhpdG8rZzNIM3dzbUtUUDNkU2VFcy9TdnZ1WEZWcjdpVGJHOElmaG5l?=
 =?utf-8?B?K01rTGhoNk54YjVPZFE0SjduNGNwUElXdnBqV0h3Nm05VXJENG9GMEROcmZw?=
 =?utf-8?B?SVY1MDE2NTN6ZG0zWm5aOVlEYUFPNTNWb0lSdG44cTlyay96Rng5cXM3Mk9i?=
 =?utf-8?B?Kzh0emVqK2ljRStoeE9KZ0NnT2ttZVZ4eHRsNzBMdEdsUksvZkRPOU9qcUZZ?=
 =?utf-8?B?ZktGeE1Wa0psejd4bzdtRGZ3eFh0QzdhN2VzYXZvUERRUzdvaU1wYUFPOXN1?=
 =?utf-8?B?OThyR2VIdUpSeGNnbmhwV1NKTlBDNlJvdWIyc1RPYXM0SysrSktHcDNLRk40?=
 =?utf-8?B?VXhLUW16eEVCdUhGZm01M3V6UmxTMy9BMVdacGVSYTZjcFZLTWRlbUZ2VGtx?=
 =?utf-8?B?NkV0bXZjWXJrS0c0WExIYXBrdytwWHk2SmVKanRFeWtramUvUjltQUcyZi9m?=
 =?utf-8?B?TWRobkIzWmlPeG04aWpWUW9udVdweUpFOFAva3VRbG9XcVluS05Kd1p6b3NL?=
 =?utf-8?B?U3FXa014RXBkNDZsRzg5Ty9mYTZXT2ZsRW54cVBlYllTYjhMOWNLS1ozT1B5?=
 =?utf-8?B?UEVVVjFkNjFkc2gvOXZtcUlUaloxV0doajk5NUVEQ0xUc0FsWWUxeHZwbnpt?=
 =?utf-8?B?dkpjb2ZCZmJIN1NUaFVUdnNGcjVKTDlNRGZ1V0RFZ3FzdFdzRFduK3hMU0xO?=
 =?utf-8?B?eWoxUUREV2VUMjJRbXdtTlV0OVpQa3VBL1pjazl0SXFXcGpucE5DTkpqbzNp?=
 =?utf-8?B?N0hJUG9BWjJhQW1aU1o5MFM1UHFOeVV1ODZhTkI3ZXBEMzNMaTBML0ZOTjdm?=
 =?utf-8?B?cUlGTlVnVHl0TkVXYjk0MWFrcktoV0M4Ny85SDRwUWtvT2NHMGNyakE0WTN3?=
 =?utf-8?B?NlQzODdxYmZMUEw2QUVBZmJUU3MvNXQzTWU1L0ZmMGNjeDVvMXFZU296cmc0?=
 =?utf-8?B?THBxRmhyMVp4QjlOMVNYNTczMzZzcFZWTTRpQUN0bzZDTzZQaThGa1NWZ2ds?=
 =?utf-8?B?WWFNbXp3S1hSZHVKdmFQMFJjNlZ1UVR3M2ZwMTFHVllSOTI0WWQ5TTRaVkRJ?=
 =?utf-8?B?ak1XMU83eEM1QWtxWnNWY3dzVWhaVTN0YU5KTzZxY0R3TkFTbzNsMWJLeE0z?=
 =?utf-8?B?eTh0WUFTNkVUNWFhNW0zdU00SVZHUTVWR0J1bENjR0twZFBUKzFQQkZuYklG?=
 =?utf-8?B?RE5KUFR0ZXZnYmpjcmFzNDE3T203SWZpS2JZbW16Tk1BVW1PVk5PVWZINUJC?=
 =?utf-8?B?QTE2VG8wc2Z3STFpYXhEbU1yV25JcysxZkZtOHFOOUhzVHl1bkovTk1VMUdH?=
 =?utf-8?B?cW9oYTJnVEhCK05ldndJaTZSai9TejdyczVlWCszaFlZU2pxZUtrbDdGeEdW?=
 =?utf-8?B?STRRcWYyZklDeUM5eVpwUytQekhkRTZFZC9JTURsY3JSSHZCMGs0US9CUG5h?=
 =?utf-8?B?dm1vRE9jNTJ3VnFyREhIL1Y5bjNOczBkS2ZreXdtR2k4SzE1TXhaeUh6djJF?=
 =?utf-8?B?OTZoQTh5SndGdUJ6cmlhUlM1aHVkRnFZMDJyVmtma1B2RmlWMVYyV3ErL2tP?=
 =?utf-8?B?MTl4Nkw3MVJweUxVUnRFNTJKTmJvWkY0MVlXZGZpS1pqQ0p2ZWhNclYxQlpC?=
 =?utf-8?B?Q3RWc1c4c1FJeWErU041THgxb205MHhCU1RCdm8vSE1sc0RENWtEWkpjY0N6?=
 =?utf-8?B?cG9wT1kwMXhyOVFVTWx2VTNCR0krY1NhZmtUcG1lNEw0L3AwQXlvODFFSHcy?=
 =?utf-8?B?c2VVaUxTZ0o5SDk1a3lCVllLcTQxUktyMjc4c0FkQ2dsVWJHZmljQ2VnUFUw?=
 =?utf-8?B?cXY2RGQxZ3p5YTA1Wmlid09ROTZpUHk3RnA1Y3NnWmlzdWQyWVRQL3Z1UjB0?=
 =?utf-8?B?cG43QWYxS1VZOFJDMnNjK1lpd1M1SUhmQnpyK0pmejBUUEhNZ2c1OTZGTCtk?=
 =?utf-8?B?RnhYTDdJQ2U4ZEN1UDUxZnQrRHd3cVl5VlBjSlgrcDM5cUx1OWRLQmJwcWdx?=
 =?utf-8?B?RXFxa3pJWWJ3PT0=?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04df8172-8fe6-4c7a-d2f4-08df56b4d442
X-MS-Exchange-CrossTenant-AuthSource: SI2PR04MB5895.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:57:57.0849
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS8PR04MB8162

Hi Ilpo, Krishna,

Feedback from using the hp-wmi fan support on my 8F1C board (HP OMEN
16-am2xxx, Core Ultra 7 255HX, Linux 7.3.6):

PWM_MODE_MANUAL works as expected. pwm1_enable=1 plus pwm1/pwm2=229/234
gives 4500/4600 RPM and drops the CPU package from 90°C to 81°C;
255/255 gives 5000 RPM and 65°C.

PWM_MODE_AUTO does not. With pwm1_enable=2 the fans stay at
1500/1600 RPM even when Package id 0 is at 90-96°C. Re-writing
platform_profile (balanced, low-power and performance all tested) does
not change anything; fan1 stays at ~1495 RPM. It looks like the same
problem as the 8C77 report from September: AUTO goes through
hp_wmi_fan_speed_max_reset() -> hp_wmi_fan_speed_set() with
HP_FAN_SPEED_AUTOMATIC (0x00) for both fans, and this EC interprets
0x00 as "minimum" instead of "firmware curve". On 8F1C it doesn't stop
the fans completely, but it makes AUTO unusable - the machine was
already at 90°C under light load and climbed from there.

One small detail: the hwmon directory exposes pwm1_enable, pwm1 and
pwm2, but no pwm2_enable; the single enable covers both fans.

Would you consider a board quirk for 8F1C that avoids entering AUTO,
for example rejecting pwm1_enable=2 with -EOPNOTSUPP or falling back
to a safe manual duty, until the correct AUTO value for these ECs is
known? I can test any patch on this machine.

For now I'm working around it with a small userspace hwmon fan curve.

Thanks,
Shuwen Bao
