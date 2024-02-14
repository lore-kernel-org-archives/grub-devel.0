Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85C1DC48BC1
	for <grub-devel@archiver.kernel.org>; Wed, 14 Feb 2024 14:32:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1raGIc-0000Xq-Uk; Wed, 14 Feb 2024 09:31:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1raGIY-0000Uu-Pp
 for grub-devel@gnu.org; Wed, 14 Feb 2024 09:31:43 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1raGIW-0005kL-LJ
 for grub-devel@gnu.org; Wed, 14 Feb 2024 09:31:42 -0500
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id D1A263F44E
 for <grub-devel@gnu.org>; Wed, 14 Feb 2024 14:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1707921096;
 bh=GJZbGDpKE3p/82p8h+wDBdqIWlmf87knUdll97Xkqxw=;
 h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type;
 b=iBrwpLRHQrioa9oRW1uofV/gt74hU2zrz8j7Ya+POlIrujcQ3CKt3ZYQkbzhRZAX8
 hO1TpusHlukqeqKkzL0kfcP2cODsbHZL2sPoXPGWiYFGJR4aISSzNf3JTA1xLcT9Cl
 WQYfeyMgfppABCLprLk58V4tsvEOU54KK0E2kloFhIJlvuSSTmcyiQ8rlt5wUnGasW
 fEf43qyK9MybSxD7gtGRFIw1ADSzL0PZ2NpL9gUoOxqsxYhxENtYuRGGGj7exbqtdW
 3cMfLOPr6j0GmCKVR+WPg7eeapo8CxB5Blcwkp14ioVN5N2TxrkqXjom4FKExlcb3X
 JO7815hyBc6Nw==
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-5997417c351so6429514eaf.2
 for <grub-devel@gnu.org>; Wed, 14 Feb 2024 06:31:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707921095; x=1708525895;
 h=cc:to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GJZbGDpKE3p/82p8h+wDBdqIWlmf87knUdll97Xkqxw=;
 b=IIriaCh5O/8GXcYDEeKBZNDCB7+cyeJoaS8i4d9L9wphC5u/HVes3ExLAt+lGlPyVn
 JK41sczyCPaFYqctNA3upMpeRkLRWGt8AAztDed3LoHu7vEYZ5aaxrS9L18XMiUcmHMS
 ZdJlOA62gTLCliuagj5HYjqljwijJgs1ZKR/lkO+8opUEmIC28pE/kASRksNQbFx9hub
 UE+fOIzvV4FzRjqHYxNHR5E50kigHyG0hrGxInQzGKHSmnKzfw2wHSRxNLGOsYq/zXcd
 HTomPujQPGJqGuxstzctWfLx3AtY/vugH469t2xtWegYx8pADMebFahSFK7gXCQvQhc4
 mC/g==
X-Gm-Message-State: AOJu0YwTumyfiGdjXP9s1WfD98oAUS4SjzUkohkV+uxWImP/VFCA0JpB
 ETF9AaiJ7EtPm/FvKvd45/wfYyMLlUARVF5uAYAaa2MX3bgRa1Sut0LkLlDcKNUdr8X+Lfdbjsu
 d74EFembT/uO26lW6ZbiCrOyCzsw3srxNQxMzOzQU0qckemQ/kvOlzz7z9KBYX7SCWf4viJ6lXS
 urLSWWdysoM9ahEKKdSzCIja+kXzgAYyiDE6zBtu8YO7iqHeFrOQ==
X-Received: by 2002:a4a:d293:0:b0:59a:6461:cc85 with SMTP id
 h19-20020a4ad293000000b0059a6461cc85mr3087517oos.3.1707921095450; 
 Wed, 14 Feb 2024 06:31:35 -0800 (PST)
X-Google-Smtp-Source: AGHT+IG6ykWatkTYTrqR9nP3wnEfpU4HtXaaW6EHd3qMnbTLnZkOJXhOZJ+/2TbRtBRavHfViQOD58ZDyb+BnAaYJVI=
X-Received: by 2002:a4a:d293:0:b0:59a:6461:cc85 with SMTP id
 h19-20020a4ad293000000b0059a6461cc85mr3087452oos.3.1707921094928; Wed, 14 Feb
 2024 06:31:34 -0800 (PST)
MIME-Version: 1.0
From: Mate Kukri <mate.kukri@canonical.com>
Date: Wed, 14 Feb 2024 14:31:22 +0000
Message-ID: <CAAfJHtruj=C2YK3+tfz=no8agesS-qr1vyFND7G47Uof_zY6aQ@mail.gmail.com>
Subject: OpenStack boot regressions caused by "ppc64: Restrict memory
 allocations for kernel and initrd"
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: stefanb@linux.ibm.com, Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -48
X-Spam_score: -4.9
X-Spam_bar: ----
X-Spam_report: (-4.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.531,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

SGVsbG8sCgpXZSBoYXZlIGRpc2NvdmVyZWQgYSBib290IHJlZ3Jlc3Npb24gb24gdmlydHVhbCBt
YWNoaW5lcyBpbgpDYW5vbmljYWwncyBPcGVuU3RhY2sgY2xvdWQgd2hlbiB1cGdyYWRpbmcgZnJv
bSAyLjEyLXJjMSB0byAyLjEyIG9uCnBwYzY0LgoKSXQgd2FzIHRyYWNrZWQgZG93biB0byB0aGUg
Zm9sbG93aW5nIHBhdGNoc2V0OgpodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dy
dWItZGV2ZWwvMjAyMy0xMS9tc2cwMDE4OC5odG1sCgpUaGUgYm9vdCByZWdyZXNzaW9ucyBzZWVt
IHRvIGJlIHJlbGF0ZWQgdG8gR1JVQiBydW5uaW5nIG91dCBvZiBtZW1vcnkKd2hlbiBsb2FkaW5n
IGluaXRyZHM6Cmh0dHBzOi8vb2JqZWN0c3RvcmFnZS5wcm9kc3RhY2s1LmNhbm9uaWNhbC5jb20v
c3dpZnQvdjEvQVVUSF8wZjlhYWU5MThkNWI0NzQ0YmY3YjgyNzY3MWM4Njg0Mi9hdXRvcGtndGVz
dC1ub2JsZS9ub2JsZS9wcGM2NGVsL3ovenN5cy8yMDI0MDIxM18yMTQwMjRfYmY2YWZAL2xvZy5n
egoKQXMgYSB0ZW1wb3Jhcnkgc29sdXRpb24sIEkgaGF2ZSByZXZlcnRlZCB0aGUgcGF0Y2hzZXQg
aW4gVWJ1bnR1LCBidXQgSQp3b25kZXIgaWYgYW55dGhpbmcgZWxzZSBpcyBlZmZlY3RlZCBieSB0
aGlzLgoKTWF0ZSBLdWtyaQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
