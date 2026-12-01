Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122320;
	b=Z+vzxmoA0X2n/ywMSTONgvrmyhFJwx/qRXTXsJR3l7Dh6rZzT1HgQRlDkZwKZLx7o1Zu
	 PVbwYClUnoNigC8y1KQcEn6eDrieCIpQ0YZKD+6KSRKlCsoCn0jv7jLVx5VqfBowSArBE
	 cOUdS42nn3KZQL0AKqoive+gTeipij54Yp8bJLFTDz9/Fc7bErCyz+Cx2raaVAjQKnQfi
	 b7bmv8iOfKvQcz/PS4AyLr0x3l+4aVj3WJnOgAGw6R4rbO7V5+edxGpu7na4olmo+hYcw
	 UFW7LPf6UKqj0KnCFytWf+nP+f+KjjlOmJHsYK7VMbr7+D817yAwpG/r7hBS/r9G5eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
	b=3Ho0xHa+fYuGR/OPXSVN1tC0i/RHX5Cm0BjoszAMYNG2axyfvRXPbqPxt6uwaDZmGkh3
	 0AoXrPdj+Lu3NEUQyc70ZHgXL3iClCrWWq6i1ZzbS5pROVcuvqtw0uMZWFuEGwcOblnNX
	 KwlGTLaAhBKA7fEjN8bCLLMpFx1QrcgCRF6pVbr+LMUK+MU/jUeMITVXxnNZwBD/d61El
	 ELmxVwa95QjWM4VHkAp6fB4FV/YluUpS95RoGOHp3lnpYSguwTieBFomrILcdwmHS8TXh
	 KKaDrLq9ckO/1LUw6/JVCT2q/S9IwSUQRHNtdObFvvvxnklwecBodJ4xBHntXNnxXZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4B9606A327
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 10:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4af81963f35so8208653b6e.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 02:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122319; cv=none;
        d=google.com; s=arc-20260327;
        b=kIO8cz8XNzlZuLIz03Y89WGca7LlK1dKig7aTx9vrLL9412gNQnB7n+NCNGzr0NQpD
         eEfJ2Xtl12+EKFXyD/j/nS3gmoO0gAAboRMOUurkEvhnJX490WDtBj5sLdReDN5IWGEi
         PwOInZLi1FO1DXlWrZFKN0TbSFRL4VInPaRlqOL45Hof8PLrls9ph3omfnCO14dYSLEq
         ku0ur7Pflxdu25+55eR3mh1wHpUQTuVs0835D28dHnCtQVG5pSNtfDaW+gETPfluRFU6
         6r+qA4q1okExr+j49VVpxxIzqJdP4HnJ4l7DjxJuCxNXJtGqkeSx0A3yMi1m81J6nC+O
         7nxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        fh=83LRsrgxFbW9Lsri86UfXYXO17mFU0qUCY4dxJnSX+E=;
        b=KRFLiUpATcWJ1lnip4X/FsY33eGI6SsJ0EPFzBbc1NMfbbauksoPwMh+E7FGqu0Yub
         Q2+eAqzoCn/T1xO7X2r8hUksBOroJH+vTUZtnyOimsEKC5rpRe6fRHl/I4asbaKd/VWO
         FMxuhi98WEKtPX262xIZbJpRMDw/aWbkNvzz9+Jx07xDw307xOPS8DQnKeU+alJzCI+p
         srD38Tk8KxM0Q6Xp80NgkApYEzMUZxKL/zcuNU3RoKUsmZVf7J1QSGfyYHZo2pso/kZk
         idvNByiu7D+p59pPxCZjWSg1xDRbFWf4/NgulIzyRPC5SRXWs0Nar5KOQwllsxSsjEen
         8qrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122319; x=1796727119; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=RXLFszeOJFN7ws8RqTRZC9ocsdjOoTRu2bFevEohamiXNRRsbdfN29tMdvyQpnKizH
         lbwTuSyhxPt6kSF0WgOcw06XXj/1bGyZ0PV5erLsz8wKuKkVxvOPNyj8OrIofCDvUNbe
         TJHScfAZtdnfWwKZsNcbH1L5UZ0kF/e8gNFuhErKlh3ziPTf77KUX5hwCrmNP/McKpU4
         prs0vgcJ92rH28nqpCbB6qOI52Zgzqv94cSKmvK4F05fFpCXEfu2nHDFXG4ky+wLpIan
         RPvPDmw42ZYq01FJ9s9hayHb2AbjcFiyD06jA/h+fqoBQxSsy33OX5Bo9Tm7JgjJN8o5
         Lujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122319; x=1796727119;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=CnK/5OAyB4SFVYOQoSflBJUbl1Sf3yRMYEzhanuM+q+opr17pfVbPpIG0dfDKC4CSW
         +t5d68P8u37AWUVLVezzFWOCj7KCWdVV5SmrVVHopMo93zV25XTUHXA+Jgu42uIwsO2b
         cFPKc2pGHAC5y60LWfbkrk3pb2OSl2Py9ar/PVa1D6XkF37X6OXM8pjnuPU0c0XPcM6E
         wZb0Y2K3+jmy3QaBg+EbWRb7Ru8sKOeTLgbst3P59L/Hz0OK6+t4GyfujRGYJySBn5BN
         eyk5h45K2QQRVLZ0SwzY/Tyyl5AJHnohmFL+N8OBF1QiCFdJAUeXgoJK+2EtlLLK4FPR
         zi1g==
X-Forwarded-Encrypted: i=1; AL+hErHNlmFl8G/wXMTlNbQVA5zotmFKdWuK2gzE22/GYbJWLc5o2mSVkugE0+kEW0Md+EYsV+iYAkZM8rAYuHR6FXfNkZrq@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hc6rufHaNqoaziE55NLnZTaVK6OVsfLQplBWBB+j7QSPMSW+J
	whEOr7iB5W6Ih+o9zYa8OdqECMAhQwKaq6bO/CMbCsOCjSyxPMSOEQrIE0mYuZWBy6X73343ibE
	tG6vddLzzq8LZcviR098Xw1ghQmonYmo=
X-Gm-Gg: AZFdTZd4jgQcFqLPOJYmKGqekJGiZYudmSB7D+Xs3qjoOKW/K0NmA0Yq581XBucvcw1
	TajqYq/yu1YvoXQGjHzuz9jocGSTW3l2VNyRTqrRlj8x1af1JWGr6ZyhVbgESnSKVZf8/z9nZ7E
	ZJPkHWLQIL7gRGYkOzkMCSCb5g2z4YdAggqzO7UtNesMWjJePc57GCa+Q8l7o4/sbYo0TMWKOsv
	/Skx0dJknfeVhqfEh4W6/zho+LIz8POBbuR8ZRr7W6PYCN2sqQTFshUa93LMgDsJIeQbK70bUzW
	9+6Eyd9iCTGFL5geQQXaV/oMBUC/bz0PrNKGE9u3AYkZZpppWK17lHUKThY5IcJ4ED7J5pu2yuz
	wZ0gM6Yo+UUzMWa+1TUsMMSRXKF67hDzAuu3u97tYOEw0zmd3/pnIUFo4LnieNTfr3g==
X-Received: by 2002:a05:6808:3193:b0:4cb:f21c:a794 with SMTP id
 5614622812f47-57a0ac257d3mr39795770b6e.28.1796122318680; Tue, 01 Dec 2026
 02:51:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 05:51:56 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:51:44 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lee Youngjoon <getfeus@gmail.com>
Date: Tue, 1 Dec 2026 05:51:56 -0500
X-Gm-Features: Aa3M54pivJnHO7ePPmprNgaqqP3t_iOPvscedcgBJjkIt5ez7U0HqvnY6aG6R98
Message-ID: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Subject: [PATCH v3 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The Huawei MateBook E Go EC reports connector changes (0x21) and USB
port updates (0x22) on the same threaded IRQ. A failed port-register
read can cause an empty acknowledgment. Waiting for a USB event inside
the connector callback also blocks the IRQ thread that delivers it.

Pengyu pointed out that the proposed EC acknowledgment fix used a fixed
port count while the UCSI driver read the count from the EC. In v3 the
UCSI driver validates the initial D3 count against the register layout
and uses it to select the port. The parent writes the resulting mask
to D2. This uses the existing D3 read and preserves the zero-mask
acknowledgment for a genuine empty USB update.

Patch 1 replaces the PAN ACK patch in the platform series [1] as well
as patch 1 of the previous USB series [2]. Please drop the earlier
PAN ACK patch if taking this version. The separate short-I2C-transfer
fix [3] is still needed and applies independently. Both in-tree users
and the EC helper change together in patch 1. Patch 2 retains the
two-second deferred recheck for each connector.

Changes since v2:
- Derive the active port count from D3. Use a single byte stride to
  bound that count and index the port data.
- Construct the ACK mask in the UCSI driver and pass it to the EC
  writer. The EC driver no longer needs a connector index or sentinel.
- Rebase onto usb-next. Keep both patches marked for stable.

I cross-built the arm64 Image and modules at each commit. To exercise
the firmware interface without reconnecting a cable, the host test
supplies D3 replies at the I2C boundary and records the actual D2
frames. For a one-port reply, mask 0x02 produces no D2 write. For a
two-port reply, mask 0x02 acknowledges the second port. A real event
with mask zero writes zero, while a timed-out recheck with no matching
update sends nothing. The tests also cover changing port counts and
pending timeout work. The short-transfer case was tested separately
with [3] applied. I have not run this revision on hardware.

OpenAI Codex assisted with source inspection, implementation, the mock
tests and drafting this series.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/
[2] https://lore.kernel.org/r/CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com/
[3] https://lore.kernel.org/r/CA+m4KrCviR01-RnsX2RkaCUr_iXHbQjObtdiUmRfZm8ooOGWYg@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 147 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 97 insertions(+), 70 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
