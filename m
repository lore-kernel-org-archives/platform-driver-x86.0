Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744670;
	b=Qgj6I5amRKeBl1LdKjXw5ub9Sxskn3O7NJWizAOpmuN44ZS5LvIiFOfcjBIJTe0jGoNA
	 JvpRSnAxw7bhsCVU+5eRTx0mkjBQtoplJ+0iYdGqs64oO1Y/msL/FR8wvRZJNj2qUuPTL
	 PqGRArSsNQsf4TcOGlTI2bpO7bQdSO78yirwfjC+PgXKbbY/cEeiQK986apoiG4hf4OTZ
	 nURJerquQ2Y4W88eX+rqi7S61eoxEibJ4y2Kzi4izfSX4qLu0t6+f+IalCfsmCZTRivGP
	 HW0fCaN93JJ9eFjYRTYhnJX7RIgZJIfVppPHWFNessaBxtpQ8SWjENaO7QN734EeyNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744670;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=HIYb+fsdjlAYZbjjp9pG4Kx2fOa1NxmL8dx0CWx/++o=;
	b=tFu8Y1sfgov2zeNfr6uNsfsqsrjocb5wPk0Jeql2ciLp5gQ9qBmyD6llxWmt5GsYLBwH
	 g70tJCY43Jd7L9XhvUCZs06ibzMUh4Qji9u5NroPB01iZ1pAgUN8tAMhj8ID0DzMT1VBQ
	 FytQkPvfSQ8wNErvZo7+JkvNyRrUGrguV/HAXrO/FxUq19ojr0offNxntqcl61SsYQMpv
	 UJC025bWQFBy7Nw5eB8NGkpqkZJ/5ofVEV0ZITW2Mnf+9UIAaKGOx2dwaaNhyf0zLknZb
	 +TJbD3zp/X58UwV0O6uZD2v6O1Kn+O0x9oo6IL2jP1OM7bhbveUmT+iuvisEy4/ez2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=MCqS8jgT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.14
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010014.outbound.protection.outlook.com [52.101.84.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F063F606A33A;
	Tue,  8 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F063F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=MCqS8jgT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MSw5IZRNrJLzKN5CmP2stbkcPfTeJSu6o0lGiKGvJeF4fhIqLi+5iUl3bZKEU5ZAX4odho+dgv14mnkXa5SXXZbEfQWYnuqvayW32zYc0bifzQS5a5NRpn6+D8/4xcwc58l1hfzVpAPK1VPH6Rdk7XJA1M9odK+ZWyP9RcmuVQe4NJwXEleXRYANx7G+rZ9Xm5x6DHeWIDHmu9RZCTU8Ud3glgA/I8S2ko/KvYomI/km9J8b2jIIQHnAakIwomONyr+3Em0un4UmdwjXx7WNpmn6zrr38c7w3rETJXsA73lSvW8EuDgtiTYG7Hbbn+gbzgTR59DfWiwUK4d04by44A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HIYb+fsdjlAYZbjjp9pG4Kx2fOa1NxmL8dx0CWx/++o=;
 b=EEyyqEDiOEskDtWuao+Z2PITNF2DkX2tnIVHqP6qMk2OryGiF8tV7U77NhP9Zdsbu8lBmTpm+0mUibxCGG5XyfABlps+BalmlyUjI4qnDmy6ln81xUy8dISv/NikAxjm/WgMQNWpHr15kfLDEY6SUj79Nl29cNM2wAivYqHF/yvt6+eouFf5b0DVDUJMe3C3nHAVCv1FtSe/xLIQamIIiPPIPHL6DfXVZRCbMjT0N6Tj8KxHkA7fZx2VPgMaBhx6ni7CAU8UgzO48dN5sVZVPTnt/Cy2DVrBCyd5KC+I/q/J1VrqYiDq1K0qAmhKuGy+EYj4GNxtRrTkUpesFZ8WcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HIYb+fsdjlAYZbjjp9pG4Kx2fOa1NxmL8dx0CWx/++o=;
 b=MCqS8jgTCXudD28dp4TuOTO68Pyg4Xm0BQldShYy+5kEYspVnOy2ucWc1KchzixpAcw9Z2dFpdYsJ5pe8NjKbur+aJK3QXdxXHLuS2FrlmiV+E1sR783kKsOysItLA9vxGmXtpPtq8dzTcL76iAnjXoORWAOSI75ngRDCYMCREz46AHg+GO7nfoXjolSTpN+glNhQGLn/CVo1unS5Clc8nTqa2dlLDyX81GQ623/KZwo4WED7KBhpXEY3wDiBWMcGZEz/hyu6h8qK7tQr2oiQQ6gd9Or0/NIcjT51vRWl7TszB4XgPQw+105JJCkeDaJ9fYzqDL3PhQU6lUOFl+oBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com (2603:10a6:803:57::26)
 by MI9PR04MB760823.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 15:44:25 +0000
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012]) by VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012%4]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 15:44:24 +0000
Message-ID: <3aee09df-b8e3-4c67-9095-1153219d306b@criteo.com>
Date: Tue, 8 Dec 2026 16:44:23 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] platform/x86/amd/hsmp: Unify per-socket sysfs
 metrics
To: Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
Content-Language: en-US
From: Erwan Velu <e.velu@criteo.com>
In-Reply-To: <20261116155147.769630-1-erwanaliasr1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: PR1P264CA0162.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:347::16) To VI1PR04MB5310.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VI1PR04MB5310:EE_|MI9PR04MB760823:EE_
X-MS-PublicTrafficType: Email
client-request-id: c8c5d64e-75c2-4474-88d8-22fb7d565e3a
request-id: 661892cf-3cf6-44fb-ef90-08df554222aa
X-MS-Office365-Filtering-Correlation-Id: 661892cf-3cf6-44fb-ef90-08df554222aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|22082099003|6133799003|261009223027099003|18002099003|3023799007|4133799003|261028144727099003|261022075727099003|261021130227099003|56012099006|261102130727099003|261021135927099003|261026121527099003|261022105027099003|261102123227099003|261022115727099003|261026130827099003|261022113327099003|261021121427099003|261026140227099003|261026135527099003|261021133027099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	gmGcgUPgb+ZGQKOgPMDle/4rFo1dOHpX2i3IJbwriba4wJpbJFDWhyxIG/5PnGkgu8zPcfYJb8FjlfHQfi4I8WFpPB1EmR8oUR7UF95T3Ynoe6/OFMiIT1PVTbnl+S/ajA9JJxsxkIa+O7ISLLyVWqp5mTsdS4sW5Sw+5OeajXQnPMzOJfNWlsqEgvB2c6YLlWhBf7HAemsn+IlokBEewCWHYX20HsmG+gnzOFm5JnjfmFObQVKjPIGpbgzuq41+oLS1bgj9prFT+Ppqj8N6wMZ52ef3x838VOUrdTjvZzTjWINoEVY0C0Gp8FRZUqMW0ixIa6x4EtaFYyRhMdTj6JGCIsnRvgZuGr8UH4B9hXbLLzJYfeeuCzUXuOYhRMa+/g+vB39tc9gzCuBh3G9FpXzwkkJnsMq9Y4VbJJqB3g8ahCWTln4noug83Mp9qIa2R/GA/R9CaT2X9imT0SW7sBNLg2SaE1cVjwvl8znVvL5h3j8DoS+8EmyIyaBeLjIQ0Uy+2pB7ji+qnn/ARXbPMgd3takVvw73sWc7F5mYwCyprDLAZPDtGcJaPo62Ym19xICS33WNIN/eAyAoARVLrQXsNk4FyNof5bLdIF82D0UtmsIOB/aPyyM4Fk1vekVC
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(22082099003)(6133799003)(261009223027099003)(18002099003)(3023799007)(4133799003)(261028144727099003)(261022075727099003)(261021130227099003)(56012099006)(261102130727099003)(261021135927099003)(261026121527099003)(261022105027099003)(261102123227099003)(261022115727099003)(261026130827099003)(261022113327099003)(261021121427099003)(261026140227099003)(261026135527099003)(261021133027099003)(10067099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eEFPVjRwUGVHWEp3N1hKdkJUWFdQd2VIRG9QTWlHdFVtZk9vazE5UWRxRkUv?=
 =?utf-8?B?Z0ZMUFpIeVJkaC9WTlhQOGxqTTF4N3hQbUpVWU4wTjJOcURqbHNxNU9wUnFk?=
 =?utf-8?B?Y2hueGJEenRQbkoxbkNBMHp0UWh2VnNaTlczcFNIcFpEK2h2ZEU0R3EweWpx?=
 =?utf-8?B?SzFsQzROQ05Xc0s3Mk9QTnZxT2ljWnQ4VEpaZzFzSFExall5bytkUW9CL0FN?=
 =?utf-8?B?TzdudXl4dkg5RUtPS0NhNUNpZnkxYzhDRS9kR0t1dDVrd25nbnB6UTdFOWt0?=
 =?utf-8?B?cEdReUhlWnF2bWdjS210VytDY0w2cjhkY2tkZzFMWlVqb2oxTDJxd0xJdVBt?=
 =?utf-8?B?RXZaVitXUTFXYms5NlhXN2lxWGNkVzBwbVlld21QNjJ0Mlo3YUF3OVlHM29Y?=
 =?utf-8?B?bUYxbU5wdWhhS2VNb0djcFJYVDZBdE1qNzRUZFRtZDFRRE8vejF3TmVydWVP?=
 =?utf-8?B?ek41VEcvMEU3MDZDWk0rU0dRWXBxSExSNDMyYzF6RExkT3VFcHF2RklOdHBz?=
 =?utf-8?B?d1IvdGRwZ2cwYmI0R3dtQ1RGZ3pxa05QQXNKTUFsNnA0c1FyUHZzUkovanYv?=
 =?utf-8?B?MHZlWG91NVVma2NFeStxam12TzFZY2pScWJmbUNXKzBRZitnWWFqQ1RQTW45?=
 =?utf-8?B?Tk9zK2luOVl6QW8yY1VVY3Qyb1BsbWc1V2xzRHFIQ09oSWt6Y3JGWUx4cmlC?=
 =?utf-8?B?OUllSENhaVVMeDZIUE9zbXpjSXhaWDZTeGxBU2lBaXJSMGc2dXYvc2I2UmJ1?=
 =?utf-8?B?d1o2R0FXMXVTdGFuVWZKcjltcGZmSGRza3U1R0g2Sk5OODhyeTN5NFhKZ2ZB?=
 =?utf-8?B?Z1lvUW10cytVUFZtK2p0V0ViN3lXY2ZWN0dVSndYbkE3a0twV3B1a3pXUmxm?=
 =?utf-8?B?eVpURklmT0FsVkZsN0F6MmFOMGtKRGt2TnhPRXZYSjZuMzBzcGFRd3JHRHhO?=
 =?utf-8?B?aEhJbFQ0aC9LTURXM1Mvc0U1ODRmMmJyS2w5c2o3Uzd0bVdrNzRCTnpBNUxn?=
 =?utf-8?B?ZThMOERGNGF3QUlWeTk4MEI4Ylcwc01xWGRuYUVZY3ZsTHNlOTV2U3FudVM3?=
 =?utf-8?B?QnlIRDVCUmRLUkFKdkt6c1J0S0Jha0hHS1VDWUp0MGFhWnd5VkJmdHVndFdQ?=
 =?utf-8?B?RkprdzR0aFVNNkRyZnBYS2F2RVNpSWNrRXpzbE9vNkZreU1HS0FreTI4WEYx?=
 =?utf-8?B?S2Rxd0xTRStxeC95WFh3MVVkVEZWVzU1Tjk4Tm9wNVFGMHRBcDF5R21yYnNH?=
 =?utf-8?B?OHV4SnJFM3ZKZzFSc05ZbVZsckZHVEVPOHUybzllOHovbEh6Zy9zNXAxZGNU?=
 =?utf-8?B?NEh5K0dEQWkvLzR3UU5rTjA0QU1sVGpNaXFmUWRQSVh5RmNxWEVUdjNkaXBH?=
 =?utf-8?B?QzhTVGhCaW1zMkZnck9DdEZNdTFNR0twd0NJYVJFZ3UzcTRITmpvZGlxWVlF?=
 =?utf-8?B?TlZaQ05GU2ZQbSt5RVhoMlFtQ0llWDRSMzZHWlNwaGZ6WDl1cWdRWkxXZVFI?=
 =?utf-8?B?NkRDUVpFU1Vqc0w2ZHJPZDJpc1ZxdEJnZVlhQ3hHYXlNa0RNVXhQa29OTmR3?=
 =?utf-8?B?MmJRdC9heTVRVDZhcml0QXBvVTVBOVoycGJ0Y0dYZDY5b2pDQVkyT1VXQ01s?=
 =?utf-8?B?WTFvMThhRG1OR3ozekw3em9vVTMvMXhMTGVaWVlyRmt3Z2Q1MWltR1ZTUW1M?=
 =?utf-8?B?Rlc2YUtCTi9OVXFrVGNhdFdCZGdJQU5GbFcza2RoWG1RdVJPaW5LOVJjY3dB?=
 =?utf-8?B?QVFnTzFsK1ZOenZ6d0NoTDZ6NmdZeHk2SEx4dCtMM3FmQU1ON2xQYTM3M2pZ?=
 =?utf-8?B?M1cyOXNOZEV5OG1pazd4SXhEVnZpbG9kMWFRUTF1dXEwQ2p4OHVmRlZNYVAx?=
 =?utf-8?B?WmZ2K0lzOTcvM0ZlODBKZEdPQnNxQURKaGF2cm1OQ2FVUjV1U3Z6ZEF2OFRy?=
 =?utf-8?B?VytxQ1U4cWFSYnVjR0liNlRvMDhtY0p3MWpkeEhzMi9ZazlDVy9ZTnBYb0Jo?=
 =?utf-8?B?TDZLQWVCRFpOOU1xeUF0N1VtSUQ2dWZZSkd6Qm4zY0ZUbVIrVmZ6U3ZiY0t0?=
 =?utf-8?B?RjduOHdJQXpRTWd3aThQSTBqVXRRcWpuN2FhMDNsbGdUSmpIWTlGZjhxRUpF?=
 =?utf-8?B?UFIvdEFBa0xFbXZsdTVONkRQR0xRYWk1K3FkbEtRYTYwMU5TT1E1U0xpUkhx?=
 =?utf-8?B?SXB4YzU0cm9Wc1d0d2c2WFJHVjNTRDNOU0h6Qmd1K1NIQ0IyN3E1eHQwRDVs?=
 =?utf-8?B?dVZic3FySGRTWVdSU3p1K2ptVGJRdDVqM05IMVpzazM0b3RRby9jUGxiYVJF?=
 =?utf-8?B?Smt6d1JTVExTRWxUT3YrU25SRzAyMnpzUjFGZklFeElIVnI5b0E2Zz09?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 661892cf-3cf6-44fb-ef90-08df554222aa
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5310.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:44:24.9333
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G7Sn7bU/JGWeo86cnXzZpdaosZykisoan0oDr0horUXylWK5YW2mR6QPVPrEqE0qDxMXFLkxfLl1VlmFkmlFvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB760823

On 11/16/26 16:51, Erwan Velu wrote:
> From: Erwan Velu <e.velu@criteo.com>
>
> The goal of this series is to ease server monitoring, by exposing the
> HSMP metrics the same way whatever the driver, in a format that is
> straightforward to integrate in metrics exporters.
>
> The per-socket HSMP telemetry attributes (c0_residency_input,
> ddr_max_bw, pwr_current_active_freq_limit, ...) are only implemented by
> the ACPI driver, although they are plain HSMP messages the platform
> driver can send as well. Systems probed by the platform driver therefore
> only get metrics_bin.
>
> Their location also depends on the driver: AMDI0097:0X with the ACPI
> driver, amd_hsmp/socketN with the platform one. "modprobe amd_hsmp"
> picks the right driver, but userspace cannot know in advance which tree
> it has to read.
>
> This series moves the attributes to common code and adds an amd_hsmp
> class with one socketN device per socket, registered by both drivers.
> /sys/class/amd_hsmp/socketN/ is then the same path whichever driver
> probed. The existing ACPI and platform sysfs paths keep working.
>
> Patch 1 is a pure code move. Patch 2 adds the class and wires it in the
> ACPI driver, patch 3 does the same for the platform driver. Patch 4
> exposes the pwr_current_active_freq_limit_source bitmask as a single
> hexadecimal value, whose interpretation can be centralized in the
> monitoring stack (e.g. Grafana value mappings). Patch 5 documents
> /sys/class/amd_hsmp in Documentation/ABI/testing.
>
> This v2 reworks patches 2 and 3 following Carlos' review of v1, and is
> meant as a basis for discussion: I would rather know early whether this
> is heading in the right direction, in particular for the class approach
> and the AMDI0097:0X ABI question raised in the v1 thread, before
> polishing it further.
>
> Changes in v2:
> - Replace the separate /sys/devices/amd_hsmp tree, its root device and
>    its hand-rolled refcount by an amd_hsmp class, as suggested by Carlos.
>    The kref.h remark from Ilpo no longer applies, as there is no shared
>    object to refcount anymore.
> - Platform driver: the socket devices replace the bare socketN
>    attribute groups. As class devices land in an amd_hsmp glue directory
>    below their parent, a socketN symlink keeps the existing
>    /sys/devices/platform/amd_hsmp/socketN/metrics_bin path working.
> - New patch 5: Documentation/ABI/testing/sysfs-class-amd_hsmp.
>    Its content depends on the AMDI0097:0X ABI discussion with Carlos in
>    the v1 thread, and can be dropped or reworked accordingly.
> - Collected Acked-by from Carlos on patches 1 and 4.
> - Rebased on v7.4-rc3.
>
> Tested on a Zen4 (Family 19h, HSMP protocol 5) server with the platform
> driver, and on a dual socket Zen5 (Family 1Ah) server with the ACPI
> driver: attributes read through /sys/class/amd_hsmp, legacy paths
> still working, and 20 unload/reload cycles of the driver while reading
> the attributes in a loop.
>
> v1: https://lore.kernel.org/platform-driver-x86/20261007125908.321186-1-erwanaliasr1@gmail.com/
>
> Erwan Velu (5):
>    platform/x86/amd/hsmp: Move per-socket sysfs attributes to common code
>    platform/x86/amd/hsmp: Add amd_hsmp class with per-socket devices
>    platform/x86/amd/hsmp: Expose socket attributes from the platform
>      driver
>    platform/x86/amd/hsmp: Add pwr_current_active_freq_limit_source_raw
>    Documentation/ABI: Add sysfs-class-amd_hsmp
>
>   .../ABI/testing/sysfs-class-amd_hsmp          | 120 +++++
>   Documentation/arch/x86/amd_hsmp.rst           |  24 +-
>   MAINTAINERS                                   |   1 +
>   drivers/platform/x86/amd/hsmp/Makefile        |   2 +-
>   drivers/platform/x86/amd/hsmp/acpi.c          | 345 +-------------
>   drivers/platform/x86/amd/hsmp/hsmp.c          |  19 +
>   drivers/platform/x86/amd/hsmp/hsmp.h          |   8 +
>   drivers/platform/x86/amd/hsmp/plat.c          | 155 +++----
>   drivers/platform/x86/amd/hsmp/sysfs.c         | 435 ++++++++++++++++++
>   9 files changed, 681 insertions(+), 428 deletions(-)
>   create mode 100644 Documentation/ABI/testing/sysfs-class-amd_hsmp
>   create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.c
>
Hi there,

Sorry to ping again, any feedback on this v2 ?

Erwan,

