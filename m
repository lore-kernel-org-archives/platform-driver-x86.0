Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916481;
	b=l6OujQRjHMcb2f95Dv5pMdBo5xpU7RBohkTNmGZAl2ugIpxYI7zxP/hjXMvVixt+Ncey
	 gjZi+T1tlh5PfbcsfOfOdXhvZqp31DBgHz/pFrW+owys6jOnZlqztUcx3vG00NH7zabBJ
	 OJ+1qqpkevwqs5yIBlHmXecF1tGSvza3WblA0crA2sbywBfa6BfvdNXDy3A2sW5PfsS68
	 uepvrNfQ3u+9Sg3eagaC4cCU1OaiDc4KmuGG4M/PTuhGjbN5DMPLVeAtVHpbh4W43xRau
	 rZ3JkbaPadAQeKaZuwI0XqPOy/i9zgs16fcLe2uuefEdjtdB0L4Wf9MpYKIeb7HfrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OFoavDw1AHC8yEUrsaOp9SqI5ho+bC7qjr8aMEhXnNg=;
	b=T5naFU8CozL2dnfO0ULJ1LS7X8mQSxJDe2n6PiFYQAlFt11qFVPj9kXxGlMz9tepAFDF
	 STwyq0s4gES5pWNH4lHnJmhckSOh7zbjvNZkbb+A1LPGFxwQ48Y6RJZnnxllAutPtFDRr
	 V2vSlPjsd8IZYDRejUO0kxi8xKcQiBmEXp/1VbtS6b+7TFLCwkNOuHFo3WibNyPPrikPy
	 3Sr2qYcYjdxaAuIUdGy5+gNKZEfZEQWxXlLKenTnxCv88uFVBgRf7G30BTz+colR4hWCC
	 UDn2MfUcx/xQRJ9B9aOB0IAiGoY+NDz2CaVdgb7btGVZV9+hujKDH9zwbR7SgryPoTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXuwQGS4;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998DC606A335
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 01:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXuwQGS4
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f269e335eso1080663385a.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 17:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916480; x=1796521280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OFoavDw1AHC8yEUrsaOp9SqI5ho+bC7qjr8aMEhXnNg=;
        b=oXuwQGS4IZHqw0IGP8zWnlp6uGXW7VE1324Cdy1L6QQxfSFqeA7qz6sNnO+Jt6ebKo
         i1nTacy2w+zWGsRV39NRglwTZPHiX+cjT2seIfL9i7wSBlmAkxhGeKJ3oVoF/Nh2KsJV
         Uo5DG54xLa6R4bpR2wUH7z0umyN0y0NSMxKaQdc0mJ2gL3a6QrqO/v4KYOltm6b/KgxB
         3hd0G07ngdXvUrpjQxcUVn9uw2nKUXvrolWxo9cTt+U3L34reed31TCr7s2BffB82eGh
         4UqOQalOe6bmAE7OHjqpTimXMrXgDos0HoXGbL1ex/U2mowHV2ydwp2NAek+DCWvy77T
         Ei5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916480; x=1796521280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFoavDw1AHC8yEUrsaOp9SqI5ho+bC7qjr8aMEhXnNg=;
        b=SnzhuLEz6ZaPb4GG/yUvKOI75ejUeADJebqWcSaFV4Grexp8/h2NX8C2uqVeJuz5vQ
         ISvvjsb7k4+dIi014gR0A+4955m+v/nQhRHqvT0gEzY9ArRM35GC2R4jPwJ8JJXFTPgK
         vIv2R3YsAf8T3VGa+ztfJzdPqa203PeMz99rzDbUh1MTu95f25TK5R3G/gUhtYrfJel5
         AGX6wHYSb/dawOPxKeeDqzVXRQ5R6OUnctTRsXfq9ENi1RaLGc3jUoYssyPg9lDMIlvg
         oprXyeybJwAkHMtU/UbWwcUBcXh2kZvzmwOp9S+sGczq2dH4DVYhQUwLa0axNoTMc5lr
         94ug==
X-Gm-Message-State: APuU4Z8Ms/rxnHkH5flfFUYQ9cFUoGG+subfkcK82JZFvm5Ea3T0QjV6
	wP+/AV/vXWDNx4mDmQPgypCNqCAeVq5+OKfGnB4lgU+nUDk1xkBglDoo
X-Gm-Gg: AZFdTZe1iPAVnHGcg3lFeVRWFJMw7CLbenazC4r7zZN/FfHemUc1p9VAHr6gdww+Oyc
	Cna3+H5aJexwdRVchDQ77zag3ewFHlXgb4Po0I+IQfB6q5la3Lbw1Yw0Xx1yYPL4oSqZSlUmUJ/
	OxoF6AiVLnkbgo/Ez2mIKAOw/DdlZjI6iRtN/chx2QeTEKyoTnekkvJKyKkGM1+Xv230aEsxOZg
	4EiW8ApWS8CSoCjJl84E6HcV3fkmFkpdJGbO2mBtdlcyV0NXGAgad5bemwe4TI851Jk0cwcjHa6
	V9dlk9XBHXN1/U0tCgrhPeva5GdaqkG0ODQUKo0IG9MvcE5n62Mm/zezMoidJqn1g+RmExoeizx
	IbA6SQQ8vpbY4IXEroQv04p6MU8VxqivT3szyJWspYQ3Xa66jVAd9PzjFVCYvxwYKOyfnGMvgcf
	GXwnmF+2R73eb4bJniuge7gXl/eDVJHpp41L53YYTiugL2JnEhrvyfd1GKPV8YAMXjKeGQiREpS
	ADoQ8saRnAVjUXPegDqIcvky08HFRP9LMtzlmUZxNHllM35/G/E1pfPJ8ILbAZBanc65cuP7uIH
	tdM190YaLcbpDfe/BUyOtKfDxum7JgoUFQjPVfnOAZc6J3iLiw8DIlVCpIcNpsrlV04YuRZOzAh
	Vdg/Z
X-Received: by 2002:a05:620a:199b:b0:93e:bcbf:4ad with SMTP id af79cd13be357-949ba9cafe0mr5421254085a.33.1795916480693;
        Sat, 28 Nov 2026 17:41:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2196242785a.16.2026.11.28.17.41.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:20 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] platform/x86: isst: drop members from isst_perf_level_info's kernel-doc
Date: Sun, 29 Nov 2026 04:41:18 +0300
Message-ID: <20261129014118.57344-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The kernel-doc lists @logical_cpu and @clos, but the structure has
neither: it only carries the per-level fields.  The two lines do not
belong to it.

Fixes: ea009e4769fa ("platform/x86: ISST: Add SST-PP support via TPMI")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/isst_if.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/uapi/linux/isst_if.h b/include/uapi/linux/isst_if.h
index 40aa545101a3..7092771bdf4c 100644
--- a/include/uapi/linux/isst_if.h
+++ b/include/uapi/linux/isst_if.h
@@ -260,8 +260,6 @@ struct isst_tpmi_instance_count {
  * struct isst_perf_level_info - Structure to get information on SST-PP levels
  * @socket_id:	Socket/package id
  * @power_domain_id:	Power Domain id
- * @logical_cpu: CPU number
- * @clos:	Clos ID to assign to the logical CPU
  * @max_level: Maximum performance level supported by the platform
  * @feature_rev: The feature revision for SST-PP supported by the platform
  * @level_mask: Mask of supported performance levels
-- 
2.43.0

