Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C1D8EE4983
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:42:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJr1-0002Pn-Dk; Wed, 11 Sep 2024 05:41:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqz-0002Di-0G
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:37 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqw-0006RO-RF
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:36 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2f75c56f16aso22063081fa.0
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:41:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047692; x=1726652492; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=pC1tWVZZCkXwbU+NwlDzHzSvKoHTsGiwDeOpSpjNX94=;
 b=S6JO1efgnW9kiXJNkXWl6JF9TW0LZpeqAuh3vAdIgnEAnuyMHxwzWldsDLrIzNcJIt
 pl9Zutl8A6uPXLhlD8Axmu8uDyC66+xwDxJwnG2w/uc5E5V3NaLIUAbPd0w/zS+2feLO
 qeaeOJ7HDCuO3/SAVTJSWpvNjzH1qaMK4tEewhqUMdYDVz5QebFkLwtHsUy7jThbZcBA
 AfdTc2ve5sAVw/3FB5vIcKdkSQE6/B7RLvkYJ45qEYQV9X5dz2FBDVmhv/cbk59xJIa+
 SE6ARsHeweg3C12dPjiOlyz0QH9uQMlW00EDu/AJEbxY0iv4TW9DWLdsh1uF9BAHkTb3
 I/ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047692; x=1726652492;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pC1tWVZZCkXwbU+NwlDzHzSvKoHTsGiwDeOpSpjNX94=;
 b=lPeoQhKk/6/pIz7jgrXvMQ5ktaHNzDo113KEhNzCedNUvM6lmrw8iEVq8W1XPTSMsK
 o2j9kbRTYIULe9vvMxTSO2/KUjcc8xp/y2Pl5j9jDI5gaA7IHZceV2U8PicZioU+nHNJ
 7OgsLex3pThjSdnzMoDTd3/VY01M5htlq1EnIASIs56pzuKSUBji82y5e3itp5wMRZhJ
 mHxr1UlVjXs52i7HMIu5BzPXqp8X34zpz56500/9iv5SwIt2q4OYSkkRm+wK9twpbCNa
 sOSNDvxpyDr8duxaFw3Gs4+9ewBKbXz5JuAPTbyWJYKReL4+U3NmjckmEzex1KlAdf8U
 gUoA==
X-Gm-Message-State: AOJu0YwyPNTQTns8a40NVxy6u69mDsKHyd3U+KQYLKqjVWqfvJGSisWV
 gKdJ0fSH6NC1YGzO68ZBnyfVQiHu/ztPu20/0tyblBSeCIbC/s5TrFXVJg==
X-Google-Smtp-Source: AGHT+IG2/GGkoxthbjDjpD/z9mUrYhuwwYaQmaer13RumuHEIcxS54+Yfl0GbFTYq+fsLbdWNNbkCA==
X-Received: by 2002:a05:6512:1052:b0:52b:bd90:29c8 with SMTP id
 2adb3069b0e04-53673ca2febmr1213922e87.60.1726047691621; 
 Wed, 11 Sep 2024 02:41:31 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f870bcdsm1514999e87.105.2024.09.11.02.41.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:41:31 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 4/8] powerpc-ieee1275: Fix warnings and alignment
Date: Wed, 11 Sep 2024 12:41:21 +0300
Message-Id: <20240911094125.1813-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911094125.1813-1-phcoder@gmail.com>
References: <20240911094125.1813-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIHwgMTkgKysrKysrKysrKy0tLS0tLS0t
LQogMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4v
aWVlZTEyNzUvaW5pdC5jCmluZGV4IGRmYmQwYjg5OS4uZTNhYmQ1MWE4IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvaW5pdC5jCkBAIC03ODksNyArNzg5LDEwIEBAIGdydWJfaWVlZTEyNzVfaWJtX2NhcyAodm9p
ZCkKIHsKICAgaW50IHJjOwogICBncnViX2llZWUxMjc1X2loYW5kbGVfdCByb290OwotICBncnVi
X3VpbnQ4X3QgaWJtX2FyY2hfcGxhdGZvcm1fc3VwcG9ydFs4XTsKKyAgdW5pb24geworICAgIGdy
dWJfdWludDhfdCB1OFs4XTsKKyAgICBncnViX3VpbnQzMl90IHUzMlsyXTsKKyAgfSBpYm1fYXJj
aF9wbGF0Zm9ybV9zdXBwb3J0OwogICBncnViX3NzaXplX3QgYWN0dWFsOwogICBncnViX3VpbnQ4
X3QgeGl2ZV9zdXBwb3J0ID0gMDsKICAgZ3J1Yl91aW50OF90IG1tdV9zdXBwb3J0ID0gMDsKQEAg
LTgwNywyMyArODEwLDIzIEBAIGdydWJfaWVlZTEyNzVfaWJtX2NhcyAodm9pZCkKIAogICBncnVi
X2llZWUxMjc1X2dldF9pbnRlZ2VyX3Byb3BlcnR5IChncnViX2llZWUxMjc1X2Nob3NlbiwKICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgImlibSxhcmNoLXZlYy01LXBsYXRm
b3JtLXN1cHBvcnQiLAotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAoZ3J1
Yl91aW50MzJfdCAqKSBpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0LAorICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0LnUzMiwKICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mIChpYm1fYXJjaF9wbGF0
Zm9ybV9zdXBwb3J0KSwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgJmFj
dHVhbCk7CiAKLSAgZm9yIChpID0gMDsgaSA8IHByb3BfbGVuOyBpKyspCisgIGZvciAoaSA9IDA7
IGkgPCBwcm9wX2xlbjsgaSArPSAyKQogICAgIHsKLSAgICAgIHN3aXRjaCAoaWJtX2FyY2hfcGxh
dGZvcm1fc3VwcG9ydFtpXSkKKyAgICAgIHN3aXRjaCAoaWJtX2FyY2hfcGxhdGZvcm1fc3VwcG9y
dC51OFtpXSkKICAgICAgICAgewogICAgICAgICAgIGNhc2UgWElWRV9JTkRFWDoKLSAgICAgICAg
ICAgIGlmIChpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0W2kgKyAxXSAmIE1BWF9TVVBQT1JURUQp
CisgICAgICAgICAgICBpZiAoaWJtX2FyY2hfcGxhdGZvcm1fc3VwcG9ydC51OFtpICsgMV0gJiBN
QVhfU1VQUE9SVEVEKQogICAgICAgICAgICAgICB4aXZlX3N1cHBvcnQgPSBYSVZFX0VOQUJMRUQ7
CiAgICAgICAgICAgICBlbHNlCiAgICAgICAgICAgICAgIHhpdmVfc3VwcG9ydCA9IDA7CiAgICAg
ICAgICAgICBicmVhazsKIAogICAgICAgICAgIGNhc2UgTU1VX0lOREVYOgotICAgICAgICAgICAg
aWYgKGlibV9hcmNoX3BsYXRmb3JtX3N1cHBvcnRbaSArIDFdICYgTUFYX1NVUFBPUlRFRCkKKyAg
ICAgICAgICAgIGlmIChpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0LnU4W2kgKyAxXSAmIE1BWF9T
VVBQT1JURUQpCiAgICAgICAgICAgICAgIG1tdV9zdXBwb3J0ID0gUkFESVhfRU5BQkxFRDsKICAg
ICAgICAgICAgIGVsc2UKICAgICAgICAgICAgICAgbW11X3N1cHBvcnQgPSBIQVNIX0VOQUJMRUQ7
CkBAIC04MzEsNyArODM0LDcgQEAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICh2b2lkKQogCiAgICAg
ICAgICAgY2FzZSBSQURJWF9HVFNFX0lOREVYOgogICAgICAgICAgICAgaWYgKG1tdV9zdXBwb3J0
ID09IFJBRElYX0VOQUJMRUQpCi0gICAgICAgICAgICAgIHJhZGl4X2d0c2Vfc3VwcG9ydCA9IGli
bV9hcmNoX3BsYXRmb3JtX3N1cHBvcnRbaSArIDFdICYgUkFESVhfR1RTRV9FTkFCTEVEOworICAg
ICAgICAgICAgICByYWRpeF9ndHNlX3N1cHBvcnQgPSBpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0
LnU4W2kgKyAxXSAmIFJBRElYX0dUU0VfRU5BQkxFRDsKICAgICAgICAgICAgIGVsc2UKICAgICAg
ICAgICAgICAgcmFkaXhfZ3RzZV9zdXBwb3J0ID0gMDsKICAgICAgICAgICAgIGJyZWFrOwpAQCAt
ODQwLDggKzg0Myw2IEBAIGdydWJfaWVlZTEyNzVfaWJtX2NhcyAodm9pZCkKICAgICAgICAgICAg
IC8qIElnbm9yaW5nIHRoZSBvdGhlciBpbmRleGVzIG9mIGlibSxhcmNoLXZlYy01LXBsYXRmb3Jt
LXN1cHBvcnQuICovCiAgICAgICAgICAgICBicmVhazsKICAgICAgICAgfQotICAgICAgLyogU2tp
cHBpbmcgdGhlIHByb3BlcnR5IHZhbHVlLiAqLwotICAgICAgaSsrOwogICAgIH0KIAogICBzdHJ1
Y3QgY2FzX3ZlY3RvciB2ZWN0b3IgPQotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
