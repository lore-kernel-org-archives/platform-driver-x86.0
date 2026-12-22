Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951365;
	b=WMU3ZHpNX0i7UpTp509/x5V3jGAD9Isl4UTwvwK6QfOP/axwF87nIBXJbh2NcpFKFCOz
	 ZHXBlwMG8kNT0u+w/VnAvdnVHB1n+QSTAeuk7RaFplOIEQ4lTg9/SPbD3hvf9OIe4zEMg
	 nr4Ck87wej0JnqLd0me8x/f9kcy3Se2IBITGazxS5J4FxcH9cY71DhZ173f+AkNPfhH8S
	 9XA/Rvhh/ol/AkZyheqKs06EEhnpOP0qh+3kJ07VqTr3BJO0+nrhIx6dbTIat0NRqEcTy
	 ZC1/pZ/jKfqWmgKRqwdMVe5ed0IdkwiuFgJJaw6GsuQUsDq4ZZg0c/NaLcJZtJ6cpkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
	b=W6UwHHgzcAPMMfb+6LbEhiThfU0oFxgi7nhZU1H33r6f9tsPOZTtuLGsLHtzgLxlW3CL
	 47zQ3HkEIoas8yR9xVw9YmYmluj6kjNq5URMNGL2yzk2TmgDFiDOtB6Th+3WBEGOxski2
	 xbLVqZxzW4Jk/G0f42oMdGH0c+A/q3q9GgZ4kWRhKaUeXXMH7ry4D1R4XN2/BOotQ87QJ
	 oI7n08bAWNJ/JjfJbzASP31xZY93xeu7Rh7FN2d4/jRV2gecF7LG4EohS9SkyhNfDb8Rk
	 3SBbwxosRPO5saVKxVlLOphi4TjoL28ZlbWJiLZjq/35ja+2wSLzodbI4wJNcMGZCXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqzHzqWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF73606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 14:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqzHzqWl
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566eb60272so152111666b.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 06:56:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951363; cv=none;
        d=google.com; s=arc-20260327;
        b=nhg4g9xO5s5XGfxQNIFXzwNg+XhOh4CvAEzBmu4nwaIUBru7P4QzDAhzWAftZxVZu4
         f48tCXt7I+sxLd4LGhVfq1W9vDJyPHeuFTe6n5EQOmIDaJ67Lboj6EjbAqQCKNUpXWAh
         g1pwp2oE+DMUcezOFmL0jz7JxvWbvOYqYR76jp6ZNWt63oEW2HH3PWlx/ylsnrwhGgv9
         UynbGzl/hds8dvkV++8/J5gj+aCG+cEVT6RDFxzFGsSxpWvIlyEwzd/v6jTxyyqkS34w
         vXUZgDirLq0SJ4cnARSF8gtgh7Chw9GabjXy4MloQdhpYvnFY7LxyHOqT4ahy9T5ziCy
         Gphg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
        fh=cp/vScJF+3MygKKohoZZVFTADQSWAkP+Dtqtj/xJaW8=;
        b=M70SZlUqM06CTVZx8HkR2TfVl2B+Ac7dtYlVEjtQraR7hr63FQ0z5Qc12fXOBk0wY6
         KNPkLEqdl+9DScegb/HmZGBO/gQwqYH1REMdmkeUy1ijckGDo4/w2afxAf950r1+ghPr
         /vzGV6kguXC57UwhauG6kqUr7mdqENfq/kaZkJRhgavS6+7FckGxI2rYmXLJC5LJySUp
         +7Tx0t+rGY47OrM6+v6YfHVQiYfNzZ3uS6x7i18dQl03gxi923oNVG05PPWWDlo8uEP+
         hhzeDUFWvaBrmih+LSGr6b0crFRifcqrXPpH5Z2bGTcWeZD18/ivUtnJjsQozRyxtmEK
         YzaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951363; x=1798556163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
        b=FqzHzqWljA83a0As7jTMq6nE/ZqgX22R8dTQWprAPV0/zRIIusRCyRqPEXaRHgOTlk
         KdvJ53EEoEvH2hRHl2PEIULjgvXVUhMfYFsK5IAbRYcCj/HGmfH9OA+6tVHs3qOF6QUN
         vzDikA+9U/XdoTGKzKbZ4ADpS93z2gCXetInS/UYnjzhr2qwtNA8VrYWydBUnc/i1w1V
         HwAOhBG56+L8zr6L6/jgliMQl72kyapTYfsqRdU+1Fr0VGMJdgQa5ISFspUGwOAv1NLb
         Vie4hR8IELxgb2+eBj0vgxMUcoDxsFzFzC0dFq26vOJVVNQh6yN/8s9+/IKfxqDxDPXY
         Vwtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951363; x=1798556163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
        b=wgs4j6m8+0dzGxS+u7pqh0iC0UMcDph28Rlx46WUzjVeVaxyfkJDJ8TfX12mVnhx6j
         KurijST0wP1uCcrcGBU6FzSZUWdHFSI8dcFUgAWtCvwXm0b92YDh7Qr+j8IrGdL2JQIu
         XCocggnnRLM6+AqwujlWCbFiXkP44BfQylm4aFaFClbJmhMTpVVrJIltBZ2IEDvYsYmO
         o8D76A1ETlaD0t3T/jhs0D1NfETSfmzvkLX49+hJNBiAlUAvJc5ZmTPt+iJ7EhWataZY
         Mavcz7LahmtjZRxxhEkwXcaQXG0Mn8x3dewA8mKQ4XWMjM6xMK5dZh2bFbfhTavMAKEs
         0LhQ==
X-Forwarded-Encrypted: i=1; AL+hErHiVsqrvf/E1UFSxkgYt/QzoWNCaZW62uXgXZ4N5RTziljzyMceNLfIraf9fQ0WHiCDZQ+QzHH9kDxQhC8AefT/7VLo@vger.kernel.org
X-Gm-Message-State: AB4q+uEozNhgtVpHk2hMx0mw3YznE3h5PSzQFy7Biz1yU2LL8GGnkLZD
	uYb79QuRV5qntl51xOsiTTM01wt/hlZwgkO9x9A/XEcrdewE1heuV0Iag1oHHqAe1sTjcHzYatu
	j9+pXYYN5XcZE/Dz6QM5cJoDj0UT7VN4=
X-Gm-Gg: AZFdTZfwkIJmvfI/N0+KFsSQWy0NocQ4qt2lKJftvp5sV7qqiQBwIgzuUxRKT1OjPbo
	fYL39th01b/fiCYtQ/h1iAxj4u3JVSl9nWvn3DTuONLi2VxDP7jd8VLBUDcRWhPu4WgVWncyD1h
	y29llJp24H7qtvp+3786YnsloUjaoWYykJcvB8D2+I2jmxVj3v1D6Yu3PH9ZOsWsET4jMt/jp17
	bVifFY3e5reAPCu3qWXj9rKdggUvO/ZKEZoKxCbkxd9nA+X3x52c28IACGJFPCijTPkgbnwAOGh
	iiAlOXGG1i9KSP9ARRTcfe3MaNMrpLXWdyGVKeXbcG2mfZ/v5awqAUEOCLb0GhNJGKHfd7Q3e60
	pNdRQNOFqW7PogCDqdEMxXJmY1iAjEe7KibioQuBuI54COiCgZV6u9o9FwMzzgdVsM5oYWEz+x7
	NOrFW2HYTIfyQl8SbAcHMfouZL8iMKD0mz+gnWv7VfcmkSP+wEETy9C0OVU/v2/nxO3dLyiA==
X-Received: by 2002:a17:907:3e20:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c59ea819692mr173458166b.28.1797951363329; Tue, 22 Dec 2026
 06:56:03 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 06:56:02 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Date: Tue, 22 Dec 2026 06:56:02 -0800
X-Gm-Features: Aa3M54p0DP1oaDU56g5-PC7vwkINhKg_WOnDPfZkhMe_Ne8oZkdjgam9HWnTj-o
Message-ID: <CA+yWORssgh4=FtPU1jVyEG8C1_-ZBxP3JXOv__=be+BzSXpzUw@mail.gmail.com>
Subject: ThinkPad X12 Detachable Gen 1 (17ef:60fe) folio keyboard backlight
 via HID 0xC4 & non-functional tpacpi::kbd_backlight
To: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca, vishnuocv@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I recently filed Kernel Bugzilla #222426 [1] regarding keyboard backlight
control on the Lenovo ThinkPad X12 Detachable Gen 1 (20UWS07K00, BIOS
R1GET65W 1.40, EC R1GHT40W) with its detachable USB HID folio keyboard
(17ef:60fe, Darfon Thinkpad X12 Detachable Gen 1 Folio case -1).

While checking the archives, I noticed Vishnu Sankar's patch
"[PATCH] HID: lenovo: Add keyboard backlight support for the X13
detachable folio" (Oct 2026), which uses vendor report 0xC4 with max
level 2 and suppresses duplicate KEY_KBDILLUMTOGGLE on Fn+Space.

I verified on real X12 Detachable Gen 1 hardware (kernel 7.0.0-44-generic)
that the exact same HID protocol works on 0003:17EF:60FE.0003 (input1):
  - Feature Report 0xC4 (2 bytes via HIDIOCGFEATURE) reads [0xC4, level]
    where level is 0=3Doff, 1=3Dlow, 2=3Dhigh (HIDIOCSFEATURE times out).
  - Output Report 0x09 [0x09, 0xC4, level] sets the physical backlight.
  - Fn+Space toggles the backlight directly in firmware and emits
    03 10 00 18 (TP_X12_RAW_HOTKEY_FN_SPACE). Every host Output Report
    0x09 write also triggers an immediate 03 10 00 18 echo from the
    firmware.

One important difference compared to the X13 Detachable: on the ThinkPad
X12 Detachable Gen 1, ACPI MLCG still reports keyboard backlight support,
so thinkpad_acpi registers a non-functional
/sys/class/leds/tpacpi::kbd_backlight.
Because upowerd picks the first kbd_backlight LED, thinkpad_acpi also
needs a DMI quirk for "ThinkPad X12 Detachable Gen 1" to skip kbdlight
so userspace binds to the hid-lenovo LED instead.

For reference, I put together a working userspace hidraw bridge and an
RFC 2-patch draft against torvalds/linux (0c2bc7e77f8a) here [2].
I'm happy to test any updated hid-lenovo / thinkpad_acpi patches on this
X12 Detachable Gen 1 hardware.

[1] https://bugzilla.kernel.org/show_bug.cgi?id=3D222426
[2] https://github.com/MatyEjsr/thinkpad-x12-kbd-backlight

Best regards,
Mat=C4=9Bj Duchaj
