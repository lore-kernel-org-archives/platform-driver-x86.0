Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724890;
	b=ieb4Yi6uUeTJgHcrz2e6hU4dfHUye3bHp4ipnyZjYzlFwecOLjpG2w8WWrPpcBWAoygM
	 yQjj7+jpblDZ0pQ/zU3zGZmHpAoGUyH3nBPTRNWZkmOuP9Rj4/odyOpSCCOZI+IC0J5dt
	 Edj09WABmQyjJygj5tAy2RNq/O8+SRlvIKB1BnNo01JqI5qeRlqQODo4tBDfjwW6bQMwe
	 0SrWAha0DJn+53sC4akdHgo4WHr5ZcGybwJ3gnJefbgcvA9fBycWGk3t0gHvCEKvOURTy
	 LweTtX4B0hF5uFjnr/TA+QUGHH3/Fd15RLI32Hn1euDFo5SzJtYxQCvmQOqlvnFlP5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=If60zzbvswQPpNPIm6iGj06FyFP1y7EKvlHi1+I2rBA=;
	b=kxLp+k4XnxjzERu7YfUuFoISS6o9RehKv9oxfqpRSza1atDQsoJc0WyIT0LZUv4AAY6u
	 bbS4fcTPJX4T5ftlFPF6oTwdzpoINfsSU6vIZKJksYnUmfO6uvzLnzd20eJ8Yq05sct8z
	 wt+m0deDPH6ZM/NrP83TEx5uJQdFuShc3fnWOXIL8Xlq6jaRaSwexcG9ZekaqEPJzoYjI
	 uNmxLYW+lyZ/o0UQIuXpFiLdKvGNZaCUbJJQJiJB++ac25Fcv2gbZV/t0237S0pUau7Rp
	 fv3OAIzV8A0ek71lhdWftsfegVq21lxwnABAnmx98hwBUCM0tbEq6rNhKE5UncLl5KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsuzrbOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B377606A689;
	Tue,  8 Dec 2026 10:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsuzrbOy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796724890;
	b=af+j3s0zAmNtoNhiMsJRAEi+tmhUo1oGLpyeaIDCD/tiY0aPEmGjVvD1h+ZVDaZUVkp/
	 cAou3FMdTJF4zAAQaWgOe0jkC0cWnta9C0swvC+2IXcurdpciIMUgGdiBimUdcVnuMTAk
	 vgPtu8AWAhH2PF1X71w4hWq7GV+is6a1De8d29aIr3h2MqzL8t9XuLBlfIm/vwIbHkI/U
	 LClToPhash42Go2cCULw9zAU3AqmupWfb/vJCc3DwMN937x3+1OmwKOZ1XtRjHJC/mzsX
	 i0WKW3MaQIR6SCQezEmf63fueIWqFYoaJaj1gb9rzzvC2Db7jMq595a+3nVUiKbKWqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796724890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=If60zzbvswQPpNPIm6iGj06FyFP1y7EKvlHi1+I2rBA=;
	b=VRiKFYNqM0K+qH2+8T670q1WPs+CFxVvRtrRdIm3pMtveuKr/1tt2gBmFsZWWbDcY9TN
	 klRQ4U/3R3L0uvummAc18K3SMwMCv3dKwpFZ9U1zSlR5d1rMT5c0Rjq4LwOkcjjHlIN2E
	 nDGXh/17gxow+VXjBIaMmAfb5AtMYZJRkBtFTJeLCLsCkewgoshGmoAFCWm0TX7OQlNEH
	 G1mfAN/in9IKTetqXOXLfi1AuHAg4xeVRx6wH0FGT5wheNOyodTGwgaymoDBh0dQc4AAi
	 aqu6dWCMVIySvwDpH6Oy4VaFVNn2JvAnXpdKjfl2WmSLXv0gAj5VFKvVJRspoJ5F1vA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D8CD1F00A07;
	Tue,  8 Dec 2026 10:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724890;
	bh=If60zzbvswQPpNPIm6iGj06FyFP1y7EKvlHi1+I2rBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gsuzrbOyuhqkYMANpBmzdVrsj8o6CRaAggeKSj2uFjngK/9QUML6DpsTXE9v09gGI
	 ZSJifl18sBKbPX8HYNe+kyZu6Vzn3OD8pn3WHJlQ7U8FG+nVVfH0EjCurrsOqQFz5u
	 Dj86AtPwaEhOEuiQvpzqbPYf6o3JnRNJttFkeo+vTcxvgW4nCInC3VjN34zkkGuQVZ
	 zfiI1kcBGiVcqOulrxRAqDFFZCUgpfo/1eQ9OwnQBrwGhENyOdf5SjLxWqcPljr2h4
	 jmZJV+AOUokaCLMGOeh82wulZbCLcn1L60Y909kypr/k73TbUgKqlPhg/t7G1jy+A4
	 H6e+NjWypTRtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDE6551290;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 18:13:42 +0800
Subject: [PATCH v3 4/5] rust: wmi: add Driver trait, Adapter and implement
 RegistrationOps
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
Message-Id: <20261208-rust-wmi-v3-4-d9a4439612ed@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724886; l=7314;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=F8gIIoPUTKBh3OIL1M8oqm92uv2WUIOWwr1cunBUduI=;
 b=8TZKoJF1IhcqLJcuu7X9IJ+YPpXLNQyDjmZocAgZowXeFZ5DQ0yrzwtJZR0I9uWBkkiLszIRY
 ofz8I2s7AotBH/QA0qB/5VAJaXWkm2liyn5BAEaeypSF5FSs9wDUgsR
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds `wmi::Driver` and adaptor implementing `driver::DriverLayout` and
`driver::RegistrationOps`. Also adds `wmi::Registration<T>` type alias
for convenience.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 rust/kernel/wmi.rs | 140 ++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 138 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/wmi.rs b/rust/kernel/wmi.rs
index f7fbde29177b..a1f049046ad7 100644
--- a/rust/kernel/wmi.rs
+++ b/rust/kernel/wmi.rs
@@ -8,15 +8,151 @@
     bindings,
     device,
     device_id::RawDeviceId,
+    driver,
+    error,
     prelude::*,
     sync::aref::AlwaysRefCounted,
-    types::Opaque, //
+    types::Opaque,
+    ThisModule, //
 };
 use core::{
     marker::PhantomData,
     ptr::NonNull, //
 };
 
+/// Type alias for [`driver::Registration<Adapter<T>>`], the registration of
+/// a WMI driver wrapping a [`struct wmi_driver`].
+///
+/// When this struct is dropped the driver will be unregistered.
+///
+/// [`struct wmi_driver`]: srctree/include/linux/wmi.h
+pub type Registration<T> = driver::Registration<Adapter<T>>;
+
+/// WMI driver trait.
+///
+/// Drivers must implement this trait in order to register a WMI driver.
+///
+/// # Usage notes
+///
+/// - Currently, probe type is not able to be set, it is always
+///   `PROBE_PREFER_ASYNCHRONOUS`.
+/// - WMI drivers are required to be able to be instantiated multiple
+///   times if there are multiple matching devices, so the driver must
+///   be prepared for this scenario.
+///
+/// # Examples
+///
+/// ```
+/// # use kernel::{device::Core, prelude::*, wmi};
+/// struct MyDriver;
+///
+/// kernel::wmi_device_table!(
+///     MY_DRIVER_WMI_TABLE,
+///     [wmi::DeviceId::new(c"00000000-0000-0000-0000-000000000000")]
+/// );
+///
+/// impl wmi::Driver for MyDriver {
+///     type Data<'bound> = Self;
+///     const ID_TABLE: wmi::IdTable = &MY_DRIVER_WMI_TABLE;
+///
+///     fn probe<'bound>(
+///         _dev: &'bound wmi::Device<Core<'_>>,
+///     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+///         Err(ENODEV)
+///     }
+/// }
+/// ```
+pub trait Driver {
+    /// The type of the driver's bus device private data.
+    type Data<'bound>: Send + 'bound;
+    /// The table of WMI device IDs supported by the driver.
+    const ID_TABLE: IdTable;
+    /// The `probe` callback is called when the WMI driver is bound to a matching WMI device.
+    /// Allocating driver-specific data structures and initializing interfaces to other kernel
+    /// subsystems should normally be done in this function.
+    fn probe<'bound>(
+        dev: &'bound Device<device::Core<'_>>,
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound;
+}
+
+/// Adapter to allow [`Driver`] to be used with [`driver::Registration`].
+pub struct Adapter<T: Driver>(T);
+
+// SAFETY:
+// - `wmi_driver` is a C struct.
+// - Since `T` is a driver, `T::Data` is by definition the type of its
+//   device private data.
+// - `wmi_driver` embeds a `device_driver` at offset `DEVICE_DRIVER_OFFSET`
+//   as per `core::mem::offset_of!()`.
+unsafe impl<T: Driver> driver::DriverLayout for Adapter<T> {
+    type DriverType = bindings::wmi_driver;
+    type DriverData<'bound> = T::Data<'bound>;
+    const DEVICE_DRIVER_OFFSET: usize = core::mem::offset_of!(Self::DriverType, driver);
+}
+
+// SAFETY: It's always valid to unregister a registered `wmi_driver`.
+unsafe impl<T: Driver> driver::RegistrationOps for Adapter<T> {
+    unsafe fn register(
+        reg: &Opaque<Self::DriverType>,
+        name: &'static CStr,
+        module: &'static ThisModule,
+    ) -> Result {
+        // SAFETY:
+        // - It's safe to set the fields of `wmi_driver` on initialization.
+        // - All set fields meet the invariants of `wmi_driver`.
+        unsafe {
+            // SAFETY: `name` is valid for the static lifetime.
+            (*reg.get()).driver.name = name.as_char_ptr();
+            // SAFETY: This callback will only be called with a pointer to a `wmi_device`
+            // valid for the lifetime of the callback.
+            (*reg.get()).probe = Some(Self::probe_callback);
+            // SAFETY: `T::ID_TABLE` is valid for the static lifetime.
+            (*reg.get()).id_table = T::ID_TABLE.as_ptr();
+            // All new WMI drivers must set `no_singleton = true`, so this is set here
+            // to prevent misuse (see `Documentation/wmi/driver-development-guide.rst`).
+            // This allows WMI drivers to be instantiated multiple times.
+            (*reg.get()).no_singleton = true;
+            // Per the comment on the Driver trait, probe type will always be set to
+            // `PROBE_PREFER_ASYNCHRONOUS`. This is the recommended probe type
+            // by the subsystem (see `Documentation/wmi/driver-development-guide.rst`).
+            (*reg.get()).driver.probe_type = bindings::probe_type_PROBE_PREFER_ASYNCHRONOUS;
+        }
+
+        // SAFETY: `reg` is a valid `wmi_driver`.
+        error::to_result(unsafe { bindings::__wmi_driver_register(reg.get(), module.as_ptr()) })
+    }
+    unsafe fn unregister(wdrv: &Opaque<Self::DriverType>) {
+        // SAFETY: `wdrv` is a valid `wmi_driver` previously registered with `register()`.
+        unsafe { bindings::wmi_driver_unregister(wdrv.get()) };
+    }
+}
+
+impl<T: Driver> Adapter<T> {
+    /// C wrapper for [`Driver::probe`] function to use it as a C function pointer.
+    ///
+    /// # Safety
+    /// - The caller must ensure that `wdev` is a pointer to a `wmi_device` valid for
+    ///   the lifetime of the callback.
+    unsafe extern "C" fn probe_callback(
+        wdev: *mut bindings::wmi_device,
+        _context: *const c_void,
+    ) -> c_int {
+        // SAFETY:
+        // - As per the safety requirement for the function, `wdev` is a pointer to a
+        //   `struct wmi_device` valid for the lifetime of the callback.
+        //   This is the definition of the Core and CoreInternal marker lifetime.
+        // - `Device` is `#[repr(transparent)]` over `struct wmi_device`.
+        let wdev = unsafe { &*wdev.cast::<Device<device::CoreInternal<'_>>>() };
+        let data = T::probe(wdev);
+        // As per the C driver subsystem documentation, the return type of a driver
+        // probe callback is 0 on success or a kernel error code on failure.
+        error::from_result(|| {
+            wdev.as_ref().set_drvdata(data)?;
+            Ok(0)
+        })
+    }
+}
+
 /// IdTable type for WMI drivers.
 pub type IdTable = &'static dyn crate::device_id::IdTable<DeviceId, ()>;
 
@@ -140,7 +276,7 @@ impl<Ctx: device::DeviceContext> AsRef<device::Device<Ctx>> for Device<Ctx> {
     fn as_ref(&self) -> &device::Device<Ctx> {
         // SAFETY:
         // - By the type invariant on `Device<Ctx>`, `self.as_raw()` is a valid pointer to
-        //   a `wmi_device which embeds a `device`.
+        //   a `wmi_device` which embeds a `device`.
         // - If you have a reference to a `Device<Ctx>`, then the reference count must be
         //   non-zero.
         // - If you have a reference to a `Device<Ctx>`, it is either:

-- 
2.56.1


