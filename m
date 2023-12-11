Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C557C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:39:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWCc-0003aV-5b; Sun, 10 Dec 2023 21:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWCa-0003aG-96
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:39:24 -0500
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWCY-0005X6-Of
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:39:24 -0500
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-58d956c8c38so2397347eaf.2
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262361; x=1702867161; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=dHD76GQVGhd3APNJG/eiKoSPyM8W7qLcvnGotem5S80=;
 b=Qu9Yzj5cbrrh5d1nCid9UjR98wsPGsKzRc/oTaOF4idNRivg396CPCNL9QM0cRFm6o
 PZbpQDjams0d4c4arkMpM81D0FbNwcjYnIRhlmmj0cexnLJ/wf4FXCXEGVWllsxMiXir
 fTZw10icStqvKSdOLwvgXARldo2sfOUpooHxiaG5b8J0wzmN9l0Q1yRYp9stTFlXmuW0
 dAr1u00pBDoHeRZVqa5jlv8oejrVGVLdl7L1HSKpiIcpyDPwoXkhj4azhL+l1B27Dycr
 DVVc/+HwSe569uTYNMJNl9XCej0i6msHxmZp07lcwy9sz9h31VIe9VnWUb/CPv507LWF
 3Zhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262361; x=1702867161;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=dHD76GQVGhd3APNJG/eiKoSPyM8W7qLcvnGotem5S80=;
 b=Z2hyzhrKAqkkBZdNlDdkhnsmh4Vl71ZJv6bccxogUHBO76br39jO6x07wT4cKXFRSg
 i+TgX160URzdE/yW8aMzNyySPIaWszjLX0uZXcPB5dOPRn+ZkdM4YBcS6LlCrloWlVhD
 wXPok6k5s3CWnfXhQrbP1ZLV51MoVFCIW2Ah5QYDkEdcdJ3qpioZFRgFF51j3CPaUxlm
 C4130N+vp2cYr4k6qVLtotpSHBtC+OTVzfYGhC2bcvOpxhSLr6ABED9CUYtiSNjvoyTm
 0q7QXSdM9+frfdQj4hpFA8QzTkXxIPElbjHyl2oSOckeaZVgE7NoTEW7syfYv5O1q1Si
 unwQ==
X-Gm-Message-State: AOJu0YzaH2cg6ebLUsprlYkvxO4WAJlwtDyVdzYt0Nj4W8KAenGDzsRF
 ZOF9uEGhI9TYzGmSKEykainGljAYKmA16tdYBiPT3tVvD9BFihCQ
X-Google-Smtp-Source: AGHT+IFutam+8QmGfO0S8dn+9uTYL6pKdjAhB/gdKF/621XoyQ+dPfiNVcAagkv6NOlvFYj0vJHA5XBi92MAerzqYC0=
X-Received: by 2002:a05:6359:71cd:b0:170:5743:e9a7 with SMTP id
 uf13-20020a05635971cd00b001705743e9a7mr2881170rwb.58.1702262360660; Sun, 10
 Dec 2023 18:39:20 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:39:08 +0100
Message-ID: <CAEaD8JN5ChgRrnMzDXUWK_=-A38TJe8rHLovUvrgR6=mP1WpAA@mail.gmail.com>
Subject: [PATCH 03/14] diskfilter: Remove unused variable
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000532fbc060c32d7ab"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c30;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc30.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000532fbc060c32d7ab
Content-Type: text/plain; charset="UTF-8"

Variable e is set but never used. We can just remove it now.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--000000000000532fbc060c32d7ab
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0003-diskfilter-Remove-unused-variable.patch"
Content-Disposition: attachment; 
	filename="0003-diskfilter-Remove-unused-variable.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b1rzc0>
X-Attachment-Id: f_lq0b1rzc0

RnJvbSAyYzI0YzI0N2Q4MWRlMzBhYTI4ZTY3MWRhMWFjNmE3NTg3YzJmNTRlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAwMjozMjo1NSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDMvMTRdIGRpc2tmaWx0ZXI6IFJlbW92ZSB1bnVzZWQgdmFyaWFibGUKClZhcmlhYmxlIGUgaXMg
c2V0IGJ1dCBuZXZlciB1c2VkLiBXZSBjYW4ganVzdCByZW1vdmUgaXQgbm93LgoKU2lnbmVkLW9m
Zi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2Rpc2svZGlza2ZpbHRlci5jIHwgNCArLS0tCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2Zp
bHRlci5jIGIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCmluZGV4IDYxYTMxMWVmZC4uMjFl
MjM5NTExIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKKysrIGIvZ3J1
Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCkBAIC03MjAsNyArNzIwLDcgQEAgcmVhZF9zZWdtZW50
IChzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX3NlZ21lbnQgKnNlZywgZ3J1Yl9kaXNrX2FkZHJfdCBz
ZWN0b3IsCiAgICAgY2FzZSBHUlVCX0RJU0tGSUxURVJfUkFJRDY6CiAgICAgICB7CiAJZ3J1Yl9k
aXNrX2FkZHJfdCByZWFkX3NlY3RvcjsKLQlncnViX3VpbnQ2NF90IGIsIHAsIG4sIGRpc2tuciwg
ZTsKKwlncnViX3VpbnQ2NF90IGIsIHAsIG4sIGRpc2tucjsKIAogCS8qIG4gPSAxIGZvciBsZXZl
bCA0IGFuZCA1LCAyIGZvciBsZXZlbCA2LiAgKi8KIAluID0gc2VnLT50eXBlIC8gMzsKQEAgLTc3
MCw3ICs3NzAsNiBAQCByZWFkX3NlZ21lbnQgKHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfc2VnbWVu
dCAqc2VnLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKIAkgICAgaWYgKHJlYWRfc2l6ZSA+IHNp
emUpCiAJICAgICAgcmVhZF9zaXplID0gc2l6ZTsKIAotCSAgICBlID0gMDsKIAkgICAgLyogUmVz
ZXQgcmVhZCBlcnJvci4gICovCiAJICAgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX1JFQURf
RVJST1IKIAkJfHwgZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9VTktOT1dOX0RFVklDRSkKQEAgLTc4
NCw3ICs3ODMsNiBAQCByZWFkX3NlZ21lbnQgKHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfc2VnbWVu
dCAqc2VnLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKIAkgICAgaWYgKChlcnIpICYmIChlcnIg
IT0gR1JVQl9FUlJfUkVBRF9FUlJPUgogCQkJICAmJiBlcnIgIT0gR1JVQl9FUlJfVU5LTk9XTl9E
RVZJQ0UpKQogCSAgICAgIHJldHVybiBlcnI7Ci0JICAgIGUrKzsKIAogCSAgICBpZiAoZXJyKQog
CSAgICAgIHsKLS0gCjIuMzkuMgoK
--000000000000532fbc060c32d7ab
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000532fbc060c32d7ab--

