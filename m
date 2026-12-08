Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796703287;
	b=IPOGdaecMxPaWl4MTGe2XzV7KSqFICe3Dosq8yi05MEC/MAaxEWvo9h8Lm+mmdy/IBSi
	 LpiDrEMDWmJdczW5lJ/lzXwqUHwXLs6a9z4XNGjMBrReJB0r8+ntbzjArayEGJZrPxDcH
	 5wn0PSUepRoMlg3hallUpj6BfxMtoBDE5XOZty9ryzcrLm8n5qCyDuB0yjrYNTmMZ3BM6
	 tXLe0Z8e66siTRRAug2gGQx0CnAzUj2wE/xeGxZbC1o9EcOjvw4q4NVdXoLDvOvrUQtVt
	 9Tg1kU71a0mCQt5mXCPRvmX1zzAYHSb8PX/quI/1B5UFhHZqZG17eTcpdFDKeKhSnig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
	b=A9zbaN0yTkLQtWGQiVX6WO02L4fpWFUH4vG0HMd4eoSmuQaye3dbaIWFu8BEFtiXwk9M
	 lg9JqTKpf/u6A4mPLMykP6e0XPdlZ7LIj7GxrqTX5pEsrArnrJAYzjDGm4XvFp2S6dhvH
	 pH51oVTeZXwvbeBCfRnSD/UN//MwyoaJSWFEeaLkmjrCKTQBv+5RphvFhP+ofRaPi5QTP
	 i+EbRl+1/f4n9/a1Y6Kb2rc/oTlR9shM9smInhLkIuXBrBi0ROtBD7WAedPTpz+vI6RYX
	 i1tEz22120JWRNxFkLzKmlilppk+ZoWmK+A9Fa4vRz25xNqRJxsjD0RuYgpqpyX6+zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCoiZNQ3;
	arc=fail smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268F9606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 04:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCoiZNQ3
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4939427a12.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 20:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703285; cv=none;
        d=google.com; s=arc-20260327;
        b=K8mDdBATaH8BDoTRP/7WIq7+dOdPoMjLa6tvC4TqtXsFqvG9Ei8chA0DWcyfNwg4+y
         vMuGCLNUPQ104zWK2+liKqmq6VEan0/av7LaYsoehb7bKd4OrWti4Sdo3tHuBylndVpq
         emKtC2lbWkpGNcA4Idv17W+CpOijZGqscximM7J5YeIj+eR0D8hcPxrN2NR/KrflhO0Y
         1eY3I0Rffoby5B+DpRkQGtyq7vvkGmuo9vgD58orb+z+nOs+pYQ3qtDk5VbiYio/Q+/1
         EiR0Cexy/NPC4F1BdCpcjlXEbXusZJRKJGd9Odc1Ds7opnYbUhgy1et7FCjmjPQ43wY4
         QTog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        fh=SVE37wI/H94P8hu+ReJc60lnRu6IdAeWnIeLVoJgWZA=;
        b=j1fermLSKJcWHvL6vKSpTxChRrXG8XismmU3htPsWki+9mnARyztvBfl5hsK2QCrZ7
         FT+SmG4mvLOowMmOYy3F49x5SYlvDdqq4FcVBC6VTl2AE7yKZj4EaUU/RasEP7zC+vZB
         uvRGdySPouR38LhqSQ+DR2IXm71pkZ2J+KoJ9oZ+eUum6p5IAggx2rFvyT++IMEIlgSB
         +S+CdGHaarSFdo1K9Xlxd73Y3L2sX68sfy+QVOG63u2DrmaMlxXKB/3sRgUXUHTK2air
         mJh8i/oyPmWRadCC+CGu1YnqWfe+gCHrwPaejnARFcwj2PHr6e5APx7sXeRddtEVVUWB
         lwJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703285; x=1797308085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=aCoiZNQ3sOFv0E6okTAtwUDTKYiE++67TL79SrQqza3yChb8LteWYe4LIuTmn110fR
         QfNLq6K13G/1c8hMvzJSfJmXwkzjvmsO3Uf6uVV4mrwepsLNGILEY1gRpcMB/18D5ELj
         HNKRDvAOHY69dcypG0d87vmpYqfzevD5/cqMpvk1GVbfJ4MuCLKMiyrwEvD3oB35SNz+
         Mjd5mz3HONJx/WpCeUGekvLCNgj8lSZvYmlmwWFfkZPBOM5B3o6rfspesIo2RUEFmApE
         O3w4ZlHnrI95gF6gzfvVpmTDdN95qz+GCoOrR0LpX95UQoShqfNwA+X/ULKUL20xCJZn
         we/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703285; x=1797308085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=Hc1Z0fYNu43OqaKm6BXWb58uGxVP2tyvnVZyE9sa8YDnLIRTYiE02okNmHSVLGgppq
         PWjZNOGK8NWu8OeAE0OL9wFvn6Gtr0OWbHG5AVvXMqVAmEq2hmWpcuIrM07kSAkTuLu7
         XVpNphWweSR7jNLeI2t8XYL/XDOTAuFSlKx60XKXwEC/QURSpEj+emMY5Nd/enXbliRS
         uoQJ+1JZSMXBbfR76lMmcvBHECtPNlRXjiaTLIdTHlvBnua3jcD3i73Vyt+43SOg6bHi
         vKsaoOYPKP+M3+7nMHgvHtNUOYOajorGTesDH8gsMOYBdKCzZwMLJhsO+ycdi3ztIn4S
         gFUQ==
X-Forwarded-Encrypted: i=1; AL+hErFU2x8xyDA/ylJXsGq9fSMltmduqlitvh5iAtvT/kgXxzXYQl+gPHPiFnnTNvcavRq2ERmAwvgE3xjgBuv0zR06tZIA@vger.kernel.org
X-Gm-Message-State: AB4q+uEDc4/VZl40pPZEMxfREkmA3EGcjNLKgHA4agpGOVdZDvVv9eu4
	Yu+xJmri63PtPwW+h9Nbzpmgr2nKNr/9iLLc6wcqGiUtPgH8tWIrGnMKnwzU2hGJuVyiQ2OHNI1
	Wm8EMrCvz0Yh7/O7DflMqLKbfJQIagV4=
X-Gm-Gg: AZFdTZeKO72+24JBU+NX8ak1kI/v7Airuuw0ZiOyieSgxfU5cXV61c9Sv6p80RxKgDS
	2hlrZGiTvY3E7xr+CGUABSYpLYdSn33nBwFKvGrVPfz2bQV/lau4qRRP6eRUW+ujKeV8Vy3Eowk
	Q1iniLBZv/+J0hqlSKesyr6HjM+PTMNxhU9jL+gDFJ3CivYjeMW1a9XQ8lLSPOBBbxvuDLS2qmA
	ewBuV+qJKK8GYf4c2/FSbfnLjRZ2jgcQLGQdD2UGoBxabe0H4/DoruhBQ0+mcFMAGpK+X3ehV0o
	oi/oVrQJmb1crcNVGli+z/984AD8BJFOEqE+3nVEgMxGtRHFAuJufL6pA4r4lxgWiwAwSFLrwsk
	D0QJP1+b5DlA3/7qAZxB9byr6+nfGH7Qu0hSSsdrX7QWXva+gf8vo7D40zY3dFCTNcAC/Su4XYm
	dslE89tbaaldtsPOezJT6kMw==
X-Received: by 2002:a05:6402:3719:b0:6ba:b1cc:a16b with SMTP id
 4fb4d7f45d1cf-6bcc1f2b538mr6494947a12.19.1796703285389; Mon, 07 Dec 2026
 20:14:45 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207175250.1097664-1-lee@kernel.org> <e460478a-5bec-4539-953c-5fce80c176cf@kernel.org>
In-Reply-To: <e460478a-5bec-4539-953c-5fce80c176cf@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Tue, 8 Dec 2026 09:14:34 +0500
X-Gm-Features: Aa3M54rprSE-YBo0m2BgO5T9ksrb2MmYYh_yCpwyPFFy3XjCDikwsfvC50jxjQw
Message-ID: <CADqcGBnXOEfQ4crfoVz05S6Mp4-06qeCQT6y-6bF_Pd3W+NXzg@mail.gmail.com>
Subject: Re: [PATCH 00/10] platform/x86: Fix 10 critical and high bugs across
 x86 platform drivers
To: Mario Limonciello <superm1@kernel.org>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, Jorge Lopez <jorge.lopez2@hp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	platform-driver-x86@vger.kernel.org, Rong Zhang <i@rong.moe>, 
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
