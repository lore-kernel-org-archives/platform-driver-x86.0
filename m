Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178918;
	b=dwt/YobPRUR2Kr3eI4fgJjQvBehPr9t6TXUtLvzUiDEqUBKep1o4VYuzLdvXy0KUF8kx
	 nI1Dy7MV8tcVLE3hspMfeXMDNB1Mj0pWhCQOsmK7KH/xVQOZW+bmdvJgC5HqkQJRpqqkT
	 71jqwQK0sEz2m7nbR6Xff7XBfKPPWktQJHfH6wDH2PcUS3L39hVBYkrqQRzfomdfD/AoQ
	 HDattq18m8A0PXI2ulERneEF1AvhsJOuazDVbpsgmOSTIZVUQAmZIbfBhhRCyn+/JLHL/
	 THHqBG25wyw4thWIdb6Sgc/5bDpMlH4eWBqoi7iFwRxpD96fJOlUVWZedO/+AMyoUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178918;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3sW6Pa75G21Q/JvpOE3AAj79B8owQwcFCDOC5vI9xhE=;
	b=ZMqMwAjSvjfXpauZkr8ghr9xS1exyWPYQ2EU0U8gTIr1+pkaeiL4pOrXCgdtuecbbV4F
	 LlBDmTHfBjyOpmNe7ugvEcLF877hGerafk3m750hhXvUi0exgAuh0Lg5gjIdwVhBKjOPS
	 hKZVsQQ3c4krKP5XcT0xwXBZRrgv0iHpP9oTMZO4O9SwIlJs28ROhH2AYQlmFpgqQDmRa
	 tjy81ZuraSNUQW/QQimDa0kZhjqX8mbcGwZrWKxKOkZfKRVboELbuhsi0x2sSOY5im62z
	 Xje0QSPF8zxnvO/UNanu7C8s08n/FhOTZEvzjxiWXqDJFr4K+rgTOB0IFYRDN1DW36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VkK13hN0;
	arc=none smtp.remote-ip=91.218.175.113
Received: from mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8833606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 16:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8833606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VkK13hN0
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3sW6Pa75G21Q/JvpOE3AAj79B8owQwcFCDOC5vI9xhE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797178909; v=1; x=1797783709;
 b=VkK13hN0BuutR+YS+ffzHcAFCSDAPnlqERFcAeoGX+UO5D/VpeHBnWmvYriwyO+yknwP4kum
 IehaOcg+vip+SlGtZ2n+FrZnhpc+B4XlhLNMYOrcdk3sOG9o7XUKlZJN3huZnASLHffrsrtK47t
 V1G0cwk6S4UCs+QXrJDb2RFk=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 267eae003e5e9a41;
	Sun, 13 Dec 2026 16:21:49 +0000
X-Mizu-Trace-ID: 267eae003e5e9a41
X-Migadu-Flow: FLOW_OUT
Message-ID: <169c5766-4375-408b-8a0b-000a4ee0dbc4@linux.dev>
Date: Sun, 13 Dec 2026 17:21:49 +0100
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
Subject: Re: [PATCH] platform/asus: asus-wmi: Restore battery charge threshold
 after hibernation
To: Slava Birin <slavabirin1@yandex.ru>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-asus-wmi-restore-charge-threshold-v1-1-97a4be2a8d94@yandex.ru>
 <e9918830-b07f-43a6-8d8b-45d502211240@linux.dev>
 <DNJQP48QJP4Z.W7UCB91W0GF3@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <DNJQP48QJP4Z.W7UCB91W0GF3@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/13/26 17:19, Slava Birin wrote:
> Hi,
>
>> Do you also know if the limit is reset on poweroff?
> No -- on poweroff (S5) the charging LED stays white and the battery does
> not charge past the threshold. Normal suspend (s2idle) also retains it.
> It is only lost across hibernation (S4) (and asus-wmi is not in my
> initramfs).

Good to know, thank you!

>> Are you sure placing that into a function called 'asus_hotk_restore'
>> is the right thing to do?
> Despite the historical "hotk" name, asus_pm_ops (.restore =
> asus_hotk_restore) is the only dev_pm_ops in asus-wmi and already
> restores non-hotkey state (rfkill, kbd backlight, OOBE, tablet mode),
> while acpi_battery_hook has no PM restore callback.
>
> Also, would you like a separate cleanup patch renaming asus_hotk_* to
> asus_wmi_*?

Yes please, I was hinting at this, as there is even a tablet switch that already
has little to do with hotkeys :)

> Best regards,
> Slava
