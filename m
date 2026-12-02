Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222505;
	b=tN13BKYS+iFTbZKy7SAnv/aHcQP9tBRyWBgCQdFAdak1m+82u3Ox+fx0il2gkTx83HC6
	 lk/Qw8J9S4r9v/X735ccdCm/Ma4F3Mx1DkeC6CBJqiZvae4zf+9zMPXfTPW2ePA2shXDa
	 Cwl8UVTveRMNM6bu3f7DbxecqFLnWOfDFqNjL5fF2HeLkYGrQ9dvR76I7L3E61lwO6Z7J
	 ds2DvaRCMvUNIgXq2W60RFxa13nAdSpLN11i9Xy/M5cgHHq+xsN0G4749L2FqE5IUSMYz
	 vuK1jZhkxEmY0xgWrxEX+HgR7pgyNPKOG3jGbF8HlzA9zYujebbqiU1lW0NWez36a6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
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
	bh=crwzYcRvC7nZcL6Sq2DAMpYFJDOl3d+XhzsCe9tPrZw=;
	b=aPWeVIcZqaKNK+eVttkTZ9zbrtc2ar3fEIfNGfGXWZgBQGLis21e9SEKU7CKOQGkjRVe
	 AwQHWpkeh7NJJ4WYTAF1cqhn0wacWP5vcm08AfNS9Zd13or5imXK0cFiUYkYQ81pnuv50
	 SC0FpV1nuUYS3aV+cJysboQk9EBY/u7KtK69H/WU/ac18MnOW8YFERMgWOfXNsPWOmj/x
	 8CfbLXBmkU3MwzetW2c/fGWR0D4qVSxHX0cKh146EHk+XVeHghHRUm2Gxl0kKBl8LGX5d
	 PqsN/M7prLyo/d4Vbz0P3mvDSLtApdOHtJ+rIUwI9iUlYYQrMY4FVu+jJs6uGtzNW8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a119eSHq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A28606A31A;
	Wed,  2 Dec 2026 14:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a119eSHq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796222505; x=1827758505;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=crwzYcRvC7nZcL6Sq2DAMpYFJDOl3d+XhzsCe9tPrZw=;
  b=a119eSHqCk64RyuSpDIe+93UYZtbXPod24ctcQVyPwaY/0ElahgKzRix
   SwmdM6/krZ22EpexNtBjSua3Yke5Dlg0bipDRzKfVJawM+RjIT0N97rLD
   CRNC9ejFxe7TVFKqYX7oYPzDgeRwPXB0erh3f0/O9QwPfX4rYLYi/zPNR
   rxlEWHJHFmpq5160Jk5u1+UOCCK3ZIWfyk+rdzDh87eI1yjwbgJDEDvYE
   KieNia+uBSQpCXidH6SlrDZwUe8VQKHwwc5alFLDCWEFjDQRSMho0jne+
   f8/x6nmEWDwAORoodlCR5FNSO3oMluTWfk9wX6qZD7ZmgZDA92zV1csBP
   Q==;
X-CSE-ConnectionGUID: JrMD+6AZQxO2SFYSo0zbLw==
X-CSE-MsgGUID: xDqt4PebQN+QnHCUbtCzWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5113738"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5113738"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:41:43 -0800
X-CSE-ConnectionGUID: A8qdqZi/QImrT0ib+a7Aww==
X-CSE-MsgGUID: 51OPjcgrRT+i1WeE+gbJ7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13332739"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:41:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:41:42 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 06:41:42 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.28) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:41:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=URQQ9ZO7aSZek/AS+JHgnwLNMazzAZvEmSGMT7JXCVAdZtbPRB8OlVO5dhRT2NJaKu05E/5vDnuf+NeaacoFN8n+NPnNMFJ5qtJUlchXBxQnLpKeJnB7QFG1wTt95TfgSprL7Ibqsi6qnZ356trq2KfghwBDY05l/D1sy4F/Kdhm2bWn5wx1to+sVEolhI6D72kmCH+EwGww/NXlZdqT1ixEdzoJUVFDHKWwjfXoj9ZSjJHx1HpnlKaMoPf3DNacq817CCibkBJ6Qrwtqkm7qFnCB1A3LA+2j4hEXgGMlz/itGjHkRwfcemyX19j1Uy8wMNaHIH+HSfqFh0iFcVXZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=crwzYcRvC7nZcL6Sq2DAMpYFJDOl3d+XhzsCe9tPrZw=;
 b=O8My8IELN6aeRd6fb5oMAidHtNglNr+w1OQOjWBszZrURoPnlVF79CMgXos9GzHq7wcmD8Dj+R9rwluoeM/d5sGb1uVJFjKRcb8ApFxMBwSBV3wcFty5J0wWWPbZZrEmtH/s1THsiyl3VK7Etl9mOtoK9vj2y05aihK43fthpbf0uLRJX7+loGHt4d8DWa4xUwUQuePi2CvTGdVF48eO7sPaTFBFccU+HSXdnOM3Ael+EAoBZBiCOy3fcQkDCa5Pqruq6psFUGd5lnccVHxQCm9LA9q13V3XfSG1oZslz9quwvRaF81f0yh02mAguV3Bg6rZd8RkUoVoDiPkolbLwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by CY8PR11MB7745.namprd11.prod.outlook.com
 (2603:10b6:930:90::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:41:28 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:41:28 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "David E. Box" <david.e.box@linux.intel.com>,
	"ilpo.jarvinen@linux.intel.com" <ilpo.jarvinen@linux.intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Siddiqui, Ayaz A"
	<ayaz.siddiqui@intel.com>, "Muqthyar Ahmed, Syed Abdul"
	<syed.abdul.muqthyar.ahmed@intel.com>, "intel-xe@lists.freedesktop.org"
	<intel-xe@lists.freedesktop.org>, "hansg@kernel.org" <hansg@kernel.org>
Subject: RE: [PATCH v4 1/1] platform/x86/intel/pmt: Notify userspace when
 crashlogs complete
Thread-Topic: [PATCH v4 1/1] platform/x86/intel/pmt: Notify userspace when
 crashlogs complete
Thread-Index: AQHdgfCsbk+tuA4TiEqMjgcnmukljLdJ0WMw
Date: Wed, 2 Dec 2026 14:41:28 +0000
Message-ID: <CH3PR11MB046149F72282720DC9AE8A248BC14C2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <cover.1796164100.git.david.e.box@linux.intel.com>
 <3caea6f79f46dad364f6c4c1d91298e3a0f9d97e.1796164100.git.david.e.box@linux.intel.com>
In-Reply-To: <3caea6f79f46dad364f6c4c1d91298e3a0f9d97e.1796164100.git.david.e.box@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|CY8PR11MB7745:EE_
x-ms-office365-filtering-correlation-id: 07887a40-57cf-44fe-ddc4-08df50825947
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|6133799003|4143699003|22082099003|18002099003|921020|56012099006|261022105027099003|5023799004|11063799006|10067099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261009220027099003|261102123227099003|261009221727099003|261009221227099003|261021123027099003|261009223327099003|261009223027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: iYGdmJGnIbLcdNq5EoufPNFpk56XOQCr/y4Ch4Dk4zYDXzwGVEJiBYCV8JWlw3Cq1aVPmBt4eZqcyJEmK2Rhmim5PL66awnMU8g9tWsHctaVdH62JdposF1FVjMJPMEfAGIcJGnwEKp1ahq3LknDdHvbnPmuFXi/8VEI06Wa6Hs8pSse1IDdutfv0ipZIwoVZI6ekeyattfxJidi9E9EP+79O4SbuklrgYgDOpPeiN2ct/jmyG1apJ5Bzt3ELKszrhmABN7TQJHPMbcq3L+rvt90n3DZoyn0z0L7UBNq0OcnINju1EJlQdHeUhD7OpRvdrcetc9h6GAbgcWv4B/Nxm3erm93mdmuZ3/tc4+SsfTlljnm2Q5D625wFlBo/9qGoAYEbzuMlNccQjejWvYY2BYY7pMPSUCwUnH8PVr4f28QW/bVVrr5MnJNUK6NnOmH++Uh69giP1urrMJ6ajjK106UdTCIanI1bsYBSHD+uXQoimL/y4ZmWyNYx3tAaXhWiDhqYqUxb6A278BtV/DaRbdaPKn7DirAGhfQrRjngiqSDDspDmLPlvbWIc1m/duPgQ3C4EiKdMnZ9vfSB0Jj/mRYmmr95jpXgf4dZScXyEc0TiLqMVIiyDqElQE4MQecXnfHoi+2YeRL3FmBQRjU3Y3l05HrBdC+NgA7Bnld3N39d/yTlbVQXIl00Uzsap/ie3IpaM9KNqIPiJ1xgXQ/psojd8y6AKQ/SqXjww/fDooK2v85hgArXRWqo+CuH6ih
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB046149.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(4143699003)(22082099003)(18002099003)(921020)(56012099006)(261022105027099003)(5023799004)(11063799006)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009220027099003)(261102123227099003)(261009221727099003)(261009221227099003)(261021123027099003)(261009223327099003)(261009223027099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5CCqK+AQSvwuO5Xq3BRCr9L0qC6peaHPE24+qRdpCLAIbx46ip+lIckH1Fwq?=
 =?us-ascii?Q?M8pmbhxJ/oN8x6+1tr4avU3eTtKnx9M15OMSFWhFsWKYsBEDCEVnjwCzCFba?=
 =?us-ascii?Q?QXe6s7vUVdn+EeTVkTCLa6hZmrxw7/r+v/3FVZeQrvhFi4f2eNUTEQUSJbiX?=
 =?us-ascii?Q?RUPJw02HWo1TvVMN0wVXvnerilPpWfm0ZhVQEXoYUeciA72ROamVxbzYEtzE?=
 =?us-ascii?Q?/zunMrkT7v+DziK7rgqVyFK8+3fwjk3Hy7ZjAIvjDN1tvF2A53PUPr7uDb0o?=
 =?us-ascii?Q?Ji4PY4dTMZnal1LcyNncKD2WgXqrxL+oEM66vSCTVFUIOFgkX7j5pRgltoqD?=
 =?us-ascii?Q?ZXE6gtDtPaEM//7xlO2uivZvZTY0lVX8dAUnKTxyQeeB1NJ8i9wrqd0kt+ba?=
 =?us-ascii?Q?9OycNQAXeAFbHdI0C07JsiuoZezoHTv2+CBJ9kXn1BJj+w5rjOfL5+XJKg6R?=
 =?us-ascii?Q?z/HFnUjaH/ivyX48WHjuknVD1DMWU+80X3wQ278nrfFUVn7MrkkIgX6vSZR5?=
 =?us-ascii?Q?/ZD9alxBnFjav7/YjIFJkFwQCJ7aLMRRZ/eWn/RoM+ZPSmkMmQY5g7eSBx6l?=
 =?us-ascii?Q?Rog8dhEY6OHc6GrTq/IUafCLnfz6+ZIUxyCRFsjn+9IWrBGCbP+cfR/Sr1d0?=
 =?us-ascii?Q?hsV3xrtKkVQtOkJDQXz4p//4iHTRezYOGFOK5i4wf/O9nqH1mnEu6vOw6SrZ?=
 =?us-ascii?Q?5QkW+3SapWxcZYMgVui/yNCr84NT+VYG/TQf9Ii7XZxUanBP+euX/gy/ah04?=
 =?us-ascii?Q?bqyB438LLlmbswqCmQf28l7nk5jQCek13bE25rAk7Bci8Bl7UC7oEbCzNFRC?=
 =?us-ascii?Q?fIWhhexFlymufENlRsI6HOz9WbWxrG6RFQQqqeA2WZlheD/83wfhJvPf3LUW?=
 =?us-ascii?Q?36vWBdLwP8HXiZwUG1+f3CSxUVI9K+oOdLpAlPVmE+dD3Eu9rGEmBDGt+NAa?=
 =?us-ascii?Q?e0/pRVFGG03goFNfIiGDBxuuvzL8g4BSL8SN3zQexv+rllz92mrbWupIXPol?=
 =?us-ascii?Q?7rsQZcbrwb1uVaZbplLcvBB0owoQ4/6kQ9nIT2m+fxmsP5kZnYKapcSTtG1U?=
 =?us-ascii?Q?qW6N91LGxK8b88IFWhKee8Y8IXer2lPcDvBBj6EU5nXW1E3nSHrPBdAYt61U?=
 =?us-ascii?Q?cPYRl7ywo2sePvH+B/dzlW5R9hOI54Ibj4pwVPfo5U+sRR3FpAPUv7lKUtUs?=
 =?us-ascii?Q?GMEjKF9gjW1nu5pvRTu+pUIkU4EbXH8tZDsJzvouER7CfuK9BfbUIp+ek+bg?=
 =?us-ascii?Q?A4ibt7PxGaqghyZCrbzUJHsgHqOjEnB9vWO64y19fBkQp6PuDY6tqezsVaKC?=
 =?us-ascii?Q?XGZakAj5T0MWCfYh6VF+GVBYO4vaFD8Etx+6Yfip88QDpglAs6ptEAEihP7B?=
 =?us-ascii?Q?N6zllFuCxEw3r2zYb/eAIS2kE3H4CCnI/xpleNZPSBLchvlK0OsJuhIPmNzC?=
 =?us-ascii?Q?MZyda7E1HzU25RjxrheHYgZxUGOi58MqFjLgzoIjNBejolTpjKHSZWoS3xpj?=
 =?us-ascii?Q?fK1plSNNHzlSEp7T7jgyYU8LVb031m8amf3f7+5svuqvgBPoeGTpOgT3iRQV?=
 =?us-ascii?Q?EFAS0MnB/cqLY0qDDUowY0bvgOEorWi4U9XCsJQPiqujoa3SThynBg7pTuuk?=
 =?us-ascii?Q?PxHQE8kbT6kX7gtJnuBw501/+DaKxq99+fejB6/SgpgdR8QEl47axEOl/POE?=
 =?us-ascii?Q?RAPRUM9ejPfzNtsCx43j3gcDmSCVFaBdB0PX2ljDRMN/j3b35AxITdkPOGAL?=
 =?us-ascii?Q?T/GRb8jneQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-Exchange-RoutingPolicyChecked: jg2PAn+WhdPk7mjM2/HjeOR4W6Ia4YAEWlcISbfQWQ6JhL7vMtR4W0xcBvqNpxs4S081fQG/Qo3EjEgFG3llCdkeDBkacxBIQbrmMqjViGfxv3uzURJw3GSakh+jHbYGrkugSq1eocxOIYehqgPr6Te2ZutoTaFtp0yfDG/1JmMVQ3neMaQ49a7/DPXTuiIKJmZ0U6mlJMoBtemK1lSlmJUpAVQaVu4ON50y0xCLnNohssg2kEySoBSmRMoRNTL19X+xjH81hVcprTlGhu7ByqktDA7A/3lbaGa4MpiM9BI/VO3C7jKMomrmlQ0Z4FMQkHG789AnqjfIt1oW3xIrXw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07887a40-57cf-44fe-ddc4-08df50825947
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 14:41:28.3578
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gP5KtepMeeHV4QFoMBvIOCKRWyQZTOBnUvUg0C2lk8PVBiLtQ3h46K7zvU/mcrqeI37/2y+CIwgkUQKlzg5kfZnuECNKyquAaqqD3oJMbu8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7745
X-OriginatorOrg: intel.com



>-----Original Message-----
>From: David E. Box <david.e.box@linux.intel.com>
>Sent: Tuesday, December 1, 2026 7:04 PM
>To: ilpo.jarvinen@linux.intel.com; david.e.box@linux.intel.com; linux-
>kernel@vger.kernel.org; platform-driver-x86@vger.kernel.org; Vivi, Rodrigo
><rodrigo.vivi@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Sidd=
iqui,
>Ayaz A <ayaz.siddiqui@intel.com>; Muqthyar Ahmed, Syed Abdul
><syed.abdul.muqthyar.ahmed@intel.com>; intel-xe@lists.freedesktop.org;
>hansg@kernel.org
>Subject: [PATCH v4 1/1] platform/x86/intel/pmt: Notify userspace when
>crashlogs complete
>
>A crashlog may already be complete when the driver binds, or it may
>complete asynchronously after a manual trigger. Userspace currently has to
>poll the status attributes to find out when data is ready.
>
>Emit a KOBJ_CHANGE uevent on the crashlog<x> device carrying
>INTEL_PMT_CRASHLOG_COMPLETE:
>
>  - at probe, set to 1 if a completed crashlog is present
>  - after a manual trigger, set to 1 when the capture completes, or 0
>    if it has not completed within 5 seconds of polling
>
>Successfully writing 0 to trigger, clearing, rearming or disabling the
>crashlog while the trigger poll is running ends it without an event.
>
>Trigger completion is polled every 100 ms from a delayed work item on
>the freezable workqueue, so the device is not accessed during suspend.
>The probe-time check runs in probe, in the same control_mutex section
>that enables triggers for the entry, so a trigger cannot be accepted
>before it. Its status read may go through the parent's read_reg()
>callback, which client drivers may call from probe.
>
>Manual triggers are rejected with -EBUSY until probe has set up the
>entry. The work items are disabled and drained on removal.
>
>Document the uevent in the sysfs-class-intel_pmt ABI file.

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>Signed-off-by: David E. Box <david.e.box@linux.intel.com>
>---
>V4 changes:
>  - Run the probe-time check from probe again, in the control_mutex
>    section that enables triggers for the entry, as in v2. The struct
>    pmt_callbacks contract added by commit ce0567d217b1
>    ("platform/x86/intel/pmt: Introduce a callback for discovery data")
>    makes this safe, and it removes the control_mutex/parent lock
>    inversion reported by sashiko on v3. This drops the pending_work
>    item, the triggered flag and the separate loop enabling triggers
>    after all entries are created.
>  - Dropped Michael's Tested-by, since the probe path changed from the
>    version he tested.
>  - Rebased onto linux-next, which has that commit and
>    commit 9202f1ae4590 ("platform/x86/intel/pmt: Use the pre-populated
>    header info for crashlog"), merged through drm-xe-next.
>  - ABI: Date December 2026 and KernelVersion 7.6, since the dependency
>    reaches mainline in the 7.5 merge window.
>  - ABI and commit message: only a successful write of 0 to trigger, of
>    clear or rearm, or disabling ends the poll, and the window is 5
>    seconds of polling (sashiko).
>  - Commit message: drop the note that the probe-time event is the first
>    point at which userspace can read the attributes. That follows from
>    the attributes being created after KOBJ_ADD, which is better fixed
>    in the class driver (sashiko).
>  - Comments: name pmt_crashlog_end_poll() as what ends a poll cycle,
>    and say why the uevent work does not need to be freezable.
>
>V3 changes:
>  - Run the probe-time check from a work item queued at the end of
>    probe instead of from probe, so a read_reg() callback is never
>    called from a synchronous probe that may run under the parent's
>    lock (reported and tested by Michael on CRI).
>  - Queue the probe-time check on the freezable workqueue, like the
>    poll (sashiko).
>  - Enable triggers once probe has created every entry, rather than per
>    entry, so abort_probe never waits on a work item blocked on its
>    caller's lock.
>  - If a trigger is accepted before the probe-time check runs, the
>    check skips its notification. The trigger's poll reports the
>    capture, so it is not also reported as found at probe.
>  - Disabling the crashlog while the trigger poll runs ends the poll
>    without an event, like clear and rearm (sashiko).
>  - ABI: note that events may be merged, list writing 0 to trigger and
>    disabling as ending the poll, and update Date and KernelVersion.
>  - Rebased onto review-ilpo-next. The patch also applies cleanly to
>    for-next.
>
>V2 changes:
>  - Replaced the two uevent variables with a single
>    INTEL_PMT_CRASHLOG_COMPLETE.
>INTEL_PMT_CRASHLOG_EVENT=3DPRESENT and
>    COMPLETE=3D1 were both fixed and carried no information beyond the
>    event itself.
>  - Emit COMPLETE=3D0 when a manual trigger does not complete within the
>    poll window, so userspace is not left waiting.
>  - Reject manual triggers until probe has finished setting up the
>    entry. This closes a window where a trigger during
>    intel_pmt_dev_create() could queue work against a device freed by
>    its error path (reported by sashiko on v1).
>  - Dropped the cancel_*_sync() calls on the intel_pmt_dev_create()
>    failure and skip paths. They ran after the device was already
>    freed, but with triggers now rejected until setup completes no work
>    can be pending there.
>  - End the trigger poll without an event when the log is cleared or
>    rearmed while it is running.
>  - Cancel a stale poll only after the new trigger has been written, so
>    a failed trigger leaves the previous poll in place.
>  - Run the probe-time check under control_mutex, in the same critical
>    section that enables triggers.
>  - Run the poll on the freezable workqueue so it does not read the
>    device during suspend.
>  - Rebased onto review-ilpo-next and adapted to the crashlog register
>    helpers now returning errors (Michal's additions). A failed status
>    read counts as not complete.
>  - Rewrote the ABI
>
> .../ABI/testing/sysfs-class-intel_pmt         |  35 ++++
> drivers/platform/x86/intel/pmt/crashlog.c     | 149 +++++++++++++++++-
> 2 files changed, 178 insertions(+), 6 deletions(-)
>
>diff --git a/Documentation/ABI/testing/sysfs-class-intel_pmt
>b/Documentation/ABI/testing/sysfs-class-intel_pmt
>index ed4c886a21b1..d41194f4098a 100644
>--- a/Documentation/ABI/testing/sysfs-class-intel_pmt
>+++ b/Documentation/ABI/testing/sysfs-class-intel_pmt
>@@ -66,6 +66,41 @@ Description:
> 		can be determined from an XML file of specified GUID for the
> 		parent device.
>
>+What:		/sys/class/intel_pmt/crashlog<x>
>+Date:		December 2026
>+KernelVersion:	7.6
>+Contact:	David Box <david.e.box@linux.intel.com>
>+Description:
>+		The driver emits a KOBJ_CHANGE uevent for the crashlog<x>
>+		device with the following environment variable:
>+
>+		INTEL_PMT_CRASHLOG_COMPLETE
>+			The crashlog complete status at the end of a check:
>+			1 if set, 0 if not. It reports the status only, not
>+			what caused the crashlog to be captured.
>+
>+		The event is currently sent when a completed crashlog is
>+		found at probe, and after a write of 1 to trigger. It
>+		returns 1 when the crashlog completes, or 0 for trigger if
>+		it has not completed within the poll time. A successful
>+		write of 0 to trigger, of clear or rearm, or disabling the
>+		crashlog while polling ends the poll without an event.
>+
>+		The status may have changed by the time the event is
>+		received, the same crashlog may be reported more than
>+		once, and events sent in quick succession may be merged
>+		into one carrying the latest status. Consumers should read
>+		the status attributes before acting. Consumers that start
>+		after the device was probed should check the complete
>+		status of existing devices, for example when handling a
>+		coldplug add event, since an event emitted before the
>+		uevent listener starts is not replayed.
>+
>+		Other KOBJ_CHANGE events may be added in the future with
>+		different variables. Consumers should match on
>+		INTEL_PMT_CRASHLOG_COMPLETE and ignore variables they
>do not
>+		recognize.
>+
> What:		/sys/class/intel_pmt/crashlog<x>/crashlog
> Date:		October 2020
> KernelVersion:	5.10
>diff --git a/drivers/platform/x86/intel/pmt/crashlog.c
>b/drivers/platform/x86/intel/pmt/crashlog.c
>index e2af09732dd6..1c902bbaeaa8 100644
>--- a/drivers/platform/x86/intel/pmt/crashlog.c
>+++ b/drivers/platform/x86/intel/pmt/crashlog.c
>@@ -13,13 +13,16 @@
> #include <linux/intel_vsec.h>
> #include <linux/io.h>
> #include <linux/kernel.h>
>+#include <linux/kobject.h>
> #include <linux/module.h>
> #include <linux/mutex.h>
> #include <linux/pci.h>
> #include <linux/printk.h>
> #include <linux/slab.h>
>+#include <linux/sysfs.h>
> #include <linux/uaccess.h>
> #include <linux/overflow.h>
>+#include <linux/workqueue.h>
>
> #include "class.h"
>
>@@ -115,6 +118,12 @@ struct crashlog_entry {
> 	struct intel_pmt_entry		entry;
> 	struct mutex			control_mutex;
> 	const struct crashlog_info	*info;
>+	struct work_struct		uevent_work;
>+	struct delayed_work		uevent_poll_work;
>+	u8				uevent_poll_tries;
>+	bool				uevent_polling;
>+	bool				uevent_complete;
>+	bool				trigger_ready;
> };
>
> struct pmt_crashlog_priv {
>@@ -122,6 +131,9 @@ struct pmt_crashlog_priv {
> 	struct crashlog_entry	entry[];
> };
>
>+#define PMT_CRASHLOG_UEVENT_POLL_MS		100
>+#define PMT_CRASHLOG_UEVENT_POLL_MAX_TRIES	50
>+
> /*
>  * I/O
>  */
>@@ -271,6 +283,84 @@ static int pmt_crashlog_set_rearm(struct
>crashlog_entry *crashlog)
> 	return pmt_crashlog_rmw(crashlog, crashlog->info->control.rearm,
>true);
> }
>
>+/*
>+ * Runs on the system workqueue: unlike the trigger poll it does not touc=
h the
>+ * device, so it does not need to be held off during suspend.
>+ */
>+static void pmt_crashlog_uevent_fn(struct work_struct *work)
>+{
>+	struct crashlog_entry *crashlog =3D
>+		container_of(work, struct crashlog_entry, uevent_work);
>+	char *envp[] =3D {
>+		READ_ONCE(crashlog->uevent_complete) ?
>+			"INTEL_PMT_CRASHLOG_COMPLETE=3D1" :
>+			"INTEL_PMT_CRASHLOG_COMPLETE=3D0",
>+		NULL,
>+	};
>+
>+	kobject_uevent_env(crashlog->entry.kobj, KOBJ_CHANGE, envp);
>+}
>+
>+static void pmt_crashlog_uevent_poll_fn(struct work_struct *work)
>+{
>+	struct crashlog_entry *crashlog =3D
>+		container_of(to_delayed_work(work), struct crashlog_entry,
>+			     uevent_poll_work);
>+	bool complete;
>+	int ret;
>+
>+	guard(mutex)(&crashlog->control_mutex);
>+
>+	/* The cycle was ended by pmt_crashlog_end_poll() */
>+	if (!crashlog->uevent_polling)
>+		return;
>+
>+	/* A newer trigger_store() re-armed us. That cycle owns the
>notification */
>+	if (delayed_work_pending(&crashlog->uevent_poll_work))
>+		return;
>+
>+	ret =3D pmt_crashlog_complete(crashlog, &complete);
>+	if (!ret && complete) {
>+		crashlog->uevent_polling =3D false;
>+		WRITE_ONCE(crashlog->uevent_complete, true);
>+		schedule_work(&crashlog->uevent_work);
>+		return;
>+	}
>+
>+	if (++crashlog->uevent_poll_tries <
>PMT_CRASHLOG_UEVENT_POLL_MAX_TRIES) {
>+		queue_delayed_work(system_freezable_wq, &crashlog-
>>uevent_poll_work,
>+
>msecs_to_jiffies(PMT_CRASHLOG_UEVENT_POLL_MS));
>+		return;
>+	}
>+
>+	/* Trigger did not complete within the poll window */
>+	crashlog->uevent_polling =3D false;
>+	WRITE_ONCE(crashlog->uevent_complete, false);
>+	schedule_work(&crashlog->uevent_work);
>+}
>+
>+static void pmt_crashlog_end_poll(struct crashlog_entry *crashlog)
>+{
>+	lockdep_assert_held(&crashlog->control_mutex);
>+
>+	crashlog->uevent_polling =3D false;
>+	cancel_delayed_work(&crashlog->uevent_poll_work);
>+}
>+
>+static void pmt_crashlog_notify_pending(struct crashlog_entry *crashlog)
>+{
>+	bool complete;
>+	int ret;
>+
>+	lockdep_assert_held(&crashlog->control_mutex);
>+
>+	ret =3D pmt_crashlog_complete(crashlog, &complete);
>+	if (!ret && complete) {
>+		WRITE_ONCE(crashlog->uevent_complete, true);
>+		schedule_work(&crashlog->uevent_work);
>+	}
>+}
>+
> /*
>  * sysfs
>  */
>@@ -309,8 +399,12 @@ clear_store(struct device *dev, struct
>device_attribute *attr,
> 	guard(mutex)(&crashlog->control_mutex);
>
> 	ret =3D pmt_crashlog_set_clear(crashlog);
>+	if (ret)
>+		return ret;
>
>-	return ret ?: count;
>+	pmt_crashlog_end_poll(crashlog);
>+
>+	return count;
> }
> static DEVICE_ATTR_RW(clear);
>
>@@ -399,8 +493,13 @@ enable_store(struct device *dev, struct
>device_attribute *attr,
> 	guard(mutex)(&crashlog->control_mutex);
>
> 	ret =3D pmt_crashlog_set_disable(crashlog, !enabled);
>+	if (ret)
>+		return ret;
>
>-	return ret ?: count;
>+	if (!enabled)
>+		pmt_crashlog_end_poll(crashlog);
>+
>+	return count;
> }
> static DEVICE_ATTR_RW(enable);
>
>@@ -454,8 +553,12 @@ rearm_store(struct device *dev, struct
>device_attribute *attr, const char *buf,
> 	guard(mutex)(&crashlog->control_mutex);
>
> 	ret =3D pmt_crashlog_set_rearm(crashlog);
>+	if (ret)
>+		return ret;
>
>-	return ret ?: count;
>+	pmt_crashlog_end_poll(crashlog);
>+
>+	return count;
> }
> static DEVICE_ATTR_RW(rearm);
>
>@@ -502,9 +605,17 @@ trigger_store(struct device *dev, struct
>device_attribute *attr,
>
> 	if (!trigger) {
> 		ret =3D pmt_crashlog_set_clear(crashlog);
>-		return ret ?: count;
>+		if (ret)
>+			return ret;
>+
>+		pmt_crashlog_end_poll(crashlog);
>+		return count;
> 	}
>
>+	/* reject triggers until probe has finished setting up this entry */
>+	if (!crashlog->trigger_ready)
>+		return -EBUSY;
>+
> 	/* we cannot trigger a new crash if one is still pending */
> 	ret =3D pmt_crashlog_complete(crashlog, &complete);
> 	if (ret)
>@@ -513,8 +624,21 @@ trigger_store(struct device *dev, struct
>device_attribute *attr,
> 		return -EEXIST;
>
> 	ret =3D pmt_crashlog_set_execute(crashlog);
>+	if (ret)
>+		return ret;
>
>-	return ret ?: count;
>+	/*
>+	 * Use non-sync since uevent_poll_fn() takes this same mutex, so
>+	 * cancel_delayed_work_sync() here could deadlock against it.
>+	 */
>+	cancel_delayed_work(&crashlog->uevent_poll_work);
>+
>+	crashlog->uevent_polling =3D true;
>+	crashlog->uevent_poll_tries =3D 0;
>+	queue_delayed_work(system_freezable_wq, &crashlog-
>>uevent_poll_work,
>+
>msecs_to_jiffies(PMT_CRASHLOG_UEVENT_POLL_MS));
>+
>+	return count;
> }
> static DEVICE_ATTR_RW(trigger);
>
>@@ -640,6 +764,8 @@ static void pmt_crashlog_remove(struct
>auxiliary_device *auxdev)
> 	for (i =3D 0; i < priv->num_entries; i++) {
> 		struct crashlog_entry *crashlog =3D &priv->entry[i];
>
>+		disable_delayed_work_sync(&crashlog->uevent_poll_work);
>+		disable_work_sync(&crashlog->uevent_work);
> 		intel_pmt_dev_destroy(&crashlog->entry, &pmt_crashlog_ns);
> 		mutex_destroy(&crashlog->control_mutex);
> 	}
>@@ -661,7 +787,13 @@ static int pmt_crashlog_probe(struct auxiliary_device
>*auxdev,
> 	auxiliary_set_drvdata(auxdev, priv);
>
> 	for (i =3D 0; i < intel_vsec_dev->num_resources; i++) {
>-		struct intel_pmt_entry *entry =3D &priv->entry[priv-
>>num_entries].entry;
>+		struct crashlog_entry *crashlog =3D &priv->entry[priv-
>>num_entries];
>+		struct intel_pmt_entry *entry =3D &crashlog->entry;
>+
>+		/* trigger_store() rejects triggers until trigger_ready is set below
>*/
>+		INIT_WORK(&crashlog->uevent_work,
>pmt_crashlog_uevent_fn);
>+		INIT_DELAYED_WORK(&crashlog->uevent_poll_work,
>+				  pmt_crashlog_uevent_poll_fn);
>
> 		ret =3D intel_pmt_dev_create(entry, &pmt_crashlog_ns,
>intel_vsec_dev, i);
> 		if (ret < 0)
>@@ -670,6 +802,11 @@ static int pmt_crashlog_probe(struct auxiliary_device
>*auxdev,
> 			continue;
>
> 		priv->num_entries++;
>+
>+		scoped_guard(mutex, &crashlog->control_mutex) {
>+			crashlog->trigger_ready =3D true;
>+			pmt_crashlog_notify_pending(crashlog);
>+		}
> 	}
>
> 	return 0;
>--
>2.53.0

