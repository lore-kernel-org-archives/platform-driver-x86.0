Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433022;
	b=pG4sLTLTxwIc4/r6+lwys+5jbFJIApRiqoaCFkUao8yG/44/I0ctqLXZ2MF1nVlX9OqE
	 DysW14xpIukZlih15MvyZZx0YQSLMK2viXN5L0IXCk93OeQflq5Xj5OOYc6S8yrW9ZNZj
	 /SztREcSLmM5gAAizGxkAwYD6KJllVmeUAKcx3xe3oF/yNgXHZW0X+Xqxxi4sXfN1Bb9g
	 Mm20gEW+7vNtJWsp1v9p9LthZCc15dE2xLVSMGDdwRV3MBAPYocd46r4aJFg7UHrR+qSl
	 Usr00ORiBHtiuBLAx67YvyGQNOu71F6wKhYw38JDJRK5bc049hlQyKXB8nm/jVhhmfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w9oMOnVnEwf/nkLWfUMSwJTbc+5433P76B43UvfAvz0=;
	b=OHwuoODPzEki/oMqBWJJlocJv14dvEfE3jApWtmyLtfpwfVN8A3+6ce2fYr6g7tjLC3/
	 lA2pi9Y0PqROsHzBKdL/z0kle1k4N2V6pwsuoRhWf5fbJQYX3uuyVv1FBqN6Eb+uQmzXd
	 17IZygrDQ3L4WGLUfxvo746q5T+hdyc4t7MtgcpaBh08JknXVkNqp7GnsxmyedCWMn3bJ
	 EEsSfvV0mCnuiuXshvYuNBRlh9pmOb7Uju8NskKP0lITmGoSY0Qud6R3Svq4IUf0BoEFQ
	 j321CVo99ClDJCSosfE8abVry9E53A6M0BN3FnY0CxIXLbF2E2bClLwYnolGkiVfIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ieo6YIIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0659E606A336;
	Wed, 16 Dec 2026 14:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ieo6YIIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5141F0156B;
	Wed, 16 Dec 2026 14:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433021;
	bh=w9oMOnVnEwf/nkLWfUMSwJTbc+5433P76B43UvfAvz0=;
	h=From:To:Cc:Subject:Date;
	b=Ieo6YIIi8H3ZcKS0XLSee/k9tRiRtneKww9eh7M25maD9a2xZpXPKBPJAVCewKKIU
	 qQ//dMmjMqUTr0RiFdrZGtnyOTuPFrny38+hM7ZV9nId7VZYKEe7cdah6P9kZAAQ4m
	 lfGKT+IVq+9ny+cJ0ITMYSS3EHOVO3B7NkxDlQe53qvvwFXiPO6uJMNOpP5o3Lpk8Y
	 SwiwCqtYDzzkCsw/0r83Ze8IlopXoTI9r+9PmKYMbaSRUam7aTqzM0Akv4Ot1JWJXI
	 hoIbhOZ5X7q5Yo0lIHhQDckKVruejnIcb6hAJdSrgG6qb5ZeMbPG7AR8IcvMRfd91Q
	 w0nyH3DlNJ9qQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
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
Subject: [PATCH v3 00/10] platform/x86: Fix lifetime, bounds, overflow, and IRQ ordering bugs
Date: Wed, 16 Dec 2026 14:55:42 +0000
Message-ID: <20261216145656.2305738-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

This v3 resends the full ten-patch series as requested by Ilpo Jarvinen
so the entire set can be replaced cleanly with all collected review tags
and the latest hp-bioscfg review feedback folded in.

v2 => v3:
 - Rebase onto latest linux-next
 - Collect all v1 and v2 Reviewed-by tags on unchanged patches (Mario
   Limonciello, Rong Zhang, Muhammad Bilal, Hans de Goede, Mark Pearson)
 - hp-bioscfg (patch 4): also bound firmware count by LOG_MAX_ENTRIES
   (254) per Muhammad Bilal and fix Fixes tag to point to
   surestart-attributes; drop prior Reviewed-by tags following rework
 - hp-bioscfg (patch 6): express alignment and read width using
   sizeof(*integer) and a u32 pointer per Muhammad Bilal; drop prior
   Reviewed-by tags following rework

v1 => v2:
 - Rebase onto latest linux-next
 - hp-bioscfg (patch 3): refactor ATTRIBUTE_PROPERTY_STORE() and
   store_password_instance() to use __free(kfree) and early error exits
   per Ilpo Jarvinen
 - lenovo-yogabook (patch 8): move yogabook_remove() into an
   error_remove: unwind label per Ilpo Jarvinen

Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: "Thomas Weißschuh" <linux@weissschuh.net>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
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

 drivers/platform/x86/amd/pmc/mp2_stb.c        |  4 +-
 drivers/platform/x86/amd/pmc/pmc.c            | 11 ++++-
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  8 ++--
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  | 41 +++++++++++--------
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 32 +++++++--------
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 11 +++--
 .../x86/hp/hp-bioscfg/surestart-attributes.c  | 17 ++++++--
 drivers/platform/x86/lenovo/yogabook.c        | 22 +++++-----
 .../platform/x86/x86-android-tablets/core.c   | 12 ++++--
 .../platform/x86/x86-android-tablets/lenovo.c |  2 +-
 10 files changed, 96 insertions(+), 64 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

