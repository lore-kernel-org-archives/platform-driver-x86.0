Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724890;
	b=O7c2K9vJgnIwGq2B64WG0mYeXpb0OHKgON+Rkx0V6W4Ca9St7VwmoM6u3IPfaryIwS2b
	 U66n5SG2B6sR1BhXNpwpDDD8rmM2RsN+Ep/F8g4XeuWFiw+xiWTXlT3YRd5X8s/iLAIHn
	 hCOwIIPF7QK4eBGBh4oUuHb97OUnui+zAlErF0yAb+qVIpuUuWoJIpkj0PopaePgIEhdw
	 xG91NuCyYSBOxrBY3FfDyftD+dDlxVGVUiBGt5EiueyQZzx6nFKrrSSyG0OIr9JqcH+81
	 DGLM2wllBN9gs4yfkiGIFExTF02RqmGcB8Dr/bAPmGfgGOFmFMvQaIJI7ANF0ts9lRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GkekRhCaTOwciF73KZsWRUGWvPzXxkGOfoxdygHxVpc=;
	b=uq/LTds1a0wi4YlSOw/E9wQgZt5bADYZozs/C0etWBTERsMpT9lLtusvyXPEDErjSOiK
	 HZF0nnoaBkQUHhVUAPTL3rPEx/Ob6v6f6H2p9lN4owz1RuK66O0RNDGVpdEmxvhJ6byCT
	 0ZNfr6Eae1sc5tem67x9ea/PR5vxW/oDhF1LhMQMC+U84JJp8vnDtnm6ULvo4PI8sr+zf
	 KUV2+crhjTHocTsuREB1gVsbxQnAiJc3uhsHKDIZSkWkOSU7URu1oyVPwYv7lqpOwJN/k
	 /r/NtHNeZ89+B3K83nxtEntDGx/LDAVX3O8GcB5fs4Lt856L4P7gbDptNZsj5w1o2XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bexgV07I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0CF606A33F;
	Tue,  8 Dec 2026 10:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bexgV07I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796724889;
	b=Zx1/qqw+gGZGr5wSBeIs6/yVSbp10fgN0o7MRAI23CV+TwsioQFpWgdB351M8GJVEwiJ
	 M2f/otiRWtagLkHwRqwgpt7ANg7fEL7yAjWO7krYwDc9bBhsOsydVSNLtbXXSe4B8Tcfx
	 KugulVlgctCcx6On8zfHbzX8x3zddouD46f3HCQMYa3TS/Ln3U5L/a8tW8WF7BszG1od2
	 nnVLkCrX2InsRjwj3lgwf95ZWUlro+0VGQ4p4KU0j0BblDyzoOVbIXq/Y1tflsp/6Ou0v
	 P0XnRnUdhrDKbmNHclSqM+RJkT1QRqnBOZIr7zVZPQFtzcmnAU+j3SRbRE0u1bxltJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796724889;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GkekRhCaTOwciF73KZsWRUGWvPzXxkGOfoxdygHxVpc=;
	b=DqVFczTRNCWRSQzaGMIz1q7WArEywkjvd7uVgAEcmgMSrjxxDOYoFlOCcWHL6aCVNFli
	 he76FwipgWI15wBJdxoVf3WmXJMU9ZmOHEyxDuXdtz5KWI/fFnz3aTpyDGy7vna6dB0c8
	 qcAmhzrn1pAMUeZd+FPnshFtzFEE1yFcKlfBJVEv6HXGpnBxi6ogEKhX5iG1FjQlI7Ic2
	 q45D5tSiVbUx6Xkzq9Ar2g4Z4ioffdnwVXTGfpuVpJPeSyXjGlWZdUKkDGi9sMx7A0BE0
	 csuvs3BDQqMzIdIBQC1XCECl7c1zqTOO9gudr3okpuO3/hu+uHNFhO2sHyzNVfgvzgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA8E81F00A04;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724889;
	bh=GkekRhCaTOwciF73KZsWRUGWvPzXxkGOfoxdygHxVpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bexgV07IjELcTjszthNPaq86NcElzATqCOV5QCIIVYgSsxGmNpHP+mvqpFIqPgVb8
	 +f1+jQ2kh0hdq2MOcqGqXweKAssheSSgQ+d+JDiCLZMrDkwg5D4x2aFad1GcQir7jY
	 elOECMNuh2nhzeK7DvnfzxHSsfNTYBwRHyVzBELCS4lFF54Ee3aNDaVR6aJwA2dnWe
	 z6rRtWOVeLL5lGZA5rXrkwwerRqLf5KKp9SbPXVJy/3FuUl96kWLNe/LG8aokJCdam
	 Qa5X08Tc8GfMW7GJ70Vkp1CzjO6v+AQYKxCSo7Vg6vXL+jV3oKiYTi+13+n3T0s+x9
	 pfM3pE1O5cCJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66FB051288;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 18:13:40 +0800
Subject: [PATCH v3 2/5] rust: wmi: add basic WMI device abstraction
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
Message-Id: <20261208-rust-wmi-v3-2-d9a4439612ed@gmail.com>
References: <20261208-rust-wmi-v3-0-d9a4439612ed@gmail.com>
In-Reply-To: <20261208-rust-wmi-v3-0-d9a4439612ed@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: platform-driver-x86@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nick Dowsett <nick42d@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724886; l=5585;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=4/+P5RB6WDkOhm0PipOengw6HVOtjQeweQKiRPkbzQI=;
 b=dk+2nm2vXpGum6Ulz1dxZmdh4sw/DVzf8m0QBFzYGeKZZ+HAUuvlVv7hruMLXJXHKLDXgA/Vy
 43/rqZxbDwJARU1q424switnZYg7RdQBkYZ28mecTfr5fQTEn+//vkg
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds the `kernel::wmi` module and implements `wmi::Device<Ctx>` wrapper
around `struct wmi_device`.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 MAINTAINERS                     |  1 +
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/lib.rs              |  2 +
 rust/kernel/wmi.rs              | 93 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 97 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..78f68885ae36 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -422,6 +422,7 @@ F:	Documentation/driver-api/wmi.rst
 F:	Documentation/wmi/
 F:	drivers/platform/wmi/
 F:	include/uapi/linux/wmi.h
+F:	rust/kernel/wmi.rs
 
 ACRN HYPERVISOR SERVICE MODULE
 M:	Fei Li <fei1.li@intel.com>
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..81652d0dfed1 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -94,6 +94,7 @@
 #include <linux/tracepoint.h>
 #include <linux/usb.h>
 #include <linux/wait.h>
+#include <linux/wmi.h>
 #include <linux/workqueue.h>
 #include <linux/xarray.h>
 #include <net/genetlink.h>
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index 1ab41129d557..b9713bd16313 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -147,6 +147,8 @@
 pub mod uaccess;
 #[cfg(CONFIG_USB = "y")]
 pub mod usb;
+#[cfg(CONFIG_ACPI_WMI = "y")]
+pub mod wmi;
 pub mod workqueue;
 pub mod xarray;
 
diff --git a/rust/kernel/wmi.rs b/rust/kernel/wmi.rs
new file mode 100644
index 000000000000..f821bf35220e
--- /dev/null
+++ b/rust/kernel/wmi.rs
@@ -0,0 +1,93 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Abstractions for WMI (Windows Management Instrumentation).
+//!
+//! C header: [`include/linux/wmi.h`](srctree/include/linux/wmi.h)
+
+use crate::{
+    bindings,
+    device,
+    sync::aref::AlwaysRefCounted,
+    types::Opaque, //
+};
+use core::{
+    marker::PhantomData,
+    ptr::NonNull, //
+};
+
+/// A WMI bus device ([`struct wmi_device`]).
+///
+/// # Invariants
+/// - `Device` wraps an in-place `Opaque<bindings::wmi_device>` allocated and always
+///   reference-counted in a thread-safe way by the C subsystem.
+/// - Instances are never constructed or moved by value in Rust, they are only accessed behind
+///   `&Device<Ctx>` or `ARef<Device<device::Normal>>`.
+///
+/// [`struct wmi_device`]: srctree/include/linux/wmi.h
+#[repr(transparent)]
+pub struct Device<Ctx: device::DeviceContext = device::Normal> {
+    ptr: Opaque<bindings::wmi_device>,
+    _marker: PhantomData<Ctx>,
+}
+
+// SAFETY: `Device<Ctx>` is a transparent wrapper of `Opaque<bindings::wmi_device>` whose
+// representation does not depend on `Ctx`.
+crate::impl_device_context_deref!(unsafe { Device });
+crate::impl_device_context_into_aref!(Device);
+
+// SAFETY: By the invariant, `Device<Normal>` is never moved by value in Rust.
+// If sent to another thread as `ARef<Device<Normal>>`, the reference-counting
+// is performed in a thread-safe way.
+unsafe impl Send for Device<device::Normal> {}
+
+// SAFETY:
+// - All that `&Device<Normal>` can do is increment its reference count (thread-safe)
+// and perform a reference conversion to `&device::Device<Normal>`.
+// - All methods on `&device::Device<Normal>` are thread safe.
+unsafe impl Sync for Device<device::Normal> {}
+
+// SAFETY:
+// - By the type invariant, all instances of `Device` are reference-counted.
+// - Increments to the reference count keep the object alive in memory at least
+//   until matching decrements (`dec_ref` via `put_device`) are performed.
+unsafe impl AlwaysRefCounted for Device<device::Normal> {
+    #[inline]
+    fn inc_ref(&self) {
+        self.as_ref().inc_ref();
+    }
+    #[inline]
+    unsafe fn dec_ref(obj: NonNull<Self>) {
+        // CAST: `Device` is a `#[repr(transparent)]` wrapper of `Opaque<bindings::wmi_device>`.
+        let wdev: *mut bindings::wmi_device = obj.cast().as_ptr();
+        // SAFETY:
+        // - The safety requirements of `dec_ref` guarantee that `obj` is a valid pointer with a
+        //   non-zero reference count.
+        // - `put_device` safely decrements the refcount and triggers release cleanup when it
+        //   reaches 0.
+        unsafe { bindings::put_device(&raw mut (*wdev).dev) };
+    }
+}
+impl<Ctx: device::DeviceContext> Device<Ctx> {
+    /// Returns the raw pointer to the underlying `bindings::wmi_device`.
+    #[inline]
+    fn as_raw(&self) -> *mut bindings::wmi_device {
+        self.ptr.get()
+    }
+}
+
+impl<Ctx: device::DeviceContext> AsRef<device::Device<Ctx>> for Device<Ctx> {
+    #[inline]
+    fn as_ref(&self) -> &device::Device<Ctx> {
+        // SAFETY:
+        // - By the type invariant on `Device<Ctx>`, `self.as_raw()` is a valid pointer to
+        //   a `wmi_device which embeds a `device`.
+        // - If you have a reference to a `Device<Ctx>`, then the reference count must be
+        //   non-zero.
+        // - If you have a reference to a `Device<Ctx>`, it is either:
+        //   - Borrowed from an `ARef<Device<Normal>>` that cannot be dropped and decrement
+        //     reference count to zero whilst the reference is held.
+        //   - Derived from a scope (such as a callback) that guarantees that reference count
+        //     will not be reduced to zero whilst that reference is held.
+        unsafe { device::Device::from_raw(&raw mut (*self.as_raw()).dev) }
+    }
+}

-- 
2.56.1


