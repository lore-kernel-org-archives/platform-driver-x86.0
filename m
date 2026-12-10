Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905619;
	b=N8MIzwpaxOUkZKAHDzH9XoQACNAv9nsAYp6qAuuyhUB4edWdz4EJeiMF0S9LbKEIjL8I
	 SVJ8umQHihSWI+tJAbkBUUa7GRoWJriFy4AglRsjmdOlgcW8sn3VOc0GEHGUxTpkP3vk+
	 HtP5+FHBACaVv7G4VUEnjjiNJ5GTfqiYebW64BRo3M7isgxWn2okaFc2PsojHZUGydkQD
	 kkpJSOZOh6ywGAXb8kdni3/DsHnmATVkIChNEodkU0uuyTofqS8FJ1fcWBa6VL5g/Dlv7
	 +3tI2WXXNjC8zaaZwG510d8D2ajnlByL/Qxibuf8LQJ3+zyh68vNxu3ZGASjKoTGdTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905619;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=KetcL8fApxxteQP/GdnyEmvC4a4iCnGJDKLwT7c5o4g=;
	b=eFvL9kODUAbpMUfVExUALz26gBf8audqNvybjt1zACfnI4MeZr6d1V9WADDprklUCqKA
	 mRuG/ZG16O72NfEJ16EuIltERF8WWPkEkQ5AGvNMebyQLd6De4w7oEpqb8NCj2SbXIAzb
	 oKU8BQzxZiX9BugUhHAEY5Dq25bilpyzdY40VHbMjKsciB8kopVpfFoqUrk8YR7kTa6i9
	 36tguoy6MecgaHIDxSRayNC13jN5iEdfu1lb/Lk2X/3dBdUT6DZpqnrGgBv7nA+tDD8se
	 m8HUEIKPGDyQc1cPxYMIdzGzGvy5/C0WumyQdmWgaiLXCxHJE8fOqoiRoNLvMeiMr2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Odo+7eWF;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F91606A331;
	Thu, 10 Dec 2026 12:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F91606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Odo+7eWF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905620; x=1828441620;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=KetcL8fApxxteQP/GdnyEmvC4a4iCnGJDKLwT7c5o4g=;
  b=Odo+7eWFzkFh/TWXHmwflbWsjnxNO7jeHf+ih6wH3stozwCxPvq725wk
   Ri+xTEUxsLILYnP+U287mA4OPS57L7vlAFGrJoqA9MiRhSPmme0NN2Lk6
   4HXq+hYKqAT3oTix9sruq0vUlbOTY/3PVuWGH9J244Q34kTwFeEd6CoGl
   YQIDzBiFSI1i8tyAew/+cgfTirdqjMcrDOnaQFDs93DEYu9XyGHQ+tKjy
   dGsBk6bEkcupmACAxWpSGYzajdAL21MNYDYkU878bT6JCXAglTtlhmnzt
   XNGngmPoVEfrwTnFuLL97GdUzOtmWTA7IM2USgn6wq9eUsBT50ShvA4t0
   w==;
X-CSE-ConnectionGUID: 2GCQ9gDZQDqN4hOq/xheUQ==
X-CSE-MsgGUID: 0A019yQMSmG8aDydqYPNfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5943803"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5943803"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:26:59 -0800
X-CSE-ConnectionGUID: JYRYZvoMSw6PaFkl3zQc5g==
X-CSE-MsgGUID: ioYjA0hLQMqZriikroFvuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15447222"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:24:15 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mika Westerberg <mika.westerberg@linux.intel.com>, 
 Andy Shevchenko <andy@kernel.org>, Ian Rogers <irogers@google.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207202953.1293535-1-irogers@google.com>
References: <20261207202953.1293535-1-irogers@google.com>
Subject: Re: [PATCH v2 0/2] platform/x86: Set missing .owner = THIS_MODULE
 in char device fops
Message-Id: <179690545004.7055.6433876951167467446.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:24:10 +0200
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 07 Dec 2026 12:29:51 -0800, Ian Rogers wrote:

> Set missing .owner = THIS_MODULE in the character device
> file_operations for isst_if_common and intel_scu_ipcutil so both modules
> stay pinned while their device nodes are open.
> 
> Found while auditing .owner fields for the __must_init effort queued in
> driver-core-next for v7.5-rc1 [1]. An AI coding assistant helped audit
> call sites and Fixes commits; build-tested as modules with LLVM=1
> (x86_64 allmodconfig) and checkpatch --strict, not runtime-tested on
> hardware.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/x86: ISST: Set .owner = THIS_MODULE in isst_if_char_driver_ops
      commit: bf349d2be0bd6a2626923dc09ba369d7ed3c50ed
[2/2] platform/x86: intel_scu_ipcutil: Set .owner = THIS_MODULE in scu_ipc_fops
      commit: 1dff0e80546056ac331d46ec9e065b07aec94ca4

--
 i.

