Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CEC67C27C53
	for <grub-devel@archiver.kernel.org>; Sun,  9 Jun 2024 04:22:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGA4T-00074R-A7; Sun, 09 Jun 2024 00:22:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sGA4S-00074F-5b
 for grub-devel@gnu.org; Sun, 09 Jun 2024 00:22:20 -0400
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sGA4Q-0000tX-7F
 for grub-devel@gnu.org; Sun, 09 Jun 2024 00:22:19 -0400
Received: by mail-qk1-x730.google.com with SMTP id
 af79cd13be357-7952dd09bfdso264250285a.2
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 21:22:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717906936;
 x=1718511736; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=E+LnEgM22PN2Sx7b3NUidPcDdVWGNJT+HPlxKzyeLW4=;
 b=U28YdsXmnN5MV1UzJunM4xgsy6Jto8uVKTBqMxEviRCas7/V6v15nM+EGqAbkFH6eG
 KtOnjcbiNJrLwpQv9vqcyFDSVQYf3OsUvx4gz0C84LmAUuctmqbq4AJgcsW3o+OHVZSh
 9HLpVvCA3vLMe8P6Gphxg4B1be+/Gb+8bQXxsxp8ba7CbOFf1fnPQ1+1QzBzsgtdppKj
 Y78phQsuhNvzi9AThFCfpToiMinqWKTPG64nHCZChg5mRGCl0B1DIcKnd8xYgljEiqwb
 9UExOkQSGuoZrcmt3/QhK/vomNCF57WxdaxaCqnSHOt4mb2/AULkbL15SYpYwLzVGxRm
 AtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717906936; x=1718511736;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=E+LnEgM22PN2Sx7b3NUidPcDdVWGNJT+HPlxKzyeLW4=;
 b=PGy5GAIIH5S13IEcKuxdbInoxoUoq2kk6CdHC9PjBCOWxcV2BVZEwZrxmSxdRkFrxv
 5d+w+aQsYg4EDmCf/zyKru/BhAiw3TUekDZmYfk9HPFw7e0fLkGepZtgSfdFpDUrPRZ1
 NBeo4Ay/y2E3n58uBhew21iqrGnj1a4N9k7N4PMMHfW46TYCx//BO8ZJSQ5q1hUUe2zr
 Pj/nlkUMQ23BZsqXkd7FOK/lCyjdVXn2H4CCv3DqIBOV6RB97iTQasI+ke54s9H+KCVl
 u12T9CSdE0Bpp647lTulLsy3Q0CC75JSL+6XPghnNOA8afgF3x3PG64j3/sh6X5UsKD+
 umNw==
X-Gm-Message-State: AOJu0YyB0F5at+TErpOg6/Q1CXM3XqoC9IpzIqArvnGA2KOqoNhvcfOS
 pSyuQtBJ1A5pk6aEMxWXFoOTOFpNFmPVuYnrQ/b1pfSJfd3q0AWOhbrmaB5sSacuGutzbAB4K3z
 PhA==
X-Google-Smtp-Source: AGHT+IHJpD4LqKh4PORvWX9bWRD6xtRb7MjL5YznJ1ht7kPLrImEx27VILjJnoyouOZsPDAQ1qJpwA==
X-Received: by 2002:a05:620a:46a8:b0:795:5ce7:dc21 with SMTP id
 af79cd13be357-7955ce7e4dcmr140902985a.56.1717906935795; 
 Sat, 08 Jun 2024 21:22:15 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7954fdd697fsm151645985a.91.2024.06.08.21.22.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 21:22:15 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-shell-luks-tester: Fix detached header test
 getting wrong header path
Date: Sat,  8 Jun 2024 23:22:05 -0500
Message-Id: <20240609042205.176188-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

V2hlbiAkZGV0YWNoZWRfaGVhZGVyIHdhcyBzZXQgMSwgJGx1a3NkaXNrZmlsZSB3YXMgc2V0IHRv
IHRoZSBsdWtzIGhlYWRlcgpmaWxlIHBhdGggd2l0aCAiJHtkZXRhY2hlZF9oZWFkZXI6LSRsdWtz
ZmlsZX0iIGFwcGVuZGVkLCB3aGljaCBldmFsdWF0ZXMKdG8gIjEiLiBGaXggdGhpcyBieSB1c2lu
ZyB0d28gc3RhdGVtZW50cyB0byBzZXQgJGx1a3NkaXNrZmlsZS4gVGhlIGZpcnN0CnNldHMgaXQg
dG8gdGhlIGhlYWRlciBmaWxlIGlmICRkZXRhY2hlZF9oZWFkZXIgaXMgc2V0LCBvdGhlcndpc2Ug
bGVhdmUgaXQKdW5zZXQuIFRoZSBzZWNvbmQgc3RhdGVtZW50IHNldHMgaXQgdG8gaXRzZWxmIGlm
IGl0IGlzIGFscmVhZHkgc2V0LApvdGhlcndpc2UgaXQgaXMgc2V0IHRvICRsdWtzZmlsZS4KCkZp
eGVzOiBhN2I1NDBlNmUgKHRlc3RzOiBBZGQgY3J5cHRvbW91bnQgZnVuY3Rpb25hbCB0ZXN0KQpT
aWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29t
PgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbiB8IDQgKysrLQogMSBm
aWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1z
aGVsbC1sdWtzLXRlc3Rlci5pbgppbmRleCA4OTI2Y2JjOTZlZmEuLmIyYThhOTFiNDFmMiAxMDA2
NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluCisrKyBiL3Rlc3Rz
L3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbgpAQCAtMTYyLDYgKzE2Miw4IEBAIGdldF9y
YW5kb21fYnl0ZXMoKSB7CiBsdWtzdGVzdGRpcj0iYG1rdGVtcCAtZCAiJHtUTVBESVI6LS90bXB9
LyQoYmFzZW5hbWUgIiQwIikuWFhYWFhYWFhYWCJgIiB8fCBleGl0IDIwCiBsdWtzZmlsZT0kbHVr
c3Rlc3RkaXIvbHVrcy5kaXNrCiBsdWtzaGRyZmlsZT0kbHVrc3Rlc3RkaXIvbHVrcy5oZWFkZXIK
K2x1a3NkaXNrZmlsZT0ke2RldGFjaGVkX2hlYWRlcjorJGx1a3NoZHJmaWxlfQorbHVrc2Rpc2tm
aWxlPSR7bHVrc2Rpc2tmaWxlOi0kbHVrc2ZpbGV9CiBsdWtza2V5ZmlsZT0kbHVrc3Rlc3RkaXIv
bHVrcy5rZXkKIHZmaWxlPSRsdWtzdGVzdGRpci9tbnQvdGVzdC52ZXJpZnkKIHZ0ZXh0PSJURVNU
IFZFUklGSUVEIgpAQCAtMTkzLDcgKzE5NSw3IEBAIHRydW5jYXRlIC1zICRkaXNrc2l6ZSAkbHVr
c2ZpbGUgfHwgZXhpdCAyMQogY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC1xICRjc29wdHMgJGx1a3Nm
aWxlICRsdWtza2V5ZmlsZSB8fCBleGl0IDIyCiAKICMgUnVuIGFueSBjcnlwdHNldHVwIHNjcmlw
dHMKLWV4cG9ydCBsdWtzZGlza2ZpbGU9JHtkZXRhY2hlZF9oZWFkZXI6KyRsdWtzaGRyZmlsZX0k
e2RldGFjaGVkX2hlYWRlcjotJGx1a3NmaWxlfQorZXhwb3J0IGx1a3NkaXNrZmlsZQogZXhwb3J0
IGx1a3NrZXlmaWxlCiBmb3IgY3NzY3JpcHQgaW4gJGNzc2NyaXB0czsgZG8KICAgICBbIC1mICIk
Y3NzY3JpcHQiIF0gJiYgLiAkY3NzY3JpcHQKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
