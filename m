Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030173;
	b=A2dGCJzffG2oyw9zsKHpIenJN0TW18bzrxn+eeZEvgxyZx5wXJymoVe7TEMu0CL8+nbO
	 tTmZ1iifhuQnQh3dCFsnL6TCI/J/a/APN5i4ayEBwmoxpVzLW7VqERL3N+gvfTdzlbXER
	 tu+8ugjNMVEWZLIaU+i17etmB7heRcK4zcLbwd85NF169i+XVum8VFeyGjfPHoNVgYQ5S
	 3aNnbAAYcKJbxWse+/f7agy7/rspD1HVvXit/xd/2tsxAshOrTt690ZLCyGGZkk99pOHu
	 Pb+B+IKlTidUhlo34FuNzQhtPUHDsxBRqFGUjzPArhqfQPyNICbTut1sWyUctOBgWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ar4HMNUuL1Pkq51CI7uPG1WRjwBp2CtnDmQBWyKLn4o=;
	b=k/bR3QhyqbdlgevV+ZLaPXMRizFuP7aL8InUIR9gIOLUJ/UeLSK37ms6zJ4cT3Iyw4Ps
	 MFTO6H+R1U9eMYbkcd922iDPPJkZflJ9T/kkcigr0Wc6iGVGpifXH2uexQ7G3kk//8QHW
	 JR3VCqJvT9bSD3yGPx7K2mu/Nr1QoigA6MC/iYOGsICo1RlthepMOKYiHtf9RYZTLTws5
	 yPEmzgOA1EuuSjOV3zaOOridR5IqKEEbATQetmM6iXW7dwHUv9lJ4WMwNUBaQ3b2jBNp/
	 /in0EzoqTnY8JxIsSEBE0vE5N2xE/xDBJttWtD7tjxc8B9XqR5cFMTV2WWIdiWg2QlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/NxqqiL";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91E2606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 12:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/NxqqiL
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f717c96531so11926655ad.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 04:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030172; x=1798634972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ar4HMNUuL1Pkq51CI7uPG1WRjwBp2CtnDmQBWyKLn4o=;
        b=v/NxqqiLUy3loIBXNmb10QzQmpXyYS7njDj43yeLo4nsQppCqmSr8HfeRYPXEV6BWe
         AS/MZ0QMW2ehvqDBgVc2XQTZwDK7ubrtYfZTyQcdg/3fcjPlk/CusgOGjiqrx2dcGBJI
         gmxsnoJEod8mUKRBlkED90epKH96PP05In/MsM+ywKvIFqn3/SUfLldIIWXf8CmE3FSI
         zkMUFGwhjm8C30RoWFn2WXcXBTLHEkXY/em0BavKjUnLnJpKwyHA2NrVQyvRLymPuQHw
         JUYb3WQy1b27+Whzoot86ymowGOMQXINbRsjLnSCFJGfmAo4B/Si6A+yfhOdSUhW6QJR
         7NBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030172; x=1798634972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ar4HMNUuL1Pkq51CI7uPG1WRjwBp2CtnDmQBWyKLn4o=;
        b=j9v5UOPA4fJafoe+27nrJJObu9HKb3lgc1KEYuj9UUdN9Q8crjzZYgZeGoPl/BRUtJ
         VLA7eP9wvbDalI1drpmi21ILL+omwpM+b+l92kAONPQ3jskHjzQuDmlU8c2ggYIVNhdH
         RZ7FBAcJWDxmGpQ3OoXfLH/08ocTtet0a/xof80bHg0gAtcRXyWrihvBhojvv09wR2iT
         SV7Z5g2URa25e7SRvg69YdlEqABQ+YoCfoqBpA8vxAhITZsBT2RW+7NyuCY7vhgoTGVV
         9/d5zFfSV/8LSixIsdOs5OV5Q5cazS69/ND2qj+k9rJtBgRmMAAdJoM1l7fjaYAskUT+
         AUJg==
X-Forwarded-Encrypted: i=1; AL+hErEuUl1+vWAjxCymY0hNrXCwVn4rYBGdTY27S1S8Te8YAkllI1cS/w+oNKecTnSD2nszdIJa5q/+4LQM1HJmHqdAbspd@vger.kernel.org
X-Gm-Message-State: AB4q+uGj0ZG5BjyZ4JEpHDZoAha7s3gsYVexQWgvdzCLy+EEScNXj5Ss
	kah7rKXxsapFOMnYEAae4VCPEmYmxkZViAPTo92TEXzypDd76iNLsBw4Ti87zF/X
X-Gm-Gg: AZFdTZdPAYN76M6po3kePbOAY7ubP0A/tIjeI//9uUZeJe5rUmSH5tmRdKCfD/N+6Fz
	XsLIIsTGROuqJu7zRKhipwoDUe53CbVtlBJT67oL9zZS0ogjhzECC7UYeCRJabSrtqOxEAbJ+jZ
	RIrpfgdCO+AF6sh/GORWgpaIHMe2tllX7Cx5Q0uQB3bOaK2UdpFjA459lb+AJ4ULGB3ohUj0b7B
	0I60t2FKymA7rtMUzCsNrQCv/vKKlbcwo/fxJYBaBxYideb9xsGwJXAKsiVkGSxU2vXpBRSZbGx
	XtoZWHKXoka8bI3Pz9EHg2RAbya9lzaZ1wQdxMPAQ7WaWZqBVLHYF0eRNB/2/n6NI4ON5egudhL
	CIKJNx/PC35Dt0lfJseb7WG47xXX+dIg8ksMvldM0bGdOdJQ0y/5kE2ilw0QTAhBL9zQPntk/jU
	6U2Glh1oGPdltxFQlxqi/cLgvCnDOZJJ/M5wj5hnJdU3rVxqBH9hYJ7XLFnOxVtGYjYojwsgjFm
	tf6sEtkPRqPc2NAbF4QItZR+85JW7K9gMldSNNhWWnrPGFLtsySuUVi3WxSY3uiiNmL619E0EI8
	hpi2BJSZUqQfjLYNl28jF6/P8U3poRFmJCIxebgKlhfu6OPMyCJlB4m36sx5R1DjsqX6qdpFVrj
	68JtT7SOMkSqw+YOqBXrvzg9GtVD1uQ97lApVQNkypvDT3LVZeNN4to2KmksjdJ+CTNpDnIC/WD
	U=
X-Received: by 2002:a17:903:228e:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f772148c03mr44419345ad.46.1798030172051;
        Wed, 23 Dec 2026 04:49:32 -0800 (PST)
Received: from ?IPV6:2401:4900:55b9:98af:e3d4:654c:dfdb:6eb8? ([2401:4900:55b9:98af:e3d4:654c:dfdb:6eb8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm90163755ad.46.2026.12.23.04.49.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:49:31 -0800 (PST)
Message-ID: <3bc2665f-f6e0-40ba-adbf-8777ee008fcd@gmail.com>
Date: Wed, 23 Dec 2026 21:49:26 +0900
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [ibm-acpi-devel] PrivacyGuard doesn't work even by sending ACPI
 commands directly
To: Matteo Bulloni <matteo.bulloni.27@gmail.com>,
 ibm-acpi-devel@lists.sourceforge.net
Cc: mpearson-lenovo@squebb.ca, platform-driver-x86@vger.kernel.org,
 njoshi1@lenovo.com
References: <CAH1PsxP8ySSetep31tBoVb-njzGJpStpZ64mnc84shn3TJMZPw@mail.gmail.com>
Content-Language: en-US
From: Nitin Joshi <nitjoshi@gmail.com>
In-Reply-To: <CAH1PsxP8ySSetep31tBoVb-njzGJpStpZ64mnc84shn3TJMZPw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Matteo,

On 12/23/26 20:18, Matteo Bulloni wrote:
> Hi Mark, Nitin, all,
>
> I have the same problem as Pellaeon on a second model of the same firmware
> family, and some new information that I think narrows it down to the BIOS.
>
> Machine: ThinkPad T14s Gen 2a, 20XGS08D00, BIOS R1NET68W (1.38), EC R1NHT68W
> Panel:   LEB14203N-WJ (14" FHD touch, PrivacyGuard)
> OS:      Ubuntu 24.04.5, kernels 6.8.0-147 / -151 / -155, amdgpu

Thank you for reporting this issue again. Can you please try reproducing 
it using

Ubuntu 26.04 LTS version also ?  As per last update which i had 
received, few issues related to privacy

guard was fixed in GNOME 49.2 . So, its better to reproduce it using 
Ubuntu 26.04.

> Symptoms (same as the original report):
> - PrivacyGuard is physically ON under Linux and cannot be turned off.
> - Fn+D does nothing. /proc/acpi/ibm/lcdshadow shows "status: 0", and
>    /sys/class/drm/privacy_screen-thinkpad_acpi/{hw_state,sw_state} are both
>    "Disabled", while the panel is in privacy mode.
> - Writing 1 and then 0 to lcdshadow changes the reported state but not
> the panel.

Ack . However, i didn't see this issue using Ubuntu 26.04 LTS . I will 
recheck it after new year

holidays as i did not have system with privacy guard now.

> New finding: the firmware switches PrivacyGuard ON at the handoff to the OS.
> - In UEFI setup and in Windows the filter is OFF, and Fn+D toggles it correctly.
> - Booting Linux, it turns ON right after GRUB, while the kernel's one-line
>    "EFI stub: ..." message is on screen, before the Lenovo logo reappears.
> - This still happens with modprobe.blacklist=thinkpad_acpi, and also with
>    nomodeset. So neither thinkpad_acpi nor amdgpu is involved: the firmware
>    appears to enable PrivacyGuard around ExitBootServices, and after that the
>    HKEY SSSS method has no effect on the panel.
>
> So there seem to be two firmware problems on the R1N family (T14s Gen 2a,
> X13 Gen 2a):
> 1. the PrivacyGuard state is forced ON when a non-Windows OS takes over;
> 2. SSSS updates the state that GSSS reports, but does not drive the panel.
Ack , I will recheck but better to retest using Ubuntu 26.04.1 LTS version.
> BIOS 1.39 (R1NET69W, released 2026-11-20) lists only an Absolute-related fix
> in its changelog, so I do not expect it to change this. I can retest on it if
> that is useful.
Yes, it looks not related.
>
> Practical impact: with the filter stuck on, the panel is only readable at full
> backlight, which costs a lot of battery life. For me this is the one thing
> that makes the machine hard to use under Linux.
Understood !
>
> Nitin, you reproduced this in June 2025. Is there a Lenovo-internal ticket for
> it, and is a BIOS fix planned for R1NET? I am happy to help: I can send an
> acpidump, run a test BIOS, or try debug patches for thinkpad_acpi.

  As per my last testing , only pending issue was that OSD is not 
displayed while toggeling

Fn+D but it was also fixed in GNOME side. I have noted issue and will 
recheck system with BIOS R1NET.

>
> Related report: https://bugs.launchpad.net/bugs/2044377
>
> Thanks,
> Matteo Bulloni

Thank you !

Nitin Joshi

