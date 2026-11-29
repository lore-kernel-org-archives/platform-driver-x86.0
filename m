Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984555;
	b=2xMfM1Wt+3X16tFUVyLMfNy4ADySieI/EPa4ezP54L3xS6otUTaiAA4eMefqQoEtPmVd
	 0pqimInW8/DmYkBsvXaNo19wbyHBbpnrtar+ibV8DMQAaFaZ6pQidRb1g2CgsQ+R+ki8I
	 WFLgKr1fCUherB1vXCRNEcyFKAC879ySPkXVoNHVo8rdxbQoLGYExLbwVhhpvRZ6kTU1v
	 u3sv5Y+9ozzi5UGrw/xp5Y74sr8W2UPfAjA/MzAfXdL5a98jiFusLyoKyxjRb38khDIzK
	 JlAL8GF6ucEvPVUOflWAq8ZoG6IAeYyPp5gdfDzuCaM8CZ6ULchsE8xWzhxluSeDyQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/BQgtBkPaS5du2eKYpqS5uhjzFPuHzNbfOpSUjrF5GM=;
	b=GHnRBMuKxPm3Xm8T3ZrkguGoZ1pTsfABKCFV38/S/MmxPv3YrkLRLnhNwQsDe3RxmpnG
	 P3y/DvxFcwpbwoqLMwj2RxGpnOWKF8uW38qGdrCmZ1EMwyE9aS166/uKlF2+Lfp7vI90K
	 9l5st4prWFNEjIBEuyEoMihSvJsUUfTumkHix9z1uAVTFAmd24PTvFQm0aOrRrqndJyyW
	 +/l30LehLserTHnRR1IPphh6PhThwLQASiK4+2ZM4CSPAXdFXzzhl0vNGTeyJLiaV0Bdf
	 K+etdyVN1raFQ5T3wVzq2qlH4lEWiy67VFpLsZDU4hlCfGxYeVB+ecWJ9U2Gp/denuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FvTA+/05";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F07606A325
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 20:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F07606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvTA+/05
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2af4c8d00so640372c88.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 12:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984554; x=1796589354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BQgtBkPaS5du2eKYpqS5uhjzFPuHzNbfOpSUjrF5GM=;
        b=FvTA+/05w6BC7sL7gm+dEZ/yDxSQsrEsRt+msqtvcEvHM7GH0bOIkRnGjv+Dh/SkCl
         3Hpe4ctD8Olpy3qMDIoD53n/z20QkDEpZ+QPRlqq+/qiOysGhkwE3/LSe6j6VU2sDqqE
         bN7qp6HldjaEpk2iiIWEebiGi+0M/FznF1OiCNZNXkWkvimRe+FengKAaqVnbYE6JiUm
         FQLWF7TiUfMMv34aXtswYz+wpb0SDBBMLvW56GSdkJNVlPSm4yH0GYQ4qFSUs8Qz7uiw
         xXEKyiOromMfiBkBANIQe3MV6b4cO/aox+ZNQ+yeIbIHgBspVsx9iWvDgctqv1sDVrVE
         ZJCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984554; x=1796589354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BQgtBkPaS5du2eKYpqS5uhjzFPuHzNbfOpSUjrF5GM=;
        b=CdDjvYgdqmCSbPpjz/ItBUSyfCnsjKA0ZPXEdHsHHMsOccEMl0vi2Oin2pR4xDhTk0
         uhoEaUx0AZI1wQcX3G0Vq6EcVMRo1hXvhp7Fu4fTzOh8SFzQhdM6e9Ufz+Gw2TDnxFZr
         M7GJ37wRlhjWpZv1JxjbiqsZge7rjaYmtX9VwUE5KwWHxXR2ZS9Z2Fb7p+Ipvpmg5kZj
         xEvyZS72SyTnUNXo50bCBTcx0NeZn8RQCNJVT3X7/n/p0qCIk1nXI9QvaZHd8L+rQUFd
         tx/Jdv24uqS86NPZcJvP0wGVU+nz2WhFlMe6fYY53SFMD8GvwBZQk7GiiYkGkzB9rOBN
         NoQg==
X-Forwarded-Encrypted: i=1; AL+hErEXP8YTEufcSczemIAif01V51KFYGQfSHrurX7b0gK3s9C28g5x1zgXdgUYcDoEcXX6M8rMMylKg3kyY/0/U6+0fT79@vger.kernel.org
X-Gm-Message-State: APuU4Z+DY95kth7IGIb1KZgnE6vFs22OJC6+v3ty50nGQXktpaojeYV6
	B9rOFpGEajugvZjj6q9P6OEUhdApgeR31rL+ft42KFoLTPulJya2Jq+3
X-Gm-Gg: AZFdTZfuFVyFy43XTj7obHJVkUec7bJ+3oF/L1BTS5bdhwFppwBoBryEPQq1Mo7W5OM
	g93rQcgA/QQCz7fYGspvOuL0hZ2uuQ4/lWMEC0N7mnlI/wOIQcRxW/aaXqnuxNz1O9UoMWlvOQx
	EJmHwVea3PYQd9KS3nHJgWJe2es/wXP8YYUAZEf4oudAoaFBODnXaqhxjfOSXrtTa+ZljloBR4y
	940Ic9y8DgFk7vcpDIcEShyaOckx/XDCSAYY4TefeGeXGa3FJ+TNt8r4nZve37O3lTfEcHz1UXL
	6R1iiqpMN017mnNmdmdptMNdXD82FfPWkHS8KonaWT2RmoRjrR8DSg1USZgX+W75Wb4jX13br+D
	J7u2bysjpFVJ84Bwp1Kj3OoZmRSboSKB9B811Qv53xB5TA7kv/K1kSp5mxq0xV/OqLcWbTwh+n5
	ZT0PTY8zXpZQoDjU9j5xbrSOKTFuF5tbJhle3LAIQV4BFfX0iZQXS98tJJokPbDwlj6hl1msFvF
	88qxoKFqe/tJ2kiOiVXwULcVAAwDb08KLcSDCWFx5jm9iMmcqIMuEpWGn/Psj8XluvXtBrSRCZ5
	qVIiDmeczVREAz6S+iwZS+oSoQYxawX1HDCKekVXGBxyats9IOkAvviBZvmbAfhBygaV1Qcd3fu
	TG7RY1uZ959qQnInZqCuy4+jHzA9LBp2p7UJz4p2vj9J5h/n9QOzSzCxjgW0kgC06hlHYAr2Ez9
	xhs+3ssaueIRX0rfJOWuPQqlRIg5Bj1KO19lxbhKR1cg==
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr34069316c88.40.1795984554451;
        Sun, 29 Nov 2026 12:35:54 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm72764402c88.12.2026.11.29.12.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:35:53 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] platform/x86/intel-uncore-freq: Fix error handling
Date: Mon, 30 Nov 2026 02:05:47 +0530
Message-ID: <20261129203547.952336-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129194445.2805447-1-srinivas.pandruvada@linux.intel.com>
References: <20261129194445.2805447-1-srinivas.pandruvada@linux.intel.com>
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

On Sun, Nov 29, 2026 at 11:44:43AM -0800, Srinivas Pandruvada wrote:
> v2:
>  In patch 2/2: Use scoped guard
>
> Didn't use Tested-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> as there is code change.

Re-tested v2 the same way as v1 on a Tiger Lake laptop (MSR driver):
no hangs or dmesg issues. The TPMI change is build-tested only.

Tested-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Thanks,
Arnav
