Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796162248;
	b=R4YUn6elxxyhw0r16Y+qvOSKuaLFoJnCWJfcY2PfscsXFC4lSp8TpZizL5FfYYU81Krs
	 LZDb1QSX47r78bMgoI55zr7rjCoTPEQ8t4X1ttHIQsFVtGTKWvbVLua2kdFeXJ9ZGwABf
	 ncrdq470OouZWK4+7IH97FVn8HM01gv5F5Zz/V+FRwP4qVSSVFVCGd/10oU3QrUsgbBi8
	 s9AZpv/na6hcEsIZoPCSOwyoYvXbWOOurWkqsB1pl49ucWsp/YryrYAPI1d6ymbXfEYX6
	 UQ7//0bhj41hW3k+mKH9V/ZLiaivLyjCOWnkhAPA4AVtunvI+O4Etb7KlPoFU/or9gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
	b=e7DcWQ1038V+ZzgMm8jUV1OWTa0fcIOgqYNkq462p4s0RxQIX8f0npQ1E/1TDxi4EweO
	 MWZaUxosSWK5+it7RT8ql+x+B/B0ycFsaf863nPU5CJp/PxtzM8aJ5IpF4h/pJiadvH6K
	 T6H3cj5XHTIMu7Splhb7T9Uid0AamZ844DFO9UdUqKa9SceQ1/j7EoOlMpPba56OR4+ZQ
	 IUJJIo/+s8nPM3nNSk23d+u2gLlPV/3OykWrcNVduBZ5e9du7aOBtP64nBiibKcuzqvpA
	 6CwYfjXPVz6/5R78xQ6PdXYv7EZp0qnarwe/fklaN5FxbGMl4qYJ2nYP7MTnewpfJnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii2b6g6z;
	arc=fail smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915FC606A32A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 21:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915FC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii2b6g6z
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1153847c88.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 13:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162247; cv=none;
        d=google.com; s=arc-20260327;
        b=TwFLwEKjf3YR9UkgMMcan00Syeb0CDDr6+QtouTSlontFQ45myeQeMvk9Tm9q/eYFK
         cEB41MQjyyB1VoxCR6Ji7+tCz2s0nSsknSaxlkSWeRwGQVk6zYXUOL6MsJIijofl1UUY
         /UX8q8Zdg3TTpEAY+CQYDhT5ffreku0Sf2GqqG+rhddNoQY2RJixGXGmbrn9zFYH3ao4
         m6vMy94G/cY1lsbQZZWzlmONZU9a2lKYfoJpRlMO4jAL7HwKrmKb59RAtN+U5sAeySWs
         MfDU0iJvzG1PUSmLL2Mt8364YIPG3UpXZD/OEahxclcljxhn0M8tIFNf/TYm29mGvVix
         BISQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        fh=OVQk9mFjhVNWuc7Qirtf0UKVeCIcS4mjO9iS7g0ManQ=;
        b=MB44hZ1GwN+f9P3o5tawp3vR35ZedTiTgFYVa+8txDS6cFPLFi1sh5Lt8nVH9v0DoO
         z6luTFKibHzXf2vTqRIS9zm7lhlLAFAqSNho82PLLJjN6a/0Qi7/VPJQc87ostDlIX1l
         Y44TMwifIinmuX26rumpLJpjzFKCGOI+/kEZAPt382AKoN5kcTlrFU8plKKLE/j12gff
         3XvGdxSV8HLA311lb/gI8XHWbOqJw1+yXyuKDsFFzAlE4f9D8dM6ET99gR/+GUE4dkOy
         iS6FSENSMWFjtcaJuP8ur+aL7uP/szIDMoVUbs6qW9R9a7bNhesjP7Ao/2Ecec6UmfqD
         KttQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162247; x=1796767047; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        b=ii2b6g6zkO9UahmDN23LhZHmuEq60uofLa/W3XkrvrhHYiXxoD02lcZgpQsJn4NfMN
         pLJnNEom0bbwfB3oR9+mfYZjHNQiq43rFvc/3vwYYjpKCjJh6kTkDLdFaDUSJye08JSn
         mf/vJYs1HBttJTfs3AHIqgl4agiArTq6kemX/SEhFMvXK8H0MqfEkH9LNKDCoCMNprCF
         sErPM6E61iKzcGPdksAIarg4xlCBNVElbQ43DRuCuB4NE45gFkWzXoNhxYSYZQ68un5n
         mpSgExuJjaFbB3IvXu9abYGyw3EMyLfL91/VW0yGNzwwboiIbqL9I5LWze6zhooHJ/Wv
         VJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162247; x=1796767047;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        b=wCrAvtn2JGIwLxJHOrMnEgRsPbCa591szyYDLnr8MHjNy4iLZf5Q11Jz/ipAwoaeds
         V4MTg9DhpnKttpLZWDuqYAlKLowkSbP5b+LRPIg0odCuUirVFIT/pkksp+gEDIelC1uo
         JPb0P7tCWHyGvK7n1k/994X/4PFaym8wIFqO8DJS6YP1w5/fqC3JDJ+MhXqijYZaERfr
         RmHyyJJXeGLrK4kOhpTaE62sazbGOlslGG/edAi+6WwDdARRgcNAbsS6tElYsg8/NbM3
         zzFZRQ4VNU77j0P5c5d+5bDfsV8R3FcIrslFF0Yh1H8QSjVn9NoQQRnQA20DdApz9gJG
         BXpA==
X-Forwarded-Encrypted: i=1; AL+hErH3+kpFnD7DTlDy1mygfcjLb1ghHNkXFeKVJzmjlQxb/4Q5VxSfB2fqQCCbgRBomVcsInJRCfHHIw1IcsIU6XjUykT/@vger.kernel.org
X-Gm-Message-State: APuU4Z9kTmH6SroQC2XU/1J3nCti4kqw4ceIfBb5II5ELU5lhVtwHi0b
	PuYPiDl3Xtx8nGtkgJNW8HwCjLMoiWziyUUKyBUyqoYtcftaWl9duhLgwHISGgI/EMMp6bbcGt7
	a80MhwK6gYXEbBg2PpP+EoVabrXwG2huGOk1SK40bjA==
X-Gm-Gg: AZFdTZfiSIOKhRXNfRJUgMF2VBR+b9PjqkbpwpmDkXk2um98f/K4l+QhFnEbKdq0WlP
	KIeiOakb6guFttSGD3hh7ggF/lNUN0/0fIP2afdy2Sfdze80IlmfGJgRcTgEl1IFzvmJL6b49i9
	emNf21N8r30dw+W1rYWhfR76PTygogXdYCLuy3pTCwiSkQjpxvctv9HqdILgyQ5qPnJL8TdETGg
	H7vfqUxWjxtwYi0nhirGA2iFGSB8L3Q9nUPVTIMQEjL389aFKLWSmQlzf1d27q9l9OmJ23aT5Ic
	41FTwXTkCCV7JxKsq8D8oLmSSnOAF+NLEECo0HhFJLPA1yn8yHkvurm9ad2bs/jF7AOgoegd9Tb
	RthFAdEqCX4Ar+N5VEwJto2OdSE6RzwdQ4A0P
X-Received: by 2002:a05:7022:b044:10b0:181:73fc:e53 with SMTP id
 a92af1059eb24-1b5568e7699mr42009738c88.29.1796162246515; Tue, 01 Dec 2026
 13:57:26 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <20261127-legion-lighting-rfc-v3-2-15c55d9f15b7@gmail.com> <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe>
In-Reply-To: <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 18:57:13 -0300
X-Gm-Features: Aa3M54rar3UF03rDszFk_CJ_SDGbrhYmj7eoW-wY6pOnpY9WGkeIrOUEMEtnKkk
Message-ID: <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] HID: lenovo-legion: Add keyboard backlight driver
 for Legion Gen 10
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, David Cemin <dcemin@nvidia.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, Aaron Erhardt <aer@tuxedocomputers.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Rong,

On Sat, 2026-11-28 at 20:01 +0800, Rong Zhang wrote:
> Since you need to serialize SET_REPORT and GET_REPORT anyway, we can use
> a preallocated buffer as v2 did. Sorry for the confusion.

No problem. v4 is back to one buffer, allocated in probe and used under
the mutex:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-b08dfda3f295@gmail.com

> > + memset(msg, 0, get_size);
>
> I am not sure why this is required.

It isn't: an answer shorter than get_size is rejected, so every byte
checked after the GET comes from the device. Dropped.

> This is very fragile. Could you serialize legion_brightness_{set,get}()
> and legion_raw_event() with kbd->lock, rather than deferring the
> serialization to legion_raw_command()? Note that in this manner you'll
> need to add a lockdep assertion to the latter.

Done as in your reply to Marco: set and get hold the mutex for the whole
exchange, legion_raw_command() asserts it, and the level is an atomic_t
that raw_event changes with xchg() and notifies only if it differed. Set
swaps in the new level before sending and on error puts the old one back
with cmpxchg(&level, new, old), i.e. the arguments the other way round
from your sketch, so that a hotkey report that came in meanwhile is kept.
Get no longer touches the level, so probe reads it once before
registering the LED. That also covers the race Sashiko reported.

Thanks,
Ciro
