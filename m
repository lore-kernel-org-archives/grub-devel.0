Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24B4ACCFA1A
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:57:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIJ1W-0006QT-QZ; Sun, 09 Nov 2025 22:56:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1P-0006KR-2O
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:51 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1K-0003Kf-4o
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:50 -0500
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-64162c04f90so2586674a12.0
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762747002;
 x=1763351802; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=hfk7IcX2Hn+PqqYDYF6fqvkry6za1zlcitWkZqeC2Rs=;
 b=qgLQ70n1x80RHBW0rHfaMaYkrPh5l5W3d5P/QiszCH4VnC/sRRAifWlib7wCQ4JU9T
 jZ2+tPfApx8A3rs50R8afn0uVKJm6FMSmUfEI4oL7glSL9fnojXOMvLMUzphznsg0dPB
 4g0hxoWFNrXOiFcvQ2znAeN2OckUj/gfvoDYzIJTCfIiAGfsMjQEG82fGr3a0LyD69YT
 rhuwTYlCMvmBEcD7FAXfpY5EjiyyHpHVWJopgZe+uAL8gv0NVertbLWin9NL1KQ8iSn8
 bWQ0XovXSvKMGYmJGcOrP7+LxsDFfkxqL30e+esj1SefZHud9yKDQUzBKkhwAye/wxdE
 0YlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762747002; x=1763351802;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hfk7IcX2Hn+PqqYDYF6fqvkry6za1zlcitWkZqeC2Rs=;
 b=S3bzfqP7hJpG2bYH62IrTgBWqR6XrEsUfbImblJEtOQw5M5u8A/3AKb17P5driBDX/
 zezKpz749ZUn3xPTjtjCWd/riWrD60ThuOI0GMOE3+TZr0xuArJ4oYEZ7+M1MXbLXt8a
 GS9+4id22SHilcrei1jMMm2RFaOQZHefBU6DK7ScTPgWXG8L5V29qcutZFJdRPMdxdtE
 KrVkjo5xu5HMDq980iAP2D7Fv0kYmMPznpZzVn8+rrQMQ+LUJDoTRVXGM6PaepZrAeFY
 dC9Ox3VJpxjkE+dlPH5KlUoB/6XkeO7fy8XqLQrjL6mhavJ22nl4XC7b8r6ZDFPGfRFF
 g1Lg==
X-Gm-Message-State: AOJu0YzkzkdGQbtJHnzSvknTo/IDoWdPpT9xP7EQ1m/odzPVUi8Hm3j4
 r/WTxLYVZlVHfmcKeEFkaolUUTJ5XNgwituYo/K+YChgwrM7qer8qtpU9kz4YPUGTPwqN1/W+Or
 Jvbg=
X-Gm-Gg: ASbGncvmpXyi3ikx4/ta+rJjB1jZYsr7VorgwYHlCKMjbBRXPFAifOcoEPKdwnFGKnM
 KXDvxh+VYQOnrM5zra03s16J3qLqMygUslro1p0h4tFaIaaS8RhhZ/5/3YDGMCWFYu+4PEfY2nR
 RcTQwXowD8SaHJzMvJFyy9xc8YvTDxkvlkRLzNgqF55Ddb67w+O6tERWALJEMwTxBDDJbFUKoDf
 HiUyhUtM5PVK23fHm90h6SQIJZVJhk4gG3L9PeTjSEGBMbHtPh88hKj4K14lYhCXEoi1zvfRBVK
 4Dom5clUivedAkdXa1AYSj+NV/MCKS2TnBoUkn2f7BbZGV1g9ZSb0ILbrDWMQ54zFrGbQkAROBC
 3IjXwhTkaAMBxwhm7U21jxOmf7cb6kKjTJPvvoRE5c4LsmZSZRDVcGVxShVom81Kkcics4NYrAz
 tE9lr4NgbrfOTqXvAFWBPivPFw27qKfUfI9BU=
X-Google-Smtp-Source: AGHT+IE/LbAubGU3JTml6QkqxQEjUPC+GCBCauQab4bPVjDmwyfx+xHLO7ciYiEpkZG1unhF6QSsGw==
X-Received: by 2002:a05:6402:42d0:b0:640:c062:8bca with SMTP id
 4fb4d7f45d1cf-6415e81806bmr4511068a12.18.1762747002617; 
 Sun, 09 Nov 2025 19:56:42 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6411f862bd0sm10496080a12.26.2025.11.09.19.56.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:56:42 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 0/4] EROFS test fixes and improvements
Date: Sun,  9 Nov 2025 21:56:28 -0600
Message-Id: <cover.1762746714.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=development@efficientek.com; helo=mail-ed1-x531.google.com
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

djIgdXBkYXRlczoKICogVGhlIGZpcnN0IHBhdGNoIHdhcyBmcm9tIHRoZSB3cm9uZyBicmFuY2gg
YW5kIG5lZWRlZCB0byBiZSBtb2RpZmllZC4KCkdsZW5uCgpHbGVubiBXYXNoYnVybiAoNCk6CiAg
dGVzdHMvZXJvZnNfdGVzdDogRml4IG1rZnMuZXJvZnMgdmVyc2lvbiB0ZXN0IHRvIG5vdCB1c2Ug
cHJvY2VzcwogICAgc3Vic3RpdHV0aW9uIGJhc2hpc20KICB0ZXN0cy9lcm9mc190ZXN0OiBSZW1v
dmUgcm9vdCBjaGVjawogIHRlc3RzL2Vyb2ZzX3Rlc3Q6IERpc2FibGUgZmlsZXRpbWUgY2hlY2sg
Zm9yIGVyb2ZzX2NvbXBhY3QKICB0ZXN0cy9lcm9mc190ZXN0OiBJbXByb3ZlIGFjY3VyYWN5IG9m
IEZTVElNRSBjaGVjawoKIHRlc3RzL2Vyb2ZzX3Rlc3QuaW4gICAgICAgICAgfCAgOCAtLS0tLS0t
LQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8IDE4ICsrKysrKysrKysrKysrLS0tLQog
MiBmaWxlcyBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkKCi0tIAoy
LjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
