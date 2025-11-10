Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04347CCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:57:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIJ1Y-0006S0-Dn; Sun, 09 Nov 2025 22:57:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1T-0006P1-KQ
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:57 -0500
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1O-0003L6-Hl
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:52 -0500
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-640ace5f283so3057477a12.2
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762747009;
 x=1763351809; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3ZjnEfMyAq2WjK4uAqF6sqQhCADP0wD+IRUW9gywTPY=;
 b=xIaxaS9KlDA1fwHag1OQQ+Ohodu75s+UMm5lDEwXJyjtwfjRj/ke3hjZw47/GF4nVz
 hbKI7K0asqbJNd4du931r+LelDO/ItVSIda8ETtLy5olV+50lUVe9i8mBT7JiOiePwH6
 scD88K7G8mRbD1ed5pYNm0B+LAbw/Al3mXr71l7TyKZKIZkkcpj2hAt7VzJj8c3pmkfg
 rTx6rbw1JLv/pgI5bWV+EAxgPVW5/TdMXgaO9nwAOgOWcASSWBrHsLbUL1ybt7za0dcM
 eqnN0IX8wpv4EnAwjXB9kn+Ywve+dnSY+baO2uwX6i35PfSugP9qMm1WWATWfZNrZs3E
 OH0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762747009; x=1763351809;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=3ZjnEfMyAq2WjK4uAqF6sqQhCADP0wD+IRUW9gywTPY=;
 b=dV1VDZzSfJGup3bKfI+ZnM/5Tnc2mJ+kbhA0/Ome3k15G3UdvvmqhOVrdShc+hEoqD
 vM+ft473Den/SEJHF00+f9EIkct87FTckRCZ2bbr08rJdsxd1K0gsng8is8zGADTF1rh
 Q2lC4P7bLj83QTXx84ez/3jc6P9+TB8JIB1wQdQOkEleRgh6alcQs0k1RCwtiHQuvci7
 QBJ/rnNqx8/WSiwTmHxXgZ8yCF6a9ILXBOslUhwQy/ZURVMDsACtGvuGIkCpzovS1Vcj
 Dfgdh8pckWKJTnC3W7jEmQDD2/KbkOFWY43kr0n/Hwbko0G0U9swPjMyvBFdRosVpHuE
 T/Dg==
X-Gm-Message-State: AOJu0YyAIcjKrwUGnZNZ3zLIbo+KwwLAY6N76/vJcjlqY2TTE//8/kMK
 JXCKUi+tASmVupP1GCMN4ZJ9279O52DCcElURts8UQWUyujAn0BMzwrxs1BVvKeqy4QX4DJZPXB
 yC0A=
X-Gm-Gg: ASbGncuMNGH5auBUJ49fB1cgL2LDindh+bPCyTNOwsBu1U6mSSnBVXpp6BhkOf7thLg
 A4KLo2FgLS2xzXBaRD9DTSy4BkvjEAV4Kc9QI/jHDxDCCJ/jTvczhEa6agLMn8Td45JElgrd7xu
 FOXnbaXL2/EFpJokuDPfc0wZm22f3aKyDAQohd1veMVqKCSqPlafbB4WJWvhoBHm7lUqU1cCwE4
 Z00x46hn8qvIxwjYidpAOBEaaYcavZjmXPiCVFMAhJ28mCIadfyXnbD6cOpRw6MVDd6QnTtnMfz
 5F0Wc9jJ+5Hbwppb15oaF5HJgW/GK1a599j9o3rf70i54C5/DHzUUvw6D66fB0//wj5blhP+JBl
 cPeu5fQAyn/YH1e9SBOjDbNbR55Lsl9o91D8E5K6rMuMzST7/eG74C+EaeCMZSJSoRczoz94StT
 6doDuEkLgJNOG7dhoQB7KZaUlap3pxgttxUVc=
X-Google-Smtp-Source: AGHT+IGmMljvF5VEiLAYPb+XA8IhHzky9zCUPIOt/4pyd+jgKb0u/JwO9jHCXw0QeQKpvXgkwxgjGA==
X-Received: by 2002:a05:6402:2187:b0:640:f8a7:aa3f with SMTP id
 4fb4d7f45d1cf-6415e7fd2d4mr4984762a12.25.1762747008838; 
 Sun, 09 Nov 2025 19:56:48 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6411f862bd0sm10496080a12.26.2025.11.09.19.56.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:56:48 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/4] tests/erofs_test: Remove root check
Date: Sun,  9 Nov 2025 21:56:30 -0600
Message-Id: <3669b25145b5b076c504d52ba9d8a446a59cd3e3.1762746714.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762746714.git.development@efficientek.com>
References: <cover.1762746714.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=development@efficientek.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIGVyb2ZzIHRlc3RzIGRvIG5vdCBldmVyIG1vdW50IHRoZSBnZW5lcmF0ZWQgZXJvZnMgaW1h
Z2UuIFNvIHJvb3QgaXMKbm90IG5lZWRlZCwgYXMgd2l0aCB0aGUgc3F1YXNoZnMgYW5kIGlzbzk2
NjAgZmlsZXN5c3RlbXMuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1l
bnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL2Vyb2ZzX3Rlc3QuaW4gfCA4IC0tLS0tLS0t
CiAxIGZpbGUgY2hhbmdlZCwgOCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9lcm9m
c190ZXN0LmluIGIvdGVzdHMvZXJvZnNfdGVzdC5pbgppbmRleCA1MTExMTYyN2FjZWMuLjViNzY3
OGIxZTIzNCAxMDA2NDQKLS0tIGEvdGVzdHMvZXJvZnNfdGVzdC5pbgorKysgYi90ZXN0cy9lcm9m
c190ZXN0LmluCkBAIC0yLDE0ICsyLDYgQEAKIAogc2V0IC1lCiAKLWlmIFsgIngkRVVJRCIgPSAi
eCIgXSA7IHRoZW4KLSAgRVVJRD1gaWQgLXVgCi1maQotCi1pZiBbICIkRVVJRCIgIT0gMCBdIDsg
dGhlbgotICAgZXhpdCA5OQotZmkKLQogaWYgISB3aGljaCBta2ZzLmVyb2ZzID4vZGV2L251bGwg
Mj4mMTsgdGhlbgogICAgZWNobyAibWtmcy5lcm9mcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVz
dCBlcm9mcy4iCiAgICBleGl0IDk5Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
