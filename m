Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812576;
	b=JacNYAbWhdPg6j5oglHJR+FSPx+4YJ9pfIITU8aKXCptcPGdP7wi1e54aIKD7YJvtPtc
	 BaBTqPDDQj/vsPJdHTX6QKrar3aD2KXdeVCp1Clxm0H2WaO+6ZHPu1Yj2rLhRLVnObUkr
	 ReGxkT3avn5h7HtVoX12/FNTEbUwQ0dNutPN6WEpFpm9nnnhbJb/BDKj5ebcUtGG5DF0G
	 2yp7G8CGGSPY2nRf4Ynxy0Ncw1u40ZqyBGnJqrR9nXrEI4WNXrgDdMIwqmWgFWk41N+aY
	 M7nJ9pLOyxkCEjXpX5CKJ+XQeTfbWbhgvkCpmp9IMmDsk+z0dBAmU1/oSc8VeXdEFVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
	b=VZgkUKw32Rg1t+3z+AyXHn3dhsm4xDTrptgIAYqdhY9JAL6h3qRBLkgPMmi31Ywv05Gl
	 8pfPwy30BFFp1sB+J7EOiCueN+wvaIJII/QiCn05DrYvUFZYrmI90FWvuTq5ugwK640BA
	 kwTkcFyUV5mtgW+IPzfXl8GIxxKvEppp8TKeI8LTQlCafeyK8jhKBX3C8Dj1PofbqfbNY
	 WlWXWZlq3JUIMQsWDnoe3cu0IYDMYtxM3bJqXxkvP5viY8BQM7RJNuMs33BFz/aqFQZbG
	 wyvFPSEGX6qi4GA86Y3twbpvwDLgXzeuILikOkO7LUZ7X/bELILeiHUVgMbSPcAVq3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbXZt3Rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA4B606A683
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 14:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA4B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbXZt3Rx
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7dd7794a8faso4846011137.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:09:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798812575; cv=none;
        d=google.com; s=arc-20260327;
        b=d0MtKWJPWcTqA//hRC2Ax3SHk3DHRACySXkHyVVNWDinfZPumB1ulQPkB16mNa4Oz9
         LxRr8oeej3IR+GOcJGiuxTWWU6jYqF/KgARAPXiDuy37BNl1hh4T39Nah6vlz2wNJyrW
         SCcxep3g7TySTBywlc0yzYvb6ZpMGypMjVSUpI/I/JzEzsJWQeeFz3MHVL0NzzFewxcd
         N8Fb2HenLlvkHBvOTtxqdvfzj6sM8a59IBYoI8jUEmqBaTW6kjwRDljdDZmZtUgdPl3I
         MRRXJHRTEsWfjurHmZiZdEUqH0ls2lUTAo6BwhcpI7NHiUn1zGRo7Vyn1gTXD3GPryzr
         j3XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:references:in-reply-to:from:mime-version
         :dkim-signature;
        bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
        fh=lX+U845h8ZcCeiDpLkdYSjlfTiyRHZMnY+/HWo522Sk=;
        b=EBywvQUwgRkWY8TP4mhwyXQBh9NUaHGtoEhg+aLqy+0oc7UO3YSzFI0uwSTRDtwAQo
         AONw8fUgHoUx7i0lX7z5uTxEQ8KEA1WZ3ElsNI4JpYk7r8hNUaviCo9yzjlvyyZ8F7Dv
         hQCg3P9c2rZ/5Ze2y+lGKzvrflAWL/NpdwxWDmATPeh7K61ZhnfOsFe3SIQ8n/8jBPHU
         OXMDQx8rCVEygQfFnwjdKNPAH19sj5D7hMPjbyU0bwnGraSnELN1KXno+ttHeys4BZgV
         Wf0IfNRmhgi9L97VPyG5IzOvDCbQtPfz1OqsVt/bO4HoJ2AngwOtNZfz47BAtiCbpTik
         IOEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812575; x=1799417375; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
        b=XbXZt3RxHPhscW70ikSgCp4YEeaI/qVJi/Bv8AdfM9JfOoNlpmBQbfPGnG5mrFSvnA
         NUipr7wj0kQ1M4OVaFqnLfVZG5iV70XlwCAKUaMytcej5+eKmvJZ1AwwRwk6BjH9h0dS
         DSOCq6+MBTgmUG4498keoRoY1e9z6ZYLrN1RxnBnK8PEfshb05meiwiC7pBWpgEu9aGE
         5G+zEleZ+QPYgdHl79qyJiHRzfH1LaruuU/FQOUDdEYVFqVab208PA7h6USFnmCWIC9K
         ci6Jbhsfvzy6irp171qwDdkXCF1G0ACAhkkTY9DaMUXMB2nkZWLLpAv/oWszWLw0Cz0m
         WZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812575; x=1799417375;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JOyAz8OCKhaEW0caeUpOvOKlZMJ1OnadOZKpu4QKjyc=;
        b=eAUw6q87MehAbY6LVU1LIH36CDz003WeuG2r4QIgPCsCdDxn8H+ilnkLY/EbjlYbjt
         IgFWC3Vsehod+Bb1mByNcVdYWJsmRWu1PQIUAkdwAh1YH+xTcd7feUU5eutgmpIsRKh5
         VkpXJFkc8dIRCXcKSvsdSW+NTZLdUwrLdy4qcCPzy1x5g8jAtdrm2OsUxeviwNdC6RLU
         +Nl4FT1KWQn3s+U+8fz1DvnMw9oODLILETetFhY+RdG3CSm9Y4xiRCWPT+lMgRdLm9ho
         u6OdRrnm2qZQ5tmQziIPhw71yCgqyiisPPgaZcG3iXLachzzZ0UL4hpK6Oz2M/45v8WX
         PE8Q==
X-Forwarded-Encrypted: i=1; AL+hErEIIMpP9rWBe9DGRYOO/Oe++cmLaAK0hipWplJ9ZfK3wiHsvdlyodOuuE5X2Nhj3/cERwtmKBRwxFIIpaQ2JyliIs8v@vger.kernel.org
X-Gm-Message-State: AB4q+uGveATCDOs1cwBWOEskrbNuJoIinO4Bof+DNbhc8h2teK0In0KQ
	oheAmrrGeSBIpngiOG3PCbCLuQcFLXvsSz3/+vCEGup5iKlu3C6A9pQsjGOzc6qaapT0MxuOcgq
	cj5jS9y3CxI5IrOcHV5g1i8llSkAs2PXXCg==
X-Gm-Gg: AZFdTZco5mFnyWF6xgK7O7Gw7hXEUQXF/mPW4LRMLX9FrywB416yjsTohakElGehJTf
	TmSYnG92DibvsDlb+2d1dLTyJhlWkbPg0QYHLDJ3IJCM9rJf1Gdm5xmwbfJE9ftt424fNUnTRSm
	7r5a1bcToF+fsBGUli16hnGI4u/LyVvtTw4gIchHESNJKP7mMWAo75wxih3W/a1kSU7kFIbqqA6
	UcOlFxDirJjZGOOJOZcjsvMKKAbms3tiZQ8gv56tcudd4A189ESuK9hLkFmYxKFyrgj0S5fVWY/
	fC/Q7j8c4S5U+6pTTC5Z+xBLAIvTA2cB6K1cA7P+EUYdtrj0iNw2zT7qtZAL2qW5y62UtQDSXm2
	gRlR4P5VpaZkNsb3CVLIum9Af7A/JUvG7OPMSS8oCdzwa6fmLLrXk08WEYfB2viE3jdFL5qPIBH
	W7PM4l5wMbNaCMNxZm08Mh814EBSdmwdZOeFFq
X-Received: by 2002:a05:6102:5049:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7ddc005af7bmr10352655137.21.1798812574933; Fri, 01 Jan 2027
 06:09:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 1 Jan 2027 06:09:34 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 1 Jan 2027 06:09:26 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 1 Jan 2027 06:09:24 -0800
From: mauriziocasciano7@gmail.com
In-Reply-To: <CAKWEGV5at7YfBzJUC5SbFRxj5ju2buF=SPNkUXpVydGE2tY8pw@mail.gmail.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com> <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
 <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com> <CAKWEGV5at7YfBzJUC5SbFRxj5ju2buF=SPNkUXpVydGE2tY8pw@mail.gmail.com>
Date: Fri, 1 Jan 2027 06:09:34 -0800
X-Gm-Features: Aa3M54oBqHHcvlCD-yBhpp9KoMn19nnDMNjw_I4LMFtGyFuqHdUBatI9k8z2W9s
Message-ID: <CAO7O_xgxP_xUZmHKmTM7boyCGtekaEotzSZwU9nrM5YWozVuyQ@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
To: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yauhen,

> but I also cannot understand why just registering drv2604l nodes and properties
> like this was done in
> https://lore.kernel.org/all/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> is not enough... This approach simply worked for me and looks clear.

I agree that the board description can be that simple. I added the
extra code in v9 to keep the fuel gauge working if I2C4 was missing.
As Hans pointed out, that isn't a configuration we need to handle.

My concern with the X91 part of your v3 was probe ordering. It adds
properties to the I2C clients after ACPI has created them. If drv260x
probes first, it fails to read the mandatory "mode" property. Adding
the properties later doesn't by itself trigger another probe.

In my local revision I've dropped the custom registration code.
Hans' ACPI quirk skips enumeration of the two DRV2604 clients, so we
can put both in the existing X91 I2C client array with the properties
in place at probe time. I've used your wiring and device names.

With the GPIO supplier fix in 1/3, both motors and the fuel gauge
worked on my X91L after suspend and resume.

Thanks for your original patch and for following up.

With Best Regards,
Maurizio Casciano
