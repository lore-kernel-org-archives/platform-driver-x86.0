Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796717682;
	b=XoHm5u5nPGxBA0r/TaEkBR38UY6nCVvTy0jv25hIb7LkTKUfy+Wfp/hOXGr3eQ5yPkJx
	 oAfBjS0Z8HtdtuUrfg6FKwG2Q0fG5e1QJh3MzezR7q6Eb4N+HMDA/qM2EWPUKPLQcIhkt
	 KMuyxGNs5teHdcxyQKgh8y9moFMgAxbMg5W8EYGnnCmysEg4KQpmV0CC14sPGFmB2pcDY
	 X5u3En9IiTidyimzHUKVzMDVWJdH991SRDavzO6y5TX6OPWSoqxre5LOOMj8iFSThx4Bo
	 YA/mHny7P8lCx164RSCfxqLZygfZp9pk9QV8PcVBBUlPq2yGd70QCDWczPn5jws67KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717682;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jy9KHziggeQ9hIaWWSl0ZNLxcFUxLVj1DjREjD1GC80=;
	b=iydINuRATyGavihbu/mffSJzXnUalYQh9HvRGvJJRrs11yaPjw50Vzi7of41ySMoLaRn
	 BZVJPiUHIf4FAP3uutT5ADsXLneYQ7Ncu9Zi4TRNoBCepz0anL35vNOEQMz+EpHCluudU
	 cwxtLOm8f6wcv05fjjqTnSeL++3cIPnUQG22MOY0ls5Swr0n8+dxDJ/d/Uf3GcIum5WjO
	 T4qqkvuH9g256AOeU+MkA9Q1ZssHyW4cRdm6UKXnp9HE0lnbcmJaKdf0dvWaAQh9Jkupy
	 GNEbiDaXJ/NI8J2AUCP94WqbQVM7qgDyTWYAXThDZQV1v0im0TSS+bwbHwF4eF1/BXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWnfdiCb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0790606A31D;
	Tue,  8 Dec 2026 08:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWnfdiCb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796717682;
	b=Dsxte+UbTTnTQg7ze16Fdyu4bh+0dUThTPApf669SsvY0pCbCweEZBPnF2NfRKzzg3ZG
	 xD2os48QnoxlJOKmla144ClqY1PM4fcfuK1S1HZ311aoprQwAihbI35NC+hSY2iRcYS/Q
	 PPTEgDE5wjxqqEqvTryX5qAaOjtKRIEEO24ga9pwTiLHmAkcmtTNhqrGUwoSaPcKLdhsd
	 RS/Zdxs61lrJtjkNBBKYSjuHd1fKCzUov4F7atk0WqXhH6aWuhXVn8NrKmPeLg6HDVNtH
	 wUrqDMInnRjSWPZugIs0sbDh1qxcUOM+XyvWBwVEMiU6IQ92+pMIamyqS/uROQemDHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796717682;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jy9KHziggeQ9hIaWWSl0ZNLxcFUxLVj1DjREjD1GC80=;
	b=oze06XoWIIWwzCxXBBMX9TkFGN5iHk3WcWnokfZzNXAr9EBnqkFPz3F2SIVfCA09sQ6w
	 Wp6uJMYo8d5H1O+xPIhxJbLjzV5OWRyZw1eDYkWVB/j4eHg4KpZ3/bmsmsn9FsMRyZLVp
	 10L/J6EF8tt8o90RaB/ExGWNf3qPWeK64CS4tWKdS29FeW9dvNpRxxLoZ9WiwtzsFuASU
	 X9nZ4L61Tme1duWiL7wJHmtrc9eZovynDIHK0diB6z+Hvb7azhvcsfOwv8AGja4trr8vo
	 mUSBBUGbe0SC91u05iRkFpGJruWyYIFy+jOVGQeC6iClDX4MDxIYgxJ200Q6SKknkZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAB571F0092B;
	Tue,  8 Dec 2026 08:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717682;
	bh=Jy9KHziggeQ9hIaWWSl0ZNLxcFUxLVj1DjREjD1GC80=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SWnfdiCbAQMhuUCsJqRC+6shkgmmHh/MNq176IiuUQk+PcUpY9rPMPAQOqNdK/HMH
	 i4KIkXdQ7i3GW8UGsFg731vhn04ID8y4u8H5k4HeXcko9Qzv404Ld6oBREhDD4NiYT
	 bqVaLUMrvx3RHjwCLxm3PRqvgwfzN0FpSy2DzsQvm7MxpqsmEgUK/q1+y3gCqyWwp6
	 uNvT+goLeeJkztEbQOF+F3E8oSC67kqwaqfNvjpkc/wlhTvtxjLQo+wuEtzg+NZlbY
	 DXG5JJNtX7HJAJ/731bTeLE7JaCDdHoCPaKsm+Y4PRWpE3GPH1GAFeBTOWWPA37z1+
	 1+3uzhKJvawDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68046511F1;
	Tue,  8 Dec 2026 08:14:41 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Tue, 08 Dec 2026 11:14:40 +0300
Subject: [PATCH] platform/asus: asus-wmi: Restore mic-mute LED state after
 resume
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
Message-Id: <20261208-for-next-v1-1-f1e8df2df195@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVpR2jjKmJBTRmLkhaRiLsrl
 l/yv3dBpMAUoc4uCHRw5MUnqDwDO3V+JMFDMqDESqE0wi1BeDo3oUxZoNYGXSEh5Wsgx+d31bS
 /497PZLd3D/f9ADI0ZoxsAAAA
X-Change-ID: 20261208-for-next-185327782f30
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796717680; l=1855;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=hO9ZCHOUTDWdXSfw2TJEao0feptoAw5Y/tSe+QlYDhU=;
 b=mm4hPbRiu/hrYADFQrxn20PcYDznm/mdC6i4tASYi5bn4lDfNuUc8ZJQ53eDmH4WL/FHhKrb6
 HziCWU/HOe8BPkshpLHBUnSujAPadpZx05eaq3aApNuQ0lhU9FFGblf
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

On the ASUS Vivobook 15 M1502YA the firmware turns the mic-mute LED off
across hibernation. After resume the microphone is still muted and the
LED class device still reports brightness 1, but the physical LED stays
off until the mute state is toggled again, so it no longer reflects the
actual mute state.

Set LED_CORE_SUSPENDRESUME on the mic-mute LED so the LED core turns it
off on suspend and re-applies the cached brightness through
micmute_led_set() on resume. The Lenovo WMI hotkey utilities driver
does the same for its audio-micmute LED.

Tested on an ASUS Vivobook 15 M1502YA: with the microphone muted, the
LED is lit again after resume from hibernation.

The problem was diagnosed and the change drafted with the help of an AI
coding assistant (Claude); I reviewed and tested the result.

Fixes: b644c95598ad ("platform/x86: asus-wmi: Add mic-mute LED classdev support")
Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
platform/asus: asus-wmi: Restore mic-mute LED state after resume
---
 drivers/platform/asus/asus-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 552080ff5..c57908e6c 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -2239,6 +2239,7 @@ static int asus_wmi_led_init(struct asus_wmi *asus)
 		asus->micmute_led.max_brightness = 1;
 		asus->micmute_led.brightness_set_blocking = micmute_led_set;
 		asus->micmute_led.default_trigger = "audio-micmute";
+		asus->micmute_led.flags = LED_CORE_SUSPENDRESUME;
 
 		rv = led_classdev_register(&asus->platform_device->dev,
 					   &asus->micmute_led);

---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261208-for-next-185327782f30

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


