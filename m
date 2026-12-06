Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577636;
	b=rG0U69FzdBo6/6cqg2Z4AuBcw/QjwB4gI7bJny/k+jxD0I/bA9H3YJI+aHcaAe8Ef64w
	 p3YgC9uWDh566LE9K+bGujefbf/1+GHwvVEjHcf5t9E63HfIYiPxuacdKtWtct1hNbWM9
	 y+jhXoFvkbu1kswvHPhUxooTm2kF2Xy6LkpMfcebqOiHMlROClShT/YY9lr0ic6xP/C2D
	 fKIMfNqJvjCbESl71glSatukn/I3DfogmY/O9tXEMFb4zvKi8wReqyO7KZVfEPipLKbxk
	 NnfJNi5pNkW8hA6sWxOOiUZ1rXUDcrHOvjccrwIepjsrjgyM7XZJ1+6ErYYoxUDuqfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=hh4jze5wPtaVEDPhodaWDuDnBYLAx6o/PFtEKycLYIQ=;
	b=uB7PIVmSMIghNJTX/UoI+uyl5HZXo3QPFJAlFOIDKtFMYqqztEkOqCz3f3iMT04GJtt/
	 VEJEUyqz10GA10CFtJtC8fptsM/jcq38DPESAX02TMXHTcdYJ9N40A6XMzpztqm0zGLln
	 vAnco/VL6JQkCBM2bEs5OrSjsemgDdMTg7yKAXr3X6fS3A47RK2CZLTzd/BS3l3kOYIMI
	 o1QmuB02V6QfKhLwHTKTkwcrSMV4Dy+yXNRuMnJR7C4IvIp6t4kMdeIfzphvlYJ4ropFE
	 I3Anrjm4s/i5DybpcvMBgivRGI7N+HeHeIPpn9YkWcb2YnlZa9p2gaBDCA8sICBixlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lc+l48+H;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29C5606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 17:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lc+l48+H
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4a72bcd6599so2171232fac.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 09:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577635; x=1797182435; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hh4jze5wPtaVEDPhodaWDuDnBYLAx6o/PFtEKycLYIQ=;
        b=Lc+l48+HSCYvhBuSQs1SWAhZYqQhtiiK7iW6AG0ISvcav4nB4kFT7HKm/hx/nLy6VR
         plJCvqtiAm40z88Wu4lsDmXMWGB/PzpBFySonBI0PNXOi6MZYq4SG9FUuaUM3LxVovHq
         y06ih1jBKCq1FGTkFk0RUf07pA7DlKwLyr25HKx1ZawfKLXOSAXgH53/g2xfiAh7v0wU
         wuVta6lK8hOcJY4xTV26NG6USYaGmCGR7r4ZhCIe9s3AsO/ixnvdff6aY7aOZ+7CIRcU
         e9C1nTyxYbsiP/5ceBmuSeZywDg/z7SyygZqJkrfOVrTWcADoxviMTje25FcMJilT7UT
         jWZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577635; x=1797182435;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh4jze5wPtaVEDPhodaWDuDnBYLAx6o/PFtEKycLYIQ=;
        b=25bQg9lSSAA8cobYCYACN4irIEtl1VIRCvY2i+kNdXYVUQu+NnsKmaSRLnvoxewcaw
         NiBD8W6MHP5+BPd1NlU2er7Dhm53Cvyx4zVo+zMTBPaRpApf4opEf94I66x8dsnHpYIh
         G+4z+hKAdLawxUmuSGbXpD0IMsL8gdXO/kPDGveX/FHheDjkR0Q5JpuvdQFyhl1NCdd3
         U1OAiATr2o9DyLsRUThXmAqy7stMpMYeqAhPHCWCdqjkqTKV73cwAefCUHvJ8RUGT0xc
         e4F06Okfo7pSFiBQkUtaShrMmVrloLbZsxEcP/tLoLx3J0pN2368NGpox4a22aMiHumG
         mv0w==
X-Gm-Message-State: AB4q+uEQuR3T6Ati2JuEoceKnhxdQaJdszWX6gGmrURKZH4CUGhRHSSY
	1z5Jk1rOwyl7PmIAquHy2dPnEEhZ+0ClBV8GJOvvWH0aosLVy0m8j5ILHrKDoWBSXYAD6H9oASm
	OW5bmT06JEQ==
X-Received: from oaoo12-n1.prod.google.com ([2002:a05:6870:c44c:10b0:4a9:9f74:256f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:d410:b0:4a7:455a:b186
 with SMTP id 586e51a60fabf-4e3d6809abbmr7372742fac.26.1796577634431; Sun, 06
 Dec 2026 09:20:34 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:29 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172031.3905475-1-irogers@google.com>
Subject: [PATCH 0/2] platform/x86: Set missing .owner = THIS_MODULE in char
 device fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Two modular platform/x86 drivers register character devices without
setting .owner = THIS_MODULE on their struct file_operations:

  1. isst_if_common (CONFIG_INTEL_SPEED_SELECT_INTERFACE=m) registers
     /dev/isst_interface via misc_register(). misc_open() relies on
     fops_get(iter->fops) to pin isst_if_common.ko; while isst_if_open()
     pins registered sub-driver callbacks, nothing pins isst_if_common.ko
     itself when no sub-drivers are registered (e.g. ISST_IF_MSR_COMMAND).
  2. intel_scu_ipcutil (CONFIG_INTEL_SCU_IPC_UTIL=m) registers its char
     device via register_chrdev(), which copies fops->owner into
     cdev->owner. While scu_ipc_open() pins the SCU IPC provider, nothing
     pins intel_scu_ipcutil.ko itself while the char device is open.

Background: Following the Linux Plumbers Conference discussion [1], the
__must_init macro (wrapping Clang's require_explicit_initialization
attribute) has been queued in driver-core-next for v7.5-rc1 (commit
b8a53320a885 ("Compiler Attributes: Add __must_init macro"), alongside
its initial user on struct kobj_type::release). These standalone fixes
were found while auditing .owner fields across kernel registration
structures and miscdevice/chrdev file_operations ahead of follow-up
__must_init work after v7.5-rc1.

[1] https://lpc.events/event/20/contributions/2392/

Tooling note: An AI coding assistant helped scan call sites, verify
Kconfig tristate eligibility and Fixes commits, and draft the
changelogs. Both drivers were build-tested as modules with LLVM=1
(x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
not runtime-tested on hardware.

Ian Rogers (2):
  platform/x86: ISST: Set .owner = THIS_MODULE in
    isst_if_char_driver_ops
  platform/x86: intel_scu_ipcutil: Set .owner = THIS_MODULE in
    scu_ipc_fops

 drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
 drivers/platform/x86/intel_scu_ipcutil.c                    | 1 +
 2 files changed, 2 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
-- 
2.56.1.915.g69d5ec7298-goog

