Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732654;
	b=BYfVC70uAWaE19RYXlzFwNGJkNRNVsNPpQ8IqMNcdVryMebmLwUB/1294CTgx6vdMvPm
	 29IOg6/8bEOJ3sS5Qu6cXxLTSCSKW0qQJcHBcvoULXTdDucRuOicPoWjQssc66YaicHS/
	 iOrOKA/OEmHl4BbHP9mWmWOl2mjhHYzFdNfaQkwIrO4HOEEEramGA9Z7B1ENgjDoWol7r
	 rFY10iSNRjKkskHQGAPu2UGqycc9AAl+WJudHzG+e8dDWdQKqUg3qAygNSPnJ0YkJE4Y0
	 Vlt8G53QyAUwcUGsrAA0gzhAGDCTl5RIAnlC0DvSAShGNVIzdCO8HrLJQHgNVs5ngVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TJCri1ud26bGOv7voYCliHH55F/yY8X9rORF87XRaYY=;
	b=UJLQnc3NfCAW5IsMlB1u87v64awNucJQ1+YssKjHKgUAUPF4Qc60g+3MNi7Z/QRpupHn
	 0cFQsEqDTxEBhgSmGtdSzYCRDmafcsFgwaKBFedeTAYEjmyqakR4ifiJQysQHtszbb67P
	 TwvjVczEXWJaymXzgbBj36KBd5kKg/YxdpVChHn06eTkyceqIFl6iTpziJgZU8CT4Q5s9
	 1BpCChxxANjN5kTP2bAlOiVeYamAxiZhXsMtJZhWTFJcKbvbDKwVQSzMWGhFWahU0fnan
	 HCBd1QPIhWiOHv0ASCuu7nSEuxsFReHee9g/XmqBYP9HHG9YmZi6HI1mIwaPoPOngjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hRr/7R8b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAB4606A334;
	Tue,  8 Dec 2026 12:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRr/7R8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1FE1F00A07;
	Tue,  8 Dec 2026 12:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732654;
	bh=TJCri1ud26bGOv7voYCliHH55F/yY8X9rORF87XRaYY=;
	h=From:To:Cc:Subject:Date;
	b=hRr/7R8bGWT666iBGzWOIxoEPYEu7EHyVvGNeOhZn1E4/0IxuAxeZhcIWESEWTlps
	 Z/pp0bK7+YW1BCQEGNJZVDv2KAJ1e1pNChrq8Yz5Fu7eYULDlmh29MPM3/4PZiAx7/
	 z57zQc4KPaO35j1qMq+FKT/kIg9S3cpqMrSFqR1+lvfBAelrfk6kBNZY7YO/9+gcZ8
	 wwf0NPrgbEjirF6YDIZr5nyY3FtBy1ypW3LX7ryOHuK8glfOoa1StflRnEgd0bfbds
	 hQ+ALtdBHyw7NrREoxT30nwL0/SJutVgf1+cG15i1QlyoIG9X4rOCjiPGBeXls0FcB
	 uW7d/qjAmhsqA==
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Xi Pardee <xi.pardee@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: tzungbi@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tfiga@chromium.org,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH v5 0/3] platform/x86/intel/pmc: Disable ACPI PM timer during suspend on PTL
Date: Tue,  8 Dec 2026 12:22:15 +0000
Message-ID: <20261208122218.1180301-1-tzungbi@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the ACPI PM timer is enabled by firmware on Panther Lake to drive
the wdat_wdt hardware watchdog, leaving it running during s2idle blocks
S0i2.2 entry (keeping the SoC in S0i2.1).

This series adds lockless support in intel_pmc_core to disable the ACPI
PM timer during suspend and restore it on resume if it was previously
enabled:

- Patch 1 adds static inline stubs for the acpi_pm suspend/resume
  callback helpers when CONFIG_X86_PM_TIMER is disabled.

- Patch 2 adds generic opt-in support in intel_pmc_core via
  struct pmc_reg_map.

- Patch 3 opts Panther Lake in.

Regarding Wildcat Lake (WCL): I'm not sure whether WCL needs the same
fix and don't have WCL hardware to verify it, so this series keeps the
opt-in scoped to Panther Lake.  With Patch 2 in place, WCL can easily
opt in via wcl_pcdn_reg_map if needed.

---
v5:
- Rebase to next-20261207.
- Check pmc and pmc->map before dereferencing in pmc_core_remove() in
  Patch 2.
- Add s2idle test results with CONFIG_X86_PM_TIMER=y and
  CONFIG_PROVE_LOCKING=y in Patch 3.

v4: https://lore.kernel.org/all/20261119030117.3943303-1-tzungbi@kernel.org
- Split into a 3-patch series.
- Hook acpi_pmtmr_register_suspend_resume_callback() when
  CONFIG_X86_PM_TIMER=y to preserve ordering vs. the acpi_pm clocksource.
- Include S0i2.1/S0i2.2 residency evidence in Patch 3.

v3: https://lore.kernel.org/all/20261112032040.930597-1-tzungbi@kernel.org
- Rebase to next-20261111.

v2: https://lore.kernel.org/all/20261016075416.3139759-1-tzungbi@kernel.org
- Include <linux/bits.h> for BIT().
- Rename ptl_set_acpi_pm_timer_on_suspend() -> ptl_set_acpi_pm_timer().
- Update register values on separate lines.

v1: https://lore.kernel.org/all/20261015035712.3604634-1-tzungbi@kernel.org

Tzung-Bi Shih (3):
  clocksource: acpi_pm: Add stubs for suspend/resume callback helpers
  platform/x86/intel/pmc: Support disabling ACPI PM timer during suspend
  platform/x86/intel/pmc: Disable ACPI PM timer during suspend on
    Panther Lake

 drivers/platform/x86/intel/pmc/core.c | 50 +++++++++++++++++++++++++++
 drivers/platform/x86/intel/pmc/core.h | 11 ++++++
 drivers/platform/x86/intel/pmc/ptl.c  |  2 ++
 include/linux/acpi_pmtmr.h            |  5 +++
 4 files changed, 68 insertions(+)

-- 
2.56.1.987.g2ec0ab4260-goog

