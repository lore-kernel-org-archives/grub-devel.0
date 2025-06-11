Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D53AC61DB2
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 03:16:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPBwY-0007br-5G; Tue, 10 Jun 2025 23:16:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uPBwU-0007bW-33
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:15:58 -0400
Received: from mail-io1-xd2b.google.com ([2607:f8b0:4864:20::d2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uPBwS-0002QS-GI
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:15:57 -0400
Received: by mail-io1-xd2b.google.com with SMTP id
 ca18e2360f4ac-86a464849c2so18173539f.1
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 20:15:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749611754; x=1750216554; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=AB8NAeT83F0mypXj4g8XVs6tggyKNDeRusptVoOHtt0=;
 b=AvKhbJqsuCIU1bLF6WskQMW1aHkrHNq5JJBRmrZfzzzF2tmra7NqV0etS/N6YA5lPZ
 MFV2jO/IJbO+D9MDG9HNe9sOY+LzsK0EXPWWJicUBDZImINbj9wEjLl/jHqs/WNPBfOe
 MmUhCcqpIX2cFLHM+NYxAnE8Lm4sQkGEY6wb7vVv+FPRcdkJXoS1BCa+NIT2PuNJwLzW
 pYO9gBfccpfV2GHifK0Pjk1+ELhfHKpCRYYBEEyyP9ZyYAksHwS+OrjZlJgKMYH3nKIl
 kzfLkAG5PmmGcJx6XXSbN2qbYVlL7b8fzSNQu5XFJi99p9DArKqPaAjp9A9jx+1tr6Db
 XTRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749611754; x=1750216554;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=AB8NAeT83F0mypXj4g8XVs6tggyKNDeRusptVoOHtt0=;
 b=fvgaqd8D0NZUQbbLz2MG0U1s0lH9rkmNvlVDoIlNn7GnOTePI26uPzgKvTWdp1Hlwl
 fCQMd+uA36GXZBwvHFc47V0FRYDcO7lPof5LhN9lwA5oumIGI1b2Id5X5jlHxJPpiNuy
 pOnLT1RNNN3bs5OV+AnD//dRdvEXUN/sKrBsLo1Y5vwr+CLUkLAkGk+HN1nTolQkahB1
 e0wtuMsxr+NKHT2HK8v7ARDUHq1128+sK6ms2ynzd2w9HTiu1+whmKDMG5JztAp4HxNG
 EnnDUqxjv+XfwKTvhFzvkMtyu0DLJNqeeFoOyDSLkvONQqKh5/06kNKG/rNiePgIMJ1a
 +FRw==
X-Gm-Message-State: AOJu0YyGKxbxizVLc+7JhjuOzFReOOSNan9dcNZJXXl4XDrA0AL5aaST
 vaMYlPKrsEpVQiJbEn+PT5iXBiu+xVpTMuUQ2X8/QNmthrBtKQeJBVBN9fqM4+Fc
X-Gm-Gg: ASbGncvfOWovDRMuLRoI96u1wAXQ56w5O5jEESyKO6lbyp5MObHFwpn1U7jMQ2w6gNB
 oDNkPhTo1oWu50vbEetnHCPmFOfpYddcs+uPgnCyJxSTNoGkfyG28xY7QiDD1NmpmjTE20OkXhT
 KfOCIKoreyKEHtu/LtTgO9DR+s4fRoZMDqKDWwSUhrRoiMIye5Mkosr9XgRbs+waXLuZWrYK3pa
 A7SFV8RRQYP2Wovm/w+dYpbyY3SmpaNmZ7w8WZdyEEa194NI1uQGTMaNjSC+cbhkKvYDAaWzIo6
 jUrO3obIgZcknfYlbQvPVQOEqL6k7QBFgu/rY8i5Wea+998a6nW8zqr6s/6UutHnp3b+2M8W6cR
 laWSB7bVlQvyYxncubBbS1mZSottE00avRUwoZe0SsW+dW2SmRMeOXNPgOB4NvA==
X-Google-Smtp-Source: AGHT+IGacIxQOAfy/qUhmENNcxHXvWnFTiuQNFiWLJV5ySrr6QdehJp/IRFrqEfN2YPVwRtx+l03WA==
X-Received: by 2002:a05:6602:3714:b0:867:8bb:4d8 with SMTP id
 ca18e2360f4ac-875bbec53d7mr282569139f.0.1749611754075; 
 Tue, 10 Jun 2025 20:15:54 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-875bc696063sm19648839f.32.2025.06.10.20.15.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jun 2025 20:15:52 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, floppym@gentoo.org,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/2] build: Fixes to Building from dist Archive
Date: Tue, 10 Jun 2025 22:15:44 -0500
Message-Id: <20250611031546.450792-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2b;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2b.google.com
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

Rml4IHNldmVyYWwgaXNzdWVzIHdpdGggYXR0ZW1wdGluZyB0byBjcmVhdGUgYW5kIGJ1aWxkIGZy
b20gdGhlCkdSVUIgJ2Rpc3QnIGFyY2hpdmUuCgoxLiBleHRyYV9kZXBzLmxzdCBpcyBub3cgYXV0
b21hdGljYWxseSBnZW5lcmF0ZWQgc28gcmVtb3ZlIHRoaXMKZnJvbSB0aGUgYXJjaGl2ZSB0byBh
dm9pZCBhIGRlcGVuZGVuY3kgb24gcnVubmluZyBtYWtlIGZpcnN0LgoKMi4gQWRkIGFkZGl0aW9u
YWwgaGVhZGVyIGZpbGVzIHRvIHRoZSBkaXN0IGFyY2hpdmUuCgpUaGUgZmlyc3QgcGF0Y2ggaXMg
YSByZXNlbmQgb2YgTWlrZSBHaWxiZXJ0J3MgZnJvbToKaHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJj
aGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNS0wMy9tc2cwMDIyMy5odG1sCgpUZXN0aW5nIHBlcmZv
cm1lZDoKLi9ib290c3RyYXAKLi9jb25maWd1cmUKbWFrZSBkaXN0CkJ1aWx0IGdlbmVyYXRlZCB0
YXIuZ3ogd2l0aCBidWlsZHJvb3QgYW5kIGNvbmZpcm1lZCBzdWNjZXNzCmZvciB4ODYtNjQuCgpB
bmRyZXcgSGFtaWx0b24gKDIpOgogIGJ1aWxkOiByZW1vdmUgZXh0cmFfZGVwcy5sc3QgZnJvbSBF
WFRSQV9ESVNUCiAgYnVpbGQ6IEFkZCBuZXcgaGVhZGVyIGZpbGVzIHRvIGRpc3QgdG8gYWxsb3cg
YnVpbGRpbmcgZnJvbSB0YXIKCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgfCA0ICsrKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCi0tIAoyLjM5LjUK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
