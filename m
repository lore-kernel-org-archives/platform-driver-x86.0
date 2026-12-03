Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299239;
	b=MxESf9qkaX2caaESqBq1Yg1Ow3DaHm9Szn/k+EJHzvwTkV1VcBwTG5IN35XjKrPcikdR
	 g5a2qsJh+hzZah5YNFU+6e4SXj3g1awYD+S3ooicCzparjNyya4r+grAlj69+50imy2ZB
	 3FcC1l5hH0hgsVvwfK5T4km+TV7a6LrUoCLEGwHb6n7BM99oZDayltoRtYPigDEBhGETI
	 2/+ta7Omo+u3SYgemBq3WdJxBsxzsf/u/9PY5FWPIekbmTY68Y7ISh4h+97MVsTCLXjo9
	 GzuqTCIV/sI3xsuTgCcvUe9oaJoqi+JkyxHyDOHoGkH85UQDUn/5hoGn5T1dSAJ61aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
	b=HBrRMPwo1nreN2P270B4dGoSEDfPEAJD0NC6phg8OkSKTpfENolwkAq+KKsjYWpf/jS+
	 g3QqUmLxXBHsrzyVW2hWkRjIoWLWXFBR3ndPGFhvfRMkbhyNUmPhcM3t7Y+NyggeWkqk3
	 78Jh1OngtlGubPyo7mhmEX+Cjjq/o9Mlf798+rXqrTBr+SJtoKZnOcOwHTqFsTSbmB7b+
	 Pvj2CM2McG1nGIvLxh5TyG6Pe5ZJx4Ru+3z6I22gpxn1l+AGV8o1jW1P65n3x99B2ksdo
	 TMDiL0W6C18bOWNtwuYnrdhr7aDFvv5ubRATOVsQC4FkHYEUbnXgjSBlmCkk4nJffWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRGmr9hB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CC9606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 12:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CC9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRGmr9hB
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53644ab1f7bso121236021cf.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 04:00:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299238; cv=none;
        d=google.com; s=arc-20260327;
        b=QHESyk0bKenffOphHFJ4qfzQpSLjU33UwnkkQXmlfQzzNIDfmM0Wpt+DjPuZEhejZN
         V25IUkbJlJ288ftwgKnRff++3d60IoZR0yHmVgKg8VNx/1PYxVMoO/RMRww+7a+djwUp
         Eu/Ok4bk1gGO8EResmfX/c4KL/FmyZ00CLN3Rg6CTTTLXLbvF8Rgj2+61+Ge40DUgap1
         oVirjjPoic5TFT6mPQjJCI2dPUzgUQplWbegRD5njlwJwhSQJtF82Q20TqAA1GaSXyOY
         tlMPdRtxqTMO29BvoQJUnJYfP/SNTiZ3EZRBJYZbY5dQMhTrYm3EwK68OMb7I6oxwlEF
         1bVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        fh=Oh8t4HuCSI2H7T8DsvbkAwPnlUICzzjS1S1UQqpZ0MI=;
        b=DsXRlitwYsdEoxhWJIWZY2kg9KMG2ptTHxOfP1OrNl793AjvC9fa3n7TuUypZ1Y2Pq
         YnvIo+MyPvWlhDAAGkWFkt3d5KOyS6CHaoIEyJtR82HB5lYKC+9Zz/zkHXrzmR9j6Okl
         hdCY0gL2c2Ue4B2atPezKJuzQTLi8JQG9CAg4gNzU2+IIq9BPAlxT15ZbmEYjXY72zX7
         iFEvmI/jDCPo8R/JhbtlbEb7Qncn+ozaI+L+RdLZGf96++E067ebSkGyrG8yaGcbUXKf
         stAs84KqDUPTkuG36ct+0JfrOc2EGEMrQQADQ+mabyKKRYGFa0NqnazgINE6Jj6LlHNC
         BBjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299238; x=1796904038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        b=cRGmr9hBZTu/7ebOrQpBSE1NUjOedEpUAnA0AYCu5PftM08Nn08F6MG2OUMCiExfjo
         XEnQIzAMPdvfq1I4EQnXRKkwNUsnuoyrpnjZyjKzsq/6bK813YERvngdeuwvitz+pES2
         pVMwaNGBhofHBK3so/T7mjVANJ0J6KZjlBh3G57f66CaYIFlvo95kfTxKc+6M7pjxgT3
         UPm2ZjpSplCl0xTuXQPNmTJlbawCWSiKuhH13EQ9lSmQueyesUjuYrZssKDhIAp8c5vT
         P03YBH2TuTcQy+zH5gWEFUUAMALe18aVn+AogYVTUm4wjV9FDyURbgtZdH1DSmBi2gCc
         PEFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299238; x=1796904038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        b=JTOZH38zBEaMnq7RFFIpLizSlo9OFIfxac6Dgfs094W2HB7hvL+6icH6yasNHQqxiK
         RM90DlvV6WlFRWARMfeEvTS9t+sg508ML151lpCrQHGMs4MlzpMVdJVi/pDmxnyrQygr
         QGykViJAZy8FrbRgT7tbGCM7lT72XMD33lWki9SRHmf+pmFJIbM5cloGZ/SIlb4+jDyd
         XViNonN4wT7xy94p4uqjPFKnsW2Grye8bTuClWB4L1RZlVA8YjAROd6VqHFumiwhoBKz
         qd5TNy+0E++fSTl2GHxDJ2K5mJG+sawvIMM6btJTobzyEZsTptJgfZpTkoLRoUdmQmJq
         PYDQ==
X-Forwarded-Encrypted: i=1; AL+hErF1C3VZTnBlsQhZeGmGRmd4N1wxdMlV/IhtqbKicXGxIZF9Qjczk/invCoTbCYuD/qh0TfxY5Z5T47noT/eOXbdBzpm@vger.kernel.org
X-Gm-Message-State: APuU4Z8UQvn2FgSjDP5fYB2uhlc99z9/3Z+a1ATDiRrq3J1YfYiwjzUg
	EXByF7H9yYR4iivWTpgSvD+dPx1nvsZw9JFleVmhKRPsNQ6EZyTvNb8Ae6PYbzxrlAHWXrxtRcL
	1yGkgxTWIf49oNOhOrqro/w932fzvO+U=
X-Gm-Gg: AZFdTZfDHdr+TwwgC1vgTy+mCIlTp6wrleOCEFhPyyqeGbKSnmiVPtRb41vVPTkDQeB
	j8ALzR0iyoPYK3hmV1NzJuXkrHmADsehKESYdn6KcARL/HjpcYcpRCzOMYjpRAe/ArtE4V8OTvi
	gtRlfoXIaB1sSeUIE18ZK5HHOb3BCylXixXhIt7YvfXKMqpIzo7zHs+jL6NxsU9xByIWe1nAPGz
	qeWj0F7O9z/DIw4qv8PdHF3TzCHQ8PI6krdwkvg4L+Rho6l56+KOSR2Xy1D8aeywv9kcRpaT7UZ
	VR9Ndq10mP0b0uHx6ZKVIETzG7f6McmyymiPNHRUfKM2pVrl1xwkUqxIQRlog91bm8Hlwf6UrD+
	bBYsHtoHkO7DaEPXxrfNPdBGDnK7iaeXzMpggD/o+FzGrTy8=
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id
 d75a77b69052e-55d76ac6dc1mr845094321cf.67.1796299237809; Thu, 03 Dec 2026
 04:00:37 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ymc-82yl-v3-0-e30842671ec3@rong.moe> <179613667111.15932.13185881523363199742.b4-ty@b4>
In-Reply-To: <179613667111.15932.13185881523363199742.b4-ty@b4>
From: Mahir Faisal <mahirfaisalantiq33@gmail.com>
Date: Thu, 3 Dec 2026 18:00:26 +0600
X-Gm-Features: Aa3M54oIPjxTrl9wXix7JcdhueZRWhmzDJMJ1DZ65NDhJlcU5Idf8qrcs9kHZnU
Message-ID: <CAGAHqH7ZwT4ymjLnYFM+2YqXDVWbgDV_kSbWQFYL0wHMydTNbA@mail.gmail.com>
Subject: Re: [PATCH v3 0/8] platform/x86: ideapad-laptop: Trigger the EC on
 YMC events following Windows behavior
To: Rong Zhang <i@rong.moe>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Hans de Goede <hansg@kernel.org>, Gergo Koteles <soyer@irl.hu>, Ike Panhc <ikepanhc@gmail.com>, 
	Andrew Kallmeyer <kallmeyeras@gmail.com>, Eduard Aliman <edialiman20@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rong and Ilpo,
I tested the v3 series (patches 1-8/8) on my Lenovo Yoga 7 14IRL8
(82YL, BIOS LHCN30WW), built as modules on top of Fedora 45's 7.3.6
kernel, with my userspace workaround disabled and without
ymc_ec_trigger=3D1 (relying on the DMI quirk added in patch 7/8).

- Folding into tablet, tent and stand modes turns off the keyboard
backlight and disables the keyboard and touchpad; unfolding to laptop
mode restores all three.
- Changing the posture during suspend is picked up correctly on
resume, in both directions (folded during sleep, and unfolded during
sleep).

Thanks a lot for working on this!

Tested-by: Mahir Faisal <mahirfaisalantiq33@gmail.com>

Best regards,
Mahir

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Thu, 26 Nov 2026 02:08:18 +0800, Rong Zhang wrote:
>
> > Currently, the ideapad-laptop driver triggers the EC with YMC command
> > 0x01, which is necessary for existing devices in the DMI quirk table to
> > clear the pending event to allow further events to be emitted.
> >
> > Newer models do not require command 0x01 anymore (writing it is a
> > no-op), but some of them require other commands to properly synchronize
> > and set the hardware state.
> >
> > [...]
>
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
>
> The list of commits applied:
> [1/8] platform/x86: lenovo-ymc: Use enumeration to represent device postu=
re
>       commit: c1075fdb1fa1d78f7658f753cdcc168acfdd15b7
> [2/8] platform/x86: lenovo-ymc: Serialize WMI event handling
>       commit: 8a09da0490129ca685e2e6098d2c3372bae3bb8d
> [3/8] platform/x86: lenovo-wmi-events: Modernize WMI event handling
>       commit: 65ad5ca4fe497cab6768f2ae3f3b10b6820b1921
> [4/8] platform/x86: lenovo-ymc: Modernize WMI driver and factor out event=
s
>       commit: 421a6666611a4ec778585ec16bc2b00a0ea08acc
> [5/8] platform/x86: lenovo-ymc: Refresh posture on resume
>       commit: c4ae0f20a3f050d5599a5de5ec11ff4caab1b689
> [6/8] platform/x86: ideapad-laptop: Trigger the EC on YMC events followin=
g Windows behavior
>       commit: 538a23992110791865e060ba4dcfc515fc612797
> [7/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga=
 7 14IRL8
>       commit: c221c3b17288b96bed8bf04ddff753acf7d4094a
> [8/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga=
 7 14ARP8
>       commit: 802a116f3ff7ae26b4ce79758e15b9ee7322ddc5
>
> --
>  i.
>
