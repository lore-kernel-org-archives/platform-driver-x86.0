Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359504;
	b=t1aSpKxyS7dMh+jCYu0JIXSJsi5oiYP7h/9bm9/Rc344L2pKUlpmSH2v8GCOzF/gkNqY
	 RCPzC5Q+bgbGbPJEoh/DP2XlAA/a8AZWj6n1ATYFol2LvVmyzPOZn5E/MhHDs1kYKjc3k
	 eEjTwH+KCd0ChitPIdQJh3Lda+pzaBVeEhOZR3Q+iNth+Sl7T8iB2il1izesDTLhCwQcK
	 uIIJ0vkg9jvqj8O8bStrqNkh/nUHZNGpgHpBbXhq/xIEmh2jK8CuiuL6r2p+AiKtxHFLk
	 v5Fhzcv71gRXMF8I1HP8VxSip+t6vOT3zIDXFGopoklf5drk9DWf9yWmVqBY2FWVH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359504;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:Received:Message-ID:Content-Type:Date:
	 Subject:Cc:From:To:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To;
	bh=gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=;
	b=FUnUilXn4gg66GONcOTZthsT8nTFJimGd85lL1wuZiix05tIbUZla3pKRDP7t971UOwH
	 +6w+3TK8Kg/VQ3BgEtrsNqOWeRPk3arbUHpdRg5eeExz4pwFW70Lt90mNQUJCykk20AfR
	 sSqF4pvAgy1wv2F60iE1ph54eS1IkBWhqWFjOMGCDCiOpVF/ZNvLRPyZGxQwwG3/Fu3qq
	 192O65kqfg9Acc74AepYtRlacA7SkZLriLFtTrMrUMh+guXoo5OWxYATeynwE1wAKWU8D
	 BycilSCbN6L0oEVsQ5NPcyfiRULBDtz+8SAORHpHXiC+QNc1D3eudH929rZ9YiNQMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shangen.org;
	spf=pass smtp.mailfrom=cf-bounce.shangen.org;
	dkim=pass header.d=shangen.org header.i=@shangen.org header.a=rsa-sha256 header.s=cf-bounce header.b=VvEohO77;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="JmZ64E/F";
	arc=none smtp.remote-ip=104.30.16.95
Received: from bg-jf.cloudflare-smtp.net (bg-jf.cloudflare-smtp.net [104.30.16.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADFE606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 18:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=shangen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.shangen.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shangen.org header.i=@shangen.org header.a=rsa-sha256 header.s=cf-bounce header.b=VvEohO77;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JmZ64E/F
DKIM2-Signature: i=1; m=1; t=1797359503; d=shangen.org; mf=PGIxYXVrY2pnajUz
	cXc1d2pjY2tjd2Fna2RsejZtZGhtbWVyNXBzdzNjZndicndnNGN0YnFAY2YtYm91bmNlLnNo
	YW5nZW4ub3JnPg==; rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	 s=cf-bounce:rsa-sha256:dC7Zz07HOKMGEgtkxJe3rdIt+BfcnfRE0sOfRaF8FON6f1ZT
	aaIFXAJCdIV1tfQvdFpgxnbass72TX9JRPu94R70MTIiBpD4RFmDMQW1CvQWeXKBKwYDPnDM
	LxMWYiiY/zgOKw4s0Daa5sOY7RtEqtKWBi6+GDHh5JBVq/5DseiNDKHsYe6s3J5gcPtH6ap4
	3cMq6O0nbPD/Vtut+0KU8rXmVpGumqqFVq9SA8Uu2v40ocCBz7rIHMyGOOL6scTxGggf4ffC
	VKdKoJK9B+F8FVAArxMDne11FPgaNKxJp5mkpptaAqRSlH4CVCokkC/Cq5tU5gUwfTZI/uR5
	CLwbuw==;
Message-Instance: m=1; h=sha256:vEEJDkINfth2tYgH0kxOFn8g1nrTM9ZrcEk7s2/b
	fIU=:gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=shangen.org; c=relaxed/relaxed;
	h=In-Reply-To:References:To:From:Cc:Subject:Date:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797359503; x=1797964303; bh=
	gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=; b=VvEohO77GOS0748SffuFFYSU7Pc
	6ZJFk0wVX9vRN0uSpcK83TxNF5OrGVrX4psnXgZwMzbEyDbgWIknd6WpLo23r+OXGAFertIuRD9
	gdOwFsjbKx1m20+E0NQEeNSEfn4PQCTYk/DOhVhrp6yoiJohtrd2Op4J4z3c6pq7foQM2A5OoQo
	V2t3pJuWusr7tUmKAOUNrBG+hb3qAPI3dFca/VfKw8xCwPz3Ga1hAs4lUEd+p+yuC+Wk6kRgtby
	qk2IzLczZmYZODqGV6j54eimmrifg0nOj4hVB6kAlrTBKqP/loi7n/TDVjA0nXpw86uv9qRBI1F
	htEQnvXpEI4ZBiA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:From:Cc:Subject:Date:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797359503; x=1797964303; bh=
	gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=; b=JmZ64E/F25+y+zTn/bLc0q4wndN
	55VCzqKOOs9klJlK4cOAL6FvV5utR9urSDmw5jzqDFPgKT6zh3Won6ifuwJLAV9bsvxIaHh3FK8
	h8Hm/C4AW5QJlJJsGtRRhMJvGLXL1tcPnCsqu/tPl9j0pYNcknRdwMqYVbTzxqZgApEdtAjoLzJ
	4WlD0whtEzDGA+ZbojfzOUKWXUeiHIYVtkHxn3NO6irU2Wr7eBepYIzD0w1yvkBKeETPNr87eN8
	v7O8HufXh3BW2D+bAvbwfP0jPSIdHgH0AZ40s1c44lgDOKqOTbRihuHKAiwA+IZXqPSz1fO7vSB
	TjHtuZ+9qKQ9JHw==;
Feedback-ID: shangen.org:5:5:Cloudflare
Received: from authenticated-submission.invalid
        by mx.cloudflare.net (Cloudflare Email Submission) with ESMTPSA id utcAvMVVTvXF; Tue, 15 Dec 2026 18:31:33 +0000
Message-ID: <sGMB4t6AHNdu0KLHFrY0tL3oUq97hQdbXF7I@shangen.org>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 12:31:33 -0600
Subject: Re: [PATCH] platform/x86: hp-wmi: Clamp PWM input before narrowing
Cc: "Krishna Chomal" <krishna.chomal108@gmail.com>, "Suryansh Singh"
 <technosfan14@gmail.com>, "Emre Cecanpunar" <emreleno@gmail.com>,
 =?utf-8?q?K=C3=BCr=C5=9Fat_Abayl=C4=B1?= <hello@kursatabayli.dev>, "Radhey
 Kalra" <radheykalra901@gmail.com>, <platform-driver-x86@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
From: "Shang En Sim" <sim@shangen.org>
To: "Shang En Sim" <sim@shangen.org>, "Hans de Goede" <hansg@kernel.org>,
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.1
References: <20261027233512.211524-1-sim@shangen.org>
In-Reply-To: <20261027233512.211524-1-sim@shangen.org>

Hi Hans and Ilpo,

Could you take a look at this hp-wmi PWM fix when you have a chance?
I'm happy to address any feedback.

Thanks,
Shang En Sim
