Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819225;
	b=Sb/ooSb1LUFtXVfNiyGEY+EUMbbGJBZcdJRHjZTKzTbP6b4+BT9hr/ru486tak36/y2G
	 1Tz/ytFRjDn5aKPa+k19eqWhlsYsvf27CsSI6xf171ux4KlxBGQ+bvsVTqrz/MeYonC7e
	 PIqyAxpHpdlfbcZ+j2xgVvsgksCCts3JjS5lArMl5i1wFs3Q08fave++xmlhZrmEJHDNF
	 50t+QMN66HlLCi3v9RIm/YhOX48eTB5f0OkLwckJe3aEFARerrSzvrooiyBSxKC2eLl0D
	 EeoQpP/ZJieAdsUHHwDWvTzw/zQnZX/48QiXylnSKQLui8oOa3/cw08yLyJWaAc09Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AlESz3Gsd+dLiV13udhjZAzc2LZpBwz5j2sHJothpds=;
	b=zABIkE8Fa0yf2PkkTuGtQDX0tbVPBfcpH9YHkEsrq1K6EF3ZKigFbWdEQKKGFYUnDO+r
	 e1F7P6vW5Chm6Q3QVBs75BPpOcGBCjvSJRdkVrhkLoluWw94O9igV3UP5wcjLzHXiQzhJ
	 h9k4tr3w3j88DJJ/JU5rwOS6YtRsEEFUZExlCT3pZRPeT49Gm9sShhQdxNVguIeS8hhJ1
	 xt9aHGvC0iz0Ya4/p4mu7fQx8NiPn4xRmK7jQR6h8NG9Z1jA4KS9nwD0v4hALmu1K4PaZ
	 xdvg/3gaEbbhD+pV/bbjDU+dH0lx1IJFWmpncCDafqawBX87Kyr2l2JZQKBqUFW7nMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOG2i6he;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE993606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 16:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE993606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOG2i6he
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso3890562a91.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 08:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798819224; x=1799424024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlESz3Gsd+dLiV13udhjZAzc2LZpBwz5j2sHJothpds=;
        b=yOG2i6he+RbY0Vuo3QtXpNUlGlpWZRNR8URkLcgj9ObUFg59jqMsXKCXFPSqdKXmIu
         HQeS9sVJqr+Lv6SdWMSAyECjZsGJTjc+IeNkiMNhOxgEDb9vZpMwNZw2qOLC17jXOPV+
         llNY53xXAN4r3EC2SbiHWivXnPp7OADwEnXHQdbbyXet7M6XQAU882zZk5qJjrj1Py6b
         J8vwwM62QX6cVsud7/XK9tptbkxv489qNQt3RIGdN+DYzgr3S9rs+od3fMx6N76QcT4B
         f5RVor69MtndnyYlvLPSCBkUkvf6P77xmtcBk4lFxOeDe+kEdkt2PQbSZwbKSKlVuZ3Y
         s1SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798819224; x=1799424024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlESz3Gsd+dLiV13udhjZAzc2LZpBwz5j2sHJothpds=;
        b=uciSZScWRNKzG0OTlGLYIG++7f7FiDCuvVDM6wJvlo4OclZ1XQ1gaettz2G4aPHWHD
         lZFTPXIv3NmG3O+3qsaZVvh5cO5z7ZQmTKFL44ys9bHuZ+cuQ+/oqG1HxTqRQbf8zRnN
         BS85BENM3qCkHhMTGw1AmfzrXH0u9EIAkSQzdzgwNgTt3ZXU3ue1NCsvY9hn/OO5lQE/
         S1GkW/+7s6diGYiZho79/HGp0MIGpkK79gNxRpcikpXKn4QoiwaD/pQnKL+LajP5GsqC
         0YHr7cf8XsTQyyf62YEBtY3w2tFJMPoPd2H8eKc/eK7YOt4WNqr3cr02nKMfb4FhC15i
         anzA==
X-Forwarded-Encrypted: i=1; AL+hErEgyov6mBDcDh669ubPcekL31HVonRcfO3pPJR/94dY2oab2dAae27UWqaivTN/E3cfv0fRLmqC8imrhgLQrjOnS9KO@vger.kernel.org
X-Gm-Message-State: AB4q+uGMU72puP0/s0VsFtGo5AjMukOouAnMkLtmjeOiDv6PX5jjD8d+
	zs+J0REpvFgGm74nCz6Ak1DaCA1ommmemslr+4IIreulwDjBScF2Gpos
X-Gm-Gg: AZFdTZf1cZeD2k2ksHXeYIbGfE37a8KJSvDmpNdmCra1NmtdDzqqCdhMzu5zgdd19UE
	QYWsAkm2+9cyz9JeOWMw5nF1qCH9s063AZcKF1f/U9fIEQ15zVF5sm+l55yLOr5dJZ8Fm37FQ0R
	dLyt3BX8fRguGUqPuf+TeH2oLFTdcQCD8ZkGDMXqU7V/VG9nuEskGVEkyXajQbQD9TPANe0oTQu
	ihLUlPjc/Pj040MyLF0uyFGmIGLr206hHit5R+dlCkBPvQa/SaZOrfWyMk5iXEcc8d4wfa7ItNL
	vj4OQH5e2VpwTDqZQGF5t+vt4N7/oc9LV9F4nOR1edBVihGWb52Oy3ME3YHPBdmJgkZCvCW5lou
	L03xj79Bnva7s44EaPoaAJmIKGSjGZQSzFFedgGtn++lnaEeWGnY4mhliGWt7tszpyg8hyYyhX/
	QyfDAp59j1bW2fC/eoRFWT76lvkJ9/QAJrEO3zOWa9fEfeb4BWpSlIkFbbfZqBkil+eIQ6V1UNV
	kaQxWqw3Uyq/XOEjYGJrBj8uYWLtGnSjs5+2v7QqiSD7YEjpFtKzo4LKPn0hIpA3b+gNg1pk+gC
	S3JPSy8ccKYI9mgRbBtmaw2x3nfL74eIOlj9bckxlSEtuswMd+leGN9OZdEQx4Ht2OlEMt1MfJs
	+iWHj9wcSeHnHYdKjxovWbqGpo/TZAGPayMKmVNVQmjeSeeksRbPW7Ljei2TegvJLFQoO+P7iZz
	0NgRPL6PZDcaBAPKpO1diSbVxFkO5xJoKBu5gBO9kIUHTGhdfoiX0ExXtbJlMct9UMDgqN
X-Received: by 2002:a17:90b:3bc3:b0:3b9:b547:abc6 with SMTP id 98e67ed59e1d1-3bbbb486d1bmr25666301a91.13.1798819223930;
        Fri, 01 Jan 2027 08:00:23 -0800 (PST)
Received: from laptop.tailnet.hchu.me ([175.242.198.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm65615990a91.17.2027.01.01.08.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:00:23 -0800 (PST)
From: holybaechu <holybaechu@gmail.com>
To: Joshua Grisham <josh@joshuagrisham.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: samsung-galaxybook: Skip unchanged charge end threshold
Date: Sat,  2 Jan 2027 01:00:01 +0900
Message-ID: <20270101160001.2212014-1-holybaechu@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229145707.368069-1-josh@joshuagrisham.com>
References: <20261229145707.368069-1-josh@joshuagrisham.com>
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

On Tue, 29 Dec 2026 15:57:07 +0100, Joshua Grisham wrote:
> To avoid this, check the current value first and only write the new value
> if it is different.

I had this applied on my Galaxy Book6 Pro (NT960XJG) while testing my own
patch, and setting the threshold worked fine.

Tested-by: holybaechu <holybaechu@gmail.com>
