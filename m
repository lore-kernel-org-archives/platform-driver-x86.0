Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963132;
	b=BQ3DVJyIMt3TmyiWBGkrhdNRdmD9v5PRTj7MJivjdQhDP9fMnDl87cmrl+15qpHmhHpc
	 tXJMzh9drL/dLWReO2n2LB4zXenLkcImMvmtpjTjZHtu6Od0lq9teph8OG0F4LgO43a09
	 yzr4vkYJkwam4jng6BwwNjPFkrY1xnqqYN4/aSniH/ynfjBD2lobd1kpNPh6Gesp6KKvL
	 7ynbAE3wWjVKI9xgZn7xT2amPcQSCSmOoQtGq8RqdV4s36dR0rbERM3448+T9kRTcUd9C
	 19qi7001ET0XGqmgo62aHfu2YSf57/X7FW3/lttHRkZajyHUWHbWLqRD5i7WPyikjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=2G+NsrNYOGUiRC147rqT+vuVSTjo9xhfU3NGtUQnwes=;
	b=pPLuACjPnzjVdYm0yjC58K/KDY1pFKfzmSIdokPxMy/IpgTnzq04BLL29zymsoz/BHp6
	 +a6Nfyo3A7rfE64Zu1qCXNQk5U70x2NAIXdh6f4KCdwm2NOYjc9oKZH528crXUqhQfVAm
	 3lUk84V1tNJ6Ur3vGLgaF9ckqIDItMjFATrFV2pHGAjcEUyteT8J1FJhcyAUbHK+u3ohu
	 W1XS/0TP5z3k9GWzPS5GzcUXHjgPeuq3d2XpqoPdW9IuQXueM8Fmn9pjMy4gTKd0WJ61p
	 bMgq7X4R7apJcHxMx3ucOSsaM1YyuvPVvpSuJC6g2hsygopAX2o2QZslc4b8taQBDDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpKTsRA5;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24295606A31C;
	Sun, 29 Nov 2026 14:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24295606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpKTsRA5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795963132; x=1827499132;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=y+jiApvrBCJ0Ah7MH7Z2A9sdH83LuE8XeI82RhPTLmA=;
  b=EpKTsRA5jdAkmD2c2h0FS+Ccu351WrISC92SsxfFYj9aV2rMIRpSTQ/h
   8+uQhnVzVOzlxZF3p/6sNclKteZlc3fQ2OHKLYAStojyuKGtNOAuBlfkQ
   eBajX1gHhSUj1CsonM6HCRCnvCLxdv42XfwtEt3E37Z0vXRTW2M0SraXD
   qUoEV18qRk3ue9yriV+arFCVfeuABk//5NLH5WPUcwnhYQC15uZThjHy8
   W4mnKu6DydSM0sA8VDZ3NHDoxRCRcXOCo8OEtAhGoHvbs74CvdMyN7Pxg
   b9wAADnNiLelZQ5MglW+/vjL7lMG3NIhlnyPMa4OEV08RYg9dtnnFhqIL
   Q==;
X-CSE-ConnectionGUID: u+tG66b2SwahvadoNGJRZg==
X-CSE-MsgGUID: XjnneVwbSD2l9alnd3nSew==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4862558"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4862558"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 06:38:51 -0800
X-CSE-ConnectionGUID: J9IScFRjSBCjxtn5VkpBOQ==
X-CSE-MsgGUID: A4Em82XGS8C2zpLB7Oho/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12982695"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.96]) ([10.124.221.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 06:38:51 -0800
Message-ID: <0bfb0c5d3a6eb5f97930a6c30dca2177ab725412.camel@linux.intel.com>
Subject: Re: [PATCH] platform/x86: isst: drop members from
 isst_perf_level_info's kernel-doc
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 29 Nov 2026 06:38:50 -0800
In-Reply-To: <20261129014118.57344-1-ndokutovich@gmail.com>
References: <20261129014118.57344-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-11-29 at 04:41 +0300, Nikolai Dokutovich wrote:
> The kernel-doc lists @logical_cpu and @clos, but the structure has
> neither: it only carries the per-level fields.=C2=A0 The two lines do not
> belong to it.
>=20
> Fixes: ea009e4769fa ("platform/x86: ISST: Add SST-PP support via
> TPMI")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>


> ---
> =C2=A0include/uapi/linux/isst_if.h | 2 --
> =C2=A01 file changed, 2 deletions(-)
>=20
> diff --git a/include/uapi/linux/isst_if.h
> b/include/uapi/linux/isst_if.h
> index 40aa545101a3..7092771bdf4c 100644
> --- a/include/uapi/linux/isst_if.h
> +++ b/include/uapi/linux/isst_if.h
> @@ -260,8 +260,6 @@ struct isst_tpmi_instance_count {
> =C2=A0 * struct isst_perf_level_info - Structure to get information on
> SST-PP levels
> =C2=A0 * @socket_id:	Socket/package id
> =C2=A0 * @power_domain_id:	Power Domain id
> - * @logical_cpu: CPU number
> - * @clos:	Clos ID to assign to the logical CPU
> =C2=A0 * @max_level: Maximum performance level supported by the platform
> =C2=A0 * @feature_rev: The feature revision for SST-PP supported by the
> platform
> =C2=A0 * @level_mask: Mask of supported performance levels
