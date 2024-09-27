Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF42DCDD1CD
	for <grub-devel@archiver.kernel.org>; Fri, 27 Sep 2024 17:43:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1suEza-0006xb-1m; Fri, 27 Sep 2024 13:42:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1suEzT-0006xD-9V
 for grub-devel@gnu.org; Fri, 27 Sep 2024 13:42:52 -0400
Received: from sender4-pp-o94.zoho.com ([136.143.188.94])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1suEzR-0003z3-9Y
 for grub-devel@gnu.org; Fri, 27 Sep 2024 13:42:51 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1727458964; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=eF+o12gvTpYZjMPnKFw+gROph6UsgTi95EVqaWkFW0mm0kEm8Zjqhu5ItUTqiSzU3o4jyRvnuEZAJN7dnwG4PgggAjv4bLO0hlQogYApQDC6xXWLnPZt5hJpKbosnszeKj4XNyPdxSpMXwkcopQK4JbeCOpRC6qY//iLw1yn6V4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1727458964;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=m2SPiJ3+ZDDLU3EU8Hx5ahau3jy5d+wUHDYj80kHl3A=; 
 b=LeVprkEs/zt7HD0pn1dDDjPRHwGL/BBRf3dCMMcy0nBdZBFYPHfuPSGNQeIHl2IulVzSpwMJvxaHj/z5QwsErfQ9YA5ECiwGLO1qrhjCFbDDRELh6xD97MgNZ1uaiYunhtIu2k7SzkpumiHxWpKM5SnuHyLHeR5aQyGSLY5oqt4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1727458964; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=m2SPiJ3+ZDDLU3EU8Hx5ahau3jy5d+wUHDYj80kHl3A=;
 b=dXv4qnY9nEbHzOpD+F5IjFXdknzSDPU0pKNognfviamlkkw+MxpfIXQdTeV0BrBz
 yM6cG9T7Q2xi4qZnWBpRNFIymovZtpEaP+3irWwUXh3eGiNm76MTEk83ez2rTYEYyC5
 ki4fv88T+oEmg+C+L6W6Ey64YGFAgUywCtTF1kT4=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1727458962863840.7512780538049;
 Fri, 27 Sep 2024 10:42:42 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Fri, 27 Sep 2024 10:42:42 -0700 (PDT)
Date: Fri, 27 Sep 2024 21:42:42 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Message-ID: <1923493eda4.e85fc2f189716.7109332052706592798@zohomail.com>
In-Reply-To: <192343f8128.f88faf5589009.2260919821284756363@zohomail.com>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <CAEaD8JOdJQOf3V1Xoa5FiP9CD=Y90HUwX2tRR4B7B4NLwsOGeA@mail.gmail.com>
 <192343f8128.f88faf5589009.2260919821284756363@zohomail.com>
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr08011227f762030e1a563b0281dff35f00002d5b307d0aae4728194ddf28f5e4dcd83b2455752be95ff11e:zu080112273abbe08ccf5cef8ece00916000002a223d46a9c4399505c45c3d2a96023b3f49b58e34cecf76b4:rf0801122cdf9dbbd94bdfaa0e99b9539f0000659433cb77176d7d1b4d29e1f6ef08400047832c3fe27b3b971d586e9c6b:ZohoMail
Received-SPF: pass client-ip=136.143.188.94;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o94.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, pete <pete@akeo.ie>,
 Thomas Schmitt <scdbackup@gmx.net>, adrian15sgd <adrian15sgd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T29wcywgSSBtZWFudCBncnViLW1rcmVzY3VlLCBub3QgZ3J1Yi1ta2ltYWdlLCBpbiB0aGlzIG1h
aWwuCgoKIC0tLS0gT24gRnJpLCAyNyBTZXAgMjAyNCAyMDoxMDozMCArMDQwMCAgQXNrYXIgU2Fm
aW4gIHdyb3RlIC0tLSAKID4gU28sIHdoYXQgYWJvdXQgbXkgcGF0Y2g/IEkgd2lsbCByZXBlYXQ6
IG15IHBhdGNoIGRvZXNuJ3QgcmVtb3ZlIGFueSBleGlzdGluZyB1c2UgY2FzZXMgYW5kIGFkZHMg
bmV3IHVzZSBjYXNlcy4gSXQgZW5hYmxlcyBkaXN0cm9zIHRvIGltcGxlbWVudCBzZWN1cmUgYm9v
dCBpbiBncnViLW1raW1hZ2UuIEFzIEkgYWxyZWFkeSB0b2xkIHdpdGggZXhhbXBsZXMgaW4gbXkg
Zmlyc3QgbGV0dGVyLCBMaW51eCBkaXN0cm9zIGFscmVhZHkgY29udmVyZ2VkIHRvICJFRkkiLCBu
b3QgImVmaSIuIEN1cnJlbnQgc29sdXRpb24gYnkgRGViaWFuIGlzIG5vdCB0byB1c2UgZ3J1Yi1t
a2ltYWdlLiBNeSBwYXRjaCB3aWxsIGFsbG93IERlYmlhbiB0byB1c2UgZ3J1Yi1ta2ltYWdlCiA+
IAogPiAtLQogPiBBc2thciBTYWZpbgogPiBodHRwczovL3R5cGVzLnBsL0BzYWZpbmFza2FyCiA+
IAogPiAKID4gCgotLQpBc2thciBTYWZpbgpodHRwczovL3R5cGVzLnBsL0BzYWZpbmFza2FyCgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
