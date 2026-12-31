Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798677420;
	b=yIetZ9Z45mNznoI2HA2b3aRCrl9pkVEt4kn4ysnXaCifuqBGyx7f2z3I8tr1gjFciahJ
	 vspFonNpoGR3nA/82IwDsC1DCgiuLsxhsT9Yih1gPUfr9Foq4eol3+re+YlzES4R+0fo4
	 S/Ol+9GfPvsSN/xdzAuAOYjd1m2YDkaCOJojnvGXfq423y0ZsEKRMWNjKUNra2Fge70FN
	 3l1d31SYF3YAeLABaL8fng9UCYR6T0XZpi6GlDNg0cmFwtkqv9qvVPMifYJQPsn0DNZhk
	 yF8NJVjaK4iG1YDfa0nlnKnGdAWV9Tk4zZ/vShu56HGhJXOwf6BMRAJAYsmrTtDq3Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=823rEZz8A6MpbqMXBo+OicSrOQPnkNStbsmzkaw8sJs=;
	b=WEEyBLHwjpgScMN1a4aOPiY+8i9MVSqOo/TA5nVNhJBac3wq4jmwz5WSftFm7+jz7bme
	 VgSae7YZD0hkVllBgFexBQf3CWiAeJiPwNNCvvjPITNqVemEH2nQ9N+ctAr8hPDGgg8l1
	 WHwPFEI1ZHse1SxD13TwyxgFnVZMXJKzmuuSoKU97zofwazN/zuy7PNP/xS6FaBNxXGpc
	 +D8XfPgbU+YA/W3ch0LxYkBfH/+nZfabWYBqVJRV9JPhn2vKTtdlOEL/0o3HYS21mAo7p
	 Jl3JUI9fudDVlRIsLBnNao5ZgVan1P4deupDfSXaKQyBOwLz7fJO9V+PKcT7JqP6y1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqX6F7Et;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5361606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 00:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5361606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqX6F7Et
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3bec8902627so74584141fa.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:36:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798677418; cv=none;
        d=google.com; s=arc-20260327;
        b=snxjixeETnODR+TtIxXRBh4KGAN+MOx96kORqiGxmdO3YZb7GH28sGAxDfr6Rbk4rg
         wtnPdxZL8gMRqVOlqDMKRJleQL7UMsI5WSpR8rQ6rykWR86XCo7+nrG2b6JPPeGNDw9R
         J63O0oxJqAkM9qX4hDEF1QiPtGm7T0g7xp4ccxzbtHAYM7+r9Pie90ZdxTOJXh2JJRNh
         FZpgPhWuI+jqhG+gdWewKVvjgPjlqhBalSbYq0+FwQxQQ92/4z32a1cm5rra16qmNgTw
         d+bHZGN0XtlW1H4XMCQZMb9cEZNduqlaXFQ20FxdHqK7mnlIuEiJnf/siCK3YvfSHtue
         2ePg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=823rEZz8A6MpbqMXBo+OicSrOQPnkNStbsmzkaw8sJs=;
        fh=4TFmoiB7Ovj5St5OJ8r9TW+C9MAStXWWiFAL9C3H3/0=;
        b=IJd6UMSn/mHoVJzIB7heELa2uM2UtCyGlpm3Ef6dR7O1wArxT7tDiShNR+LyzTg2lT
         2sU+y7/QK+x2MKT8KvGQAwZU3HzNawqNGkmi35eg8sXT04YZUvL6xL+oHsKZkZOT7fOV
         CHRDF+YflXq/uqeKqpK7w+PtP/MYaYK0QYOtZy0Eg6+CLHFAxbEEdIHPWAsdABiuGnhk
         4cW5vf1HTEy5guQ5i3nb7f7FvnGJtVnwupZjinYeuY/17PIwkMpOJEMu5A12Ryrr3C2V
         7H1q5epSxpxs+aeTyctEWbAk2oN6d8N/LNBx270d1shPGNWIXJCyt4RavamDxejQOzBz
         anqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677418; x=1799282218; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=823rEZz8A6MpbqMXBo+OicSrOQPnkNStbsmzkaw8sJs=;
        b=DqX6F7EtCfF7rf4chZxdFXJbAzKR5RZ5gtM/N9F2IgIyJlXJMapXmO94vn9P1cDOdX
         M2YL8UKvtvYpRrnq2eHFc8ICb0VC9gynb8LdRoh4rMQ89T7BJIYEv2898/OTrU+95s+6
         a05ncpAaFPYiIzlkWHoY/wVcRT0rtcmFdwEjMtMQB219qZVKRjOkl37ql0xYh3vmKKjJ
         zFIKusZZjZ4af8XQxmer9XT92uKgNgRLGbDLIVg8ECmvoejBm/nfsaykhukAscGnGzRl
         06Li+26pNQtIQ0g+200kaD0iqANok0rLvucjvRugkGeQPZp8Pe9Z9JuX+KjIr3Y2qWk6
         VXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677418; x=1799282218;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=823rEZz8A6MpbqMXBo+OicSrOQPnkNStbsmzkaw8sJs=;
        b=enpWLRwnMkbDIzLN2EYbQsqWJcqbodntQjcacoVW/c+RYwkrRgH8crkaEMIbt6QWfs
         1nJwakljq+pGBgOtKovy0BnXPSlOaQQY+GWrngSK6qKk2j9iO2U7z8c6uaFuvOHSERVK
         T2vKB2kuG9sRJutTOfzsWUrX6PEWejZmBu/7rs+yMhOfSkE+J1ucNRG0ub6LDxdp513P
         7eIiz7Ix59GHCpfPxtMTutE9rYEIQvB4R+y7wepJ6VYt+fJD7dtAgGUQNF0L856ARO4y
         8RltzjRdT9CjC0NpPMMu46jwIbn1MX+uRXZxZLk9yWvtjCpq/g5KHFQtohfS2q/liHj/
         eo3Q==
X-Forwarded-Encrypted: i=1; AL+hErEVi8QmogFu5+2CegO+078tVtaflxZXi3e+Hgc2bhO4oe0+6YRJkr4Da70+cAc/v22CiR98dCj+WjX1WbYMUj55NuIN@vger.kernel.org
X-Gm-Message-State: AB4q+uF/G+7vRjA1sUawGXSg5MseDuye/HOwgW3sdWpOBfO9a0BhBTXL
	PrxjVgtvi5uVpkhFPmzKNEawBenjMf6MVZsBs7E9MOAimTDNtB2QdEQuy+2ZkrzG7bzqRt3aLpy
	r38vVbgvsRURVY/b40qFG85oWrUnfWLk=
X-Gm-Gg: AZFdTZdRaA563ClktVUYgPJ8Gqfxgp+YLsoM3GS3wB4B1KRi/wu0+8NroUtNEaqwz8j
	w011JLhl5uVKgJC+UPMZNg/cIURuAHO9bpLlVk655mTZozcp9k7o+Osj7xbZw+T9ID4U/CfCMXA
	WIX1CPz3R8YOMv/JJ9iEYMzohrkcvLCqHXUHXRIUA625Ztk7jLm3mNIFkUtkANhEVEtb7uRQeDN
	Eb77aUa3nakiuXS6IGMqODFaScRIy19TYgdx1bpAu7LE3ChBP2G2xiiseFli/OQuVNw6HkLbQuV
	p/jgLFFTP4x3eZu9JQbXO6/08Dgd0vFiJX5jJfG6ahX1THsFZ6RVXOiMZ41aJGny7x0iaTbD3EN
	Nk1zI7GObmpydlVfTo7ZANHz/boU4fEp4lkvuhkuiyfdz0fEEBC0kVY+Z6p+CNUzPnCZWXFKXUF
	7P1OA=
X-Received: by 2002:a05:651c:a0c2:20b0:3b0:3d29:b7e2 with SMTP id
 38308e7fff4ca-3c25367ea57mr40359221fa.7.1798677417747; Wed, 30 Dec 2026
 16:36:57 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230221906.7937-1-bashar.bh32@gmail.com> <30ab44d9-6734-405e-afdc-e7603bd08e2d@linux.dev>
 <CAL3dsyg8+7KM-a+zw9O+Sd7UeSq5mmeTvoDgx5yK+RX0e=h9ow@mail.gmail.com>
In-Reply-To: <CAL3dsyg8+7KM-a+zw9O+Sd7UeSq5mmeTvoDgx5yK+RX0e=h9ow@mail.gmail.com>
From: Bashar <bashar.bh32@gmail.com>
Date: Thu, 31 Dec 2026 03:36:44 +0300
X-Gm-Features: Aa3M54rEQf9aPd90T2cRC8-gctVUsHCJkDRCy2l7L-sJpYR7kYiMvjIqBj6Oev4
Message-ID: <CAL3dsyjbYFqX_PYADp0DDtDyFDuprgxvdMQnT_EMUdA4Svx7uQ@mail.gmail.com>
Subject: Re: [PATCH] platform/asus: asus-wmi: Fix keyboard LED brightness-down key
To: Denis Benato <denis.benato@linux.dev>
Cc: corentin.chary@gmail.com, luke@ljones.dev, yaseen@ghoul.dev, 
	hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>> > When repeatedly pressing the brightness-down key on ASUS TUF A16
>> > (FA608UM) the keyboard LED turns off, requiring an equivalent
>> > amount of brightness-up key presses to turn it back on.
>> >
>> > Also cycle the keyboard brightness levels on repeated presses so both
>> > keys loop around.
>> >
>> > Tested on ASUS TUF A16 (FA608UM) running versions 7.3.11 and 7.4.
>> >
>>
>> Hi!
>>
>> I think this has been already solved, no? In PD/x86 at least...
>>
>> Either way this lacks the Fixes tag, bit please wait to hear about the current status from Bartuv or Ilpo... Or try that branch yourself and check.
>>

Sorry for the accidental empty email reply.

I'll be checking PD/x86 and waiting to hear from Bartuv and Ilpo.
