Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539996;
	b=hRqvboCmYYw+SryR6WY6HsTvqfJn4EDAQLbJBwolMjje1DK9utNMEQHPsI8PK5+FY+zY
	 R2lOtn5fYPRsui0B28a8/cCVCrx3+OlVqraQkOYdvDsfMzMoRSIHyC5tuoS++JqnuK301
	 KnJ9rkPbmMTMx+bPWc5bLHKgdBzFZl40Q5moE7a/ectEOe+NjvTAIFhCcVYCFF23sEak8
	 aKXnL0MtHyx0z9JM97kDzZeOvhLB0HsM0GJteU7G7RZvyjIdwG0sgZjHKZ3T0aHnZTXkH
	 dx5eTgUWccpBOX5xqMq8kXR2qitCCdir968J/GD+Pje4gOnt5KIqWbBGx2HdZayjpLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539996;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=6YUrJid8f09bZR23P33GWoA59IsjrKbmrLTiqAgEBes=;
	b=1jX1umNObva7AbMCDm483V44+/czcwNM4EYqEGiHNstCGjZVDkkgqH/0QvFhxlduJ0ow
	 xZ31apy7+mfJ+Yeu9RIigh/46bNzg87+2AWIm0ZBxrmoFeTHBuWAMBVBfSDakNAxxSwEL
	 REG3Beh06Ie+x/NppVtw4IzftxA0/nWH0IW7/L4PjzMg+w52N9MIZ2rPS4Iwc56lK0lsd
	 rRkRg3I+NrH8VARCY9cxsHP/PeygGzIUyExZ9Fij68P1L9VQo8/s8kHHsgLeKWT4NSoI1
	 WhflpD/agS90/9PuRh8rsr4YGIcea5IcqEbN5z99Wd8oC/nbxuodZFkcp+BLcKQT9Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pe6GjCgO;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B84D606A31F;
	Tue, 29 Dec 2026 10:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B84D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pe6GjCgO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6Y
	UrJid8f09bZR23P33GWoA59IsjrKbmrLTiqAgEBes=; b=Pe6GjCgOXqlFoQnwrw
	MSKb/N9ebFGYOUSFPvGkOOiQF2J0/GOXErBe369nJOZ/O5KXAXB9UFPM/42fYPzS
	Z5plCTFZchPjK1bdYughaCPn5eWDVFw1UUUMIEFbLnw/o/1nR4xUbzRfs8n4Wtrd
	0EneiFz+QIloG/DdOPOrI6u7g=
Received: from jbd-ThinkPad-X1-Carbon-Gen-14 (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f92UijNrJK0oRg--.37428S2;
	Tue, 29 Dec 2026 18:25:26 +0800 (CST)
From: Slark Xiao <slark_xiao@163.com>
To: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Slark Xiao <slark_xiao@163.com>,
	Claude Code <noreply@anthropic.com>
Subject: [PATCH] platform/x86: lenovo-wmi-capdata: fix objtool fall-through in lwmi_cd_stub()
Date: Tue, 29 Dec 2026 18:25:22 +0800
Message-ID: <20261229102522.15160-1-slark_xiao@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3f92UijNrJK0oRg--.37428S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWxAw13ZFy7CFWrWrWxJFb_yoW8Zr4DpF
	W8G3ykAr4ktF43KF4UJ3W09a4fAwsrG3y5Zw4rW34UZ3ZaqFn8Ar4Yv3WFvF4Utr1Utw4Y
	vF95K390gFsxZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRi0e9UUUUU=
X-CM-SenderInfo: xvod2y5b0lt0i6rwjhhfrp/xtbC6BZv02szipY0dQAA3H

In my local environment, Ubuntu 24.04.4, GCC 13.3.0, I got a build
error with default configuration by command "make menuconfig":

......
drivers/platform/x86/lenovo/lenovo-wmi-capdata.0: error: objtool:
  lwmi_cd_stub() falls through to next function __lwmi_cd_cache()
......

lwmi_cd_stub() terminates its LENOVO_CAPABILITY_DATA_01 branch with a
default: unreachable(). That path is not provably dead to the compiler:
priv->info->type is a runtime value and the function accepts any
capdata type. On GCC, unreachable() only emits an empty asm volatile,
since CONFIG_UBSAN_UNREACHABLE is disabled when objtool is enabled, so
no terminal instruction is generated and control falls through into the
next function:

  lwmi_cd_stub() falls through to next function __lwmi_cd_cache()

The build then fails with CONFIG_OBJTOOL.

Replace unreachable() with WARN_ON_ONCE() and propagate @err as before,
keeping the stubbing path non-fatal. If a runtime cache refresh is ever
added for another capdata type, this degrades to a warning and the
original error instead of executing undefined control flow.

Fixes: 952f7fcb161a ("platform/x86: lenovo-wmi-capdata: Register component even on WMI error")
Signed-off-by: Slark Xiao <slark_xiao@163.com>
Assisted-by: Claude Code <noreply@anthropic.com>
---
 drivers/platform/x86/lenovo/wmi-capdata.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/wmi-capdata.c b/drivers/platform/x86/lenovo/wmi-capdata.c
index 1d44ff83e157..b703535d0ca8 100644
--- a/drivers/platform/x86/lenovo/wmi-capdata.c
+++ b/drivers/platform/x86/lenovo/wmi-capdata.c
@@ -706,7 +706,8 @@ static int lwmi_cd_stub(struct lwmi_cd_priv *priv, int err)
 		       flex_array_size(priv->list, cd01, priv->list->count));
 		break;
 	default:
-		unreachable();
+		WARN_ON_ONCE(1);
+		break;
 	}
 
 	return err;
-- 
2.53.0

