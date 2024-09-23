Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CCFCDCF9C6F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 05:55:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssc1V-0000nK-9U; Mon, 23 Sep 2024 01:54:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1T-0000mv-WF
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:12 -0400
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1S-00030r-Ha
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:11 -0400
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-6c5ab2de184so25431686d6.0
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 22:54:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727070848;
 x=1727675648; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BNqjceBwKduHdw4DKVW2ZpCE6Cf0xXu6SsJqeHCQ5dg=;
 b=hmbk0ooewriFlz+pfvv04YetTnNLsNvKR8DVRTZWTrPaGSr+EAYTh3tth39RWdveRN
 G+hCW11/N0j4jv+VYFvKXk6FnnNj8JCL7js7EFfshUKcF9h04lwleIeSxsvvxoHxA+ZL
 z1hnragLx69JSmZ37D1nHHhp1ZRKUNZ+gzuDW90xDU8fyHn3HTn7oY2NnwA9tTK1UpWs
 NKUTXafAHfUlLLDHNu73MiywKIOt0AicUxdhIK1Vu09hnkLjsflZlqcUSylOcPcHzITx
 Nl3C1F/tBEBOBN4w/ZUtQ9hdZPfXBvywFhzknkp0rpe+r52m4znfma8T1J5HduuetDJM
 oaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727070848; x=1727675648;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BNqjceBwKduHdw4DKVW2ZpCE6Cf0xXu6SsJqeHCQ5dg=;
 b=vpwL9dWorp/G41UhF2Pcnk9N0x+WJwSD3Uk0eV9DANvctle2sg6SHYrKtPc5VnRnjB
 ppFOKzfzRfuzBbxQ1+IUl3rCUrdfW3f6npScXmiTOgN3QGFrQETn3O3Esaih0bjLH12b
 43wgsxlC+77M6l9oljCJez0ZrMgKfeplRdCpvgXacyfP6qBCI07wX4oFi+f30KZIgqT4
 n0oJraRTxddNbx+QT7kXiAH/VeHhHSKl4XDyRqE7+ZMnFBKdDxti79PErdcnmUGBCZt1
 W1SOW5HJESmcfrgu5/6dET6sYl2gRTyPmJqlSUXRdSw3CRyhLFWtzMjL1Gdxpo8YxftI
 YtjA==
X-Gm-Message-State: AOJu0YxQaG9TNuLHhXh4KvUlHW+MYlX4e9vUuPgJ4yLHBjiec4UrNZhz
 gKghLsn1pW/aqc8h/97/ZYWehnM0HpqlHMCpqKr0p3kab+hZJ/PYoR4A37MQ3UUvPGeM6NmPV40
 =
X-Google-Smtp-Source: AGHT+IGYkB5KsJ6O4JZ0jQtMedSqpLdBLLUBwDlo/qr7OHzvfils75isQy4XInQcMwcl1rehCuk0yg==
X-Received: by 2002:a05:6214:568d:b0:6c3:6409:cf14 with SMTP id
 6a1803df08f44-6c7bc7eb509mr161488426d6.33.1727070848413; 
 Sun, 22 Sep 2024 22:54:08 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e586c58sm43725906d6.140.2024.09.22.22.54.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 22:54:07 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/4] tests: Default TMPDIR to /tmp in grub_cmd_cryptomount
 tests
Date: Mon, 23 Sep 2024 00:53:21 -0500
Message-Id: <86b21f25ed126549ee074010faf3ddf6ca6c452a.1727070469.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1727070469.git.development@efficientek.com>
References: <cover.1727070469.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2e.google.com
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

VGhpcyBmaXhlcyBiZWhhdmlvciB3aGVyZSBncnViX2NtZF9jcnlwdG9tb3VudCB0ZW1wb3Jhcnkg
ZmlsZXMsIHdoaWNoIGFyZQpzb21lIHRpbWVzIG5vdCBjbGVhbmVkIHVwLCBhcmUgbGVmdCBpbiB0
aGUgLyBkaXJlY3RvcnkuIFNldCBUTVBESVIgaWYgeW91cgpzeXN0ZW0gZG9lcyBub3QgaGF2ZSAv
dG1wIG9yIGl0IGNhbiBub3QgYmUgdXNlZCBmb3Igc29tZSByZWFzb24uCgpSZXBvcnRlZC1ieTog
VGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBX
YXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL2dydWJfY21k
X2NyeXB0b21vdW50LmluIHwgNSArKystLQogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3Vu
dC5pbiBiL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCmluZGV4IDVkZGY4OWMwODc1Ni4u
MDU2NmE1YmNjMTAxIDEwMDY0NAotLS0gYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgor
KysgYi90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgpAQCAtNDcsOCArNDcsOSBAQCBfdGVz
dGNhc2UoKSB7CiAgICAgc2hpZnQgMgogCiAgICAgIyBDcmVhdGUgYSBzdWJkaXIgaW4gVE1QRElS
IGZvciBlYWNoIHRlc3RjYXNlCi0gICAgX1RNUERJUj0kVE1QRElSCi0gICAgVE1QRElSPSRUTVBE
SVIvYGVjaG8gLW4gIiQoZGF0ZSArJXMpLiRMT0dQUkVGSVgiIHwgc2VkIC1lICdzLFsgL10sXyxn
JyAtZSAncyw6JCwsZydgCisgICAgX1RNUERJUj0ke1RNUERJUjotL3RtcH0KKyAgICBUTVBESVI9
JHtfVE1QRElSfS9gZWNobyAtbiAiJChkYXRlICslcykuJHtMT0dQUkVGSVh9IiB8IHNlZCAtZSAn
cyxbIC9dLF8sZycgLWUgJ3MsOiQsLGcnYAorICAgIGV4cG9ydCBUTVBESVIKICAgICBta2RpciAt
cCAiJFRNUERJUiIKIAogICAgIG91dHB1dD1gIiRAIiAyPiYxYCB8fCByZXM9JD8KLS0gCjIuMzQu
MQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
