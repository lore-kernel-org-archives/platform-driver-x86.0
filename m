Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577638;
	b=MQtvlzDA6tZWrp5oNNAjfm0bc0/v7HqR+9vpt+eCRFpWFWiy9mC5O/Anyd+lbc3R3nzH
	 nGOnO+0JbptEnQIiJVTHbIfwOiqhEM4UOa6fupq3Q+QsgZopbMQ6deTSrJ0GJDw/DMgIg
	 XAPeS/5maMhTXnu1zBwcqIB7gzjNr7TemezQiU2iGb0KL+55GkN79HXx06SobvmO9BbsG
	 nKZlT2yctuPPGBwdRIhuroV8ivSkpNYReTaJlXbxYJJtzqp3z0sl7tWpYqQ+aJKY9n7iB
	 IaXZkdeE2quI1u2I/XUpeU1EMLSPPy7xfvrOBrbEqmsjba4IBfcje3uLIoWiX91NH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DgBFxEsehIrBmMsGzyxyFNjakyjPgwwd+TzvPIDBmv4=;
	b=eBQIsVJhNg4YCRCiodttY/14fB6Dwty8yjNz7afgKTYHY+A+lXexQvgjoXVQY/O3cdUJ
	 OS40Aoe/7NtVk5ERSw96Ac5p4hVthzvSJr0+HyE3fQI/chW00eYa1V/Dx0+t3ZtEvP0jm
	 oi8s0xzFYF/PCCtd6Z6nt4MTdARem4h0VLsvnyQXJAun+kWVazy3UV7yUyPm+eRS/t8Nr
	 mXrv3Csn0tdEShdfxsMBXSIfMtHsKL8yxyLbKnR6GfSUMUScoSQnBUpQUn6K5NVmuVORD
	 hY3q5gJ0TWrojPQ9udTfVIqKf5A3g3fVsWRpAl2FJz2uclOd9H+8j8xTawhuVlwTKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmH7z2NY;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5D6606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 17:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmH7z2NY
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-458326d2d9aso3047448fac.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 09:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577637; x=1797182437; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgBFxEsehIrBmMsGzyxyFNjakyjPgwwd+TzvPIDBmv4=;
        b=LmH7z2NYAnbitgmc1oZMXR4I/YfmnQxFbpmgtBAmtRsQzTABY6TDRTLf5q1JY20PhU
         iJV02eK76vMt5L/PwQ7C4dvrxvMum6TjGnnuaPt8Dr2XdY0y9uDi7BQ0YyBDCbx+5sYu
         UGl/1x6H4IjuZpYsZOk1TnWOqj58/fVcpzQTeiNaIK0siaYA1kAw1MhMxem2KnY/LU5d
         fguP0Qy+1hG6nRIBNrh22Lc1x5jWUWB0v7CKe7qp73uOwix3yZV5SMl72hE9z0JDoW/x
         AgVMGu3yd9+bFslL+QwW/Fmf7pZBwuksnXOtX+CdhS3h94Q1KWeLhSalWgqfoUd8UpzJ
         SXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577637; x=1797182437;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgBFxEsehIrBmMsGzyxyFNjakyjPgwwd+TzvPIDBmv4=;
        b=k85MJJbaJ+hzGaDxTTC8bzO/daoPXjIHy/G8R7hNH5pQY+N9T7G41SThPGqVkpgnEC
         iX/HjgJk1hsejy95s8Ah5STgruU4Jt1Uh6FHr9vREJUwhd6nVxhizLHyQsP2xFvU3sNS
         8AMcuY9PhtRGTXYWwJ+zZRREEkLzZRnwXaZSprlNiVx44x+fFi5KeznQMZ6QRr5JIZTU
         8TyWoNlcNAJiwHt89FJpih+eBVrvKQ2+3fzOnn5IPr4feOivg7aoQtG/cRMxltkc7Hfc
         d1oldElN1iVwuvmEYor5rI/05hIaLltnX/PmPg9XYL6kE5NyXjhcPEA+FWx7JUmPe7Y2
         KoEQ==
X-Gm-Message-State: AB4q+uEROSvZN6YDpa3opDuFV1HmbxAdaL142GpkvHvWbncOfi++S1w9
	21v9+/0g2WbyZMHMtfV3KEov8sO9OxKv3xaCNiI/sFDIg0UM52Ib4Gb0o8J9uYO4N9+dr0iY3gJ
	fxHOK7NblaA==
X-Received: from oacwa11-n1.prod.google.com ([2002:a05:6870:b40b:10b0:4a7:348d:4121])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:9d15:b0:48f:e0f6:bd64
 with SMTP id 586e51a60fabf-4e3d72dbae8mr6007383fac.53.1796577636751; Sun, 06
 Dec 2026 09:20:36 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:30 -0800
In-Reply-To: <20261206172031.3905475-1-irogers@google.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172031.3905475-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172031.3905475-2-irogers@google.com>
Subject: [PATCH 1/2] platform/x86: ISST: Set .owner = THIS_MODULE in isst_if_char_driver_ops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

isst_if_common_init() registers /dev/isst_interface via misc_register()
using isst_if_char_driver_ops, and isst_if_common_exit() deregisters it
on module unload. When userspace opens /dev/isst_interface, misc_open()
calls fops_get(iter->fops), which runs try_module_get(fops->owner).

Because isst_if_char_driver_ops omits .owner, try_module_get(NULL)
silently succeeds without taking a reference on isst_if_common.ko
(CONFIG_INTEL_SPEED_SELECT_INTERFACE=m). While isst_if_open() calls
try_module_get(cb->owner) for any registered sub-driver callbacks, no
module reference is held on isst_if_common.ko itself when no sub-drivers
are registered (which is a valid configuration, e.g. for
ISST_IF_MSR_COMMAND handled directly by isst_if_common). In that case,
rmmod isst_if_common succeeds while /dev/isst_interface is still open,
causing subsequent ioctl() or release() calls to jump into unmapped
module text.

Set .owner = THIS_MODULE in isst_if_char_driver_ops so misc_open()
unconditionally pins isst_if_common.ko while /dev/isst_interface is
open.

Fixes: 35f2c14d2a07 ("platform/x86: ISST: Add common API to register and handle ioctls")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
index 4c04f0bc9b47..0ce5cc868ac5 100644
--- a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
+++ b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
@@ -682,6 +682,7 @@ static int isst_if_relase(struct inode *inode, struct file *f)
 }
 
 static const struct file_operations isst_if_char_driver_ops = {
+	.owner = THIS_MODULE,
 	.open = isst_if_open,
 	.unlocked_ioctl = isst_if_def_ioctl,
 	.release = isst_if_relase,
-- 
2.56.1.915.g69d5ec7298-goog

