Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798635949;
	b=GZGk3Jk+nuMJjJ/j8qbaooMJn/Jk8ZoGqYqKW65hmy3KWceOAe86+t/F7cI+LpekVMyG
	 n0lijHbdHu1HXcMrba9+YNmUfDGmjYhR5U+w/2MRRf+trvuCJ5IqUGuyWJk6lL1gipSsm
	 HhB7xIhf/18p+66bPvsRBsNEyi164/3oO+q+3bmBOB6p/HqvMl8rnDp6MMXfK8Xw03oxb
	 T6PO5tRImkdcI6BBK8t9CAXVv7oAHcpTk+m7CybCZ0/wJ0HzpXuhQD/Jd8GvpbvND9HE3
	 ZbOTQ8eX29YxFNOw/TeMsIJU6xG2DG+wTH1Ymn0+4yUuhEPVvjDIH8n4w5q2gp0nY5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
	b=fOrDCeMJzApvQuXsttFjZfqtpANynfqGtwCRHEBd27oY5gTvkc6R5KIHItpWL5Gb7Ma4
	 aXXfWVpAPCJe6tuUHISz8/YkjnJFFVIniNqXBmFnOLnMcA4JnAcQV15JJnXqlcmhY4S3/
	 S3/eki7fCmtq38ahjzakLWO5kNrBKCU+lasGRqCccqeL2rGuNjc5QbOx6siBJT3j5bF95
	 CTbZC+ypaOOwx5OPy3MKeWKQUIjDroiNDmNZRIyNXG5Gb9tgJG6IThxs6yvkqEM+BTNDj
	 GeT0JFdAAlMdkFG/q92oGjb28tFPBVrIoA/gbHZdpgvTs9ylIUg1LiLdjwlqvSSauQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dI1vyz/l";
	arc=fail smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EC9606A335
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 13:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EC9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dI1vyz/l
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so3837221241.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 05:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798635948; cv=none;
        d=google.com; s=arc-20260327;
        b=F7UfWdlB4/VJ/4efz2EmbPqHiZZkonfM5OmN4hJABt9kANcpwri4Viv+j1YUhV5H+E
         IBYpjgYbH0vd8yoEKEN+FCH0V2+n4XM0Atq+XRSYCPgLRnMokJUbM07mG7+M6bZHDx4j
         LvnopXYdCazBI7j8FuobJ+rJZgvxFpgXe+fWc/JR5Gw0AEPgag+vJSSHCZz02yFe51HH
         hd0AQ8ILi9aHzfCACMFfj1/6Ouesmm3EZToXLkwg2vHCNbkTxRCXgZO9dehBEjXemPsy
         EfjLpnACwrKWkwO9YBHxhNEcuAXiCGZCEhWpLvVNcxjPFX+Zbso5Tkn2GqYv2pL6dRnY
         dFcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        fh=iyMWr+lwm3/Gu6sq4nBda9v3oNpgSMmNbhE6M9+kTJM=;
        b=smJwYS+M63aOcpvju6PDehNzuMaXiJh3iWoC8+S6kAmWTv7dAenn9lgygI5Foqeydt
         2FJ0+pA+DSLh6d/AcXH+VoHWzl1liqfLivnPQRxCnnIyv1NlYdVwB59yj/D/1YisIBWL
         QhFywd8ToJ81CAjREh/lcb4BFUkzwfclmGqxL1ghF9pSKcdYlvEkd/BfifrYl4myBVim
         g9t9QGy9DYDGJB4FjO50pL9U4PHf/WbD6z9sjR1cC/NMtjsrVE9lHS7fP6GJ2y6kVRqN
         9R4eLGGBSUCT8UGfQiZL6/wkvTueLdjxtYZ/X7F3FkafKWp5vJZ2GYkcTQs33wZN1V7b
         rNlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635948; x=1799240748; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        b=dI1vyz/lPO1wwXjed6GMx4oVg7zY4ehyeGx8ilbyIPU7R4BgpOy8Pua/HPECJrrZlA
         RrljluKOSaq2C2x4uThgenyMD9TY9maPJq3h5tMXQql3El62FMwOan1/Eyq51BucA4HC
         ZWKVlWggu1iSawHM3RMGkO/Fx0x7Ab8SQZtQ2qF7PyU0tReX2E0inDNd4SE17zO8f0KX
         Bk8DNwIob/9YsS0yE/a4aksGNyW5bYlryHaW0WzSMNzRX3tyZaR0J5B5Ae/WwP1Qov02
         r7yXGKWUWm+AGQB6p9ZZ89aRMUss5EuWuV1fwM+mRbJexFsS4byKIouraa5t+NTar8Es
         /BHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635948; x=1799240748;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PxmR/nXuYPHzuvED6tVWaInHu3jfZH7CsN7aY4/Oww0=;
        b=GjnOJzZscoC1sG6KbUJkoYanhe87ZC/jo/G07kjki1BJELzZeDWEsUfU9XU4b1LI2e
         dDooWUebvOVyHN9gFwuclnIZM9Pjw7AfJSyXPe7gr/I4MTm/X7GFqOQenVtmeZxxxyFl
         5MCrxYbCybTCXL3/ni5QtwOQfBXupo20Wi3+bi2I1mHGGRijv1x9lH+MlhH1jwoGWDA6
         Hw+pCtaPZhVGeCyV6aec3LYrU+iy9mx1R0l1S99GKQoVqjLLFFA3dtPB7etP6KmNkv1w
         wZjq0Q2SiP46sdTFxit1muKr3qB1huryoKJCAIVCDxBS8nBQXnD2Za9b0UYW++9ilLSo
         phtA==
X-Forwarded-Encrypted: i=1; AL+hErFywxYy9pl8HmA3JmadIi611zs/YycWvoUsaAS6kgw5bJYrf0oHwkvhhxvdeM03a5tcP6odz8AZWitZWbDPx0XON25n@vger.kernel.org
X-Gm-Message-State: AB4q+uExSoqRHx+aKJecaac+njrB1HYrhcsyhm4gmeW5CTHgx0qILul4
	+KRLm22GnGCJLbEPntiVu/wTLBgn4cS3WFbrKCxX8E32/P3kR0jewaJmrCkqRhfw42UzUvyLc0A
	E3OcVvUHwcwPulNohYMuzQ8YCvrQVQ5Q=
X-Gm-Gg: AZFdTZf/ZUQiqJ8GxUlR8LYOUlFgADerEOwG+mhUKEvSLwhXo8NH64fvTHtbrtL/hcS
	aUssDc11UC+dTNgrSzS8AIkIxnrSuoQNFtjFeBXRfthjAtDHTC5ptEabrjRq1h9R5RXCbKzV3fB
	2pJEZpbhdx6h2Hptr5whS7JWEZp1xNMYQmkc0NPG9rd7w3c0ylnbT2y84kFPdLzX4j4A/Uxw02f
	8k8aYt0ROu840BL7jdghaKCDKl2HLjmCD43+KANUin8kNZeU+6gO0VXzVKRYNooq5d2QMmG3cUo
	lH4f84S/UjFoQJ1HO/Z9knybmv0e8YWanWRX0mVKBEmXeMXTtf3c4d1RdoyeFXuS9cOaJ1e5D4A
	A0xz4FGPFKbdcnCSv87pAfG2PisWRsdnkToiUxaQVLvC6nMVo8a68QSUxA/Mbrvjf2ebBGJHC78
	R8MeANccXXgYrhM4vnM1N+1Pg2gRAuakIp8ZHlJ8zRbBQaOPdfvp2Lw25tYaP7Khb9g1pi8g+bd
	9azg7ybzv98hFLGPsnOnNM=
X-Received: by 2002:a05:6122:e149:b0:5f1:c955:e7f3 with SMTP id
 71dfb90a1353d-5f1f4c04066mr7808735e0c.15.1798635948204; Wed, 30 Dec 2026
 05:05:48 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Wed, 30 Dec 2026 14:05:35 +0100
X-Gm-Features: Aa3M54rnDX8OHQDeKlp3YV96C73VjxueROwZ-0_yifxENN7TK6h5r3UoEguPX14
Message-ID: <CAO7O_xhP4dOAH3YQRCEXrz6wYRbgpXQe1HUuw1XHnwmC8R0g9Q@mail.gmail.com>
Subject: [RFC] software node: stale gpiochip link after parent node removal
To: Bartosz Golaszewski <brgl@kernel.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

Is it valid to call device_remove_software_node() on a GPIO controller
while a gpiochip sharing its primary fwnode is still registered?

While testing Yoga Book X91 haptics [1] in KVM, I found that if a GPIO
controller driver rebinds while x86-android-tablets is loaded, unloading
the tablet module leaves the controller's software node registered.
On the next module load, registering that node fails with -EEXIST and
one actuator is missing.

I reduced this to a one-line mock gpiochip on an ACPI platform device,
without the tablet or actuator drivers. The test module stays loaded
and keeps both descriptors alive. The parent starts with no secondary
node. With gc.parent set to the parent and gc.fwnode unset, the
sequence is:

    device_add_software_node(parent, &node);
    gpiochip_add_data(&gc, NULL);
    device_remove_software_node(parent);
    gpiochip_remove(&gc);

After the third call, the parent's software_node link is gone, but
/sys/kernel/software_nodes/yb-order-test/gpiochip0 still resolves.
After the fourth call, that symlink is dangling and
software_node_fwnode(&node) still returns non-NULL. This happened in
all three runs. Swapping the last two calls cleaned up the node in
all three controls.

My reading of 47c288728a64 is that gpiochip_choose_fwnode() returns
the parent's fwnode and software_node_notify() takes a reference for
the child. Once the parent clears the shared secondary pointer,
dev_to_swnode() can no longer find that node when the child reaches
software_node_notify_remove(). I haven't traced the refcounts directly.

In separate X91 guest tests, all eight cases with the child still
present at board unload retained the node. Removing the child first
allowed all 80 control reloads to succeed. I haven't reproduced this
on physical hardware.

If this ordering is supported, should the software node core retain
the association it needs for the matching remove notification? Or
should a gpiochip inheriting its parent's fwnode avoid acquiring a
separate notification reference in the first place?

If the caller must guarantee child-first teardown, how should a board
driver that adds the secondary node but doesn't own the gpiochip
meet that requirement?

[1] https://lore.kernel.org/r/20261229231729.1593026-5-mauriziocasciano7@gmail.com/

With Best Regards,
Maurizio Casciano
