Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458805;
	b=V/XDKOpn5cSmUbqfsBoTOUtX91KZ1A6FYSLYFpLQJdmdHiDCswpCG+eNRMYyROjdO0mo
	 lqD+/uNh0ocKtNu9rRuMdEeChb0yJm22A/3jtouuoFx4jtEJYkD715Jnf7BVWYSIsQlw/
	 RbkOg085lvXxX2Uj7M8WB4VIAc/bN+6GDCFcZRAvJSu5nqkpD/hxkX5uLTNCLQ9J1A5qe
	 RYTBSvbZhykIITB+xZiPMeWBuumg7XpJ1OalMT5izhFp0rCZVPI5yAstcpP3isxjBFL+2
	 3iDYfaoZWbm8onTd3iobX3yQpMCoRUzd0nxNCnzyesKIfa7cx4ncbI98neRFM2gwrqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MplRFzT2oCIi5tmILC/8ZiD6EZgWfawz7IC6vyt0zC0=;
	b=uTHqey031/4Rbr/OOBYdPEEzE19z/Y9bUiu6QBFirIebogRpu5bexkP+s+4+yWsIRNwN
	 fW7A3Eo9lUikzzMbbRIdE7ALZlQk1RiJP1DAAlBWHSMiGV8TC8AQlpDLA6c6Ei6znoRYz
	 ZvDdcYLHObIvYVmWgg4kCnrsU9eStybDG6D6hR/WYqIMkd0uOQAHjD1lmApUj1DEz1EVn
	 FBQtvuk6zZBWXJ2K0dnoZHZmbOpY1bAQob19FRjFj3i7ixMmG1ULG9WB2MUB2qFnr3yY7
	 XsWcnKp2fx9hLNVgY+cUYqcW8MeDQWLTFEopgK0vZTN5X+3bYr0ApEdGvIBjf4A4vnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=liRBoaxc;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE95606A327;
	Wed, 16 Dec 2026 22:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE95606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=liRBoaxc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458805; x=1828994805;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=MplRFzT2oCIi5tmILC/8ZiD6EZgWfawz7IC6vyt0zC0=;
  b=liRBoaxcZrGHLYgrbqcjo4uqerZjEbFzw9/GPCn+VSzXxfQ8hwlnrWKC
   OHCwkLg9l+cTn5NdJzwuQlKtmXx/MSPLc9YN50fn9LKFpuMhKBdHpJx94
   /GnSLV9yWHDYqcQ/Si8vEm9YIhosApDJOhpPNN/OZtRfad/+1l9F9G+Tp
   FRPBW/8N6i5Pgr8R1UntGD96g7rZ6Q2SYStaZF6vDOoEublwm4PQ/tkrV
   ADm37LiBmI0T1eReXAXQhE+vJzKvF09FNQNhH8RPDYb1f5ScVkYpwrGzq
   3osKMqeo/hnPVeNpMLvJ9IHuWesjg67R8nWymnpbyNidn58/TFgsYaqFE
   w==;
X-CSE-ConnectionGUID: GvauGZ5iTCWFlY+V4KRHAQ==
X-CSE-MsgGUID: f0QkHAmsRcKviLOoRhIk3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576147"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576147"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:45 -0800
X-CSE-ConnectionGUID: qRVt9e31TVihmTEx3Urs7Q==
X-CSE-MsgGUID: pivVAAzBTrqkTYNGzIlKkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427150"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:44 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/8] platform/x86/intel: Harden PMT discovery against malformed device data
Date: Wed, 16 Dec 2026 14:06:32 -0800
Message-ID: <cover.1797457966.git.david.e.box@linux.intel.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The Intel VSEC and PMT drivers build kernel copies and MMIO mappings from
discovery data read from the device:

  1. DVSEC/VSEC config space,
  2. the PMT discovery tables,
  3. the feature tables pointed to from the discovery tables.

Several of these fields are used without being validated against the
buffers or BARs they describe, so a device reporting out-of-spec values can
make the drivers write past kernel structures, index past arrays, or map
MMIO outside of their own BARs.

These issues were found during an internal AI-assisted review of the PMT
codebase. An LLM was also used to draft the fixes and to build the test
tooling described below. Each finding was verified against the code, and
each patch was reviewed and tested before posting.

Patches 1-3 and 8 harden the PMT discovery driver against malformed
discovery and feature tables:

  1. attr_size from the feature header sets the length of a
     memcpy_fromio() into the fixed-size struct feature_table. The only
     check was against the MMIO source size, which is also device
     controlled, allowing a write of up to 1004 bytes past the end of the
     destination. Bound it by the destination.

  2. Replace a WARN() on a bad table size with dev_err_probe(), since
     malformed device data should not panic systems with panic_on_warn
     set.

  3. The feature id is used as a BIT() shift and as an index into
     pmt_feature_names[] before it is validated.

  8. Each discovery entry is copied into a 16-byte struct
     feature_discovery_table, but the entry size comes from the DVSEC
     and was not checked. A short entry was read past its end; for the
     last entry at the end of its BAR, past the mapping. Copy no more
     than the entry holds.

Patches 4-7 validate the MMIO ranges built from discovery data against
the BAR they claim to be in:

  4. In the vsec driver, reject a DVSEC/VSEC table BAR index (tbir) that
     is out of range or not a memory BAR, and discovery tables that
     extend past the end of their BAR.

  5. Record the discovery BAR in struct intel_vsec_device and export a
     helper so the PMT drivers can apply the same check to the ranges
     they build.

  6. In the PMT discovery driver, check feature table resources against
     the discovery BAR before mapping them.

  7. In the PMT class driver, check telemetry and crashlog regions before
     they are mapped, and mmappable by userspace, including ACCESS_BARID
     regions whose BAR index can name the nonexistent BARs 6 and 7.

All patches carry Fixes tags. Patches 6 and 7 depend on the helper added
in patch 5.

Testing:

The malformed-data cases were tested on an emulated OOBMSM-style PMT device
in QEMU, extended with fault injection to corrupt one discovery field at a
time. With KASAN and UBSAN enabled, v7.3 showed each bug:

   - an oops from the attr_size overflow corrupting struct feature (1),
   - a WARN on a short table (2),
   - a shift-out-of-bounds from the unvalidated feature id (3),
     and discovery tables, feature tables and telemetry regions mapped
     outside the BAR (4-7).

With the series, every case was rejected with its message and
no warnings, sanitizer reports or out-of-BAR mappings.

For regressions, PMT state with and without the series was compared on

  - Diamond Rapids (OOBMSM with enhanced discovery),
  - Tiger Lake (which uses early client flag, shifted table offset)
  - Nova Lake with a Battlemage card (VSEC data registered by xe).

The devices, telemetry and crashlog regions, and features were identical.
All regions read and mmapped in full and the discovery KUnit test passed.

The QEMU negative tests were rerun with v2 on the series base and all
cases were rejected cleanly. The hardware regression testing was done with
v1 on v7.3. Beyond the new patch 8 and the review changes, v2 only
changes how patch 1 handles a malformed attr_size and splits v1 patch 4
without a functional change.

V2 changes:
  - Patch 1: fail probe on a bad attr_size instead of skipping the
    feature, matching the other malformed feature table checks.
  - Split v1 patch 4 into the vsec validation fix (4) and the BAR
    recording and exported helper used by the PMT drivers (5).
  - New patch 8: bound the discovery entry copy by the entry size, found
    by the QEMU fault-injection tests.
  - Patches 1, 2, 6 and 8: add braces around multi-line if bodies
    (Ilpo).
  - Patch 4: use pci_resource_is_mem() to check the BAR type (Ilpo).
  - Patches 4 and 5: document when no discovery BAR is returned or
    recorded, and rename intel_vsec_check_table_bar() to
    intel_vsec_get_table_bar().
  - Rebased onto review-ilpo-next (v7.4-rc2).
  - Cover letter: fix typos and the overflow size.

v1: https://lore.kernel.org/all/20261031012939.377995-1-david.e.box@linux.i=
ntel.com/

David E. Box (8):
  platform/x86/intel/pmt/discovery: Bound attr_size against
    feature_table capacity
  platform/x86/intel/pmt/discovery: Avoid WARN for malformed tables
  platform/x86/intel/pmt/discovery: Validate feature id before use
  platform/x86/intel/vsec: Validate discovery table bounds against the
    BAR
  platform/x86/intel/vsec: Record the discovery BAR and export a check
    against it
  platform/x86/intel/pmt/discovery: Validate feature table against the
    BAR
  platform/x86/intel/pmt: Validate telemetry regions against the BAR
  platform/x86/intel/pmt/discovery: Bound the discovery entry copy by
    its size

 drivers/platform/x86/intel/pmt/class.c     | 21 +++++
 drivers/platform/x86/intel/pmt/discovery.c | 51 ++++++++++--
 drivers/platform/x86/intel/vsec.c          | 97 +++++++++++++++++++++-
 include/linux/intel_vsec.h                 | 10 +++
 4 files changed, 168 insertions(+), 11 deletions(-)


base-commit: 14d4d49ed486d30fc4f54c22d04ec50f249d58e8
--=20
2.53.0

