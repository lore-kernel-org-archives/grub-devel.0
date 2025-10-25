Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4683DCCD1BF
	for <grub-devel@archiver.kernel.org>; Sat, 25 Oct 2025 15:55:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCgai-0006j4-Vj; Sat, 25 Oct 2025 11:54:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgag-0006iB-9T
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:54:02 -0400
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgae-00018j-KI
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:54:02 -0400
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-4e89ac45e61so31088971cf.2
 for <grub-devel@gnu.org>; Sat, 25 Oct 2025 08:54:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761407639; x=1762012439; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1+B4NbdHNqpzh22Yk/cTZ8R3gvrcec6ZSEkT16O8mv8=;
 b=nozp/FxCEtnBA7DkGMnOXcZnbT1k7Q2zXRaZh03kuZxItZfeYdhmzvrJ1qUroZtADX
 aTHMXSoAUg7J9JQt1cSV25Lu9BXf+ThhRY4d9xm/EjmThSOwIjkkHagpSbmAUpc2ndRq
 QZGfpCxFc9e5nWzn21gMd4QX+ne8ZQCXIoAA7j+5PJJDrXAB7mH42aWaouytJvCExx6z
 zLS41dNejroeQAFKp8mvFjE30eW/76CGNUBFWta7LyQXCWt8m/xwySnPTrJx/gDYlYrT
 lBTT+sGpcJFAsCgbrTUA7HcJteO8vzewI8fts5tPW5PDzYL3RS4lY4qFarXzn41Fq7oB
 5XHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761407639; x=1762012439;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1+B4NbdHNqpzh22Yk/cTZ8R3gvrcec6ZSEkT16O8mv8=;
 b=mKsJH3Ezor42H8GiOKf0jqDKE1FAlIMN0hFl1e0nz0Jmso6LBIdx1ivk5Vf53M2wDc
 /6cW1NidmID3W1AQ2JUlGYMYMQvxclPrsDNOVDnNLSgILkcjyUGvglscQnRS2S5sHYUh
 Ef4HIve2mo5BmcOLO2rmz+JIrYwH8/krXGnD4SbADYjJy5tt/ytnKolmd+1YPQBe6lMI
 YstcxGzYifN79sC9PQiaFcQ5lFHWR2Em3myYctJeY+aYyr1WeBFUp9gOXXBfwJxFuy54
 Trn96szZSB4BNfKYAU4TDhykRjO7ghAWsXj0hr2+sq4Qq3P1K/0G5XeKacVkq8+0Fwjc
 +qKg==
X-Gm-Message-State: AOJu0YwNsN2LQcAHcUqDGTJDVUQIi03It1Fwjyav7NY28aJUUWHvLM6V
 lAoOgwpQha1rNSP+xNYyTwFQ0/24r9iueOVUGqZsQhXGlzFx9jUFP+7PF0FUamJE
X-Gm-Gg: ASbGnctLA73Mba/+sBkpYZbENUia+gsAJUJDXlH6aEKxN2gpFpQkKnH1L3noR5XRfie
 9Sp/FwKl9GQVU9NO22Jpcz9ZjNqKewBMHniruWYcDr62Wse85sEEEkGqFJboQ/30KcEtUkSpN4R
 0GZBxzLIBeWN/ECBuSUcJiyOYgPqhEbvkuSW6k7azaH8O0HHMOeZA8ITSSolN08xXReOa8Upz7b
 rJb8w0r8MJt35PCZe5yXxhMxxHyEDuSoqow734CYGQqs+xGSM+qIWqQZU25bxkMfwS40sEWEh/x
 zuPjwYZQ0lE3ov7kBxV0wsISUM4LpvuqqmL1REg7KC1IzzB6E48uhB5BC6LZ+CDDSXYRl3WtPI2
 VmonDp20H7M37RxUFCk3hVqKvOtrqMWao4RwnCJ9uuWRRVloHorbfUQ+nvEYCx6qvx//IlUzbwz
 XNTO0lubuP/GJIqfUbsV1Q+2Ji4DLEbxl4Q6BocY3WfUOaUBH0/pzLIIraZDWn5St/pngEC3V0T
 yx3h8GdSjM/qcBo88n2
X-Google-Smtp-Source: AGHT+IGUwrutMn6taTF/g5r7dLycz6SYbXaL6QhaAt/akL82p10yyToQZ9hDxjwbAWNgb6jUYBBZCw==
X-Received: by 2002:a05:622a:553:b0:4e8:a442:d6b3 with SMTP id
 d75a77b69052e-4eb8109ddd7mr113462721cf.37.1761407638848; 
 Sat, 25 Oct 2025 08:53:58 -0700 (PDT)
Received: from andrew-HP-EliteBook-845-G8-Notebook-PC.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-87fc48f7323sm15796926d6.29.2025.10.25.08.53.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 25 Oct 2025 08:53:57 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 4/4] loader/efi/linux: Fix Compile Error With Clang
Date: Sat, 25 Oct 2025 10:53:40 -0500
Message-ID: <20251025155340.578883-5-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251025155340.578883-1-adhamilt@gmail.com>
References: <20251025155340.578883-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x82d.google.com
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

Q2xhbmcgd2lsbCBwcm9kdWNlIGEgd2FybmluZyAod2hpY2ggaXMgdHJlYXRlZCBhcwphbiBlcnJv
cikgdGhhdCAidmVuZG9yX2RlZmluZWRfZGF0YSIgaXMgdW5pbml0aWFsaXplZC4KVGhpcyBpcyBh
ICJ6ZXJvIGxlbmd0aCIgYXJyYXkgbWVtYmVyIG9mIHRoaXMgc3RydWN0LgpBZGQgY29uZGl0aW9u
YWwgY29tcGlsZSBwcmFnbWEgdG8gYWxsb3cgdGhpcyB0bwpjb21waWxlIHdpdGggQ2xhbmcuCgpT
aWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBn
cnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgOCArKysrKysrKwogMSBmaWxlIGNoYW5nZWQs
IDggaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4
LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDRmNTU4OTg2Mi4uZGVkNTA3
Y2Q1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTU1LDYgKzU1LDE0IEBAIHN0YXRpYyBib29sIGlu
aXRyZF91c2VfbG9hZGZpbGUyID0gZmFsc2U7CiBzdGF0aWMgZ3J1Yl9ndWlkX3QgbG9hZF9maWxl
Ml9ndWlkID0gR1JVQl9FRklfTE9BRF9GSUxFMl9QUk9UT0NPTF9HVUlEOwogc3RhdGljIGdydWJf
Z3VpZF90IGRldmljZV9wYXRoX2d1aWQgPSBHUlVCX0VGSV9ERVZJQ0VfUEFUSF9HVUlEOwogCisv
KgorICogQ2xhbmcgd2lsbCBwcm9kdWNlIGEgd2FybmluZyBmb3IgbWlzc2luZyBpbml0aWFsaXpl
ciBmb3IgdGhlCisgKiB6ZXJvLWxlbmd0aCBhcnJheSAidmVuZG9yX2RlZmluZWRfZGF0YSIgaW5z
aWRlIHRoaXMgc3RydWN0dXJlLgorICogU3VwcHJlc3MgdGhpcyB3YXJuaW5nIHdoaWNoIGlzIHRy
ZWF0ZWQgYXMgYW4gZXJyb3IuCisgKi8KKyNpZmRlZiBfX2NsYW5nX18KKyNwcmFnbWEgR0NDIGRp
YWdub3N0aWMgaWdub3JlZCAiLVdtaXNzaW5nLWZpZWxkLWluaXRpYWxpemVycyIKKyNlbmRpZgog
c3RhdGljIGluaXRyZF9tZWRpYV9kZXZpY2VfcGF0aF90IGluaXRyZF9sZjJfZGV2aWNlX3BhdGgg
PSB7CiAgIHsKICAgICB7Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
