Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DDBAC25B74
	for <grub-devel@archiver.kernel.org>; Sat, 18 May 2024 04:53:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8C3l-0008K1-D4; Sat, 18 May 2024 00:52:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s8C3j-0008Jo-Sh
 for grub-devel@gnu.org; Sat, 18 May 2024 00:52:39 -0400
Received: from mail-il1-x12f.google.com ([2607:f8b0:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s8C3i-0002r1-CF
 for grub-devel@gnu.org; Sat, 18 May 2024 00:52:39 -0400
Received: by mail-il1-x12f.google.com with SMTP id
 e9e14a558f8ab-36c791e9faaso10882545ab.1
 for <grub-devel@gnu.org>; Fri, 17 May 2024 21:52:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1716007957; x=1716612757; darn=gnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RTrCr1+FZU4GrLAbk1ZfLs5b2yDibARWW2A/A6RK4LY=;
 b=H9xCVYAt4UMUYkpAEH6T9xlhG1Yuz6AUa7exVi+MbhFrtRXPG2ZZgWonw8abhi/uqT
 A6f1LYMM5WE4l0DzMec0P9GJDWxQEQ2HxZ4yAtRKhTYhFv78ap2mUv5H8ABpGVosX93T
 QNgE/jLW8MHJp7Jt23ASty3u3RyyNTk+Le6fk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716007957; x=1716612757;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RTrCr1+FZU4GrLAbk1ZfLs5b2yDibARWW2A/A6RK4LY=;
 b=szdLHtn5iAhH7dB0uKtmDfoVfzNeC8xzFiyuP8WHB+nmxH4FtsKNkORxzZIlFdvgZ1
 xBcq+F3l7TzH8IPB+gbkial6HVgSoEQlDdvZNYrz/rz+q2w0mob2rF9sE2/HwxtVV8fa
 IluL0P+EDM4hUIS3cjmUF3jRornj89YIz0mZHA5+ZuqT2O9KZVlgb+gR/NeujaL1JGvn
 OB7rP0flCp6ODRFxxlheQC5ZOJmiiOgJ+QJjRQsjnWGWJLj5TBvaM/KVE5qPNl9jNg4E
 WMYGE3vbD5g2i8sRZU9yOapt02b8oqFh55cAhW1K/lMQsxZoyAhG2+8SAS9Rnr6+l8rh
 uTWQ==
X-Gm-Message-State: AOJu0Yw5hG56Mj1SqKMYeRKjlfvma3fwT7oIqbVf9933bZylnYRBIdIb
 xLoTl+nx/t15+G/vvIQ7S+xUE0jGNmvsvjIvF+cckvM6Hh+K+KnwLCB3j6GAvolc89Qv3C9KaZy
 LoI8=
X-Google-Smtp-Source: AGHT+IHDjWXLkKJ7KS6pJvRbttYAuNDUAoSuKVrrqLa4Ko7vcEOlRP+SR95uQsffJH+vEczrdeveDg==
X-Received: by 2002:a05:6e02:1c8e:b0:36b:39b2:31f1 with SMTP id
 e9e14a558f8ab-36cc1503065mr235468775ab.31.1716007957036; 
 Fri, 17 May 2024 21:52:37 -0700 (PDT)
Received: from smtpclient.apple ([2001:4479:e003:4301:9c9:5c3b:9a26:cfc8])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-65a536ea558sm3799735a12.64.2024.05.17.21.52.35
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Fri, 17 May 2024 21:52:36 -0700 (PDT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3774.200.91.1.1\))
Subject: Re: [PATCH 0/2] Two small fixes to gzip
From: Daniel Axtens <dja@axtens.net>
In-Reply-To: <20240517102948.jrij4mbeffrh2xca@tomti.i.net-space.pl>
Date: Sat, 18 May 2024 14:52:20 +1000
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-Id: <37D51CBB-AB8D-46F4-A25E-E010B5C98A1D@axtens.net>
References: <20240512143209.44357-1-dja@axtens.net>
 <20240517102948.jrij4mbeffrh2xca@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3774.200.91.1.1)
Received-SPF: pass client-ip=2607:f8b0:4864:20::12f;
 envelope-from=dja@axtens.net; helo=mail-il1-x12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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

SGkgRGFuaWVsLAoKPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4gZm9yIGJvdGggcGF0Y2hlcy4uLgoKVGhhbmsgeW91IQoKPiBJIGFzc3VtZSBJIGNh
biBhZGQgeW91ciBTT0Igb24geW91ciBiZWhhbGYuLi4KCk9oISBZZXMhIFNvcnJ5LCAyIHllYXJz
IG9mIGNsb3NlZCBzb3VyY2UgZGV2ZWxvcG1lbnQgaGF2ZSBhcHBhcmVudGx5IGNhdXNlZCBtZSB0
byBsb3NlIG15ICdnaXQgY29tbWl0IC1zJyBoYWJpdHMhCgpUaGUgc2lnbi1vZmYgZm9yIGJvdGgg
cGF0Y2hlcyBpczoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+
CgpLaW5kIHJlZ2FyZHMsCkRhbmllbApfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
