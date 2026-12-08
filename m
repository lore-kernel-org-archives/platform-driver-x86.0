Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724890;
	b=Kv6eE52NoSo9yCQi1n63Py9qwDQK1BS1ShGCz87GVRsvEH08wnDEidiDiY1dRXaOSKS8
	 LirBHeXyh8/Veo9Xr30YogyiJLvN+Od14tr3DC+fRx8GtK3S02xb3xe4exc31lm0WkG4R
	 NAyve3AW/ACeVZrcPlrvy+s2r+xCHjL0+bZXQHfCuh3sPZOUN/25FD5C+WYJAUxSg7Wt4
	 qfrmrZWy/O+BlR9U4wCyrUAslOdj7dnJBE+Tau3t4aZ0WLJ6C7RNNSzUbZE5r5GPXiTK0
	 wBgsjJLwxhlV7SrtuWAah4zmjilr4RLrpca2ka8oMyETvgbcQv3KWYK4ZaU9/qq/j7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jzHJPP5qmF0wkJ/x1Pe/0XQuVK//lcjViKNoIJfjrRU=;
	b=UhoHIp0iAGK8qsqGjd5ojpXgAOA7CcgwWCliUwHBybwqfKyB8xyQV7QQqkisZNv+ajaA
	 oWBhA9Km9lmrZKNlmW29NXRCNiCocCteYBVj9LUkUvLh6aJbntY50c49+noDoyx1/5tpq
	 079KXnsEB3/5w94iQvsGlml077+VCFwQvkj+CIk/to2hP0uxSAfzl2umpqZP7DGGY05XN
	 USu+wNEV7Lt0xswcsm2iHHdYaWav3bEZhRk1OJwct8Fi5cpJzqRf7cJ/o1taPsPClDvtQ
	 IOGXutKECPSgMnAn0P0cdSzAncNjS709wd2mV3TIEmQZz9Y9cePbJIJ0fkvsHT8utDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI6kqDDC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BFF606A697;
	Tue,  8 Dec 2026 10:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI6kqDDC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796724890;
	b=zuS1kUZcX2Ob1G0wfqLS2DEe+Z3Zzt087M9gSAzD/sPcp1wgK7YjwAt5V90Zy6WjQOVA
	 Mk+HXzk20DO8TMiN0ZQ5+uBHxDIUjAyIP3EDTOLsTcD/kfbsSys2D/I3g2sLExqDiGlUz
	 VhQxFTjCn1obvysEUbhjrDnd3v2yuQE6mZoiePxnPWDLQ5pDQEchp/drx0yJx3+tA9FBe
	 uePvVPF0smgIfTZa/aQcDWLMbZfpQFImPrurwvEwhUm2h7WvX2DsX743Y1VSDqIRwNWkY
	 DT0j///3eAdEGD8zQZXbWbepfPHKCTPROt1bwhfvg4y4zMyslSUShe41+0EKw9vlB0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796724890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jzHJPP5qmF0wkJ/x1Pe/0XQuVK//lcjViKNoIJfjrRU=;
	b=dNvYZp9g6xJ1NGezOhagpxiGUjIh/YiaS8Zcvz/Q5Io5hbD08WBP+seeNhEAqqeRRdeE
	 cnc3/dPnubdECEU402WGahm7MIzFgghgPNRaXsJ6aQ5BsDwJHm7yI1kxn3UVWKab3PmPo
	 +ADSf+VHaKZqA6rGjOqxDMQwiGQyz8OzQccg7mqyZh94uafceY0JSqmdV3OAhpT9zhzWo
	 LIcqq3JMvteqM9JeBXQ2HJXhxHp8otz0S/RPVxTjxjmo5X6trIjDUBk0G0EvhRMobFOM1
	 k+G+yBGxe/PvgOXqfBZT7VhFRdQ2oU+liJ7IndLRCOkqH9U9tutanT9/RVHkihpcdmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BE3C1F0092B;
	Tue,  8 Dec 2026 10:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724890;
	bh=jzHJPP5qmF0wkJ/x1Pe/0XQuVK//lcjViKNoIJfjrRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DI6kqDDCzZ9VPkp8FGIEWL2O4//QbK/ZrlrItngcSGOGWSRuXSgMyjaxADTHAttrH
	 c9BPoRCRKr/vdhrcZH1C9K4R4y18jTI0AnvHPCXfowHhb+Apv3pJRC+Dw8ZQ7Wl43f
	 mKSbtIRdXp121xxp81mzz7ywkwmcUK6N+quKWeRnkFxgHCVlV4x1Aey4lyvZOxREwA
	 BAUU+dn4bAc0sdhl8QwcOmMbGFJoDSiNISSGGXwn57uOQubaJA6LEOplcDpQNMJtmx
	 5GKizYkPIhmVDVXbuuBiYPUJYg5Ku1dAxGfRhLt45UiR7cEvc4X3QGTXyUASRkgqK5
	 xIO/6i6sLRRDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA50A51294;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 18:13:43 +0800
Subject: [PATCH v3 5/5] rust: wmi: add Buffer and Device::invoke_method()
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
Message-Id: <20261208-rust-wmi-v3-5-d9a4439612ed@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724886; l=5581;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=rZOy2pTArJwhZYH36ZN0DVz505P3ou9FNIYnlMTOGgQ=;
 b=+LGu6T4lv+H+Jb25jjQCqPuvfBfBHRapFwEHDiJ8SeQQ6o4ToTI/7+xqf2taN4O16v6m+yW8l
 wo5K2FSFaqDC5BqCIvUr9NO1WkpOpgn3w2e2drZmlBosEiVDzuCRvrl
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds RAII abstraction wrapping `struct wmi_buffer`, and implements
abstraction for `wmidev_invoke_method`. Additionally, implements `Sync`
for `Device<device::Bound>`.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 rust/kernel/wmi.rs | 100 ++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 99 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/wmi.rs b/rust/kernel/wmi.rs
index a1f049046ad7..e86d7d6a69ce 100644
--- a/rust/kernel/wmi.rs
+++ b/rust/kernel/wmi.rs
@@ -17,7 +17,9 @@
 };
 use core::{
     marker::PhantomData,
-    ptr::NonNull, //
+    ops::Deref,
+    ptr::NonNull,
+    slice, //
 };
 
 /// Type alias for [`driver::Registration<Adapter<T>>`], the registration of
@@ -242,6 +244,11 @@ unsafe impl Send for Device<device::Normal> {}
 // - All methods on `&device::Device<Normal>` are thread safe.
 unsafe impl Sync for Device<device::Normal> {}
 
+// SAFETY:
+// - As per `&Device<Normal>`, but `&Device<Bound>` also has the method `invoke_method()`,
+//   which wraps the internally synchronised `bindings::wmidev_invoke_method()`.
+unsafe impl Sync for Device<device::Bound> {}
+
 // SAFETY:
 // - By the type invariant, all instances of `Device` are reference-counted.
 // - Increments to the reference count keep the object alive in memory at least
@@ -271,6 +278,71 @@ fn as_raw(&self) -> *mut bindings::wmi_device {
     }
 }
 
+impl Device<device::Bound> {
+    /// Calls `wmidev_invoke_method`.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{device::Bound, prelude::*, wmi};
+    /// const METHOD_ID: u32 = 0xB105;
+    /// const METHOD_ARGS: [u8; 1] = [0];
+    /// fn method_returning_u32(wdev: &wmi::Device<Bound>) -> Result<u32> {
+    ///     let output: wmi::Buffer = wdev
+    ///         .invoke_method(0, METHOD_ID, &METHOD_ARGS, size_of::<u32>())?;
+    ///     let output_as_bytes: [u8; 4] = output
+    ///         .get(..size_of::<u32>())
+    ///         .and_then(|buf| buf.try_into().ok())
+    ///         .ok_or(ENODATA)?;
+    ///     let output_u32 = u32::from_le_bytes(output_as_bytes);
+    ///     dev_dbg!(wdev.as_ref(), "WMI output: {}\n", output_u32);
+    ///     Ok(output_u32)
+    /// }
+    /// ```
+    #[inline]
+    pub fn invoke_method(
+        &self,
+        instance: u8,
+        method_id: u32,
+        input: &[u8],
+        min_output_size: usize,
+    ) -> Result<Buffer> {
+        let mut out_buf = bindings::wmi_buffer::default();
+        let in_buf = bindings::wmi_buffer {
+            length: input.len(),
+            // NOTE1: Even if the input slice is empty, this will create a dangling pointer
+            // rather than a null pointer as Rust references are always non-null.
+            // NOTE2: The input parameter to wmidev_invoke_method is expected to be read-only,
+            // however, we cast to a mutable pointer here purely to meet the type definition of
+            // `wmi_buffer`.
+            data: input.as_ptr().cast_mut().cast::<c_void>(),
+        };
+        // SAFETY:
+        // - By type invariants, `self.as_raw()` points to a valid, live `wmi_device`.
+        // - `out_buf` and `in_buf` are pointers to valid, live `wmi_buffer`s.
+        // - `in_buf` contains a pointer to an allocation behind a Rust reference (which therefore
+        //   lives as long as this method call) with length less than or equal to the allocation
+        //   size, or contains a dangling pointer with length 0.
+        // - The allocation in `in_buf` will not be mutated - the C implementation declares the in
+        //   parameter as const.
+        let status = unsafe {
+            bindings::wmidev_invoke_method(
+                self.as_raw(),
+                instance,
+                method_id,
+                &raw const in_buf,
+                &raw mut out_buf,
+                min_output_size,
+            )
+        };
+        error::to_result(status)?;
+
+        // INVARIANT: `wmidev_invoke_method` was confirmed to succeed. On success
+        // it returns a `wmi_buffer` satisfying `Buffer`'s invariants, which we
+        // hand to the caller as the new owner.
+        Ok(Buffer(out_buf))
+    }
+}
 impl<Ctx: device::DeviceContext> AsRef<device::Device<Ctx>> for Device<Ctx> {
     #[inline]
     fn as_ref(&self) -> &device::Device<Ctx> {
@@ -287,3 +359,29 @@ fn as_ref(&self) -> &device::Device<Ctx> {
         unsafe { device::Device::from_raw(&raw mut (*self.as_raw()).dev) }
     }
 }
+
+/// An owned, 8-byte aligned output buffer.
+///
+/// # Invariants
+///
+/// - `self.0.data` is a pointer to an 8-byte aligned owned buffer of length
+///   at least `self.0.length` and freeable with `kfree()` OR `self.0.length == 0`
+///   and `self.0.data` is a non-null, aligned pointer.
+pub struct Buffer(bindings::wmi_buffer);
+impl Deref for Buffer {
+    type Target = [u8];
+    #[inline]
+    fn deref(&self) -> &[u8] {
+        // SAFETY: By the type invariant, `self.0.data` points to an 8-byte aligned owned
+        // buffer of length at least `self.0.length` OR is a non-null, aligned pointer.
+        unsafe { slice::from_raw_parts(self.0.data.cast::<u8>(), self.0.length) }
+    }
+}
+impl Drop for Buffer {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: By the type invariant, `self.0.data` is exclusively owned and
+        // freeable with `kfree()`.
+        unsafe { bindings::kfree(self.0.data) };
+    }
+}

-- 
2.56.1


