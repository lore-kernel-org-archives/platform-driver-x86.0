Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798173396;
	b=QOjMf4TIggYaZHLF7lyt/mjKFTzQ+DQh67X423R6lxDG/hstuF2k4l1ItK6ziFQN3P6c
	 QCstoc8cqlRwbsxVkizBwYQd8ylbQGoHaSO3hXeW7ODdNGAhTSJZpss6KmufvpW018f3I
	 OEgBxTyLliFwYQKwASmpuzzhPdqPTgvV9ig8q6APT1bTha3fTnMmJAwDGFtIjH3g6WVlB
	 AMs3w/2QYrTYa7E27FJn8qD8qzu2EanoZOgBHdd99E1gMEiP7u15D9c5XrmWZTA8GeYel
	 1FMs0sYlHPz1EtR+d6XhTLapzbqyL65rrvbm2ghvDkkTmiquK+rztLPkmwHuNyFvj7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=JyDJSbgmCQSHKHjKRUvjLU/R25f4VXEPEdg/s8UEObY=;
	b=2Coqw5/Ww2lgYTKLFGnS3u66gGAryJguNaCaf/PuJnzsyek916wiCfn2BcAlxCbRdutR
	 1IPj6kTzd7PkXOQoaMBPDh2mWBijRM5dYqdK74At+HBgRS3BP0zHLlSOXKC5XnR4p6GwF
	 vQvwVvI2bR5P7t3oBJFUQntpykbkfv/6HNNXr2qN7lr6Y+xA34nOb4ReZy6vtdDw/iGGD
	 bpt/6dMSn3uL6H7Puu/gYtuZNE//YhiHUFwzud1YCp+ICvBkyWfhwazThQOwBuuJ8NMX8
	 s0+nGliCR4ff+tSJi/HqhDCeyVfCJgd7j0JJIcOd1oNFCcuc40WFUaaYBTYv94jhK3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlrbNzMX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B42D606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 04:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B42D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlrbNzMX
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so4087074eec.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 20:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798173395; cv=none;
        d=google.com; s=arc-20260327;
        b=pHGdftdQM+8nsDre1ANUcCL/1/w8TWAgSwiiV4JSPhQphmQaRzvmX7DMYIYvBxLxJT
         9lzmZFS06UC+1LiqHCi5/rrkgaraQFGPC4BOEG1mTw9RCFtMVtkikHNWv8xmsntyYcA1
         zw/kmqtCOy+Bo0OpoFFEWstADGiX4TADIFjpVB8LxHHj2/KDUhJfjWzq30gltXFHvYaT
         0BaB7hWLw46kCqM7t1GYXYxDRn34XSVASvylHS1VHW1FiZtq3OWaA+6sh5qwQ1vuIkI2
         MYn0jN5bLlAF/TUsNvS+MUWQYtfovssNO562ZD7AODbI2UA96fswPH5m6+MMydJ8C3/X
         im5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JyDJSbgmCQSHKHjKRUvjLU/R25f4VXEPEdg/s8UEObY=;
        fh=LAtpHtVR30q6rinFeyskR7Ff9QyURHB8q3bpp5R7hcA=;
        b=MMXGfbOrMOhFpMLGAxZue1IyqUPO6fRHyo6vCHedF+VZGXdjQzzoQmFlrjM5ZR6t3f
         lET4QdmPgnXv6v6Vx36IWVYHg7Y9nvgHoS46ZoIp1wVlhVcDFCLskkkmiQ7saKEOEwFQ
         05uTbBcGHCaEc7ggT8h0muzMYn/BAmQpClRm6UZIqelvKrS4Vlnyt11crcVb3dJ93f5O
         rm7+1ntjBSszfmjbGe6cQX0XIBthz87wIxtL6+NaQvVYstLy0fytkp29SK0sA3OD8a6C
         /folSE6hxeNUEp0xARyJVYNnbI8WMnEy3zXjRE4CHI2c0v69dhBf2awfhOJBXyIzgpXP
         ex6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798173395; x=1798778195; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JyDJSbgmCQSHKHjKRUvjLU/R25f4VXEPEdg/s8UEObY=;
        b=LlrbNzMX6qIaSF8AryOK7EQsIzwi+DoEolId7pvZQx+AAzAfFWSA4ss/+qWxiTBxMJ
         9RsekIqLwkJCFtZsRZ5wVxy9MgmGe8oTU1FiUKqRVS1za3oYD7r/RFQw5kMMFttFeVJE
         OJaCUJmBi+EDQQCKkiyHr5augNgyb6zEoOW4fiQNHSNEtCqbFNx2B7ccPcYL13Nz2/gR
         JwoPnX++BPf+kBSaQLJuolMnqpRusxNlyiKrMAGUTIDgNls9AbXiP7TXK5vcLqzRztsc
         r2uq0cE+y0ba0jGdwoSUsEwA/tCJtyodlXiMDEcariPUMdpk+eWeH8Rpz1FU7Ixms6G4
         SjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173395; x=1798778195;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JyDJSbgmCQSHKHjKRUvjLU/R25f4VXEPEdg/s8UEObY=;
        b=2axUL1gjXjjRkD0ciWN2IqBT8k07uDq+lIYyWY84LfGLjKBH6MItgCctKOMNFsL1A1
         HTViq3Vou36FTP3rMr9CB76i36yy2K8HxSLORFmaEJ38LOAM/kCvCFN9FIw+E6QVMtVM
         EApyiu8SF9qkzOMgoaxv1liZTITDvuqgLdZzFpiaRqrkch3sZS0g0Sz3Ps1nd4J6UEYv
         4hKA4Dod1jOgyGhMZPXlh7fkY3FBXVwaD9AbNvZOpmNn4r0mkKe3n4HIwDwfj72JybbW
         thfaq8Q3NrVNpt6SRGxfl+VtoCiK5dqhYMLgG6V5BaCndaYpOrM+BBKD125PAm8rsIKk
         ZXtA==
X-Gm-Message-State: AB4q+uHWrfNhKs91DxAVcY1/nBkM5ivfX6ExaJp5FozfmYAOtXuNbqKK
	c0Hph2UjJ581PeDm26yWkwzTID0iR058SPglgt+IB+OAbPxyV2YgdACwWJvj55fWnaQcBeMwHqi
	EoQat/1DiLiQgdN3g9xgLLkqtCMcm/GYQ47bI
X-Gm-Gg: AZFdTZfqSwrE15+gZpzTPqCT6h9EGodsS4RLf4AEwR7iaRAhwqUb6U4L9OrzQ6m3l4l
	kf+4vQ03wCO3c351HoOzxBR4TjP/A0v9c+nMfFGZ/nFXjwPioMZtZ/B/3JDnMXjkvIo9dH7V+C0
	t19WxeOhib+dZ1f6yn3DaX1TMEHtWtZQpEGfm2ZEj77e/240NxJ9HAN7AOD1ZHpNEoQhaDvBbjt
	rCgHV8YyHCsxuXwkMPLu54p137tKntuuw1u0zrlCdacZzaSaBNkLJiKW0eBKfgDvrHEQ3nwRr8k
	PSqTuRjsK7IHfs2YWB4r3n/Qfzgc1ef0Oxn3piTKL4+A2rlPUHb/eLYhNXGpkgqK83qB/SppGyf
	fP7XSCKtk/hqFPj4QXjclUhcBGNnhZiSqNi5XF8gKByfK+BomscXs/vOaLen9W3bxUYcABSZjWm
	q9adfj3SI5Mq6fQvZAdNt9rRUCQpnsB/12LF6kOyAZsfqLf6yQun3mTsKs5Z0uVzMkx2GsIogZf
	OAkbnqEieTxASMkembWwwl8BjPRiSdJTOuQnksV9vGbKeQS0g4+grxwlEOm3Q==
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr15438699eec.26.1798173395278; Thu, 24 Dec 2026
 20:36:35 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: CatPrinceHQ YT <catprincehq@gmail.com>
Date: Thu, 24 Dec 2026 22:36:23 -0600
X-Gm-Features: Aa3M54rP0yJRDUhyZy-7KAjnP5ewvuTaZb93JI9rfXBxPM0j_1j2eFc5Nt2OkHo
Message-ID: <CAKVCyt-idgPTbTNNF+VzePEAf_UdwOYei6rMPteNzFocZ97-cQ@mail.gmail.com>
Subject: ThinkPad E14 Gen 7 AMD: Finer backlight brightness tuning?
To: platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi, I have the model listed in the subject line (21T0CTO1WW, BIOS
R2ZET38W 1.27) on Kubuntu 26.04.1. MLCS is routed through an SMI and
EC offset 0x0D bits 6,7 give Off/Low/High, plus an unused 4th value
that looks the same as High. Toggling them at fast speeds through
script produces inbetween brightnesses with a fixed fade time between
changes. Does its EC support any better control over backlight
brightness that could be exposed to Linux? Any response, even if just
'no' is helpful. Thanks!
