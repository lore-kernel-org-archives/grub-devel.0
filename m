Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6E1DCEACEF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 00:02:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL9B3-0007Cw-Qw; Mon, 17 Nov 2025 19:02:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9B1-0007Cm-6K
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:31 -0500
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9Ay-00088O-SG
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:30 -0500
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-4ee04609ffaso10784351cf.3
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 16:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763424147;
 x=1764028947; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8gKADILnlgIDcoVy9Bh0x78+2heUhANtKu5tX00s3+A=;
 b=EkooVBf7nKGmsO3tzHIsc/kdu3T0oH/Qt9PyDuFGZfBuGb1OQo/kyTpyh3Dh9MJFfq
 y2SI48sZponaBOcuFrECacDjS7GtD3m91rIgpKW3UezHTKVQ1Q2g0G0QxY0ZxM3XjnWp
 L3rwUYkxgAN7CtlheDj+1aa6IGyU7gOW/TnhWRw0rKtE0piZJfRaZTwbnzwiAMID3ZI3
 11MZyFVhkttGAVQy0NQjt1afFbFBg50yICff1cIh27817Z9/Ug3cFigKZjEqwK01Kdcr
 O7FOITLXO1tC47+5RZdi3PWkabNK0rKbNvEeTbOqsQX8HNAdhtR+lS19l/GROaFGo7Wk
 tWPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763424147; x=1764028947;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=8gKADILnlgIDcoVy9Bh0x78+2heUhANtKu5tX00s3+A=;
 b=SgT/Wg5RR7GVKHfH7V8HNgwHom7bOwnQxTDBXM0UD8E8p35Aw4iqWa7hLzhHKuqvDb
 Qwt1djPkDFUqQb5OtOEE6sGhoXD3BUZjsp/5BullVgTum6E7QbatRMpH16eZzrESVL/L
 PwDo41iGRCFm7AgwxGOHLVZ8ZNHPDnxi6sLlz0ygne/XCTxrks9ee0JxgOKqeB2LJHJC
 u663ZRZXzMvYGu+xDHQVMfA99j4dQtJH/paia0dDYF+sspxDDYcT+/EyrfkTEEXPHj75
 aHQMrnjgLV3bXDEdlKH5KQxOmFMzN5XL+zdtFl+/cpZUJPsHGXd9UxQxlxqeA7vFHRyR
 RgBQ==
X-Gm-Message-State: AOJu0YyEl8HTOT+YPZjAnzoc5zXWkgSDhIjYl+DepEker2661OLOdNOE
 kZMrGtWef/b7QPZpyscWO/Dukhw+4rr9ielCbh3BCRDrB28TKJi6/7AlBstnGcFQkTc4OcH0goe
 LqgM=
X-Gm-Gg: ASbGncso6/lf70BG4syyKpenL6G3Bb764cytZ7JQAq7YeIQZs13JBNTPMAVtBqUjL+u
 mG2JaDM7uDu3wFpLnRPRcPYHodd7mBvVsHrLE47YG1LPphp9n4a2LXj4idIyS3JQgmWdCHh157a
 Phrr7FR1tFNrHjeEbTymLN3oygNsbtfGKjLDXJMo+w8F+/Ol7QZoWnZ4A1YHsdcCz0zOsZuTXH9
 Q4OvMH572FCgu5K3UXguBplq6D9WKxbfvfm29o5iTDnIhx9rDrWYDMmPan1M+9zIbkeBzTkdOPu
 xEJPLkem/iY0FcTRVeaQuUKM0AEIGudUI31W9s/eKIfN4zCm1ICMvozxhO7BuM5yPVF1BgER6Uk
 WHudLkHPzrc0hrimo91A994eSz2wdapPKqoCOIPUXp+4VWKMvxlh7ONHZiSJasqQm8vopXQ1Hn9
 dMxEaBrGccRaVthxIrBtcUwIHf
X-Google-Smtp-Source: AGHT+IErFN0M1Ze2KtAAIiqS2J4tbAQfglHdw9QMQiVAIlrnWiEFwihD3tFp4liEmosBiMCaE9o/lA==
X-Received: by 2002:a05:622a:1a29:b0:4ee:2638:e90 with SMTP id
 d75a77b69052e-4ee2638327amr54890391cf.43.1763424146777; 
 Mon, 17 Nov 2025 16:02:26 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ee275abad5sm21446191cf.14.2025.11.17.16.02.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Nov 2025 16:02:26 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 5/5] INSTALL: Make note that linux kernel 6.12.x or earlier is
 needed
Date: Mon, 17 Nov 2025 18:01:44 -0600
Message-Id: <4862809435b3aa7350f8d07f783fe5bb9c7eeca8.1763423880.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763423880.git.development@efficientek.com>
References: <cover.1763423880.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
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

QWxzbywgcmVtb3ZlIHdvcmRpbmcgc3VnZ2VzdGluZyB0aGF0IHRlc3RzIG1heSBiZSBza2lwcGVk
IGlmIHByZXJlcXVpc2l0ZXMKYXJlIG5vdCBpbnN0YWxsZWQuIFRlc3RzIHNob3VsZCBuZXZlciBi
ZSBza2lwcGVkIGJlY2F1c2Ugb2YgYW4gZW52aXJvbm1lbnQKbWlzY29uZmlndXJhdGlvbiwgaW5z
dGVhZCB0aGV5IHNob3VsZCByZXR1cm4gYSBoYXJkIGVycm9yIChjb2RlIDk5KS4KClNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQog
SU5TVEFMTCB8IDggKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvSU5TVEFMTCBiL0lOU1RBTEwKaW5kZXggMjJiNjhj
YjZjNzY2Li40MjYyYmYzY2QzNWMgMTAwNjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFMTApA
QCAtNjYsNyArNjYsNyBAQCBNb3JlIGNyb3NzIGNvbXBpbGluZyB0b29sY2hhaW5zIGNhbiBiZSBm
b3VuZCBhdCB0aGUgZm9sbG93aW5nIHRydXN0ZWQgc2l0ZXM6CiAqIGh0dHBzOi8vbWlycm9ycy5r
ZXJuZWwub3JnL3B1Yi90b29scy9jcm9zc3Rvb2wvCiAqIGh0dHBzOi8vdG9vbGNoYWlucy5ib290
bGluLmNvbS8KIAotUHJlcmVxdWlzaXRlcyBmb3IgbWFrZS1jaGVjazoKK1ByZXJlcXVpc2l0ZXMg
Zm9yIHJ1bm5pbmcgbWFrZS1jaGVjayBzdWNjZXNzZnVsbHk6CiAKICogcWVtdSwgc3BlY2lmaWNh
bGx5IHRoZSBiaW5hcnkgInFlbXUtc3lzdGVtLUFSQ0giIHdoZXJlIEFSQ0ggaXMgdGhlCiAgIGFy
Y2hpdGVjdHVyZSBHUlVCIGhhcyBiZWVuIGJ1aWx0IGZvcjsgdGhlICJxZW11LXN5c3RlbSIgcGFj
a2FnZSBvbiBEZWJpYW4KQEAgLTg2LDYgKzg2LDggQEAgUHJlcmVxdWlzaXRlcyBmb3IgbWFrZS1j
aGVjazoKICAgICByZWlzZXJmcywgdWRmLCB4ZnMKICAgLSBPbiBuZXdlciBrZXJuZWxzLCB0aGUg
ZXhmYXQga2VybmVsIG1vZHVsZXMgbWF5IGJlIHVzZWQgaW5zdGVhZCBvZiB0aGUKICAgICBleGZh
dCBGVVNFIGZpbGVzeXN0ZW0KKyAgLSBLZXJuZWwgdmVyc2lvbiA2LjEyLnggd2FzIHRoZSBsYXN0
IHNlcmllcyB0byBpbmNsdWRlIHJlaXNlcmZzIHN1cHBvcnQsCisgICAgc28gbGF0ZXIga2VybmVs
cyB3aWxsIGZhaWwgdGhlIHJlaXNlciBmaWxlc3lzdGVtIHRlc3QuCiAqIFRoZSBmb2xsb3dpbmcg
YXJlIERlYmlhbiBuYW1lZCBwYWNrYWdlcyByZXF1aXJlZCBtb3N0bHkgZm9yIHRoZSBmdWxsCiAg
IHN1aXRlIG9mIGZpbGVzeXN0ZW0gdGVzdGluZyAoYnV0IHNvbWUgYXJlIG5lZWRlZCBieSBvdGhl
ciB0ZXN0cyBhcyB3ZWxsKToKICAgLSBidHJmcy1wcm9ncywgZG9zZnN0b29scywgZTJmc3Byb2dz
LCBlcm9mcy11dGlscywgZXhmYXRwcm9ncywgZXhmYXQtZnVzZSwKQEAgLTk2LDggKzk4LDggQEAg
UHJlcmVxdWlzaXRlcyBmb3IgbWFrZS1jaGVjazoKICAgLSBhdHRyLCBjcGlvLCBnKyssIGdhd2ss
IHBhcnRlZCwgcmVjb2RlLCB0YXIsIHV0aWwtbGludXgKIAogTm90ZSB0aGF0IGBtYWtlIGNoZWNr
JyB3aWxsIHJ1biBhbmQgbWFueSB0ZXN0cyBtYXkgY29tcGxldGUgc3VjY2Vzc2Z1bGx5Ci13aXRo
IG9ubHkgYSBzdWJzZXQgb2YgdGhlc2UgcHJlcmVxdWlzaXRlcy4gSG93ZXZlciwgc29tZSB0ZXN0
cyBtYXkgYmUKLXNraXBwZWQgb3IgZmFpbCBkdWUgdG8gbWlzc2luZyBwcmVyZXF1aXNpdGVzLgor
d2l0aCBvbmx5IGEgc3Vic2V0IG9mIHRoZXNlIHByZXJlcXVpc2l0ZXMuIEhvd2V2ZXIsIHNvbWUg
dGVzdHMgbWF5IGZhaWwKK2R1ZSB0byBtaXNzaW5nIHByZXJlcXVpc2l0ZXMuCiAKIFRvIGJ1aWxk
IHRoZSBkb2N1bWVudGF0aW9uIHlvdSdsbCBuZWVkOgogKiB0ZXhpbmZvLCBmb3IgdGhlIGluZm8g
YW5kIGh0bWwgZG9jdW1lbnRhdGlvbgotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
