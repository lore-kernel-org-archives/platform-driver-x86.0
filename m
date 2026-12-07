Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665977;
	b=Xy+qyQcGXFQCF2bpBsZeXhOLnSEBuYk2Ez5KLkrsxeXpqTSgqRmrgGwVggtrvZzjCrCM
	 /cyOoaBr8WSNyZ8Qqom+ScFmW5Jn9npOvs8vd7x38Z03nrknve/5N35yWTdnJjWdLmP04
	 i/ZWE5vQCBVofUTa515Mc5J+WriUJz8I1cf2t8iVEdLLSI8WG7tT8MU5Epu0rFaq6NclM
	 pzzCweT5OmwgKMCD2B6lrY/4+rWi42KWbrUa5GZf+zoiUs4w6S7U6/me8rGzfxdAq68wj
	 IPoi4qsxKK3fL5VFD8TYwwaC+sEy1NLlfxowtWFGM5AnPLSRpXAMpg5MKKLpnmktyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NKTJSrZMqjMeRfO2Ymh/8t/peO5tWTRpeoEfUiQs4+o=;
	b=q63Ya+yuJl33VGUpWf99g+fsikC1hJGCbybBMC7RkjnTZCHJ2ZJBVCVPgj7rj6JxY5Cx
	 p8tWn888yfIQ389Tx6FOynsf/aAvVvBbou7JGjs/yRudzh8ERPdheL6pwj9PG7PRHQWIJ
	 F/bPcEG2B1a7RhrSjW7BAqpRTdINkUsPvQJJpKp3ayFIvJZ82yzkrpPYXJcLkQ6je2Yeo
	 mkxCq1C6wMGO1p13xJcc5kJbNljFrxCg4JbvgxcqxwEzDuoSSqrr9qRalXwLLzs4EuE+Z
	 XrM3Lb+atBWY4Ej9zsecEQOzmlbfFzjZO6mK+Xg7ut3VREkNbaPlU5+KM0u2s3i5WFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NigBG41u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12BB606A31D;
	Mon,  7 Dec 2026 17:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NigBG41u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82B41F00A04;
	Mon,  7 Dec 2026 17:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665976;
	bh=NKTJSrZMqjMeRfO2Ymh/8t/peO5tWTRpeoEfUiQs4+o=;
	h=From:To:Cc:Subject:Date;
	b=NigBG41u9W8Im4fnQJgYpM2hcUAwOaxT9u9BjsyB8vWUte70GG2Fgm5DqvphxY1ro
	 b9o8jlJUA9FCyErtcgvvw9RfU9WCwUOeKpC/VHc8EIPOGjo+wa49OmvGSU6lQGQ8um
	 hq6pN+/Lp7IKp9Aosu6O4MFWuEtZZtzSCAqRXCWVFybb6iNmy/EokPtygeCq55ZxWu
	 YDQ6XipkAg65bVOGLqEMBEtnGKLB1kxpJry6Ry2IbA8doSXUYjW5oG/Lvtud69eiqK
	 R8510Bdp6ZtLq9N3+x6UatI0i5AWtMQ9/WomtEry1gtpfOz3MKZtOw4hSW4hHdhPqC
	 ilc/GvBruSqdQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Muhammad Bilal <meatuni001@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	Rong Zhang <i@rong.moe>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH 00/10] platform/x86: Fix 10 critical and high bugs across x86 platform drivers
Date: Mon,  7 Dec 2026 17:42:47 +0000
Message-ID: <20261207175250.1097664-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series addresses ten critical and high issues across amd-pmc,
hp-bioscfg, lenovo-yogabook, and x86-android-tablets, grouped by
driver.  The fixes cover devres teardown ordering, SMU command error
checks, BIOS attribute error propagation, integer overflow, sysfs
kobject lifecycle, ACPI buffer alignment, IRQ request and release
ordering, and tablet error-path reference leaks.

Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: "Thomas Weißschuh" <linux@weissschuh.net>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Muhammad Bilal <meatuni001@gmail.com>
Cc: platform-driver-x86@vger.kernel.org
Cc: Rong Zhang <i@rong.moe>
Cc: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>

Lee Jones (10):
  platform/x86/amd: pmc: Release devres group before pci_dev_put()
  platform/x86/amd: pmc: Check SMU command errors when fetching DRAM
    address
  platform/x86: hp-bioscfg: Propagate negative instance ID on attribute
    store
  platform/x86: hp-bioscfg: Avoid integer overflow in
    audit_log_entries_show()
  platform/x86: hp-bioscfg: Store sysfs kobj only after
    sysfs_create_group()
  platform/x86: hp-bioscfg: Account for alignment padding in
    hp_get_integer_from_buffer()
  platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
  platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
  platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev
    on error
  platform/x86: x86-android-tablets: Put local pinctrl on error in
    Lenovo codec init

 drivers/platform/x86/amd/pmc/mp2_stb.c        |  4 ++--
 drivers/platform/x86/amd/pmc/pmc.c            | 11 +++++++++--
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  8 +++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 ++
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  2 ++
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 11 ++++++++---
 .../x86/hp/hp-bioscfg/surestart-attributes.c  | 17 +++++++++++++----
 drivers/platform/x86/lenovo/yogabook.c        | 19 ++++++++-----------
 .../platform/x86/x86-android-tablets/core.c   | 12 ++++++++----
 .../platform/x86/x86-android-tablets/lenovo.c |  2 +-
 10 files changed, 58 insertions(+), 30 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

