Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798805251;
	b=wLMGGf6vOa72hUsF8K3okhrgEMsWIYEnRiutvteATnbU3cy9wbcVn0tHPIxe6FvS7kPt
	 hGaGdP6hLtXd8Nra3OqatvJDTTpUffnpN6MFxeuVvHmD0aZ3O/XDoXn3UTWP3d8U6h52j
	 QjFvje89qK/F53TS6D4QMDwE8lnyJ991GfGJ1atU1HSOgMALAxuJ8gdq1G1Kj9my2WQfb
	 rDZXUNiOOzXt4giu/IkFZBsaBW1acBrv7RLFqWbcE714aEeh0/Xew2xiUc7B7Ykuy7gFD
	 ZfWRjMs8hr4Ta4c/ZaWZupYKb0G5Qi5+akHG5DqU/xoFbz39tf1EBEst4oi7K7vFKPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9zuhHfal+EkLhmsxO3in6744TQ1In3/cQ/sDJBgB4ng=;
	b=hjeuBfbJzCC0jtLSL6es9qpgslGAJ+N9DU7jy9WLWZlh0HcUmaG0EbgHR2BrUEfRmdqF
	 Xmr/Rbf/LrCEgUIaogn6dBPz1SApd0sVczVjFvgzax5G4IvhMGsz8r2o0VEydtaGeYALt
	 Ovy1St+BrUOtmxOqTxqAfPcRZne+2WGJ8c6BAGuCIX5t8cB0zLRmzOz//tuvtnG3/2ezB
	 o9dU1y0U1l91dTHO8S53V48NjwfmSYp7/JHfPF4le5fTtfNOvzR8n26fvy/pfZcNvkTyo
	 d9tl6bFjB2f0YIOSEq9PaJJXz4jhNZAHF56Hei9uax7J3RJ7+mO6Xp7QgG/4WQpnajQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4OMZcmG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A58606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 12:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4OMZcmG
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b7d25a7276so67000127b3.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 04:07:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798805250; cv=none;
        d=google.com; s=arc-20260327;
        b=QnNRaxdsLg65OZujd9RWTMe92SsQQoYwLziX1Dq7ZRFRA1t0Bdit9Cu6fm8IQRDi6y
         yyZG9PccJxayfGKcYe0odCpg9fMjvm/3qgk7due7x22CIoptWnnie+F/NKOGEKM8qa3Q
         pTY/OZOJA87zVEgWKEx0jdbfojOkanorAtPrps5MnCGn1ojUt6M+wXKzP7yFpGeQ+hvs
         x3gnzHc4qFhNeE7YW78Kxm1JP4YGrr1tZZuPSF8KII4LwljvAVXg13lCTA8Bd9rJjoiG
         tKVcHHnKUt4Z/0/KnzDi4invAmidpKDOOEsUttdHGRObZCxgmQVNdbgcWLKmis8j6oJc
         DhDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9zuhHfal+EkLhmsxO3in6744TQ1In3/cQ/sDJBgB4ng=;
        fh=CoCWtW47XjtlkUoVwGpYdE+rxH7VxgE9oj8oahP/ZSc=;
        b=laljAM9jegYvO8wgEHuszaPWeaRhohp3zX7yQvmrpIvbiUojDdGrkky6mIlfqX14lW
         PHIFuuIHLLbme/vLlhCNJjcVYujXOwpP7+S2EtHBrjQhMrnW3l5nU12Afvdmn4KLDEHC
         zQKJD8PmGJvnTrw2iZ0ce3drzhB0HdqBlVT0k/NAg7Fl3SRXY0ZLgmOG5/S/VAOE1jmg
         TsYpLQcCbZ5u+tHROFiEngxhtzV1wONa137aNj56wT+VKpoZfGGqYngmiM2ahAJEUG0/
         9Yo7aPlKWvs04yo/DBLzKcYwrlPUYkQ/B+MHG3TBXhJk3HfZQ1MMYtbvmoS7FyFJh3VY
         f1yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805250; x=1799410050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zuhHfal+EkLhmsxO3in6744TQ1In3/cQ/sDJBgB4ng=;
        b=n4OMZcmGueOMbGjw2H63oh0yyF8ZEWEWlIIiy/nzTOSyhei2ENG0Z9noGR5mt4EZN1
         ndKghkM6spr4nTPeLLxvEMB+cMKkT9F+hB1RHY6ngqwnskc2Gu2ZlhtfgEohIijuGpZ0
         VX8K/NBRz0E7JWn6Qds+JKGeYjIGK38AUGGVv+O34R9PRIKIM6DF0G/naJehrky4sDDt
         jSypQMue9yrGitUs0K8KSbyNCqcUq/8HZNsmsbq19maaEN3Me7ZpBkOnrng9hEbnAVRq
         FNAFXTtPy9td9enU7V3EjGnJ3pjcDQradu6l+tMhv0bquB6QEVlnew2oCKIEo7x6D+VR
         Lk2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805250; x=1799410050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9zuhHfal+EkLhmsxO3in6744TQ1In3/cQ/sDJBgB4ng=;
        b=NZ3qGEyPlDEeqm+HhzSqKcfYxYaXuNNVgfm47kFZOpweUNmPxYJrsClpXI2cNCOCHI
         v1tnVdUYvQ7Ltgv7OyddSgrucT8kPkk06LgPI9b3sl0rQ0zxB16qNPXn9b9dpkY/aTKT
         auMFntlfYU6vWrrsD7DCBbbkpC0L8tnCFlRj5pyX2Bwd/bYFSoME1kbDMO3G8WyEZJ5o
         wwfXcWongMIFz1nJsdk0qWlmKetlVzfXmsacN1tnw0t3+5/7d85WmVAfS+USviEGuypT
         vdSwtLPHjk0M6+CwuvzoN5O0ShoHy3VlJTzSq+NTnbrnCaJW0hNVBPxahLk0L+KJU/gB
         sWmg==
X-Forwarded-Encrypted: i=1; AL+hErF86amOSnw7n/KbGMZZf+SGxOH2THPBlTJCvLxljeSr82WgnlEzMkosl7glBiwaEAbSWKMBZnckedulbpUpNZ1MWf5v@vger.kernel.org
X-Gm-Message-State: AB4q+uFRo4O1pehTmRVXgm3GyerLKrOdAAEbG0sXTGFB8dWO6xeROpzP
	RL2N0dL4vAl92GZZh8v8DT3jnIXwa8L1ERxVqr1gQ+Ego43IcEcPPCnkktZY8um02S9XyQ8zKy3
	X1O7LO975XwayQ4lv8XSmOGNFZ1pUROk=
X-Gm-Gg: AZFdTZfdeYczgEowaHy54KT0dbZbuc5kf8yzaHeZ2HWFgYxSjA7Uf3qlW59gIEPnad0
	yPK+Qt3xOwkO2ewx1RYBPs8TJPQju5xtsqfheYMGpkyaIq1650wSJb6QjldELhLQlC6kJJ496Xr
	Cz5Js3g05WIe0+QxRRZ7Z1F4mvnvuaJj6Hv+kDv1FiA2uCT40ty0606FZN62LQO/9U3eoq15I4M
	Vn7otMe9VcxhbLRLodgkqB8kfPN6NQzYKmHzWCfrwrHX8Y0A90x+lL23p/nSG1HZnQ09gl1KyFF
	Da/S6L7fRlGkhLDy5B/G4j3Ad77Lj1K46AZPbJkxI56UxSi6FhwoWjRasSyLDK2uL+98gfj2yzI
	PewTW8PLffZwJ2YqHv+JQF21S2Riaaf8Oif+S4eO0LgZvrk7ZA8V9qFbw3wAOsyaD5BZ9HewGYx
	lfFHksp0bVm5y5V4LFstB2Z6cNfefmOEMzm7w=
X-Received: by 2002:a05:690e:1241:b0:682:5b0d:b573 with SMTP id
 956f58d0204a3-6825b0db6a0mr3961287d50.86.1798805249978; Fri, 01 Jan 2027
 04:07:29 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231122639.61581-1-ramon.zumstein@gmail.com> <30322743-3520-4841-8be6-0591d0f053a7@kernel.org>
In-Reply-To: <30322743-3520-4841-8be6-0591d0f053a7@kernel.org>
From: Ramon Zumstein <ramon.zumstein@gmail.com>
Date: Fri, 1 Jan 2027 14:05:30 +0100
X-Gm-Features: Aa3M54qTGRTIWkaR4U6-Sbk5F9GVbSmjaJ2N9XzygKMZAu6a-JVrOWJUxbGBa44
Message-ID: <CAPyb7qXTyfQB=Mi=7xKpMsJAEPbvQs_cWiF8TRXTzyZJXjZw0w@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Accept unknown mode for type
 4 multi mode
To: Hans de Goede <hansg@kernel.org>, mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com, i@rong.moe, hmh@hmh.eng.br, 
	ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org, 
	ibm-acpi-devel@lists.sourceforge.net, benjamin.berg@intel.com
Content-Type: text/plain; charset="UTF-8"

[Resending as plain text, the list rejected my HTML mail. Sorry for the noise.]

Hi Hans,

On Thu, Dec 31, 2026, Hans de Goede wrote:
> I think it would be better in this case to just not report a
> SW_TABLET_MODE switch as part of the thinkpad_acpi input-device at all.

Happy new year, and thanks for the quick feedback! That absolutely
makes sense. The E14 Gen 2 is a normal clamshell, but it does currently
advertise SW_TABLET_MODE.

My only concern is that the Yoga 370, a real convertible, was also
reported to return 0 after a cold boot:
https://www.spinics.net/lists/ibm-acpi-devel/msg04411.html

So for v2 I would skip the switch only if GMMS returns 0 for type 4 and
the DMI chassis type is not 31 (Convertible) or 32 (Detachable). The
E14 Gen 2 reports 10 (Notebook), so the switch would be skipped there.
I tested this on my E14 Gen 2, and the switch is no longer reported.

Does that sound OK, or would you prefer to check only one of the two?

Mark, do you know if all ThinkPad convertibles report chassis type 31
or 32?

Regards,
Ramon
