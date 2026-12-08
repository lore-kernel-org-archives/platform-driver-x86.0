Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751821;
	b=f8jsZtzd4CpgtIJTqnPYhGwu8bNBy8qCzZlxd6uFUfzqijx+NzB7q8kz1r4pISxU4Ngd
	 CfoqLfPsnYZYZzrhWm9nX0RJoTBeHQHv+Z/YRStC9gGyEUXpGxAPXnHVBxrkb2vsjzdTP
	 /JfnK7lsPpK0ATiMGQ90WSpNg23A19lqo4pm6b1bIfS/7ODMaND16/lH3W9JLcuMRnpGv
	 BCcFsONrCuN3+xw7kbDa15hanvG48HBDVNQxHgBuxz9Lex72FBdB0seq4UflsoC3bw3le
	 5O61IyQ5RLTyLi8FjhyiBzhmD9Kf/HVe+MRIGDEhWfgth2r6CuJ+0mPl+Fd7+P4B+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751821;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=nvq9IN7HO19EPTKoMnMjyJw9jSn0/u1WPycQXfVln84=;
	b=c3z6xiFl++p53SB7bLfLGxT9NovJHOtnKu+o/OqEMePimZOmg3DSIKlEKbdSPXynn7PE
	 WNaTQIbBf1dJkFzO7X39zq5AdY5pk1qW9I1/wW/61OJvOqkZh92fuem4N/wECnUahc2e4
	 YzDjgdCcwss9DvSIoM92gY2SKjTfT9/E93uJCypRb8zejoI+7NB0MVj7VDk35p10/yvjm
	 N3U2rSxaG1vXkiUVsyjOIFKB7PuGRx13DlbXXREaX/PB5U8ys1xXhDeMHydLuEJc7SDxD
	 xM/7Zn3FgyLrI9ZJ/wu7myVPQZZWI/HqgReBD0tLxMJsNil+J8j0n1JBFzUmeLgKs/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iovMvCYZ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACC9606A330;
	Tue,  8 Dec 2026 17:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACC9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iovMvCYZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796751820; x=1828287820;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=nvq9IN7HO19EPTKoMnMjyJw9jSn0/u1WPycQXfVln84=;
  b=iovMvCYZKpv3G6EyOEAepR1d4vxSDzG8cezWQ6piB4tk+luoUR1IXW1T
   P19kgz8SJAonBHSApKlK0m3u+R9Sxjx1y9fc+VvjVdyl89xblKm3IWZNb
   pDZOobDLOHGyT5k6kvBFIIMuxXbfbBszBfko2mwGIa4I/yJXzM9HU+e1m
   yW7GG7iKtbn1kk0SpbKoL4hhHrozflewmkF1znNTuROUzATzxKcbJhIsK
   ljvsroI3nCB2u2V8KjlOGI/XFuL0Z9UMXlIadbhcf+Pa5moOTZjFNd67O
   uSgmGzRqvjuY+73LOQefU46D9ulc2ge8OMKVacnO2AUpx0viUoqxPDRFH
   w==;
X-CSE-ConnectionGUID: 7KL7Qwf1Qc2xJwMUqzqFHw==
X-CSE-MsgGUID: xGnvbtiKT+uA4qeBLCCKYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5621489"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5621489"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:43:40 -0800
X-CSE-ConnectionGUID: uTx+hLytSqO40MYFYYgLuQ==
X-CSE-MsgGUID: rSPMgsb1QyG04il1i/KS8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14809198"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.204])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:43:35 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 8 Dec 2026 19:43:30 +0200 (EET)
To: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
cc: Erwan Velu <e.velu@criteo.com>, Erwan Velu <erwanaliasr1@gmail.com>, 
    Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>, 
    Hans de Goede <hansg@kernel.org>, Carlos Bilbao <carlos.bilbao@kernel.org>, 
    Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>, 
    Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/5] platform/x86/amd/hsmp: Unify per-socket sysfs
 metrics
In-Reply-To: <84bf38b6-023d-4a62-851f-542691cb1eef@gmail.com>
Message-ID: <7959c329-b677-af47-a2d7-3624c3dfc44f@linux.intel.com>
References: <20261116155147.769630-1-erwanaliasr1@gmail.com> <3aee09df-b8e3-4c67-9095-1153219d306b@criteo.com> <84bf38b6-023d-4a62-851f-542691cb1eef@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-149629921-1796751810=:1211"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-149629921-1796751810=:1211
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Tue, 8 Dec 2026, Carlos Bilbao wrote:

> Hey Erwan,
>=20
> On 12/8/26 07:44, Erwan Velu wrote:
>=20
> > On 11/16/26 16:51, Erwan Velu wrote:
> > > From: Erwan Velu <e.velu@criteo.com>
> > >=20
> > > The goal of this series is to ease server monitoring, by exposing the
> > > HSMP metrics the same way whatever the driver, in a format that is
> > > straightforward to integrate in metrics exporters.
> > >=20
> > > The per-socket HSMP telemetry attributes (c0_residency_input,
> > > ddr_max_bw, pwr_current_active_freq_limit, ...) are only implemented =
by
> > > the ACPI driver, although they are plain HSMP messages the platform
> > > driver can send as well. Systems probed by the platform driver theref=
ore
> > > only get metrics_bin.
> > >=20
> > > Their location also depends on the driver: AMDI0097:0X with the ACPI
> > > driver, amd_hsmp/socketN with the platform one. "modprobe amd_hsmp"
> > > picks the right driver, but userspace cannot know in advance which tr=
ee
> > > it has to read.
> > >=20
> > > This series moves the attributes to common code and adds an amd_hsmp
> > > class with one socketN device per socket, registered by both drivers.
> > > /sys/class/amd_hsmp/socketN/ is then the same path whichever driver
> > > probed. The existing ACPI and platform sysfs paths keep working.
> > >=20
> > > Patch 1 is a pure code move. Patch 2 adds the class and wires it in t=
he
> > > ACPI driver, patch 3 does the same for the platform driver. Patch 4
> > > exposes the pwr_current_active_freq_limit_source bitmask as a single
> > > hexadecimal value, whose interpretation can be centralized in the
> > > monitoring stack (e.g. Grafana value mappings). Patch 5 documents
> > > /sys/class/amd_hsmp in Documentation/ABI/testing.
> > >=20
> > > This v2 reworks patches 2 and 3 following Carlos' review of v1, and i=
s
> > > meant as a basis for discussion: I would rather know early whether th=
is
> > > is heading in the right direction, in particular for the class approa=
ch
> > > and the AMDI0097:0X ABI question raised in the v1 thread, before
> > > polishing it further.
> > >=20
> > > Changes in v2:
> > > - Replace the separate /sys/devices/amd_hsmp tree, its root device an=
d
> > > =C2=A0=C2=A0 its hand-rolled refcount by an amd_hsmp class, as sugges=
ted by Carlos.
> > > =C2=A0=C2=A0 The kref.h remark from Ilpo no longer applies, as there =
is no shared
> > > =C2=A0=C2=A0 object to refcount anymore.
> > > - Platform driver: the socket devices replace the bare socketN
> > > =C2=A0=C2=A0 attribute groups. As class devices land in an amd_hsmp g=
lue directory
> > > =C2=A0=C2=A0 below their parent, a socketN symlink keeps the existing
> > > =C2=A0=C2=A0 /sys/devices/platform/amd_hsmp/socketN/metrics_bin path =
working.
> > > - New patch 5: Documentation/ABI/testing/sysfs-class-amd_hsmp.
> > > =C2=A0=C2=A0 Its content depends on the AMDI0097:0X ABI discussion wi=
th Carlos in
> > > =C2=A0=C2=A0 the v1 thread, and can be dropped or reworked accordingl=
y.
> > > - Collected Acked-by from Carlos on patches 1 and 4.
> > > - Rebased on v7.4-rc3.
> > >=20
> > > Tested on a Zen4 (Family 19h, HSMP protocol 5) server with the platfo=
rm
> > > driver, and on a dual socket Zen5 (Family 1Ah) server with the ACPI
> > > driver: attributes read through /sys/class/amd_hsmp, legacy paths
> > > still working, and 20 unload/reload cycles of the driver while readin=
g
> > > the attributes in a loop.
> > >=20
> > > v1:
> > > https://lore.kernel.org/platform-driver-x86/20261007125908.321186-1-e=
rwanaliasr1@gmail.com/
> > >=20
> > > Erwan Velu (5):
> > > =C2=A0=C2=A0 platform/x86/amd/hsmp: Move per-socket sysfs attributes =
to common code
> > > =C2=A0=C2=A0 platform/x86/amd/hsmp: Add amd_hsmp class with per-socke=
t devices
> > > =C2=A0=C2=A0 platform/x86/amd/hsmp: Expose socket attributes from the=
 platform
> > > =C2=A0=C2=A0=C2=A0=C2=A0 driver
> > > =C2=A0=C2=A0 platform/x86/amd/hsmp: Add pwr_current_active_freq_limit=
_source_raw
> > > =C2=A0=C2=A0 Documentation/ABI: Add sysfs-class-amd_hsmp
> > >=20
> > > =C2=A0 .../ABI/testing/sysfs-class-amd_hsmp=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 120 +++++
> > > =C2=A0 Documentation/arch/x86/amd_hsmp.rst=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 24 +-
> > > =C2=A0 MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0=C2=A0 1 +
> > > =C2=A0 drivers/platform/x86/amd/hsmp/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 2 +-
> > > =C2=A0 drivers/platform/x86/amd/hsmp/acpi.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 345 +-------------
> > > =C2=A0 drivers/platform/x86/amd/hsmp/hsmp.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 19 +
> > > =C2=A0 drivers/platform/x86/amd/hsmp/hsmp.h=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 8 +
> > > =C2=A0 drivers/platform/x86/amd/hsmp/plat.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 155 +++----
> > > =C2=A0 drivers/platform/x86/amd/hsmp/sysfs.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 435 ++++++++++++++++++
> > > =C2=A0 9 files changed, 681 insertions(+), 428 deletions(-)
> > > =C2=A0 create mode 100644 Documentation/ABI/testing/sysfs-class-amd_h=
smp
> > > =C2=A0 create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.c
> > >=20
> > Hi there,
> >=20
> > Sorry to ping again, any feedback on this v2 ?
>=20
>=20
> Yes, I should have feedback in the next couple weeks. Kernel review can b=
e
> slow, you don't need to ping every other week.

Extra challenge here is that there's overlapping work in the Suma's=20
thread, which makes the process even slower...

=2E..From maintainer's point of view, it would be the most optimal and=20
smoothest if the submitters sending on similar things would end up=20
agreeing to sending just a single series which contains no overlap of=20
contributions, taking what's best in both series.

I cannot force that of course, but except very significant delay if I need=
=20
to comb through not just one but two proposals and make all those=20
important decisions myself for a code piece I'm not the best person to=20
make judgements calls on in the first place (those working with the code=20
usually know it better than the maintainer, so we very often come in=20
with a significant disadvantage, though LLMs might have changed that=20
landscape a bit, the submitter could be even more clueless these days=20
:-/).

--=20
 i.

--8323328-149629921-1796751810=:1211--
