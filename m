Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2DF0DCA0FED
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:11:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtR5-0007cs-UD; Tue, 09 Sep 2025 04:10:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtR2-0007bZ-Jc
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:40 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQx-0007nd-TW
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:38 -0400
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-61cd6089262so8445152a12.3
 for <grub-devel@gnu.org>; Tue, 09 Sep 2025 01:10:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757405433; x=1758010233; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vxXoctsHRmZoynDrZVIbLHRPlAT/lEQMGYIIGP2/TmI=;
 b=fhde0KIoPFjN5e7ypVEberPy2FGE4RoIvpcqr/dfnuIii4v6SsncUxpk2kZCXIF6Rh
 5pcldWkFX380AeeFMJaHnjhmTShCzSfcrfZq3bC6zqJojdQP50lddTONR8Y5G+wKxmJu
 nv3BJ6ozAJFPRMLSqVyd/KB4J88MkztrhcWJm2D3aIEb9ZQz6jlqe1hO6lkm+zPSvTqd
 gwG7/ELMbs+KrDOCWsXqRy9cKhnI1XK08S3Sm+76fd2a1UyjMyNCj2Eu8ezMpXoRvh6u
 CBvYPPOCVLceKnWAImflx+5XUpHACPYKvge9VtAudYDs8oX7+/9JOwMg4vr+gNTxIW9i
 A4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757405433; x=1758010233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vxXoctsHRmZoynDrZVIbLHRPlAT/lEQMGYIIGP2/TmI=;
 b=oLXRJMOKwXZgdCMshGiVSjjnWtP/p1CIw2Piyl//jKgKbW0VLQ4/4Z4M5HYrM90ZV5
 OeEKHB79wNKKBSX//lY4QzOgGg7C65Lje0GVkT5GpmhlnK7b5fvHoX1B/RXAhto8I+mF
 onMkHYlwAuuYZREs2TVvXyG3ncmu4T4rMfEo00EcBz1lQcV9deQcZJKRIozdWDqOaMFN
 ZeGrwBU/5xOEeeQ1cZ0OsW4x0qHT4ENYETT58EwmYtJEmXWoNJiM73XHJOHAY1xBkemC
 pZ929peli211y/plOV3rhlJnGjTS5jTmZTkNt/rmcpxDgnO/xRemnSPEnRvzsFLeAvM4
 ccug==
X-Gm-Message-State: AOJu0YxfZQQ/5qcgY1SFH/izNdRscuBHK4RBYNPKY34UkUyGdE+bfD/+
 +EL6j3LIExEgAOwzdVOI5YfU1ieATGVyRU+9MgewC8LoQiVBbsIQLSNOG094IpOMFXKXuKvnTTM
 FME0T
X-Gm-Gg: ASbGncs7mM9ByyYyMYCxcrUIVBE9sGn+1Ke4E5gfDA4HL8glmTAeCXUFN6HghOR3yUV
 Ut1JImcOBC4Q08WzMu6P7k1Sf6LmZ7ImRcOYWYygPqb6FNPZh1mkOD4uPLDw2dTpN6P2il7qhcn
 zvKfIdU1MNmFaYEcqYa556Vgn7LhUK7Es4pLmc1Sl6PinNPeSR5BB9R11TlP5TwVk/5xnCposg/
 PuuKROL2ikMpm9BEV+D+17X5Cimp6MPmlU4TE6+SExY0NMOMTJ3zigWxC4gIOiTKlusbmi/XqTf
 SPQQA2d8fZLiwNs8JZTVffUYthaura5H982q/dOPXKSmsd3x7ovhH2O0S738632PPCbiiX46miQ
 NCu6P3KAiwyuXBGuMyWaI6bLlvgM2d2X9gwux3vu49r/d/MaSyTk1
X-Google-Smtp-Source: AGHT+IE9jmiOBSvQuF9bRERrtJ9Al93ETORyko0CQ3rFHMeL1I3PHHBzAKv9U29ZSaboTLQPzcNNhg==
X-Received: by 2002:a17:907:e98b:b0:b04:1b90:8d81 with SMTP id
 a640c23a62f3a-b04b16c4ab0mr1035514766b.30.1757405433452; 
 Tue, 09 Sep 2025 01:10:33 -0700 (PDT)
Received: from localhost (111-240-135-247.dynamic-ip.hinet.net.
 [111.240.135.247]) by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b0432937d7esm1987526666b.17.2025.09.09.01.10.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Sep 2025 01:10:33 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 09/10] libgcrypt: Add hardware acceleration for gcry_sha512
Date: Tue,  9 Sep 2025 16:09:43 +0800
Message-ID: <20250909080944.30501-10-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250909080944.30501-1-glin@suse.com>
References: <20250909080944.30501-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=glin@suse.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RW5hYmxlIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgdGhlIGdjcnlfc2hhNTEyIG1vZHVsZSB3
aGVuIGJ1aWxkaW5nCmZvciB0aGUgeDg2XzY0IEVGSSB0YXJnZXQuCgpTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgICAg
ICAgICAgICAgICAgICAgICAgfCAgMSArCiAuLi4vMTZfYnVpbGRfc2hhNTEyX3g4Nl82NF9lZmlf
b3B0X2NvZGUucGF0Y2ggfCAzNSArKysrKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQs
IDM2IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1wYXRjaGVzLzE2X2J1aWxkX3NoYTUxMl94ODZfNjRfZWZpX29wdF9jb2RlLnBhdGNoCgpk
aWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtlZmlsZS5leHRy
YS1kaXN0CmluZGV4IGU4NTM5Zjc3Yi4uZTRiMWQ0NTU0IDEwMDY0NAotLS0gYS9jb25mL01ha2Vm
aWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBAIC01MCw2ICs1
MCw3IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMi1r
ZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtcGF0Y2hlcy8xM19hZGRfaHdmZWF0dXJlcy5wYXRjaAogRVhUUkFfRElTVCArPSBn
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzE0X2ZpeF9idWlsZF9zaGFleHQucGF0Y2gK
IEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xNV9idWlsZF9z
aGEyNTZfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzE2X2J1aWxkX3NoYTUxMl94ODZfNjRfZWZpX29wdF9jb2Rl
LnBhdGNoCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAw
MDEtbGlidGFzbjEtZGlzYWJsZS1jb2RlLW5vdC1uZWVkZWQtaW4tZ3J1Yi5wYXRjaAogRVhUUkFf
RElTVCArPSBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS1yZXBs
YWNlLXN0cmNhdC13aXRoLXN0cmNweS1pbi1fYXNuMV9zdHJfY2F0LnBhdGNoCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzE2X2J1aWxkX3NoYTUxMl94ODZfNjRf
ZWZpX29wdF9jb2RlLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xNl9i
dWlsZF9zaGE1MTJfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0
NAppbmRleCAwMDAwMDAwMDAuLjljZGRlODgzMAotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTZfYnVpbGRfc2hhNTEyX3g4Nl82NF9lZmlfb3B0X2Nv
ZGUucGF0Y2gKQEAgLTAsMCArMSwzNSBAQAorRnJvbSBmNjJjMmM3NTY1MjM3YmJmMDU5MjIwZTkw
ZDNmMWY4YzhkNmVlYmQ1IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+CitEYXRlOiBXZWQsIDMgU2VwIDIwMjUgMTY6MjY6NTUgKzA4MDAKK1N1
YmplY3Q6IFtQQVRDSCA0LzRdIGxpYmdjcnlwdDogQWRkIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBm
b3IgZ2NyeV9zaGE1MTIKKworRW5hYmxlIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgdGhlIGdj
cnlfc2hhNTEyIG1vZHVsZSB3aGVuIGJ1aWxkaW5nCitmb3IgdGhlIHg4Nl82NCBFRkkgdGFyZ2V0
LgorCitTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWIt
Y29yZS9NYWtlZmlsZS5nY3J5LmRlZiB8IDcgKysrKysrLQorIDEgZmlsZSBjaGFuZ2VkLCA2IGlu
c2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKKworZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtl
ZmlsZS5nY3J5LmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5nY3J5LmRlZgoraW5kZXggYWMxZDlh
MDg4Li42NGVhNWVlMjQgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuZ2NyeS5kZWYK
KysrKyBiL2dydWItY29yZS9NYWtlZmlsZS5nY3J5LmRlZgorQEAgLTE4Niw4ICsxODYsMTMgQEAg
bW9kdWxlID0geworICAgbmFtZSA9IGdjcnlfc2hhNTEyOworICAgY29tbW9uID0gbGliL2xpYmdj
cnlwdC1ncnViL2NpcGhlci9zaGE1MTIuYzsKKyAgIGNvbW1vbiA9IGxpYi9saWJnY3J5cHQtZ3J1
Yi9jaXBoZXIvaGFzaC1jb21tb24uYzsKKysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdy
dWIvY2lwaGVyL3NoYTUxMi1zc3NlMy1hbWQ2NC5TOworKyAgeDg2XzY0X2VmaSA9IGxpYi9saWJn
Y3J5cHQtZ3J1Yi9jaXBoZXIvc2hhNTEyLWF2eC1hbWQ2NC5TOworKyAgeDg2XzY0X2VmaSA9IGxp
Yi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhNTEyLWF2eDItYm1pMi1hbWQ2NC5TOworKyAgeDg2
XzY0X2VmaSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhNTEyLWF2eDUxMi1hbWQ2NC5T
OworKworICAgY2ZsYWdzID0gJyQoQ0ZMQUdTX0dDUlkpIC1Xbm8tY2FzdC1hbGlnbic7CistICBj
cHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkpJzsKKysgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1Nf
R0NSWSkgLURVU0VfU0hBNTEyICQoQ1BQRkxBR1NfR0NSWV9BU00pJzsKKyB9OworIAorIG1vZHVs
ZSA9IHsKKy0tIAorMi41MS4wCisKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
