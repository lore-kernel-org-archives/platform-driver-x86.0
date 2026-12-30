Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798656896;
	b=QHPXwQlggLaP6bPikuwmOzdeRNj3ZImQhnQPFtCmLrDXQzl6ojusNPoxeBe6BTa5dq+n
	 MBDYojIfLnI2j+2KOSyp1FGrg0qpPxo4ZBVRIDv8HmvXMLepU4T7Ld8V9unFV4/cneLgL
	 Q0ZBayKmsk09ml0BxO4ipgue3hmeCIr/oy466rgQnqpqIvpEW0MIl66K2zJWAQYC9SnJS
	 U/vtaKybduFuMvmBXF1K/hB3E8WOgzRhXlepzNEv0k0kYIh5aSBwFvmRFcNKw2X3z55A4
	 pPQUCALX00gkG+cbh7n3QWrSidOU3UJUZ6Bf1YhLrlYwJxKVQeeLr14igYaueu/4izw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
	b=4UKs7WO4OpZNGIJspPq9+wpPsjXCgrva2GaZ0NBsK6vSrHjdrbIn4tbqAkTpkyhSbsPo
	 c9XeyOjdaD1a/vcBAL1pdExLgYgj52CENLWY4mpBt8eCBzv6OIwpbDtFFB0dBVizDpaBS
	 QQBjf4d0lGVFRa41cO8g2j7gtLVlCrsYjRAALZUKmfEqmt8wNuPTAJK84sicBfrTlLS8Z
	 wQWc7mvaZnLwci5sn08K258gx7o8iQOE6CSCc32Op3VO7ORcsSS6bSNZ2p3kXEOQR35ws
	 kLl0/qzloH7P25irYwtrhmXokp3H07Es+dNhqW1GDhLO8RlCtLFN2xMq1eDH0X2Sgkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCd692Ro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5109A606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 18:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5109A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCd692Ro
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso209348266b.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 10:54:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798656895; cv=none;
        d=google.com; s=arc-20260327;
        b=SmE+SwGD5usCfXvsQoepOPKWFyikdk1i+rdo/IO9xW0GcimWRyshC2uK2aB3xYOEN3
         ES1KfUV3/ZAXGKgl3dlBRO2Ab5rGVqK4QglcD8BfqlA7dyFltX5XpVwQHlgcfKrBKamZ
         qEmvZfA51+mfGlxus3fabINB8ytt63ZldJBkuYvS9Kii1B/dL4KfIeDHb2HXAg4HHiju
         ZQ+m0Wn6PmDdplgny1DeskTAcV6D9K+6InHzgNZhQOPcZek46ZIFLokecDFns/FDA2po
         CHOA0zP6V+aQGPBDRK8o7pB/vJ+n0NePM5tX54dvJx5xt7ZkYrFDCCaHcPvJfM30yL69
         RkLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
        fh=BhkmFQm0/tEjQDnnx8UA9R+okuLo0Dc/YVnFe2yydDA=;
        b=e9VA+CKLNysbllNklTskjEtbSV8LVP5wD4uQG4B5W73U7En2spvwHpXMADT9YIUZBE
         LOF/w9iZnu0o1sQlQ37Rj5VMkG7Vq2zSBp3undvkUJjzLxyAPOdsRnj4V+WD8KhFeQep
         nnh3Uzqk6zJASmoemJIZG7gsXnPACfu8u3dxS3Y7+iML2P88dd1Szn43XlCQcqz9ntj7
         8LqzzAwvuQOcupqjG3dnjIhpiZhWkODBQGykw1JzXExtxowi8NVwsJ9ws8AIvjdCDGbS
         k9tFWukUV8Vpnbr+at4HQ2eDB5Uam5E4QLI0XpSoUgCp/saNG659j88gISmj12Kdax9k
         RkIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656895; x=1799261695; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
        b=CCd692Ro0jZaikZJjC62fjhEGxk+0RrlaoXa6ws0G05wl3ryYybDFSUi0IUKpzDPV9
         XezbJdgSEvMZe3PaEurfysT+JOWsHiK8kCEulNXV8l3WP5ZrR0IceE5CXAxxmxNiqxcn
         KxOp2XPcssP2slniPDpu2tjFkDbH19tjE03qxHeopdSI9bNnq0XBKOWu1Ismv/DNMbcr
         ktirX5E11yKVsSdZc5bwjtru7w461jcuzwuZjTpK48dU/Oq7gIt16rP/d9Rf0qIqKkZD
         gABYSynuXEJZVa9eojHELplUyK+EK7/JzPFkqdJ7mkzJWTbxJXxQyLWZOMNA/FVsIJDj
         c4NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656895; x=1799261695;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
        b=hjGeeM7/67AA6OKEWwEbQuE3VDwXOP2Mxaugo/6kEeAcAGgveu7SMOcO/rMIAqbi1o
         D+LYvS+Wnwfp+xSgRvkGdRLWuQeQMSin7qcb1PC/ZkDjs1oZ9okF3nNkShI11tFnj8QA
         8gU5AHKY63qG4Wquy/2n6DdTQgVtB1M9/Uq+K9H6itWHKtq2aY82TFStjYQjy7OrLQek
         Z7LInpKNKnt7B85O5AbjlpQLTEinZ7FHyEoX+ypYyMJQjSM6DX2slLjSLDVOOg24vNQq
         5Jrwp1BD0ETn0jkLdcZXH1QCu8z3uds/9Z5OiLfwjrJQ68fpz8C8ZTWMdaOSQahQLRYn
         ed/Q==
X-Forwarded-Encrypted: i=1; AL+hErHh07D3QIF6VFBiU7rj4q/a4QlZHswEnH6DdJuTG4zK2gDmFbMUuCggrs/TKeK87ZRpcBZ3T1kt3zEIUMlJaPO7XjeE@vger.kernel.org
X-Gm-Message-State: AB4q+uFCCyMkp1rwy7PRpjy7ku70pzriTw9a4J5WEo8SkMuNNQOAeyIs
	/HEhbUNUd/mrpyPxQFpGs63i0GO5bTb0VpiLUlpGkv2dtZxFT/Fms9nyEnTpnCC3ZnIJiI3MvoV
	WLGTZzjnpE0gcJIgKSx/ANhZEqaRyS5w=
X-Gm-Gg: AZFdTZcO52mt45Vvx2/L1oO4gIx8QeulsNvyPjHE4TMQVFF7Jxym2k48kZlMQAS4Aiz
	xpjMaFbhBbDamJ7mhi8TEMSq06GgvXXw+NQhLkY3bdqy0Emqobdk1xokqiZwMX/w64ZfdZhrIXx
	IhMmEsz1BtpLQqfSPFPxRTH7uqTb484FXxSNPY7Q0KJeZRN/5JDg7PPZQTuSu+kD+uFhTm35ebG
	RlElXLkD91TpqtY7jTszyh9EY1ugEGX/xn9EM6NcF8wQi42o8XUjj+mZH1mj1cKpOZymUYDrr9M
	/56HGqj7mK98a4U0D4kQjWGytzCWajiXJ48nQkDI6G5kSUHxaRnXqPnTf5ip1l8r5wcM7j4TYWt
	yqAaQlKGZ5SamZoFrgjELBaobO8JiZrC/KxoxJEpys1lehUOYexqJRGiOy/mNxRZKr81iuUZYOK
	arfe8xHaOtfOO0cdV9Kl2KqcVQWf3v9pduYux5q7x2iw==
X-Received: by 2002:a17:907:3e84:b0:c52:5d38:c205 with SMTP id
 a640c23a62f3a-c59ea82c1b6mr1496886566b.35.1798656894734; Wed, 30 Dec 2026
 10:54:54 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com> <20261230175347.19935-1-me@ciderboi.xyz>
In-Reply-To: <20261230175347.19935-1-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Wed, 30 Dec 2026 23:54:41 +0500
X-Gm-Features: Aa3M54rLP0s2G8nze4tQ4B1ZI6wn22viVSegv546PNm0LIJas9SdsQcGbusIAiM
Message-ID: <CADqcGBkwy4taSQ7gvCucnWtDHoY2CTz+-XeJudNCHFD7JvRRJA@mail.gmail.com>
Subject: Re: [PATCH v10 0/7] platform/x86: hp-bioscfg: Handle plain ACPI
 strings in BIOS packages
To: me@ciderboi.xyz
Cc: jorge.lopez2@hp.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Is the zero-length CreateField workaround from v1 still needed for the
F.30 results? If so, say it in the changelog.

Please wait for review comments before sending the next version.

Muhammad
