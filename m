Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E18E0C7115C
	for <grub-devel@archiver.kernel.org>; Sat, 21 Jun 2025 15:51:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uT0Ua-0005zT-HA; Sat, 21 Jun 2025 11:50:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uT0US-0005yF-C4
 for grub-devel@gnu.org; Sat, 21 Jun 2025 11:50:48 -0400
Received: from mail-il1-x12a.google.com ([2607:f8b0:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uT0UP-0002IN-LO
 for grub-devel@gnu.org; Sat, 21 Jun 2025 11:50:47 -0400
Received: by mail-il1-x12a.google.com with SMTP id
 e9e14a558f8ab-3ddcbe64d0dso30629235ab.3
 for <grub-devel@gnu.org>; Sat, 21 Jun 2025 08:50:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750521043; x=1751125843; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=14lHqpAPFyZgK9Lsm/6l8OsJxgEne2ZhSMQAv1SLmJ4=;
 b=PfqnBYgxvL46kNt9+hA1k4dR2gikxo+WKNffO4Aog+rphtBCv2i7+Ak7c9JwAsY773
 gpL5WRCa5/MbaIYEzwIi6RkGAVbF18gh+iXDtlcKJjelC5b7ynTWOXrS8o/L3ISv0z2i
 2t093x9abNyULfNU3gc+YqrJnAAPwR6vu3V1an1W5/9WvSrLrr5MZTyGEDWW3/J1djMh
 MM1OS0SYlRN/Qs6++VessoGajneewQ+MUfAzstcuMBLylSPzd1Xxs3W+YpRebwcQoAwP
 rrASijZULXH/HIMDYLmCUbbHWZXKee2IihGMYeq4xfA6qNqN3zR29k35jS9XRJK/sBkJ
 1zfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750521043; x=1751125843;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=14lHqpAPFyZgK9Lsm/6l8OsJxgEne2ZhSMQAv1SLmJ4=;
 b=De0Oq/ArP6tPNHb5w3a72bvfHj951GDuqXuaVTJBllbotFXoGuFVnaA4+fMMJQZonO
 JeuIsZta9k6KJ2wuKB+BXH5DL7Qh4ktSkQiM3TYirn0yefRLHXF27/6l4cLmQzlCzn9I
 ZJ8o3e8Cv7iwA6AZwN6dz0bqM7CzaiVl4YMf45svlgfkGOd0b2raxNS4QVsyp3q3ZNdO
 uUVzRGj87FGfg6tGdOGCnpusOBfdT1XDOccL/kupXrbE+8QBv3qImjLA18VOZmcWVPwU
 rc3PrvXWlvwSfJPz7aHttXSZrzrVzdsZhFnn4dXIypS3Y/byJxbvqMz+sF1kIuOKRL7e
 BtXA==
X-Gm-Message-State: AOJu0YxxluJV3vD/gMsWX6BgILs845QQ/GdU+QgJdsABccC5zvWC8923
 btTfKqAbQSxQMTboLY7hp39YksJJDaTBgD82bjWlt1tnn88h+prcrzVJa0yEGw==
X-Gm-Gg: ASbGncsKatUrZQSTeWtY3mKJdYqbfkXdTtyczxPL8JLoS0BQSyjk5xTr3HRqg4uiZnI
 gBxEgEJmiTzM4EdKC1cDU8gZ8E0DHsXjPouxhIigTTpYfPD8ovj+DhNBW4CccnyJkkUkTKboeoD
 tyX5KE/GqKnXJM9lbQS+MZm+VieoXKSm94RjxQN47S2mq3BBfYt+cBPoAvU28JDnI26zB3OWndH
 n5Qnd0GaOv+3K1ul5XJ0BNOfR2CM5hvV1aoN/xRYOciEOiCwwIs8yLgjE91Spk8Xl4yUyprY0cf
 OmSp1P2APrMj91S0BsMhNjPpfcM8SLkRFikIxtDKuW68WjNW8hWtHtV2iEtjG4AhiXcpTQsb3YD
 yZxgRP+2361tSKFLu0UEumKw+ROP9ksolY0ZCHVD+o4kAtTeRY0ZND4Cm0Aa4rQ==
X-Google-Smtp-Source: AGHT+IH522JVWthWIRzhpGE/Gue8M/jFXH7gqQnwljVHpVpVKtzgCH/bLwhOBR3bVlqvEOrPntZkDQ==
X-Received: by 2002:a05:6e02:398a:b0:3dd:b7da:5256 with SMTP id
 e9e14a558f8ab-3de38cb9723mr81209095ab.19.1750521043582; 
 Sat, 21 Jun 2025 08:50:43 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3de37747770sm14516405ab.59.2025.06.21.08.50.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 21 Jun 2025 08:50:42 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/1] tests: Correct netboot and file_filter test failure
Date: Sat, 21 Jun 2025 10:50:38 -0500
Message-Id: <20250621155038.146060-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250621155038.146060-1-adhamilt@gmail.com>
References: <20250621155038.146060-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12a;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12a.google.com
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

Q29ycmVjdCBhIHRlc3QgZmFpbHVyZSBpbiBuZXRib290X3Rlc3QgYW5kIGZpbGVfZmlsdGVyX3Rl
c3QKY2F1c2VkIGJ5IGFuIGlzc3VlIGNsZWFuaW5nIHVwIHRoZSB0bXAgZGlyZWN0b3J5IGNyZWF0
ZWQKZm9yIG5ldGJvb3QuIE5ldGJvb3QgY3JlYXRlcyBhIHN1YmRpcmVjdG9yeSBpbiB0aGUgdG1w
CmZvbGRlciB0aGF0IGNhdXNlcyB0aGUgcm1kaXIgdG8gZmFpbCAtIHNvIGNsZWFudXAgdGhlCnN1
YmRpcmVjdG9yeSBmaXJzdC4KCkZpeGVzOiAxZDU5ZjM5YjVmMWIgKCJ0ZXN0cy91dGlsL2dydWIt
c2hlbGw6IFJlbW92ZSB0aGUKd29yayBkaXJlY3Rvcnkgb24gc3VjY2Vzc2Z1bCBydW4gYW5kIGRl
YnVnIGlzIG5vdCBvbiIpCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0
QGdtYWlsLmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gfCAzICsrKwogMSBmaWxl
IGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1z
aGVsbC5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgppbmRleCA4YmFhMzY2N2EuLjJhODc0
YTg1ZCAxMDA2NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCisrKyBiL3Rlc3RzL3V0
aWwvZ3J1Yi1zaGVsbC5pbgpAQCAtNzExLDYgKzcxMSw5IEBAIGVsaWYgWyB4JGJvb3QgPSB4ZW11
IF07IHRoZW4KICAgICB0ZXN0IC1uICIkZGVidWciIHx8IHJtIC1yZiAiJHJvb3RkaXIiCiAgICAg
dGVzdCAtbiAiJGRlYnVnIiB8fCBybSAtZiAiJHJvb3R0YXIiCiBmaQoraWYgWyB4JGJvb3QgPSB4
bmV0IF07IHRoZW4KKyAgICB0ZXN0IC1uICIkZGVidWciIHx8IHJtIC1yZiAiJHdvcmtfZGlyZWN0
b3J5L25ldGRpciIKK2ZpCiB0ZXN0IC1uICIkZGVidWciIHx8IHJtIC1mICIke2lzb2ZpbGV9Igog
dGVzdCAtbiAiJGRlYnVnIiB8fCBybSAtcmYgIiR7cm9tX2RpcmVjdG9yeX0iCiB0ZXN0IC1uICIk
ZGVidWciIHx8IHJtIC1mICIke3RtcGZpbGV9IiAiJHtjZmdmaWxlfSIgIiR7Z291dGZpbGV9Igot
LSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
