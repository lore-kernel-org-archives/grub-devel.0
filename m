Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ACB17C54FC6
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 00:23:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skuqY-00010d-LF; Sun, 01 Sep 2024 20:23:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqW-0000zy-SE
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:04 -0400
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqV-0005a0-8d
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:04 -0400
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-53346132348so4578583e87.2
 for <grub-devel@gnu.org>; Sun, 01 Sep 2024 17:23:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725236580; x=1725841380; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hi60D17FtxawrhNehAJTZMxzDjyr7MFfh7on++MK0tk=;
 b=j7iborwMIP2dgFCGZlWwALPE9sF5QJshnFyVIaaObHQDYNv3a7X2FJI4eECSoqUhno
 XlPyXrSC5E50ST0o+HJ4Cb9CbMnMR8C2FsGjWrZ3TfAkB+Y3wiCBtOIqaIKUc4TAm4T6
 f9PDNTpAMFHs8vxUDOH2zXjMDAaXTqOXDLOuY2bHxu8Aha5OEjmQzJ3+sSEFxYQ2I9lf
 A7n6gA3fZMkOgI79ZhEnI+YMi25xsDPzJqn6rhczseGLtBK2D870bqWeiJgjiu8+B2BO
 pCCpOQAgjim/Al0FCx/w9dhCILdCWu0RJFIwx2qTXDm2NsgiC61d4l4JEgxvThsMCsLD
 V2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725236580; x=1725841380;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hi60D17FtxawrhNehAJTZMxzDjyr7MFfh7on++MK0tk=;
 b=kG29ZpG6w75chN5bVKOQfjBkqwbW4eARmplndq8td9a91Gxzma/n6rGgjp+IHvmDs2
 2n/4F1q6xN5KV0kMnr3pmXcTBfsNhxf2bGQrsVZ9Ksrk/iQtv4/8Mn3it3VO8yf2OCMm
 WsQ2bCvB4nhFQMExdlIG/xIPczyzYdTxniqSpXNdzMC3p401e7fpbkgZyMDsdkvKtPR9
 WtSU+PbDlrHQpJDfFj6y934ERjyxLs3oxm1Di5O7OIxTrhz1m/XQpLiYg3UsiFXIs8PF
 cCZojHCAgq+4BFD9RyTQ03z86iwRaJf7PyhS8nPERG5OiuvGG+eFAGW32AunwHOpsi3A
 AgJA==
X-Gm-Message-State: AOJu0YzWRDtndchaxAkojgSknodx6yTyw3NtnaQrs5mOwybX17xFms2W
 Q9wNNDNtwBxGFgaG6omLawwap6830FzlkOp1e35E4XNplxbkU627U27pjg==
X-Google-Smtp-Source: AGHT+IEzQouAffqo/+zSg60DH7aMCdkPZfxpTLuQtmOu/o9fpA8qU8GUWlI71eFND9oTcZIXeYXOPQ==
X-Received: by 2002:a05:6512:2212:b0:535:45d2:abf0 with SMTP id
 2adb3069b0e04-53546b90e13mr5459009e87.39.1725236580138; 
 Sun, 01 Sep 2024 17:23:00 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-535408275b5sm1391524e87.160.2024.09.01.17.22.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 01 Sep 2024 17:22:58 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/6] erofs: Replace 64-bit modulo with bitwise operations
Date: Mon,  2 Sep 2024 03:22:50 +0300
Message-Id: <20240902002254.1008-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240902002254.1008-1-phcoder@gmail.com>
References: <20240902002254.1008-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T3RoZXJ3aXNlIGRlcGVuZGluZyBvbiBjb21waWxlciB3ZSBlbmQgdXAgd2l0aCB1bW9kZGkzIHJl
ZmVyZW5jZSBhbmQKZmFpbGVkIG1vZHVsZSBkZXBlbmRlbmN5IHJlc29sdXRpb24KClNpZ25lZC1v
ZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWIt
Y29yZS9mcy9lcm9mcy5jIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCsp
LCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9lcm9mcy5jIGIvZ3J1
Yi1jb3JlL2ZzL2Vyb2ZzLmMKaW5kZXggNDZjZmMyZTVjLi5mMmE4MmU5ODggMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9mcy9lcm9mcy5jCisrKyBiL2dydWItY29yZS9mcy9lcm9mcy5jCkBAIC0zNTcs
MTMgKzM1NywxMyBAQCBlcm9mc19tYXBfYmxvY2tzX2ZsYXRtb2RlIChncnViX2ZzaGVscF9ub2Rl
X3Qgbm9kZSwKICAgICB7CiAgICAgICBpZiAoZ3J1Yl9hZGQgKGVyb2ZzX2lsb2MgKG5vZGUpLCBl
cm9mc19pbm9kZV9zaXplIChub2RlKSwgJm1hcC0+bV9wYSkgfHwKIAkgIGdydWJfYWRkIChtYXAt
Pm1fcGEsIGVyb2ZzX2lub2RlX3hhdHRyX2lib2R5X3NpemUgKG5vZGUpLCAmbWFwLT5tX3BhKSB8
fAotCSAgZ3J1Yl9hZGQgKG1hcC0+bV9wYSwgbWFwLT5tX2xhICUgYmxvY2tzeiwgJm1hcC0+bV9w
YSkpCisJICBncnViX2FkZCAobWFwLT5tX3BhLCBtYXAtPm1fbGEgJiAoYmxvY2tzeiAtIDEpLCAm
bWFwLT5tX3BhKSkKIAlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAi
bV9wYSBvdmVyZmxvdyB3aGVuIGhhbmRsaW5nIHRhaWxwYWNraW5nIik7CiAgICAgICBpZiAoZ3J1
Yl9zdWIgKGZpbGVfc2l6ZSwgbWFwLT5tX2xhLCAmbWFwLT5tX3BsZW4pKQogCXJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsICJtX3BsZW4gb3ZlcmZsb3cgd2hlbiBoYW5k
bGluZyB0YWlscGFja2luZyIpOwogCiAgICAgICAvKiBObyBvdmVyZmxvdyBhcyBtYXAtPm1fcGxl
biA8PSBVSU5UNjRfTUFYIC0gYmxvY2tzeiArIDEuICovCi0gICAgICBpZiAoKChtYXAtPm1fcGEg
JSBibG9ja3N6KSArIG1hcC0+bV9wbGVuKSA+IGJsb2Nrc3opCisgICAgICBpZiAoKChtYXAtPm1f
cGEgJiAoYmxvY2tzeiAtIDEpKSArIG1hcC0+bV9wbGVuKSA+IGJsb2Nrc3opCiAJcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywKICAgICAgICAgICAgICAgICAgICAgICAgICAgICJp
bmxpbmUgZGF0YSBjcm9zcyBibG9jayBib3VuZGFyeSBAIGlub2RlICUiIFBSSXVHUlVCX1VJTlQ2
NF9ULAogICAgICAgICAgICAgICAgICAgICAgICAgICAgbm9kZS0+aW5vKTsKLS0gCjIuMzkuMgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
