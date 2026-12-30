Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648458;
	b=t+1qJVQeELO6zVWIkRJKQwIzsFHlFeDLl/QwlavG7sL90X2XZqLmPFk/PMCuXJebKXJJ
	 nOnw8CdY4GY4JH9E+b9s1QYBPUgrHTqF6APxyLUPa1y9kluZ5ulsq47/dcJncgue3YPNg
	 BkV3tdoLGx6gB6fgzQlqITPsPlyAmb2lrkRYWUVXwRfMXJeS+o9zcDxYsIq9kHv2Uulkq
	 MW+Rr+ZyxfmgZQFvW30+bvcnVc0xHBFIatpTs52BvctBw6nj99xpTo7Fa5U0HXrA2QyE7
	 ybShc1NCmbuwHVuNozdFrNNQ8wohdbtMBq61AZZcW4dzBWT4CZBd22eqK0OMoO//dDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
	b=H5OhBHQExA8ogMnRAfPfB3Ko1aMbA8CW2l2Tt5YRjUM3tnbKQHkXUS/sHLie2MzdIxfF
	 XUAPM2frQe2tI3AZmhJOBN0HpISBpQxOnWyAenH9wRwBA/iLs7lN87kaUqCYzAcEW2Jyv
	 yzFqEjWQ2NIwPUI2GsUIO3ZiPTxlvNr0EoI/tHkHb1eFJnNRT3GbaaalKsQD4CA2y80oe
	 bDXsq3Xjs3qZgjpsMCB3Ol0+hsL4fLYgtAwSxQr6rg8Sd8Pkb7Wq7ux+GBsGEGb6HM30L
	 Og6LH5cNk/4G+/NNYFNzLrl+ewTagY0RugZJ22FfuZSQYoxiwWk7zu760yXr8jlqBZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NENSQoUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC387606A688
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC387606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NENSQoUP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso192052566b.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 08:34:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648456; cv=none;
        d=google.com; s=arc-20260327;
        b=QGpTPNxmhpYVe1oBb6gN2D/4d3Zl23eeGH6YhEwF9aNxLrmhjgIUpkK3YNte27k+hu
         EZuwaUSuSOv0UyfUSTB6AGkhb31pJxZtf9a74maZ/iy3ZFQRV9VQgTtUU4O2BopO5OnZ
         vsBEyTYNHdxNom3tcNFAFzzbzNklPIlqsnSb2wi86jTAuOpnYjiodU3gqaRkmvH8CFxV
         xg/6AiSL63Jnvu151cyxTq1zA/gKvDuYrTLaj9VqwIjPRESrEv9Auzxt36gM4Bsph/X9
         2qGLmbwIc9NrpTjmrBvWSzAGAjnr5Eo/qHUkys8XwvUHW6sApolo9kd528AC5BHyPEp3
         oQmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        fh=aiKAUVD6vrqQBHG1pGwymBssdvwdH0+OkoSZus04evw=;
        b=clS7aJr+1U0/0z28Oz8rT0ePD1XA7KhwTXEFNKYZjnoeGh06YIAPn2vtf0Ss+5rPCa
         xzR/pFRhEPDiVDKSA9rnY2dN7esfo3U0VQZsZfv19XqLi1s9vQQWnk02yNxkinFNIH5m
         Wxi+ZJlYAe3pmsk2C//QkmQi0xdqI52L0BQTTcLkVDyRoYOd9Tu3+E4eOPMS8nwJlRJP
         pK5H5fOMPopS5YtIGp2Ye/XJNSikzDMNpEafHTXXN8C3KAPa2Kh/TswwaWhblDvPz1XY
         H9m/VeG6yq8izUxohcuyJDNTtCV2VIZMOs4kurdi3FipSTj26r6YTJCee8J23U8DZNVE
         /b8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648456; x=1799253256; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=NENSQoUPxyOHQh47AorobrfqfMYsxxzxJ4PUaQ0eEVRpvxpsarGudEgg2Wlhqx8xwT
         ga6jxBcUJzh7xg4ggXGEEB/p00W59gj/XBzfOO0vFBbzEjz5cMvlPcAIgsEFtWHQheMx
         U/3EkmGHLgubxDdJS2Ai4Q9AHvKyco2MLC6eptDlp91cn9V4mmk5E3jQdB247UToj/9/
         TeW+4ViNLVyJmP/gT3ag3qXPLxIl7k+ZA1pePCq4XLvVm+p4JAl2VtB4A7cky4dplWs4
         ihKcmh82MY67OtOe7QK1Fi6C2cb/v7xqBDj7k/qGyzJTN5y2l2BwLrjk2LfQ875uJtdP
         HqDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648456; x=1799253256;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=miKfyO3SIKXDEwR3s6hrarIZkmKjvggZ122YLeREJyMmIUR5L98B9WRi7nGrk7VY/N
         q2kGKyAMRXcXDSChmJBptE+NAPjt2Bw//NHeeXK3cc2qIF9jZsCnD01YlATZCCZlL9/c
         YxClU8LOZ/C3oc895yGnZnzk28oAg4hCwXmneNZrv3m+6CNTrDcoY3iC6mI4ztsLODk8
         mUnjXld3i/wigbOFoeRU68/hw7NszAlIcnI5mIMotj1mJdcuXQy1F3MseFd3jv90y0wE
         U8u7ldt4AGEfpZuhN9qGpK5+RYNqbVIUYGpb1qWTIWIxj1Vz+6HaDdekOF/7pAdWJi+B
         FTbg==
X-Forwarded-Encrypted: i=1; AL+hErEVlot5MzPn3klKERDQooXyqte9/zILBeTtA51PXbYe1ZmZg2fyXxgbyj6v9z+DH+upi4kU7cVGu8n0Q51tHVp/Rt2S@vger.kernel.org
X-Gm-Message-State: AB4q+uGEpfMH+hIxWtfSWEfFVmKeeud0IOe68AnmHpJl+CAiP0+K8FLS
	dLQr2nwrkE23GuWOTHwFQ/HmOu8S1UEGnnksVLXoRfP9JW2zEqjZa+R9MT3EY/tqu9/N5qcysfL
	lTRszHp6Wji5C6P+prc2LhzA5bTwn8Jc=
X-Gm-Gg: AZFdTZcrkE8txpG6323YJy6yBK2xL3IWn+BJJSOZpf6y47VJdMR1JqN3hTR6IeSzNeX
	BhIyLBuIQEfvHv4bIzDfmxHpsP0VC6DKrHX3GbavPAcnGY317r2GXgijpSEX78Xm7CsJoET8bI6
	S8babv37OmOqVdybkD0N4GZTlzw312PFj3ieSH0BYVWlKruFLOWBI8W1mRZpQibsKj9aKLLh3VL
	1Qz1hl6VDag8ZDxYbjbNPtSonR7FGxruIVCcX3ZeJQBr+A3RteL93hSplKiIUJc/PmanJhomtZq
	RAHirX7aqYbd7EidT23zgb/XvSoV/8rhndeHXgkpP/QoBjQ7KvSJHF8fLU04nfpLbOF44nnXNn4
	0EfiZBVBjVUyan1j4zzVb1pBlfRlu1id7sGjzgcN2alVpQSpnQrSNzalsKUpuIm9XGSVq70Tv+n
	a1BWFcQV8N4ro9JOf9HKiuWvs4D8nalaq8mLAMBI6BVOQKfA==
X-Received: by 2002:a17:907:859c:b0:c51:e671:1263 with SMTP id
 a640c23a62f3a-c59ea8041d6mr1520493066b.14.1798648455939; Wed, 30 Dec 2026
 08:34:15 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230151106.6320-1-me@ciderboi.xyz> <20261230151106.6320-2-me@ciderboi.xyz>
In-Reply-To: <20261230151106.6320-2-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Thu, 31 Dec 2026 02:02:52 +0500
X-Gm-Features: Aa3M54pA6foDdPaDztVzzOAZalchWersATWr8bB-74I_W3c0rQNvOz1QKppXVoA
Message-ID: <CADqcGB=+Mg5GtGBZVS+De7JU9BFV3fFcX5r_Q_pjwbgTObEZtQ@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] platform/x86: hp-bioscfg: Skip unparseable
 enumeration elements
To: Nitya Naman <me@ciderboi.xyz>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
