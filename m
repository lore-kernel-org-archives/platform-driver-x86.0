Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077559;
	b=nypDoj0uCSEpEUNrORV+lh4mT50qvmkhznCJzxF3++19SwQnFX37x9ZhN+fufigIekgp
	 llhFvqATANPD+QJYk0XWk2rz98IBAEn72NChTaNTuB41bl5npXOGOYhriyrK1/RAjIXqS
	 3n7XVTM9w7rboBqM6+ntf9mGzS2tYjfOijNruT46De75Pu9O4xIf9NYlnqKGgIVkPE+uR
	 18K0rIt/xk/0q7cNRrm6FQz6J/vXImh9A+VRMKeWPqSRDoNHXI9QXAB2RrZJwO0L9G2HF
	 /S5cEspJA7Ij9lw1mimz/5975TUwymWDU0vsY9PQIuHjcUnpWhZ9fVHBUaoUITvgr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Pzj9LEXcBdju7/iLR73JcbRnyi1taWbqqIIrh0RvAw=;
	b=DNd2o0jtlnbIXIekF6RaKvyiNwrlOSuEI2eiWoxhat28otxSRrE9F/jecYdVy3PqMNvR
	 +n706BtUwYvutBEOqmNN+nLu3O9IiU0hh+V79c5AJAIyE6VuadrTu0TKyWqoUEutTxyNq
	 QL9V8y9m4Vf5sjlmh6vUZgMn84sVTTMaN+eJbG+64A42M0LAGZp36q48JTUBy3G3Zvlhv
	 nOLbGRnE0u+2rxdBEvjFgc0q1tWMgKSaObLu2Dt+5RpWfydkQl0WHsdsKWKQ1fFrg8mvU
	 h8AmBProEDdRwU8ASe9JfoYFMypZp9f6NF645svJ8Nx46MYZsQEaKrDDYsoLeCKrLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKA7yL7a;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB57606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 01:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKA7yL7a
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so1490776f8f.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077557; x=1798682357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Pzj9LEXcBdju7/iLR73JcbRnyi1taWbqqIIrh0RvAw=;
        b=TKA7yL7aLteNq67uvqIb3tk3YnXkCUSvvhRrhrWB+p0SzNjPjRF/T8IfwY+9yzcXf8
         m3QDditNVcgje6mHUPL6hMvjbD6iuOeHN5E8i136QKDpBrxiROEOpJ5USSfB+AdkMiMc
         g8VVjPCSpcbtRXvPyjOC4NeSKIs1xPBsqsPMSDhwXZdSyGqt6IRcY+cmCQWGYwdB5GlS
         DsjRba09vY72ZJnmsvuef5ihC1fOtFou84l0Vz8Imf2Cc83OiSokR7tgI+E28VhAeT19
         P5J+z2VjUl09tzQ8NhUAG89a/54KmUfeBT0sj50amcDu3GhHjcoN0Ns0nEEYJLMFMrtK
         uW4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077557; x=1798682357;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Pzj9LEXcBdju7/iLR73JcbRnyi1taWbqqIIrh0RvAw=;
        b=PHbZ5ZHHfREUkygQcy46wdTCSzdDlmP1RYTPhMKOVjtoDoO70uhtzkfLzSV77O22St
         SbRwRDI7GsdZNV5Qi/csvd85xFS1OM+emGTjLzpv5/EjsQIHzr0atVMk4C6sVoW99CGW
         lfsjHgG1zDIrKEKsas9XYwQLA6Ey6ocLp8XD3a4amRS+3t145N0F9loprhi25VDHpfSA
         EiBp/a5xt369EAbsRiq2EYsmNW3BJIMwdLzEKEnIgnfiUOgucsT6o3vDI6ayFGyli9e3
         R5HmJLP9iGTxK2Xl0biUAb0+DEl3zyjJNy/c+IZ6xlJIq2/T8CpvGcwjsCTLLxPPMZfO
         aa3w==
X-Forwarded-Encrypted: i=1; AL+hErHDzhZQM52+GwcIgnhDNnCWGC987X8aOTy2+jeiZGz9VdsnCXTWvmoqiaB4o1I7l32D6RSstYsHQ+AYsEYh3+kcch2D@vger.kernel.org
X-Gm-Message-State: AB4q+uGpBXs22W3SWI5CH8yDyg7LYHQAnSHE49y9+Q8CQh75XNVfo+F3
	UUJLuUXuLniGCmjsfUTfyTpR9L1fPivJLvdMIVReBb5fw6PRa6wY2SY0
X-Gm-Gg: AZFdTZeDDZ6wa//mjjEVW6hSCxsPkGuErlqtKwXboma7FbkATwEZWRDpD+HSV5XfubQ
	KY0nzlW3tJkCvvGiyOP1FYIkZkjvIV4Jh3sDZEaz/x7YVXGZdvqX1jzNOIqDWP0VzJ5RMmNqD16
	a6I3FuHJi4wKGJxZ66nUPWfLi0vTIcS9SAHfXiuSUqfl0GAWw9kMkB1mOWR6DU5Ff0xyEDxbLcJ
	To6+c4uOOILLSeNvRgO8+GJikn7++ye/0hNwFUDCvpMoVqWGZI7V1nSOT1R8Aw6+0B3j7SqUeDh
	l0VAHm7FSixFjclCCYUxVVQt6ZpvmC4Ao/iWo2RItvJV0yWSQ+mVfUdNQk+VA+2qobqMUFOxZ9U
	SNAPBffuuucQB66SmYLpMdLdRjpXwUKy5IZSMuc2a3oUb/f03Fq4uIw7SFE84OVD769sNmKbY8a
	ImK3o92zKNoe9uJfWFeaKqKIDWy6XM0k/6GuwwXe7NCzp2RK+bSNJ2/P8gsIg9lvkWuLg1j/b1h
	4x7/buiS+Npu7TrWk56kwXOhaZqU67qQAaWAddlRr/RoUavfr/IiUkGOJkMqNhLAPJuo96s8LOR
	93UMmah/3gBqbIkD/EwLfwhhpif9by7PI/OoIv2WzDySpQTR6rOi0UyntRI7tffJviKNR9Lc9Ms
	zarBs31qzXclEfGxywOfSpSopi/MgQZ5De5ZyMS4o2yDT6oC6e99nI0UF
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr13842323f8f.9.1798077557392;
        Wed, 23 Dec 2026 17:59:17 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm18273532f8f.26.2026.12.23.17.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:59:16 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] platform/x86: x86-android-tablets: Yoga Book headset detection
Date: Thu, 24 Dec 2026 02:59:09 +0100
Message-ID: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Instantiate the TS3A227E headset detector on the Yoga Book
YB1-X91F/L without making fuel-gauge registration depend on a
second client.

This supersedes v4.
https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/

Changes since v4

- Isolate optional GPIO interrupt client failures and release the
  GPIO on setup errors. Let the client request the trigger type.
- Keep the 2.7 V reference and one-second insertion delay.
- Drop both live software-node attachments and reprobes. The
  separate Input patch handles haptics at probe. The companion
  ASoC series handles codec GPIO lookup.

The fuel gauge can now remain registered if headset setup fails.
The sound card still requires the detector. A skipped client is
not retried by the one-shot tablet probe.

On a YB1-X91L running Linux 7.4 with the companion changes, the
battery gauge reported charge and the switch used GPIO 77. A JBL
headset was detected with its microphone. Play/pause worked before
and after one s2idle cycle. Failure paths were tested with mocks.
I did not test the X91F.

Sashiko identified issues in earlier drafts. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

With Best Regards,
Maurizio Casciano
