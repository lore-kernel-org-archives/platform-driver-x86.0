Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603203;
	b=0O8Z0nRSXkPQkbKy9gITbPH0qNV/E+p6/Pe89AHBlYxk7qiD9tPC+MfEKHV3GHod9Lg/
	 IbhjreG4B+DiBk2I7ku02qA978wJbA5WZGDwXMh0XLk4z7NsqS+sG3xgJufTJCpbCsXgA
	 XxHyychojEztEdk2ASFylKsjKwn0O+ZTl9kAhQuBaA0EO/hk2is/E1DiXB/ur9ohlwMBz
	 H0Q1qMK4UFfFCZWO8MtohniZN9aQ5XOmrjTJ84G0poQnWXbgCruBAtf+wVPG1J8Tw+D3P
	 YlRUnYGvd2gnhCqEjkiE9kglYuMNkR6dwnXQJ0RyYIRysBg824X4yk3E2wS6DUFg//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603203;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2+27kkFouEPfgsaIVBmVoA2ZCuoOdLTEhAMO8FehEmE=;
	b=grorLcqfthYV+UsiPpqezSFPAhQjXsHxYHJL3KA7nJ3rQUG63UDepSsxpjtJ5/2UN3yB
	 8mntRhGHY9jlombES94wvTQ9VW72Pz/VOOoZSUXuDQQ5MIQphRJWjAGmwTwWj1kEEE8HI
	 giCV6TU3lREEViVplFYhs5sUiB2OZBkRVigwgcMVI9Rc+BxEdmQnQZ6oILDwLRtOSQPpY
	 EQuRn+0SSiymGshblIfkr45k9lZjDiFwTFigJspoCuOmu6cWyCuKGbQOdr3uJmkSpB8Eo
	 b7FhYAyz1x+bWUSHwe4ZgUX9ol2xrbfyEweEUvh7lCeSkxPZa89qCKjujrSaBaqsG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ONVcSuW0;
	arc=none smtp.remote-ip=91.218.175.244
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F0A606A680
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 14:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F0A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ONVcSuW0
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6aLpVG5DJfcCtkQo0YMG2D42IrCh20zpZziGVPiFwc0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797603201; v=1; x=1798208001;
 b=ONVcSuW0xPKalJbES4G87/trd4BeTW8XQohliKS2T4DBDsr3GbMirVOLy1FoGRWmr/9v4mc9
 nOd0xtNkxx57gEFz1QIMv+/7FzaBbQ/hWi9KxdHQ2be4lJmNNgWyLcPEc3piZaUn0J98Gd3hAPk
 f8BuDP//qSjdFOYZ5h9pM+44=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3c0cc84115d4bd52;
	Fri, 18 Dec 2026 14:13:20 +0000
X-Mizu-Trace-ID: 3c0cc84115d4bd52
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
Subject: [PATCH v20 20/20] MAINTAINERS: add maintainer for the ASUS HID driver
Date: Fri, 18 Dec 2026 14:11:59 +0000
Message-ID: <20261218141159.123734-21-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218141159.123734-1-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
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
index 08f70fe7acaa..e7535258a60e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4329,6 +4329,13 @@ L:	linux-hwmon@vger.kernel.org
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

