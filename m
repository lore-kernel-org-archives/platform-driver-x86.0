Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724889;
	b=UkiLFJ2Jp4FK2RtDW1FrvLgB28HLyf1IySyQRuP4SoCmSR/tl8ixPwnRTEyupbz8ADeq
	 Z/+jqbW24aV567dFQkktIKkJ59G45c8ZPwUvI3THeSBWT4Od2xGmzcIIk29jIp0SrEMy7
	 SFOqrdcHu48lPF5L9is6XiUkRfZ8CttlxgemDDNLCQwGjfowB7lUAtHuXcLi6cLome++W
	 BEKdeoqqQYO3SgOW1pX04V7zz6EEBJ6T5R5oP7EIzYscoQV9VTeFI4hZAgE2rv7UFBD2y
	 o+sePQY3NgqKwFoMaAdc6PRgxo95EzoyRUVQRx7dyZwiaj1dOE7WiVAwtB8yS6wXW4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724889;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rTkCViTCMmPo9i1+2Pb6B8PRfZEQiyWSL/dIyWzpVgY=;
	b=KqMHi/pQ+3ORrp7McmTGi5BS2s3JmXyGHOgNBtXQyuFteBtjfY9Eglkoh8tRwb4ksBYO
	 ww3n9us63zXbvH19COWQdKmmVxZRpeU1hmWpVgkisPgfpasDUI3aEqBpaiPBLX+MDOStK
	 V9vTDqjQowx0D0j1/E8grU7kK2Osd+sXAnrSf9B7B2epGj8blvfVk3FEgXyzGARYMivzv
	 x9Qbc8NKSPIHu/rqHYFGiSw+okvY6LCbqE4jU+AL2Qk5uoXPa9Ih+vNWkvut+YokXlbNM
	 O+UsfX7BshgI4XW1FzQi1YY+9EC4zaNBZ5wh6A9f6XFjSajh/XLPH/O+i/wh7oDwWgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG9RxaEP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4676D606A31D;
	Tue,  8 Dec 2026 10:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG9RxaEP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796724889;
	b=x4hbuvd7yEqaQ5o4r5Lv6nxbTDYBQyWQY4Lg88ljxJDYG1mFROgZ6cRbbD5bzaYZYixG
	 fku4jFkUbCjq1bcLh7Psv3QBebye1NhHCqAT1+JRWnLy9ufn7KWssPPO0GCZp1W3Id+1p
	 RCQjKAxc9PukhD3oBmu2GUVzDw3uChH8VwYb3cfbbrPWucTRu3SC5y/CF/uTRXBp4Srro
	 ZGiF9exLgCBgjKOndMpZqmENQWVNOgYbuYQfwQ36Y1/bvoSjpVHMYhXumkDKHi2JPdWf/
	 FsIux2eijCq287nkRhWuVGBgXEBAfnZZZXVJ0bfLlk6bY0fgD/eSG4eM5H7T7AOFHCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796724889;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rTkCViTCMmPo9i1+2Pb6B8PRfZEQiyWSL/dIyWzpVgY=;
	b=xS2qfUNDQ5bTbys6i1mt5rPti+Vi7/d6uny5HzjdVds/FTjg1HyYaz8ZzJON7wWUWiyG
	 Rg/hubpLtpT1ZaSyGuZvrg7ej1Z9KtZKHkoMwidVxRSgWM9Tf1ejktbio23gellxl7xlg
	 elJ6Ky+5RlcYELCBWcK4+iaJ59qGNKwQGjoeGbvehJtKY6qfzdSSoD51ZMz+GgBIwo+4R
	 Czdbj2AoBUZK6gmpO8XnnaGphh93euVPDxxi3ZR43WXLJ1Mw2V3p/iwUkx/u9YfFRXeeO
	 C/QI3JCS9UyyretBJJtMAw0mIY8iP3ZbSRpeGDziX4INmUCRU2HXI9eQztYktkgosTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B7BA1F0092B;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724889;
	bh=rTkCViTCMmPo9i1+2Pb6B8PRfZEQiyWSL/dIyWzpVgY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NG9RxaEPIjfHmAn+RszRl35V3Bju3ispEWbt0UEZ5o6o4yXWrpFEJ1cPkFgafV7zd
	 VTktR7fOrpZGtm1b1KFxeTddrQt/7IsYXl0/XyjediKFL/rfqH0LJ1eqbRs+TSMPiU
	 x9Q0B/TSscTPi0ANNYymR0Dq4Qk52NMOtPGnN4CMRKE74T33r5920m/LcMrNzEw4x1
	 wifyB/Nf28/81C/67jGofqFUK2yGLuDAsrfa0aW8Q6RFmu9sXqwhHE1C572TOML8Pe
	 2Iqd7C4N72iUpOgGr+mAfNYaUW/j25+4vv/sNxFu1V+z7R42VhVe+9vVQqQ3lXUuN+
	 Tmubnb1qFB5vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C862751284;
	Tue,  8 Dec 2026 10:14:47 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Subject: [PATCH v3 0/5] rust: wmi: add ACPI WMI bus abstractions
Date: Tue, 08 Dec 2026 18:13:38 +0800
Message-Id: <20261208-rust-wmi-v3-0-d9a4439612ed@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02N0Q6CIBhGX8VxHQ2wML3qPVoXgD/6t9QGSjXnu
 wfWlpdn+875ZuLBIXhSZTNxENDj0EfIdxkxreoboFhHJoIJyTkvqZv8SJ8dUiM1A2ahLFRB4vz
 hwOJrTV2uX/aTvoEZk58WLfpxcO/1K/C0+2WF+GcDp4zKPH7VJZzEwZybTuF9b4aOpGwQW7HYi
 CKKR22VVbqWSsJWXJblA7sC/eXrAAAA
X-Change-ID: 20261119-rust-wmi-c6b0e0fe97a7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724886; l=3318;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=QMRpJGD5pNNaKByD8Z0yL662SzCpgxxzgbYNkC5+gDo=;
 b=xubF17RSrfCrC9xdSELkztzTj20Ep8XFyxUYIMudZOIXDzhd8koFX5nkncUbqI09C+Meiet5c
 vs7iCpuxcxAAY5xxVQooOG8xqF4JB+EH3DlEbDNf0gwc10RI7ltrcx5
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com

This is the latest update to the buffer-API based WMI bus Rust
abstractions series.

This is the bare minimum functionality needed to support an in-tree user,
a Clevo laptop keyboard backlight driver [1] (note, the driver has two
other dependencies).

[1] https://lore.kernel.org/all/20261122-clevo-laptop-v1-0-881debf4d4b0@gmail.com/

What's covered is driver probe, registration and unregistration, device
id table, and a safe implementation of `wmidev_invoke_method` that
returns an owned RAII buffer.

Open question for R4L reviewers:
The C subsystem essentially implements it's own KBox<[u8]> which I have
wrapped in an RAII guard (`wmi::Buffer`) in patch 5. From what I can
see, it can be a bit of a safety minefield to construct a regular Box
from a C type (see
https://doc.rust-lang.org/std/boxed/index.html#memory-layout).
However, it would make the API a little nicer to use KBox instead so
would be keen to get your thoughts on whether this is sound. Myself and
Armin were comfortable with the Buffer type otherwise.

---
Changes in v3:
- Set probe_type to `PROBE_PREFER_ASYNCHRONOUS` (Armin Wolf).
- Remove redundant check for length 0 in buffer deref, and document
  invariant in C core (Armin Wolf).
- Make commit messages more concise, based on feedback from Ilpo on my
  driver submission.
- Added usage notes for Driver trait.
- Rebased onto v7.4-rc6.
- Link to v2: https://patch.msgid.link/20261127-rust-wmi-v2-0-5bfafabd6a6e@gmail.com

Changes in v2:
- Add inline annotations (Sashiko)
- Add / standardise `// INVARIANT:` documentation (Sashiko).
- Additional comments documenting device construction state, expand
  abbreviation in module documentation, and fix typos.
- Rebased onto v7.4-rc4.
- Link to v1: https://patch.msgid.link/20261122-rust-wmi-v1-0-63111d9e824c@gmail.com

To: Armin Wolf <W_Armin@gmx.de>
To: Miguel Ojeda <ojeda@kernel.org>
To: Boqun Feng <boqun@kernel.org>
To: Gary Guo <gary@garyguo.net>
To: Björn Roy Baron <bjorn3_gh@protonmail.com>
To: Benno Lossin <lossin@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
To: Trevor Gross <tmgross@umich.edu>
To: Danilo Krummrich <dakr@kernel.org>
To: Daniel Almeida <daniel.almeida@collabora.com>
To: Tamir Duberstein <tamird@kernel.org>
To: Alexandre Courbot <acourbot@nvidia.com>
To: Onur Özkan <work@onurozkan.dev>
Cc: platform-driver-x86@vger.kernel.org
Cc: rust-for-linux@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Nick Dowsett (5):
      platform/wmi: document ZERO_SIZE_PTR for empty output buffers
      rust: wmi: add basic WMI device abstraction
      rust: wmi: add DeviceId and wmi_device_table! macro
      rust: wmi: add Driver trait, Adapter and implement RegistrationOps
      rust: wmi: add Buffer and Device::invoke_method()

 MAINTAINERS                     |   1 +
 drivers/platform/wmi/core.c     |  11 +-
 rust/bindings/bindings_helper.h |   1 +
 rust/kernel/lib.rs              |   2 +
 rust/kernel/wmi.rs              | 387 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 398 insertions(+), 4 deletions(-)
---
base-commit: 6d79e18b09bfd3875bfba4d8988f939e1fa6751e
change-id: 20261119-rust-wmi-c6b0e0fe97a7

Best regards,
--  
Nick Dowsett <nick42d@gmail.com>


