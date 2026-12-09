Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810416;
	b=LH5MnBsQYpTd/HlkSO8emLTZ1jVAkmd65NNev7YRjJo+1W7z1UeRIidlBwfrYGnsQZxl
	 siyG+29PEOKcLr3LP3a5Xczti0T4JJZ3IU7UPvVKYm1aJjSokTfW2ZZAT15vHwE/Vf0Xz
	 iNylhVaxFBv98+n5+jhf54eP7KO4AUnAXd8Znt3dKYDSCfhzA8GsjNUjf8dHmDbWA0/+Y
	 NTpY1OrAPD6toxJrtRmXDvcHh0ZpbK8CGv3z0c7j8HOAMlHeG59eb3MBGW9yisMNF0iX8
	 IeXCAfCXE8bqQ9FNkEoy+Gfh2y9jZmWUeZ6BXuyLZFZFmz7aZGyjPKlCT7AveawkgTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810416;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O5NfBceJnwL1BZm44uX9+AuUi46OycXFKNNjuUA6ZdQ=;
	b=Gi0/wbnLKCVu6rfcJg1aF+FmDwVJQ3e7yCWZ3/WhrLRxBO+q9x2UgCbN7Ph5HJ6uHwI5
	 VdhqPh+ar7wWvzvzyRlcjQsoKkn/7BsKV0J8BEV/7Gj76wyWsiBxBCinrSlYNCGscSW28
	 5gE3zbkrBUNG4B0MCgLcAaMNZTCJrBOcGhdVrgIKAdacbWc91sKK53HqbPNrZH7MnhoG9
	 DWaLJqmsg9DCDMJIJzqUBK1XL4NGXWcC3+ZtgMcPiDdQJjJA6+NPWiL2o99sAS6G8oMAE
	 OtiY6yOpOIrBR3KPV7ek09nwnPSeifbL7leJZqW5bmoeiBtNpzO/WK/MAC+ht30Vycg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdmYGMNJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBFE606A68A;
	Wed,  9 Dec 2026 10:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdmYGMNJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796810416;
	b=Nbl7ANMlBk4tnJNW+vvnTAJSmuVdanFxh2/sg2pugiX1tbwt6cTjGBN+NF/nS/AAisJd
	 Y9lb9hMS2B6sCnDYtWEygXV37G4CY+FtfgE+dBTpBfr2ppD4pHPs/VguTQ1NlLy9VBlSc
	 TmlFIok7k+jRoZBENNjd3aG+fcvsmHYxgjzgDv41O3a76eC1jyBHG8HyIphb0wbS4segw
	 zAnAv8cLHD4drcH1oT9oyWn8+qsRJNMRBx4mcHGpe5dYlpFt2XzBX9DJFSYIt2R9vvygN
	 e710NQ939izxxk+u8uF2zbcFJcZeh+d+tb9nyVHeeHiMTlYw9rGY9p1gkE7wLjEuFVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810416;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O5NfBceJnwL1BZm44uX9+AuUi46OycXFKNNjuUA6ZdQ=;
	b=1e7/g1PqurZj/UeHRC0hmN+OmB76pg9w4KnkkJqXGRObgWhFNirCTD2+9/CC0uDPnyLj
	 EZJXSa9+FMt2526Rskh7RDcwVumayiNRA/JaXSheQjwEZYrDlSOMVaM2lPNl2Z55tJKNx
	 L3IwAWjESMRn3jBybjM6QpO9frexvcEJnUHB5fWbXPrE5gokox/YBXrIxHSJxmRLXT/X1
	 w8bouqY9V7yng9cOJ8qrDrecdTSz+7bDqRAOgrggPUvON8ZePuh8fYsFMRuAvCFqQL1RG
	 VElh+jyyBXhZ185EY2q0ziDlfm4S7wiGLdIxcLauQhbIAqHCd/xN7fBI/jMDIHfsKjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9AA441F00A10;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810416;
	bh=O5NfBceJnwL1BZm44uX9+AuUi46OycXFKNNjuUA6ZdQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MdmYGMNJNFAInfAr0o/Z4H6YE4ZSwGyetApzKUGMiWY47gE2yNjhHLyevPs0ndvkt
	 b1uLVMz6yK6DftUhSCNxn4dhR3U1N3zZk3ZaiCjgPPFkpVNXMYCBBuumdYKh9mLFcJ
	 pE9B/DHVg7hUVtMZe1V49aWAbiTmVs/S6QDoHN1dPVRzWXdD1pakwzbfrnj7J4Fxr7
	 B1nsTC6C+BmN/zaOOnBmvDUaIHbdk/Q7tZkONoCLZ734YBlv87XGA4awoL0zqVJ5zT
	 XTZ7Ij3huQxtiTioOaocBfvSGi1ED2bJJIQlODKZNwlIHGohK7eyqqbH2VqVMGnZAm
	 BCb4FsKndaySg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21894517FA;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 17:58:19 +0800
Subject: [PATCH v2 1/4] platform/x86: clevo-laptop: add minimal WMI driver
 skeleton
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
Message-Id: <20261209-clevo-laptop-v2-1-dfb810482782@gmail.com>
References: <20261209-clevo-laptop-v2-0-dfb810482782@gmail.com>
In-Reply-To: <20261209-clevo-laptop-v2-0-dfb810482782@gmail.com>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Nick Dowsett <nick42d@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Armin Wolf <W_Armin@gmx.de>, Werner Sembach <wse@tuxedocomputers.com>, 
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796810413; l=4822;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=SQAew1jvXYB4T2bYnGQnH5+nWq2fer3W6b6IIO85FUI=;
 b=jUFyJC1/mHJS1/5nnMNfA7nOxAdmYPVltV3Yc6fNOSSJRGD58NUQZssX7W9dIb6bJzYZ+OYsL
 lbZHwyOm8VEARUz7NYXo/9YXzSM+T9r1R/odgl2LDkYoWpiIyfsK2Ah
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds the new Clevo Laptop module, which at this stage does nothing but
probe and register.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 MAINTAINERS                          |  6 +++
 drivers/platform/x86/Kconfig         | 16 ++++++++
 drivers/platform/x86/Makefile        |  3 ++
 drivers/platform/x86/clevo-laptop.rs | 72 ++++++++++++++++++++++++++++++++++++
 4 files changed, 97 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 90988a824d26..058981b4353d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6568,6 +6568,12 @@ F:	scripts/Makefile.clang
 F:	scripts/clang-tools/
 K:	\b(?i:clang|llvm)\b
 
+CLEVO LAPTOP DRIVER
+M:	Nick Dowsett <nick42d@gmail.com>
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	drivers/platform/x86/clevo-laptop.rs
+
 CLK API
 M:	Russell King <linux@armlinux.org.uk>
 L:	linux-clk@vger.kernel.org
diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 9ce384e0475e..5c546af578c2 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -1059,6 +1059,22 @@ config OXP_EC
 
 source "drivers/platform/x86/tuxedo/Kconfig"
 
+config CLEVO_LAPTOP
+	tristate "Clevo Laptop Platform Driver"
+	depends on RUST
+	depends on ACPI_WMI=y
+	depends on DMI
+	depends on LEDS_CLASS=y
+	help
+	  This driver provides platform support for Clevo barebones
+	  laptops. Currently only Clevo NLx0AU boards (e.g. Metabox Edge
+	  NL57AU) with a 5-step white keyboard backlight are supported
+	  over WMI. It is intended to be extended with additional Clevo
+	  models and EC features over time.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called clevo-laptop.
+
 endif # X86_PLATFORM_DEVICES
 
 config P2SB
diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
index 229057234d00..070af05a2064 100644
--- a/drivers/platform/x86/Makefile
+++ b/drivers/platform/x86/Makefile
@@ -158,6 +158,9 @@ obj-$(CONFIG_SILICOM_PLATFORM)		+= silicom-platform.o
 # TUXEDO
 obj-y					+= tuxedo/
 
+# Clevo
+obj-$(CONFIG_CLEVO_LAPTOP)		+= clevo-laptop.o
+
 # Winmate
 obj-$(CONFIG_WINMATE_FM07_KEYS)		+= winmate-fm07-keys.o
 
diff --git a/drivers/platform/x86/clevo-laptop.rs b/drivers/platform/x86/clevo-laptop.rs
new file mode 100644
index 000000000000..57098f42782a
--- /dev/null
+++ b/drivers/platform/x86/clevo-laptop.rs
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Clevo Laptop Driver.
+//!
+//! Currently supports only the 5-step white keyboard backlight on Clevo
+//! NLx0AU boards (e.g., Metabox Edge NL57AU).
+//!
+//! Copyright (C) 2026 Nick Dowsett <nick42d@gmail.com>.
+//!
+//! Inspired by TUXEDO Computers' drivers.
+
+use kernel::{
+    device,
+    dmi,
+    prelude::*,
+    wmi, //
+};
+
+/// # Note
+///
+/// This GUID is non-unique (shared by Uniwill for example) and cannot be trusted
+/// to uniquely identify a Clevo device.
+const CLEVO_WMI_METHOD_GUID: &CStr = c"ABBC0F6D-8EA1-11D1-00A0-C90629100000";
+/// DMI board name allowlist, restricted to tested boards since the WMI GUID is not
+/// unique.
+const SUPPORTED_BOARDS: &[&CStr] = &[c"NLx0AU"];
+
+module! {
+    type: ClevoLaptopModule,
+    name: "clevo-laptop",
+    authors: ["Nick Dowsett <nick42d@gmail.com>"],
+    description: "Clevo Laptop Driver (Keyboard Backlight)",
+    license: "GPL",
+}
+
+/// RAII guard for Clevo Laptop Module holding all subsystem drivers e.g WMI.
+#[pin_data]
+struct ClevoLaptopModule {
+    #[pin]
+    _wmi_driver: wmi::Registration<WmiDriver>,
+}
+
+impl kernel::InPlaceModule for ClevoLaptopModule {
+    fn init(module: &'static ThisModule) -> impl PinInit<Self, Error> {
+        pin_init::pin_init_scope(move || {
+            // SAFETY: This is called inside module initialisation.
+            let maybe_board_name = unsafe { dmi::get_system_info(dmi::SystemInfoField::BoardName) };
+            if maybe_board_name.is_none_or(|board| !SUPPORTED_BOARDS.contains(&board)) {
+                return Err(ENODEV);
+            }
+            Ok(try_pin_init!(Self {
+                _wmi_driver <- wmi::Registration::new(c"clevo-laptop", module),
+            }))
+        })
+    }
+}
+
+/// RAII guard for Clevo WMI driver holding all subsystem devices e.g LED device.
+#[pin_data]
+struct WmiDriver {}
+
+kernel::wmi_device_table!(WMI_TABLE, [wmi::DeviceId::new(CLEVO_WMI_METHOD_GUID)]);
+
+impl wmi::Driver for WmiDriver {
+    type Data<'bound> = WmiDriver;
+    const ID_TABLE: wmi::IdTable = &WMI_TABLE;
+    fn probe<'bound>(
+        _dev: &'bound wmi::Device<device::Core<'_>>,
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+        try_pin_init!(WmiDriver {})
+    }
+}

-- 
2.56.1


