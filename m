Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798526864;
	b=VyBVUUgjP3xrg8rwZxT89CqP0sV/oAN84yTyywdg3p+eTjXAdOc+rHv2G/jHnu6F/ilw
	 pJIUr+xbQAKzRJnj8dkcx+mFa7G9LjZK+NBzkxpJ5FFEoiVHvlzC/nBlIctNvB/rq4SAo
	 w6Lu82rcPnVQ6eFOa35L/i43/X797ZR8FdWZ8yIQseMZq/Od69oyGnC41vxYParWCzzFp
	 LnL6L1BXDKtio4KfZrznVwTUau6yBqkQjwN9M1+kNXB7ndaEEF86UzAb491Sz363Tl/oa
	 vdcxOY4HFI0mBsnb3Djx2rk0oR2Rv8dOIqzcVAYCk/NT7n5TWs93uZvQV33Y/EmrMIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 From:Mime-Version:Feedback-Id:X-Pm-Message-Id:X-Pm-Byoe:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=toOc+H+3/F7zATHaabmxTzFP3Sa+nB5vozNk5b3Cs64=;
	b=GhInC90NvbUihTHcU52b/kaA7dWNNkI+s6DC5VmQmsIazrzda3Ffhra1VxMFw/gv9U3O
	 cnDum1h9HNuuZQFGYYPiiGgJ16tYN6rnSyl82igNh+mRx/eisngQGXGphDU3bXRi6RcWj
	 uKTQvaRTqRkkFLQEtN9cl4sjzl+01FKW5AtySRs30jWPyuTvK0H+6oArEfM9FBv9st6Oi
	 wMw7OS6D5VIjnHnkhbC/vgGYlJx24nHPx6kqW1x++AAgJeeQxe6vf48s9q/Wbe7Ms415C
	 zKen3H8oLSvOkDq9GvPdl5KGeNSw+4awdY/ouptRImuP+1ooE5iQ+HkDbbzbIaYz6Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GuOvDICq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0525606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 06:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0525606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GuOvDICq
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a3aee48916so2134641241.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 22:47:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798526863; cv=none;
        d=google.com; s=arc-20260327;
        b=OVkewDNrdbk1NDXPXf/YmpkMuJVQD2JKy6DeCymwUlP0umeQ52I9C7a5LTKq3rcUaQ
         rMX6shnWJkPmvNJQAXqMaPSRiZmHY30I3D5/XX4kdccXz/EaKv7EYDQ9Nk1AWEMY4kqc
         hW8Y6DU5p5Gx5yb9BDcWSF0nVVjLc82F0BY1yHKOiiyb0ezcWRIYT3FBjRH3PTcrFs/t
         8jOqiF3jbP1TeLtU9Gv77d51glBMLqZWksnjp2kHLlYtTM0cj+MXcm/hdPeNKnwA9Pc4
         H5pnhs6vrKp4J6cqHejYCM43HaOuAdosg0cD5OopkQQr2UWcjYp2zAveU7y/jS2z6Rwa
         NBpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:feedback-id:mime-version:from:references
         :in-reply-to:dkim-signature;
        bh=toOc+H+3/F7zATHaabmxTzFP3Sa+nB5vozNk5b3Cs64=;
        fh=grOGVrz8EwWL0AwZed026J/aypluVCkcsnoCg7xSUcc=;
        b=XT3eLNhP30eadol+/1y//hdxRdZxyDb8IcflVK1ce9AScBJGUi35iYAMbg7iZFp68r
         HTDY0Ao4Dhg71q4Op1C6v0M7Qu4ajWBbmidVZUyvPTrvT/auZgVtQMEvVc1UcdRH/GXU
         D721F6vsdF7Pvw3XWt1TIXST/PBBiQ05N0iAQGGcJSuE6CkAn1BRBpz65EbDMxdVGZks
         mcZ8R3oYkyUTfd7jiksGd8AtRfoj/xGnksGWfEL1okr13POtAjPj43OMpdtf2yhWDrpf
         4ji4/uxEfAjzWBgNkuYNMZ9xf705gZtQn4llFKr3pqdQh1JCdpwT5uBb7VK/WSMh7lVB
         RArA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526863; x=1799131663; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:feedback-id:mime-version
         :from:references:in-reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=toOc+H+3/F7zATHaabmxTzFP3Sa+nB5vozNk5b3Cs64=;
        b=GuOvDICqEGdh89WVnnv70W7AsPm9OtZF7YE6au64iJcyjReMnxJwlpwjAzwv8VIp5D
         MYiq0jS9amlIPe85ueKrzwAAROEyjXaV6fPxkzGTQz6GuEVHm/ELPHAdweVV/tmn8FAm
         1p0gTascV08hHZyswwXejEAFYkVRtIO7bGFvnj8lMWu38SLTyH5eiXjEt0PwXrsvMl2C
         cwD3vDKIGQIBdCoiH3cSgTMDjGiTKqr0tuEFWHSJHB974mcZibssVubw81ALwlCIU35I
         9T6rX9A0qsaU4uwliNFWEy4U9KRVx9XDxpqwwRz0vfEjbgkUf6Phv/xVTecGtbXgv1uy
         jFDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526863; x=1799131663;
        h=content-type:to:subject:message-id:date:feedback-id:mime-version
         :from:references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=toOc+H+3/F7zATHaabmxTzFP3Sa+nB5vozNk5b3Cs64=;
        b=D04UqwzYwvQsxwPrHrXybtGFah1xVY+Znyvr+2mFtmOif2oiHmKbbd0I9yB6mUZHc1
         UJfLue1Cfj/EYr82768sIamDxx6BOT12EmOoLE6xiqenahBCqeOQU9CyXQTKxkmevXxL
         fZy/dUGFGFuiJCZxZOyN0wq+M/Jy2LBbyYTNhmjpk5m5CmMe8cTJIOtNKPM5Yv3zE1l4
         XWsnhke255GZEjbiXuptiVf8v+hx27jiJX8AB1pyKFzARXvpfkg+D8Yis/Nd5bCrPAoc
         wt55HyqcrdAyW+pXyRRpqbFPV7OoOHZ6kP+38InMNd+TLAKdePMB0TWvhCtLh/s6OYTE
         aMww==
X-Gm-Message-State: AB4q+uE4Z/CGLdY4QX2Om+s1OP5Ju4hE8caez/rbN7sAqUFYiSso9elP
	6WPmhA5FExzXiWBPOhD4a4SvRWOO0BTpxDge3SFmu7+Ceoogh9VZvjE/GGXxP7tqL8ZEbs9feIg
	yNuKOG+AKLeS68i6DW9zGhMmE/IzSwm8Piufy
X-Gm-Gg: AZFdTZfidbjrJDfxXKXlCa0J+iQp7OlqZnRau4oA19+U2MG6tunP1X4WnHlAsUaGmpV
	uIqoBKTF9QICV64PNdD6qkSw2p+0T/LbTXtlYMh35GWlMbzVKAweJdFwk0r8Ybzji25ei0ZbfnF
	A7IvdomibCuDtrUtZKX2DEQWeBF9k99chsti7bL6tCxnU+AGN8sDVPCv+K6uwlThfIVR35/gywW
	oT1io1hxbuYaag6CtnLeQGB+RbysXwvtjiYT+Icwrlq1NLqBekX01j0YhSxjufED/iosIA5lb0d
	ejLR+6s+mOhusmC1zY8yviuzaWNOqso55wpYF0vmSbCbsRx3pWnnD06Mv4qofxz0wbI0knvocnn
	kGwaxhBTh8AtIBN3CmnmSSlV6mQv3u8HoD6BQzZZL1KgPq2+4U6tgi2zpgw==
X-Received: by 2002:a05:6122:88b:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1f4b93f61mr7180834e0c.8.1798526862797; Mon, 28 Dec 2026
 22:47:42 -0800 (PST)
Received: from 923746734024 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 00:47:42 -0600
In-Reply-To: <CAOq-Mb_j7ymGeT1OpB0peL1-YDy1cZ8-xScGOvw2ttZT5t6JkQ@mail.gmail.com>
References: <CAOq-Mb_j7ymGeT1OpB0peL1-YDy1cZ8-xScGOvw2ttZT5t6JkQ@mail.gmail.com>
From: Nathan Guiet <nathan.guiet@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Feedback-Id: 209434812:user:proton
X-Pm-Message-Id: 48984daed09a5c1abad07a1ff4ac9dac94b596e5
X-Pm-Byoe: eLcMIc4-xAzAvT7RqecN2NNJuxXsxRfQqy_S_H5EYYSc3I78XP47KbQH1HFJaAsoVZKu3avn-7Eo-abEs_2KAA==
Date: Tue, 29 Dec 2026 00:47:42 -0600
X-Gm-Features: Aa3M54q8tNB-6hN9Vm6Rgzy18VX7mW0lddT9r00CSroKYt6Udzmzu-51NnuCLvI
Message-ID: <CAOq-Mb_n3kQXSp+kLC+adsiQsBMwKdMZaf8pzO0m25HpNXp3sQ@mail.gmail.com>
Subject: [BUG] platform/x86: hp-wmi: 8E41 (OMEN Transcend 14-fb1xxx) still
 uses the Omen path, GPU cTGP never enabled
To: "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, 
	"hansg@kernel.org" <hansg@kernel.org>, 
	"ilpo.jarvinen@linux.intel.com" <ilpo.jarvinen@linux.intel.com>, "sjunhyuk1@gmail.com" <sjunhyuk1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

On my HP OMEN Transcend 14-fb1041nf (board 8E41, RTX 5060 Laptop),
the GPU does not reach its 75 W maximum under Linux.

Commit 93f2e0df2866 ("platform/x86: hp-wmi: Add board 8E41 (OMEN
Transcend 14) to feature board list") added 8E41 to
hp_wmi_feature_boards[], but the board is also still listed in
omen_thermal_profile_boards[].

thermal_profile_setup() checks is_omen_thermal_profile() first, so
the board still gets platform_profile_omen_ops, and
victus_s_gpu_thermal_profile_set() is never called. This matches what
I see: platform_profile_choices reports "cool balanced performance",
without "low-power".

Measurements (Unigine Superposition 1080p Extreme, on AC, stock clocks):
  Linux, performance, nvidia-powerd running:  ~58 W
  Linux, performance, nvidia-powerd stopped:  ~50 W
For comparison, 3DMark Steel Nomad on Windows holds a steady 75 W.

Commit eb328b02c586 fixed a similar problem on board 88D2 by moving it
out of omen_thermal_profile_boards[]. Would the same be right for 8E41,
i.e. dropping it from that list? I have not tested this change yet, but
I am happy to test a patch.

Board 8902 also appears in both lists, so it may be affected too.

System:
  Board:   8E41
  BIOS:    F.06
  Kernel:  7.4.0-6-cachyos
  NVIDIA:  620.85.02
  CPU:     Core Ultra 7 255H

The measurements are mine. The code analysis was done with the help of
an AI assistant (Claude), so please double-check it.

Thanks,
Nathan
