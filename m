Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842652;
	b=mNUWmZdv+d250oAuKfqJx/p8Giy0w0IWrYYviwEmlV760okqYorhjbZ9EPfi5esopbcG
	 XeTI21LkuogwznHG62DMj63SFscIO37ThiMrT4fVJ+9pZdaSuKLPsYbiLlBg5HLVFyMfi
	 fzUHr3wVv8S79nc188ih0bER37a66/8NoJ05F5I7/kzw4q50446EFLcqAoVN/fSJIuIME
	 na/6KS4CAzcFjAmi58ZT23JQLgX1bMaxGkBbUE5qfk09uCKoPP6LolIqp0Gh5iL1p1aEr
	 KgL6npTIn5vF1Aqmctinjw4R9ufSVk6fLvFbCXVS7Wn0sfvJ4NdBfDR0O7ejjksVcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
	b=QT2+lnA8lYtBGMlkiNZQTGB5MuRIzjh7VCKSm4yGMBc6+HlWAFVDBu4cGxNfKZhZ3gBL
	 eu/yZ80/JlZPIKg73HJY3Z1fGlfV4Ml8kKDG65z6IulVbMCSVegYjpTFZdL+x9upXZ2Am
	 4Y54JsimayruW4eo2hPzl7qNj9EbBzh8LjPoQsczKuSGvVxhy4Snrbw5BfjiVZExOCG+M
	 CqcL/lxuGQR9KFrOIrfrMuN+SgAfutmCVxAyKIxaK0xT+JJwaze9ER+LztcbmSAdXTgpw
	 mIDjJJiNlLftEUZ+V4TJ3mNJT2oRPQAv6XfBV4yWq5Di6NKjOla6l34f3JXJeSpCz+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1IOyzHv;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEE5606A327
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 18:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEE5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1IOyzHv
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so754497f8f.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 10:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842651; x=1797447451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
        b=d1IOyzHvtbwGOwldqXpBFjvapvebhz8UzQY3f/FJeOQO8ZW82G3iACh3K/eV5OY8y+
         htyu9zuAjuzF1rK5ibf8xNKOzf+0zxa7Wt1CTDSYLF17hyqD9md7h1tvmwIk85qQRHy+
         rwtJhkrypjUVa4ZBUjhmMjqYEDLX6mvgiAxRNsXFn7/XAyYx/2wo92cDFrVkNJXVd6hg
         oDJUNQ+MAdJOAQXuwnBN3YNET/g21rawUzmPh8XdV12f5njJFuSGlWi3jVm3UyAhcRNy
         cvGTspX8quCUFsIBPA1zyV0ThZEwy2De+7VCgDOZccoWfKpDpwn9BipjB9rsojeaMHTT
         hztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842651; x=1797447451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
        b=WNOuSp1hhLXwkA/BkguDT55IAe5ELVWjGyzk+2mXOziz1rFFnzcLgokni3T+k1T4Fy
         t+VF8nCMg2yZWFl30/o6Ng856EhumV/Q+4h6TX+vsju24Ur5YXhzZX24iUUX1cvTNNyR
         2sgu1NYR7SLeQzk7OwXdHAA6+sP8GmCrHtRAN18zJeE25u9UrSdTl8jcbZSkFmNhGT7C
         CBtfHGLoE5qAt6Opt+8JW3KNmQ4zl5FOzkOoof8DjZmL+NjMmKVtYvQ3uD2UpLwxWv33
         28Hr2hiCcA1xihLjkilBzumXiDGmO/+mtY4Ox558uf9Ejw15jOc+RIxRCjFn0kC/Aqpm
         fnxw==
X-Forwarded-Encrypted: i=1; AL+hErH6x/4SXdDyvWGUPsNRynHiR9XmzXhByDELgBCXJ6GVLsgw0GNQv8ZPp3TUmKPbMUqsKAqLanXMKmoCQz0XDD6CmaQB@vger.kernel.org
X-Gm-Message-State: AB4q+uHBmOUS/5PmL6tEewxYjZV6dEQmoeHhyns0vSL4oziLrjnPwmTF
	J0YLCHcX7BTEc2PSmrnjNN61DxGL2hpj/RE26gLm2q8kHKqYAO1vFa19
X-Gm-Gg: AZFdTZduBjffxZKClAbQZ7DZ9TCqfgtXMEeqIwEF6RCuWeZOt3E9lv6ikVnPnbQkACp
	tZ2Z6Vd0VAjqoOFFqeLATgGNp7k9ugVKU2cufQf+vR21W5xjUxFWpqKlXj4cPpZkc4rjJfA/zKE
	sJq0PwDeZQUGTDIFfQTp8/yEjay5Ro2UO7tiEcpRf3jozAJ8Crzm8bPU9d4kmUq6fpjfz0FxtAg
	LArD6cerk3PcdXZq/7CcvlMGJooJg6ryPuVfLO4dVQGlq1VnFfLGMYPIIHJYXswvuOk04zO9VZX
	CwfiYi9/riEJWI3T2VGsj/M8W6a2yijaZKsbl6LArwSfmvZ2YXXZR9kQSYH94sW2qFQJN9WDbwY
	xSBIpaE7LO3pSDN8cXjw5KcOk0eYI8X/kXqMdkR0eVN8ZGrt7Qa+b8qlugkqwV5+R9ty+ivS0i/
	lPflVMvv2Q7HXi3DejXCwaffM+EHdb93X0mpNGsHehaLXGarmNQ56MwRUOuKr3tycEVGeV0NZsh
	VL3FeXTtjyb3xTFVkBGK5ikAKKu1LVJ+X6XKRFLUQaHMhflDqJR5N9Ee2WkmeautsDd/3Z3HjXl
	4R4D9TJgFxE7pmiGkWuyi6JWV4bvGY41k7PJaLFVujxUSDm8TK4djWLfbvvXZlbiWhV5C6aRJe6
	9ld5r5Uxy7yeojQvbskOmlVpHlZHy1F7Af08nqJzEN83rNN2LJh0/HTBvpOCxoRQTJA==
X-Received: by 2002:a5d:5589:0:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4e04912d27fmr5185766f8f.45.1796842650473;
        Wed, 09 Dec 2026 10:57:30 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm7371487f8f.20.2026.12.09.10.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:57:30 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: surface_battery: handle battery event 0x1a
Date: Wed,  9 Dec 2026 19:57:06 +0100
Message-ID: <20261209185708.361698-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
References: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Max,

A quick follow-up on the point I left open: I have now logged the
battery events while plugging and unplugging the charger, two cycles of
each, with the system otherwise idle.

- Each transition gives one 0x17 (adapter), one or two 0x16 (BST) and a
  few 0x53 (DPTF), all within about a second of the change.
- Plugging in and unplugging give the same set.
- 0x1a did not show up in any of the four transitions.

So far 0x1a has only appeared when the system draws more than a weak
charger can supply, as described in my previous mail.

Thanks,
Ramón
