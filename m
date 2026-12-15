Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303088;
	b=HwiGURcJGEhXkm1OB3L2LMBc15uGRgydkNbHv7X0VUd/FdjTvaRaT7tljMUu4mh8Bn33
	 mU8ORqaG1hB7AGoDVaF2aAKt4YJwi5bLWGXpb2OKg6vfpbRyAIcwzrmxeETU+vXAujiBW
	 qVMomjE4ZzPGq3oJGSZzoPKiM0up0TEIvX9S9ecRquW0LzJ6ZZlogFIjOJqZX66tj9j9V
	 sWbqVSuR0BVSN2yVn9xSHI1kvo+kh5yG8UxBFIXtjLmbEvPRppm0y67776uWKisK+vFzz
	 YcQEZLMeVyjLZ4ueoHHVNlYYD+UepTTyzUty5BVZvX/qOkJG5a0U96Gbsi+0NCRrQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303088;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/X+Sf7sRcDUMbgyTFAKTr7r3Nj2n5++gegzShY4H4UM=;
	b=t96ASOZN6hxo6/0PkHiL1yP9SpGgiYNgZpvYb0je/8MOXzfJ2fxaqBCkkhHHp/I0vkOG
	 k32eU9VnDPc2xRvZobO+RQD8aX/r/3yegVfQHXobasboWpFnxqCulsahjxT1tvL9kxZUx
	 OxNfmp+w/+XAqr0HCgIN7UxWkv4lElMQFVCMKKZDIzZiOdPAU6VZQd7pWbTML0YLGOqt2
	 qPwOTTaWbSQ2GyV9mZ8Q2WlMTBccZKger48nzZMo7jI1f803qH5jf3wtXbLThxHVaYTfq
	 zSGf6EqGsMIUvT0Z+8SFErM2KEqHC6mVmJuM7x8St74yk/9gGRYDjLzwT6b5deNCs8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DGJFzaBm;
	arc=none smtp.remote-ip=95.215.58.247
Received: from mta1.migadu.com (out-247.mta1.migadu.com [95.215.58.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4D060A2601
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 02:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4D060A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DGJFzaBm
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qi12q9E/gSscmKh+jRIYEu2vr5INqzZssRSGVbsGgs0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303085; v=1; x=1797907885;
 b=DGJFzaBm1q56N6FcdXg3JlhKo2dMew+b63iZvO1BEwXk+Gc6aA18Dvcydwz+9S5k5ypnfY8T
 09xoXj4nJTzgj9/6tSIV/ynMKlhCPEBworJkQMWbPDnD9AFOh55U+/Z9kMInNIHKcTwh8azZLBe
 MReYtp/BHq+/7nd8ZeLZZenM=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 03601271bae47ff9;
	Tue, 15 Dec 2026 02:51:18 +0000
X-Mizu-Trace-ID: 03601271bae47ff9
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v19 20/20] MAINTAINERS: add maintainer for the ASUS HID driver
Date: Tue, 15 Dec 2026 02:50:46 +0000
Message-ID: <20261215025046.275202-21-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215025046.275202-1-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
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

I already maintain the ASUS drivers in platform/x86, know these
devices well, have contributed in reviewing and bugfixing and have a
lot more work pending so I volunteer on helping making this driver
better: give hid-asus.c and its sysfs ABI file a dedicated entry
and list me as its maintainer.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 20f89db25d5d..00b8913a79d6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4318,6 +4318,13 @@ L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	drivers/hwmon/asus-ec-sensors.c
 
+ASUS HID DRIVER
+M:	Denis Benato <denis.benato@linux.dev>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/ABI/testing/sysfs-driver-hid-asus
+F:	drivers/hid/hid-asus.c
+
 ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS DRIVERS
 M:	Corentin Chary <corentin.chary@gmail.com>
 M:	Luke D. Jones <luke@ljones.dev>
-- 
2.47.3

