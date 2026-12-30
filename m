Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798656854;
	b=HS/tBkaHuqlr8qSIwd66JrQwQEz5VDPBgRg3vQDqRnNjlFME2/jwTEYCCBQCLb337tpm
	 mQCHYRtJ3T4fUrFw3K7lt3JVwE1Vyjcs3MRKwAbvy7Tfda4CCbxhxuxY1qKmMYb0yYeme
	 iPiQFw9meYvMMzDRenSq/yA+WhByUqOs1Re5dRDyEkCPXvCqTKqRGUDnSdbOBYUxNN2eD
	 JX4YF9AsSokDbTBgAPd/s9mV+m+DTIEMuEHEWtGXjUtgFhW1ylVnvKbB+GLVyGqklf0Kd
	 fIPkDtuao33Gs7yZUTtFByw36DK8cPoZkXTLjmBm+zCdbX6qxEiNcWODg6N6VY0HeAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
	b=Qg3XFliUa51VodHp3Gz1b4khk56x6nKw1nUAbr2bEx3A7WWdw7E4nuLF2i8yvd52t+t3
	 wAZ4tCRmzGt7S68bBdpeeKDaNiXUFd43AnyZO+CtddxQbRSpSwpIewV29TerROWIwQzUC
	 s4e2ECnQbCU+0kCPvHJWtABZUx3JLfwTaoPv0M/iDa8usgX9evSZ0bJnjNG/yjmN7R+qT
	 FVxit7YtjPeO5yJOQBeK6lzHZPcFk7v2tJuvj5DKghzJUHxfr8ZkSQc3FXuDZQcfe8Emq
	 Fxs+/AFJZ8f+FLtUSz2xxtRH3UNeAYVB8gJ5b3pgurtH2FYlPSplc/GSTGYSKCSya4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nD1RalZG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1CD606A683
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 18:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1CD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nD1RalZG
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so3302502a12.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 10:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798656853; cv=none;
        d=google.com; s=arc-20260327;
        b=g37wDBbxt6BQNj9pOklW7X7nnwJXRKBo+ScoKrBn3lz1NbWwezqEiEK6vF3KvZOvYo
         ETUXzmbNgFWI7Fm1JUw5QRMMPnTf0TGtitUS3/SkFi1l++TBpinRBqM/epOOoV+M5jLC
         MNSZ5K/0aFtkkaTpTw75OgcjfpxxkZCCZ5aomd1SYlIdEgTMzsdHHXciT/OK6aIuj+hI
         PAkvo6WGI2zoIF8oimMpHOdU0gtX8OMIAjFCOmOTHn9g0mqrV2mCvBZEizsV8l1ynH2M
         BHIbsDBmRzyzJmz5h2ZioL7iqHxujHWsh5yQjRHFIy4mNrnMineYF/FkMnGorDJ6iprw
         QRCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
        fh=z2hVuM4y6EdrlWC49ipsC/7EKxyxBpKqQqxBk4sWXGI=;
        b=ZBVEc6q3w7MNwu94OVOZsaccsEc6SK1n5hhTgKJpT/DOuirs0/7evL0qIDqI01cDHl
         wW2+boiN3Ttzi0ezQUkdfWdqVGvGlR3MOjPsSHSnRtARaEal6UGklvTpMwY514gavY1f
         QL9RCpF4Bxso3HURvh9t6CUdN+tpXXZK5NcOXYRBmUgiDUBtkTYQrvsImD64n85JN6uC
         NjZffOzzhZcGUlc1KaYkpQdj05MMvWuqzpFZ0Xl6FqcAxMKxgFgjNjNI4PXi9Y1OudFI
         J2EBAqgoc/RqfIYRi3bUj/7QGtBXXnhW1Sv3SVdvLCoAvRTh7rwPmCpOYyHLyHCHPOtu
         FOlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656853; x=1799261653; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
        b=nD1RalZGsNyMyTdL6KkgP6UtRaFRb2nb4QxkTsNcIrCKGQB4VIggSrg1Ry3Kj9Nb77
         nI4Qhj38LQrnBjTwlWmpEF7b6ahyf6I/za99A0V0S06VuRuzkgFWrRoIBBrOHJKEIp0S
         hAsOokWSt/WwN6l7CyObUipxfeqo/zTdU8VLfdyQFOcNKBvRQqiFiU3RzDCGMG45sNqD
         eMa1glzEhyzqKnRBKkznP16UDT9AUaQ4QvoWLqktLhuxpsnDy1FVqxBm8hrwX+fYoGjB
         ewoDsg5Us7Hz5Wy+JgpMKkVMYBrrt/IysO33Hc8Jr5WdTRFc0VNJDsAedddNkekWKEin
         pD1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656853; x=1799261653;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
        b=y2/IFwFmujR/LhQuK397MM1gILjXz4gebmHbHvBTgTR9JbmaW9o5rX9xJaC0iiBeKZ
         KOPL8bRpmZOfRFDoSrOY2LiGDifzU080YFDiOjmJA1TeEi4bOso1YkV67RBg6475VGtF
         pSci2qPt0gQYd0lC2vNw4DoZzm0qV5XlukIypD8bi9KGr3OiODINQRJn6En4N25sgKZt
         WDUM/Gv7IV370WWEDDncAHOSJzk2XMGBvpCtQW/iyf+biJpNwuucOuPii7ljeNdJTs+1
         YI+xIbd/DqTQVpzJ2UdYipp3QnLIZ8n1bk/8vU0ZnCOlTmoeeJML8z7CMJPRMlgFP5mZ
         Ix/A==
X-Forwarded-Encrypted: i=1; AL+hErGpmRaFDaW8abQWfzMyJTm3jtlNilQCEN08ZDHkQW3Xgl1fI8ihdK8BA7/lk5r7CQNTribrGq/EE3w3adaXIwij7adt@vger.kernel.org
X-Gm-Message-State: AB4q+uFPZGxYitdqBJEU7cGex+Mk4BT8c2MVLRhRp5uJq4JAqyC94sZ7
	RyYX49LNYQOYKHxW/V9SNFpDpyXFs1j96Sg+RSAcGyqSIPdArr8siNVKRLFv+n0EdNpzq1S/7xA
	2kYTtFWmwqRvZB7njaqNOkz6ucWcb3Mc=
X-Gm-Gg: AZFdTZcjQX53IUUsAi31gJoiEzoLKvOCeyqyGOAhVAKJ38k9gbheqU7BWO4CJOZVlsv
	YdzfKPGXe9hCggHlJgwyv5/rvZ4ONThOyvKFhUfWT322OR+GYu5zPUaJFyW8wUAR3FcRNJfMvP2
	CGxlHLiZmwMkMy8Rv0SlhTLws4rnN+y6vJxzVLh7lgYMgcLsvPJ4cGiKNYkqxokKB+8j15++9m+
	ILKNv9hHJ2t6eHyLlXNwqkSBYEmlUofy+eEmW4b2cJp23Txepb9TqSCSl7/UKtbUkaemSafrUDi
	CjSldN3p7xOED4ZL1s4qFL8p5VK1UvfLoI59kpEeIX0fYdg+lgh1vxtNlJtWvWuoElP5DKYPnio
	ZetDFVPkdTUSe52Paf0LlAyyK3wsb2KI0dAY3T1hy0DcAbfst7APaTzgc11hDC2fHoBR7pHpBbd
	S6Fapz40uichYaVl9blcrhY2XEAYu04p7jkcqmrh4GTw==
X-Received: by 2002:a05:6402:4145:b0:6ba:4ca9:86b7 with SMTP id
 4fb4d7f45d1cf-6d2ffabd41cmr14288454a12.21.1798656852861; Wed, 30 Dec 2026
 10:54:12 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz> <20261230175347.19935-7-me@ciderboi.xyz>
In-Reply-To: <20261230175347.19935-7-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Wed, 30 Dec 2026 23:54:01 +0500
X-Gm-Features: Aa3M54oTbNPdYPf_hzDhUdZo2iPEOM_PmlaxtigNgu3S_E_jOb5v_G4Nrj65qCU
Message-ID: <CADqcGBm6rBTPZ-8xh_1-E2idSB4Ue6-uY_rA0gCBhaE5nsdXWQ@mail.gmail.com>
Subject: Re: [PATCH v10 6/7] platform/x86: hp-bioscfg: Tolerate string in
 password size element
To: me@ciderboi.xyz
Cc: jorge.lopez2@hp.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Why drop the string? Firmware says utf-16 but encodings ends up empty.
Can it be stored as the only encoding?
