Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748059;
	b=dAO3MaKJZf6hfvWoOrGAY+Za9h6l3mo2RC4KELpfWAUF8WnzX3DaM9FehW+XRtKdWn4O
	 l0j+UA98/F0BUc/SVisE1W+DCaOKKvklYRguQ8Hg/hMQJeLhZ1Zp/an5amcn91X60vw2/
	 Opraxy8ziAFjqcgRAe4FvzoTrO8rLlvpp+V+ASu1T88j/kL9fc5rchBd+s9qNoeWHeOOK
	 La9tyxcxLs84Uut928rAchyx/MRPFqhxIv4J5fXgPCQyUuwhPjIbAEvt0dRhmh9DfzAUk
	 4mvfgJ0jlYNonUKbMajrw9zMGfiyp46MNgNTibDqLbR42GFKwu34qElUIhN8vb24DIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748059;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wd0cn7DFYU0G8f5e0ciH+l95iXH5R8SlqOiJ065MqfY=;
	b=Uj7SaHAmtze6dCFOXmEpHvzI05dQCjwpfTo7NKBEWSh1EJ9vnlEyQ4C3/bfCrYko3IMj
	 kZ/T0SWTnN6PExQ1ZHoUB0t2eYhi7oDn37EX9E1OluWenpMcSXlhhagKO/9LLKSbENyVN
	 OfQtiU1nkB0UpjfKKcx9CtbMCQgspUKurLo03XFhCUaLyJi1GHK/iU9wPsBAGkk0/pXet
	 WnT6kQgDywwN9Nm7ZObpigiHpweK16ojMueJsHmQw1Bj5bbCAXVHHVbUDLD98fRmFuBDA
	 h5gGQOxteAuYDVLmlm/TuAGP45P+teeveIHRYPF/xqgGPhj4beDsPfUJvh4LY0r7Y8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FwSrhJ0Q;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFFE606A32F
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 06:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFFE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FwSrhJ0Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797748056; x=1798007256;
	bh=wd0cn7DFYU0G8f5e0ciH+l95iXH5R8SlqOiJ065MqfY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FwSrhJ0QSaydTI7i7GeCXu7VFTGOwHyEtG8/rKJfGyJMBxMkt5XeTtwJjiBgx/lh6
	 3vx5suuiFz4l2kLTpUobrSISvGXVSLgw46YL7lFAMJsISHWC3DDemVgm5pVrNI4Y4V
	 ENo6iqy4TR9IM9nmtdJ4ge/dN5KKHrV8CdfvdmtvPNHUBn6nkRyJ40FV+H3YdFehP1
	 AQ6JWyKD81cAgwYuXJ7WkHj3/gAzZMLglO0knWQDeD5sUYvtuoDsCzgShjwGx40PjY
	 DFyCHTPkov7U1EdGuVTNBQx1+UVApNDz99Ac8inBa58drCHr0yKEDQAFsoDTq6vFla
	 0l/Cf23wK7/Fg==
Date: Sun, 20 Dec 2026 06:27:31 +0000
To: Rong Zhang <i@rong.moe>
From: wizard28 <wiz28@protonmail.com>
Cc: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3 0/6] platform/x86: ideapad-laptop: Report battery temperature and manufacture date
Message-ID: <XKd5Nfh-DAxHNimNFVAs6StEVrtwJxRJFxjJEakftPerfiHBklRFLs-602GidWbud91no8i7wMqi1IEdzeJbAv1FLyLU8i2xnuQ3PI5gusw=@protonmail.com>
In-Reply-To: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
References: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
Feedback-ID: 34868085:user:proton
X-Pm-Message-ID: 189d7cec6a6c12c1804fa6521d0249488fe7460f
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Rong,

I tested v3 on my IdeaPad 3 15ALC6 Ub (82KU) where BAT0 is
the only battery. I applied the six patches on top of for-next and
booted a clang 23.1.7 build.

It all works for me:

  - temp started at 22 C and went up to 25 C under CPU load on battery
  - the manufacture date still reads 2021/12/13
  - charge_types switches between Fast, Standard and Long_Life and back
  - thousands of repeated and parallel reads gave the same values
  - unloading and reloading the module and a suspend cycle were fine
    and dmesg stayed clean

I could only try BAT0 on this one machine.

Tested-by: Sourajyoti Basak <wiz28@protonmail.com>

Thanks,
Sourajyoti
