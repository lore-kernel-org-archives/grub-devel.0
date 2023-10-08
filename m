Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D3BBE95A67
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:13:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUWr-0000Wg-Ei; Sun, 08 Oct 2023 10:13:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUWo-0000WM-8N
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:13:06 -0400
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUWl-0004UK-CZ
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:13:04 -0400
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-517ab9a4a13so2761896a12.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:13:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696774382; x=1697379182; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ozMTntg1S0HDTz00X3MBTQeUx+/yHSp76zs+4RSWoMg=;
 b=EyoxBRu2u4CtEyy6r1bqFMNAcM9WBZ9WGNpZufo+89UfArr9Te7FCBUf00FYJu33Fx
 XWR0OZajxWbbeMcQFtmz7awJrGO/I5w8H1xZ2le5fBxKZydRgokyKMrDm/GfLVwsFb5j
 yNO/40jsJcdMocGKuMLKvSPlX7KbAhyOO2a7x4uInialvVJHh8lVqVkdE+A50dWIEtDj
 HE8IoYTiEWlXpF1XIta7u7AZ0hg/PhGSn3RSzThx5/5zL8hMAyfddMGwilq1oTGqQrxj
 FfmjBd1btTVhnqz2rPrxzkqO1lz5fSKcY9/0DZ+YzG2stuLNehBm30e2qar3ysRZk8Bx
 4nZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696774382; x=1697379182;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ozMTntg1S0HDTz00X3MBTQeUx+/yHSp76zs+4RSWoMg=;
 b=eO1+jVQJliQmztwQe7XoF3WyUZWA2HxTZZbPVIBh4qh4m+Xbc9rpkm35fv0NB1qgrw
 I/CzznETsxfWHOrmvYXVcVGa8i5YWe94UaYQK6/wc3IQ/XgqgBLygq9NFdP6odCYdf2v
 72CeGmaqEFyMiKzQGCbv5RLVQK0w8cGvaa9ox2rEkr3OytuDGbLnJNMBCbVRU+nQhsjW
 d/yVAkvw64PtiOW9s+YSbiip7UqAQj/xLdkk/Mb6JKZ/1fMkXTimbSKjQ+lYOj6tqSBn
 HhvwHQ1JIG5UIp5PV9ItYfCuI6f2RiaIQn8clewP1vomBTtdvRGzFbVXjZgyNW5nxIbp
 tnWQ==
X-Gm-Message-State: AOJu0YyBZgWiviSbOvNEg5QZ5phRmpg2MUh/pAFRfa/nuE0ugKG8Cr7P
 Y3U4msv5N4rqZXsRXS5nX+tFPU8lpNdoX0gkSYQ+Cv4vz/dIXQ==
X-Google-Smtp-Source: AGHT+IGkRDiVHm2p33OjySzX2xtvJ0RiB1uP/ckC/fGhp52w8wuLUd86EZV+y38DG9Qpd8GEF6DwliUPnH7UfkMPTyY=
X-Received: by 2002:a05:6a21:778c:b0:16c:bb5b:ec85 with SMTP id
 bd12-20020a056a21778c00b0016cbb5bec85mr5734151pzc.55.1696774381606; Sun, 08
 Oct 2023 07:13:01 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:12:48 +0200
Message-ID: <CAEaD8JMfnnmJ=ZL0ZCcrkt2H70zwjGT8Rq4+M+A+AxuWtU++uQ@mail.gmail.com>
Subject: [PATCH 3/4] loader/xen: Add --noescape option.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000047b1410607351254"
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x52e.google.com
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

--00000000000047b1410607351254
Content-Type: multipart/alternative; boundary="00000000000047b1400607351252"

--00000000000047b1400607351252
Content-Type: text/plain; charset="UTF-8"



--00000000000047b1400607351252
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--00000000000047b1400607351252--

--00000000000047b1410607351254
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0003-loader-xen-Add-noescape-option.patch"
Content-Disposition: attachment; 
	filename="0003-loader-xen-Add-noescape-option.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0fa227b7b27863521>
X-Attachment-Id: 18b0fa227b7b27863521

RnJvbSBjYjg5ZWUxN2EwOWMzNGViNjA0ZTNiMjU0M2IxMDRmYWMyNWQyZmE4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAxOSBKdWwgMjAyMyAxNToyNjo0MSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
My80XSBsb2FkZXIveGVuOiBBZGQgLS1ub2VzY2FwZSBvcHRpb24uCgotLS0KIGdydWItY29yZS9s
b2FkZXIvaTM4Ni94ZW4uYyB8IDQzICsrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0t
LS0KIDEgZmlsZSBjaGFuZ2VkLCAzMiBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYveGVuLmMgYi9ncnViLWNvcmUvbG9hZGVy
L2kzODYveGVuLmMKaW5kZXggZDI0ZWYxNTFiLi4xMmQ5MjAyOTQgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9sb2FkZXIvaTM4Ni94ZW4uYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYveGVuLmMK
QEAgLTYzOCw2ICs2MzgsMTQgQEAgZ3J1Yl9jbWRfeGVuIChncnViX2NvbW1hbmRfdCBjbWQgX19h
dHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICBncnViX2FkZHJfdCBrZXJuX3N0YXJ0OwogICBncnVi
X2FkZHJfdCBrZXJuX2VuZDsKICAgZ3J1Yl9zaXplX3Qgc3o7CisgIGludCBub19lc2NhcGUgPSAw
OworCisgIGlmIChhcmdjICE9IDAgJiYgZ3J1Yl9zdHJjbXAgKGFyZ3ZbMF0sICItLW5vZXNjYXBl
IikgPT0gMCkKKyAgICB7CisgICAgICBhcmdjLS07CisgICAgICBhcmd2Kys7CisgICAgICBub19l
c2NhcGUgPSAxOworICAgIH0KIAogICBpZiAoYXJnYyA9PSAwKQogICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJmaWxlbmFtZSBleHBlY3RlZCIpKTsKQEAg
LTY1MCw3ICs2NTgsNyBAQCBncnViX2NtZF94ZW4gKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJp
YnV0ZV9fICgodW51c2VkKSksCiAgIGVyciA9IGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChh
cmdjIC0gMSwgYXJndiArIDEsCiAJCQkJICAgIChjaGFyICopIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0
LmNtZF9saW5lLAogCQkJCSAgICBzaXplb2YgKHhlbl9zdGF0ZS5uZXh0X3N0YXJ0LmNtZF9saW5l
KSAtIDEsCi0JCQkJICAgIEdSVUJfVkVSSUZZX0tFUk5FTF9DTURMSU5FLCAwKTsKKwkJCQkgICAg
R1JVQl9WRVJJRllfS0VSTkVMX0NNRExJTkUsIG5vX2VzY2FwZSk7CiAgIGlmIChlcnIpCiAgICAg
cmV0dXJuIGVycjsKIApAQCAtODQ1LDE3ICs4NTMsMzAgQEAgZ3J1Yl9jbWRfbW9kdWxlIChncnVi
X2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICBncnViX3JlbG9jYXRv
cl9jaHVua190IGNoOwogICBncnViX3NpemVfdCBjbWRsaW5lX2xlbjsKICAgaW50IG5vdW56aXAg
PSAwOworICBpbnQgb3B0aW9uX2ZvdW5kID0gMDsKKyAgaW50IG5vX2VzY2FwZSA9IDA7CiAgIGdy
dWJfZmlsZV90IGZpbGU7CiAKLSAgaWYgKGFyZ2MgPT0gMCkKLSAgICByZXR1cm4gZ3J1Yl9lcnJv
ciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygiZmlsZW5hbWUgZXhwZWN0ZWQiKSk7Ci0KLSAg
aWYgKGdydWJfc3RyY21wIChhcmd2WzBdLCAiLS1ub3VuemlwIikgPT0gMCkKKyAgZG8KICAgICB7
Ci0gICAgICBhcmd2Kys7Ci0gICAgICBhcmdjLS07Ci0gICAgICBub3VuemlwID0gMTsKLSAgICB9
CisgICAgICBvcHRpb25fZm91bmQgPSAwOworCisgICAgICBpZiAoYXJnYyAhPSAwICYmIGdydWJf
c3RyY21wIChhcmd2WzBdLCAiLS1ub3VuemlwIikgPT0gMCkKKwl7CisJICBhcmdjLS07CisJICBh
cmd2Kys7CisJICBvcHRpb25fZm91bmQgPSAxOworCSAgbm91bnppcCA9IDE7CisJfQorCisgICAg
ICBpZiAoYXJnYyAhPSAwICYmIGdydWJfc3RyY21wIChhcmd2WzBdLCAiLS1ub2VzY2FwZSIpID09
IDApCisJeworCSAgYXJnYy0tOworCSAgYXJndisrOworCSAgb3B0aW9uX2ZvdW5kID0gMTsKKwkg
IG5vX2VzY2FwZSA9IDE7CisJfQorICAgIH0gd2hpbGUgKG9wdGlvbl9mb3VuZCk7CiAKICAgaWYg
KGFyZ2MgPT0gMCkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5U
LCBOXygiZmlsZW5hbWUgZXhwZWN0ZWQiKSk7CkBAIC05MTAsNyArOTMxLDcgQEAgZ3J1Yl9jbWRf
bW9kdWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAg
IHJldHVybiBncnViX2Vycm5vOwogICBzaXplID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUpOwogCi0g
IGNtZGxpbmVfbGVuID0gZ3J1Yl9sb2FkZXJfY21kbGluZV9zaXplIChhcmdjIC0gMSwgYXJndiAr
IDEsIDApOworICBjbWRsaW5lX2xlbiA9IGdydWJfbG9hZGVyX2NtZGxpbmVfc2l6ZSAoYXJnYyAt
IDEsIGFyZ3YgKyAxLCBub19lc2NhcGUpOwogCiAgIGVyciA9IGdydWJfcmVsb2NhdG9yX2FsbG9j
X2NodW5rX2FkZHIgKHhlbl9zdGF0ZS5yZWxvY2F0b3IsICZjaCwKIAkJCQkJIHhlbl9zdGF0ZS5t
YXhfYWRkciwgY21kbGluZV9sZW4pOwpAQCAtOTE5LDcgKzk0MCw3IEBAIGdydWJfY21kX21vZHVs
ZSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAogICBlcnIg
PSBncnViX2NyZWF0ZV9sb2FkZXJfY21kbGluZSAoYXJnYyAtIDEsIGFyZ3YgKyAxLAogCQkJCSAg
ICBnZXRfdmlydHVhbF9jdXJyZW50X2FkZHJlc3MgKGNoKSwgY21kbGluZV9sZW4sCi0JCQkJICAg
IEdSVUJfVkVSSUZZX01PRFVMRV9DTURMSU5FLCAwKTsKKwkJCQkgICAgR1JVQl9WRVJJRllfTU9E
VUxFX0NNRExJTkUsIG5vX2VzY2FwZSk7CiAgIGlmIChlcnIpCiAgICAgZ290byBmYWlsOwogCi0t
IAoyLjQyLjAKCg==
--00000000000047b1410607351254
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000047b1410607351254--

