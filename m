Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798575816;
	b=1xAAXa4EE0MjhBTDn8YMZbP0ivgroCGu7i3dC3sOgRNU01qEdSF8aWOeW9hyVwtS+zQB
	 EDXXIoBz3lost3lAJIggmKa7qznovR+/83rCD77nZ6IeypkdGAvRzZnWOdCTU8DtGI50J
	 /S9ZqINjksvG4IjBSagRxAUY1tUDVPzXLNxYKXwRbDqRxQffFseq7EsvSWFKb3Ype578c
	 bfqirwiPp2Jv6efXx2eai0cFPDLHCLrldf3kbyI/XzQBrUnQa+mSsqRPsXLjVe1dtFJJL
	 KJOii8o0i/DJaAN6XodqOlW14Ki1K9NMZ7t7qJZBpu2XdNqEt5RQCiHI4FS63wKQ6zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uEjsFmz6Vz1LCuOGp1NWpJCdAtfCLP8qLQUTqQnBu4w=;
	b=E+zmJ1d7jETB5B/oBC08qCt7A5KmeWWKpjcQUE+xAcdhn/fa3gIt7bjaCKrEDFKqGPCe
	 S2y49qmc91Lqm/79YiC7GYdqDRNYqALgBR9piucxXETnnNjrL8ODBVtmCKJ/gC0OfZTXr
	 t4XJ132loRW53X+DjZoh6YCToJMjcj/tD8NchK2t++QrY/t2QDCTokXo0cb++3zMDmdVH
	 xq1b3nb98aL1GMNEbCRp67GWmJGvsgywf+WeOkt/RKPKlFa299l0q/5Z/Z6MyRpR08/0o
	 lshR1iIN3AntHAASaB/VuGqMe7tvs4lAqNkGq2szlE3wIhhz4lPWs1zdtjlkdLxjfSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRaDHmOv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18590606A6B9
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 20:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18590606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRaDHmOv
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a37c38413fso3535436241.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 12:23:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798575815; cv=none;
        d=google.com; s=arc-20260327;
        b=q5RTIrIR0b3WD68ktICrKiZ6aphTDkWajARZjc0DQmD4k02Ge1CmsHntQOAaQ1nHF8
         vk9UP/CgCPjfjXtmVx9FG5/yGIAwpk7Tk5WKvkvM2TN5jH31+2io4oze9LcDqCp17ZTk
         xRSXKrPbljGPMn9P/38GuAeYujhtfsvXiZDIswSvq4wG7Ki/CSh3C+TnKPszA9XJNPpM
         Sp9uruK+jzfNFkpIeGMjRezOXrknDC6rv8aUTbTflecFiEwd48O8+YmNOn6XK1RIMmaG
         sQyPyt/gkfSQEqr3Yzh4Q6AEg/n6s6mIMIcZZ0SHV70PLRdPBPxLcQz6Awsabfwg85TF
         DEjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=uEjsFmz6Vz1LCuOGp1NWpJCdAtfCLP8qLQUTqQnBu4w=;
        fh=Q+xLnUDquFgdIup58J+XblUvNmZDZ7/NE76s9xne+Gc=;
        b=dc5Bi5SVGEkj8e2WCOQ/h6y1bMXngQORySM9Y24MkswxBn2gmg9+CvrTKXfcryU+qa
         kHl5OWuvX7+qanXo/JQeV+4kIi0kdIQzVi7orEcqTBsp0+a+90HGgvZb7oraxmAcLp6t
         WWfm6i+sZ6zdY5py8Uka667L25FGM5LpB4trn8LTa1BZgTUfsVOE6pA+U4y+L1VLMJPZ
         JaEH55G03rOcbxBLdT6l22Oh5mhF6ca/6jL02mY9JxMec16PVWcd2kx+3ws66N//tuvD
         kj/gJ1gL7tgo2BNt+QA+X3OemiVNqEkuNk6sviUjlREdORilq1C8AwX08mzOUq18hC9z
         rF+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575815; x=1799180615; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEjsFmz6Vz1LCuOGp1NWpJCdAtfCLP8qLQUTqQnBu4w=;
        b=BRaDHmOvNhNbmv09ii7ibq7hnOrf97ynwv25EG7IKZTvvrVUBnGheQK8E3ag5tI+Te
         krCNYEO9oDIFLYQN/y4SeSfF7kBCYF78rHIX/Z9yOmxGbgEtnmRn/EEYCKGYnwvEfC96
         MzJ/JbUg59pPHQDnu5w6JS9wrXkHfoZyTR56PCM73ZMT9YnIPjeUwXNonV/nOSolB9vV
         1jEjqj2NRU5ge7dDJAEPDQISCCW2bbQNREb8hzRriGoHes386vbb0Ru2r5ap7aDk9zO5
         g/NxLA/EuZ+WOGy0MNOCOuZ+/dvYMqlfSSBcSPzT9eC3s+WM2zxb3pPB0QYYPSzgegTy
         FxDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575815; x=1799180615;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uEjsFmz6Vz1LCuOGp1NWpJCdAtfCLP8qLQUTqQnBu4w=;
        b=vgsSUeAA+nzmFshLiruBoLJ6G3U3FzhVYhgOue8qlqWYf3NsEnZFOgehT1aSArhKW9
         wrijrU+Gk+eX4DLo4cHPT8N9WRZQhzwmeLs61IMiCwnz9qWRJRIpw3uHWLFoevRURIQb
         rmPw7BvA8pORZzRDE4+Xvlg3UsxpY8FXCVnGitwNKnbTURVk60ogPEwBscGxMBcmip8k
         w98H5kgL7Wci5Vq+PJ9HlNSCkUTsezTll4gCnRqYnKdWCO+kDOrD0yL519DldzfmzIfI
         x2qZ5+zGG4ksPF0yoy1jRuptj6I6QGIXmKafQSa94FFrlbGJnewAJN/HD2OAUL+9UPDO
         XwWA==
X-Forwarded-Encrypted: i=1; AL+hErHBOllfNdskomYw52plJa96F9bYXkn9KCKx/wIu8qV/k4hT/ke9X6SpxNI87xLEPvyDgLtnafEXTkFIkEF3omb8xydd@vger.kernel.org
X-Gm-Message-State: AB4q+uGdFjBBjdBryVv1MD3H9g3kfBb/FOhjGwbP+FVSWEspVgqCo1GG
	vjR1yP0FhsxIkiO2miDWKGvrASIK9WV8GEsLKVIe1pFecCvSF41KJMH2B1blQgQOSZBAwHJXALC
	ld8szlsi3wFq+gyR1gsZpXgcynxTma9k=
X-Gm-Gg: AZFdTZeKGwPlS+nDkj3M40qtonGnN+/dFnNIA9f31EXjnrh9K9J94jRdms/hNSIKaNS
	T4W6jZ9Fzb8J7bi4Ymzf+5AYTR6A+Gt4eSNoMP4KjVc5dMPvxOxVaTwqx3vvCGKCgaUwqcnnNG4
	IDMUGmndJVaSrkKYq2RbZzJuKNdEzxjGf71FUJd2xVzjYGy+xCt3vj8GZZFxUbCL23qYtyQzxu+
	5G6Iof/VCz+kzgik5jMxpSckQLdeS5YDWGjpYBfq2i601Seh7BUvGOIgRQaDWKVHsejEM1jo741
	0iSZre/zZJlzL7GjEPxK9o/BIlkxPziEjvUELMeYg3eQLyLZvnHFNqs5qa61eKnM1MUlZvSdN4l
	WaOPSix/8UV15gpmzLQh+0XE6Z5UmJY2iL5y2GhXbLmrHCTgq4AtaKu2pFIlEdrYosI3VxYLpIE
	+kqg9/GMwnr6nExAXNGAif/4jMwZyhnC+i3dai
X-Received: by 2002:a05:6122:3303:b0:5f0:3f0a:7862 with SMTP id
 71dfb90a1353d-5f1f4b086e6mr7282272e0c.2.1798575814879; Tue, 29 Dec 2026
 12:23:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 12:23:34 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <179856500743.638923.9395947799678708726.b4-review@b4>
References: <20261229112119.738412-2-mauriziocasciano7@gmail.com> <179856500743.638923.9395947799678708726.b4-review@b4>
Date: Tue, 29 Dec 2026 12:23:34 -0800
X-Gm-Features: Aa3M54rK5iLwQV4kGsniVKIuBOdCGbdehucEYPuf2CYxHY9iJ8YvXOEhxWlkHUE
Message-ID: <CAO7O_xiFqr=W+fhkpqBTGLCSctTn-wo5NJbzr12ur7L8BXXR5g@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: x86-android-tablets: Associate GPIO nodes
 with suppliers
To: Rong Zhang <i@rong.moe>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, dmitry.torokhov@gmail.com, 
	bartosz.golaszewski@oss.qualcomm.com, dakr@kernel.org, 
	andriy.shevchenko@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Rong,

Thanks for the review.

> Does the patch need to be backported to stable/LTS? If so, add
> Cc: stable.

Yes. Commit 37e586675993 added fw_devlink support for software nodes
in v7.3. Existing clients such as the Yoga Book X90 Goodix touchscreen
already reference these GPIO nodes. I reproduced the probe deferral
on the X91L with the new actuator clients. I'll add
Cc: stable@vger.kernel.org to the supplier fix only.

> Since this is a prerequisite, why sending it in a separate patch?

I posted it separately because it fixes a general issue in
x86-android-tablets. I agree that keeping it in the same series
will make the dependency easier to track. I'll put it first in v9,
followed by the ACPI and board changes for the X91 actuators.

With Best Regards,
Maurizio Casciano

On Wed, 30 Dec 2026 01:23:27 +0800, Rong Zhang <i@rong.moe> wrote:
> Hi Maurizio,
>
> Thanks for working on this.
>
> On Tue, 29 Dec 2026 12:21:20 +0100, Maurizio Casciano wrote:
> > GPIO controllers are already registered when the tablet driver
> > attaches secondary software nodes. Setting the secondary pointer
> > alone skips software_node_notify(), so fw_devlink cannot resolve
> > the supplier device for GPIO references to those nodes.
> >
> > On a Yoga Book X91L with the two actuator clients described by
> > software nodes, both probes remain deferred waiting for INT33FF:00
> > and INT33FF:01 even though both controllers are bound.
> >
> > Use device_add_software_node() to notify the software node core and
> > pair it with device_remove_software_node() in the existing cleanup
> > action. Keep the node group registered until all nodes are detached.
> >
> > Fixes: 37e586675993 ("software node: add fw_devlink support")
>
> Does the patch need to be backported to stable/LTS? If so, add
> Cc: stable.
>
> > Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> > ---
> > This prerequisite is separate from the Yoga Book board descriptions.
>
> Since this is a prerequisite, why sending it in a separate patch?
>
> Please arrange dependent things together, so that maintainers can track
> patches easier.
>
> Other than these:
>
> Reviewed-by: Rong Zhang <i@rong.moe>
>
> --
> Thanks,
> Rong
