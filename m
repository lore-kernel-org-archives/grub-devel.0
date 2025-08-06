Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1BE34C87FD1
	for <grub-devel@archiver.kernel.org>; Wed,  6 Aug 2025 07:18:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ujYOk-0001GY-Go; Wed, 06 Aug 2025 03:17:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYOY-00017J-Ei
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:17:09 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYOW-0001cS-0B
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:17:06 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-3b780bdda21so4402279f8f.3
 for <grub-devel@gnu.org>; Wed, 06 Aug 2025 00:17:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754464620; x=1755069420; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+W6C5kia6DCnd5HjbAUMfQKOPtNQqxRCjyb5KAL7qFc=;
 b=TuMa/Hmi3wedn0BSJG/kTBMBirgpqz/xlwbVdqXdIp/zs1QFYPDhzLp/KPHKeARP4o
 EulLRlUxnHcfP+zAX0ChgPIutC6dmg/1oTl/Xj1b7eqMqH2Myke7cGT9kAqJ4ssT+va3
 tbxBpEZ8XymLa3hOHn+yaPzFlLywnnplEE8gaK0gUFA1RYGq+2cr6BQm1DQBJ8msgXCx
 mKw5JXWMFy7/SES6LNEtcPsXxUPbQrQsy0QleeF1Nbh3fRXHtwrOy+VLbn0V94QnYD8c
 DsXahJRg1hxHA22+Y1G+4U7yjgy2jFFZ843fVwWT9YXoLQ+H/lBtETRWzmnZtxA6REtV
 HVeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754464620; x=1755069420;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+W6C5kia6DCnd5HjbAUMfQKOPtNQqxRCjyb5KAL7qFc=;
 b=m7GkaPn47/Km37JwG3nIq+hnYIpEuA05bnkeXg7iL1teeuWkPL6DflCmBqeT7Ol4OM
 0Qai3LE1zdwXFnH4TChCp4Dg4Pqez2szvERi4mnm9NHgp4OZL6xQWjLPsZJQI3vbTEgZ
 L1JDxXv68IUJLXGiaYfjzDvE5kz2O+eXYwS2dogNMiV0j2XExWImETAop6VKczvDp4Ax
 DGncAgvmTxykM0jAUBB0HP2IrPU28IUoxnUfEekbX+o0kQjX/VD4Q5gkpPwWPpBOHfu3
 tqd2KStaIln96LxqzDqIc13VQB5CD9LT0jMATXQADEsBSiLbq31IfRksnI8ZBLb6yCvu
 D0MQ==
X-Gm-Message-State: AOJu0Yx6l/N+9AABU1vl7+AKtzlxbxSTD67epHy8RteNNgyb7IcCSbki
 a4fEZEK5TPtPfTQSFqGggOcw7CSu/R1DlqIsTQjl8x/gCtX5Son1mLNcSNp5uvNRWYexyjnQzdT
 Z99ap
X-Gm-Gg: ASbGncuWuWZspb+de4neWCfRfQ5qS33bxEwsOcGuk1QXRRtVvYIUubOPwXSwf63k+fF
 ftIFtyok4oCq6+9INiuncogepjmb7qyzwPurR8aZ0b5u5NamAWsgCmed8Ev9bq2kbN+P0jjSfTf
 73VDBhp1nOmwXd449Dbu8vMgwOt6qVGqUDmOjWWpBQk703B+fGQGWumAR2wD2D/9XFEdTqG4IpV
 paBMQj6mmZLIro2+fpR3O7Bqy8NJTXuu+S0c2gZ+R+YS4VMseJToJASIFJcc369jKXlfSi1h1Ue
 LuZ7gEz9ce7XJPerOswFmlFP5cTsJAvKFecimPxxqMWLWMlLrCG7UedxnvY++ECFT+Q9MWcAmsh
 iYa49iPClOBvrT+8oAJwylf/LymKIBmkUutQvrIE9pYzj5MlrVw==
X-Google-Smtp-Source: AGHT+IGKnXMp2evQ0oLGObRCTKyzjw2vbmZV18kSu9+d0vjxerBMhmuIeIDzeTd9xCnIeC9O5HM5TQ==
X-Received: by 2002:a05:6000:438a:b0:3b7:925b:571d with SMTP id
 ffacd0b85a97d-3b8f48f9c7cmr1025447f8f.26.1754464620325; 
 Wed, 06 Aug 2025 00:17:00 -0700 (PDT)
Received: from localhost (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-241e8977345sm148756265ad.108.2025.08.06.00.16.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 06 Aug 2025 00:16:59 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 9/9] docs: Document argon2 and argon2_test
Date: Wed,  6 Aug 2025 15:16:30 +0800
Message-ID: <20250806071630.23984-10-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250806071630.23984-1-glin@suse.com>
References: <20250806071630.23984-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG9jdW1lbnQgdGhlIGFyZ29uMiBhbmQgYXJnb24yX3Rlc3QgbW9kdWxlcy4KClNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpUZXN0ZWQtQnk6IFdhbGRlbWFyIEJyb2Rrb3Ji
IDx3YnhAb3BlbmFkay5vcmc+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAxMSArKysrKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIu
dGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDM0YjM0ODRkYy4uYjM5MDhlY2Y2IDEwMDY0NAot
LS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMzg4OSw2ICszODg5
LDggQEAgTW9kdWxlcyBjYW4gYmUgbG9hZGVkIHZpYSB0aGUgQGNvbW1hbmR7aW5zbW9kfSAoQHB4
cmVme2luc21vZH0pIGNvbW1hbmQuCiAqIGFvdXRfbW9kdWxlOjoKICogYXBwbGVsZHJfbW9kdWxl
OjoKICogYXJjaGVscF9tb2R1bGU6OgorKiBhcmdvbjJfbW9kdWxlOjoKKyogYXJnb24yX3Rlc3Rf
bW9kdWxlOjoKICogYXRfa2V5Ym9hcmRfbW9kdWxlOjoKICogYXRhX21vZHVsZTo6CiAqIGJhY2t0
cmFjZV9tb2R1bGU6OgpAQCAtNDI0NCw2ICs0MjQ2LDE1IEBAIGNvbXB1dGVyIChJbnRlbCBiYXNl
ZCBNYWNzKS4KIFRoaXMgbW9kdWxlIHByb3ZpZGVzIEFyY2hpdmUgSGVscGVyIGZ1bmN0aW9ucyBm
b3IgYXJjaGl2ZSBiYXNlZCBmaWxlIHN5c3RlbXMKIHN1Y2ggYXMgVEFSIGFuZCBDUElPIGFyY2hp
dmVzLgogCitAbm9kZSBhcmdvbjJfbW9kdWxlCitAc2VjdGlvbiBhcmdvbjIKK1RoaXMgbW9kdWxl
IHByb3ZpZGVzIHN1cHBvcnQgZm9yIHRoZSBBcmdvbjIga2V5IGRlcml2YXRpb24gZnVuY3Rpb24u
CisKK0Bub2RlIGFyZ29uMl90ZXN0X21vZHVsZQorQHNlY3Rpb24gYXJnb24yX3Rlc3QKK1RoaXMg
bW9kdWxlIGlzIGludGVuZGVkIGZvciBwZXJmb3JtaW5nIGEgZnVuY3Rpb25hbCB0ZXN0IG9mIHRo
ZSBBcmdvbjIKK29wZXJhdGlvbiBpbiBHUlVCLgorCiBAbm9kZSBhdF9rZXlib2FyZF9tb2R1bGUK
IEBzZWN0aW9uIGF0X2tleWJvYXJkCiBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciB0
aGUgQVQga2V5Ym9hcmQgaW5wdXQgZm9yIHRoZSBHUlVCIHRlcm1pbmFsLgotLSAKMi40My4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
