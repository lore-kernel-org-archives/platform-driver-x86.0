Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925582;
	b=EHg2SYwc4N5ah1loQZ8gAW0eQz7JW0XSeqhX2g0WRbHnsO1fjFvi07tD8UvEdP5B29KG
	 XYxDkC2/2r5bO17QrFMuxeH5R2hJHzPsbh+AnlvzS7Fc1MklIRmgxmOJELFIRgTW2bMJC
	 GtpJrz+i2saLz2WXmW0dmbkDBtVhI17NXxigC4Ac9c2c3D13lCbmHgI/W0YvMD91UHDpX
	 fNVZht16aV91EMRhRNqll90JgMbUNBQ07dkSblBVyXCAIuEZNr/AoXczwMck05KafDfDJ
	 dE1vCe3U0tLtGyQu1nL9Je1iQq8GJxUlsDIbwawfQyZPJ5Dbxdj9cbEASo03Y1X2A4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925582;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R7RDLxT8grDsM5TubaD9FWHaZ3Pb3P72lTBLaa/jDgg=;
	b=H8DMBbMmvqHon2bWlp7edQXFz+qgNcltY7BePhuF6G/qRUCrTuprwfrb+73fbYTEUsGC
	 3fyR8nWZEHiNKFdQCKlrCHIdlsLOULFcu6pxp7u9LOuIMPKfm45gxV0ux8sYrIpK5T3q2
	 hexjMnlt8VVbvWQnqsNREJjVOCR4a+1rblpZf0xyIBiYYzxVC2OIydP9k2QZmzSBTReqa
	 42hmfpIbqHkQdtVgFXgDi3HH/e1VQR9a7CLI3nNS5Zuzfndak12fG2+qZpXUF4y7K7wBi
	 +hE/9Ly8R8hLyh5tCZWQsoqXlf9jdeSEYRCVKbapnKRmUmJvkOIJfn8ZO4F2pd8uz6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JUnwSpN6;
	arc=none smtp.remote-ip=95.215.58.250
Received: from mta1.migadu.com (out-250.mta1.migadu.com [95.215.58.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEF760A2622
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 17:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEF760A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JUnwSpN6
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=20mhnqFcjxuK3aQvbRhaf1lAftJirzg2YJQ2zCAKp9Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796925580; v=1; x=1797530380;
 b=JUnwSpN64LNu2+eFBVWJx5GWHoU5wCobw/dD93o23uwPhEDsP8IOUgAX8O66HKrdHtD+zYhC
 lRsEq2DND7W5KXakHMzykV4itDvxLH8Eo4tY/UuH8ISMdifwLC5tn1kqbgLMHvTX2szrBLMl3tv
 wyy+hZHyaS/TphkuPNR5hrMI=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f43996277c309e9f;
	Thu, 10 Dec 2026 17:59:25 +0000
X-Mizu-Trace-ID: f43996277c309e9f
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
Subject: [PATCH v17 19/19] MAINTAINERS: add maintainer for the ASUS HID driver
Date: Thu, 10 Dec 2026 17:58:58 +0000
Message-ID: <20261210175858.68422-20-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210175858.68422-1-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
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
index 8eaabe2747c5..3db68f13f347 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4316,6 +4316,13 @@ L:	linux-hwmon@vger.kernel.org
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

