Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.81.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459806;
	b=n7GmH+TjBG0U3AOWAAoeTnuUiUiLKqWtti3nShosasUTsS6OVOs6KJXUUkLtF6EYlqAU
	 IusHXZH4Jup+KyMV41+BiUIQ5RJTqiVptl3OHSCC4WTw+W7/nhyje1wzVWl+nGheSZ80U
	 s4VeNONfwhLx0ASz/uJPBRU+O3UaicZnJhN5U+So3tJ128TCfaZ7GmAGhzwVyTEAR3yTq
	 kYAszkmpaPwSZ2D5NgWYLP1tEBO1WMR6YeWBd8pPQoF72dIGALtBsiVL+PxrGGXzrahVF
	 YjEuFWAvrbv0BluVvJ8HO2fz8W42OEH7HKMdB+Fa+kVaywfJzd26R54PifsvKlh8olg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459806;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=Cj/LA/gaquCuKX6bm3PmwiZ4yckZVXDnrCDfD1cCC6Q=;
	b=PiCRUalN1pkEqZYovnkoFNXHpmwTYut2u9X2Qvl/+JQXHx0kD3QruGQmiqKjH+ikILdc
	 rIkk2EXK/ADE+iXeQMOqT+ED3HyS+qQxXZwX2ZpFyRWg9CUUjjFcrQpvFV5lNQKTWiDoW
	 FSqHvp0ctaw+2Z5H0qIluv30DeMCzKLIsAxbcrXSWOS3fsYB0kvryZOEZPLRBS4/PX9+d
	 jC31mYdpGDAZfk6NnJ5GmX77hKMPrSA4Nc/j89YSFtjPOVIdz2PWiJ36SvkHYt67eJbac
	 M4Ux84c+MNOp3iPnTlcjMqT/r77vArT5V03t/fzN7h2oooJDuKeCsWuDaHFZNcdygog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=KoUkX3FA;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=PF1mCbMq;
	arc=none smtp.remote-ip=92.204.81.222
Received: from sxplsmtpa04-10.prod.sxb1.secureserver.net (sxplsmtpa04-10.prod.sxb1.secureserver.net [92.204.81.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC645606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 22:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC645606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=KoUkX3FA;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=PF1mCbMq
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxOsxuAJ2Zqt2dxOwxbe8N; Wed, 16 Dec 2026 22:23:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459792;
	bh=Cj/LA/gaquCuKX6bm3PmwiZ4yckZVXDnrCDfD1cCC6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoUkX3FAqwZu0ABn5aDEJ2abIQ9+v6jfiOWjhZ9rI2Fo4f9DLjGBthSsNXKdMNwd7
	 Q7T66HNszII6G14LWfhbyu8Vlke15SFQAw3OEi0bw3H0Ak0q3RIK/SP8XbREEo4NGE
	 2p/LifFiOTcYKtyBVV28ve9NY8QK7WQbymk5fMRqCfyV/zFGg3UmAHeAWd16enCUGL
	 jJtkN89/Qq2JPk2HKI93PGTFotpzzv6agTGjIK+lUMUGC3iZ6KONgsvoxvWeHPoT/O
	 2jUobELe8xrNQK1jXXYS86/quaWad9OYqytMRW7CJ6bFlN4EkYUKt/8g7C7bErVgvu
	 9/kKBWbPibRVQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459792;
	bh=Cj/LA/gaquCuKX6bm3PmwiZ4yckZVXDnrCDfD1cCC6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PF1mCbMq3NYsWkaHQ5tOgH6V6YoGK+u+L8IHwR+4XIOzntlCE8O8OLDlYC8IrQsNs
	 V++hfK4l5wql4i4CHHmAM/xy31TwmWgi8BuNkG0+7nlBABMexYhUpqet2KMXUFiLVe
	 zqe7EFtLNxSP3rOxApocsvqtok+PGEGNlkSSpu4ROKtyeE4ZnGLU8zLpputYGTJJI1
	 1sCN20Jg859N2WANz+KfQBiTWJ2527KdqX5yMrn4ONGWmo4ZRh17qv5KDn1OqBET7d
	 fsdXe850gOx2mHiE6N1ZR8NfeEVXdLSWkjoyjldJfENp5q/RYOZyqjh+7+DlPEQjO6
	 K+D2UelYQ0zaw==
X-CMAE-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b230f4f
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17 a=t3YNmgBSAAAA:8
 a=ZrOHdlpKL875tOYsq9cA:9 a=ctH_qozkpUrkr3SVbfwb:22
Feedback-ID: 945f39e27011a0161deb30ad968335da:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH 4/7] platform/x86: acerhdf: Complete DMI module aliases
Date: Wed, 16 Dec 2026 23:22:33 +0100
Message-ID: <20261216222238.58175-5-peter@piie.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216222238.58175-1-peter@piie.net>
References: <20261216222238.58175-1-peter@piie.net>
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
X-CMAE-Envelope: MS4xfJG7tQJEm9JNUyb5Y4GNsCqkLIRK71NqIeVQ6G+/hVx076Ujttre+tUrMYaQ+i1YCx2t+Xt9F1BJLLwoXHHJttKs4wMYc2rJ5VA2jiPGSpnmILT+9BAn
 dLn4ntGHKfNubTH6YKClYCgGfddCwcMh2JxP8NMPLXoHo7+q8Qbl3OtVAwH6w4KpLmoYWHIFhTSBzLrL/rYYhMvkRipBKEGo7ILY/t00q4tOeT//2fbjXu6b
 7+XJ4RM7mV00lvUEH5rwTvL+1al1FqKe9/Yt2anC5xM=

Add the missing pn prefix to the TravelMate 7730G and TM8573T
aliases. Add a trailing wildcard to exact product-name aliases so
they also match when more DMI fields follow the product name.

Add the missing alias for LT-10Q, which is already supported by
the BIOS table.

Assisted-by: Codex (gpt-6.2-sol)
Signed-off-by: Peter Kaestle <peter@piie.net>
---
 drivers/platform/x86/acerhdf.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/acerhdf.c b/drivers/platform/x86/acerhdf.c
index 39e8a9fa62a9..67a347dea707 100644
--- a/drivers/platform/x86/acerhdf.c
+++ b/drivers/platform/x86/acerhdf.c
@@ -37,7 +37,7 @@
  */
 #undef START_IN_KERNEL_MODE
 
-#define DRV_VER "1.0.2"
+#define DRV_VER "1.0.3"
 
 /*
  * According to the Atom N270 datasheet,
@@ -728,18 +728,19 @@ MODULE_AUTHOR("Peter Kaestle");
 MODULE_DESCRIPTION("Aspire One temperature and fan driver");
 MODULE_ALIAS("dmi:*:*Acer*:pnAOA*:");
 MODULE_ALIAS("dmi:*:*Acer*:pnAO751h*:");
+MODULE_ALIAS("dmi:*:*Acer*:pnLT-10Q:*");
 MODULE_ALIAS("dmi:*:*Acer*:pnAspire*1410*:");
 MODULE_ALIAS("dmi:*:*Acer*:pnAspire*1810*:");
-MODULE_ALIAS("dmi:*:*Acer*:pnAspire*5755G:");
-MODULE_ALIAS("dmi:*:*Acer*:pnAspire*1825PTZ:");
+MODULE_ALIAS("dmi:*:*Acer*:pnAspire*5755G:*");
+MODULE_ALIAS("dmi:*:*Acer*:pnAspire*1825PTZ:*");
 MODULE_ALIAS("dmi:*:*Acer*:pnAO521*:");
 MODULE_ALIAS("dmi:*:*Acer*:pnAO531*:");
-MODULE_ALIAS("dmi:*:*Acer*:pnAspire*5739G:");
-MODULE_ALIAS("dmi:*:*Acer*:pnAspire*One*753:");
-MODULE_ALIAS("dmi:*:*Acer*:pnAspire*5315:");
-MODULE_ALIAS("dmi:*:*Acer*:TravelMate*7730G:");
-MODULE_ALIAS("dmi:*:*Acer*:pnAspire*7551:");
-MODULE_ALIAS("dmi:*:*Acer*:TM8573T:");
+MODULE_ALIAS("dmi:*:*Acer*:pnAspire*5739G:*");
+MODULE_ALIAS("dmi:*:*Acer*:pnAspire*One*753:*");
+MODULE_ALIAS("dmi:*:*Acer*:pnAspire*5315:*");
+MODULE_ALIAS("dmi:*:*Acer*:pnTravelMate*7730G:*");
+MODULE_ALIAS("dmi:*:*Acer*:pnAspire*7551:*");
+MODULE_ALIAS("dmi:*:*Acer*:pnTM8573T:*");
 MODULE_ALIAS("dmi:*:*Gateway*:pnAOA*:");
 MODULE_ALIAS("dmi:*:*Gateway*:pnLT31*:");
 MODULE_ALIAS("dmi:*:*Packard*Bell*:pnAOA*:");
