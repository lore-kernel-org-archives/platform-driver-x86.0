Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041715;
	b=5KiZa+ygAlYJbtg1L1T8YOJ+xXU+HA8Gz4HkpLJHqqsQC9FXj/QEWYK2DJHBsQ5jBc9g
	 ZLWNZaslRd0nXFzJnpsLY6DKUaFMyqp5IlHHzF6EEHxYgqU+eiPx70L9KtwKPOzP3137R
	 XrXvTksEU63MJUg/3P/S95n7zaStxCByTBoswEHwd223BDLL/3f2A2NRQw4p8IGq07AhJ
	 H5TgQ6iG84MfGBpB9qjocSkJZK9LZz3R/5tOl4jq22dbHhRfTh7XKD0YBWKKSAaUkppr8
	 Pc3vmKOgqTdaBlNNQEl6RDiMPQ6ib2JYbS4qHBkp2IqsNF+sJBlrUK6B5sIlCL7xHyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041715;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rIfa16zjy9A2CSD8KE7oyO8ecpl4i6SUgFtan3wf/ic=;
	b=YXS5LA++ahy1pKBsUJaATCBPk3ljfyYkp9iVn89lBJ3y3Y9Gga8aTKFV7sjgOPfUJUBT
	 oPrasEyfi/EGUTY3+mBocFzy8e+bP0rM9aJVQ9heWqdW0vDLwOyVJwbFePWmy6ft0sRd6
	 QKEEToi0zvKSfZji7Y4BEO9lf4NCRumQGkpggRSi0EyNx56wx7QSzcnLpGJba46lA3bfc
	 eV0bTs9K+l4J7HGG/g2vfPoTjCVW8T20Q/g3Y2rmcndA+C+XurKvGDty3ebj0+mvJbNoV
	 UVQI/NPv0SvmXEKYLNCdBos7esIGC1sFlwf+KecsKF1hGH8Dulf/6bKkXn+kZNNEoJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gKxHN1Xr;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA96606A31C;
	Mon, 30 Nov 2026 12:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA96606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gKxHN1Xr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rI
	fa16zjy9A2CSD8KE7oyO8ecpl4i6SUgFtan3wf/ic=; b=gKxHN1XrC1wgP7i5iN
	ZC1rDO3ktXhuPhLssW7NKg3YPkRCiPaGaHN6eInCL7SO68qHGbNfSMTJzfNSC7v4
	7pqOFd3Doj7HPsx5gu5cz+E91IXZ9XY+QMOYZ5VRaNACnsV9yRbuhD+OiYl5r+Oy
	nq1Gz4iLE5lHvkoXAcoWUMM4c=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wBXHc3Saw1rov9fLA--.47855S2;
	Mon, 30 Nov 2026 20:28:03 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Shyam-sundar.S-k@amd.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] platform/x86/amd/pmf: constrain ACPI button linkage
Date: Mon, 30 Nov 2026 20:28:00 +0800
Message-ID: <20261130122800.70908-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wBXHc3Saw1rov9fLA--.47855S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyrXr4DJF1fXFWrJFy5Arb_yoW8Jw1xpF
	Z3Wa4xCry7Grs8t3W7t3W8uayFywn3trW8JF4DZw17Za4avFyF9a45t3yfKrn8Ars8Cw13
	trZYgFZ8Aan8urUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRHlkcUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RMt9WsNa9P6MQAA3z

The PMF input collection calls acpi_lid_open(). With AMD_PMF=y and
ACPI_BUTTON=m, button.h exposes the external declaration, but the
button implementation is not linked into vmlinux.

Constrain the optional dependency to exclude that combination. Keep
ACPI_BUTTON=n supported through the existing stub rather than
forcing the button driver on.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f4627dfd0e19 ("platform/x86/amd/pmf: Add support to get inputs from other subsystems")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/platform/x86/amd/pmf/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/amd/pmf/Kconfig b/drivers/platform/x86/amd/pmf/Kconfig
index ad4faf1..b7e5f35 100644
--- a/drivers/platform/x86/amd/pmf/Kconfig
+++ b/drivers/platform/x86/amd/pmf/Kconfig
@@ -12,6 +12,7 @@ config AMD_PMF
 	depends on TEE && AMDTEE
 	depends on AMD_SFH_HID
 	depends on HAS_IOMEM
+	depends on ACPI_BUTTON || !ACPI_BUTTON
 	help
 	  This driver provides support for the AMD Platform Management Framework.
 	  The goal is to enhance end user experience by making AMD PCs smarter,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

