Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590943;
	b=5TZ4jsgINqnvBFpyTspJ/aS69HHAopopyP0SGMygUx2rXKJnkFglFzm1vgUNPc+YNEsJ
	 kM1HUb4p9zGcIhy6zzbZJ1eAz5EcGy/Zlg3uqo/CcehMRNkQSQMMk5rzcnFPGeZq78VN0
	 B98i8zOlEOGxJfNoc1rVEw/A0CXm14UMzpGTIaUiQb4M5YmZxY/07jD6C8Uly2mCEAnhD
	 EAuYYXEsD2DT5RlCAQdGscKpvz0cvazSyhHBp8QQu1ORNWNaOlUM8f41NvqhzAMaCDqc4
	 LFm5B8OOSYpl9MjLnUh8f+iS0nPgidT07maqVKl0eJQyoSX9ZnBSHoVxwpqVJwIsF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590943;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KojOoZ+b1gNyy1HFTEPJXJu+u9l0MsbaKbZdEtOXmAg=;
	b=HSiXuEdHM88Lb4z5IGdq1hqu6jKVtGoVQH1ecevnZnq4R8vngHn0zRBymMle3ddXl0RR
	 YcF9u3Wy34IQYO/9nh8CU8WE/LEFsr98FecRn09hAsiTFFU1Bx86YcliuRfXbRUBLmHXx
	 RMCN03MaRqCTBpl2dHnmvcCaOsUio1gtekWUaJzj73QM8xFW1CX2Gosph2/l1mjKMVfiv
	 BiqATMtFIYeQwIuCKUeNYFX/nwH9s5cJ6uE60XqtoE1PH4cx98NbxI3RYSaVUYNubNzq9
	 HlU2VLosC1RizbCw+6vtjlXjCvwlV8D33ULCiATUVT4x0iKfXX5/tN3IRBeYf8QkwQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=awinic.com;
	spf=pass smtp.mailfrom=awinic.com;
	dkim=pass header.d=awinic.com header.i=@awinic.com header.a=rsa-sha256 header.s=default header.b=ILEgXhLW;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A073606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 10:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A073606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=awinic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=awinic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=awinic.com header.i=@awinic.com header.a=rsa-sha256 header.s=default header.b=ILEgXhLW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=awinic.com; s=default;
	t=1797590934; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=KojOoZ+b1gNyy1HFTEPJXJu+u9l0MsbaKbZdEtOXmAg=;
	b=ILEgXhLWndnzM/l3PhCB1JD0uO/eC5kzGHIxw1triBDq2zapU6a5gdPX0ebGmcEooIJcJx+Wntw/IjfbrHw7lgQbkLShKFQVHPs/q20ZeXwj6Fjir0wG47RUBXSKfcCat3pmvyJWVsfMOstCnZdm0Ey/TJ/0sfqG+EyKlhci/sL7bbGgpkLDAUixHypdBqy0ko41508g4K4g0AmBAvAk+1tSzSlIRctlgbjh+ExXsyKD2kc7OSwI6fdDnfQDx9JpbAJZj7fB/sgM96iO8bDl5Xld+9N8jpB/scb+nfTuS52DSGhRQ6IjFobRZkHE1iEHivgtVeZJar8GkRGRQyijCA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07470744|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00386603-5.22594e-05-0.996082;FP=4015160371558624362|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=guanlan@awinic.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kQwkO1e_1797590898;
Received: from ChromeBook..(mailfrom:guanlan@awinic.com fp:SMTPD_---.kQwkO1e_1797590898 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 18:48:53 +0800
From: guanlan@awinic.com
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org (open list:ACPI SERIAL MULTI INSTANTIATE DRIVER)
Cc: marco_giunta@outlook.it,
	Tao Xiao <guanlan@awinic.com>
Subject: [PATCH v2] platform/x86: serial-multi-instantiate: Do not request IRQ for AW88399
Date: Fri, 18 Dec 2026 18:48:13 +0800
Message-Id: <20261218104813.725033-1-guanlan@awinic.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261111043759.306458-1-guanlan@awinic.com>
References: <20261111043759.306458-1-guanlan@awinic.com>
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

From: Tao Xiao <guanlan@awinic.com>

The aw88399_hda nodes use IRQ_RESOURCE_AUTO, but on the Lenovo
machines shipping AW88399 in HDA mode (e.g. Lenovo Hudson) the
interrupt configured by the BIOS cannot be resolved: both
acpi_dev_gpio_irq_get() and platform_get_irq() fail. Without the
IRQ_RESOURCE_OPT flag, smi_get_irq() then falls through to
dev_err_probe() and smi_i2c_probe() aborts before
i2c_acpi_new_device() is called. No I2C client is created, the
amplifiers are never instantiated and speaker audio is completely
dead.

The AW88399 HDA side-codec driver does not use an interrupt at all.
It has no IRQ handler and never calls request_irq(). Chip status is
obtained by polling registers over I2C, and playback events come
from the HDA component playback hooks, not from an IRQ line. The
AUTO flag was copied from the cs35l41_hda nodes when the driver was
added (it is based on cs35l41_hda.c), but unlike cs35l41 the AW88399
driver has no use for an IRQ. IRQ_RESOURCE_AUTO | IRQ_RESOURCE_OPT,
as used by tas2781_hda, is meant for drivers that can optionally
consume an IRQ; here there is nothing to consume it, so NONE is the
accurate description of the hardware.

Switch the nodes to IRQ_RESOURCE_NONE. This cannot regress existing
machines: the IRQ number was only stored in board_info.irq and never
consumed by the driver. Machines where the IRQ can be resolved keep
working (the IRQ is simply not requested), and machines where it
cannot be resolved now probe successfully.

Tested on Lenovo Hudson: with AUTO, probe fails with "Error
requesting irq at index 0" and there is no speaker output; with
NONE, both I2C clients are instantiated, the amplifiers bind and
playback works.

Signed-off-by: Tao Xiao <guanlan@awinic.com>
---
Changes in v2:
- No code change. Expand the commit message to explain why
  IRQ_RESOURCE_NONE is the correct description for these nodes.

 drivers/platform/x86/serial-multi-instantiate.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/serial-multi-instantiate.c b/drivers/platform/x86/serial-multi-instantiate.c
index ffec4f0a4992..f69ad3815c8c 100644
--- a/drivers/platform/x86/serial-multi-instantiate.c
+++ b/drivers/platform/x86/serial-multi-instantiate.c
@@ -309,8 +309,8 @@ static void smi_remove(struct platform_device *pdev)
 
 static const struct smi_node aw88399_hda = {
 	.instances = {
-		{ "aw88399-hda", IRQ_RESOURCE_AUTO, 0 },
-		{ "aw88399-hda", IRQ_RESOURCE_AUTO, 0 },
+		{ "aw88399-hda", IRQ_RESOURCE_NONE, 0 },
+		{ "aw88399-hda", IRQ_RESOURCE_NONE, 0 },
 		{}
 	},
 	.bus_type = SMI_AUTO_DETECT,

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.34.1

