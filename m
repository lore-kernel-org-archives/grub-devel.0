Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0EB04C3ABB6
	for <grub-devel@archiver.kernel.org>; Mon,  5 May 2025 22:10:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uC40N-0005zE-Cm; Mon, 05 May 2025 18:09:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uC40L-0005yd-KC
 for grub-devel@gnu.org; Mon, 05 May 2025 18:09:41 -0400
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uC40I-0003HV-FD
 for grub-devel@gnu.org; Mon, 05 May 2025 18:09:41 -0400
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-702628e34f2so42994367b3.0
 for <grub-devel@gnu.org>; Mon, 05 May 2025 15:09:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1746482975;
 x=1747087775; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=WWBBvMv625MsPTX/alG4NNmvToRsMWNJd1IZbnY4gQM=;
 b=VHjelPRQq3USJpbAjwkO92frYZ7h9tERWw340klEXvFtkhRDO26lnh7I4BAe4zLjN9
 6EzohV6aXRZlcdW+3HJ9r/JlahkEoWg2UZE5LxVd7XMWOeOvoWS48piA7sk04uvzrZ52
 geeMaf+dnjpN2FqpnLBt2Lxj5LAHMFaayZEjWFwFILBbdLe9qiKrITPOG93pCUPey7j3
 G8FxUnHYiqXzC0v6AENUZdTT+NLvYtVZcldlGGy2ofZ+aFQhiPg5U9Is4d8vncVDytCR
 /FEQo2OcNaoQ/DUKohvEtRbEd4hmXKx0l1fA8sL5Ru+MxTTA2/UKBZR18D6XNPtZqcT/
 gA/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746482975; x=1747087775;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=WWBBvMv625MsPTX/alG4NNmvToRsMWNJd1IZbnY4gQM=;
 b=fWBT8QrIEY5h9fqjcBhXKxE89ksXAlve4Om+wte+J819QWGgu8K6AWJXJTO+EPDtbk
 u/DJKk0M5JcpuQ1CfefLVNaz8Q1LvjweWBuIizRaL/OEds0BGnt7qKik8VxzjTxu75XP
 sVkccPsyQWAHE4/vq5Y23SyzfNFrsOY+IbI6b+gYYub5u+BjYA54Z9m8Q/Lz1i7M/q01
 X7VdOsZc+yrhi+oi6rdcAm8jLenujI9qSu+odxpGYwGVQnaphwnyEJK+V85slOueMxkf
 yh6KaKkPU/r4itVmYbmn3VdYLvijTuh3vPpTsiobHOUS4P8NyFJFuuxv+IWbDv+EoWnU
 F29Q==
X-Gm-Message-State: AOJu0Yw7cKHnwHGVgdnJS2tzx9QCwQakgbCkDrKnLvsAPgt4o6Wee2Qa
 76y1yDWQbNzN7ao/ziUAB7MHdbkhuaf6vOyr56bdZqatin2j8FlqGf8C58XM2b4YLnu6iCoIvYQ
 =
X-Gm-Gg: ASbGncv9T1/sUjOjnYV7XnmQUvaLFL1DaW3mp0QzAt0bESYfUC5rl9pNJ/EDwfzNrdl
 WYLmPUeBchbEubq8Gv/Mipxj00L2mwzOFPBEYlkluAplSa5CHFmCwmmtP40HOlDbrQrnAcxKk1p
 V2Aqox+F/lNxpAo2EyxgOCVzPDQa3dC/6QM4xTUv4UEeYwuTGa+XmX/Kbc7gl92XsrT6Ox886+t
 PESTxx0SbAcoj3k/F6u0Ma9fKflezPzYMJNaZodMidGbZN604MTcOazTUF1oIVMlu7+34UPbGSa
 rxtCc2GIurAkqoatoWGl+zHs0xxXVBdfOFRe7vWQ662Hh23MSN25Gkjy3uNl4g==
X-Google-Smtp-Source: AGHT+IFC5yQnBtsMg4vRO+wQHDDfzStaYvpH+QJ6hG3KRH7YXeWxJmYo+LCR2k0CX6dACk0mpMs4Cw==
X-Received: by 2002:a05:690c:6009:b0:6fb:9445:d28e with SMTP id
 00721157ae682-7091890e170mr17393017b3.10.1746482975295; 
 Mon, 05 May 2025 15:09:35 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-708c3f08280sm23988967b3.11.2025.05.05.15.09.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 May 2025 15:09:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Stuart Hayes <stuart.w.hayes@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] fs/zfs: Fix another memory leak in ZFS code
Date: Mon,  5 May 2025 17:09:19 -0500
Message-Id: <20250505220919.80745-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=development@efficientek.com; helo=mail-yw1-x112b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Q29tbWl0IGI2NmM2ZjkxOCAoImZzL3pmczogRml4IGEgbnVtYmVyIG9mIG1lbW9yeSBsZWFrcyBp
biBaRlMgY29kZSIpCmZpeGVzIG1hbnkgb2YgdGhlIHNhbWUgbGVha3MgZGV0ZWN0ZWQgaW4gYnVn
ICM2Mzg0NiBleGNlcHQgb25lLCB3aGljaAppcyBmaXhlZCBoZXJlLgoKRml4ZXM6IGh0dHBzOi8v
c2F2YW5uYWguZ251Lm9yZy9idWdzLz82Mzg0NgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVy
biA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KUmV2aWV3aW5nIHNvbWUgb2YgdGhl
IGJ1Z3Mgb24gU2F2YW5uYWgsIEkgbm90aWNlZCAjNjM4NDYgd2hpY2gsIGFwcGFyZW50bHksCmlu
ZGVwZW5kZW50bHkgZml4ZXMgc29tZSBvZiB0aGUgc2FtZSBsZWFrcyBhcyBmaXhlZCBpbiB0aGUg
bW9yZSByZWNlbnQKY29tbWl0IGI2NmM2ZjkxOC4gVGhlIG9uZSBjaGFuZ2UgaW4gdGhlIFNhdmFu
bmFoIGJ1ZyBwYXRjaCB0aGF0IEkgZGlkIG5vdCBmaW5kCmluIGI2NmM2ZjkxOCBpcyB0aGUgb25l
IGhlcmUuIFRoZSBmaXggaGFzIGJlZW4gbW9kaWZpZWQgZnJvbSB0aGUgb3JpZ2luYWwKcGF0Y2gg
dG8gYmUgaW4gdGhlIHN0eWxlIG9mIHRoZSBvdGhlciBzaW1pbGFyIGZpeGVzIGluIGI2NmM2Zjkx
OC4KCkdsZW5uCi0tLQogZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYyB8IDUgKysrKysKIDEgZmlsZSBj
aGFuZ2VkLCA1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvemZzL3pm
cy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwppbmRleCBiZmY5ZDAyMDhiOWYuLjgwMzZiMmUz
MWNjNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYworKysgYi9ncnViLWNvcmUv
ZnMvemZzL3pmcy5jCkBAIC0zMDUyLDYgKzMwNTIsNyBAQCBkbm9kZV9nZXRfcGF0aCAoc3RydWN0
IHN1YnZvbHVtZSAqc3Vidm9sLCBjb25zdCBjaGFyICpwYXRoX2luLCBkbm9kZV9lbmRfdCAqZG4s
CiAJICB2b2lkICpzYWhkcnA7CiAJICBpbnQgaGRyc2l6ZTsKIAkgIGdydWJfc2l6ZV90IHN6Owor
CSAgYm9vbCBmcmVlX3NhaGRycCA9IGZhbHNlOwogCiAJICBpZiAoZG5vZGVfcGF0aC0+ZG4uZG4u
ZG5fYm9udXNsZW4gIT0gMCkKIAkgICAgewpAQCAtMzA2NCw2ICszMDY1LDcgQEAgZG5vZGVfZ2V0
X3BhdGggKHN0cnVjdCBzdWJ2b2x1bWUgKnN1YnZvbCwgY29uc3QgY2hhciAqcGF0aF9pbiwgZG5v
ZGVfZW5kX3QgKmRuLAogCSAgICAgIGVyciA9IHppb19yZWFkIChicCwgZG5vZGVfcGF0aC0+ZG4u
ZW5kaWFuLCAmc2FoZHJwLCBOVUxMLCBkYXRhKTsKIAkgICAgICBpZiAoZXJyKQogCSAgICAgICAg
YnJlYWs7CisJICAgICAgZnJlZV9zYWhkcnAgPSB0cnVlOwogCSAgICB9CiAJICBlbHNlCiAJICAg
IHsKQEAgLTMxMjIsNiArMzEyNCw5IEBAIGRub2RlX2dldF9wYXRoIChzdHJ1Y3Qgc3Vidm9sdW1l
ICpzdWJ2b2wsIGNvbnN0IGNoYXIgKnBhdGhfaW4sIGRub2RlX2VuZF90ICpkbiwKIAkJICAgICB9
CiAJICAgICAgZG5fbmV3ID0gZG5vZGVfcGF0aDsKIAkgICAgfQorCSAgaWYgKGZyZWVfc2FoZHJw
KQorCSAgICBncnViX2ZyZWUgKHNhaGRycCk7CisKIAl9CiAgICAgfQogCi0tIAoyLjM0LjEKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
