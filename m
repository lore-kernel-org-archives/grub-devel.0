Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A7B5CCF9E3
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 07:16:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIibt-0003Nn-7F; Tue, 11 Nov 2025 02:16:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIibp-0003Hj-UG
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:16:10 -0500
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIibo-0001tI-5R
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:16:09 -0500
Received: by mail-qt1-x834.google.com with SMTP id
 d75a77b69052e-4e89de04d62so32673121cf.0
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 23:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762845366;
 x=1763450166; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=qoZq8hZXyk2y8UeMQIKK2At35ZNuAK1FjcIjBryivNw=;
 b=TpV9dUUG0B33dYmu4FAJsiguU9QBXQVv/rEHpbgbWQ7zLEN4gtN0bv7aG6uAjR+lV+
 goCo/7h2bwejSaR9VxzEfLgJDeegEjftFuSCPgVI6mDiutGq2Y2fjM70oytOPRSLT7g6
 s4LUzz3QTWd+PfywBe5NXW04HTDG+RFtrOVrMLBF0MKKudG6UFNECUvke930U7vUPdSC
 RxaE+5JYpCVq+Wcr1MeS7xpgzug3pExAZnvhjX45JweMvYBmaRvUrVjGv6aQmKcip1sC
 aoCCajV4thsEwYTOEPHgtiWysZZVvyptxtAtaPAZYMVb/3y/C+LE+HbtZwCwGHou4m66
 VGVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762845366; x=1763450166;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qoZq8hZXyk2y8UeMQIKK2At35ZNuAK1FjcIjBryivNw=;
 b=rsuNE7EoZLfkLFzO2aOKbMtrimcP0SrfNFJc7xu6PFyiQsRfZNy7aMrL6G6tWGAl7o
 dpN8tfmE5D2lKIjpklpRj4/+kjSpR5ckw1HFSsMcY4RNP6+nmPJPNyMCYKlq63YThQFo
 mTBh23ilvO0T4fIYy8lz2M2IiBoEUk/3TX1FU+8uecKCrSzxVwKd7VDE/rKvaCMQsk44
 mzcTaIJfNf/xXAqP+mDIOyWUbAhxp1ep0gMN86kH+JV9AjJeYIcas0zY2O6TrULmDzs8
 Bj7YXU8X2m857OwoEwaRmeEwu6LsQeP5rz29Oq8U3R2jrMBBoZeZcnCJ23EsufWwqx+T
 39vA==
X-Gm-Message-State: AOJu0YxisANeX9SkMHsBNz+DKvcB41bf+jo0XQ+7IlhFm4M8Xxh4SSGR
 3LtropCYdinA89IHfGKeMENLcRhcLOL58XXGTSANK+mbLZIVbtiD2LOpMJUFYsIa7dCmicW5QvG
 zx4WAIg==
X-Gm-Gg: ASbGnctqXe7aA4B4QAitDdffCPh4J944qEQmzE52LCk5sXQYmTiT9aJJ3o18w5qPxbp
 qqAb9cP549LKOJhA84PQCbgl7YuLU/lsUOmiufNRLczE8ZTN1fgeegq7j3i/qQ+TjrzHVMwg6MK
 Ol8OzAhOdlmQTP5rV/EeiGwD/ZemCAZqz6QOVXiLjwA1+P/TximN30xu0+z/4+PqKnoD7q5dPj2
 xfUgS4Fa34HLW4rZ6OX50klPJqV359NPWZhY4SST5s3F0wrLc+2SuytxfEu593+dWHKh8WwyP0b
 CulIhc756uYSThXFXqAcDzN8A7uCxpwbUO9X0zukSB5NW3p2+tYcuCWPlFxEp9kNDFtiGzCwHMm
 oQKG/V7tb7qfvr0DVNGYAGQuxBoqpMjqXBMHTdrTJ322UBFGjWHaf8XKgdlGfF99UTtfvFapgsh
 WAyVFXGfsIAnOLtL1AoDc4s6y1
X-Google-Smtp-Source: AGHT+IEnsxoy23R8Spz7BmK0V0cs7g5xQcE/3kti+qTM5oN6qembEI0XeY7dz0qHOFbmcwd5+8hlgQ==
X-Received: by 2002:ac8:7c43:0:b0:4eb:a278:a25f with SMTP id
 d75a77b69052e-4eda4fa2900mr110508881cf.45.1762845365810; 
 Mon, 10 Nov 2025 23:16:05 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-88238b7528csm66786416d6.46.2025.11.10.23.16.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 23:16:05 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] gitignore: Remove po/*.po and po/LINGUAS
Date: Tue, 11 Nov 2025 01:15:53 -0600
Message-Id: <20251111071553.286496-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::834;
 envelope-from=development@efficientek.com; helo=mail-qt1-x834.google.com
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

cG8gZmlsZXMgd2lsbCBub3cgYmUgdHJhY2tlZC4gVGhpcyBoYXMgdGhlIGZvbGxvd2luZyBiZW5l
Zml0cyBhcyBsaXN0ZWQKYnkgQ29saW4gV2F0c29uOgoKICAqIEJ1aWxkIHByb2Nlc3NlcyB3b3Vs
ZCBubyBsb25nZXIgYmUgdnVsbmVyYWJsZSB0byBhbiBleHRlcm5hbCBzZXJ2ZXIKICAgIHBvdGVu
dGlhbGx5IGdvaW5nIGRvd24gZm9yIGFuIGV4dGVuZGVkIHBlcmlvZCBvZiB0aW1lOyB0aGV5J2Qg
YmUKICAgIHN0dWNrIHdpdGggb3V0ZGF0ZWQgdHJhbnNsYXRpb25zIHVudGlsIHRoZSBzZXJ2ZXIg
d2FzIGZpeGVkIG9yIGNhbWUKICAgIHVwIHdpdGggYSB3b3JrYXJvdW5kLCBidXQgdGhhdCdzIGJl
dHRlciB0aGFuIG5vdGhpbmcuCgogICogSXQgd291bGQgYmUgZWFzaWVyIHRvIG1hbmFnZSBicmFu
Y2hlcyBvZiBzdGFibGUgcmVsZWFzZXMsIHJhdGhlciB0aGFuCiAgICBhc3N1bWluZyB0aGF0IHRy
YW5zbGF0aW9ucyBkb3dubG9hZGVkIGZvciBtYXN0ZXIgd2lsbCBtYXRjaCB0aGUgUE9UCiAgICBm
aWxlcyBmb3IgYSBzdGFibGUgcmVsZWFzZS4KCiAgKiBUZXN0cyB3b3VsZCBiZSBhYmxlIHRvIHBh
c3MgZnJvbSBhIGNsZWFuIGdpdCBjaGVja291dCB3aXRob3V0IHJlbHlpbmcKICAgIG9uIGFuIGV4
dGVybmFsIHNlcnZlciwgaW1wcm92aW5nIFFBIHJlbGlhYmlsaXR5LgoKICAqIEl0IHdvdWxkIGJl
IGVhc2llciB0byBtYWtlIGFuZCB0ZXN0IGJyYW5jaGVzIHdoaWxlIG9mZmxpbmUuCgogICogVGhl
IHRyYW5zbGF0aW9ucyBzaGlwcGVkIHdpdGggYSByZWxlYXNlIHRhcmJhbGwgY291bGQgYmUgdGFn
Z2VkIGluCiAgICBnaXQgc28gdGhhdCBpdCdzIGVhc3kgdG8gaW52ZXN0aWdhdGUgYnVncyBpbiB0
aGVtLgoKICAqIERvd25zdHJlYW0gZGlzdHJpYnV0b3JzIHdvdWxkIGJlIGFibGUgdG8gdXNlIGdp
dCBicmFuY2hlcyB3aXRob3V0CiAgICBoYXZpbmcgdG8gZmlsbCBpbiBhZGRpdGlvbmFsIGZpbGVz
LgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVr
LmNvbT4KLS0tClJlc2VuZGluZyB0aGlzIHBhdGNoIGFsb25lIGFzIGl0IHdhcyBhY2NpZGVudGFs
bHkgYWRkZWQgdG8gYSBwcmV2aW91cyBwYXRjaApzZXJpZXMgdGhhdCBpdCBzaG91bGQgbm90IGhh
dmUgYmVlbiBhIHBhcnQgb2YuCgpHbGVubgotLS0KIC5naXRpZ25vcmUgfCAyIC0tCiAxIGZpbGUg
Y2hhbmdlZCwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS8uZ2l0aWdub3JlIGIvLmdpdGln
bm9yZQppbmRleCA1MjRmMmU2ZDAwNzAuLjllMzMzODg2Yzk5YyAxMDA2NDQKLS0tIGEvLmdpdGln
bm9yZQorKysgYi8uZ2l0aWdub3JlCkBAIC0yNDksOCArMjQ5LDYgQEAgd2lkdGhzcGVjLmJpbgog
L3BhdGFfdGVzdAogL3BvLyouZ21vCiAvcG8vKi5tbwotL3BvLyoucG8KLS9wby9MSU5HVUFTCiAv
cG8vTWFrZWZpbGUuaW4uaW4KIC9wby9NYWtldmFycwogL3BvL01ha2V2YXJzLnRlbXBsYXRlCi0t
IAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
