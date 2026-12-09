Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810417;
	b=rj9mb8FRQ8NuvgozMrog/6g+QI7FxLyUoosITPRy/BfbnzeVULyr6T8LAbdTP7CGbieH
	 QNJgsosRPCs3SWm1vcmq/stJ51c7IlmUXkR83qIH5VXMTac8p9rATYuNJq/Wgeuxg60fb
	 VKlSy60z5MvddljsW1GboYI4Cb9AR6nmSIEqpQmI2OUB0W8B/9WhGdsWmbHKN3z79sVAV
	 6STx/4vBk7Io+ZU6k0k78kMhMyxac5BJCwHI+uFQDHrC87CxfnLEKCfKfQJw0FnF9VHm4
	 jadRVAif+uIfhV292iDqQjV7ZhL2ytwpTr5D3Q8Sr1hBDNIE55XUxXbXsAFZg2eJX1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xm4uHb4aUAZN3K6PFZCGcnrmyyu6qRal8dDBzDmDW0o=;
	b=kaqB5CT2GtwXzHXr5LSYqLewgppJ/HInAnwEakogQThL8y1a7A7aJJrrUeyRObcmpXiL
	 VhSVZgCZ2NICzKL1zOBKZubslcBAK72Fr91l3MTkbwtmmSdy0aMMqglGyG+FOZNpYagrP
	 N0NwIxQpwbF3iGNqU+PI3AuqGOibgvD32KfoEW1olTcGoNBoHvgjwhK5PdiaVe/B4sHXb
	 xWqXnDi+hQD7xUzo27lkupf/3HjjNU/+Rve1Xe0qet1F0CMJh6LkAG4YpskFnFlgTTjjc
	 NqgylmR4xtj4OFptZU2QWd+o3ozz2zqASAcOLhiALqh9pa6NlkvzHlABb70xhsTQvUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F37vlRbM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED57E606A692;
	Wed,  9 Dec 2026 10:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F37vlRbM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796810416;
	b=Xyj4yHSkXsyghIbz0lHKojCmCNTXvqYzcWO19in+r8Q/9rNfZv00OcsB4E9NQrMbJm0M
	 IsGu0Tq73DomFjGQzaBOAY/Lelvg+967VeFor3qxf5+dwEFw35PcwlNB/3s8N631GuyHY
	 O8s3fcx09JjcCK4YDOiOIccDOZ4OYqAsmCKXwlPt3WCwNXtyFp9MieeeSU++6HXTl9gsM
	 qXpxki+mUDWS/8TD6nxmJfsBAO3+MZdZEuAywIeP4yfwY2UwJhhDq9Ejht0jpoKN/XBoA
	 8718V7M9fKVRb/no7S7unNXEUdUM8TflGm2pAajfzWx5xwnFflgce6hnQjEfiCeY9Ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810416;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xm4uHb4aUAZN3K6PFZCGcnrmyyu6qRal8dDBzDmDW0o=;
	b=tYsnWYAhkh+OhhmyY/8Gp/YcqD5v4ks500I14UHXzgQEdJbaDB+zUc27MhzZ5yhxP/+u
	 RnWiGkSkbppOCIldXwNczpoBueNWZuYOKSW8RZNqw5orVSpvUqlEUfyjQFpt1WXpL48Hi
	 co/jnydwnDhcMOpFa9miDK/mUE2n3o/AwWaaeA1NtPW1AlH+P68ZXWLwoD6dzV9TrjO8y
	 /DJwvKcFoJSQ4yeq5lOgQrejrMVXQ6CW+9yLQbvjE496SJeRDxf8pJ/W6jpV/+K2whrY5
	 51HjoMBICt5VtHHuMD/03ovpqwWgeDk/9P9Q22OQNg8H3m4oapn7kXFymchD5A/rwUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD0BC1F00A1E;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810416;
	bh=xm4uHb4aUAZN3K6PFZCGcnrmyyu6qRal8dDBzDmDW0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F37vlRbMIHe9PWts3wrUtvgGN0oM/wxe92e/xjFDchf3lDK75ZT2BW+PM52w+Yc2Q
	 PT+fbNlCDWSSKy00Z4twsfKryKG4oBFBNpEWfbNX94V+ItTLEcRSQp4BKukLu+2cRK
	 YWEfDdS4quCSVlP/zJd9XGAhI8NYSRtb24P+0ieflaP18JO4udLYiZPdak+2s9bVCl
	 Ds59Q8YEs8LSWi8a++0nu+Gp86ef0HLDuQOHPAQLxzw8b5TFESDJS4M22rB2q64nDv
	 7Yp5MOD11FhfZ41oQ3yKaA/XUSO9sQRsrLGIe/N5JQC+zb2p3ibAT/Yd0VLf8dP4Hm
	 0EOAWVGGc9NzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FAD051817;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 17:58:20 +0800
Subject: [PATCH v2 2/4] platform/x86: clevo-laptop: add EC WMI query
 interface and BIOS feature check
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
Message-Id: <20261209-clevo-laptop-v2-2-dfb810482782@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796810413; l=4534;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=TAOYeC1QCIzSS4wSGMxzRb+cyFPdgFasjbsIyJaEgfU=;
 b=5SCmhAKbDaRbnrm4FQdW/oVovSkcZ34S0/hIes5TYqhPzq/lXU3+v2wJdeBWH08cwAxmFcrFr
 Yzi3Bi9fUCuA0vzoDWj8FqeBLIv4oeAj1VqZz4FBpgqwyuRAw3a/VaZ
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds EcQuery trait and EcInterface - mechanism for invoking methods on
the Clevo EC and receiving a typed response. As a proof of concept, adds
GetBiosFeatures1 query, to verify the EC responds during probe.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 drivers/platform/x86/clevo-laptop.rs | 104 ++++++++++++++++++++++++++++++++++-
 1 file changed, 102 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/clevo-laptop.rs b/drivers/platform/x86/clevo-laptop.rs
index 57098f42782a..6a1919646817 100644
--- a/drivers/platform/x86/clevo-laptop.rs
+++ b/drivers/platform/x86/clevo-laptop.rs
@@ -24,6 +24,8 @@
 /// DMI board name allowlist, restricted to tested boards since the WMI GUID is not
 /// unique.
 const SUPPORTED_BOARDS: &[&CStr] = &[c"NLx0AU"];
+const CLEVO_EC_CMD_GET_BIOS_FEATURES_1: u8 = 0x52;
+const CLEVO_EC_WMI_INSTANCE: u8 = 0;
 
 module! {
     type: ClevoLaptopModule,
@@ -33,6 +35,21 @@
     license: "GPL",
 }
 
+/// Represents a query that can run on the Clevo Embedded Controller (EC).
+///
+/// # Endianness note
+/// Clevo EC sends and receives little endian data.
+/// As this is a `platform/x86` driver, no conversion is required.
+trait EcQuery {
+    type Output;
+    /// EC method code.
+    fn cmd(&self) -> u8;
+    /// EC method args.
+    fn args(&self) -> EcMethodArgs;
+    /// Each command must know how to deserialize itself from the raw EC output.
+    fn deserialize_output(output: &[u8]) -> Result<Self::Output>;
+}
+
 /// RAII guard for Clevo Laptop Module holding all subsystem drivers e.g WMI.
 #[pin_data]
 struct ClevoLaptopModule {
@@ -65,8 +82,91 @@ impl wmi::Driver for WmiDriver {
     type Data<'bound> = WmiDriver;
     const ID_TABLE: wmi::IdTable = &WMI_TABLE;
     fn probe<'bound>(
-        _dev: &'bound wmi::Device<device::Core<'_>>,
+        dev: &'bound wmi::Device<device::Core<'_>>,
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
-        try_pin_init!(WmiDriver {})
+        pin_init::pin_init_scope(move || {
+            let backend = EcInterface::Wmi(dev);
+
+            backend.query(GetBiosFeatures1).map_err(|_| ENODEV)?;
+
+            Ok(try_pin_init!(WmiDriver {}))
+        })
+    }
+}
+
+/// Interface to Clevo Embedded Controller.
+enum EcInterface<'a> {
+    Wmi(&'a wmi::Device<device::Bound>),
+}
+impl<'a> EcInterface<'a> {
+    /// Send a query to the EC, receiving a response.
+    fn query<Q>(&self, query: Q) -> Result<Q::Output>
+    where
+        Q: EcQuery + core::fmt::Debug,
+        Q::Output: core::fmt::Debug,
+    {
+        let cmd = query.cmd();
+        let arg = query.args();
+
+        match self {
+            Self::Wmi(wdev) => {
+                dev_dbg!(
+                    wdev.as_ref(),
+                    "ec cmd {query:?} method_id 0x{cmd:02x} arg {arg:x?}\n"
+                );
+                let buf = wdev.invoke_method(
+                    CLEVO_EC_WMI_INSTANCE,
+                    cmd.into(),
+                    arg.as_bytes(),
+                    core::mem::size_of::<Q::Output>(),
+                )?;
+
+                let res = Q::deserialize_output(&buf)?;
+                dev_dbg!(wdev.as_ref(), "ec cmd {query:?} -> {res:?}\n");
+                Ok(res)
+            }
+        }
     }
 }
+
+/// Args for a command sent to the EC.
+#[derive(Debug)]
+enum EcMethodArgs {
+    Scalar(u32),
+}
+impl EcMethodArgs {
+    /// Convert to the type expected by the EC.
+    fn as_bytes(&self) -> &[u8] {
+        match self {
+            // Clevo EC expects little-endian integers; x86 is always little-endian.
+            Self::Scalar(val) => val.as_bytes(),
+        }
+    }
+}
+
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+struct GetBiosFeatures1;
+
+impl EcQuery for GetBiosFeatures1 {
+    type Output = BiosFeatures1;
+    fn cmd(&self) -> u8 {
+        CLEVO_EC_CMD_GET_BIOS_FEATURES_1
+    }
+    fn args(&self) -> EcMethodArgs {
+        EcMethodArgs::Scalar(0)
+    }
+    fn deserialize_output(output: &[u8]) -> Result<Self::Output> {
+        let (feat, _) = BiosFeatures1::read_from_prefix(output).map_err(|_| ENODATA)?;
+        if feat == BiosFeatures1::INVALID {
+            return Err(ENODEV);
+        }
+        Ok(feat)
+    }
+}
+
+#[derive(Debug, Clone, Copy, PartialEq, Eq, FromBytes)]
+struct BiosFeatures1(u32);
+
+impl BiosFeatures1 {
+    const INVALID: Self = Self(0xFFFF_FFFF);
+}

-- 
2.56.1


