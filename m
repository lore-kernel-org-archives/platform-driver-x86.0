Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732656;
	b=AP+ed3p6BXsgfZxPRIKVputioaE3SlTfxnEdBeKrPt+yUYe5yWt2HbNpR9vP1ShcUgFx
	 TeUC0YP8IiqUl+I+aOakY//Cyc5qe1d1mC2I2CWRwHlgtj5yz5XmNJlNUuZfdx2iU6j9N
	 HRFzHF/3emIns8ZSAOroLmRQIlismWWsZ1tDtEpS0+LqY/Xsh+XOiapJuXKexJnuoJxdE
	 ZTJolvoYrnPK8gxLOSBqwroUSaQGHWeIUrEXn3QkNopuNqHhBpWCEqlNrDXJmj0yGbUq+
	 SocRX2Zrx9ZHHt3gqGWoGbjloTP69rfUg1ONvKVXBxuxhMNnJ7Y8Fl6dQpHgQAeDGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nTSH9U9oU8SxPT0NSZbhDLip3qgizu9JytRr6x4ky9M=;
	b=pVWXuD7oc6V3jGGix1ZyrpUuhk5eDDIGqK7R1TKLY/TmyKJiNrMCtZKX0+itQ6RudPPW
	 yl4dYWfRWczW4fq+ctNsWNVdeT2zsAXS0dk3Q6HELhbhbrNnsOU1pbyC9djKhR5ykWtS8
	 cN6LQGlGLlNleFtr5m/xcdTRLUwmsW/c8sMGR3fFryINCZNpY3YX3AcKQc5FSQMBldpP/
	 hYXxK5j6Peo8xyqUj+3Aza6/MPQUQ/92WTIpjz5HcCF3lBa9+BsvQjltS10IOxttbxHTM
	 jYJzeQ9ZcEE7pfEkhsERdGY6XGXhLJRfm/jpqa9rFDZOeCZj9S5nYvYX32kujRZXZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrn5MawZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E12606A32F;
	Tue,  8 Dec 2026 12:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrn5MawZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 826A41F00936;
	Tue,  8 Dec 2026 12:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732656;
	bh=nTSH9U9oU8SxPT0NSZbhDLip3qgizu9JytRr6x4ky9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mrn5MawZR7KwuTj+NCT5kGV6fr6QFlG3Hm8m0jcevbxZpjczT2aEtDIyQkZ1kjn3g
	 WC12wPz5Ge7H9d6h9q/wURv41KW6Bz1qRewfQ7OiE7DoLtUZeL5B2QX+Xj20CY+Odl
	 r5YZB2ziQJLYJDsXv/3LxX+WpIodd6BDDPPrEqkyNBLlpt5C1ITwXxmNBVz1KBhqTB
	 InRA5OfhRxFm7wzU2zbKIsT3IicV2meRqxZSzpixv5qYn9EokXRcTp8/3H5S2QDnnA
	 +ifFzfvzI2DYKlpCc7bJ65cAq6AZamYDRpsk1w5PLMqBOVA01GBSqGOwGAqSE9Q70d
	 21n0U3GQEWZog==
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Xi Pardee <xi.pardee@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: tzungbi@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tfiga@chromium.org,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH v5 1/3] clocksource: acpi_pm: Add stubs for suspend/resume callback helpers
Date: Tue,  8 Dec 2026 12:22:16 +0000
Message-ID: <20261208122218.1180301-2-tzungbi@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208122218.1180301-1-tzungbi@kernel.org>
References: <20261208122218.1180301-1-tzungbi@kernel.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 56bd72e9cd82 ("clocksource: acpi_pm: Add external callback for
suspend/resume") declared acpi_pmtmr_register_suspend_resume_callback()
and acpi_pmtmr_unregister_suspend_resume_callback() only under
CONFIG_X86_PM_TIMER.

Provide static inline stubs in the #else branch so callers can guard
registration with IS_ENABLED(CONFIG_X86_PM_TIMER).

Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
---
v5:
- No changes.

v4: https://lore.kernel.org/all/20261119030117.3943303-2-tzungbi@kernel.org
- New to the series.
---
 include/linux/acpi_pmtmr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/acpi_pmtmr.h b/include/linux/acpi_pmtmr.h
index cceed294d0b5..94ddc04fe3f1 100644
--- a/include/linux/acpi_pmtmr.h
+++ b/include/linux/acpi_pmtmr.h
@@ -48,6 +48,11 @@ static inline u32 acpi_pm_read_early(void)
 	return 0;
 }
 
+static inline void acpi_pmtmr_register_suspend_resume_callback(void (*cb)(void *data, bool suspend),
+							       void *data) {}
+
+static inline void acpi_pmtmr_unregister_suspend_resume_callback(void) {}
+
 #endif
 
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog

