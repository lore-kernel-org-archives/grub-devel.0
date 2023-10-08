Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A352E95A67
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 13:57:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUHC-0003An-LQ; Sun, 08 Oct 2023 09:56:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUH8-0003AS-Pv
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:56:54 -0400
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUH6-00016k-VY
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:56:54 -0400
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-564b6276941so2751365a12.3
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 06:56:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773411; x=1697378211; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Sio2UK0fLHKK7r7AXralYunkc7ucpK78SkrXC9lcRss=;
 b=cGx8GxIxFDr2yH5svwXmEXrJtMF0OThQgEWXaq9M5zd9iKKWv1dMy9K70onEZVdzTE
 MonDeolk/w+4qcL/gxesCfTamoDMGdB5i8zDS2BLRfPNfYkQkqbUel5b1IHvL7+Xe7WN
 Tg2iak9wzNrfdruspmTPIW37aWmFWFFYfarpCTAqiAfZVb1SaXMwncc3FIPGZL97krhn
 FIz88Abd/EzeWEV+gjBAEmgUjdDnM9vFPXWt+Nl1xRmT82GxgOxRFjfz5CifMrDqk9xb
 A36o9gEsvPCQ0r/jUo0jKJ1EXCflnxG464jBkgEoxtGV11j/JzzPCHXcZY5ACSvclGHM
 EsnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773411; x=1697378211;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Sio2UK0fLHKK7r7AXralYunkc7ucpK78SkrXC9lcRss=;
 b=KDbwniZtFIm+1QJk/2bnepMYEqZji9p7hMvOIFCh7l/2LV6IyMaBhkppTuTNMtE1Uy
 N937LSrJuM90VMXFIZ+0fcJ6ikqLYPEu9olYZuCTWoS65XhsaOvWYlrQA+R7rldlXWUk
 BAJ49WHqskj+1dU/UuZ/Ec+hDvFy4U59/oiq0BLM0Iv68YvwoEGpWUaqCq1qC9tOE5/q
 NC63aHqqhtSn25WMbPUXOPghGiN30p3VdJiuRc2ZhFfZ1dX++0112fePnQzqttxCoJrd
 XODW8Rdf77pIuCg7Vt/T1+6v9/lCm2+4sHaiaHxJfxfcbFibpqPJg2HlZk4rfLNK6bkI
 yjRg==
X-Gm-Message-State: AOJu0YxxbO1N/fHHZ7J9vKcGZVJ/TK40wgQR6/izTPe5bRXafZWE2SkH
 hrxbA6nfUZEzJZ8qCzFLsRjXetBFlrStueIoH+mRm5k9F+uIuA==
X-Google-Smtp-Source: AGHT+IFvSyZX3ULToGtm8ZnH/0tyahCVEWSlAwKY1XGe3lsM3HwlW2Y6WZOP0OBMVFReuZCie7wNOLyVfKJoof+86iQ=
X-Received: by 2002:a17:90a:ba87:b0:268:b682:23de with SMTP id
 t7-20020a17090aba8700b00268b68223demr13199532pjr.28.1696773411241; Sun, 08
 Oct 2023 06:56:51 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:56:38 +0200
Message-ID: <CAEaD8JOuRF9+8rmkCy8OLLHW9nRbhnM=ZFfsJSKbAjyg65FMMg@mail.gmail.com>
Subject: [PATCH 02/13] diskfilter: Remove unused variable
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000712a33060734d89c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000712a33060734d89c
Content-Type: multipart/alternative; boundary="000000000000712a30060734d89a"

--000000000000712a30060734d89a
Content-Type: text/plain; charset="UTF-8"



--000000000000712a30060734d89a
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000712a30060734d89a--

--000000000000712a33060734d89c
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0002-diskfilter-Remove-unused-variable.patch"
Content-Disposition: attachment; 
	filename="0002-diskfilter-Remove-unused-variable.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f935725c956c3711>
X-Attachment-Id: 18b0f935725c956c3711

RnJvbSBkNDNjMDBhODdkY2RhZGVkN2I2MWY3YjQ0ZGY2YmRmNGQ1NjEwZDUzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAwMjozMjo1NSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDIvMTNdIGRpc2tmaWx0ZXI6IFJlbW92ZSB1bnVzZWQgdmFyaWFibGUKCi0tLQogZ3J1Yi1jb3Jl
L2Rpc2svZGlza2ZpbHRlci5jIHwgNCArLS0tCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRl
ci5jIGIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCmluZGV4IDYxYTMxMWVmZC4uMjFlMjM5
NTExIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKKysrIGIvZ3J1Yi1j
b3JlL2Rpc2svZGlza2ZpbHRlci5jCkBAIC03MjAsNyArNzIwLDcgQEAgcmVhZF9zZWdtZW50IChz
dHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX3NlZ21lbnQgKnNlZywgZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0
b3IsCiAgICAgY2FzZSBHUlVCX0RJU0tGSUxURVJfUkFJRDY6CiAgICAgICB7CiAJZ3J1Yl9kaXNr
X2FkZHJfdCByZWFkX3NlY3RvcjsKLQlncnViX3VpbnQ2NF90IGIsIHAsIG4sIGRpc2tuciwgZTsK
KwlncnViX3VpbnQ2NF90IGIsIHAsIG4sIGRpc2tucjsKIAogCS8qIG4gPSAxIGZvciBsZXZlbCA0
IGFuZCA1LCAyIGZvciBsZXZlbCA2LiAgKi8KIAluID0gc2VnLT50eXBlIC8gMzsKQEAgLTc3MCw3
ICs3NzAsNiBAQCByZWFkX3NlZ21lbnQgKHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfc2VnbWVudCAq
c2VnLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKIAkgICAgaWYgKHJlYWRfc2l6ZSA+IHNpemUp
CiAJICAgICAgcmVhZF9zaXplID0gc2l6ZTsKIAotCSAgICBlID0gMDsKIAkgICAgLyogUmVzZXQg
cmVhZCBlcnJvci4gICovCiAJICAgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX1JFQURfRVJS
T1IKIAkJfHwgZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9VTktOT1dOX0RFVklDRSkKQEAgLTc4NCw3
ICs3ODMsNiBAQCByZWFkX3NlZ21lbnQgKHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfc2VnbWVudCAq
c2VnLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKIAkgICAgaWYgKChlcnIpICYmIChlcnIgIT0g
R1JVQl9FUlJfUkVBRF9FUlJPUgogCQkJICAmJiBlcnIgIT0gR1JVQl9FUlJfVU5LTk9XTl9ERVZJ
Q0UpKQogCSAgICAgIHJldHVybiBlcnI7Ci0JICAgIGUrKzsKIAogCSAgICBpZiAoZXJyKQogCSAg
ICAgIHsKLS0gCjIuNDIuMAoK
--000000000000712a33060734d89c
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000712a33060734d89c--

