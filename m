Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6496C001B0
	for <grub-devel@archiver.kernel.org>; Wed, 16 Aug 2023 17:54:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWKig-0006wx-7P; Wed, 16 Aug 2023 13:54:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWKie-0006wp-6Z
 for grub-devel@gnu.org; Wed, 16 Aug 2023 13:54:08 -0400
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWKib-0007PX-9S
 for grub-devel@gnu.org; Wed, 16 Aug 2023 13:54:07 -0400
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-1bdc243d62bso32024135ad.3
 for <grub-devel@gnu.org>; Wed, 16 Aug 2023 10:54:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692208443;
 x=1692813243; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=EGYsRh2/W6FLc2WTyM8NcyscZoEDFh59/sTSdAVVseQ=;
 b=IJimrLLDOcEOBSHSZXUOOSWPNfwnWdGlzsGxv5jzyKcITgZ4lhw48XKQWx+HKw8uog
 8jSM5i9lUr2IvinIQNZ1wRt3ZgveTDwRFICVBsRDreh/SZWqQFX40iDBCpuWV8eWuu9e
 +WQPV04Lm8jHS06vkz3JzmuEjpKZR7lf2qFkf+dYoeTgLflYW+7dsx5RLLXkF61LfKdv
 GOksO9piHTGRIT1+Y1+wz3bRgHEjQMuLmnbtD4mcvoQ7pjLdpejfhsbIoGq1vlr4HEnC
 zJTqRvgUWlwg4vyUX0vGQt6uLqeNvDY6P+piLnoFyb8tIa3PGlYhm3FnqO0cKQdwiLD/
 ELHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692208443; x=1692813243;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=EGYsRh2/W6FLc2WTyM8NcyscZoEDFh59/sTSdAVVseQ=;
 b=P2tPaVHDbxPrOK/15nfG/ItZoEMp0BVDci16Jxp5l1gsWN8HsF6Ft8lSAU7o6zUG4k
 1hQ83m+l7NTxOgSYUWqwwxpZmtSvgW/DbTNvYDQTOTfCcrkkTtM8Q6z9Ce5QeGWe8xkW
 tTxm3aFQfcTk7LOCulYWKNI84A6VnJbouQv7bYdMoionuiiEpF0zAI0RAi+RFbe2A/58
 KC0X8zsToAxZCqbpspOk/U0tHF0tqcQIO6syrGyNGHugSrrlVRO6cyMopt2E6zRHWPzk
 BrCd9Cd59Z7cP5Or70GDunsKHnXgQaxXYRNyuMWVu4cPgJtBwwOry5tEj2NeA3iOWUih
 qoRw==
X-Gm-Message-State: AOJu0YwqfNqjT9eB0pWu4r8Q3JEBRPkWL0RgBZbhC8004vSs6cDUIb7q
 9LmRfZ1ygaJfVD8yFdR3cP+uBQ==
X-Google-Smtp-Source: AGHT+IE+aVodOlJNzClIwyrjZBox4cuozmBFEXN53/XkHlrA84n4pMhaqboCPXIzbKDRTxoX9SFR5w==
X-Received: by 2002:a17:902:d352:b0:1bd:e5e7:4832 with SMTP id
 l18-20020a170902d35200b001bde5e74832mr2480649plk.1.1692208442743; 
 Wed, 16 Aug 2023 10:54:02 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 w20-20020a170902d71400b001b016313b1dsm10073397ply.86.2023.08.16.10.53.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Aug 2023 10:54:02 -0700 (PDT)
Date: Wed, 16 Aug 2023 12:53:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
 <grub-devel@gnu.org>, xxc3ncoredxx@gmail.com
Subject: Re: [PATCH v3] docs: Add debugging chapter to development
 documentation
Message-ID: <20230816125348.7dd39630@crass-HP-ZBook-15-G2>
In-Reply-To: <20230816104140.293419ad.olaf@aepfle.de>
References: <20230606054839.212197-1-development@efficientek.com>
 <ZIquBbQsf53q6NYb@dj3ntoo>
 <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
 <20230815101407.6123b042.olaf@aepfle.de>
 <20230815123129.57bc8207@crass-HP-ZBook-15-G2>
 <20230815223708.779e712d.olaf@aepfle.de>
 <20230816002928.2035689d@crass-HP-ZBook-15-G2>
 <20230816104140.293419ad.olaf@aepfle.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62d.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gV2VkLCAxNiBBdWcgMjAyMyAxMDo0MTo0MCArMDIwMApPbGFmIEhlcmluZyA8b2xhZkBhZXBm
bGUuZGU+IHdyb3RlOgoKPiBXZWQsIDE2IEF1ZyAyMDIzIDAwOjI5OjI4IC0wNTAwIEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ogo+IAo+ID4gQW55d2F5LCBzaW5j
ZSB5b3UncmUgdGhlIGZpcnN0IGFuZCAqc28gZmFyKiBvbmx5IHBlcnNvbiBzZWVpbmcgdGhpcywK
PiA+IGNvdWxkIHlvdSBzdWJtaXQgYSBwYXRjaCB0aGF0IGZpeGVzIHRoaXMgZm9yIHlvdT8gSXQg
d291bGQgYmUgZ3JlYXQgdG8KPiA+IHN1cHBvcnQgb2xkZXIgbWFrZWluZm9zIChpZiB0aGF0IGlz
IGluZGVlZCB0aGUgaXNzdWUpIGluIHRoZSB1cGNvbWluZwo+ID4gcmVsZWFzZS4KPiAKPiBUaGUg
Y2hhbmdlIGJlbG93IGZpeGVzIHRoZSBmb2xsb3dpbmcgZXJyb3JzOgo+IAo+IGdydWIudGV4aTo5
NjA6IHdhcm5pbmc6IGAuJyBvciBgLCcgbXVzdCBmb2xsb3cgQHhyZWYsIG5vdCBgKScuCj4gZ3J1
Yi50ZXhpOjk2MDogd2FybmluZzogZm9yIGNyb3NzLXJlZmVyZW5jZXMgaW4gcGFyZW50aGVzZXMs
IHVzZSBAcHhyZWYuCj4gZ3J1Yi1kZXYudGV4aTo4MTU6IGBVc2luZyB0aGUgZ2RiaW5mbyBjb21t
YW5kJyBoYXMgbm8gVXAgZmllbGQgKHBlcmhhcHMgaW5jb3JyZWN0IHNlY3Rpb25pbmc/KS4KPiBn
cnViLWRldi50ZXhpOjc5MTogYE9WTUYgZGVidWcgbG9nJyBoYXMgbm8gVXAgZmllbGQgKHBlcmhh
cHMgaW5jb3JyZWN0IHNlY3Rpb25pbmc/KS4KPiBncnViLWRldi50ZXhpOjgxNTogd2FybmluZzog
dW5yZWZlcmVuY2VkIG5vZGUgYFVzaW5nIHRoZSBnZGJpbmZvIGNvbW1hbmQnLgo+IAo+IFdpdGgg
c29tZSByZXdvcmRpbmcgdGhlIGZpcnN0IGVycm9yIGNvdWxkIGJlIGZpeGVkIHByb3Blcmx5LgoK
VGhhbmtzIGZvciB3b3JraW5nIG9uIHRoaXMuIE15IGNvbW1lbnRzIGJlbG93LgoKPiAKPiAKPiBP
bGFmCj4gCj4gLS0tIGEvZG9jcy9ncnViLWRldi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLWRldi50
ZXhpCj4gQEAgLTYzMiw2ICs2MzIsOCBAQCB2YXJpb3VzIHRhcmdldHMgdXNpbmcgQGNvbW1hbmR7
Z2RifSBhbmQgdGhlIEBzYW1we2dkYl9ncnVifSBHREIgc2NyaXB0Lgo+ICBAbWVudQo+ICAqIGkz
ODYtcGM6Ogo+ICAqIHg4Nl82NC1lZmk6Ogo+ICsqIE9WTUYgZGVidWcgbG9nOjoKPiArKiBVc2lu
ZyB0aGUgZ2RiaW5mbyBjb21tYW5kOjoKCkkgc3BlY2lmaWNhbGx5IHdhbnRlZCB0aGVzZSB0d28g
c2VjdGlvbnMgdG8gYmUgc3Vic2VjdGlvbnMgb2YKeDg2XzY0LWVmaSBhbmQgbm90IGF0IHRoZSBz
YW1lIGxldmVsIGFzIGkzODYtcGMsIGhlbmNlIHdoeSBJIGhhdmUgdGhlbQphcyBzdWJzZWN0aW9u
cy4gSSBzdXNwZWN0IHRoYXQgdGhlIGlzc3VlIGNvdWxkIGJlIGZpeGVkIGJ5IGFkZGluZyBhCkBt
ZW51IGluIHRoZSB4ODZfNjQtZWZpIHNlY3Rpb24gd2l0aCB0aGVzZSB0d28gbGluZXMuIEkgZGlk
bid0IHJlYWxseQp3YW50IGEgbWVudSB0aGVyZSwgYnV0IEknbSBmaW5lIHdpdGggaXQgaWYgaXQg
Zml4ZXMgaXQgZm9yIHlvdS4KCj4gIEBlbmQgbWVudQo+ICAKPiAgQG5vZGUgaTM4Ni1wYwo+IEBA
IC03ODksNyArNzkxLDcgQEAgYnJpZWZseSBhcyBwb3NzaWJsZSB3aGVuIG5lZWRlZCwgdGh1cyBh
bGxvd2luZyB0aGUgdXNlciB0byBoYXZlIGEgbWF4aW1hbAo+ICBudW1iZXIgYXQgdGhlaXIgZGlz
cG9zYWwuCj4gIAo+ICBAbm9kZSBPVk1GIGRlYnVnIGxvZwo+IC1Ac3Vic2VjdGlvbiBPVk1GIGRl
YnVnIGxvZwo+ICtAc2VjdGlvbiBPVk1GIGRlYnVnIGxvZwo+ICAKPiAgSW4gb3JkZXIgdG8gZ2V0
IHRoZSBHUlVCMiBsb2FkIGFkZHJlc3MgZnJvbSBPVk1GLCBmaXJzdCwgYSBkZWJ1ZyBidWlsZAo+
ICBvZiBPVk1GIG11c3QgYmUgb2J0YWluZWQgKEB1cmVme2h0dHBzOi8vZ2l0aHViLmNvbS9yZXRy
YWdlL2VkazItbmlnaHRseS9yYXcvbWFzdGVyL2Jpbi9ERUJVR1g2NF9PVk1GLmZkLAo+IEBAIC04
MTMsNyArODE1LDcgQEAgbWVhbnMgdGhhdCB0aGUgR1JVQjIgRUZJIGFwcGxpY2F0aW9uIHdhcyBs
b2FkZWQgYXQgQHNhbXB7MHgwMDAwNkFFRTAwMH0gYW5kCj4gIGl0cyAudGV4dCBzZWN0aW9uIGlz
IGF0IEBzYW1wezB4MDAwMDZBRUU3NTZ9Lgo+ICAKPiAgQG5vZGUgVXNpbmcgdGhlIGdkYmluZm8g
Y29tbWFuZAo+IC1Ac3Vic2VjdGlvbiBVc2luZyB0aGUgZ2RiaW5mbyBjb21tYW5kCj4gK0BzZWN0
aW9uIFVzaW5nIHRoZSBnZGJpbmZvIGNvbW1hbmQKPiAgCj4gIE9uIEVGSSBwbGF0Zm9ybXMgdGhl
IGNvbW1hbmQgQGNvbW1hbmR7Z2RiaW5mb30gd2lsbCBvdXRwdXQgYSBzdHJpbmcgdGhhdAo+ICBp
cyB0byBiZSBydW4gaW4gYSBHREIgc2Vzc2lvbiBydW5uaW5nIHdpdGggdGhlIEBmaWxle2dkYl9n
cnVifSBHREIgc2NyaXB0Lgo+IC0tLSBhL2RvY3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnVi
LnRleGkKPiBAQCAtOTU3LDcgKzk1Nyw3IEBAIGluZm9ybWF0aW9uLgo+ICAKPiAgR1JVQiBjYW4g
YmUgcnVuIGluIHVzZXJzcGFjZSBieSBpbnZva2luZyB0aGUgZ3J1YjItZW11IHRvb2wuIEl0IHdp
bGwKPiAgcmVhZCBhbGwgY29uZmlndXJhdGlvbiBzY3JpcHRzIGFzIGlmIGJvb3RpbmcgZGlyZWN0
bHkgKHNlZSBAeHJlZntMb2FkaW5nCj4gLWFuIG9wZXJhdGluZyBzeXN0ZW0gZGlyZWN0bHl9KS4g
V2l0aCB0aGUgQGNvZGV7LS1rZXhlY30gZmxhZywgYW5kCj4gK2FuIG9wZXJhdGluZyBzeXN0ZW0g
ZGlyZWN0bHl9LikgV2l0aCB0aGUgQGNvZGV7LS1rZXhlY30gZmxhZywgYW5kCgpBY3R1YWxseSBJ
IHRoaW5rIHRoZSBjb3JyZWN0aW9uIHNob3VsZCBiZToKCiAgKEBweHJlZntMb2FkaW5nIGFuIG9w
ZXJhdGluZyBzeXN0ZW0gZGlyZWN0bHl9KS4KCkB4cmVmIGlzIGZvciB1c2UgYXQgdGhlIGJlZ2lu
bmluZyBvZiBhIHNlbnRlbmNlIGFuZCBAcHhyZWYgaXMgZm9yCnVzZSBpbnNpZGUgcGFyZW50aGVz
aXNbMV0uCgpHbGVubgoKWzFdCmh0dHBzOi8vd3d3LmdudS5vcmcvc29mdHdhcmUvdGV4aW5mby9t
YW51YWwvdGV4aW5mby9odG1sX25vZGUvQ3Jvc3MtUmVmZXJlbmNlLUNvbW1hbmRzLmh0bWwKCj4g
IGtleGVjKDgpIHN1cHBvcnQgZnJvbSB0aGUgb3BlcmF0aW5nIHN5c3RlbSwgdGhlIEBjb21tYW5k
e2xpbnV4fSBjb21tYW5kCj4gIHdpbGwgZGlyZWN0bHkgYm9vdCB0aGUgdGFyZ2V0IGltYWdlLiBG
b3Igc3lzdGVtcyB0aGF0IGxhY2sgd29ya2luZwo+ICBzeXN0ZW1jdGwoMSkgc3VwcG9ydCBmb3Ig
a2V4ZWMsIHBhc3NpbmcgdGhlIEBjb2Rley0ta2V4ZWN9IGZsYWcgdHdpY2UKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
