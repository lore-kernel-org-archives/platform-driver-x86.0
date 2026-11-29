Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932032;
	b=TrzE0IAgY8n0g/36qEN+dlNmvwSEWvTu1+xchnhY5R31952BK3GBe5dTiIWmImXio70q
	 8EXbel+kNMbmeYK/8DtQ1/eUZbhe7fVJ7t65Dqe/Fl0Jc8X1BsU1J1xvUk6htbilg5tVy
	 BTsQnSvMCC+WwdGaZx3q2MhBjWSlivw+PCLvIuK1nA9z0XuWFCVw6NanBFng5d/z4qpZ9
	 IojLqcUkmYdLmwliVrSVz5CfShqDFGTScz8IQKJfwh41+IXQo9t3zDFNelTNAl9liVBno
	 okhz9PYMmHMJWeAFdi/UdvLcHeCmtp5s+DQHAabnhMy0UT0cDbyc8C9UZ4um/r7g0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6YxXOZv1m/HDwR935Uhch+EjWQB5yH3k8ZjMaxcSjlY=;
	b=XBbN5vOjwZiDMlH+vNQ/BjmL4QRVIGbKM+3uy4Eqo69yYholwU29F1zJg0kl8dkpfXLX
	 A8e6PFyXyfmVMabLDfzijF/9d7nNqBQsx6ZUCLqyrr3dBKupJBsFxXtp8zPTru80MxwdT
	 ysgTDKzlQYtb1lR0fcQMqzlatfVSrv3ngjQREyZSrc/El2tTQcXn2jkm62NnfzSguR1v9
	 eMrC0wYi+18g40dSBr7G3/cdIsEGH5sOgVEQD+MeLs3dVMF2zwElrQik2vvxm712i8Bmj
	 Gsy3jX0WlXT6KeTA+NM5wE/BIInFmFf8t4vATFQ5v5Fo8k4M05/T8ZKPwcxe+wwGaqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoJ8HNns;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1E5606A323
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 06:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1E5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoJ8HNns
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so8029519eec.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 22:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932031; x=1796536831; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6YxXOZv1m/HDwR935Uhch+EjWQB5yH3k8ZjMaxcSjlY=;
        b=HoJ8HNnsysw12tHNxljR/26XDydZvaxFyAY/OOut8VE/EMMXv0vmuKUtFiRu57x4ZM
         wKzmqYo/LzCXVjo1Yo1YN0WFKFUWwwKk54ACrlNhRqseeddF3apgw2kRiP9KjMBl5iqj
         0eYCDLSRdFNR+AZMNq8LFR8LgBLe/yMAcDSA7Zx3xI5H6xVJmrSkNpY2SkBmLqHrQkg4
         asaLVsB20MvicZR0HzfUhKFOAbeAeanN5LKWSxVwSWEzwCbhK2Sf2PXdXP7nAX21hjUH
         y8pKJxtJXXvhpu+/35QTtfH6OTkW6wCQW9Tn/9NPLIqy6No2B4LR2qSZmsnS1M7Ol0GX
         0vig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932031; x=1796536831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6YxXOZv1m/HDwR935Uhch+EjWQB5yH3k8ZjMaxcSjlY=;
        b=aK4oA4H7wWZl9u2FNvvWAo4qUqura6ISKBE1hXRN10GhATZ9oNwlxlEelvzx+Vahlz
         paAFDu4qEWerm7eNVX5PcfkEdo/5w4RINv2IaxLWk+Ca0OtryB+p4R8I1AKGwSXAlxjp
         gDDT+mqSjexIP3t5W6tPHzIbrbMyk2Y2Imd4tF675QjhE/T2NdIjUVb9oh6tNnO3iVEn
         EZGZb3Gx0uXHyDwbP+MZaYYZfUtcNEi3uIbhU4SvIfmpjvDghMRK6o5v4w7Fkvkxruvc
         m+T4B1v+by6FHChbT5FAGTJyw/fEoI0NC140WnEXmyoCMw5aft9ta6W9yVPocwpjNO54
         amiQ==
X-Forwarded-Encrypted: i=1; AL+hErHg8skimtC33oj5P99Nd/J/ZgerCJu3BJPSMMVTQIJVSa8vnsai28LFZwviLD1tjHw5uSk05ob6HBmNQeNu1+474+pm@vger.kernel.org
X-Gm-Message-State: APuU4Z8uGErhMwD34jR4gs6DXzexh+qA9kx7LJo7W/Oe/n+7GBASSWTp
	p8M8KUYU5RYjmF8eOS+W8L+cHdiGMdk1pKXmbxc4ECpz67F4t/FH6FU1
X-Gm-Gg: AZFdTZcSrvhEnv/HLEgPEvHT6Qt8FBgkwzVtrGw+MZ4tbLgjWyTsSatIMJNF162erXT
	K52y+fCn7mX1zpFQwY7GrZZ5xFjOfyYZ/NAMl8819QC+kynzrutZco5y4Hzmgm+/zGIZsdl/9PJ
	Y1xGAUs5Jgqs77UyrgTK7RAvIJm8wKQK34sEKhdBlcKIs+mwrrvH+h5Jq3yDHGOSfU2BG/hh7Ly
	ahfC3iDxtVAwMgBJjdVv9TmMjA4pJPTITT8TXk2yxLfQ+iPXl/XexdNLF8Wq+oh8boLA3T7GS51
	Lqe7s1S/UednZJqWIzaSB/Ud6J5cKlsI6W9Pv3hrXxKRPz0CWfcWYjwMASWMBAy8ByM/muaeIfd
	3qiFaw0i2Buxj45ZOyk1WXvSt7DB6js43FP2rihhQkBn6/UTUpzBmEUJMgyeep1Zu3C7nseHRdR
	pmCtIvTEbC5QWB0rck7UXf0r3n4QleDIK5DgxcSB6stOozXpkNO6OjbSNHM6Z5eDkDfq902Hvis
	otb6UMQU+mxM7m+95JGbluZo42kUKpMisbLXjy18k6QocKIcsRLhVSN0d4zMdDvOdTMnbgkAHrQ
	7aGfxYQK38sLTcnzc0rKwvfEFVQlIR6YGlrUa40bnlETPa81Zh9veOsTWhFcON895YTu7c+p1Na
	FF4/AdX3Bp3PJpTSk
X-Received: by 2002:a05:7300:7f21:b0:386:9a67:3be with SMTP id 5a478bee46e88-3869a670d85mr26265103eec.23.1795932030634;
        Sat, 28 Nov 2026 22:00:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:bb1c:13e6:7cc0:289a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm103164766eec.5.2026.11.28.22.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:00:29 -0800 (PST)
Date: Sat, 28 Nov 2026 22:00:27 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, ibm-acpi-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/8] platform/x86: thinkpad_acpi: simplify hotkey
 open/close and poll setup
Message-ID: <awu_AuRmAtEaoDlY@google.com>
References: <20261125-thinkpad-acpi-hotkey-poll-v1-0-6dee57519c2e@gmail.com>
 <20261125-thinkpad-acpi-hotkey-poll-v1-3-6dee57519c2e@gmail.com>
 <c1fccfb9-edfd-4287-a8dd-6cd9f51170ff@app.fastmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c1fccfb9-edfd-4287-a8dd-6cd9f51170ff@app.fastmail.com>

Hi Mark,

On Thu, Nov 26, 2026 at 10:28:27PM -0500, Mark Pearson wrote:
> > @@ -4024,6 +4002,7 @@ static void hotkey_resume(void)
> >  		if (hotkey_status_set(true) < 0 ||
> >  		    hotkey_mask_set(hotkey_acpi_mask) < 0)
> >  			pr_err("error while attempting to reset the event firmware interface\n");
> > +		hotkey_poll_setup(false);
> >  	}
> > 
> >  	tpacpi_send_radiosw_update();
> > @@ -4033,7 +4012,6 @@ static void hotkey_resume(void)
> >  	keyboard_attached_on_screen_notify_change();
> >  	hotkey_wakeup_reason_notify_change();
> >  	hotkey_wakeup_hotunplug_complete_notify_change();
> > -	hotkey_poll_setup_safe(false);
> > 
> >  	/* restore previous mode of adaptive keyboard of X1 Carbon */
> >  	if (tp_features.has_adaptive_kbd) {
> >
> > -- 
> > 2.56.1.839.g22a8290db9-goog
> 
> I think this is all good.
> Just to check - how much testing have you done? I'll see if I can put the series through a few platforms just in case (but I can't see any issues with the code)

This just gone through manual + LLM reviews, I do not have hardware so
any testing on real hardware would be great.

Thanks.

-- 
Dmitry
