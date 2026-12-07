Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675402;
	b=wEH8PT9oEpuub2YLgYWS+NU84EHHntxIScLRI31nFeuhFN2nBerhdSzrSM4j9jqDAMNj
	 8DOeqs5z9g6YP/YRFvFw0vnItpIfh+2aQ503voh2apK6QX9z0j26rdFLdOBWQnruSXH8N
	 NvFW5vCeA7uoqXoTPb07PnRIHcMgYlM1+7Epf7OvQ8ADZcV/mILc8AqoEVR5DG9kyEmLy
	 2LNjEmgaE7kJFncMe7GpYBvpwS/QtcUAd8M4v7N9XIgWcREO5yPSJ+MdiunVLAnqQvQ5V
	 mq8XXoCzTmWWdLqbxw3TKaUfjjsZjlMWRwY3JV/DYnfLY2R1OWa284TpVQCNxScOlHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=vn5vHpBmFweP4J3/XiwavU3/v9sopFMeUPnQz0VrLPw=;
	b=TNQEPZDpFh9yeq43CR/dhd+OJ1I/UAQa/JtBYRrwlG9IHd1PsxgPMrpjL172r9gnCO4U
	 7JYxQrkbNDw2C1jL6zRbuIHGkuRdb96Umq3NHd9OWeX2z+Wp9ggl0X1EKAucWMzvkL34t
	 H3qGLlxlnYz0Gda9viyxETJkouUWLXL2L1CQs3HEmBvbcb9uXCvXTaI0JN3M+wXiNnjLk
	 5UPpyFhmpLPuD77yu/+ksPQEnG/d7zTGjS80hQkw0Tp+n1InuImf7ybSd6BdFiP+ZN3Q7
	 JcRRVKjrTPagKfbYt5X/6vymBX0zdb5vn+sWEXKwrSFggCAZqhRBFlPsteLroYyIgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X7O6cpS2;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950B3606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 20:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X7O6cpS2
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so10051387c88.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 12:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675401; x=1797280201; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vn5vHpBmFweP4J3/XiwavU3/v9sopFMeUPnQz0VrLPw=;
        b=X7O6cpS2OcEOpE4kcd0NnoToI6P+zEMc39g/A7CnTLjOeAZmJwNKQjE51HuRJuAdDJ
         8zQP2a1Yv2H1oztwIRMMfUacA8cav6H72yOpXBeom2QINL3XaAsDheaUGqTGyHGb5cHg
         nuMLdfLTggCxICV1CveaUVi6ynR2CUA/CDy+F1xhiv3+paz9PeeuTgwec1jjPDmeiaqC
         S4HJqnlYah2xGF+bJuQ+r1JIBMBqf+hlEkXTO+665M9xnEevc/sZ9EN7qtstRt/KcPVd
         Lx1EoA/gFOKxrpI0VgBZSsdqcsk8wuOpdQLjwxG760M2OVOV57b3XYcxrDRM2K2ec44g
         7uJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675401; x=1797280201;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vn5vHpBmFweP4J3/XiwavU3/v9sopFMeUPnQz0VrLPw=;
        b=g6sAZoCz/zqhUKr4A4XI6wh/RHGgCSU7tjpH8uSjU7uNqtHq+0WSvXcualCDYzuyPa
         k4XD8brCySY/AEP7uNXIxmmu7fkz3x99/gz3zqYDZAx2v+F5HrXKr7RQi5ocNcP5DibX
         KZRycNomvoZ/MoH8kQbSDUP/yF3J4+B5BFlyNcCu7oN78Zk3T8dkVgey1SYJaK8KVObk
         6RKZmOYxhiBYuzAAOkWlfv0vS36dAW0RcYVkF2dG5ZoFgQpBsvUshDH0omAr/b5Jrq+j
         e73HNqeItprBTfQ43Je+9JOQV+OEHwiYWGMGhjnjXbrz1RDA2UbfIKYKoE9DH+zAQ6az
         EXzg==
X-Gm-Message-State: APuU4Z9cGvyKd60M8VWmG+jZLhllmMSW3uucUGfIluqroNcnuvUsNGsc
	D3cQvFzRpDAKKubwtvtQWT9ugG7qRJr/NWDLnNGlg9IVGZmDgBm1M7/RhkeB+QQIk714EBIDhU9
	rCdngDQJwqg==
X-Received: from dlep7.prod.google.com ([2002:a05:701b:4587:b0:1a3:1342:a32d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:ca04:b0:1b5:d170:5ae7
 with SMTP id a92af1059eb24-1b5d70f6ad8mr13132648c88.15.1796675400260; Mon, 07
 Dec 2026 12:30:00 -0800 (PST)
Date: Mon,  7 Dec 2026 12:29:51 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207202953.1293535-1-irogers@google.com>
Subject: [PATCH v2 0/2] platform/x86: Set missing .owner = THIS_MODULE in char
 device fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Set missing .owner = THIS_MODULE in the character device
file_operations for isst_if_common and intel_scu_ipcutil so both modules
stay pinned while their device nodes are open.

Found while auditing .owner fields for the __must_init effort queued in
driver-core-next for v7.5-rc1 [1]. An AI coding assistant helped audit
call sites and Fixes commits; build-tested as modules with LLVM=1
(x86_64 allmodconfig) and checkpatch --strict, not runtime-tested on
hardware.

Changes in v2:
- Rebased directly onto clean v7.4-rc5 to drop spurious
  prerequisite-patch-id entries (no external dependencies; thanks Andy).
- Tightened commit messages and removed redundant per-patch notes.
- Link to v1: https://lore.kernel.org/r/20261206172031.3905475-1-irogers@google.com

[1] https://lpc.events/event/20/contributions/2392/

Ian Rogers (2):
  platform/x86: ISST: Set .owner = THIS_MODULE in
    isst_if_char_driver_ops
  platform/x86: intel_scu_ipcutil: Set .owner = THIS_MODULE in
    scu_ipc_fops

 drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
 drivers/platform/x86/intel_scu_ipcutil.c                    | 1 +
 2 files changed, 2 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog

