Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20E22C54E67
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 23:27:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlGxI-0001iX-4a; Fri, 15 Mar 2024 19:27:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlGxD-0001iA-Nc
 for grub-devel@gnu.org; Fri, 15 Mar 2024 19:27:11 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlGxC-0008Gb-7t
 for grub-devel@gnu.org; Fri, 15 Mar 2024 19:27:11 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2d46dd8b0b8so32460781fa.2
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 16:27:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710545228; x=1711150028; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1IIJOnteU79GrEfdync/8qf6f+h8jc/J340MOnzXU8E=;
 b=e+IimAl8FnKKYadgKzpqG7v2KrKXOleC9HlVM7jL/icZ8DK1M1cHSwW+zIoD4gMmKk
 eJRdf+6NlDm8sl4gOb2sxr0K0uukzrHzcTFWm6WfV01FhOTBn7a/1RZNLOuu0raOMXVz
 nRnGpcW5SZpIOKc5hB2my4IE8jtLZo0IEVN7G6kZE/CBMtNPE/2D6QysecXWMp2DR145
 XWHVkkFUUH3WlnlPWmTXb+zdv1O13jbWnP9OqW7XdkOPjFoM5jp3xOKPIqskNwrOCrCo
 fyf2Z5RsiuuRf1zEo3oS/Fqxk7nK9bhFw7y5+cDbahUYi+L2t6Y6S9c7JZVrFyuRSvPl
 DebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710545228; x=1711150028;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1IIJOnteU79GrEfdync/8qf6f+h8jc/J340MOnzXU8E=;
 b=kMc2xM11DTpVUrz96TJikmy+WPGf5oj6V1BqkZtoCmKWG/3Q75JyGTFINnyl+dYPHm
 uARTJSDpRmGix1WBYV/X4dsh5m1ZkdHvmRlwweQPUZOrC0nyqlPLS5miAixcaUOXr4gF
 iAWVuVnHh+cT0VIXvF+3CkA0y0WNS9KyAtv3Xhv+QVYZaAHWuDuTocJJmdaWC3eEBBaf
 n2BXfiQgBRSDeuE+xDBjCv5Jo+qe9+S+uO1yzYinE9KYYNHMx/7OOcSnZldfog/p8GJb
 dpXzHG31cefFyO0mgLMAMXLFXu6oxnOHb7xrmvziEBa1gVejCeKnz7TWgtJfTIbWrpdq
 UPZw==
X-Forwarded-Encrypted: i=1;
 AJvYcCXl6yswogZECg8aJxGQr7GSQE5LKpOtjEbumIjnxvjvwN5z77kc/NkB+17Z+BPvWfiH5KxazDNCoHImIqxYg0OuuFw=
X-Gm-Message-State: AOJu0YzQiWCbOhRPLNiJgyK81Ed4nie/jESbRbkxWdmjX7F5EyIEvGna
 ygOaKfFieLXwdaY/JCjwy4891JMvdraF47oZ3HUA6nb3ENXsddRKHXwNilopG9x0itmJ5lbnbw6
 r27xyG+PI09lOSoT/pioaDZaxd2Q=
X-Google-Smtp-Source: AGHT+IH42BM8MXQWCxyHsB3AgyEBZAd7xa4z76j9rjmyEd7cuTg5rlXkixtwzrWPLOncthMGvaqIitApl0kELRHf3zI=
X-Received: by 2002:a05:651c:317:b0:2d4:6a6a:22bf with SMTP id
 a23-20020a05651c031700b002d46a6a22bfmr4125278ljp.23.1710545227657; Fri, 15
 Mar 2024 16:27:07 -0700 (PDT)
MIME-Version: 1.0
References: <20240211153457.31786-2-nuxi@vault24.org>
 <CAEaD8JMYiXaPMHvpArVszf8+1=-ckDBQGk2ZqUiKJ+NXsULHyQ@mail.gmail.com>
 <Zc_WHpsWnBaEZERt@feynman.vault24.org>
In-Reply-To: <Zc_WHpsWnBaEZERt@feynman.vault24.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 16 Mar 2024 02:26:55 +0300
Message-ID: <CAEaD8JOKbQyeDQdmr9EosJv3Dk-qVjkd2fAs5vrgRVAxTUQtDA@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Handle non-continuous data blocks in directory
 extents
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gU2F0LCBGZWIgMTcsIDIwMjQgYXQgMTI6MznigK9BTSBKb24gRGVWcmVlIDxudXhpQHZhdWx0
MjQub3JnPiB3cm90ZToKPgo+IE9uIFRodSwgRmViIDE1LCAyMDI0IGF0IDIwOjMzOjEzICswMzAw
LCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90ZToKPiA+IElzIHRoZSBwb2ludGVy
IGd1YXJhbnRlZWQgdG8gYmUgYWxpZ25lZD8gSWYgbm90IHlvdSBoYXZlIHRvIHVzZSB1bmFsaWdu
ZWQKPiA+IGFjY2Vzcy4KPgo+IEkgZG9uJ3Qga25vdyB3aGF0IGFsaWdubWVudCBndWFyYW50ZWVz
IGdydWJfbWFsbG9jKCkgbWFrZXMuIEFzIGxvbmcgYXMKPiB0aGV5IGFyZSBjbG9zZSB0byB3aGF0
IHRoZSByZWd1bGFyIEMgbWFsbG9jKCkgZ3VhcmFudGVlcyB0aGVuIGl0IHNob3VsZAo+IGJlIGZp
bmUuCgpncnViX21hbGxvYyBkZXNpZ24gZ3VhcmFudGVlcyB0aGUgbGFyZ2VzdCBuYXR1cmFsIGFs
aWdubWVudCBvZiBhbGwgdHlwZXMuCmdydWJfbWFsbG9jIGltcGxlbWVudGF0aW9uIGd1YXJhbnRl
ZXMgYWxpZ25tZW50IG9mIDQgKiBzaXplb2Yodm9pZCopLgoKTXkgY29uY2VybiB3YXMgdGhhdCB0
aGUgcG9pbnRlciBpcyBtb3ZlZCBhZnRlciBhbGxvYyBidXQgaXQgdHVybnMgb3duCml0IHdhcyBu
b3QgdGhlIGNhc2UuClNvIHRoZXJlIGFyZSBubyB1bmFsaWduZWQgYWNjZXNzIGNvbmNlcm5zCgpU
aGUgY29kZSBzdGlsbCB2aW9sYXRlcyBjYXN0LWFsaWduIGFuZCBzdHJpY3QgYWxpYXNpbmcgaW52
YXJpYW50cyBidXQKc28gaXMgdGhlIHJlc3Qgb2YgWEZTIGNvZGUuClNvIEknbSBoYXBweSB0byBt
ZXJnZSB0aGlzIHBhdGNoCgpSZXZpZXdlZC1CeTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2Rl
ckBnbWFpbC5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
