Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796162609;
	b=IdV7dj5W0IOpNNu4wAvSIgq1xkDQlz8TRdxzr77eGqp1tvXymhWL8p999WCMq0XA3Ls9
	 iIhnYuvsdxcrQyFoGLdGbRxVfWfO9e/ggrM7fcSQXKBbv3FFOlohU0zRmJtxmWl/uMoVE
	 soLZGwpcCs6NupYoxyeltakWiSpP+8HEgVt64pcIvxx/q84LBqhqApnLvAuEaXAeFBJoL
	 fpdt3X75qrPjNf7UQPUUz5pbSaKzrP1xp3zjCJCtb3o1/JZjF8wTaLcfflhQCYFRo/Npa
	 uwBhX3vJQ/25+l+MvmsyzSEJPipt16vV0R6Vu7w7ImRKV8UM9AlaW6+FQ8y/LoAmd8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
	b=DfYbkC9B4cxvAAa6g3z5PyO/VB+65b6V+x58NOj//SzkGxo9AUGWwBTJDDohuzTR17Rz
	 nJ6EsnHcAImjhgSkR5ueAYO0cb9PIZR8aSF06Lv23mahBT/3Fa9Oz3Qfy0P8XiyKdeu2I
	 fRynoZn9Xf1GvQo0aCgDyOdMbM1m5cUJzQVRKWM/STLVaLBSvZkethi62oIJIuqwDL/X9
	 WFVQzjXWbqucPPc14l9SzETm0ccKL4SfBGEQspJOlxxldfoSG8n0rT6ACVvP3rQ3iJ7Bn
	 JyfkpHdQSxTOsKRm4ZRaXItm/5Aki59uV2pqonYoUrwSpcNYUIOgknc5pBcyzMpkVfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2DYUX13;
	arc=fail smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47EA606A32C
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 22:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2DYUX13
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-14394530ec6so8044184c88.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 14:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162608; cv=none;
        d=google.com; s=arc-20260327;
        b=NGiztF/desiz5AFq/12DBy1/6TkZNefupey1Gp87ebEchACWvURwzo+GjfvLv1YfkY
         VTzRoFnSQ2FRmnVp6Q06qxgMzED6AKCCtKdKm9BFzf+rj6G9BhuZTSxw1wqdvhlpBlFY
         F5wdsEUiFUTvg50eoa77IiXZWiTiQJX+2d8HAnvNJ/BdPjayI12FIKMK3I998DT653jK
         tXyagTA3kF7RNSANZR6CvPdCNGYgjNhWcZSCueKuR8O8/5Z1Dw5pOY8QGVg3arIeKlR4
         MnJKv3l4JMlmwvQLyhfwy/c02tas1baUD9uBE13choiaMMBCTfkk2OQY0PXI+I8YYh4Q
         zPtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        fh=oj4Z3s0076b4Mf/+jtEASel1qmR/YJG/UyvfJgrPigk=;
        b=Ozeiq8tnlhTReAYfCEbOHurg5YR/Yr8YS1JPHNB28icUd4suz3XQqLC9gKGy4LXlKA
         kamb1Y9KAJrJ0fBDmOorn/NdIhVEgwRh/08TU5HYVsWmQJLYIThGFJCN9Ou8hYYnHaDV
         FtPuqI9q8b7Zf3jUGmCnyTML2fXltNRgR1PDuKhdBUa6o27AiszYGolKUvRlKkGYj39z
         tBOar623lADo2EDsNVMoEDGjj9XjDUg07/yLh5lxxc5lWyxn6F6AtyEuIL7rGXzjWm1f
         ivgBr1P0clHuZAV5ByqOQ8I8aRbhzOHrxPQv9Ts3LV1okv3dMHyp3YNBY4yHwEn+biyd
         qy3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162608; x=1796767408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=N2DYUX13i5X92nERsjRx/7XDkw7Umbp2Z9wsb42+v41Jcu94uVImbgfMAV3LHmZpSr
         hEsdUXa0GhGX8fo1nRfk2Arrq3/tdt/Lvhs+AYyKcTkZh83lTDOi4L0/yoOuEajD2dHk
         drAnWPG3UbpzfuEsKKPhjCodGK02/OrFlkLpHGExzjxeyWRdc/ictAaoYeD2UA6OU++B
         GrjVWmbii/dMfLT86Wh/UXFJLuT2WZZ6DeRzLWFZuQ7Dkc15ucl7pSh4zr/61VeKu3Uo
         U85ysGbvUWjmqnTQC8W6FCm3xYuNYzY8+J/qMHYx24+Bo0D2LT895/DtWnwHHfu3Vc6e
         y5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162608; x=1796767408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=cFeHEw1G5nebFBi7S+7MjCJZJaDS5DNDl3bdARAnfkifhKh2m2qNxe95KrcX/ZUf7J
         MyWBvFl/abEfU8ATRYuR8kffJE3IjUlUTrN6/pe/vjsjRfVzQGHKswnPQ6tJe2SfDO7d
         vrg8WI9httrAzahwzs1dWrKwdR1HA1LiB6qctIzQkQ0XsMvaNrEzdRo5HA4EauytGCvk
         4Z+WdwLZ+5yfz0kHwabc5rAjlMDqFCoEiKehKDnQTq9c6eJpzd2Cy/78qKKJZ6PLeiWy
         +iiKOnsmYoaChnEIb3iVZbpa1ZOhP1Q6cik1+8L/1UJeju76BWrQ9K/pkxIoNw9TDS9k
         Fj7w==
X-Forwarded-Encrypted: i=1; AL+hErF7XoVLZmEyPY6oREeq9oRulrvKBR1L10uKrAUyWU+P/gPNM725V/wCKknCv2rLtP2WWlJG/FBIDb7MT5WxXd/A8Nh9@vger.kernel.org
X-Gm-Message-State: APuU4Z8PyIEdPe5bcjgabrGMjfHq72Q9ME1zT5z/qd9IFWyf3qL77jC1
	5EVelt3GuY+ql198w0XIyfABw/iDCxaenWKFpLbs3Ab1msUBlKiK/tiZWjQFPb4PzC0T0GVd6OJ
	ADA8Cy60DVRq8Er7pmwg0q2agap9R304=
X-Gm-Gg: AZFdTZeplPxyosfvo0uYhnlc9lgtGdP51SxAqB78TjXb+mOlf85fOOIA96RPtfvBbOD
	fzh1OFknPHbtVCaCo6B2Ur/vl00+aF+QAQN12E4rtCnlW8od9OJUQBPBYuDoso7Ul3WRVnlDF8w
	sOL6A4dNsSEbOVY8GDnOx6w24F90r+pKStR8tf6X1JoXVvbBJi9i8lsphVom2qCTRkJmYqFOrZ7
	2iJL3RCA5R/cOC+If59XxSVDr6/Zc+qgAltrxJTWLfHyhBqaEN4CufGiB2hEz4JG6ytbSIfEEsi
	CEr42BKXOAtRortJZdZpuLgvT9wiqarYdeUsDjMpKlNW36Akvl0xo4a13HiqLNn5QDD1sUmjCs5
	+rIl3y2H4c84l46xd+ZXJMZiweTrC4v7DF1W/BjQURsWkDFNf9cqL+8GmVg==
X-Received: by 2002:a05:701a:cccb:10b0:179:a1d0:be39 with SMTP id
 a92af1059eb24-1b56b709cfbmr30060755c88.29.1796162607908; Tue, 01 Dec 2026
 14:03:27 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <20261127-legion-lighting-rfc-v3-2-15c55d9f15b7@gmail.com>
 <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe> <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
In-Reply-To: <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 19:03:16 -0300
X-Gm-Features: Aa3M54pcuijPWfGpFeYww9FXCxL090PFaHvT-kE5wO7EpjdMbsraVtjQI09Fm4I
Message-ID: <CAPKD0HeYwJm2g6Ofh-4VnKLqFm15V4v-fjf0QmBs6rn-KaVofg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] HID: lenovo-legion: Add keyboard backlight driver
 for Legion Gen 10
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, David Cemin <dcemin@nvidia.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, Aaron Erhardt <aer@tuxedocomputers.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, the v4 link above is wrong. The right one is:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com

Ciro
