Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577641;
	b=h11ZyQq5R+PIEHLcjUa33XeByJb2WV6oMEjBni7wRzY6YeD6uvKcq0oicfYCYcCC6sK5
	 A7g9ups7st4hZf4FopQgVfQP2fDS7ENM83BZ503wxvMP/hUScI15AUg4TUY1P3nZTww4j
	 ZcCVY7PvdvYyha+l1eVlBhMMfPcN76syTzAepNSCqM6cBAZRZXDvoMHvn0azMFfCW1hbG
	 Q170tEU5VMjonihwD2Xx6uEhUHVRpjSTAx23zGXf+TcKMekwkvYrEPA13oEL3H8pQzMjs
	 W/KjUoc4r1XuknSKNuOF3V6KH48heFfW/bnYdLFjY3udqc9Q7/QD/BZY6qhxZ2FzXjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wtG8cH/+r0YQluLYUBKhLEgAQA0gQhkf9dN4/kRcau0=;
	b=3vps3LP1K6pfBNXk+bAnpuNJKntx/WJe7LsxGQsvzH9HNxMI8KN7tGvRQqktRCZ6tVR0
	 Flrf6caFsFUN0By1pgP8OGtg/qNnlFJn2CVYoR9OrTDxKhSKXvJRSsicJsZW37czYpdEO
	 AytGyluRtAnJD2AaQ7JUxR2KvtcqMgsjk8+WYNy7v/v6Y7LOFcj6sYeR30DIk7MIt0ba/
	 7yrtz+feGKW1nXtk3CudTGMtzKeoSPUq6TuscKBpSWTP7USLvD+Zsw+fTC+8g7GuQAA9H
	 FNbio4By2tL+3gRZJsPAvqApALans8u3y/a8jcHWpm6ElNXANyt6fnAHwIK1thLJRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jdoz++Qj;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAB3606A330
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 17:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAB3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jdoz++Qj
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-47d75bcf3ebso2240174fac.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 09:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577640; x=1797182440; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtG8cH/+r0YQluLYUBKhLEgAQA0gQhkf9dN4/kRcau0=;
        b=Jdoz++Qjtfex6p5owRm4S6dwlx5BrHkVlO0DiwUdUIHJ72hydtmSV3Dqyxy8Syhfvd
         RRiwBWfmvyI8eZfnXOfcKsHKwfh0H6oJ9BvVhlrIsx9hpZSfeimqNHTk26pqOqnDiIgn
         YAM/CGcd5UigD9QLT65jP3TOz5K+AR09875xpBbmx4qTBR1bIBDSl+OhW6d5hySBtCmh
         VF5b7NAL3mXlwBonyQctJjSPm7HWznCkcisMULpeUYsFWNsSuqMl//YxHcg7B0i2Sb+B
         rjJWYtZN/EK9dRbo3ScynommNzVFOLeUY87oG8GwyU7RjS84YwwLUwxEM8HxDmDFXixB
         ak5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577640; x=1797182440;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wtG8cH/+r0YQluLYUBKhLEgAQA0gQhkf9dN4/kRcau0=;
        b=q/IgN/TG3ZegwW6GYOPomfSZZllBjsDyH2GamMDIQDppsxUTpe6d8MBlH43LI8a/Kz
         iV7Nvt3ST+VRctZi1yWTcAKXfpuSk5rvfo6FI+p8xmWIc7pwpNd70t+GguM9hEgaTx2h
         hMiovlQ6rj4Nutft5D1RxCuE9FJIt9YVmvbixEvEZFSV1u+762g8KJR2PJLttJlNh/Ym
         hcolEQOEIsUQRYGu9Cfqsxl3xat5+g67IACFT9sxc/4ANgcsDSS5jBmI25JibkaPROuL
         ib/r54QVtv0WBuDlMBiuoXjAmMdFAGjDpfKhS75UpZea/jRw1UzoF2lL6P/xO2K//imq
         YJ5w==
X-Gm-Message-State: AB4q+uFiKfGDs1WNrIvex8w324TKW4PjwJkeaGI8sqboEHA+hyUuUrXS
	uhUkSzbM+8/19zAwKvbgOBM+D0R4pCtFrqjiRz1Rl/OlSkJMPxk7QU8byRftAifWOYY6yF+Jusa
	IZE3xCYk6Gg==
X-Received: from oaccu26.prod.google.com ([2002:a05:6871:c69a:b0:46a:e400:19f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:1c7:b0:4b5:9cb:5a1e
 with SMTP id 586e51a60fabf-4e3cb7dfb03mr6653514fac.0.1796577640019; Sun, 06
 Dec 2026 09:20:40 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:31 -0800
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
Message-ID: <20261206172031.3905475-3-irogers@google.com>
Subject: [PATCH 2/2] platform/x86: intel_scu_ipcutil: Set .owner = THIS_MODULE
 in scu_ipc_fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

ipc_module_init() registers a character device via register_chrdev()
using scu_ipc_fops, and ipc_module_exit() unregisters it on module
unload. __register_chrdev() sets cdev->owner = fops->owner, and
chrdev_open() uses both cdev->owner and fops->owner to pin the module
while the device is open.

Because scu_ipc_fops omits .owner, both cdev->owner and fops->owner are
NULL. Although scu_ipc_open() calls intel_scu_ipc_dev_get(), that pins
the underlying SCU IPC provider module rather than intel_scu_ipcutil.ko
(CONFIG_INTEL_SCU_IPC_UTIL=m). Consequently, rmmod intel_scu_ipcutil
succeeds while userspace holds an open file descriptor, leaving
subsequent ioctl() or release() calls to execute freed module text.

Set .owner = THIS_MODULE in scu_ipc_fops so the character device core
pins intel_scu_ipcutil.ko while the device is open.

Fixes: 5369c02d951a ("intel_scu_ipc: Utility driver for intel scu ipc")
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

 drivers/platform/x86/intel_scu_ipcutil.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel_scu_ipcutil.c b/drivers/platform/x86/intel_scu_ipcutil.c
index 69b36ce41fa2..42092b4bf1f5 100644
--- a/drivers/platform/x86/intel_scu_ipcutil.c
+++ b/drivers/platform/x86/intel_scu_ipcutil.c
@@ -125,6 +125,7 @@ static int scu_ipc_release(struct inode *inode, struct file *file)
 }
 
 static const struct file_operations scu_ipc_fops = {
+	.owner = THIS_MODULE,
 	.unlocked_ioctl = scu_ipc_ioctl,
 	.open = scu_ipc_open,
 	.release = scu_ipc_release,
-- 
2.56.1.915.g69d5ec7298-goog

