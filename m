Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132872;
	b=D0ZmN18VxD1SYvGrkfxkEJn5tuTikUxrHdFkrdJQaorLO+rgePzhFROTofRlA75bL7av
	 7nS375iBCsqSUonmBwHN1S0XfAYTI17NU2dYlSDFc8zGtu7gLI8gpwp9plKxazWGKWg4U
	 CWiXJ2yUEsbVx8P+7XtxTEJKRvv868Fd1f8jcO+5nNlhkeFi+oZ839Z97F4peLwoEaVWH
	 lHoKwYokwNlMriRW3i/t40Fk9ASZwSkl+LiZ38pElc8Q6LIfTGxQg/kQAUqbZFYjUKR8w
	 VUawmtVRv9H0VqFq8SMB2WwI+taQTGy044YGlbEnAOYlDwSUIfKGl31Ko94Avnj9SDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jwBJIWTCkMwkqPUN3HbMWGXUdW8WWgSr+99ONqRYgB0=;
	b=RmRRMz3cNr0ntXnlsiZVkENLb8LO6xf+wfAKIs40Bxu9FW4VD9jyeaFGbvi8DH3RAsXJ
	 QfluQk2FhdrOzx90VOXtFV9gCgXXRJJalHJLrxZ0CkpXQ2uKRGRjXhwjd4blWC2sW8E06
	 VifKf8SnKltQ/8m2jCEJTlv9DjU+obtJkJs1N/pU/BeNUDrgYsirNPk6lE/Z1WA8Fgffs
	 bL6DeT95M2MQvuPdZmjWAFfo0oirHeR1s5F16BeHUKE8twk+yWrz0vR5XVj+ia17MJtst
	 Do2VJd2tldF3VNeBIKOHnIbR5FxArhiwfvQzRrjY4wjS7uEsWV7OOZFxEBbXX7T+/PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTMXWesO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94DB606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 17:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTMXWesO
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b90929cf7bso7675747b3.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 09:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798132871; cv=none;
        d=google.com; s=arc-20260327;
        b=nsP3+VyfI5y3yZnMQydvW2nd09Lx91+XuZKqdP4wZyNamwEWQOvyEJpCJWRumURAvy
         Rk5YbghzcW5YNQtlXZqxvzzDcfZ0e7BESuzYOsWGPUKh8rb1G9m99SM1tnLVZ+1Z+OTu
         +GfORXO7sAU7avXMrUZisMkAdgGUSXmpwBYWnnbTSUGge56wsu8DsGvdcpREq0Hp+NL0
         sqDBB/din8vgtxwXEvXtGTcbEUGlpC0OsUkVmqpGx6agOmARPPengHTkiK0ex0ka2Uee
         AxiqoWJqvBVmf49v9nH0j6o0apN1HApRKNcBMCz7HeMDn9yTKOhC+6LX6CBxZ1UjgkaM
         XKug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jwBJIWTCkMwkqPUN3HbMWGXUdW8WWgSr+99ONqRYgB0=;
        fh=GqCY/lrKtjWYr2RgYlCTkVCSPZ985pzI0Fwgg+f9R54=;
        b=HLPm28iAlnjyvGueBb8k62LO1PuCTnilA6ckiKCOnDkk3eyuxrfZMAyuf8xi1KZjri
         7fQ21clkbbtXkPxQT3D8iRZE03XaCyxdUEkl490OwsXZySKGvCnrfHVYkv1Zfq8p6TSW
         aWB8unMIJjbD6XxndsYjBvw7Qj+uNMr6K/BtmTHkGuInyCcnkelQ+Z++TdiNibS6tGpT
         k51gWWuCD7nqM2zeyjl+v3rY0LyZauc1xbQtP4dS+b9NU3xsxLY7ptNU91L028WQFhHX
         fm7Vd0xfW8Kf9uckYyCT3E0UD9rdCmBsTmXH8zoErmqYluIfFL7K6Eggm3bmQa2KZIvF
         il/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132871; x=1798737671; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jwBJIWTCkMwkqPUN3HbMWGXUdW8WWgSr+99ONqRYgB0=;
        b=gTMXWesOp6DeZCMLpgvliWtgQsP5YePxaP060SM45hVE9Wa4LhXjLx1dp3kMFlFZEL
         tI/TjQi7IMPElHcKzGHf+9onGuZL5Stye7qQEaXjENf2fjLFka8qYL35XnrC5AT6wEjj
         TDrd+wwHTLCUh+Spo16hvOx46BlH6CqkDLFgyaLRlLJeAcnbvrYHlh/zJMqzyfJ7ghOk
         cqxvo2M2fH828rfG+O0G2jbpE4j3FFSoM64V+aK8j5ri4XsOjFu1+o4xCtXhyR55CgRT
         g7nFeE7gq+INfYSLmgppigjPXGmGRF2KcBoAJ16TVWjBZdLIOgac8WaWc3yqTxHKYqxr
         O0gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132871; x=1798737671;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jwBJIWTCkMwkqPUN3HbMWGXUdW8WWgSr+99ONqRYgB0=;
        b=ZcdyTzn7cAF2nLSi3jDZ/EkpAESwW+g3YV93nZJis/FGxEz/18F8Mt7PVq2DJ92fLJ
         QQEVTEBpng1wCeOLXGr8noBuk38swO8BoPrRx7Mo4gQHIZO9NqmYSYciGdvYUPgFuzij
         DSpKka+WDi7eB+tbfkx/cCuHI2Jx0HPQClqvcBVUxkMguk4188szbSgFBPGw3YZuDmSE
         tVFlQWRWwS5sTE3icRcfsT+LRnzVyxwMkQQK12oSoGX4EvLfIMIk9vg/iuBDIci8rioP
         Kz37Y9PC74QFP+P7AnuyAwSYCFxMc/YFKZ6sbL/Ip4EIWLb3PR1YTKr5sDinM894jRk/
         p3SA==
X-Forwarded-Encrypted: i=1; AL+hErEn5rZvYPss/2t9slLrTsytzLcO9v5hPc0zuIEF35nWUagQTDQvm+FLnaWCZ1Fh2y8Wi4kaRsNQPF3GPgShDpq86RWo@vger.kernel.org
X-Gm-Message-State: AB4q+uFniOvoiiAULdGcHMAp99UvJkFo91GzIwG/Z3HAccGmKQU8gPhk
	ZYbqKEyT0qocN0qdpGQGwkspVU0zHS7tlnJdF4HALog1w8bXmmIkgbiowvHMJiWP/jYWq5tYMw6
	9yGoeeUC00af5paiaYT20O5kvVdur8eA=
X-Gm-Gg: AZFdTZexPklZkIVvxFxiSVxVYPdWLIkcLRnJFYbaMR2YGlUeFJCzPLMzDmrYy6ngoxw
	Kv4MJ+4TlyOwY84Et0dkaTzpNKCQLthzwtseu5ZQlgqRrlGrciVopdhlOGUcfA0aCtYaHlcMAyv
	lCCbC5bhCsYmYwHqYh+THDU+IrWlBfSppjcgLNiwiLzSDdW4kHiGHtYX4Mq4NH0U1ZQkIi0wrUK
	K/M2zHlEzFAW48rX5VM/YZf8vncAzkQXx/Rst43Hi6GGLAbTLlhE9J6UC7hnNmG6uizD/cCZYkV
	d9IN2LwNF3Bw/DQxLguaBLaj7uPzfEP5AQ94TTspwoAtMNLieEnXDA/t7t6qOGI22oXOua83Uys
	3lShHxtCik6fsx8s+T5ynATz98hODYDYy8KVn0WatK49X6lOj7EisluE/usSXrykoUoQ+kLmnCa
	Mjx/TWV68+v717zzxoDcC0XNahbpyRQvVWQPu9F1Hd29QMz+KrtBVbOMRAruSyu9Ghlxe7+6pp
X-Received: by 2002:a05:690e:1909:b0:67c:a46:f448 with SMTP id
 956f58d0204a3-6820eb90ee8mr2437637d50.72.1798132870673; Thu, 24 Dec 2026
 09:21:10 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAH1PsxP8ySSetep31tBoVb-njzGJpStpZ64mnc84shn3TJMZPw@mail.gmail.com>
 <3bc2665f-f6e0-40ba-adbf-8777ee008fcd@gmail.com>
In-Reply-To: <3bc2665f-f6e0-40ba-adbf-8777ee008fcd@gmail.com>
From: Matteo Bulloni <matteo.bulloni.27@gmail.com>
Date: Thu, 24 Dec 2026 18:20:59 +0100
X-Gm-Features: Aa3M54qntJ_WLwmBxunlm6BJ_IbtmFMYlZlFIuR8_n53pHDLjfl_uBMJ47f2jr4
Message-ID: <CAH1PsxNzBpO9EMHpN+Bc_Qce4nn-t_Sx6bumYYzFffpeaVvQhg@mail.gmail.com>
Subject: Re: [ibm-acpi-devel] PrivacyGuard doesn't work even by sending ACPI
 commands directly
To: Nitin Joshi <nitjoshi@gmail.com>
Cc: ibm-acpi-devel@lists.sourceforge.net, mpearson-lenovo@squebb.ca, 
	platform-driver-x86@vger.kernel.org, njoshi1@lenovo.com
Content-Type: text/plain; charset="UTF-8"

Hi Nitin,

Thanks for looking into this. I am not able to test Ubuntu 26.04 right
now; I will report when I upgrade this machine.

However, I do not think the GNOME version matters here. Please see my
second mail in this thread, sent a few minutes before your reply. The
filter turns on before userspace starts, and the cause is in the BIOS:
the _AEI table lists GPIO 68 as an event interrupt, but that pin is
the PrivacyGuard control output (PLEN in the DSDT). Linux requests it
as an interrupt, which makes it an input, so SSSS no longer reaches
the panel.

Booting with gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 fixes it
completely here: the filter is off after boot and Fn+D toggles it.

Current mainline has no quirk for 20XF/20XG in
drivers/gpio/gpiolib-acpi-quirks.c, so I expect a newer kernel to
behave the same without the parameter. It does have the same kind of
quirk for the 21AB (R1QET54W, GPIO 11, Caps Lock LED).

Could the stale _AEI entry be removed in a future R1NET BIOS? In the
meantime I can send a quirk patch for 20XF/20XG to linux-gpio, and an
acpidump if useful.

Thanks,
Matteo Bulloni
