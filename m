Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797230954;
	b=eXw6xJd447ak3VGmIdv+aywR8oFNFMmV/Oj/OqBNJuSOZRcoBR+w9Xi/MAXnpPgHv5Kd
	 h4442C420aPasNg+hoVqdhEdsdyd3nVBz1bRpEDnHwmdCOyphNvuIOILtGTheIufJouuf
	 /akxVqGDrPVUm4SwEOMS+znnthuoJYDhRONX6x/psHsVFa7cVktG5VdfK7mmXwNmq5dFC
	 SQc9ZpV1jpftY62npkSGnCw/nzOQGMhmRdsafBQhWdyLsTE98VHQZV44IaAEPwsMhuWAm
	 7q+f1AGiNe1UbdJbCzHIkRdy+SlFMGtmAn2DCQAkTqVdeaAGsl8e+fcpBsU8itU/0KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
	b=xrJr9YpsY5O9gOEnhM+dGgFaemUxJB8zcgUj+uHIgFyRibcshRk3knofqJNZBI+lmhH7
	 zG07ERkjFG8KZdYXzoTu/rLsW2JLo6u2FWOpLL3WGG9o1jg+SxMqSitVSRyWF/txDVrDw
	 phQdd925lAQhEG3hJejekfSkj/wWyk1ycqCDcOftWR2G7k1asqlS8xd1kVHKcoRWfCS8l
	 932KPU4gtdKUko2+Y/G83aznB9sZxZ+yZbXy3BctGdsCR35MYmourqaCfMgkxZcg5MEnj
	 322Si5hRB/2QvXnHI/Mi87WQHmoiAeaMC3lmeovHLlaPROBsiBypV2s2mwo+Fi1nYbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT;
	arc=fail smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7CE606A32C
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 06:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7CE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55eaf398dd6so8825701cf.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 22:49:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797230953; cv=none;
        d=google.com; s=arc-20260327;
        b=RrNioHEnBaymj8iTTOPSyfO05v7TsnGmVS2SJXSmznm1g6VyOxxlLu/z7RYd/JvOJ/
         Kez699uV+I+GHZ2q2eSmEk+oAlRTDxDrASU6Rc55Y+JK5ETcHU3PSQZXWnYpTPRbPQ9I
         IopBPrHvaY0FbqIJkp+rJ94KJEU5596+3qiB5fmfSeiEgOAY+Ors3FVwtXzbR9NswAZ1
         JYzKDbg/uICf4ueHb1TM2J/jkHJZEEOYA1JQ3hlGiduGaTWZ+EL/BzVisDkjc4JxIr8c
         HYICh+rJWtd4Mk6LaY4wp8h+GFVAaqzaMFXldZKtdgFOsYouIgArp38mHkfR2x/7cHjU
         dxtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        fh=V6k69Wa3NR4GhRvdF2g1NuTqzj2kTALg3XKvI7YHh7Q=;
        b=R+yaFFH5DFgEs/Noi6bhI6Cmf4rb4vJnscZKIiBHz76UsI+Izcs3C3SGYR5deRqGZ+
         09rHNFGYrAk5dmirhkvo4xO6gYlkrxNsCOJ04TG8SyJmd8FzOk0zXZ4MjIjLoRdBpdYn
         h4mkLXAut65RWGI+HtBPE/+IVa2+nSN4LRziw4vahiHduixXcjrLwaqZoQ0oiUbHQjSC
         mvsnIgjrU/mC4kHrDPnYKr4vxh7JlEUczi78hVlDX0SHve1rONyV4bcTrpSTYKeGyr2N
         XRLs4f5f/l42tiNgV6l926ya78c1wQgcBrWK2ALv6XYqSpTJS/H21XQgXuN/wWYDf8jx
         hJGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797230953; x=1797835753; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=0qRgd0dTx4XcYzjgM+ZtNXvG5dcSmB7EpKERqfGOvmo/tOQIPGo8ctR+M3a7IIEevD
         FqJltmH8ZZd8YtuVR/pM5e52ZO+14Em+gK+S1BH9PalHWQtS0zapAP84kGwicBMgOIlc
         JIOg03mdbcb4utlQlToHyeqkrX2Ba7vacnbA5JDqtgBRT6k62PRXXTWbYrQMPRh0vrWq
         qqs7KUVSrNB3Apz4Kdi8KUMJIKJFcLjJwukOuvHuwm9eiaagr3BA+QvoAWist/RVckrV
         DqAFk27heYWK1H3dz6qb5fpzbrD99/mggywvBU/apkICHm4ZLsko9q28Pb4i5AAVbeGp
         M48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230953; x=1797835753;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=Gdw+VoBmJ4wzIg0Cn+53VYTI0sENvvZL1R4SjgaRDrAw87AmB8AExuTnL5rUOx+foH
         cHaxFqBS7XHIiPFfvkDbr4Bbfc+q7ZfF+zXQKhTsrtbqlko46K3v1/bcTDsBxnP9wPIH
         6GMr1bjiP0ll7lWsuJcmj6cROkrz+lw4yxPkK9+pU1JRhpMgPNKIfnD2BSvOcbAhh4jk
         LpXjD6wjLxVH7s/ZlBUYU4KuEmuazQM0KAf5mW5oriogt3/XXQIEG9WfOTj9fgFUedjI
         pG5voyIlwiK9xg7GHB8o6bkBYk9cyqNdrKE7/Q3wv05S85OwIyPZrazsw1Ujk9vdlJa8
         JBRQ==
X-Forwarded-Encrypted: i=1; AL+hErE/e05L9RziyRNEMCNSm4RmtNKd/WanRuGDayW1k+dYLcMrBwh9ox6ffxpAd1+1soKum8qyPFIAAWLmh7eiuuHfpDrR@vger.kernel.org
X-Gm-Message-State: APuU4Z+QDo5b2IEd8d65TuNEN4N9AqNmcHvVkQGBvRnVQQXfT0+WxCuH
	WUBjteC/tNBIb/kGT/X3sGqoUvZIGavENrSVxRn7KLqMCik5EHRbHWNA9e74xsxED985quPHVRA
	T4X3ExFf0uUFfvku+RyzbPk0UTpClG7o=
X-Gm-Gg: AZFdTZdcocGZ1txgIMvAYWMmFDi+gcb6rM3qcpJGqAiTpa2iJbqUMJO9zvf8rM8hIbs
	wExfSNMp5We7hHsuO69b+3ElYKqami3ifBHkRr9bXYW+cS1KzwcqyIL7rbh6D32Ll77oknXiukO
	vT/aWrKkuj9ckaNwA7KFQ84mtVA0xTKHeDeGmxxkWpSW2Gc/GKmkJZET4EdNYQoPsmnyqlgxCDC
	8J30xjvrUGbJv4Wph1dCE4lTXf4yM3mHisg5r9X0dZ0HBHZknsnKwpRiJmlLSribRhvPf5tzjTx
	cjuBLNsAnlF4U6Kh3Co/fldkEUVhGDFhpE4PoQoUjBtXxeGrV8QYmbm2OZ5q2prGvHGr70NBzaK
	PUfEGTgEqAGOJVZ+nLevPPTRwimjXFtzJ5ATclFvBSeuDapeZiX8C
X-Received: by 2002:a05:622a:1792:b0:55e:e89:9d7b with SMTP id
 d75a77b69052e-55eab5deffcmr101871961cf.67.1797230952692; Sun, 13 Dec 2026
 22:49:12 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
 <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com> <ax9hyuteZftNCEZs@qby-laptop>
In-Reply-To: <ax9hyuteZftNCEZs@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 14:49:00 +0800
X-Gm-Features: Aa3M54pajpS3NN-Fs_gF_mocvLwboSDQe8BL0Xpq3H2oAVqH8DDMqWM8pjm68kY
Message-ID: <CAA=we4-uBwL9rEkK4TVrjm3hqM7weKWv2KksVN_3F8J8MzNXLQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier registration
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 26/12/14 11:36AM, Mingyou Chen wrote:
> How about add a stub implementation to avoid the undefined reference
> error?

Sure, I'll add that in v3. I'll wait a couple of days for any other
feedback before sending it.
