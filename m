Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745261;
	b=1kdqRCq+0UYE7skG7ys4oS7tTqkI08m07isHzyWzmKkaItZ86bmxPoouZZDdXblF67Yl
	 QZBmV4z9ljGWkoR6ZXlfoQRDzM8v32SIqzl8Icl1Uw8+cDnJ0M1VyuwnRbs8WIZNHJAvg
	 X1FzclK3QAy/vTyHD+jmizg6X528BX1BQr0EbbutctuB+nlAL+IbF/gKaW9v5tpJ1EM0U
	 r1C3qDBbiEyflUIBc2xaSeoroemP4G4I5lisoJseS6PFx2KIUL9Hq5BM5f5A7klsEFKA/
	 TH2slE9kW8RXlEmWd11ztyQb43Fhm8LcILKx2D/c0fULbpDsGmBRZg96s97x06gO03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ouVubwoNvuJ8MPIv42vulazjWub3LBzebPZwTgpOe1E=;
	b=Tj5AO9ybCzZoFsrJnJPrvtFQcaRUr/yIzZuig27FoTOF5YqEzEF0BcgfUBhZpQBVuneH
	 PbnlcRxJfsXJCflIignmwr3oJs/29ZJsJcVtgF0K/9BIytZvffEG331JstqwjK1AY51r3
	 Qp+t/hYki1IgnRXRj8DvwfUx74kjUlb6dKbT3n7f5mqfxvVRIqHta2uQLaf1mSHx1D0gr
	 Rt93D0RaQn37Bg8QlBEiH6yfpYk0yCnnYRRipY1ri3LOPMWPOufoH5ZsIpw5DJtW1rSzR
	 xpoi+ZYlE49K9W6aFD24i1q+LgpnrXqR2qOPUboUPAreaLNycehTINcXpJSuKgrVe7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP3M68qq;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264D1606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 15:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP3M68qq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso47722625e9.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 07:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745259; x=1797350059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouVubwoNvuJ8MPIv42vulazjWub3LBzebPZwTgpOe1E=;
        b=MP3M68qqF6cnCbi+dLCr0pRQvt+eqJ+ToBjr/wDYXf7B6zGV7kOEuw81szRMtTDtm8
         lc2Xfg5chlJbS/V1Q3pMyeGhJ1YRDSkm/ZnPGLAF+0UK2f6B2ggPws5FDeaAmSkP+jcX
         sTr5oZr2L6rKO/SxUJYQfyatY44KU2PG3fiEKJCoRr/spNWjcTTq3ASUrjvJLFY81din
         HIUiv1b95/jddtrZTKx3Y6wUcg4rw5A+PeN1SX4IeqDsZZj4CwaRckwTK/z93zL695BO
         K28ziwzJ0VlentY+WCjyyJTySbFQMVCk5qdf+BTwAweEfWZT0uzjcVeq1kQT0WLdmZI7
         3uyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745259; x=1797350059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouVubwoNvuJ8MPIv42vulazjWub3LBzebPZwTgpOe1E=;
        b=b7leS2Ta8NXeQfO0WYHa1u+AhgWpSgFU8OXNNoGXJnvmpTGqRv8xV0UNDLWf/0h2vK
         MYQj0zha0mL+r0jPXdi+4Dx1Mth9GCDRnmpP0sXWOsTzz2Kk+m1Bnhe9823xNNlKFlHc
         IOr48kX4UQIFX2tUSbgzhWoTTU2zb2J/2T5lLKiK9JV44AlAjknbKNKzkZYMwjGlkL4f
         aHjFxMIi/OU3/hZif1Cha6oA7+sqTqMlRHkkcU0H4i5XvIRg6nqq2NAx/KbA2mzK5DEE
         7nT0+SSJQIFPfsl9PdFphhRGmfj75IB4XZ06IKVAWMzHEAs6BjfbUFP++mT+iGiEAzQo
         BjSQ==
X-Gm-Message-State: APuU4Z876PxePnOtTMRal5/B90W5wa/tNmFXwJl63ICrJZi5qkF7bn4g
	CePUo4WDANGPLmZUmRo8P3rXtyHHwslKEp0IaMf/xdLRopoMgPnfxM+2CKTOCA==
X-Gm-Gg: AZFdTZd03mVPDqSzGRwdpGd4ESTklsMLyTYpDt3g2DrVpUh+SM9UfZ1weSGyCqn1MNn
	zQkF0otBAT4DBUlaIjJkJcUHHyy2SmjEd6K5fuzOb4JJbNwTVfkbeHap/cPoNZ3RKSuzb1El0+2
	K3/xsCt+Sw90ia+tPeK8g6Ej95NnOlLVnLk5Y1XzOLjN2gfaY1zWmbdPtGCl7d+d5ZRjt2yGzut
	auPJqBCIEM5VypS3U8rQSqQM579HKDyk28XgLe0v1B1ZWEAbMTEMmsavjlhetpN8q/uLpTj4HUK
	umF5kBGRYaJ+lyi4WdeNQkghuDiP895UBUUMcRDmDlPgqbyuddyssmChTtUwFBY13k/E5McjT1W
	7b3nHLKvTtBqOh2klV5UjphexASpu0LdtdSkJAoYAvfldEqGFX965+wbn7AGS5vIqCn24ZVkkM1
	IIbhaUdkPJYFmQ92x3d8xTiLd/eBB66HJUs91L0b7BmY49X7jFRegj7NYcfcNW0P4kO831AKtD5
	TNe2zA81Zr/fdJAUYeeMgEoIuVjnLunsKWRJvgXYUkZ0lNw2FBPv9n0hUToOBuhdqlRIV4AU34Y
	KZV+fJrQHh7+BLbNqRnddGYrdWhFzEqmvdmdANXFOGIijrXUme3bLc97/+pgPGueRmuj+a1xwzX
	ei0WEIRXcaaD+oeWDHw==
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr288882545e9.4.1796745259387;
        Tue, 08 Dec 2026 07:54:19 -0800 (PST)
Received: from fedora.bbrouter ([202.47.63.86])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm34949421f8f.12.2026.12.08.07.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:54:19 -0800 (PST)
From: Muhammad Bilal <meatuni001@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: jorge.lopez2@hp.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <meatuni001@gmail.com>
Subject: [PATCH] MAINTAINERS: add myself as reviewer for the HP BIOSCFG driver
Date: Tue,  8 Dec 2026 20:53:55 +0500
Message-ID: <40741d507b6baae4acc20c39888b1cc1069292fa.1796744766.git.meatuni001@gmail.com>
X-Mailer: git-send-email 2.56.1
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

I have been sending fixes for the hp-bioscfg driver and testing them on
an HP EliteBook 840 G2. Add myself as reviewer so that I am Cc'd on new
patches and can help review them.

Signed-off-by: Muhammad Bilal <meatuni001@gmail.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index cfce3571ac01..ef2fbaa99f89 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11965,6 +11965,7 @@ F:	drivers/iio/pressure/mprls0025pa*
 
 HP BIOSCFG DRIVER
 M:	Jorge Lopez <jorge.lopez2@hp.com>
+R:	Muhammad Bilal <meatuni001@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	drivers/platform/x86/hp/hp-bioscfg/
-- 
2.56.1

