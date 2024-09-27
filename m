Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76A85CDD1CD
	for <grub-devel@archiver.kernel.org>; Fri, 27 Sep 2024 16:11:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1suDYF-0001ZV-1C; Fri, 27 Sep 2024 12:10:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1suDYD-0001ZM-GE
 for grub-devel@gnu.org; Fri, 27 Sep 2024 12:10:37 -0400
Received: from sender4-pp-o94.zoho.com ([136.143.188.94])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1suDYB-0002K7-Py
 for grub-devel@gnu.org; Fri, 27 Sep 2024 12:10:37 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1727453431; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Do7CElr9I5bGijlEum8rwu/bZ9VDhBIwAokvaugI6LaZ4D8+eVTqaSmvYTv9OUKzR1vaNjq0yHwSskCgSgAPyt4PM+W2ZbM4ra9oquRGBsBvtd78CD9ZX4sfJ9PHHxlIx9bN4od39yE0tPWVOEBDSuI02i+bVLcP6X8+cPXn9LU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1727453431;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=AEcTEaAjwdQrdRq6BBgrYhtKnEu7qedjqJtl7FSXSIY=; 
 b=RAevOOhXNqU2HFLoua46q5rJsD/KaxEWakljac3+QjqaH6GZs6CCrFUAtaWpqdi+UnnXAM9Fgn3RmsJipOuGS8nYHg3yC8vdRUnY4TRwErbfLEkAxF7nX5dc06w3ZrDNqDR0qazXzOfyv0GwDVJ/nCjlB/oz4QUA1FgNFShI3P4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1727453431; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=AEcTEaAjwdQrdRq6BBgrYhtKnEu7qedjqJtl7FSXSIY=;
 b=KksVxW2/UZe8+DbX9s7cm4GJC4oXDx+Xs+G1r++WJAjqGrmI7rOHSDOCabOYmsmn
 aB7nXuxLPX6fjLzVaNfCiZ2ODh5SKAjxlnLUj4JkGjCxVm2dEn+Y4Zbk7WsL0Mlh1Vt
 hlzowcDGgUeB/rp8+EeydKy+kP12NfQpDKQK6W+Y=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1727453430067472.54768415021965;
 Fri, 27 Sep 2024 09:10:30 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Fri, 27 Sep 2024 09:10:30 -0700 (PDT)
Date: Fri, 27 Sep 2024 20:10:30 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Message-ID: <192343f8128.f88faf5589009.2260919821284756363@zohomail.com>
In-Reply-To: <CAEaD8JOdJQOf3V1Xoa5FiP9CD=Y90HUwX2tRR4B7B4NLwsOGeA@mail.gmail.com>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <CAEaD8JOdJQOf3V1Xoa5FiP9CD=Y90HUwX2tRR4B7B4NLwsOGeA@mail.gmail.com>
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr080112278a0dffe1eb3e2006e1db09720000369c76e5c7311a2b1330c4a19aa3a9f2501e4c99b4534ae39d:zu080112276adc6c5866f11abb5274f1990000c954c3ed964e72ec65bdd0eb77451ac2a1e8241666c1b1eb58:rf0801122c2949f4047e3586d834fa5b1f0000a338666366ce9d95369002469e71e564bec83127c594dee9e37395dd3adb:ZohoMail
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

U28sIHdoYXQgYWJvdXQgbXkgcGF0Y2g/IEkgd2lsbCByZXBlYXQ6IG15IHBhdGNoIGRvZXNuJ3Qg
cmVtb3ZlIGFueSBleGlzdGluZyB1c2UgY2FzZXMgYW5kIGFkZHMgbmV3IHVzZSBjYXNlcy4gSXQg
ZW5hYmxlcyBkaXN0cm9zIHRvIGltcGxlbWVudCBzZWN1cmUgYm9vdCBpbiBncnViLW1raW1hZ2Uu
IEFzIEkgYWxyZWFkeSB0b2xkIHdpdGggZXhhbXBsZXMgaW4gbXkgZmlyc3QgbGV0dGVyLCBMaW51
eCBkaXN0cm9zIGFscmVhZHkgY29udmVyZ2VkIHRvICJFRkkiLCBub3QgImVmaSIuIEN1cnJlbnQg
c29sdXRpb24gYnkgRGViaWFuIGlzIG5vdCB0byB1c2UgZ3J1Yi1ta2ltYWdlLiBNeSBwYXRjaCB3
aWxsIGFsbG93IERlYmlhbiB0byB1c2UgZ3J1Yi1ta2ltYWdlCgotLQpBc2thciBTYWZpbgpodHRw
czovL3R5cGVzLnBsL0BzYWZpbmFza2FyCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
