Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810417;
	b=Tq8IkFnJ/jMrznquIS8BarKHs1bBqUR1nRzVZI9ixIWFhOa4S2OPQeyRKAcMGdD32CQ7
	 BJKtYDy4WDyTvcCxlQzNmMozoVZvmoje11jIWL2enXdX4Bf1fg0n7Q7ZghdyZnVmhr9k4
	 +sRexvnisRUuSlPWwa9Wsiisg89LL+K+/kgZeLDnQ62wXewt1QjUH/T3CoXBKLVuVplDV
	 0xEAkJWLuYuoKYaktxE+CbnDDSeQDo6ZHr9Rl1HWtwC0ICcfpg7QTPFIAtkfN0VO7dL0r
	 V6odJmV+RTS3T0CAXkJMWjEvNwmHQIGidX0vWOuAtUGjDTeTHUOpxzSWz6IfoCf4lKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RuhSm2Ip5Lg45lmflPq4qT1+oiG+XeouaBOevWngb+o=;
	b=1RXpeRxOPyp/CALWyH99N+O9HrKclR0Tp/f9LoWYt5wrbAYTjV15Q0yvlvtXyH2c5J3a
	 Tj31MVF3GnEZIb5vYIxBMCtTVO0jlP4TLceawyvUxlwGRWlLr7ioIHwVJETMYNP7CGUuR
	 KJyyA+Xd34VOpJyknYXJJMaIOXFsCbiQFCYv3ENsbGlmoyOwMGEF2St96zLO9vw5fBh34
	 89eA44x5jdlXZky3KtlEz7ueq4ZRuhwOnfkl7TZeDijjv3lTOwKhavpw8CtZUQTuqZ0/X
	 rjLDoy82X9tMl1J9vzwp6THLhBLnlY4WC2ExdEZVMldl0DK3y5xbeVydmZCjfwhUQlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/ux0iMp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBE0606A699;
	Wed,  9 Dec 2026 10:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/ux0iMp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796810417;
	b=HTsqIsswzic2vTSNIpaLAfAmyKeyESCCrFJjgo0XvYkIGa0ovRt+b7UiMhB6ppk1iD0z
	 astOkj2XAMtCY/H4rIRjkyz2H1Y375QYRM/iaAytYWKLt3/WTr0Rg3ymb7IJCFf9L4oxp
	 g5tUyUiqI3rx8PiELK90eaHS/GbBQl5xFjXEDp3MYkbC/qmZikczB7JDiFV0Q7etROv71
	 pmgtEnVmufl2OLhwS6Bv8tiL1h3Jv0EZB2eP3EKRekUFo7/taGZpzFOsSShjfMeLq8giN
	 1pSQDndTTYWszagPBRxo/3BY4gbRrAd6kwPddaXiT3AjERjZUbrLvnTrLUekhJWrY+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RuhSm2Ip5Lg45lmflPq4qT1+oiG+XeouaBOevWngb+o=;
	b=FxS3iekHgiKeYWS1u6wyT3FrvFa9B8IOtdRM4RefDHhdlGeODDhv1lNLqyTtoC8ZnWTk
	 uQolOairqnfAeGkYiDRhKW+lemdUPDnHypE+1p6kGnD0Zdu6ZZVhWnqQRG868kYNqugsQ
	 lQJcBtAm9o4j+xmk87la1hVveC6TvurXMUJBJE9VeuK8TWmn8vJNVB/ttqDdvVk4ZcT2w
	 XgRFJDlqj8qNbS2GMZPpV58m3Kz1xUlkvJhoRSmCrBugmC8MypzhbXWT3/Cnmd/0P/upH
	 M7FkYmydyk64iSOejgLgoMU0BQNOvvIqP1EQtmDo2Mydz78wyFlCDWwVgGXN/6l7ojQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 319141F00A14;
	Wed,  9 Dec 2026 10:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810417;
	bh=RuhSm2Ip5Lg45lmflPq4qT1+oiG+XeouaBOevWngb+o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e/ux0iMpWWMI1mR60k1qdttCd/vm6qqxRUMkTOzgAT3hVPzGPOHGtCHqcJko7MdlV
	 kAGzEGhyO+pEPJ8KyrSZg8smq7XhESleDn3Rm3EpI1tgEMTZnaM+gRoygY3luJyeLD
	 9KrY2SsPxiQY6nrjz8oIe3IeG+zFSF3A+h/JELOAU9DbRAKMXUrKyWHdy1foijULme
	 EE8UySXbEQf/2nKtH/EQOY1xN82jvpJFYnJ+2MpvzqldTUEPK5Sjc4mxebaZWKBcz6
	 4as4oZ1gds+YTgm40SoytTxq3mhbTgOW72WjtUJ9+awf/wOV557xNfHdRCQCageOtl
	 q25fSSRMq07KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A99415181F;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 17:58:22 +0800
Subject: [PATCH v2 4/4] platform/x86: clevo-laptop: register 5-step white
 keyboard backlight LED device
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
Message-Id: <20261209-clevo-laptop-v2-4-dfb810482782@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796810413; l=6764;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=S/0A3LakF0oycd/irADy+bKHWJ7S5HMsZo2LFxlnlSs=;
 b=p86latJEmHFzFxdSffbFwq5P0Vhp43mNnkPmJbuXsR8H1ZLXyspl8baSbbwLZjG7NklR1QADY
 Sw4Fx+K8C/NCcYs47pqVhMjG9VbnCTSvRAuZ1mQALEPKTWnGUzBX6UR
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Adds SetWhiteBrightness and GetWhiteBrightness EC methods, and implements
the keyboard backlight as a LED class device.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 drivers/platform/x86/clevo-laptop.rs | 121 +++++++++++++++++++++++++++++++++--
 1 file changed, 116 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/clevo-laptop.rs b/drivers/platform/x86/clevo-laptop.rs
index 35e836485413..94c69d732ca9 100644
--- a/drivers/platform/x86/clevo-laptop.rs
+++ b/drivers/platform/x86/clevo-laptop.rs
@@ -12,6 +12,11 @@
 use kernel::{
     device,
     dmi,
+    led::{
+        self,
+        LedOps,
+        Normal, //
+    },
     prelude::*,
     time::{
         delay::fsleep,
@@ -32,6 +37,8 @@
 const CLEVO_EC_CMD_GET_BIOS_FEATURES_1: u8 = 0x52;
 const CLEVO_EC_CMD_GET_BIOS_FEATURES_2: u8 = 0x7A;
 const CLEVO_BIOS_FEATURE_CODE_INVALID: u32 = 0xFFFF_FFFF;
+const CLEVO_EC_CMD_SET_KB_WHITE_LEDS: u8 = 0x27;
+const CLEVO_EC_CMD_GET_KB_WHITE_LEDS: u8 = 0x3D;
 const CLEVO_BIOS_FEATURE_CODE_WHITE_ONLY_KB: u32 = 0x4000_0000;
 const CLEVO_BIOS_FEATURE_CODE_3_ZONE_RGB_KB: u32 = 0x0040_0000;
 const CLEVO_BIOS_FEATURE_CODE_WHITE_ONLY_KB_MAX_5: u32 = 0x4000;
@@ -64,7 +71,7 @@ trait EcQuery {
 #[pin_data]
 struct ClevoLaptopModule {
     #[pin]
-    _wmi_driver: wmi::Registration<WmiDriver>,
+    _wmi_driver: wmi::Registration<WmiDriver<'static>>,
 }
 
 impl kernel::InPlaceModule for ClevoLaptopModule {
@@ -84,12 +91,14 @@ fn init(module: &'static ThisModule) -> impl PinInit<Self, Error> {
 
 /// RAII guard for Clevo WMI driver holding all subsystem devices e.g LED device.
 #[pin_data]
-struct WmiDriver {}
+struct WmiDriver<'a> {
+    _led: LedRegistration<'a>,
+}
 
 kernel::wmi_device_table!(WMI_TABLE, [wmi::DeviceId::new(CLEVO_WMI_METHOD_GUID)]);
 
-impl wmi::Driver for WmiDriver {
-    type Data<'bound> = WmiDriver;
+impl wmi::Driver for WmiDriver<'_> {
+    type Data<'bound> = WmiDriver<'bound>;
     const ID_TABLE: wmi::IdTable = &WMI_TABLE;
     fn probe<'bound>(
         dev: &'bound wmi::Device<device::Core<'_>>,
@@ -108,11 +117,58 @@ fn probe<'bound>(
                 return Err(ENODEV);
             }
 
-            Ok(try_pin_init!(WmiDriver {}))
+            let initial_brightness = backend.query(GetWhiteBrightness::<5>).unwrap_or_else(|e| {
+                dev_warn!(
+                    dev,
+                    "Error {e:?} reading keyboard brightness on initialization.\n"
+                );
+                Brightness::OFF
+            });
+
+            let led_dev = KBox::pin_init(
+                led::DeviceBuilder::new()
+                    .name(c"white:kbd_backlight")
+                    .color(led::Color::White)
+                    .initial_brightness(initial_brightness.raw().into())
+                    .build(
+                        dev.as_ref(),
+                        try_pin_init!(FixedColorLedOperations { backend }),
+                    ),
+                GFP_KERNEL,
+            )?;
+
+            Ok(try_pin_init!(WmiDriver {
+                _led: LedRegistration::White5Step { _dev: led_dev },
+            }))
         })
     }
 }
 
+/// RAII guard for Clevo LED device holding the appropriate sysfs device for the backlight type.
+enum LedRegistration<'a> {
+    White5Step {
+        _dev: Pin<KBox<led::Device<'a, FixedColorLedOperations<'a, 5>>>>,
+    },
+}
+
+/// Represents how to perform LED operations for a Clevo single-color LED keyboard, generic over
+/// `MAX_BRIGHTNESS`.
+#[pin_data]
+struct FixedColorLedOperations<'a, const MAX_BRIGHTNESS: u8> {
+    backend: EcInterface<'a>,
+}
+#[vtable]
+impl<'a, const MAX_BRIGHTNESS: u8> LedOps for FixedColorLedOperations<'a, MAX_BRIGHTNESS> {
+    const BLOCKING: bool = true;
+    const MAX_BRIGHTNESS: u32 = MAX_BRIGHTNESS as u32;
+    type Mode = Normal;
+
+    fn brightness_set<'bound>(self: &led::Device<'bound, Self>, brightness: u32) -> Result<()> {
+        let clamped = Brightness::<MAX_BRIGHTNESS>::from_u32_clamped(brightness);
+        self.backend.query(SetWhiteBrightness(clamped))
+    }
+}
+
 /// Interface to Clevo Embedded Controller.
 enum EcInterface<'a> {
     Wmi(&'a wmi::Device<device::Bound>),
@@ -188,6 +244,31 @@ fn detect_backlight_type(&self) -> Result<Option<KbBacklightType>> {
     }
 }
 
+/// Keyboard backlight brightness level.
+#[derive(Default, Debug, PartialEq, Eq, PartialOrd, Ord, Copy, Clone)]
+struct Brightness<const MAX: u8>(u8);
+
+impl<const MAX: u8> Brightness<MAX> {
+    const OFF: Self = Self(0);
+    const fn new(val: u8) -> Result<Self> {
+        if val > MAX {
+            return Err(ERANGE);
+        }
+        Ok(Brightness(val))
+    }
+    const fn from_u32_clamped(val: u32) -> Self {
+        // CAST: This is a lossless cast.
+        if val > MAX as u32 {
+            return Brightness(MAX);
+        }
+        // CAST: We checked that val <= MAX, which is a u8, so this is also a lossless cast.
+        Brightness(val as u8)
+    }
+    const fn raw(self) -> u8 {
+        self.0
+    }
+}
+
 /// Keyboard backlight type - e.g Fixed Color
 #[derive(PartialEq)]
 #[repr(u8)]
@@ -225,6 +306,10 @@ fn as_bytes(&self) -> &[u8] {
     }
 }
 
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+struct SetWhiteBrightness<const MAX: u8>(Brightness<MAX>);
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+struct GetWhiteBrightness<const MAX: u8>;
 #[derive(Debug, Clone, Copy, PartialEq, Eq)]
 struct GetSpecs;
 #[derive(Debug, Clone, Copy, PartialEq, Eq)]
@@ -232,6 +317,32 @@ fn as_bytes(&self) -> &[u8] {
 #[derive(Debug, Clone, Copy, PartialEq, Eq)]
 struct GetBiosFeatures2;
 
+impl<const MAX: u8> EcQuery for SetWhiteBrightness<MAX> {
+    type Output = ();
+    fn cmd(&self) -> u8 {
+        CLEVO_EC_CMD_SET_KB_WHITE_LEDS
+    }
+    fn args(&self) -> EcMethodArgs {
+        EcMethodArgs::Scalar(self.0.raw().into())
+    }
+    fn deserialize_output(_output: &[u8]) -> Result<Self::Output> {
+        Ok(())
+    }
+}
+impl<const MAX: u8> EcQuery for GetWhiteBrightness<MAX> {
+    type Output = Brightness<MAX>;
+    fn cmd(&self) -> u8 {
+        CLEVO_EC_CMD_GET_KB_WHITE_LEDS
+    }
+    fn args(&self) -> EcMethodArgs {
+        EcMethodArgs::Scalar(0)
+    }
+    fn deserialize_output(output: &[u8]) -> Result<Self::Output> {
+        let (raw, _) = u32::read_from_prefix(output).map_err(|_| ENODATA)?;
+        let brightness_u8 = u8::try_from(raw).map_err(|_| EPROTO)?;
+        Brightness::new(brightness_u8)
+    }
+}
 impl EcQuery for GetBiosFeatures1 {
     type Output = BiosFeatures1;
     fn cmd(&self) -> u8 {

-- 
2.56.1


