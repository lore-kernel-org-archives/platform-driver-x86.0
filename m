Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797826097;
	b=B+Pj/YuIShYH3719cgs4RaWpMdmFaHIm9NkAXZ1vKAe8KeIFFAsk2DoJhwQMV6pJYSvu
	 e6tNH78OW+AUrn2bzNMc4b81KgP4itS1PxtH7Sf5e3PIE0qNZuGF861nvIyTOkJAvWyVP
	 BWWZDSUcTttspG6ChH7i5lNIjrCwuPIKLUhQplTDfKaei4CBhjfskJ2WMI0swW/eUkvRA
	 W6QsjMmJDlc6C3EoSbe7Z08RTNKCZk1hz6zNjCvU5n3d6a+8HDsg7fiCvAroTjAPUyPeP
	 iJmt4lvQMLjy3jBs5OeTYfYLD3/wODTZ2J8tcxegtaNTMVAEq46V5lSPbihybSG90jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=vgI14KNkohA5DDy+J3VSaHymPdmJDnkR8k4hEf+zRPI=;
	b=A0IAm25qHdYvjPWSYN8rVRjQYvLtqiOY4Q5Sj4BD0bb/xPgCQOrUr7L+bNjqob6s1jMP
	 nSEr80WU4ovPLoIXe1wtfy7MBa5jFzcVjWb97LoJoeoOFaWSLlJgsaowu6ElHVJB6lTjx
	 ZHM0RAk9uu/5/03I7C4Ylr5ia6DH7UAAyomx1nFG+nbK4nzIW+S+JXLwtBetOnTTuMVAG
	 yMegHOGg9+SacFNGOPY/1nHr9ioHPMLlb3CAYtjFmLYX6oiyGk5aYzPZUJQ/DwFKVqBqP
	 yjO/vyAIAN/ONW2/BWejU3BZoILAu/+LkrzIh69oUXYokJtZDPS1IbgaiCDZL2DwWSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="m0a/Go2v";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C081606A31A;
	Mon, 21 Dec 2026 04:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C081606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m0a/Go2v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797826097; x=1829362097;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=vgI14KNkohA5DDy+J3VSaHymPdmJDnkR8k4hEf+zRPI=;
  b=m0a/Go2vvwHHbbgKtcj2ZJOBgmZ76HVVM+hZK6XNxvjy3nZVs52uvQ9r
   vAqGysMVwXxMovWW23JsfxBPH0pESz8pCPJD+R3xuRJwJ/29t8PIQF/t4
   2elMrSxs2MveC/1F+7mD/Q1lqP813dh9LDzGvT6z/5oa7H8wVaGVUs+WC
   3o6SnrISQUTCgEX6FEEkin3BFj183T9RR0VVDp9hryFDpbzpKFEfAnQDy
   DeVYnefR0a9L7Wp4s9GYhylO2RyvFZpQ+Ho9kaUeJii4+sYiZT4VQdHvD
   7BDEZdCtViu9ya95+12AS3J2DUkaJaVm3mR8FwofcRxYBcfXZXT5OdXUa
   Q==;
X-CSE-ConnectionGUID: zy0ooplASv2JRGbFpssLKA==
X-CSE-MsgGUID: NYW/fK+4SQOiLnbFoneuiw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6906503"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6906503"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 20:08:16 -0800
X-CSE-ConnectionGUID: +vf74it1TpOHX443JKjwjQ==
X-CSE-MsgGUID: y7w5DjpGR0eLiCGIbsMjzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18500134"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 20:08:15 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 20:08:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 20:08:15 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.57) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 20:08:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UsQEoUGxMF+H2e86sbdGbQvmx0ioGBch1GfkZmCExQNa4H6ssidB4cvqw2RV1TP/kN42xHvENzZ0se/4d7CL3jyeelUj9VsAdzB250gjWvptYkyJ7W80z73Pjry37Ma56CUSFC2accsPELYHISax1ckCutl2rvd62R8iBKSXS/TkDVOPnub1rph7vvrrH6Hmc/DR5YZIfnh10RdnUhUzU/kEcVEVy47FoKT2MVjuCzwJNZfgi/qtyQ8KBXua5zVv+GlIYFXhPAw++jknZVBADlYZwElaTqUhVdafUVPmfBAUuEmXvHqLjO6xS5t0l6hsFKr1bAw1uKV8D1lW56WCHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vgI14KNkohA5DDy+J3VSaHymPdmJDnkR8k4hEf+zRPI=;
 b=KVTzSwvf1GksvK/NSsYlVnadB+8Jh2mUC3xvUtZ5rTR2VsN85Kui0/zg4ZtKJHoh/webERyhhtkAMpACFU/6YKfsOj0H+7/q+Efip//X8ujU/foiB3m1bmhWF7JgBf2vTEM+KK5T6OTFJe2ucg20PwVJBBMMxtvyLetDeu88IisDWTvvgDmkRqcyRNL2mJdDGU6YijvLDddPnBMvJDT1ILjDn5yQSBubC9IO5VVTA4zpB5obas2D102RM3g6NVXfQ56pi7hEGWk0Eg9JyyA9OInjrYlM/jLz8I8j2cyTHe8SB7cisQd554M43aicteK/nVk6NpzixvWrDleLOUq3DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB7349.namprd11.prod.outlook.com (2603:10b6:8:106::21)
 by IA3PR11MB308894.namprd11.prod.outlook.com (2603:10b6:208:61f::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 04:08:08 +0000
Received: from DM4PR11MB7349.namprd11.prod.outlook.com
 ([fe80::4356:92dd:3e35:8e30]) by DM4PR11MB7349.namprd11.prod.outlook.com
 ([fe80::4356:92dd:3e35:8e30%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 04:08:07 +0000
From: "Gaur, Yogesh" <yogesh.gaur@intel.com>
To: =?iso-8859-1?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
CC: Hans de Goede <hansg@kernel.org>, "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, "David E . Box"
	<david.e.box@linux.intel.com>, LKML <linux-kernel@vger.kernel.org>, "Gaur,
 Yogesh" <yogesh.gaur@intel.com>
Subject: RE: [PATCH v2 0/5] platform/x86/intel/pmc: Put devices in D3 during
 suspend
Thread-Topic: [PATCH v2 0/5] platform/x86/intel/pmc: Put devices in D3 during
 suspend
Thread-Index: AQHdj0M/Tflih75i40WJt/pb+yzbOrdm4uRg
Date: Mon, 21 Dec 2026 04:08:07 +0000
Message-ID: <DM4PR11MB7349F38495C294BCE0C4118CEF592@DM4PR11MB7349.namprd11.prod.outlook.com>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
 <20261210040929.1016763-1-yogesh.gaur@intel.com>
 <68dc7848-4071-7415-0a69-15ed8b2ef8bc@linux.intel.com>
In-Reply-To: <68dc7848-4071-7415-0a69-15ed8b2ef8bc@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB7349:EE_|IA3PR11MB308894:EE_
x-ms-office365-filtering-correlation-id: 1dd9aa17-21d8-42b3-1047-08df5f1804f5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10067099003|3023799007|6133799003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|56012099006|5023799004|38070700021|11063799006|4143699003|22082099003|18002099003;
x-microsoft-antispam-message-info: pvH4MBmeqN1Ko80+WKc342CLT06VG+Q3iiCBLFNp+Vq+jKzNWmXicB4hK2mqMm7TdoCskGX69QHNYHq+vSl74+NWOZquAOO4gJwHQi+cegInyeCd5OeIQM0veJexXO2i1z7ha1UoiXpzTqGG0FX4ChbC8/MxTLWg6aWj47+JiV5z7sOlkX4mY+rLGcReWYX6R7gdKHtNTquXbquTboaYpxFmOPmaYo4aeECJUtTzHnotjJw/EmFeHiD73aTX8AWQ4Hk+5uIWE54qaeOTBSi5rhGzOgkB5kywFCEluFuJYWHZ3mWdUqhaUSMVFKSnIS6IV1zYt4o8KkudGdp27tR9W+fl1K5McnYq4F+F6teMT0Z63bxJMrmvNG0JDQjf89T8pBXoRNfMwm8hUDzaa7rGNnHevhnTiRXZGDX+jgrq3ApPR9pfBX5XGKwKWhYJ025psLvGgFeUTQOYSVVK1+k+WmUhohKbpINcnAVshptGHwtjriEPH6UjC77YbzJOHBHzt8jDOdQvw/CIykBMn4NNgazGdwTNRjbwnIfyqO5lLJMBrU4SBFCmzPPlGWsirogtJc7XH2gDGY6ncew1w6591XJF1eI4ABttpzLeeqy9KBH7s3XWHPeepLNZMHfnc7d0BSXNKJcVGQ45xQy9Q+3eedpW0JKa9PQjBSJosgEMYEc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB7349.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10067099003)(3023799007)(6133799003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(5023799004)(38070700021)(11063799006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?/GQxknbUGwuy21nyKSDcG8b5qtkIyLJvPXhM5qx66UVT3ckJaCEwMzVoOP?=
 =?iso-8859-1?Q?/qDLpU/lvVanHQlsSY4c1aefOvFOumwuTZW15UkcwBe/PjCqpZF+saKjFh?=
 =?iso-8859-1?Q?g9xUmvwJE6x/1D7ggzkroLHwz5rCOd96dTbMU7hAFFu/fDI81sK1lIANp3?=
 =?iso-8859-1?Q?PEoCeaswTTuMgCxiy56QYvfsz6LIEvuUXKuLP7ZFozUOJMiEXXcJVs5aOc?=
 =?iso-8859-1?Q?NI04TxiVVgDevyh441hKAR3U41bwqI6CETc0qaiCBOuvcKP+gA9ypCZJN2?=
 =?iso-8859-1?Q?y+4zPPyLv1qLv1zxSjK44pWpobQlkb3ufpz0j9vs931xNV22QVLMdgKkSC?=
 =?iso-8859-1?Q?3PGQ4DEgfPZqdmqArV8t40H3SNXu0totcjSZksd7xLX4G96DlHUDGU4r6w?=
 =?iso-8859-1?Q?VjddBykO1cJelDL8/vpmp/XTcd3y4U0TEG+WhWn/Nn9HsOBFS1flULIBb3?=
 =?iso-8859-1?Q?4QFSSYEjJNsrY6VhT6QF5vO88yppXvNktLmEYkhxFDzvhtgtNIdCaZjV1R?=
 =?iso-8859-1?Q?aeYJ70lNwb/Pm3+lK8GCzgP3Jvv1mqD4d+HLfDpDbICVjkFXlShkBLq3VS?=
 =?iso-8859-1?Q?onTl9NEEEbTBz08H/SJ971Ly075PGLCC7cmZDEzPxHxTY28qwZl6hJl/8u?=
 =?iso-8859-1?Q?OTynaYbVZolkoj7lF+J3P8TthZlW3D/TwQ0lpxAQCJfb8SmBnfJn7iNjIn?=
 =?iso-8859-1?Q?tinDEoKi+7SjRS1BLQhE2VWLgSUfMYjhWVaieP1xsridH4wtpEN6zhOy9C?=
 =?iso-8859-1?Q?W3V8wPeDDL5MCFA+2RseP2FACx1Jnrucqyppk/xCaeThCSMfJBr+UeVn27?=
 =?iso-8859-1?Q?V7QreWS/LjQxsuuFeccWXG2GkG0GpOuMQiMgZaA+xFhHhLv6/ZO7hwu/5f?=
 =?iso-8859-1?Q?Qw3pFeb/ymAExbIjfYSvgJXEmX5G3s2ypDlaYs8JQTc8DpvJ658X+K4AlW?=
 =?iso-8859-1?Q?4MfTGiMJk3PxZP3bHdUMEk395agZMatzr4rxt2HpYZnqdmjohmkVmMsZf4?=
 =?iso-8859-1?Q?bCUpQWBSz2oP/UGiP/0JXypINysspmRmShMt6+Anqvxl4/pnUkQ4JHbwmn?=
 =?iso-8859-1?Q?Bkh0TFtsjqNVf20p+mwY5+lC98O7NDij5f/+SffYIEceEtn6GkHS5P4MM7?=
 =?iso-8859-1?Q?Uu3N3ekbU1fezKWXlnqPj9QPOgKQTBh/o6SrUU1Akfa8YLExa4PMWnA3qj?=
 =?iso-8859-1?Q?+3T+FUzFzUo1wJtjtfiosmzFfSVcm0mmx/SekSFyuoQwCLACdlLyBVDQS1?=
 =?iso-8859-1?Q?Jxn8/FNSeMNQg5jCKH5CvHDX21TiK1LhZcKAjF8fyWU3qoT1JlwT3G1e4H?=
 =?iso-8859-1?Q?BJ3/H3oh5qB8dsyoIqUDPhQGgrVesytKYvzCRDlrbMUi6PW+JrTJ3RUQGr?=
 =?iso-8859-1?Q?xHJ8fv+HYlKxns5TK+qf8gOsEAhl4WVp4hEnMaYNZ6Nw2wg8PG7cRH3OSp?=
 =?iso-8859-1?Q?juAHYjQ1q8YPc7yGLvcP9rIAPTEDEdmFFPYZ9qxQGfef7UxapnkpL0N++Z?=
 =?iso-8859-1?Q?evGg1yFJTyT+De7P/AXWYhO+1fIasS7x64HZuuPFr+IYMdlVdxSGp00VmF?=
 =?iso-8859-1?Q?S2H26LmuD/TWnZCbLRH3t5JqrH1yTk89YkOyGvSVQp5ExdaoDkHRmOKt9M?=
 =?iso-8859-1?Q?svTwfJq7oapJDV7ipGx14+tSYwjcUbXPjKfplZc4ktX2ktPXbyhw+fdbDx?=
 =?iso-8859-1?Q?3iBTHvZPexwLtpVr4wGKo5asPWaocgIyLI9yorNSdNw/WJfPKyETSIGKdP?=
 =?iso-8859-1?Q?bYRCWsLcN4MiD+1joih/ugXrD5hBMLxhumQxxJKYTtS4ktJt0NEq8ZU+Dz?=
 =?iso-8859-1?Q?acEetdpyMQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SYJGD8GanoJUku231Hisl+kLgpRlo77J8DZR9R+FCOmpqu6zwWXOyvN2tb7zFtsHayfQ/uM5wO/TI859+XmX8mm2ExAlfAR8t4BjW+0rW6tDMp9pqWLajVyCeyofT3P5LYIIPQJZn4Bya46SwG36ly31m34Agf5w2hxmBjx9G5Uw+xWKzrXIqfIktP3KfwgYnfzyN2ibtbqvIyAszmhq/6jT3/247sfTXr8V7H7N4xLqgSIwJuaeNDfpbWSZm02y0NoM3Kzy/WULN688rQf9Gc75ULPmPBykyMA9q7dI6NUfpm0fSHQH7zISX0sWvzrFmAQKAv2P0MqrSc1mZ2KUgg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB7349.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dd9aa17-21d8-42b3-1047-08df5f1804f5
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 04:08:07.6888
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eU/c+UfBK9wNsUa6ml3oxHs5OSttrY4rvzCIYAmpI6xwNegiSd2MXLQlCR8zhFQ+FxgFbSvymgw5XdNYhHrr2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB308894
X-OriginatorOrg: intel.com

Hi Ilpo,

> -----Original Message-----
> From: Ilpo J=E4rvinen <ilpo.jarvinen@linux.intel.com>
> Sent: Saturday, December 19, 2026 4:28 AM
> To: Gaur, Yogesh <yogesh.gaur@intel.com>
> Cc: Hans de Goede <hansg@kernel.org>; platform-driver-x86@vger.kernel.org=
;
> Xi Pardee <xi.pardee@linux.intel.com>; Rajneesh Bhardwaj
> <irenic.rajneesh@gmail.com>; David E . Box <david.e.box@linux.intel.com>;
> LKML <linux-kernel@vger.kernel.org>
> Subject: Re: [PATCH v2 0/5] platform/x86/intel/pmc: Put devices in D3 dur=
ing
> suspend
>=20
> On Thu, 10 Dec 2026, Yogesh Gaur wrote:
>=20
> > The MTL, ARL, LNL, NVL and WCL PMC drivers put driverless devices
> > (GNA, IPU, NPU/VPU) in D3hot only at init and on resume. A runtime
> > resume, for example writing "on" to power/control as TLP does on AC
> > power, brings them back to D0, and the PCI core does not lower the
> > power state of unbound devices on suspend. The next s2idle cycle then
> > misses
> > PC10 and S0ix (Ubuntu LP 2173730 on MTL).
> >
> > Each patch calls the platform's D3 fixup from the suspend callback too.
> >
> > Reproduction on MTL (GNA 8086:7e4c at 00:08.0, from LP 2173730; no TLP
> > needed):
> >
> >   # after boot or a resume, 00:08.0 is in D3hot
> >   echo on   > /sys/bus/pci/devices/0000:00:08.0/power/control
> >   echo auto > /sys/bus/pci/devices/0000:00:08.0/power/control
> >   cat /sys/bus/pci/devices/0000:00:08.0/power_state      # D0
> >   echo Y > /sys/module/intel_pmc_core/parameters/warn_on_s0ix_failures
> >   systemctl suspend                                      # wake after ~=
2 min
> >   cat /sys/power/suspend_stats/last_hw_sleep             # 0
> >
> > With patch 1 applied, the device should be back in D3hot on suspend
> > and last_hw_sleep non-zero.
> >
> > Testing: the series is built with W=3D1 and applies on v7.4-rc5 and
> > next-20261207. Runtime-tested on MTL.
> > Reporter's. ARL, LNL, NVL and WCL follow the same code pattern.
> >
> > Changes in v2:
> > - Cover letter: add the reproduction steps.
> > - Patches 3-5: drop Cc: stable. NVL support is new in v7.2, and on LNL,
> >   NVL and WCL the NPU/IPU is normally bound to its driver.
> > - Use the documented Assisted-by format.
> > - v1:
> > https://lore.kernel.org/all/20261209053109.981058-1-yogesh.gaur@intel.
> > com/
> >
> > Yogesh Gaur (5):
> >   platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
> >   platform/x86/intel/pmc/arl: Put devices in D3 during suspend
> >   platform/x86/intel/pmc/lnl: Put devices in D3 during suspend
> >   platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
> >   platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend
> >
> >  drivers/platform/x86/intel/pmc/arl.c | 24 ++++++++++++++++++++++--
> > drivers/platform/x86/intel/pmc/lnl.c | 12 +++++++++++-
> > drivers/platform/x86/intel/pmc/mtl.c | 12 +++++++++++-
> > drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
> > drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-
>=20
> Hi,
>=20
> Thanks. I've applied this series into the review-ilpo-next branch.
>=20
> Sashiko seemed to suggest generalizing this so that the D3 device IDs wou=
ld be
> stored in an array so we don't need to add function everytime but can reu=
se
> core function to do these fixups. And I agree as it looks we will otherwi=
se keep
> adding these functions ad infinitum, so if you could look into refactorin=
g these
> function into one core function and per arch arrays (on top of these chan=
ges
> or what's in pdx86 repo in general).
>=20

Thanks for applying.=20
Agreed, I'll move the D3 fixups into a single core helper with per-platform=
 device ID tables and send it as a follow-up once this series has landed.

Regards,
Yogesh Gaur
> --
>  i.

