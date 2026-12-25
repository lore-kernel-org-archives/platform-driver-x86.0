Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168235;
	b=ajQBobQyPuQKWXTofWesLOMRcpSr85xCtFngs3zvbqWSsuWiLbHA+jqz3UZ12pY8M5cs
	 FowZxNRbrgpbPrdcJw2r18NmCRU6T2rZEiWvafGlkJBNO+Ei24+dyfVbi3fj11mn6GvEl
	 aia7Eq20+pmQlfy+9iXVj9Y+cwmQgkx0Y96wMaDecF1dUafNkveaBtc/4Z/jsfCvjrtoM
	 /mF4peAZx8qAxt9oBltIJYdnj11x2MYVqBmkwlADfVRtrJ207NruWIKIPxyK8IkF16XEw
	 i+hEFM4KsQVZRtNBQJZ4CpMt5kmAOw31EEwYeEss5kiY+o7vcRlvmh7s1eMdKpi43VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kOICuN0WhwywgH6fy95tvZRXwW/pczZjQKrRmgZHuwc=;
	b=AwTRvmKIM8Alva98DtIdKN7TMoiFd/XzijRemgXig+B05yqSeTw5khk1xZu8OdYn8eVa
	 CXbYnOnXYMEqob96RZPSuoG02LoF0lgX6MUcWpUa2tUlHbOiCZZABzIXC1czC037dRCJf
	 Nefn4mmgHfh0TcY1kG+g3ahyrYjqWzMKZbPGEqAPRkKJF9BrDMAmyET1fzfJ3OKM2If1I
	 vROreZBmwUv3dLmf/ixIF87OXl0NNxecu4+H7Q3fY0WS6LJd8on5cg2sUKHB49chDG7Ed
	 3dJbebRzfNX3Tb43lLpk3Tdaaehy57Z2gOLoQsP+TYHC/C1jMo0uuoywoTzyDk9aLMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iASNRNSg;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B13606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 03:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iASNRNSg
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2017773a91.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 19:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798168234; x=1798773034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOICuN0WhwywgH6fy95tvZRXwW/pczZjQKrRmgZHuwc=;
        b=iASNRNSg7J5adJ/xmTj9d+Oa86z7AckChj+ce23aiMeiVyXW44YeeM3KnVn2MOr4f3
         LIooJutoGE7/uEhZTpA6+RD7XMpQyNv+TQFxHGoV8TDzhScRL2YDWqd+lR6wr/pxGopo
         yj48ERH4ybph9zL3n8iBJLQ/l44KSB10978xvBrX0ji0zyYz18Y/PX73kDTXrlQbcNI6
         G6BBZBc2D9xC635UU9ug/qWEX569fdguSyt0RcgQ/ssw7bJ3Zav2EM8korbvIgotIn0j
         COX8KREVjbNUB1iXq+fulVfMGcGFYICqU8uxr/c9Porio3Ja6HYwnq8VUGJVwfnXapAd
         Eeeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168234; x=1798773034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOICuN0WhwywgH6fy95tvZRXwW/pczZjQKrRmgZHuwc=;
        b=0R6OnGRc6Bjh7Z/spWAzGpxW5gc0Suw1IzQ2woJruL9M9aL3CfXSRMSVFMbWQx4FIK
         ntp5ZSQxi4w/enrTmqZKddTFRZrLRP/U2chBwEkGGYgUW2BWQnT7QO7E5I8pGN0gCFn5
         4DV3ZIHNXdPULKoA88rc+OgY2xMRz0aVVzLF7uL6VfpvFMOxRlkFldPNnHPoSTKt+EJL
         eUcfqOXS4PUMIdD2XqDW3C6vm+LvmnR4feybsbkVjHANm9b6AkzFjxfiArbrQ4y3fOzA
         I4F1oBhrDUm0CfyJRgVLgWSU/Nv/8cCblFqPxZcyYZcOCUIMMkrk223ngK1TD8XeSV4u
         67/Q==
X-Forwarded-Encrypted: i=1; AL+hErFWCYJ+kHS02PFtmRTNvD9YBuB6lx1oKZWZyJUGml8jxJag2txUyoXHwgLDukihQu8qDtsO+EIzGClokteKHkdQyIAy@vger.kernel.org
X-Gm-Message-State: AB4q+uFcAEh2fxlHCKsCZy+Wq8QbQMZd2w3fytvbkTwJO4BpfuuyAsHh
	xa7RbSiqMXZOfl4aGaixV187PynRpLm4ufdBFpukys7n+z6VqVriLvwJ
X-Gm-Gg: AZFdTZe9D7WaH+TsxBSmuoIOZiSZ3Z9owUgdOUFLGqbMFsuSm49Ea/eADi2FyC5XJgu
	JSWXxFiD7EP78eEdfDGQXQTwst28SlF1J+1EER3CXd3JSR56YLwD3VY0LwP8ucnMciTQR7Mjslq
	Z60AlDGIEc1gx44DhPmgOt4W4zJFf+iVZt6QbGOXdeS0QKT+zrTwL0226kXkTBEpqMqrlvSJWVh
	ukb/Ds3K9WS3Tx3ub0SjZ7aRqfMy10YYfGZ2ljn8dk8o+JfW84fAZspKNACESiFuR7VS4++ecQe
	zsTxop5hESSFRff32Yzi3hrYQzGppYKCBrxEi+LeHioGz4NK85DxKCcSkRKfurCctDHrX4ys0EO
	b5PP3zEyLIVYYv1qWAJYRo27nUCvsC3RN6ZBlE/8k/fQieZJe7hyGPmahM0vjGcW0AVp1v/4ZrK
	bMghXhEYxnCD8kVwEkDZJ2hA8374bulX+f6rzLXjJXIf1kxU5G0rvk3lZiWbgtaPyTfTEi6Rb4c
	IKoTdeth5ECeJpnSnO6x5BY5tIboPP6Uu5WEUEyFNbjv8XXPj4/P1Qnus0tHBgsSdQ5VxRBXCM1
	pr3jVfY/7jCULFfOxK3Xw/y2KHXkyChv0J9U5muq5AYJo5ecu4ZaOTM4Rhbwt/DLddESmskK7Ra
	+E0rDZu/nMuenLQJIOcdl9UXCX2Y7rp8Qda15I+HjssttQjgKakqIq0x/uPNiIHt38VWNAEzJbg
	==
X-Received: by 2002:a17:90a:2ca2:b0:3bb:dc7f:def2 with SMTP id 98e67ed59e1d1-3bbdc7fe055mr5302951a91.22.1798168234502;
        Thu, 24 Dec 2026 19:10:34 -0800 (PST)
Received: from ?IPV6:2405:201:3006:11fa:8a4f:43cc:29a7:e5a2? ([2405:201:3006:11fa:8a4f:43cc:29a7:e5a2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm17295807a91.8.2026.12.24.19.10.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 19:10:34 -0800 (PST)
Message-ID: <ba36f54a-3991-4431-9260-fd9e644b21c8@gmail.com>
Date: Fri, 25 Dec 2026 12:10:29 +0900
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
To: Matteo Bulloni <matteo.bulloni.27@gmail.com>
Cc: ibm-acpi-devel@lists.sourceforge.net, mpearson-lenovo@squebb.ca,
 platform-driver-x86@vger.kernel.org, njoshi1@lenovo.com
References: <CAH1PsxP8ySSetep31tBoVb-njzGJpStpZ64mnc84shn3TJMZPw@mail.gmail.com>
 <3bc2665f-f6e0-40ba-adbf-8777ee008fcd@gmail.com>
 <CAH1PsxNzBpO9EMHpN+Bc_Qce4nn-t_Sx6bumYYzFffpeaVvQhg@mail.gmail.com>
Content-Language: en-US
From: Nitin Joshi <nitjoshi@gmail.com>
In-Reply-To: <CAH1PsxNzBpO9EMHpN+Bc_Qce4nn-t_Sx6bumYYzFffpeaVvQhg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Matteo,

On 12/25/26 02:20, Matteo Bulloni wrote:
> Hi Nitin,
>
> Thanks for looking into this. I am not able to test Ubuntu 26.04 right
> now; I will report when I upgrade this machine.
>
> However, I do not think the GNOME version matters here. Please see my
> second mail in this thread, sent a few minutes before your reply. The
Ack
> filter turns on before userspace starts, and the cause is in the BIOS:
> the _AEI table lists GPIO 68 as an event interrupt, but that pin is
> the PrivacyGuard control output (PLEN in the DSDT). Linux requests it
> as an interrupt, which makes it an input, so SSSS no longer reaches
> the panel.
Thanks for this explanation.
> Booting with gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 fixes it
> completely here: the filter is off after boot and Fn+D toggles it.
>
> Current mainline has no quirk for 20XF/20XG in
> drivers/gpio/gpiolib-acpi-quirks.c, so I expect a newer kernel to
> behave the same without the parameter. It does have the same kind of
> quirk for the 21AB (R1QET54W, GPIO 11, Caps Lock LED).
Ack and Agreed
>
> Could the stale _AEI entry be removed in a future R1NET BIOS?
I have internal ticket (LO-4837) now for discussing. However, it will 
take some time as most of the members have already started vacation in 
Japan.
> In the
> meantime I can send a quirk patch for 20XF/20XG to linux-gpio, and an
> acpidump if useful.
I don't have any concern sending quirk patch.
>
> Thanks,
> Matteo Bulloni

Thanks & Regards,

Nitin Joshi

