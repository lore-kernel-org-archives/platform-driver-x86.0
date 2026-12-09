Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810418;
	b=xk4yV7v43A23T2ExBHMAzs3qwYtLBrzm+QuYv4WKQVvjUrz3WHRLC1aKhev345Vtk5bp
	 C1U1XA2TDNFN2cOll62S0nJ+sKIALmyorjmTZcOADKPoDEIkzsRM2a4vn3ZMLTEOcNJNk
	 783eanGmWp2SB31Yw4DuIsRPx4dLBva4m0hm3fgfWMwp+wKNt3+Yuy/aSOwtecI1C9yJo
	 BypvoOn3gkqLeOnx+i8P4kmQ5YoAAjC90tJn4OVcWvBhEgGhPJW3h0yxaHGMv0A7HP0SM
	 jdquz4HGWF6ceSFCQS1zYVb+l0xvtnIDFSw3pF6ONhM9X/Is3QATgUtTeTbBa/i3I8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810418;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hJrCH1es8NCyxiR3BtCOxv8xB0+rceR67o9A1NK4iO0=;
	b=yuSvxM8bQnRnKDt/JA7ENPuA4Kd99PECBF3kYSqZ+jdwdtk2YPQ3JxGldF4tqQ12YsrX
	 bEAjxc+Z3ehbQCNInQ7dCwgRZYBm1OC038bNBT2GjlvM3Z9TmnaM4A1POq9mrn7yAQpuu
	 rX9X0xFz9GXFmd1FGuwwHScGAFH+xzSWM8YBhqvUkX9bZMZH1w8qgxpyPrjsVHcl7lfyc
	 cBFB+9XvcYFnchfni9BJ3Tvn7PVW34jZrO4oYR1HM6fTo1dw4QwQVK/v6KUlLm5YTF1eS
	 QQSjJkdJRgtkftr5v2ySvDykGyywpLz+ax6IswBKImUSLQ8Ywp9f2RCJklG7sSjVL/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzrJBaeo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47656606A6A9;
	Wed,  9 Dec 2026 10:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzrJBaeo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796810417;
	b=XDYn7KqU4SXPo2EE9kWJXeuh5B3XBIv/QrOFLkddPwUzurFm/+zCshinyzvtH8SWkAYj
	 hXNTd5mqddudcZEMStefEP9OEyeDyjnlwmvY6MjS87+zSLaXMWUCR+92tCsdKwfIiAy5u
	 rSjxkvl05p+G07JJ2QXDpzwRwCbnCCJ2EHUV/edLTndOpf4nUnG40yPmC36cxFvSAhL4U
	 LWFrpnkxBZMvv08hqSvFRHv+lbBVl2w6+uSNxkTFel8fWsImLJaIQxU2GWPprU/gULy+A
	 ZpChXOMzsNQ6U+Jfpy0t+nFDS8sNV8l1g9KvJCmNkuaylL+P91JenBUTw3rjBji/e8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hJrCH1es8NCyxiR3BtCOxv8xB0+rceR67o9A1NK4iO0=;
	b=u7Rl75I4PL6d78I2AksDTpjXNyUPy7aJ6od31ou9Hf5+ccIQtv1EgTxBqpcu6ucaKLNc
	 56qGBH8GuPrfYenKKyUn/xcH/6Bo5gg7DE4WWEC6zCBSkx8U8g3Bi+T/klF2AFGTiaaRY
	 shes4f5tr1p7a/MrhSs2Zl1bHKv/ODIg0bdbmJXFj5svwsRteuQhdfZBwWI68VQrCXlfo
	 T+P0IM9O+uZdFdB6NdC26Sji1QBYEAN/SFDk3T7LTaJUtP/WZxOjBYrRkkTd8Hox9VYzn
	 MH/x/pj7poOauLvKb0OLzV8vB26SgiWFOWrvUTciW793vhdDn2bYJKvE5Hk3HkOGgow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03BF71F00A13;
	Wed,  9 Dec 2026 10:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810417;
	bh=hJrCH1es8NCyxiR3BtCOxv8xB0+rceR67o9A1NK4iO0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JzrJBaeoIHh+acn26FfAsz9u+VtSxDmWFaPKajOQbikFOToRiq/kF841sT00qnYaS
	 JugOPGmXm1UcMHJWDoVWzD7/NenWw2WkuiggsiBC/unNoODymZWujfRZPcE/ESu7Vf
	 sE+jx1MDw0dhUhZ6957rbHMzq7TPYFwJRoHSfm8xj+V4StPw/gWTG7gxja1nFpzSoX
	 rwqCCDUyb7PVNc0k2lU8bRTUIc0lJj0EfgHe7XtKhVve2ZZtqzgebSF4ep0W9qRtQq
	 1MXiB54H+31Fbl2Z6HdDdYAzXvXYhDC3Jl9CeO1i5nj67cDhXhzfIScD5JdIALzbPM
	 6fhCOVU/4EfEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7EF3C5181B;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 17:58:21 +0800
Subject: [PATCH v2 3/4] platform/x86: clevo-laptop: probe keyboard
 backlight type and detect 5-step white backlight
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
Message-Id: <20261209-clevo-laptop-v2-3-dfb810482782@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796810413; l=8144;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=oRE5dA6IjQIIVM6KTNHGWSSJhm5KFqZFEegHPeYAdnI=;
 b=Ix9C3Pw2TLxfPVT/nsMQSicc9gmK1OKGPgIuus2xKmUjubQF0Z4QhaPeGC3OItPbhztfuVKQ2
 m/3dlTqrmCgAFIX5cXqoVf7J7MOCqIambiUUaaGG1I1s+3xCE71jrgL
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds GetSpecs and GetBiosFeatures2 EC methods, so that keyboard backlight
type can be detected during probe and gated to the 5-step white
backlight for the MVP. Backlight type detection follows the algorithm and
retry mechanism used by TUXEDO in `tuxedo-drivers`.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 drivers/platform/x86/clevo-laptop.rs | 149 +++++++++++++++++++++++++++++++++--
 1 file changed, 141 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/clevo-laptop.rs b/drivers/platform/x86/clevo-laptop.rs
index 6a1919646817..35e836485413 100644
--- a/drivers/platform/x86/clevo-laptop.rs
+++ b/drivers/platform/x86/clevo-laptop.rs
@@ -13,6 +13,10 @@
     device,
     dmi,
     prelude::*,
+    time::{
+        delay::fsleep,
+        Delta, //
+    },
     wmi, //
 };
 
@@ -24,7 +28,13 @@
 /// DMI board name allowlist, restricted to tested boards since the WMI GUID is not
 /// unique.
 const SUPPORTED_BOARDS: &[&CStr] = &[c"NLx0AU"];
+const CLEVO_EC_CMD_GET_SPECS: u8 = 0x0D;
 const CLEVO_EC_CMD_GET_BIOS_FEATURES_1: u8 = 0x52;
+const CLEVO_EC_CMD_GET_BIOS_FEATURES_2: u8 = 0x7A;
+const CLEVO_BIOS_FEATURE_CODE_INVALID: u32 = 0xFFFF_FFFF;
+const CLEVO_BIOS_FEATURE_CODE_WHITE_ONLY_KB: u32 = 0x4000_0000;
+const CLEVO_BIOS_FEATURE_CODE_3_ZONE_RGB_KB: u32 = 0x0040_0000;
+const CLEVO_BIOS_FEATURE_CODE_WHITE_ONLY_KB_MAX_5: u32 = 0x4000;
 const CLEVO_EC_WMI_INSTANCE: u8 = 0;
 
 module! {
@@ -87,7 +97,16 @@ fn probe<'bound>(
         pin_init::pin_init_scope(move || {
             let backend = EcInterface::Wmi(dev);
 
-            backend.query(GetBiosFeatures1).map_err(|_| ENODEV)?;
+            // MVP: Only the NL57AU 5-step white backlight is supported.
+            if backend.detect_backlight_type()? != Some(KbBacklightType::FixedColor) {
+                return Err(ENODEV);
+            }
+            let has_white_5 = backend
+                .query(GetBiosFeatures2)
+                .is_ok_and(|feat2| feat2.has_white_only_kb_max_5());
+            if !has_white_5 {
+                return Err(ENODEV);
+            }
 
             Ok(try_pin_init!(WmiDriver {}))
         })
@@ -99,6 +118,12 @@ enum EcInterface<'a> {
     Wmi(&'a wmi::Device<device::Bound>),
 }
 impl<'a> EcInterface<'a> {
+    fn as_dev(&self) -> &device::Device {
+        match self {
+            Self::Wmi(wdev) => wdev.as_ref(),
+        }
+    }
+
     /// Send a query to the EC, receiving a response.
     fn query<Q>(&self, query: Q) -> Result<Q::Output>
     where
@@ -111,7 +136,7 @@ fn query<Q>(&self, query: Q) -> Result<Q::Output>
         match self {
             Self::Wmi(wdev) => {
                 dev_dbg!(
-                    wdev.as_ref(),
+                    wdev,
                     "ec cmd {query:?} method_id 0x{cmd:02x} arg {arg:x?}\n"
                 );
                 let buf = wdev.invoke_method(
@@ -122,11 +147,67 @@ fn query<Q>(&self, query: Q) -> Result<Q::Output>
                 )?;
 
                 let res = Q::deserialize_output(&buf)?;
-                dev_dbg!(wdev.as_ref(), "ec cmd {query:?} -> {res:?}\n");
+                dev_dbg!(wdev, "ec cmd {query:?} -> {res:?}\n");
                 Ok(res)
             }
         }
     }
+    /// Detect backlight type e.g white.
+    fn detect_backlight_type(&self) -> Result<Option<KbBacklightType>> {
+        const MAX_RETRIES: usize = 3;
+        const RETRY_SLEEP_DURATION: Delta = Delta::from_millis(50);
+
+        for attempt in 0..MAX_RETRIES {
+            if attempt != 0 {
+                dev_dbg!(
+                    self.as_dev(),
+                    "KbBacklightType::None probably wrong, retrying - attempt {} of {}\n",
+                    attempt,
+                    MAX_RETRIES - 1
+                );
+                fsleep(RETRY_SLEEP_DURATION);
+            }
+            if let Ok(specs) = self.query(GetSpecs) {
+                let backlight_type = specs.kb_backlight_type();
+                if backlight_type != Ok(None) {
+                    return backlight_type.map_err(|_| ENODEV);
+                }
+            }
+        }
+
+        // Check for devices <= Intel 8th gen (only white only, 3 zone RGB,
+        // or no backlight on these devices)
+        let feat1 = self.query(GetBiosFeatures1).map_err(|_| ENODEV)?;
+        if feat1.has_3_zone_rgb_kb() {
+            Ok(Some(KbBacklightType::ThreeZoneRgb))
+        } else if feat1.has_white_only_kb() {
+            Ok(Some(KbBacklightType::FixedColor))
+        } else {
+            Ok(None)
+        }
+    }
+}
+
+/// Keyboard backlight type - e.g Fixed Color
+#[derive(PartialEq)]
+#[repr(u8)]
+enum KbBacklightType {
+    FixedColor = 0x01,
+    ThreeZoneRgb = 0x02,
+    OneZoneRgb = 0x06,
+    PerKeyRgb = 0xF3,
+}
+impl KbBacklightType {
+    const fn from_raw(raw: u8) -> Result<Option<Self>, u8> {
+        match raw {
+            0x01 => Ok(Some(KbBacklightType::FixedColor)),
+            0x02 => Ok(Some(KbBacklightType::ThreeZoneRgb)),
+            0x06 => Ok(Some(KbBacklightType::OneZoneRgb)),
+            0xF3 => Ok(Some(KbBacklightType::PerKeyRgb)),
+            0x00 => Ok(None),
+            other => Err(other),
+        }
+    }
 }
 
 /// Args for a command sent to the EC.
@@ -144,8 +225,12 @@ fn as_bytes(&self) -> &[u8] {
     }
 }
 
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+struct GetSpecs;
 #[derive(Debug, Clone, Copy, PartialEq, Eq)]
 struct GetBiosFeatures1;
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+struct GetBiosFeatures2;
 
 impl EcQuery for GetBiosFeatures1 {
     type Output = BiosFeatures1;
@@ -156,17 +241,65 @@ fn args(&self) -> EcMethodArgs {
         EcMethodArgs::Scalar(0)
     }
     fn deserialize_output(output: &[u8]) -> Result<Self::Output> {
-        let (feat, _) = BiosFeatures1::read_from_prefix(output).map_err(|_| ENODATA)?;
-        if feat == BiosFeatures1::INVALID {
+        let (feat, _) = u32::read_from_prefix(output).map_err(|_| ENODATA)?;
+        if feat == CLEVO_BIOS_FEATURE_CODE_INVALID {
+            return Err(ENODEV);
+        }
+        Ok(BiosFeatures1(feat))
+    }
+}
+impl EcQuery for GetBiosFeatures2 {
+    type Output = BiosFeatures2;
+    fn cmd(&self) -> u8 {
+        CLEVO_EC_CMD_GET_BIOS_FEATURES_2
+    }
+    fn args(&self) -> EcMethodArgs {
+        EcMethodArgs::Scalar(0)
+    }
+    fn deserialize_output(output: &[u8]) -> Result<Self::Output> {
+        let (feat, _) = u32::read_from_prefix(output).map_err(|_| ENODATA)?;
+        if feat == CLEVO_BIOS_FEATURE_CODE_INVALID {
             return Err(ENODEV);
         }
-        Ok(feat)
+        Ok(BiosFeatures2(feat))
+    }
+}
+impl EcQuery for GetSpecs {
+    type Output = Specs;
+    fn cmd(&self) -> u8 {
+        CLEVO_EC_CMD_GET_SPECS
+    }
+    fn args(&self) -> EcMethodArgs {
+        EcMethodArgs::Scalar(0)
+    }
+    fn deserialize_output(output: &[u8]) -> Result<Self::Output> {
+        let (specs, _) = Specs::read_from_prefix(output).map_err(|_| ENODATA)?;
+        Ok(specs)
     }
 }
 
-#[derive(Debug, Clone, Copy, PartialEq, Eq, FromBytes)]
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
 struct BiosFeatures1(u32);
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+struct BiosFeatures2(u32);
+#[derive(Debug, Clone, Copy, PartialEq, Eq, FromBytes)]
+struct Specs([u8; 16]);
 
 impl BiosFeatures1 {
-    const INVALID: Self = Self(0xFFFF_FFFF);
+    const fn has_white_only_kb(self) -> bool {
+        (self.0 & CLEVO_BIOS_FEATURE_CODE_WHITE_ONLY_KB) != 0
+    }
+    const fn has_3_zone_rgb_kb(self) -> bool {
+        (self.0 & CLEVO_BIOS_FEATURE_CODE_3_ZONE_RGB_KB) != 0
+    }
+}
+impl BiosFeatures2 {
+    const fn has_white_only_kb_max_5(self) -> bool {
+        (self.0 & CLEVO_BIOS_FEATURE_CODE_WHITE_ONLY_KB_MAX_5) != 0
+    }
+}
+impl Specs {
+    const fn kb_backlight_type(&self) -> Result<Option<KbBacklightType>, u8> {
+        KbBacklightType::from_raw(self.0[0x0F])
+    }
 }

-- 
2.56.1


