Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724890;
	b=SeKzFXckOrpEfx1U2Ql4DgdWShxrkEzqxBs+JZ66VmPdpB4jYmITNKGRmIeVv1Oel1wa
	 0yw4gK45OIjKTV1/D7HLA22JWvYFSPW9AFPuwxcyG1dm1mAqYZWA0sEH1OvxA0xMZ7mKJ
	 EYcdW3XlE2bJZWBx0ksaDLsBKy4etbxacNEnpUwIhX9VZ7MfxZglMtYxGdc3OPqkeFV7S
	 4K48EgDCIjioQHVVfBRw4XgYs+JJUVOIe8ENMF02D8J/xTMUf1K1+OYMw0Ils/p18X2Ma
	 Zqf3eDeqshkHP6An2RNQrRrNTUyOVChaSCUCK0C5FrOHAKDJCytFwFoN7CD87Dlo37g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7oocSeBNleaBuwsPMzvUYbn3wH6mz5oDXL+TIHY2cAs=;
	b=xkzeAlHh/YnFV/9ntB1PgMjf0NzYmV25R1Vg7bxvYkQQzwSpPkwWUaRDlipQ4lEJaD2M
	 jh5kNRzsQ+xIj9oGzkvV5sV60nQjJA5wdFS2Z8wjzBzihJV4yUjDjRswMmpiuUGJX9kzv
	 /n4N7qnLgxj4LQw+w0yer6Ul/fAhrfVGjlVxTTrp7w7KOpQM1wxd4UL2LLp3yXoHWSsKz
	 JNH/QKiK1w5VJzlks42PxkRuqbtVNilaTO65Vkf8WD0QZIFj06l0I08pCM9yuEog9LQZ/
	 TOy9eP5jw1W93GdenTCI1G5PQflkgE6JTwH77ptKWYDWyg5w3byINb3u61AidSjNjNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn7xu6bs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA68D606A698;
	Tue,  8 Dec 2026 10:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn7xu6bs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796724890;
	b=HcWPRynIhxSM8tWu/AH+mB0z9deMZ0ftvXaGWyys6vWmylItNMqU4W2r83vEMvUxF7nO
	 8FPkVsNKaJSQvcT7UXKWUuXX4HBCpP/dULOj3iHsL8dzPO5zXmWMqHR8Rs73OWZv4EKD5
	 SytdDE95o6vUlHuE8rajUu6puHSTXY5xWvWlZBA1aCD73nV9JwQIqUWNoS62/APQO83bR
	 4OI5oGcc7LLvL/LKw+Z7PUTDL2wMyuM6U7IFX7XXD9WTElzyC/E1/0xXCd8JTqV2e5dC6
	 EBQZtoKRLpjrU3Cfv6Xk2kQ3EI6pTcimwTr1VIK/Ic59BPBaMn+1IYjYQpVvwXgD7pA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796724890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7oocSeBNleaBuwsPMzvUYbn3wH6mz5oDXL+TIHY2cAs=;
	b=cp5F2YWVbUhL0x4g5ds5xKsv3Dvq/fGMvEsIQcHVs5qQRdgvsxyHtNRxB3icmoysEX+o
	 URhJx3i3W3VZbrM5pNxPYVdEM2F/zc2yxZXmQafPLXSuXBJkOmk5JONzATS/KSdODqmMI
	 6S5ptE4VuUcTOUTwBx0buWpM9F6moRyr9yw262QUyBlqOr9jZuAHxiB/+yxZqEtOFatuz
	 7n42O3le/vjpJUQcSoQsskLkbItm+J9+70EsaLt2fVDUs4O+hlPug66dAHZx70SNgHQCE
	 4nswiqbQTStYWLLIeaQicq7I3kScpbQjfNeivGDQYc0bsQZ9/n6/5fxCq2CKVFiVscA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 106BF1F00A06;
	Tue,  8 Dec 2026 10:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724890;
	bh=7oocSeBNleaBuwsPMzvUYbn3wH6mz5oDXL+TIHY2cAs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cn7xu6bs0zFFvtij7RlXtc477lhfiyOqYdL628+nCoDz8rq9j73WGAB5absVQXKRG
	 +mX93n6q9ALtxUo4JSgwzRuiZXNkzGoqy1k5+6TtnKliWOk5MABRwoPJvocTmvBJyW
	 hSZkRIOBErj0dZpJE7VMBeDqcBum94Dy4RExcKntqOucE/9DpdqSlZxhhyMi8nexJQ
	 jBFYoWvGRnmYRRMU7TYuLkIF8Vt9wFipyVnpAnRxZmNdfVO4wF6tvKYgQ4rsx72hbc
	 ml1pmZyaxC23tkhdomv2ZUMbhxmrgPACCgjhzesa2Rc0tRalmzD77j5sWMtCdEyJkh
	 1w3gLsTpV+NGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 920775128C;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 18:13:41 +0800
Subject: [PATCH v3 3/5] rust: wmi: add DeviceId and wmi_device_table! macro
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
Message-Id: <20261208-rust-wmi-v3-3-d9a4439612ed@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724886; l=2936;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=SYB4hiP+A1+j57uDNjZ+GSYE6ASQGk8iwhcAGeHGu1o=;
 b=mxBocC5PKPnGAS29vEg0/ex97YJnXQDAJaX8eLJYE86bBu4MYJsy3C8Gd0fHhgfGZvDHcpEvA
 +QmJGMaOOBZDpb0cutCRrwaXpuWByER7SHz7o9ApL/9sCm1Af9B5Vlx
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds `wmi::DeviceId` wrapping `struct wmi_device_id` and `wmi::IdTable`.
Also adds a `wmi_device_table!` macro.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 rust/kernel/wmi.rs | 60 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/rust/kernel/wmi.rs b/rust/kernel/wmi.rs
index f821bf35220e..f7fbde29177b 100644
--- a/rust/kernel/wmi.rs
+++ b/rust/kernel/wmi.rs
@@ -7,6 +7,8 @@
 use crate::{
     bindings,
     device,
+    device_id::RawDeviceId,
+    prelude::*,
     sync::aref::AlwaysRefCounted,
     types::Opaque, //
 };
@@ -15,6 +17,64 @@
     ptr::NonNull, //
 };
 
+/// IdTable type for WMI drivers.
+pub type IdTable = &'static dyn crate::device_id::IdTable<DeviceId, ()>;
+
+/// A WMI device ID wrapping [`struct wmi_device_id`].
+///
+/// [`struct wmi_device_id`]: srctree/include/linux/device-id/wmi.h
+///
+/// # Invariants
+/// `self.0.guid_string` is a valid, null-terminated string of length [`bindings::UUID_STRING_LEN`].
+#[repr(transparent)]
+#[derive(Clone, Copy)]
+pub struct DeviceId(bindings::wmi_device_id);
+// SAFETY: `DeviceId` is a `#[repr(transparent)]` wrapper of `wmi_device_id`.
+// `wmi_device_id` does not have any invariants, so it's safe to transmute to it.
+unsafe impl RawDeviceId for DeviceId {
+    type RawType = bindings::wmi_device_id;
+}
+impl DeviceId {
+    const WMI_UUID_LEN: usize = crate::num::casts::u32_as_usize(bindings::UUID_STRING_LEN);
+    /// Creates a new [`DeviceId`].
+    ///
+    /// Fails at compile time if `guid.len()` is not [`bindings::UUID_STRING_LEN`].
+    #[inline(always)]
+    pub const fn new(guid: &'static CStr) -> Self {
+        let src = guid.to_bytes_with_nul();
+        // NOTE: Function is marked `#[inline(always)]` to help compiler optimise the error path.
+        build_assert!(
+            src.len() == Self::WMI_UUID_LEN + 1,
+            "WMI DeviceId length incorrect"
+        );
+        let mut id: bindings::wmi_device_id = pin_init::zeroed();
+        // TODO: Upgrade to core::slice::copy_from_slice(src) once rustc>=1.87
+        let mut i = 0;
+        while i < src.len() {
+            id.guid_string[i] = src[i];
+            i += 1;
+        }
+        // INVARIANT:
+        // - All bytes were copied from a Rust `&'static CStr`.
+        // - The build assert above guarantees `id` to meet the length invariant.
+        Self(id)
+    }
+}
+
+/// Create a WMI [`IdTable`] with an "alias" for modpost.
+#[macro_export]
+macro_rules! wmi_device_table {
+    ($table_name:ident, [$($id:expr),* $(,)?]) => {
+        $crate::module_device_table!(
+            "wmi",
+            $crate::wmi::DeviceId,
+            $table_name,
+            @none,
+            [$($id),*]
+        );
+    };
+}
+
 /// A WMI bus device ([`struct wmi_device`]).
 ///
 /// # Invariants

-- 
2.56.1


