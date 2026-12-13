Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184230;
	b=xB7ocZIscGnJX4DNbTI+VjcshANgTOqBK5F/wmPUY5w9YP9XVmcltKUy9xMOPCzRMPQa
	 h7r/ifhsYVfXzy8Ew4x026P+ug3oQIqZ7sOV2WJSmKTIGdHrwEOy8/UeQEW1N6cD3bPYW
	 czK5QpXU0ObpyaOHGULblUegTsBUs/tAPygl3rB+bwNSwuj4rkl7hf8cwZaoUMhYGdX8O
	 JFoVs32NEFLyTMgxfTk5eaQrsk8tD815ipCQSuDZuicM9YyfecWRupWGhLsYk0W41Ocxq
	 opaskvksbJQNtD8899Zo7BbjjzLlssjVBivGbxCWAf5n2EX6kIbwQNDysCWMDmVFZcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184230;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bRNA7NA3UxWTptr2aQS3fBkqJxHz4OwqGlKESUzAw58=;
	b=qE5QnuqLQLpPhkGm6LFkz0WTJLBWK07eidguEsTBbwgMkv9eqBRiKJhVZ6PJAk8eVvOC
	 uVqQoys7S7/53mUy/nmSi/w2I2oww0rnavAkmGLY53wQ9yd2Gbj7ZooVCHrRsSaDMbA8x
	 hz90jEb/rhfKUxYfhM77InAO9TAunF/zLNH+SorviYJP+XWlCffSl92wb7NbkzGpnHCbc
	 EgLRLjnS2ml51D13PlgzPbxjl+o2LSozUiA3RNJd6AOL1pFkNXU7u9kV3AbyaO1ystW98
	 nKHjW+MtYeiRSMFcym66tH/a69vpn1eyAQYzLA+ecNBCeHkJQDa2D3NCyCPBrUjbUnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhkQWdUX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B24D606A31D;
	Sun, 13 Dec 2026 17:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhkQWdUX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184230;
	b=VpCA0lV2/klmrNm4tlLbVkkWEgF5kRMvwSK545giQ9vWrIgfUtqK2MPBnZr1SGZV9wZo
	 ceYxL2pyPrPABU3Z8Fcj1Uo5B/A+tvOaaHgeeSSBqOOM6/TivInWs8uaf4myUPVDThH+I
	 Km+HHGqKxfUJrNM4eRJ/JuoZvfwKOThK9BrYBmOTRGcwteTCw9GkUSTl2VRNCAohx4EnA
	 XxLhoijq5VWzE/D7GfgEK94u/z7pMAMaUF9mLc4YRLzSDtyJqp+EcZQwb/9eyeuu4DmDW
	 Cpy562a2VHnoVNxeG3uTD5RqV7SDYV4U6MnJbVyhJkfggaMGKkh4pahRCFMr27kNB4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184230;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bRNA7NA3UxWTptr2aQS3fBkqJxHz4OwqGlKESUzAw58=;
	b=AsyTPRRLdZnKgTu5rEZrL+vqJOAb0r61efoOIlufhfhDkSRqrXm5vCzEJaJxlQQwWgN7
	 sw6Ex+avdKF710r8vbxjkX22YIxWW47t45bqyRGfghbm5fvyMI8pLQxIvQnUny5Fpj7ZH
	 tgVqG6viCSDeSF358x53Fc2rTWGe9Tq5HPsfNlNspGEr/rPh9mLAUSni3I5Kk3sLfK0c7
	 V2aGPS3cajQvuhighOmMhCNuTjLLaKGxurNshEWEqHzJbDMFNQqFojLBeU51iaC+UpBgw
	 nlJh9PzH77Jy04/8gexylIOqTUWqMKlKiDr4EjeylX5IATAtMjdimm56yuREUgtePyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C6A0B1F00936;
	Sun, 13 Dec 2026 17:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184230;
	bh=bRNA7NA3UxWTptr2aQS3fBkqJxHz4OwqGlKESUzAw58=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LhkQWdUXXLrObiyKYPx0v3iGxqXXsZBKYK2QFBH9hMPxwPRT2icB+q4EETWnok1B1
	 H9OqZ9fbiFbQa7YMpdodeh+1qT/WMTgcHLUfzTGoZU9KQaqVPIq9wFacCmWf9bf6nx
	 e/COnUMdwp9S+VCqLp26d9TJN/Zd3zOSV6TlhqkXxO4+v/YmDcZF+kj39+YFadc4U0
	 1p4dnKtr31wwJ0U0ufUpzPuui/xkJL5nuSgqmq3A12DUeUMUTTMGRcnA71v89ywH04
	 AlWk0iYreHs/ZbhvXbWAps8aFoDrOh23oUxm7ac+drNYsIr16Qt6QrHTjXb9GQZVAu
	 Nqv4kzBBp64og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 555B353613;
	Sun, 13 Dec 2026 17:50:29 +0000 (UTC)
From: Sourajyoti Basak via B4 Relay <devnull+wiz28.protonmail.com@kernel.org>
Subject: [PATCH 0/2] platform/x86: ideapad-laptop: Add battery temperature
 and manufacture date
Date: Sun, 13 Dec 2026 23:20:23 +0530
Message-Id: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA04kSr0KuIiJr91BDUkaVHEu
 5u2y2/x3kkRQRDpWZwU8JEo25rBZUF2MusLSlw26Uo3rLnOhPHGqcGkhHCohMUrtO1oH8xcWUc
 59QGj7L9t1/8d38MMm74vuq4b9spqPngAAAA=
X-Change-ID: 20261213-ideapad-battery-temp-e77fc51110cd
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sourajyoti Basak <wiz28@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1025;
 i=wiz28@protonmail.com; h=from:subject:message-id;
 bh=4u25OlVwT6qvZsIGC8VviRTfJv2EeYmUsw7SF1qVaw4=;
 b=owEBbQKS/ZANAwAKAVFIHiywO/RaAcsmYgBrHtrk23JTTGXLOZ/S3XXiEW62P/m/96ib+2iBI
 mQa2DHboG+JAjMEAAEKAB0WIQQgHAwNVCJBw6uKChlRSB4ssDv0WgUCax7a5AAKCRBRSB4ssDv0
 Wo7cD/9mvc1M+xaH5aLuwbZt5GT2TMKWxJu+T07BDbWzfS6WZVgf50/TcbnMyitoIn4xsctLrmC
 JZyNw2kmfVbha9FAVRk0waVFhYYHuXJZuozvXktJOdkGEN2V4mriUQyCbAMkhK3p6F8FYKo2y6r
 oesVK1SRsETPIf85HZWXCQC8a0CYcrGQrfDgSKUUVCavsJNnnBXGo3fFJFfee46SW6zjGM4jsGF
 IdIOBWHLsvlptDBxW+AEDrALfjYOxS7BUX/mlmiQ8GzF9u2lcXbT7YFx7LVwHLZMv/mjkYxTl2B
 W0Tf15qwJjd3DPxHRMc16h4ZRnb506f40vxB5P0fEPFeVAbAcbt8W8MT//n/L2XZtTiFozbqzA/
 1Dtt+rDWb4e6kKsmEFEZnvO7h9Qfh+fw1piaSEpcdTaDl2L9P29I982DLREA5SXpDTFtlgARUiX
 uJKWDO+0EYw1aho69SRQiNg8FNRhyLF8us+amCPSdWTmdInRcsa4RUfXOSaIAfaHJAK8G/M00k0
 QQNAcWkm+lS9/p/q2jPdCCB8CxqcxGU/h8JspRq6G+vaU3VWsflJcsYXbKBvdY4JMNm156YTByf
 lYnFBgxW6Sf4no7zS36jV/0b6Pr7ieDMpbEnpKnWQ/znUNeXVifX6mSFo5q0FjTARTflKwuwXTN
 tqKF15a122clC0A==
X-Developer-Key: i=wiz28@protonmail.com; a=openpgp;
 fpr=201C0C0D542241C3AB8A0A1951481E2CB03BF45A
X-Endpoint-Received: by B4 Relay for wiz28@protonmail.com/default with
 auth_id=1862
X-Original-From: Sourajyoti Basak <wiz28@protonmail.com>
Reply-To: wiz28@protonmail.com

The GSBI ACPI method on some IdeaPads reports battery details which the
ACPI battery driver does not show. This series exposes the temperature
and the manufacture date through a power supply extension.

I added a second extension instead of adding variants of the existing
charge_types ones because the two depend on different ACPI methods. I am
happy to change this if you prefer a single extension.

Tested on a Lenovo IdeaPad 3 15ALC6 (82KU) with the pdx86 for-next
branch.

Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
---
Sourajyoti Basak (2):
      platform/x86: ideapad-laptop: Add battery temperature reporting
      platform/x86: ideapad-laptop: Add battery manufacture date

 drivers/platform/x86/lenovo/ideapad-laptop.c | 179 +++++++++++++++++++++++++--
 1 file changed, 168 insertions(+), 11 deletions(-)
---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-ideapad-battery-temp-e77fc51110cd

Best regards,
--  
Sourajyoti Basak <wiz28@protonmail.com>


