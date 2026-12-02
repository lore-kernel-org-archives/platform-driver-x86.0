Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233827;
	b=qVwypnNcbrfvdIHXk5pQnPVtcuFYFfeIkBgwRipYYoeSR17xq+w3ihqyJm5FSGwxXxho
	 lM8HN9Cu5AcuyXySgIysswXabVFy0p551wUA4xTPP1m0JVW3ak+iwXK6DPnmNh3NvB+wN
	 apP5AsQdB9g9mPyoS8g389cBlcxv8V/orQkr/fmc0ighBBMINyxapnjL/4AI3lGgTL2H4
	 uRP3X90QI0OiTV62MZsFZMoNysgQJBu7yPsSdo+98K/Cf1w/kK5lG0ARInNxsZldirMeB
	 3UkDamuJcwZgG1qj/cgWaR3wMnqJnsBcj2Rg1aam5vsgzEMpuQoarTyeA50iRNwDr6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
	b=TEJQK6DCX8OX1Z2Q5gjB/FKsfoZERTWOEJPZ930e0PtrDYOqH+rMdgI1/zEa9BT3jCL2
	 VmgNVw7SNkt1uccM32eCR+rPv2s++FnJAiYeGygQeMUoIPKgDbE1hS+20S5y3go6al57P
	 9y2dGErysrYQd/71McC6CZTBF0jtCAt36HUEtacMazTTDms5+2VlfZcTHZiHkDvVlf8zd
	 9Fs9Xuly4f1SxRA9sHrl7dDtaeXLi9ogL7EhYqhH9HH2uKVeqJvbntDaSLLWvKJ9lKerT
	 H9PZbqGB0cZTrAH8iUUDJq+g9F1y2zmeEtS71CcY/RROhpHJNkocJQqnci0qoSnJXyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSjCVSkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409D4606A32C
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 17:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409D4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSjCVSkV
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2279472966b.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 02 Dec 2026 09:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233826; cv=none;
        d=google.com; s=arc-20260327;
        b=HSeBduF7XCdrWfIyVdcG2f1ETTqy7eL1gI0hdbDYJUSFVuRXYL/ftUM0jW4mnjKHrh
         S3jfK1VTBLPoSm8FuN1Lz+cfu6LnkJ8SGXOzN7obhJ6PUyHukAu6U5sC+JRSVLgQgYvM
         j9AqX2RHZXa0qA+fzA7BCflflLf6icjs82Dn0alpNJJf1VVsmN9m9+NhKZGW7RAuSQTr
         lMrM7RkEewB/TuDFA6VN2i6g9ROYBET6uLXNne9dnN6OU37zBCyqAWupwiN66xWr62CQ
         a5AD4f0LiDtXz44Cx2LWBkUTx6r4xJs/H+aunv6KlEJVZWmsWtSWFqOdeh0/EdG94twt
         0VxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
        fh=cvi9e687NNtOij8bET3HoOLmKeTVjxZUTzhihopSv4w=;
        b=pvxezgBt3WUKlwaxMZHWVUhOy7qb9Alv1ntvCxjUTbyaSEjixAM477aAPJ+KY032Pq
         hZ1zqdPeIuGQnBCkqMeYUdlm2dD6TvpE5bMHk+CR7GtzG0O52qG8RThNuC2i52R2okfd
         KIZ6JBHCzcKUkKCYyjRPOzx5fMxORi8QMqvXGVG9XEMVnTyce6aFkCQaEJ/V8krDDwjf
         4njaXwVcVW0sqzaEQotPu6AIT33wB2jUGEN/oAJ5t9CJjR8JzfIJHqlonNwsszRfrIBA
         3JP92V4WpmDBQzzSzvO0ZwvOTvvr0aub8o6COLG+Gb66CrNfYacjPTlrnMCEFWRqGBHQ
         qYTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233826; x=1796838626; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
        b=HSjCVSkVCV/T0dbeMIMkRNSmhfLjK+GYE1DnHBOOoWQCYK9wOqFmUwKCrBBMngq3dF
         ntvzCAYnWunPZogzt9h/XN8zwyFdwMJqGxm2K/d3eYlNzQlT572jAujzVybdJhUtOv/a
         /u8QtdcxS2e+fJWnL1o84qItYyIjSQ9qxOB0zNBqc3JX5kxjfW1HqGdo+VpPVBmxp967
         it1q+PP+cGpK2Uo1ZqVwevL1PCP+/pYytkAeJ8ovAsWgLIvAfLwwExfdy5dlg/OFb3VA
         aKsUtwyN4oQCwA5CWvVUNDhs05ZQ6thoxN3bcj2QLvZVLcSQTMsIbZvbmt40r5jP2EbY
         KpFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233826; x=1796838626;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
        b=dLI8mHOQQ+vpepPuq2KToIorLB6Wy69A4p+BUDrR8Lm+P7iynVgSeA5JUKls4OKrpW
         eeSMgwmDzcGUT99Y7KnaoffDrtPVHUz8qAb79etx/9PNUEzgvs7zwXz+AXfDtfy4Lh0C
         skGC9xALi5hxCaKYWinDtwcAi98qGXPAkyd49+uKlNC7VXwxoRN0dISEIt1cxDYg/MvZ
         9v42Se5bl9wSoP6CCynBjbHg07XWuPZ8fDkw4M9AZRcGx377bkg1VR5gPT1c9TFKt5LW
         2gxOqdfDD+3/sofhNIAWVAVGtyP+O960+xVyZeWDD4Q6PDWlTUUDoT3cpO3D9t84Io9V
         m5cw==
X-Gm-Message-State: APuU4Z/zYXtGlHlmN2r94IyDDDUry/c5Tyk/MfKhuStjfAnzbvoJarx+
	SRoJCw1WbkzMGiZKcz172HujE9fZTTcjsU7GCyS30p1VyNuQ8lq8AgiyB6qxxvt9hZc+bRKcEPw
	Q78C8riEmrrXHHqt7KZBrTchQNdlAkPh7g7ALSCs=
X-Gm-Gg: AZFdTZdoBswhQG3eyO7Yb7PMK0MsCkqz0FN7WLdFYx5yRHaGkdG4dIQtJ8vdmSh+07B
	UoD5Joom1S/MaHra7UdNK3mky4lxXP6deLNfUf6lJKh1BwMBN8rGOGIBM80gF/vniEYAtJGWaZO
	jt2aMvrTvc8Ioc621cNCz9EYoCM15A5c1WnI1wKcVx0HH2FgRK4ORkUDzv1o6csrmXrJFg+1tvE
	uh2F41bJwZAz0IyudTn5AEueCXvnJS/YXLzZMS6hh7wrvQtCx8ripDmPS+shfDj7xnJjkKxs7G4
	g5hSk7EuaRWqeo/BpCfKXEnlpj+cVWf+3hyam8hPVmcmYsygV+twDkFnuHNYz5RmJntqhFrRuan
	bIwJx7HcSyk9UYVlvp1lO8ojLk2hIYG01ofjo4f1YtxOhCbQZtQzP1XMD
X-Received: by 2002:a17:906:994d:b0:c3e:cb50:b7c8 with SMTP id
 a640c23a62f3a-c513a5e1cf5mr2775625166b.12.1796233825500; Wed, 02 Dec 2026
 09:50:25 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JDQvdC00YDRltC5INCT0LDRhtGD0Lo=?= <andrii2014hatsuk@gmail.com>
Date: Wed, 2 Dec 2026 19:50:14 +0200
X-Gm-Features: Aa3M54rAHkqGZRnsXssgcXOT3bZ_vUv7Nw93YUk0KcxdEGgg562vzdsFn8PcAVo
Message-ID: <CAAYrM+rpjes5_HKJbGJ0Acp4wkDsL8Nj3mCfYUFt2yyyUyUK=Q@mail.gmail.com>
Subject: [BUG] hp-wmi: Failed to apply initial fan settings and
 platform_profile error on HP ENVY 13-ad1xx (board 83A7)
To: platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am running Arch Linux with kernel 7.3.6-arch1-2 on an HP ENVY Laptop
13-ad1xx (baseboard 83A7, KBC Version 39.35).

During boot and runtime, the hp-wmi and hp_bioscfg drivers report
errors, and platform_profile fails to initialize:

hp-wmi hp-wmi: Failed to apply initial fan settings: -22
hp_bioscfg: Returned error 0x4, "Invalid command type"
platform_profile: Failed to get profile for handler hp-wmi

Could you please advise if board 83A7 needs a quirk or board entry in
hp-wmi.c, or let me know what debug information (such as acpidump) I
can provide to help resolve this?

Best regards,
Andrew
