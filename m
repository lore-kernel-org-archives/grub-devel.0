Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 62DEBC04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 07:53:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7sPH-0004if-L6; Fri, 17 May 2024 03:53:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sPG-0004en-Fv
 for grub-devel@gnu.org; Fri, 17 May 2024 03:53:34 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sPE-000508-Oa
 for grub-devel@gnu.org; Fri, 17 May 2024 03:53:34 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2df848f9325so20081971fa.1
 for <grub-devel@gnu.org>; Fri, 17 May 2024 00:53:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715932411; x=1716537211; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Zd1DE42KZV2OGe6cYfb7ZxyZ9tDNoJzeYRS1dzI4sHo=;
 b=E6vWH85rwFRmCuSCxTcv33ewna4x7Uco6Ncw4dGDFHb+H5sLYds8d2b82OIUSG9Q6H
 9b4BEdXEKCADvqot6KMuog6wwWo7GS8t0cYBAUCkUu/Gxe5i07F9XLDwBsLt/YCdjTF9
 7C0qqBTtcv7nKHwLFT1xQlUPYIXelFRDMclckIps4L5lma7WK9ypS+aoO5wYQH6FpJh+
 lu8oxOZnTrNnUE6552E7DirL57+fqkViSrxbD5ElOTugn6DgobtWhJZ1kMvvM8wZAYHM
 AFm3ckpEzpeCNOYevMNAnPHcffMa3Wkq7O1z1o64ec2NlVCCyVwfQlQ44vPoSj+2picy
 UHIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715932411; x=1716537211;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Zd1DE42KZV2OGe6cYfb7ZxyZ9tDNoJzeYRS1dzI4sHo=;
 b=dDGCR2YNTqIfPlymvAExgB0b2gkWm4RmNnv9lhP35SPttSBA2szuu4nXdVYGSnO30r
 MFw9s9EDrjdJskjHfW4O3JHMffDOy6nTew9fiVaeO9z2ZTmI6dOBFmNLhzKIGDC3Kylh
 VMJ4JtTwfERGKvC0+XBNSFMDP5+IE0aiNq1wEseEgD6heqg6u/P1Tf9+lGKrNd0M4CI4
 xA8RUl9XbvrySZ1ryLJetTt7od0Cha1tqS4QeCamQiUQLTXm7LrBt605kpx0vqyC3T0L
 90t7PbwGudeTzmk2zwb7Bq5Y6iffM3C/nMf7sKdULX2HqvMOLgyJpmak5yCS2N9ZHJXk
 NL8g==
X-Gm-Message-State: AOJu0Yzcbd5m2ffPKQB/njx+LI5ItjGStj2w5fFLDQpO58+Bh60rZ10w
 cgrV6GQtpmpNV1SZmIJlkfH+byikR0NSf+fpNqaXAl4jQhm/0SySzSN/BF/VILAtrg==
X-Google-Smtp-Source: AGHT+IE+lylcIPm4K7oEovD/Rb02nnyhceyHnhVfNAw09czqy9dtj1sUJh/Jw3wKcbVm483463pUdA==
X-Received: by 2002:a05:651c:1411:b0:2da:d2b8:ffb0 with SMTP id
 38308e7fff4ca-2e52039bd23mr119858231fa.41.1715932410535; 
 Fri, 17 May 2024 00:53:30 -0700 (PDT)
Received: from localhost ([5.165.219.191]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2e4d1515597sm26318101fa.84.2024.05.17.00.53.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 May 2024 00:53:30 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH vRESEND] MULTIBOOT: Fix handling of errors in broken
 aout-kludge
Date: Fri, 17 May 2024 10:53:27 +0300
Message-Id: <20240517075327.2790-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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

Q3VycmVudCBjb2RlIGluIHNvbWUgY29kZXBhdGhzIG5laXRoZXIgZGlzY2FyZHMgbm9yIHJlcG9y
dHMKZXJyb3JzLiBQcm9wZXJseSBzdXJmYWNlIHRoZSBlcnJvcgoKV2hpbGUgb24gaXQgc3BsaXQg
MiBjYXNlcyBvZiB1bnJlbGF0ZWQgdmFyaWFibGVzIGJvdGggbmFtZWQgZXJyLgoKU2lnbmVkLW9m
Zi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2xvYWRlci9pMzg2L211bHRpYm9vdF9tYmkuYyB8IDkgKysrKysrLS0tCiAxIGZpbGUgY2hh
bmdlZCwgNiBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9sb2FkZXIvaTM4Ni9tdWx0aWJvb3RfbWJpLmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYv
bXVsdGlib290X21iaS5jCmluZGV4IGZhZTVkNmZiOC4uYmRhZjY3YWQwIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvbG9hZGVyL2kzODYvbXVsdGlib290X21iaS5jCisrKyBiL2dydWItY29yZS9sb2Fk
ZXIvaTM4Ni9tdWx0aWJvb3RfbWJpLmMKQEAgLTY5LDcgKzY5LDYgQEAgc3RhdGljIGdydWJfZXJy
X3QKIGxvYWRfa2VybmVsIChncnViX2ZpbGVfdCBmaWxlLCBjb25zdCBjaGFyICpmaWxlbmFtZSwK
IAkgICAgIGNoYXIgKmJ1ZmZlciwgc3RydWN0IG11bHRpYm9vdF9oZWFkZXIgKmhlYWRlcikKIHsK
LSAgZ3J1Yl9lcnJfdCBlcnI7CiAgIG1iaV9sb2FkX2RhdGFfdCBtbGQ7CiAKICAgbWxkLmZpbGUg
PSBmaWxlOwpAQCAtODEsMTIgKzgwLDE1IEBAIGxvYWRfa2VybmVsIChncnViX2ZpbGVfdCBmaWxl
LCBjb25zdCBjaGFyICpmaWxlbmFtZSwKIAogICBpZiAoZ3J1Yl9tdWx0aWJvb3RfcXVpcmtzICYg
R1JVQl9NVUxUSUJPT1RfUVVJUktfQkFEX0tMVURHRSkKICAgICB7Ci0gICAgICBlcnIgPSBncnVi
X211bHRpYm9vdF9sb2FkX2VsZiAoJm1sZCk7CisgICAgICBncnViX2Vycl90IGVyciA9IGdydWJf
bXVsdGlib290X2xvYWRfZWxmICgmbWxkKTsKKwogICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9O
T05FKSB7CiAJcmV0dXJuIEdSVUJfRVJSX05PTkU7CiAgICAgICB9CiAgICAgICBpZiAoZXJyID09
IEdSVUJfRVJSX1VOS05PV05fT1MgJiYgKGhlYWRlci0+ZmxhZ3MgJiBNVUxUSUJPT1RfQU9VVF9L
TFVER0UpKQotCWdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworCWdydWJfZXJybm8gPSBlcnIg
PSBHUlVCX0VSUl9OT05FOworICAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQorCXJldHVy
biBlcnI7CiAgICAgfQogICBpZiAoaGVhZGVyLT5mbGFncyAmIE1VTFRJQk9PVF9BT1VUX0tMVURH
RSkKICAgICB7CkBAIC05Nyw2ICs5OSw3IEBAIGxvYWRfa2VybmVsIChncnViX2ZpbGVfdCBmaWxl
LCBjb25zdCBjaGFyICpmaWxlbmFtZSwKICAgICAgIGdydWJfc2l6ZV90IGNvZGVfc2l6ZTsKICAg
ICAgIHZvaWQgKnNvdXJjZTsKICAgICAgIGdydWJfcmVsb2NhdG9yX2NodW5rX3QgY2g7CisgICAg
ICBncnViX2Vycl90IGVycjsKIAogICAgICAgaWYgKGhlYWRlci0+YnNzX2VuZF9hZGRyKQogCWNv
ZGVfc2l6ZSA9IChoZWFkZXItPmJzc19lbmRfYWRkciAtIGhlYWRlci0+bG9hZF9hZGRyKTsKLS0g
CjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
