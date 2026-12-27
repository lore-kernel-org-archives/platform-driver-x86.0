Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409045;
	b=in3Vt/Prjv0shjtvrjuGd33eUTKx7UoLvcuUJ6++ChuQGFMNVg02k0I/2lHnAFgE4xKv
	 401+Hqz+0vTk/WoZJDmeOtIyHJRAJIETs/Rs3lBMOT1NghphgMH3T4opOWYG+yC3FLirF
	 8hkZPaNXlNqC4zKEU3j1dqN4fSWyBhqVIi/RttWjRSRVEYZbUT7ktw9hKKAqLNWeNt1Lm
	 eOa0GGe02VYClFzBG+vDc5brIKHXMsyf4zNGwKl4K1chrPl4JQCeT1A0EX5MqyNnxV26j
	 29JdiRWKsINUzoNQV665OL+6B/bmxPd2e1rI45ph0cxbQUx5JZH8PUPFedmhyattxkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409045;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RI1BuKwesEZSXBR5oR2Lk4aPy7kxq0YTqGB/JsCQIbI=;
	b=5fZjHRxfaFn5PHOHaas/1dSuiIM8TO+qAz+8Px9nfUDxkbQLWMNfuqoCTg+mIICEsmpa
	 +69zzvj2Smw9ogPcZoCrvkmNO5/HCjNSxGLIh9LOlE3NTvLqzwEaYJXkTwmrmT1dglzoo
	 iZ5mc6Uryf7XaUCnEppPKhlgh1rcljYwMFmzqR6QbaPuOkF4O57mTWxU4w2t5mu1YngKK
	 xT1qcooE0i/iZW25tHo/JPolmCI8Ro/JqNocZXf8LlcXDISpLjiqiTmvkliN1XpiMamNH
	 GIDrrmEdZzLbtc0epzcbug2atthRl/57tRyA0IIgHsmtMT+hhwhCi2jI0K0vFl+VK8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKp4WLXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3D3606A32C
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 22:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKp4WLXy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798409045;
	b=ywrUAlBYKNQuCDWVKkwLqO+RaGXXjOfia4l4F+dOBwT3Bm6xTzPikJk5AaGHtUc/klip
	 sXAPgsBgC3DRY58i0IGEwPQxhvufb+8afuSFWTd1O0VwHl0Y9aWPsQz9qauzyLUtG1yu2
	 sNKN+CUZAjMq0jrQibrX7hbLxpW1DA39CqZ5FSe9IxEnTrDs0FtjziivYCDmb+gMybj06
	 jHg9U/Zo+YMPkSzONXHv1dO3A/79JcxADp7t54EfqRHUtHFufxOeZaF3wQx0OCwgljBT/
	 1/1LRNW8tIfZcxT+7sBuVtU+jI15sUNHCa84ONRZGXgr7kY94AIkLZcP0reAjukFJCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798409045;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RI1BuKwesEZSXBR5oR2Lk4aPy7kxq0YTqGB/JsCQIbI=;
	b=vJiRUVuf5/B99ZvkMg8vSsvAeH4CTw42z+LuCoayn6gpWFhfBi+fmKXgti77XiCSKIN+
	 LZ3tEnhL6xJEwOUIzOsfCxddCi58BNmKYfKKsMJI0K1gAh9zianvs0ayC+ZceYMBcAXQL
	 QLLUdo9XVh7z02a41xzJyspt8JyvFFuRbIlhfbPE2Apuox8zJ9PlPoe1GR+v3vPvCMKze
	 JEeillm7CFsR4+8W9Ka726vuZxiSR6kOOWvAT5rrAkwJiyuiN5D3vL4mLvQ2r2KNOJfn0
	 PDkTFix85xQ9oI0jy4pbgIW+R/AuFReajSKhYVuwrhKrAdGFEXIjkw/f/gLzcBqcUvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C4811F000DA;
	Sun, 27 Dec 2026 22:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409044;
	bh=RI1BuKwesEZSXBR5oR2Lk4aPy7kxq0YTqGB/JsCQIbI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lKp4WLXyxapdNQ65NLXvK6vE8ibic0UL/IZYUFEd+l74uVcnyO9nncy/v7lNtV/af
	 RSf0yi/IzGiGnold9ZvNjHK3/L++LGKp6tWEfdDW/XXO2wAQll5lIiEyg8Ubr1Mm6h
	 /gJsFszyDQA1vPjuH2BWdUUlFmnlSHYYGMTdtVApUJsNiz+/o7fhc1v1DJLg0umTPZ
	 z5S/N07HBFux7PBOpRcKT+ZNnrCjqn5YmxK84wUMIz5gnxW2b0ErEdgcX8u7XKa0jK
	 V4mEHBbehRpFQf6Ep46O4kB3G4a9AtEY2e9iYIugRVP/N/Xeobmms/9OPVVnROqi0H
	 GuoNIu17jJBNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC654581EC;
	Sun, 27 Dec 2026 22:04:03 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 27 Dec 2026 22:04:03 +0000
Subject: [PATCH 1/4] platform/asus: asus-nb-wmi: Ignore XG Mobile events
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
Message-Id: <20261227-asus-wmi-egpu-notify-v1-1-9ff6ad3a6f91@hsal.es>
References: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
In-Reply-To: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1744; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=wdlHL1Dh77dSjh6IyOIS1gCz8z4JlX6nTiQo5Xqu2OM=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsg27g703KAt+vfjns5+hsW6frMixgwzrPVpPGtvtf
 V+4cUpHomJHKQuDGBeDrJgii+4NTwaWiZNn5hQ9XwIzh5UJZAgDF6cATOSUDCPDh/O6CY1fJuvK
 N9jFB55v2Xv1xpVNqU84N8bNYRb7+/W7F8M/S4HnlV/3WF+a9IDD7PG/Mq2gjkyrCs5uqdT1Zaf
 lDyzlBwDdxUp1
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

The ASUS ROG Flow X13 GV301QH sends WMI events when the state of its XG
Mobile connector changes, and when the GPU behind it is ejected. The keymap
has no entries for them, so asus-wmi logs lines like

  asus_wmi: Unknown key code 0xba

and reports KEY_UNKNOWN, though nobody pressed a key

In that laptop's DSDT, 0xB9, 0xBA and 0xBB are about the connector. 0xBE
asks the OS to eject the GPU, 0xC2 says it is ejected and 0xBC that the
eject took more than 20 seconds

Ignore them, like the external display notification 0xC0

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/platform/asus/asus-nb-wmi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
index 756e3ab23d3a5..3901bcbaa094d 100644
--- a/drivers/platform/asus/asus-nb-wmi.c
+++ b/drivers/platform/asus/asus-nb-wmi.c
@@ -721,7 +721,13 @@ static const struct key_entry asus_nb_wmi_keymap[] = {
 	{ KE_KEY, 0xAE, { KEY_FN_F5 } }, /* Fn+F5 fan mode on 2020+ */
 	{ KE_KEY, 0xB3, { KEY_PROG4 } }, /* AURA */
 	{ KE_KEY, 0xB5, { KEY_CALC } },
+	{ KE_IGNORE, 0xB9, }, /* XG Mobile plug/unplug notification */
+	{ KE_IGNORE, 0xBA, }, /* XG Mobile connect/disconnect notification */
+	{ KE_IGNORE, 0xBB, }, /* XG Mobile notification */
+	{ KE_IGNORE, 0xBC, }, /* GPU eject timeout notification */
+	{ KE_IGNORE, 0xBE, }, /* GPU eject request notification */
 	{ KE_IGNORE, 0xC0, }, /* External display connect/disconnect notification */
+	{ KE_IGNORE, 0xC2, }, /* GPU eject done notification */
 	{ KE_KEY, 0xC4, { KEY_KBDILLUMUP } },
 	{ KE_KEY, 0xC5, { KEY_KBDILLUMDOWN } },
 	{ KE_KEY, 0xCA, { KEY_F13 } }, /* Noise cancelling on Expertbook B9 */

-- 
2.56.1


