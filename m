Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426075;
	b=AjWLtgAVCL8ZbrjNShF7Ljiaq5wW0goj8Z/ARRfKF7u8oVqOwbs6AH1Hw0dVK4/CK8bX
	 wiAdu9pqC4Dh0mGNX3lApciTV50LcM+hhQqnryZnZhxAGGqKITaq9S7rqbapYexKRnl5l
	 ojCigvBLP3wrI3pZbBW7PT/GaikklAEMAsgdBvdm6J1GHPbqc8WQw6mbeYb1QVtKvK52r
	 zHjjm5X6was14XHXRosbP+/W51nnBD5H1IT05e1hn2xj02Jwuz63FawkbvGlTQd5hyxjx
	 mson3rlC9SaPXpq3QYma6aVq38ZSh+WwIyjOxaDiR5L5WB9Xx+1jLgxpQsn67mwZAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426075;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=G1aY7VNwhuBjUmqE0/XT+t1GKGPjhhIQ8xp6Uk7Flzs=;
	b=AjV1+/6PDdshzfarrDTcXoZ8FpnLLlteh983Rrsqdp0dg3fopXmXQwT8ntGzTtD7Kg4W
	 qrQHMam1+Iierky/UkV2COGWreFmcKpLoga1KjiWdyB6UGp0Pbs4XD2tsOCzuH8RF12Tt
	 8SLcXHz4kWI7eFYEadYyLx324nB0cDCFadGPsL+lPOKtJx/ldx8gCgVg69H2Bh+pz8cGo
	 Zm/giJziAPDjC6bqeEzPVz2XXihz4JDrGTcsplyAr2/ZBgvUyAzCP0fcOU7J6iaUzdsaS
	 J2oeOzQ3TxhqJJnYrY+yHD9da88c82H/34HdGrvT0Hb85120sqJDcfvYHtJNjC5DeBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mSqZLme6;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB210606A31D;
	Wed, 16 Dec 2026 13:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB210606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mSqZLme6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797426074; x=1828962074;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=G1aY7VNwhuBjUmqE0/XT+t1GKGPjhhIQ8xp6Uk7Flzs=;
  b=mSqZLme6l0jXZMzJaycUKYYUU708xYrrc4pdRLS1LcklKxYjfH/xjeiG
   diUOV0nP6a8ci8ih1ubH7irctlOluJJoVovaLly9yHW7D6C1TzKuycuXT
   nLF0PfLpHEOeeonYEDiUOlOdQ0oLk9CQ9cxEUXaq1BU32XKvqeeIQH25Q
   syto/esyBq7rGMNC5AptjhnTE3xed7n3Clw2uCEo9RzPdZpX4sT99x1M3
   Y8z5KMdrbzTW/SabqeL7AR5ERCgHHmZIuWumY7fC9+nyS3XgPq8Z3ySCV
   vSi5RI+CGLkKv/11HdLJ73tq4X7lJZPgXnfELJV9Jg9xqsXu+yCIInH9e
   g==;
X-CSE-ConnectionGUID: 0GQ15ANXShS0oId/JQHaOA==
X-CSE-MsgGUID: Sj3sFGCtRTmCAAjFzGFujA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6467859"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6467859"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:01:14 -0800
X-CSE-ConnectionGUID: kjm6et3qSJuzcY/8OHs8sA==
X-CSE-MsgGUID: lvyzfiGfSNKpxpEgLd5veA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17261159"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:01:11 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 16 Dec 2026 15:01:08 +0200 (EET)
To: Ziqiang Xia <xiazq123666@gmail.com>
cc: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
    Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v4 0/2] platform/x86: Add Emdoor Intel EWMI platform
 driver
In-Reply-To: <20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com>
Message-ID: <cee38fd0-b085-7f67-5a3a-bc1dc1e3af50@linux.intel.com>
References: <20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1470246555-1797426068=:1179"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1470246555-1797426068=:1179
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, Ziqiang Xia via B4 Relay wrote:

> This series adds a pure-WMI Linux platform driver for the Intel EWMI
> (\_SB.EWMI) interface found on Emdoor-based Intel laptops, verified on
> the MECHREVO Wujie 14 2026 (WUJIE Series-Lark4-LNL, Intel Core Ultra 5
> 226V Lunar Lake, BIOS EM_LNL326_V1.0.19).
>=20
> In response to review feedback on RFC v1 regarding direct EC register
> access, v2 removes every ec_read() call and every board/BIOS-specific EC
> offset so the driver operates strictly through standard ACPI WMI methods
> (WMCD and _WED(0xD0)) using wmi_driver / wmidev_invoke_method(), gated
> by WMI GUID and WMCD GVER protocol version 1.0.1.0:
> - Dual fan tachometers (fan1_input, fan2_input) via hwmon (WMCD GFNS)
> - Platform profile (balanced / performance) via WMCD GPFM / SPFM,
>   synced with Fn+X hardware profile-switch events
> - Read-only touchpad_enabled sysfs attribute via WMCD GTPS (0x03/0x07)
> - Sparse keymap input reporting for _WED(0xD0) hotkey events
>=20
> Notes on firmware quirks and dropped RFC v1 features:
> - Legacy WMAA-WMCB methods on this DSDT allocate an 8-byte Local0 inside
>   AML and define CreateField(Local0, 0x20, 0x3F, RES3), aborting with
>   AE_AML_BUFFER_LIMIT regardless of input buffer size; they are unused.
> - EC temperature sensors (TSR1..TSR4) are dropped because TSR2..TSR4 are
>   already exposed via int3403_thermal (SEN2..SEN4 under \_SB.IETM) and
>   CPU temperature is already covered by coretemp / x86_pkg_temp / TCPU.
> - fn_lock / win_lock (EC5D 20 ms mailbox race) and auto_power_on (WMCC
>   write-only with EC 0xF5 readback) are dropped so v2 has zero direct EC
>   access and zero per-BIOS DMI tables.
> - SPFM (0x03/0x0a) arms ZZTT/TIZZ before Notify(IETM, 0x88) and before
>   writing EC5F, so an EC scan during the notify can consume a stale EC5F
>   and return RTNC=3D0 without updating PPMD (or return RTNC=3D1). The dri=
ver
>   verifies WMCD 0x03/0x09 readback and reissues the absolute mode up to
>   3 times using pure WMI calls.
> - Sanitized ACPI tables (DSDT + SSDT1..SSDT28, Windows licensing table
>   omitted) and decoded ewmi.mof are available at:
>   https://gist.github.com/winddd666/8f739d1cab5beb503f606093ade10d65
>=20
> Signed-off-by: Ziqiang Xia <xiazq123666@gmail.com>
> ---
> Changes in v4 (thanks to Ilpo J=C3=A4rvinen for the review):
> - Add explicit <linux/build_bug.h> include for static_assert().
> - Return -EIO instead of -EPROTO on unexpected firmware values in
>   touchpad_enabled_show() and ewmi_profile_get().
> - Return -EINVAL instead of -EOPNOTSUPP for out-of-range hwmon channels
>   in ewmi_hwmon_read() and ewmi_hwmon_read_string().
> - Deduplicate the profile readback check in ewmi_profile_set() with a
>   bounded loop (EWMI_PROFILE_READBACKS).
> - Move devm_work_autocancel() after devm_platform_profile_register() in
>   ewmi_method_probe() to avoid a teardown use-after-free.
> - Rename struct ewmi_event *priv to ev in ewmi_event_probe() and
>   ewmi_event_notify() to differentiate it from struct ewmi_method *priv.
> - Link to v3: https://patch.msgid.link/20261126-emdoor-intel-wmi-rfc-v3-0=
-7dfbb70f04a9@gmail.com

Please check sashiko's comments.

--
 i.

> Changes in v3 (thanks to Ilpo J=C3=A4rvinen for the detailed review):
> - ABI doc: update KernelVersion from 7.4 to 7.5.
> - Replace EWMI_FAN_COUNT with ARRAY_SIZE(ewmi_fan_labels) and add explici=
t
>   headers (<linux/array_size.h>, <linux/dev_printk.h>,
>   <linux/devm-helpers.h>, <linux/stddef.h>).
> - Use __free(kfree) with in-place declaration for the WMCD reply buffer.
> - Replace magic numbers (WMCD groups/commands, profile modes, event codes=
)
>   with named defines.
> - Switch mutex_init() to devm_mutex_init() and INIT_WORK() to
>   devm_work_autocancel() with proper error handling.
> - Move version-query error handling inside scoped_guard(mutex, ...).
> - Use 1-based retry counter in ewmi_profile_set() to drop + 1 adjustments=
,
>   align ewmi_hwmon_read_string() early-return flow with ewmi_hwmon_read()=
,
>   relocate the profile skip comment, and add blank lines / braces for
>   multiline blocks.
> - Populate semantic keycodes (KEY_RESERVED, KEY_KBDILLUMTOGGLE, KEY_FN_ES=
C)
>   on KE_IGNORE entries in ewmi_keymap[].
> - Link to v2: https://patch.msgid.link/20261123-emdoor-intel-wmi-rfc-v2-0=
-3f4a03095f2e@gmail.com
>=20
> Changes in v2:
> - Drop RFC prefix.
> - Remove all direct ec_read() calls, ACPI_EC dependency, and per-BIOS
>   DMI/EC offset tables (drop temp_regs, fn_lock, win_lock, and
>   auto_power_on / WMCC driver).
> - Keep the driver strictly pure WMI (WMCD + _WED(0xD0)) using WMI GUID
>   matching and WMCD GVER (1.0.1.0) protocol version validation.
> - Update ABI documentation, Kconfig, and commit descriptions accordingly.
> - Link to v1: https://patch.msgid.link/20261113-emdoor-intel-wmi-rfc-v1-0=
-d77ecf23693b@gmail.com
>=20
> To: Armin Wolf <W_Armin@gmx.de>
> To: Ziqiang Xia <xiazq123666@gmail.com>
> To: Hans de Goede <hansg@kernel.org>
> To: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
> To: Guenter Roeck <linux@roeck-us.net>
> Cc: platform-driver-x86@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-hwmon@vger.kernel.org
>=20
> ---
> Ziqiang Xia (2):
>       Documentation: ABI: testing: Add emdoor-intel-wmi sysfs ABI
>       platform/x86: Add Emdoor Intel EWMI platform driver
>=20
>  .../ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi  |   7 +
>  MAINTAINERS                                        |   7 +
>  drivers/platform/x86/Kconfig                       |  16 +
>  drivers/platform/x86/Makefile                      |   1 +
>  drivers/platform/x86/emdoor-intel-wmi.c            | 562 +++++++++++++++=
++++++
>  5 files changed, 593 insertions(+)
> ---
> base-commit: 5680519168f65666d2c03cc6ed8fe2b7052aee12
> change-id: 20261113-emdoor-intel-wmi-rfc-2173530b3df6
>=20
> Best regards,
> -- =20
> Ziqiang Xia <xiazq123666@gmail.com>
>=20
>=20
--8323328-1470246555-1797426068=:1179--
