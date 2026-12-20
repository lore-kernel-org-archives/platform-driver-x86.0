Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751499;
	b=3SsJtj7GUF+MjcSOhqPIABZaXuzUngptNzl5W93Dc2BmmV/cJSVHZRSzJFnZziF/O8cT
	 wHAPcBNHZcvDT82i7cMcYpP8LJj6hpguyAlPw/vAK/6sCZAtZV/cF2Q3ydH7/f0nGQ0vA
	 /+XxbnksS+Con0YdHy8F77f+DinE2ETVV8j0cnebxmY+yQI9uwg/BFq6fYRgy4LTMOUyY
	 qXpT326BNDEHKFe+81YFkiOuANpqwYYNr+xon1qZg6Mi0mWi99WzxzB9D+MXdJzRdxjWs
	 DwXxLWvfxuruawnZdVsoskwxzmj2mAqLPBXCb8sApb/+DUI1gVi3vx83MwsKViYZLAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
	b=ZQCdMl6hjtv7BPnXM1dTmcMSZPOhZcSPGpiQNq45RcsXuVQuKpsYMWrcFG/WpCV2dGmR
	 a1qlFHhn2Ia/KzzQWXtYXE4FbFghwF8gqvM/lxmgcV40o+ZdP11/8KOhXLJZKLSgDB4SN
	 9tU615wCI2622PF3OTgLeZTpTeuKi5pywY0IQ5HhN2PKXppcej3S++PNQOc93u+uG24p9
	 7BWS7JkKPKXR/Xq4OpusdF0dCG0iOXv/1cb0tbiF/XV6qTBu0D8XvdKtNKHqNFlZZTxcl
	 /RL3LpclowEwncY+1dO4GdHhxtJZAmvOrGIM95umDA7AcUtmFxf1Ysera7v+GZ7dxfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VvhAi/B3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97611606A32F
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 07:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97611606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvhAi/B3
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7e4e4cddeso5305167b3.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 23:24:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751497; cv=none;
        d=google.com; s=arc-20260327;
        b=ThCz+nco+gf4OuFkrMKV7vBZ1gHxeX0p8U5ONYxp1nV02gCghU3UrwtyagCQTnyafa
         6/eeCSEnuioe0CYlKZhL3CJUonnsxbcf0rdINF1Id8Mpev5D5Ehkfb8+/uq8ZrVkXauY
         KxwGvVpFnyS+DnR0igYpEdMlKtlj8F6NG3GDa5yvmn2fR1KDfd2qnCst8xOChHOInywh
         KjNP5d9MP7gaaen4gYsuxJiMPaa9fH1wg1kPLigvnZ3t3cLrbsq0Njca0GFvOg8w5I3m
         zsb+8QwfgD0IuGkT4kwHWQ6CRNm7V6YaxhSgiRjdYKJKUuRoRsBOcN1aLZr6QKwT0q6D
         2AOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        fh=rwv7LrWmORSVqRgKSKheeT1BqGdy/nIbBICqUmD+U6M=;
        b=r55beT+VGLZw3wrrXlx0R/k/tWWmhGGaPFyMw6CbTQjfy5T5tF1nVDft1NztCjol3g
         1TRqtxnb1dDleHraQuNjYRaUL4svPnAF4fGqRN2G+ig/y0/cdTUgorIgdXknnq5Tbm4q
         mwhZx0n1fiU3XKy+jkV5YV9t0SAhyJt6DFfVFO/hA4yn5R6W2oLuDf4YCdCvCOfqcDpS
         5usPUKRnsD2VkUhMeRfYiNoVOneQJJomh6UoQVqlkjL1VyRSX1z9HxbfJWPE5aEpWxjL
         5OyumNtcZBPFHWZmnPoYerlTtfV+9ZDbh+/nKW2X1CgzhsgzqLlgQ9+4NSVH1+/pxYIu
         uU7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751497; x=1798356297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        b=VvhAi/B3+8VkHKZyO4UrHzos0hEteEgYv84PKeXPMYrGdBttN60baTci49bBdxfWKQ
         g2sPG7IlFEyEsc4h0fCdRvkOXgNvb6aM3TpXwjDdg25T+iyOu1lBqy2920VGdQ0grTS3
         1aYl8kBuTY8D+NUB0qiAu0gbsYVoEnRSeYXGYxWV8s4PjfBjyelilGkCXnkun1GsA6AE
         s1AhP7+fwb/PJv2Kn2raYEC3blrxWsnsm/uy70KtQFBgIu4rFrPenfEeEksjOKVaNhhd
         Bk8UFYMYxpHcE0/VkmEd8ZwrVG5RnScqzPOCd/0CtJY1xTnvi5rTyETCATLBxSkqpqJr
         fgYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751497; x=1798356297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        b=C8N0J+B1BGpGsevx+hc9lseaSzJzQJsi8SglZRWPRZIAh5fdACfvm0KBdZzMl0tiRw
         icQIKaOnWrWDW7CxMPfQb9oRvZYSWboOEGBQDzaLLLlz2HEIJ17djZGwtr4oY3nAGuGl
         A3E84k86OzzaWuzH8la4FXLQ0yjjzxdSgW8cyXDajjuUkyWsmS8hxoiwfHqjMFBg5wLO
         YxRdyNVBgPfxD1zDQNfP/fsmBv/8Xy29loL1Xgye+QDrvM+YqhComTsqeJCG1zmyugRi
         mOHSBokYfIkSNrDJA9nLnJ11tSnfy3uLDGn2H93xp2JD/3D4eZdtjUd8TZNuziY8gu3Y
         dNIw==
X-Gm-Message-State: AB4q+uEwDdlCM4pUTfvC2Y2VvewSm96RkrujiDNEIEefullALiUaSeNh
	j+FWd4a3MnLb0OenwKn6CNs5XAwzIDn8bM/mKVXP5K/0yAnk0znrutg1a447NRb7WrBUgvAe0n1
	x9z1p1EJsWFtYmF5bGsJv+Oqpgc33T1g=
X-Gm-Gg: AZFdTZfHAJ0piXL5I8qxw3t/EpZhUINOH3+20EYCr7Ph6N9qAdMTDrMdfE+smpVdly1
	NF8ia+9me1PnP2Hz2e/V23lKLjDSSQOh3QGb6eEcMMVXs8zDZIPWGDLxqJHJVUhvC7wwoWgaVz1
	rhuq97RRUhh6UwGmWVK2xeVutMJ6ngmbVXbeV6CACkvfoU7MbsHibrlsts5uY3RDM5YGZ40sJ9T
	nf/mHAl2v151nslGME12fh6Vad3i+Jd7NyoGC4VmA8LL36bNNbPDLF/FGsCUHJNx5ywmxgWInk8
	dfkGUQJ4jTm65WpurZD0uEyi/L22WQJXmSAOJuejm5AU8OON6/6JUotQos2F56gqxg3nc5mUu6f
	FbHbr3IYFx3dVbicwxB5+DjnEvkRcdEPKHvRhoudtppYbyS094vkWQFALFfvrxK3w5SyC/WJZSS
	/gWHPT
X-Received: by 2002:a05:690c:7003:b0:8b8:f35e:d99e with SMTP id
 00721157ae682-8b8f35edb12mr5760497b3.46.1797751497676; Sat, 19 Dec 2026
 23:24:57 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082119.729292-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219082119.729292-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:46 +0800
X-Gm-Features: Aa3M54q5kl-pRw8LTCZF_iVMzXZmQTLXbum3DeUUuDAKrNIf91L21Sd4N6lQNKA
Message-ID: <CAAwbnpcXvj6ejsw7-VuUktHVwvLovQaY3Sbyb7boR7UStrBOyg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ISST: validate CLOS only when setting association
To: srinivas.pandruvada@linux.intel.com, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:21=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The CLOS field is output for get-association requests. Checking its
> incoming value rejects callers that leave the output field uninitialized.
> Restrict this validation to set requests.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 124e2dbabe46 ("platform/x86: ISST: Validate logical CPU id and clo=
s id")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> diff --git a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c =
b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> --- a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> +++ b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> @@ -762,7 +762,7 @@
>                 if (copy_from_user(&clos_assoc, ptr, sizeof(clos_assoc)))
>                         return -EFAULT;
>
> -               if (clos_assoc.clos > SST_MAX_CLOS)
> +               if (assoc_cmds.get_set && clos_assoc.clos > SST_MAX_CLOS)
>                         return -EINVAL;
>
>                 if (clos_assoc.socket_id >=3D topology_max_packages())
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
