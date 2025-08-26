Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 247D6CA0FED
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 21:55:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ur1cr-0001Uq-VH; Tue, 26 Aug 2025 17:54:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1cp-0001U8-GW
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:43 -0400
Received: from mail-io1-xd2d.google.com ([2607:f8b0:4864:20::d2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1cm-0004wX-Uh
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:43 -0400
Received: by mail-io1-xd2d.google.com with SMTP id
 ca18e2360f4ac-88432d8fdd6so278596039f.1
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 14:54:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756245278; x=1756850078; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QkW+veI6XtP5Ibw9Kw2xVVtYBthbbDj5STFX32jKO48=;
 b=arcAlotPgMNR70C9UgUQrNGz4UHpP5Yg9nd2XpzbberF1qPLfYVT5oUpbNfv+70cp6
 NcgRVkXTq1rpaSP9zSQt5CTLZ008Y84ZkjzqJbVqJ7ZTJbcfJVf70QbYrhmI49SDrpuU
 mI73tGnLY8P2hAMn7Wzl2m6szU2U0daeXaN7FdkrR4NEycTSBJIhMlEWd4v225Hk3KGn
 ppa/pux6Nmm4Hap5v4vqGyZRIgCsSilZJ7fdTjTNPcgfSB6zU0Cte5wj8XrYzeCCtsvC
 L9li1RyARA2IhlvnSDeasjtqfVcWa81jEihtAz2rjIphg7JACSFWY0OrxkEK0fEgs+pa
 jGZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756245278; x=1756850078;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=QkW+veI6XtP5Ibw9Kw2xVVtYBthbbDj5STFX32jKO48=;
 b=IYVGIaWfnZjtP2ZiDtHfbsMKuRK1PoViAuO3QYDhCqBsgGMGPlZMCX2TREpOKNJYc8
 6cDle5K9M0Jkwdn8D2ReSc5WJiHW8uBR70iLbh50pDBTjfyrsCHULajMrhtGFcqMd5vN
 ryttwtLOSj80jh4bsO737jZJnA61224eISk5kV/vS9rwKhkTRz0jBVNlBXGD1a88JZxJ
 GEkAT35dQPXN9r0s+AsbGe8U/xxR3P/4a4toEV8BlVnoJ7bqZm8Lv7edI84TwaRlOtJl
 Tfdm4P9iNTjuvv1d2yg+zXvpEzGMFFzPlAaqJbfzavA0voBKo0N/s98XilLy9iSckOHt
 j7jw==
X-Gm-Message-State: AOJu0YyVlXDQnTSPltWh+BvEwknHtwtfZNI8EKC2V8Ntz5g6W6necSEM
 Rc/TvKedxGDASfXN2LbElTeBcHGytfh9cQYvN8RX51Nyc9sXi0MCnlJQ2BjsLW/L
X-Gm-Gg: ASbGncvBTWvSW9CeB10VyT713iTXeJHHmlLyCsxrT0X5+3ggdxm7cmlVcyuaQqw5pU7
 7iFFHYlF9Bx6PfxmmOUsqqTwclYQqFn2Poh2RubD460vE20cTYqRo2hF3EuQPuIHEFSV5CvzH5k
 OS/d5JKIqdNPBIW9yPNNuCbQaZSjz7+U4p+rVQcpiklYwU/payW8K3xJ/7WY3zVvjiBQmpjEC56
 ohRIcoUz1leyJJxnX2BzzWc6xYvV6Q6HwJMyet9u0OMcq6HULGgwK26hx2hTWtE0DjqS6gvlFZF
 RywB9ZFk/kKf/EgtBs1TE1KU8/9e93cCyGit8pS59m+dxbhw5PqVPX0uSAjWmuO3Geqrg/eVKbt
 717dIcDHJyKcfixk2EeTuJ0NxtO062mMo6Yh9JvGH/5i/6VlVJjUJhG3HtvvZR+5ShlsXRAYxy9
 K7xMfN+CTSMg==
X-Google-Smtp-Source: AGHT+IFNY1aUwu03an80RWq4fT0nln/QYMMBOOXnYOxU6S6Ggco6upyLCHVL5sIzGXP96NF03vzKqA==
X-Received: by 2002:a05:6602:13d0:b0:881:94db:6c1a with SMTP id
 ca18e2360f4ac-886bd13f3e5mr2839926239f.5.1756245278164; 
 Tue, 26 Aug 2025 14:54:38 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886d8779b31sm501878239f.6.2025.08.26.14.54.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 26 Aug 2025 14:54:37 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 2/3] tests: Avoid Test Failure in erofs for label length
Date: Tue, 26 Aug 2025 16:54:27 -0500
Message-Id: <20250826215430.12865-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250826215430.12865-1-adhamilt@gmail.com>
References: <20250826215430.12865-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2d;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2d.google.com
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
