Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675403;
	b=qr5t8qVvWf58/wSPdfQwdUicuf0NHKbCoUPeMsclE1WrrOdg36BHoBxTQ4wyi6KZBZ1S
	 esAYTNtdGgNqfEH9c8KqJIJ2qWxuBuwdqlsBwt3x8aS10OliV5bP3xoQnjynGmkE7CfaP
	 VW52qR4SgyRKjResQnk7Ar3skwpY/FQB2rCEAouLZLVuCWHUBl9a9oKZMsdY2zN+9VHEV
	 rxDULAF2PS/C7U6nS1Ko5qrcs6T9MpUEoNQTMm9ITvLwHIrVSMtj8+7R3+eZp6kdK2fRg
	 aisdINOgIWEbHhy6MkPo3+gAaoPbM1S/KnZVKeg1mEsH4Pv4afNKr7TfTLoYQnb8h0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5B4ebPO7yriSahYUSJxHzH7tX9ibQiGaN39Vz6x3MWI=;
	b=g1mGaTmgecIA+xISxuz3CTsIy7PJbFYpZ/yM1bnQaU7OtspVhLPWz2S+YkcH7VgsuvuZ
	 +jQ5pfSorFRoBfcXAtJj5SH8czj2e+rEdmCuBat5gP5FLdWvMZHsLNa//9yzPwcwcUl+q
	 Hf0fmPa2UTGkUEZe//CmakMHBki8FQTWa/nbe1uPNfJ+T+MvujLOyko9WvhztYoMI0H52
	 c7MXMWGM/ey5TgabqTEgDhGO72cDQo0q9TnkBY8nAqIQnQUn0FS7tZadX3L3nIic0HYA5
	 McJvgGyxa1B5iOoZh5BK/AauvzHdCytWT8KJRX4PUn9iHrIjUpTlHj237/4LfunUUvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UvLKZKas;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B339606A338
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 20:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B339606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UvLKZKas
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so115019c88.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 12:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675402; x=1797280202; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B4ebPO7yriSahYUSJxHzH7tX9ibQiGaN39Vz6x3MWI=;
        b=UvLKZKasw86uxQcfX0ektUvWqxFOl0KteAQqX7PRzLwnMa+XpQzlvYKhrznwa722D4
         Fj++m4UyqMGdAB8N1jk0bibrN3EhiR0itUkKqs0KG1mK9H0U8vm7xHW6PhKJCCrgQiZU
         c5ZuzbBPK0GoG3FC1Si+Y+vNZToQJS8caYBUNgm9wUDPCZIF238CrTJ/EBuNiyKzyr0e
         qH51aY9sbiy4Epk6NtjKwuutUR01LcaH9oF8o6miZPlag3df2GLNH6jxeX0ayqpTngkk
         CDrZAQR3GCHZ+v5HhWCxbcWarUtYJe1h/go4NnEHnpNz39N0Bo9bTNlyQL48DLl453bj
         dKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675402; x=1797280202;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5B4ebPO7yriSahYUSJxHzH7tX9ibQiGaN39Vz6x3MWI=;
        b=wzjpcrQt5UabdO4kOoYMg1lig5hsFbKUMyyf422nXsiZkaAXaM5yGcREEkp2lYLjJ6
         M9mByyxUExqd1A92uRFDVZ3K5yEKSfi7MuEWwz5siLbOkcouQBD5RSln1//28AoqaDik
         QVSXyShyOW8YZNG06JS5nDKneI181mJVAwWE+eO+o67sZjwV4mc//8Y8WdKfjnnrzMTu
         I0yodUhkywrBJUvV0gW+1EIMhXlZq87q+LNIIU4ZzQnmvzkyk8JUrJif4JRJIzaxWt4/
         JEciisQjDF6zWlpyBZqxa5tPCjXTjfhA1eOiXyXmtnrxk0m/AqRVTOT4mK3459ivBGb4
         GkHw==
X-Gm-Message-State: APuU4Z/IDdv4U7R7V46KKBduZuNwiN8cQoS8kIUgt79/QbeVah6cONbr
	HS9EccZdQoQoWj/jJYlC/Kdr29bUkEpguc6No4D1IGZT2AkuZanECq2vKaS30IIUk7LpfDQEoJu
	NLJ12gObMQQ==
X-Received: from dlbur8-n1.prod.google.com ([2002:a05:7022:ea48:10b0:1b2:3bdb:f218])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b159:10b0:138:30b1:4c00
 with SMTP id a92af1059eb24-1b5d705e185mr11147607c88.3.1796675402217; Mon, 07
 Dec 2026 12:30:02 -0800 (PST)
Date: Mon,  7 Dec 2026 12:29:52 -0800
In-Reply-To: <20261207202953.1293535-1-irogers@google.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207202953.1293535-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207202953.1293535-2-irogers@google.com>
Subject: [PATCH v2 1/2] platform/x86: ISST: Set .owner = THIS_MODULE in isst_if_char_driver_ops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

/dev/isst_interface is registered via misc_register(), which pins the
owning module on open through fops->owner. Because
isst_if_char_driver_ops leaves .owner NULL, isst_if_common.ko can be
unloaded while /dev/isst_interface is still open whenever no sub-driver
callbacks are registered (e.g. for ISST_IF_MSR_COMMAND), causing later
ioctl() or release() calls to execute freed module text.

Set .owner = THIS_MODULE so the miscdevice core keeps the module pinned
while the device is open.

Fixes: 35f2c14d2a07 ("platform/x86: ISST: Add common API to register and handle ioctls")
Signed-off-by: Ian Rogers <irogers@google.com>
---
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
2.56.1.987.g2ec0ab4260-goog

