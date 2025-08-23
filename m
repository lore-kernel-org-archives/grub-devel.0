Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49682CA0EE4
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 21:23:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upvhI-0005P3-UY; Sat, 23 Aug 2025 17:22:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upvhH-0005Ou-Tg
 for grub-devel@gnu.org; Sat, 23 Aug 2025 17:22:47 -0400
Received: from mail-il1-x12a.google.com ([2607:f8b0:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upvhG-0001V9-Bg
 for grub-devel@gnu.org; Sat, 23 Aug 2025 17:22:47 -0400
Received: by mail-il1-x12a.google.com with SMTP id
 e9e14a558f8ab-3eaff77982eso7444485ab.1
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 14:22:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755984165; x=1756588965; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Z/volbLTVtYT21TQvQEaTQFK7rXnYYJiiL3vlDYDLzw=;
 b=Z2ItOo8x4D7XJFkVimxP7G5oUqg17y3JFBVOJPZz8R/f6e8G8FHhY5EPbmTB3UyRqj
 diOilR3cwVkX/xZkKJ0nhzzRuaYl3+z5HMLggcnOdFLD8vU1w0iw7RMT0lWD2skrwXuB
 8oifQcZp5TjtRzAcXWE3u8/O2qkGr0l7/1DH/slE1eouXkjbPnKUk1jGYyInmXzxLoad
 TupeTK0FXkAuD/DjPFglNUdsd+WGxaEoqAI/MtudIKCFOBEOrR8ODRbcap9cQh4HxLDV
 9AasgznTOBQSY7RqVZnW+h4CWrF42b+cTi5lHPxEsrkwXCQv9z/WfMLHQYpHDFefNYQ/
 yBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755984165; x=1756588965;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Z/volbLTVtYT21TQvQEaTQFK7rXnYYJiiL3vlDYDLzw=;
 b=nxVnHL5cKyYjEi8NkmFax1xZoeY3XhwBMjDHDYdqZZQ5TRq+k0O1mNjKZhuHGrShN2
 e0xFUl+3xwSM57BDHTaZEZVXiebmNPDi8KI0P8aZccAF6CJ1Xl83bWByUpb6osqyDAVJ
 QmQxveBqQxqs/hFght6G3VZS4Mbu12Lw0ablhxO1CGrKRcHf9giMGXXSIYuo66FGdHBy
 0VRUwEZK4btqiAln13hHIwoxmJdWDnkZnWE4U8zoI+w9HQv+HYdanuBk2nhTSt94+Esa
 ZU5y/3L7gqTwIzOtpPiAWy2hINtni59+I0duZFZ+Mu/AtTYrVS/kMHqlP2GhZcRXTV88
 q3yQ==
X-Gm-Message-State: AOJu0YziRIyr/mDxro0ET/JjJFFMhrHBGyQfOuAH8TQL1hzCrSxANIsH
 fyKfltG7pbsoTRFzbwBs7eCVuz2g/YDHERhV4hGa0DRnJ/byCYBdZc8bdwoMdJUl
X-Gm-Gg: ASbGnctqEXVZ8UzW+mGNxLX1hjvGsVPP9hYNr/wVw7zhnm003GEvWTgt0vT2lmcpWBx
 UFcObhpqva60v9Qu5h8H54+QWGdOgHRybCvin6KhgInCOYhesksGQwTXk9aUUgUkrUMwAlYFtkt
 0Nys51qEj8btVS8zKLcLkqV8co6YoNfvyCzdR1o5W2lMZ8w45PTCSX930UVV5MwRpaI+rDARjnr
 kwtbGPJO8XthGc8YaIopycIvLeqSLHLIeqHiL+g/Sf7oxsk6qdXDoXS5fTZi4XTrLGaL60LplE9
 zhCYfIslUjJTugCa1F6mPiw/RImovpa/RGdY7rNAJxgEN7anOrAzr33v6ETL1i77tYlrRuET5p3
 U/HMbu5PmARvbYVhwDz6aj2RbcojXpSLQ1083H6JTmRBmkjfWILBJ5yCMCGBam+oMyhFF1EfqTc
 tLyZBF75cgs8AbOog=
X-Google-Smtp-Source: AGHT+IF0AQ6BxOp5r1VtbuQMrSZ8eIPITjWVZvU3+Fw88a4X5VwfTe1t6ZsCRKd4j2AybAf7Q5NU7g==
X-Received: by 2002:a05:6e02:1d99:b0:3e5:7dc6:f4b3 with SMTP id
 e9e14a558f8ab-3e91fc221b0mr113947785ab.2.1755984164723; 
 Sat, 23 Aug 2025 14:22:44 -0700 (PDT)
Received: from e039302dk.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4c191f23sm22791835ab.16.2025.08.23.14.22.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 23 Aug 2025 14:22:44 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, ghetman@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/1] bootstrap: Ensure shallow GNULIB clone Works on Newer GIT
Date: Sat, 23 Aug 2025 16:22:21 -0500
Message-ID: <20250823212221.61966-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.2
In-Reply-To: <20250823212221.61966-1-adhamilt@gmail.com>
References: <20250823212221.61966-1-adhamilt@gmail.com>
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

VXBkYXRlIHRoZSBib290c3RyYXAgc2NyaXB0IHRvIGJlIGNvbXBhdGlibGUgd2l0aCBuZXdlciB2
ZXJzaW9ucwpvZiBHSVQgdGhhdCBjaGFuZ2VkIHRoZSBnaXQgY2xvbmUgLWggb3V0cHV0IGZyb20g
Y29udGFpbmluZzoKIi0tZGVwdGgiCnRvOgoiLS1bbm8tXWRlcHRoIgpVc2UgYSByZWd1bGFyIGV4
cHJlc3Npb24gdGhhdCB3aWxsIHN1cHBvcnQgZWl0aGVyLgpJbiB0aGUgZnV0dXJlLCB3aGVuIEdO
VUxJQiB2ZXJzaW9uIGlzIGJ1bXBlZCwgdGhpcyBib290c3RyYXAKY2hhbmdlIGNhbiBiZSByZXBs
YWNlZCBieSB0aGUgbGF0ZXN0IEdOVUxJQiBib290c3RyYXAgc2NyaXB0CmFzIGl0IGFwcGVhcnMg
R05VTElCIGJvb3RzdHJhcCBub3cgYXNzdW1lcyBHSVQgc3VwcG9ydHMgdGhlCmRlcHRoIG9wdGlv
bi4gVGhpcyBjaGFuZ2UgYXZvaWRzIGEgZnVsbCBjbG9uZSBvbiBHTlVMSUIsIHNhdmluZwpzb21l
dGhpbmcgbGlrZSA1MCBNQi4KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/
NjYzNTcKClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29t
PgotLS0KIGJvb3RzdHJhcCB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ib290c3RyYXAgYi9ib290c3RyYXAKaW5k
ZXggZGMyMjM4ZjRhLi5iZThkMzU4MmUgMTAwNzU1Ci0tLSBhL2Jvb3RzdHJhcAorKysgYi9ib290
c3RyYXAKQEAgLTc2MiwxMSArNzYyLDExIEBAIGlmICR1c2VfZ251bGliOyB0aGVuCiAKICAgICAg
IHNoYWxsb3c9CiAgICAgICBpZiB0ZXN0IC16ICIkR05VTElCX1JFVklTSU9OIjsgdGhlbgotICAg
ICAgICBnaXQgY2xvbmUgLWggMj4mMSB8IGdyZXAgLS0gLS1kZXB0aCA+IC9kZXYvbnVsbCAmJiBz
aGFsbG93PSctLWRlcHRoIDInCisgICAgICAgIGdpdCBjbG9uZSAtaCAyPiYxIHwgZ3JlcCAtRSAt
LSAnLS0oXFtuby1cXSk/ZGVwdGgnID4gL2Rldi9udWxsICYmIHNoYWxsb3c9Jy0tZGVwdGggMicK
ICAgICAgICAgZ2l0IGNsb25lICRzaGFsbG93ICR7R05VTElCX1VSTDotJGRlZmF1bHRfZ251bGli
X3VybH0gIiRnbnVsaWJfcGF0aCIgXAogICAgICAgICAgIHx8IGNsZWFudXBfZ251bGliCiAgICAg
ICBlbHNlCi0gICAgICAgIGdpdCBmZXRjaCAtaCAyPiYxIHwgZ3JlcCAtLSAtLWRlcHRoID4gL2Rl
di9udWxsICYmIHNoYWxsb3c9Jy0tZGVwdGggMicKKyAgICAgICAgZ2l0IGZldGNoIC1oIDI+JjEg
fCBncmVwIC1FIC0tICctLShcW25vLVxdKT9kZXB0aCcgPiAvZGV2L251bGwgJiYgc2hhbGxvdz0n
LS1kZXB0aCAyJwogICAgICAgICBta2RpciAtcCAiJGdudWxpYl9wYXRoIgogICAgICAgICAjIE9u
bHkgd2FudCBhIHNoYWxsb3cgY2hlY2tvdXQgb2YgJEdOVUxJQl9SRVZJU0lPTiwgYnV0IGdpdCBk
b2VzIG5vdAogICAgICAgICAjIHN1cHBvcnQgY2xvbmluZyBieSBjb21taXQgaGFzaC4gU28gYXR0
ZW1wdCBhIHNoYWxsb3cgZmV0Y2ggYnkgY29tbWl0Ci0tIAoyLjQ3LjIKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
