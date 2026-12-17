Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536562;
	b=nkhxOe75GdLMtOW4RvCe1vv2lGkP2eMAbD9dTHviKmPY+KWmeA0sy66PhFOW+wSx2yLy
	 j6ZukdlMrMtEP49MfK2HcuO7c1vNvEhtbGPbUXYkyXKOfTWWvnhFDKmjQY1Q4KI+krJxh
	 N2wfh3+5kZl8e1znRZI79608swVrI2iUDmPJu1BGy0Ty5eUMjnDuJtMepwVnEkBw7jPlK
	 5uJ/ZYE8nrg5TKqmkRRX4OVwWGagahABzimYE/D1sT+UUvRZoE9qXLqgCrSLTVhlF2Ybj
	 Fpqi0ThVuH8pzoWaW83ivPb5PSbXeXCerT8kJfbQHhasD3L52DgAftrQ3ZP1Mdp/tuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JnzO8xzBMHdRnwyljLfwe/a36XN97UqdwUj+fHw/LXQ=;
	b=235pfLLQz02Ek3TXsku2hYWWjt5dCWf7te/iHoatJ27QPqdfGPBho8GkX9uwzmj5/s84
	 gRz/OfkBgxk8Wa0yT/OW8G7LRmgy4cxha0hr5tRs0tyh45Tq6e04tkaR1FrWK/tiYjIyk
	 uK7/0kpRAA9JeukUTi3IZgMHOfZNEb5KwIspZknNv5HVAaTlDlh1sLBFpTRlhjUSE5MHO
	 QDxzDPQ2sSkh8+rbVSvbOi7YsJEmumOvuMn2Zfe5fldCI3djLJI/zdnBmH03JJQkvnhDW
	 Q1qvc1DpOCa8+7K0/HeVRpSprPbaKL1+kEvaQiQY4PXh7Qz12tjYq1UDRWTo7GzGbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ks9UOWRT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E966A606A332
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 19:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E966A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ks9UOWRT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so6203665e9.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 11:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536560; x=1798141360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JnzO8xzBMHdRnwyljLfwe/a36XN97UqdwUj+fHw/LXQ=;
        b=Ks9UOWRTVK+ezjptX+cSG5gX9n57NubBtM7UImunbaC8rpqxYzZwdbaEq4GuKyRXBr
         mQPFzGSat7JVsHVtPXwQNcfT6OiiTD32k2RuwD/tdgq2oVWxley0kQiiaO/n+9L9hgx0
         8Qk+JL7L3IVGAHuOdnDXv0CNPXFjv6DwSEone9eBpvRvsOh3emzrPghHMgh3zo/6cojY
         3exhIGbCVO9ZRmcwQlCP/sR303dbvXqqSRWBA3IP9mifqkbmXieavu41vCb+dUohK/nJ
         iaRw/6YAzfvFTLltp3sOLmMc9UAy8tgx2tMcfemqFEhg3n2KhCTjBbIABtr5d9dRb+aA
         fTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536560; x=1798141360;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JnzO8xzBMHdRnwyljLfwe/a36XN97UqdwUj+fHw/LXQ=;
        b=DA7jVHlvFRn6lUOuH3kJNu3Hen5+RVWCU78+Qrhv1pIOnapFN79Rv5/SGUJzBp0iFL
         kTUvDwstZncF/cQ3d/G4KJfs5g2oHY0hKE+ilFwJci7GOEMSJsNLZIhk7pkpyosqNCvb
         KeMd2mtYxWY6Pxg0w97bXJzvkm5dysqIYYwOhUe5Db0IDL4MuIbJ95YFuNCax5fZatUt
         O5gn/T0Yta44QBJdxsDb4Fft6SSf+/w3aG+/tJmuZByqxtzM/x7n7A+47fzmXVhLFl1I
         g4RHrHIPPBXuSQMe57GRXN3jEYCMn02Zndz5DTPeKQf99NPOd0HvRWbERhr7kH6hpb/1
         nl4g==
X-Forwarded-Encrypted: i=1; AL+hErFEYkHW19F4KBr7OHtseZMIvPVcC3UY3AB9WWTD4P2uuYp+HzIbatnrYjZoft8F6Y3iIAoauLcM57lTG+Ng7D95zvLW@vger.kernel.org
X-Gm-Message-State: AB4q+uFCscv8trKAOHuq6xM3s5pGhn4pZq+5dXb46tRdqupYL/NzS/QY
	YxH6UirysBkzJ7WYLUbRQBvV8D/PuFx0WC+rzfj3J9IV873lydWTK+EZ
X-Gm-Gg: AZFdTZeBmluorYQuZ0asS0tJOdwmgmiFfRgEMEfMWaCapXPXYObcBr4DiL0HAiHifpe
	xZZvupw3JlIEdxOms8on0FTGkg3AiGbXwNJ48TaUWR9j4QsklWRgjO5jRET3Yh1GnBg+OEN6iif
	rFiMvdX2bv4GfmfWtKJGjdjPSpwVHZDh6vEWPqWyKpprcIKdM0rILfi1nlqsyDfavVN/rHDPtY0
	FJBNFh29OOMA176pEEZ9HrM7srmqOa2F35rBDf0nux+Duc2Fi7aoEhopf/UEtHNbXZ1CJgtcOiF
	SiqCB5FIuj0Cxv5Kmi6TcgTAwfy8DkVAP4SSpPf8DtxSEEmUzN5cxh8wL2QrPqoCIBXTTwcfi0f
	L1fJOM9snO50Md+CK1HUmLFQHvyDxIqVjx1ZP7SqfJfGX9fIm89uComNf1RixvaN1ggljcqXBNk
	wxQn1svurTlLvFO8uEVX1ujBKfq/33eaDRwLXvDx8K6X82VdYgAZKLtOkDVSooVuSz8Zn9kVQZ5
	gCzB+2bDl1wNIDX3YAVvkkKqio73cWd+nNP8a/GAMHDUHroZGf6pdNHluz390EzAMqvwmQUX531
	u0chm8kLRe/e0TGQbEm0J4jOkrgEwOnkok88Eq0v05hMZAY5mnxQPRsVGPY+LwvfTbXRLh83rPs
	y/mHXJ/4oI/DG1D5w2SjvYbor1+YtT5+hHav12Gn12HwC9+1U2G+Ty1Q+GrxQFsrFgeRLelPIMk
	g+lJc1JbT7wyYeivzeNfTH84J3TejbUG/llrtXYghpfRwX6w==
X-Received: by 2002:a05:600c:6308:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bd9e0cc8e0mr52893055e9.16.1797536560411;
        Thu, 17 Dec 2026 11:42:40 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:39 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 1/6] platform/x86: huawei-wmi: List the features one per line in Kconfig
Date: Thu, 17 Dec 2026 20:42:31 +0100
Message-ID: <20261217194236.15777-2-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The help text of HUAWEI_WMI lists the supported features in a sentence,
which has to be reflowed for every new feature. Turn it into a list with
one feature per line.

While at it, add the keyboard backlight, which is supported since commit
9568b9489f9d ("platform/x86: huawei-wmi: Add keyboard backlight support").

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
New in v2.

 drivers/platform/x86/Kconfig | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index bd72bc156dcf..bef2cfc39218 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -26,8 +26,13 @@ config HUAWEI_WMI
 	select LEDS_CLASS
 	select NEW_LEDS
 	help
-	  This driver provides support for Huawei WMI hotkeys, battery charge
-	  control, fn-lock, mic-mute LED, and other extra features.
+	  This driver provides support for the following and other extra
+	  features:
+	  - Huawei WMI hotkeys
+	  - battery charge control
+	  - fn-lock
+	  - keyboard backlight
+	  - mic-mute LED
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called huawei-wmi.
-- 
2.56.1

