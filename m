Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702435;
	b=CXitRyM6vO/s/x/LQhFijr7aIc9e0x37kVhSFY/gMelrgoBF3qIvIlblhsKu7GLDOqmM
	 Cf0OdTtp97HPbwCvGopHXW82/5GAP39TmSARTbDYO7wG/4c3HCC48/Qe7xM8dZpZ5rhXC
	 YyVrC7stWVtzgeH/uB2mVHa/dTOBCxcNt8nQI47wLX87Jf9AXX1CwYGnizrfW3l58yD2K
	 iy0G/s4xRLiCdkykkses9+JbjT+LMqtHGL4WsNpsmY8V74lMr7g9s96ZMj5qR+UVa/SHC
	 U6dTtWDxbykX+SzDqtUpK1fRc7k27Nt30Y74zmL0Y5OG1wql2yBbMH0ZRRnvZY6jZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L6uSv7b+Oz1TZTbgR7fZL+ZP6xFzR5oc7yEUphKch/U=;
	b=RhAOT6QRaawZ+SRf53ZjACW7Mm5yBhJgxt5LKW7qKj77v0ixbnZqGnMWB1ALPR+VXg9b
	 kw7yAd0oWInPeRGnRncD6tZxBBqs0XFjDJ1dTGfL8St7LwSiWz5+ptOEGHFTY4IrND3nT
	 wgDw8sd5shmgTd7akdk4Qqu2M51zLW/Em9DfLN3wmPYgHd/xEi6kUmDFQyghmXXk4kJFl
	 ZxG8Q0Y4GR+eWU69L4WRr72VFVk1J3tRlH8fWCovLQxfpyFMATLTXEsI9rDTu1KtRBnZX
	 BWp+QIb2f41cB72DNP2m2422vpBTHQlXA0+CeECEGjQKxntQv4fqIHzQJPBIpCFPlCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLlpgElN;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4CF606A333
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 04:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4CF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLlpgElN
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4904403c88.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 20:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702434; x=1797307234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6uSv7b+Oz1TZTbgR7fZL+ZP6xFzR5oc7yEUphKch/U=;
        b=CLlpgElN2gXY77QIDJIRY2+yi9VlTP6zkgn7c++YRXby4bKnwFcvClNK1lZZzRm/oa
         OGwvQSyz4Eh9/N6EDATrBONgN1ShRoliHRawhv7iG1VLrbw5+/YPL4HtFbyJTqes1IYW
         Cv/ZNEVnlMZ7hP9fZrow+9dfo2eEYPz4/sLyXzeZXi9FNEcTuk0KmupQNFcXyshYkQSB
         N1ayAvM5cTGfEGSM/TKQC/fTEGZCQ8VG+wCYWEJCJgQ6qxkN1U4O6MJiMiDUZSrL6M/4
         h73qdkB3D0KdLmEMQH5hDmxyJR3nYhGlXxyVHf34viRyCbcH/9QtOftMtDGdTpxXUXG2
         aOTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702434; x=1797307234;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L6uSv7b+Oz1TZTbgR7fZL+ZP6xFzR5oc7yEUphKch/U=;
        b=p3e5b4h4C4/u1qHvD0dMSOkb40IoB6hPqebpVgpk2WFvtWAxkY8MudAKLsc01KwflV
         Jiwm31QwDcjCGdP+hpko901TV4uBKRffOBOxWb0vrvC9E6PzhZaYY0Gs3/7vI/om1JhT
         VfyBObDYeuLyuPK0h1DbGDQXthHUYlV0L0Ud1HD2funpgSHWO+ERMYMNVXjk6WvxCPdC
         oFooBx3km3gB1sHs9yNd4epNR4UdgLnFHi8ZoPZtNKKupGFv08PAO9c3CvRYoIeWTZSh
         0ahknd7cTSIE8awcJZ7XPfDOZkIo/+72yLLd+Pe39ZR6HYNEbu5MHAkAsJh2CZY6oE9O
         UzXA==
X-Forwarded-Encrypted: i=1; AL+hErE16ONn22xGhq4C510hPq5cHwhq2iFK0jCvz8IoBkRPjTEOvoKgScFpW71HScU72VRpK6vpPO68ZskysffylWKAC5bp@vger.kernel.org
X-Gm-Message-State: AB4q+uGjAjBmWq7/PYfzJj41W60Az6zm8qRYAQKfMkyLmoIrez0g7jN9
	SfyAtot41V9r5nKz3Msx0PTgg33MvTbyLhWJ4bpZmygew+HtPrB9W9Zu
X-Gm-Gg: AZFdTZfBmuifNA9UT+DSnICx4VUALrGZ6Nyz7We8JKVC3feJHK5iuNcImZ/Nu4otoyD
	9lEZDTAZCHGfSxyD0ePb03xKjmFoohra+hKWTNCQG834s53sjaOe2h7ad2X9Be2OhGhvGg5rccR
	XzKAhiAYqPJKkuQReNxG5iYNGKiDJ8qZwOcjogE0cdRYO7c3E8YvmsyP1cB05W3B6Wdx5jC7vJy
	U4SG8YxmMDCF7jMmzgmQUfY+/+1ZjGLJ0dH3nqrTvZduqs/uenGiPtECAlLwaHpkWgb7dWNzHo9
	Kchq9/XgreFaSqnqZ1tOla+0xllgwcGXyWlxTCUgcVT8S3DBMxhS7gbNNj5sxeUuf1FzAPACxz9
	5euWnfLmPQRai/F3/Ex6lywjlxK48mKOgFUgmMu1ISuJjxdo/KZw6Pij1/bxjjuSHqBiTbBk7+c
	WhO7qfeBAYUEkDGrQTnLSeMdBcAuSmt5TDHVhDB3/diDMFtIx9oIYgMEngfxqvi0IOkK0DcHRv3
	vDU0NWJo07OaIrVjU70suPcCgn9ZYY9jSy0fiK+5opYRcHmNld/S724cn9mKBlUpAn5xEZ1bDT+
	cd9BaJn5rY1IKGV5WQXsMr+c6fn97vhlRNWZzjqlD7BZlyFO6mE8dw7id/6/M0Rrok+BZK4Mr+N
	paHHZonM2u+VqhazxaRYHohLRHY9ZeA==
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38752139e71mr10841866eec.6.1796702433680;
        Mon, 07 Dec 2026 20:00:33 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:33 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Mon,  7 Dec 2026 20:00:29 -0800
Message-ID: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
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
Content-Transfer-Encoding: 7bit

Hi Mingyou and Ilpo,

Thanks for the review. I fixed the *const spacing and defined the
three feature bits as macros.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Describe optional controls with
    feature flags
  platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on
    resume
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 134 +++++++++++++++++++++---
 1 file changed, 122 insertions(+), 12 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
