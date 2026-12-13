Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178494;
	b=RfwnwZUx8/uCRayVg3xPYVpGEXUv0pkiRZ5pXvCVoKmO6QRkPICNKwz+ChnJLzqArLQJ
	 9O2C2tlGNucbKpNb4SC6F+Rf9Gfye6f4cLnm9J/pjzG+qps6njK4FqyKfQCqs7CcJKvKk
	 8cVO0y3WJcZ29zGTMmE9hccK5hw3o6dijyqzAQ0XlHjvFc4bPYSVWjEUMyTgEagc9cRCK
	 DfUN9QMhISYENWHlo6BaMN6UPdJgen2Pi7kw3bHTE1IAIbYDoTRErIMK8E4TWRj1SyjFL
	 ldY/bQ/CCfLfp3nwMseyPGRE+j7pIfFV8i9yMEUZCI+I6pbERtQqqxVh6PDXlBUlcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7DimSRc0fSukeBHeC9XX+IFmDH3gZzx1TyWB1GLBnT4=;
	b=Wk7Z7d/+avj+cNAGRIC4v30WZY15CPGZ2/zuQk0V1dg/O7CIdN8nYAL7n5XSRW3tKNu0
	 ZgQOijtmcRKamG2Avsv+pl1JImRdOeVzxzGwk7SIOMqqa8IwsrYXwBqJYg0qYrBP4hjpW
	 lLMAL+MWIWhD/uNG5y1w6qrJoYClq+xzKNNYXxQqyGO23aLOBjigAA8TpHllJ26wqdPnu
	 ucJM2Cv+8Vsv958NjEZnHM6j5XSTYcrPhXns9HtktM75noAP2+D3VkqJsRMJjuvaiZVuu
	 X4fPqbZjxsHG6UL/8P0XG0iPg8rZKFIAvTDFLdB2H34vP+ZeJuC2q342rcEtRD6CSIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kygijZsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB69606A31D;
	Sun, 13 Dec 2026 16:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kygijZsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EACA1F00936;
	Sun, 13 Dec 2026 16:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178493;
	bh=7DimSRc0fSukeBHeC9XX+IFmDH3gZzx1TyWB1GLBnT4=;
	h=From:To:Cc:Subject:Date;
	b=kygijZsEX4WnzySZachiHDNUwMVwBFfpusJVDF8W0aiLrQfANab7Nzg1v7xOR5knw
	 /TFlS8/E/O7pnfBedPtI009WWyq0fwvcPURSSjmhapc/81N3aUa5kzvn9d9pCXlZc2
	 ybIQAzoBnGg3vCKfRn8UEZOXZVK0w5Gmq9czXQ4RyQKR2GV2ajNCTG2Dv+bmXQvYsq
	 Y9ms18ZUmws1vc/PyNFREP08jJfGQf9o3uOeKKAivfFPjQU7NNaMZK9eE0/J7NIVWS
	 GSg2r5usExMbK+61oDIt5f2/LXkvoq/A3ORppt+RnwC7WQwnD8qsiUakJyxYr5+YVy
	 MSSf47e+KL96g==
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
Subject: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow, and IRQ ordering bugs
Date: Sun, 13 Dec 2026 16:13:18 +0000
Message-ID: <20261213161447.3225155-1-lee@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series addresses ten Critical and High severity reports across
platform/x86 drivers, rebased onto linux-next.  The fixes cover devres
and SMU error handling in amd/pmc, attribute store error propagation,
integer overflow, sysfs kobj lifetime, and alignment padding in
hp-bioscfg, probe/remove IRQ ordering in lenovo-yogabook, and error
teardown in x86-android-tablets.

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
2.56.1.987.g2ec0ab4260-goog

