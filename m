Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 93914CA0EFF
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:39:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqN6M-0006EA-O7; Sun, 24 Aug 2025 22:38:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6L-0006Dj-I6
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:29 -0400
Received: from mail-il1-x135.google.com ([2607:f8b0:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6J-0006Hh-V7
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:29 -0400
Received: by mail-il1-x135.google.com with SMTP id
 e9e14a558f8ab-3ec4802d359so4047775ab.1
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:38:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756089506; x=1756694306; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QkW+veI6XtP5Ibw9Kw2xVVtYBthbbDj5STFX32jKO48=;
 b=Y+SzfMDEzAmVNO5VK53UGfGZVq//PSE/UOhh2NA63JHYaqTrMLZ1/BKZk1+Y1EwAET
 cxO1FrCylyQKVwmsA+dEWUInJSHbMAWdsd1zBsgj7j0MTXAUGwwSjMK3wm8eFNXwIsQd
 mNaRKDvbr2Yf+7OuF5N2GX1Wpdb8CxN0bXT+ibCXoVJbsX6gE2JgO0gjY8QITY5dWkgE
 s95/ytPeyEpq77QE+doiZcMZ4xfD6zKcn09QMvvBTqVbZCAzW270DCcsaTfuD+REJOIe
 LUDBBQ0IZBs9tc7gHfQo0bAV/HHNl5/DG9De8QxxTLXwTTxcpD/FLdyQlviwI51O215L
 NrNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756089506; x=1756694306;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=QkW+veI6XtP5Ibw9Kw2xVVtYBthbbDj5STFX32jKO48=;
 b=IARD+aAA6BKWQZyx3z222dn+vyAvMuAeheyaRS//eYjVeyNmwoP0e8DhGd0FP08puS
 8WSaFlImFag7vZTMgiwkE1qCqCzdzaKQVrqNeqFb1vuNN7TSjD6KyNzMTSE7AXYn1BAf
 dAtDhHMmnWxLZ3h88j0KOtJAl9IMBZI2T26JhxjhYe9rYq4FrXjsKztXHSpDyyTTX/2d
 Tc7EPaip7/JoM+4GhoBN+kqoaljqj08Nx5aoToxbkyeQ1EOjvYI752WqesDoI6f3rKUT
 k2XRSJvriDC3/KtSAMndXzdGhXJZZ6QGgNdh4G2INPY4ry8Dhd5H97ECdmQ2zYuOMSAJ
 dT3A==
X-Gm-Message-State: AOJu0YxFMwrTPB8pyLcI2CMWwa5i1EZlvq6aIymNbcTNU3ANuCHaHxo3
 g3QZt2c8lcqUJhNZimt8JrgPYD43i+iZLs9jLcc/yTPeQz3hwmY80JKLRLZZUnsj
X-Gm-Gg: ASbGncubofGOYCQR0MDtbBdPuozwtk9nW+TBEvCUkdOdb1ZPPoE3pyG+iwfMM4ayGn2
 lt4LtUYjoCl6QO7RTq5fARdKtnE7So+Xq62XrlzupOVV2SCILDQ6oiQ4VXHHWgcdhU1wbu3c3XJ
 adKGxkqc/tS5yfZxF6ew6vfF2XsmUGk2J4BoZGPVIVY5CoJkObfubjdD8HQgSfBNtRwrrxJuC6Z
 CZQ9xYTz2TadGYCkQ5057tjC71CU5MFabj7Kv/6Vj0v5pZJ4YwqaVfn+tiClnlYkGrvAdIzwYiq
 pInRwPZuI6iFYEYA3rKx7DGbLSQ5U9LTSUvaFZRUQXqu9CHL9AJ9HWqxe7zWpOLLdoQR/u8OKrs
 Z258IEdo3Eg1jurluqGpDKoqbonAAWv0knXq8TShS2YTB4o50t3VRAiOGGMc8M5Tx3tIlQ+hMVV
 gHlzd25jkN/Q==
X-Google-Smtp-Source: AGHT+IF8gTaTI3S8HIJm46kwMA6I+tmLARR7XfRHVTYLxh2AVyFNnafCzgJdM6LNOLjwAlPAmrasiA==
X-Received: by 2002:a05:6e02:3e02:b0:3e5:5fd4:d82b with SMTP id
 e9e14a558f8ab-3e922319f65mr167157145ab.22.1756089505657; 
 Sun, 24 Aug 2025 19:38:25 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4bcb60a2sm42307605ab.6.2025.08.24.19.38.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:38:24 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/3] tests: Avoid Test Failure in erofs for label length
Date: Sun, 24 Aug 2025 21:38:13 -0500
Message-Id: <20250825023814.128441-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250825023814.128441-1-adhamilt@gmail.com>
References: <20250825023814.128441-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::135;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVjZW50bHksIG1rZnMuZXJvZnMgYmVnYW4gdG8gZW5mb3JjZSB0aGF0IHRoZSBmaWxlIHN5c3Rl
bQpsYWJlbCBpcyAxNSBjaGFyYWN0ZXJzIG9yIGxlc3MgKGV4bHVkaW5nIE5VTEwgdGVybWluYXRv
cikuClRoaXMgY2F1c2VzIHRoZSBjdXJyZW50IGVyb2ZzIHRlc3QgaW4gR1JVQiB0byBmYWlsLiBS
ZWR1Y2UKdGhlIHRlc3QgbGFiZWwgdXNlZCB0byBmaXQgaW4gdGhpcyBsaW1pdCBhbGxvd2luZyB0
aGUgdGVzdAp0byB3b3JrIGFzIGV4cGVjdGVkLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWls
dG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5p
biB8IDcgKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMv
dXRpbC9ncnViLWZzLXRlc3Rlci5pbgppbmRleCBjYWM1OGRhZmEuLjIzZjcyZGQzNSAxMDA2NDQK
LS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWIt
ZnMtdGVzdGVyLmluCkBAIC0zODYsOSArMzg2LDEyIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFu
Z2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgRlNMQUJF
TD0iZzsvX8Op5I+M5JCT5I+V5I6b5I6+5I+00LrQuNGCIHUiCiAJCSAgICAjRlNMQUJFTD0iZzsv
X8Op8K+mm/Cvpp3wn5iB0LrQuNGCIHUiCiAJCSAgICA7OwotCQkjIEZTIExJTUlUQVRJT046IHJl
aXNlcmZzLCBleHROLCBqZnMgYW5kIGVyb2ZzIGxhYmVsIGlzIGF0IG1vc3QgMTYgVVRGLTggY2hh
cmFjdGVycwotCQl4InJlaXNlcmZzX29sZCIgfCB4InJlaXNlcmZzIiB8IHgiZXh0IiogfCB4Imx2
bSIqIHwgeCJsdWtzIiogfCB4Im1kcmFpZCIqIHwgeCJqZnMiIHwgeCJqZnNfY2FzZWlucyIgfCB4
ImVyb2ZzXyIqKQorCQkjIEZTIExJTUlUQVRJT046IHJlaXNlcmZzLCBleHROLCBhbmQgamZzIGxh
YmVsIGlzIGF0IG1vc3QgMTYgVVRGLTggY2hhcmFjdGVycworCQl4InJlaXNlcmZzX29sZCIgfCB4
InJlaXNlcmZzIiB8IHgiZXh0IiogfCB4Imx2bSIqIHwgeCJsdWtzIiogfCB4Im1kcmFpZCIqIHwg
eCJqZnMiIHwgeCJqZnNfY2FzZWlucyIpCiAJCSAgICBGU0xBQkVMPSJnOy/DqdGCIPCvppvwn5iB
Ijs7CisJCSMgRlMgTElNSVRBVElPTjogZXJvZnMgbGFiZWwgaXMgYXQgbW9zdCAxNSBVVEYtOCBj
aGFyYWN0ZXJzCisJCXgiZXJvZnNfIiopCisJCSAgICBGU0xBQkVMPSJnOy/DqSDwr6ab8J+YgSI7
OwogCQkjIEZTIExJTUlUQVRJT046IE5vIHVuZGVyc2NvcmUsIHNwYWNlLCBzZW1pY29sb24sIHNs
YXNoIG9yIGludGVybmF0aW9uYWwgY2hhcmFjdGVycyBpbiBVRlMqIGluIGxhYmVsLiBMaW1pdGVk
IHRvIDMyIFVURi04IGNoYXJhY3RlcnMKIAkJeCJ1ZnMxIiB8IHgidWZzMV9zdW4iIHwgeCJ1ZnMy
IikKIAkJICAgIEZTTEFCRUw9ImdydWJ0ZXN0IiJpZXVycnVjbmVucmVlaXVydWV1cmV3ZiI7Owot
LSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
