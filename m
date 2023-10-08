Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09305E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 13:59:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUJd-0004dG-Gu; Sun, 08 Oct 2023 09:59:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUJc-0004d0-7i
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:59:28 -0400
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUJa-0001Xi-Pu
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:59:27 -0400
Received: by mail-oi1-x22e.google.com with SMTP id
 5614622812f47-3af5b26d599so2830853b6e.2
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 06:59:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773565; x=1697378365; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=iVt3RdgsyF+nzwO2j5h6ChpYu0BBBhuU+BWh/y+OgbY=;
 b=liV8TGiWR/z9W0Gmr73rG/rDbHxaq7jmigGA7h12j+XCERQvS5XD8uQfVxwxyGExjk
 y8QwB1kDB7Yf04PId8omeLPY378iDqzY3Pv3Ib5PCu8da0Bj2m8ttVwGGN6KaO4JclMc
 prEdlII1eHEFPpgob7dVtSlWUcOuBfs18+n5Op5J+ENFiBk+2P4RailJfw+Rh6NCgFvN
 sEbPKyAduaeTYqPVyKCohYAoX1Mz79l1FvabhI8ea6X5HvNqGNbkgauilO41Mq/RhZCC
 oMarnJ/M9kyx0MeFgrFZx7aeoe47bK4JSHjv7HuQ0DoHcm2Ae1ruODWBEI7cyg3nXib3
 GI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773565; x=1697378365;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=iVt3RdgsyF+nzwO2j5h6ChpYu0BBBhuU+BWh/y+OgbY=;
 b=xLEuHc8oLSmkFgS6Op9ThtrxPlq9AKW/tbIuMoUhBuMrPilPQ1EDhDXpOp7MHCjFJq
 0VGdJoVAgq9BGJHVrSBsdT+cBCJzKNft4g2Cbn5a28tykxTqZlXLQMhWAhkEI+xsIq+C
 qswPmqGfnVR36OpDOAp8JpjGf9K6rl0hHqZM2qa9M5z5NL8HSBvsigkvHnNkVuRhjc8Z
 a9Zd6nNH7hD7K+xw47s9QWhtX34UvzFj4uShqTOBUj77cRMfcJd8/K1GZ1kPcKsO4e7+
 MY2U1Vylu0UtZo8P7NI8qB89tFVztsqfY3bxxdOgR0Ce9n7gZxg/b6+zJqgKjIGF2vYO
 T/pQ==
X-Gm-Message-State: AOJu0Yx6195ozPd/g4Cgwk008PKChDn6FPHr+OGj67xS7Hh2pqU2jcCr
 CRhvNvwWt4QJW6B+sQhV+tlvmFJr4E13kXo9VkAf7k8zKDnMIQ==
X-Google-Smtp-Source: AGHT+IFQJ2hGEDgCmqTy9neeFnjHDFTBqndEquuXZLXXE0WH+8rJVIlZXMGkjhU9gWinixD2g4D6uATF0nQDaUoTi4s=
X-Received: by 2002:a05:6358:63a9:b0:141:10f4:1cbc with SMTP id
 k41-20020a05635863a900b0014110f41cbcmr13536891rwh.14.1696773564900; Sun, 08
 Oct 2023 06:59:24 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:59:12 +0200
Message-ID: <CAEaD8JO+VOSgg2PnMWEJzya39uiwFh0Wr9GeQpakD5RJiUDJTA@mail.gmail.com>
Subject: [PATCH 06/13] Don't use %m formatter
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009a73bf060734e1b6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-oi1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000009a73bf060734e1b6
Content-Type: multipart/alternative; boundary="0000000000009a73be060734e1b4"

--0000000000009a73be060734e1b4
Content-Type: text/plain; charset="UTF-8"



--0000000000009a73be060734e1b4
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000009a73be060734e1b4--

--0000000000009a73bf060734e1b6
Content-Type: text/x-diff; charset="US-ASCII"; name="0006-Don-t-use-m-formatter.patch"
Content-Disposition: attachment; filename="0006-Don-t-use-m-formatter.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f95afcbe898f9741>
X-Attachment-Id: 18b0f95afcbe898f9741

RnJvbSA1ZTkwZTI5NDIyZjgxZGUyY2QxMTNhYTNiZTc2YjRkMzkxODI0ZjcwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMjozMjo0NSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDYvMTNdIERvbid0IHVzZSAlbSBmb3JtYXR0ZXIKCkl0J3Mgbm90IGF2YWlsYWJsZSBvbiBOZXRC
U0Qgb3V0c2lkZSBvZiBzeXNsb2cKLS0tCiB1dGlsL2VkaXRlbnYuYyB8IDQgKystLQogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91
dGlsL2VkaXRlbnYuYyBiL3V0aWwvZWRpdGVudi5jCmluZGV4IGM1MzJiMDQ2Zi4uOWNhZmQ4Mzhk
IDEwMDY0NAotLS0gYS91dGlsL2VkaXRlbnYuYworKysgYi91dGlsL2VkaXRlbnYuYwpAQCAtOTEs
NyArOTEsNyBAQCBncnViX3V0aWxfY3JlYXRlX2VudmJsa19maWxlIChjb25zdCBjaGFyICpuYW1l
KQogICAgICAgZWxzZSBpZiAocmV0c2l6ZSA8IDApCiAgICAgICAgIHsKICAgICAgICAgICBmcmVl
IChsaW5rYnVmKTsKLSAgICAgICAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCByZW5hbWUg
dGhlIGZpbGUgJXMgdG8gJXM6ICVtIiksIG5hbWVuZXcsIG5hbWUpOworICAgICAgICAgIGdydWJf
dXRpbF9lcnJvciAoXygiY2Fubm90IHJlbmFtZSB0aGUgZmlsZSAlcyB0byAlczogJXMiKSwgbmFt
ZW5ldywgbmFtZSwgc3RyZXJyb3IoZXJybm8pKTsKICAgICAgICAgfQogICAgICAgZWxzZSBpZiAo
cmV0c2l6ZSA9PSBzaXplKQogICAgICAgICB7CkBAIC0xMjgsNyArMTI4LDcgQEAgZ3J1Yl91dGls
X2NyZWF0ZV9lbnZibGtfZmlsZSAoY29uc3QgY2hhciAqbmFtZSkKICAgZnJlZSAocmVuYW1lX3Rh
cmdldCk7CiAKICAgaWYgKHJjIDwgMCkKLSAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCBy
ZW5hbWUgdGhlIGZpbGUgJXMgdG8gJXM6ICVtIiksIG5hbWVuZXcsIG5hbWUpOworICAgIGdydWJf
dXRpbF9lcnJvciAoXygiY2Fubm90IHJlbmFtZSB0aGUgZmlsZSAlcyB0byAlczogJXMiKSwgbmFt
ZW5ldywgbmFtZSwgc3RyZXJyb3IoZXJybm8pKTsKICNlbmRpZgogCiAgIGZyZWUgKG5hbWVuZXcp
OwotLSAKMi40Mi4wCgo=
--0000000000009a73bf060734e1b6
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000009a73bf060734e1b6--

