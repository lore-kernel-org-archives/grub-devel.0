Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D81CC04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 07:47:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7sI8-00079f-RC; Fri, 17 May 2024 03:46:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sI2-00076b-D9
 for grub-devel@gnu.org; Fri, 17 May 2024 03:46:06 -0400
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sHy-0003Lb-W4
 for grub-devel@gnu.org; Fri, 17 May 2024 03:46:05 -0400
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-51ff65b1e14so1812860e87.2
 for <grub-devel@gnu.org>; Fri, 17 May 2024 00:45:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715931949; x=1716536749; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Kkth8Ywv5qX1v21kWEfwkb/16FP6/ObmZqCOLCK8baY=;
 b=TozKon5YIFrU1xMLcpQq01/Q8wbsrInqAXVxKwMOPyGyFwy22uSVWb2/7R1w+M830t
 c2GnA28RUh0YGDoEEuPANUOxGzuoyi995fOhy6SExCA7C0xdLW46MtqSfQhM4YQBnUTg
 7pdKTcmzsKYzQzqHQYb4OE48YNgNgn882WAwvUJyG8u7cTYMUy5nCKZm36aAOWj2kI3l
 J6r47CmJhC7swI8eilIJsyJWmnjKV0Pt1zrjBBTioQjQ2f42CdScQUQIOkVO13FhLXNm
 hRk5kRZbUy6t+KT2s0MvC7CUejg53IF40HTWhCEo0wJEtv3b+pInNmYHkRIewJjpTJbg
 xbEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715931949; x=1716536749;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Kkth8Ywv5qX1v21kWEfwkb/16FP6/ObmZqCOLCK8baY=;
 b=LgtgfODu7tkC9Yl5KzFO9Pzf1WudaA9m594aENWtp342fZiDAvlBuvUCyB7BDLOTLG
 2PcgPm+0Uu6xHG9NDb+Buksx5o25qctU+MeRqca64ogSeKqJGl+i3HIGP4bzFHA0P/F/
 zn8dGGOuFOHBn2SSM2xibFCygMftHJ4n6GPvWCiM43U+igAauuR2cQJgYMTsz+k7mdUn
 bBXdpL1CtDkhz5ab/GSufJ+bYoUIv4lm3KmbDRRUT2aEBO/e19JfewDzYNTOj3tP0VBL
 J2rzqHkm0lhD5H3+0l0iWvuslrnp4UEtjwQSKzegkyfWdveO1Js7zNjwK2MLt8Ao+I+K
 A4UQ==
X-Gm-Message-State: AOJu0YzE+ytz1jTTw0j4LDlziAUn81f6T6z3zMvTrlZ3w+Eo4z8Ol4gV
 B5ivziV27Pmc3/fh+3d3XL19aOelf/Ye69W7A8R3eTTVrG+cDtaHSoAF1V8rOG+YEQ==
X-Google-Smtp-Source: AGHT+IGmu9KbSg17R7XIa284XKqXL6fneTgZ70zCuCVynY/XVuh6B7HY0E1mnfo/F/w50FQB7QMZGA==
X-Received: by 2002:a05:6512:451:b0:51e:ff32:16a8 with SMTP id
 2adb3069b0e04-52210273f01mr14020031e87.62.1715931948400; 
 Fri, 17 May 2024 00:45:48 -0700 (PDT)
Received: from localhost ([5.165.219.191]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-521f38d33dfsm3207792e87.139.2024.05.17.00.45.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 May 2024 00:45:48 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 1/4] smbios: Export grub_smbios_get_eps3 function
Date: Fri, 17 May 2024 10:45:37 +0300
Message-Id: <20240517074540.2576-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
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
LQogZ3J1Yi1jb3JlL2NvbW1hbmRzL3NtYmlvcy5jIHwgMiArLQogaW5jbHVkZS9ncnViL3NtYmlv
cy5oICAgICAgIHwgMSArCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9zbWJpb3MuYyBiL2dydWIt
Y29yZS9jb21tYW5kcy9zbWJpb3MuYwppbmRleCAxYTkwODZkZGQuLjhkOWIyZTU0OCAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NtYmlvcy5jCisrKyBiL2dydWItY29yZS9jb21tYW5k
cy9zbWJpb3MuYwpAQCAtNTEsNyArNTEsNyBAQCBncnViX3NtYmlvc19nZXRfZXBzICh2b2lkKQog
fQogCiAvKiBMb2NhdGUgdGhlIFNNQklPUzMgZW50cnkgcG9pbnQgc3RydWN0dXJlIGRlcGVuZGlu
ZyBvbiB0aGUgaGFyZHdhcmUuICovCi1zdGF0aWMgc3RydWN0IGdydWJfc21iaW9zX2VwczMgKgor
c3RydWN0IGdydWJfc21iaW9zX2VwczMgKgogZ3J1Yl9zbWJpb3NfZ2V0X2VwczMgKHZvaWQpCiB7
CiAgIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9zbWJpb3NfZXBzMyAqZXBzID0gTlVMTDsKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9zbWJpb3MuaCBiL2luY2x1ZGUvZ3J1Yi9zbWJpb3MuaAppbmRleCAx
NWVjMjYwYjMuLjBkZmE3YzM0OCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3NtYmlvcy5oCisr
KyBiL2luY2x1ZGUvZ3J1Yi9zbWJpb3MuaApAQCAtNjUsNSArNjUsNiBAQCBleHRlcm4gc3RydWN0
IGdydWJfc21iaW9zX2VwcyAqZ3J1Yl9tYWNoaW5lX3NtYmlvc19nZXRfZXBzICh2b2lkKTsKIGV4
dGVybiBzdHJ1Y3QgZ3J1Yl9zbWJpb3NfZXBzMyAqZ3J1Yl9tYWNoaW5lX3NtYmlvc19nZXRfZXBz
MyAodm9pZCk7CiAKIGV4dGVybiBzdHJ1Y3QgZ3J1Yl9zbWJpb3NfZXBzICpFWFBPUlRfRlVOQyAo
Z3J1Yl9zbWJpb3NfZ2V0X2VwcykgKHZvaWQpOworZXh0ZXJuIHN0cnVjdCBncnViX3NtYmlvc19l
cHMzICpncnViX3NtYmlvc19nZXRfZXBzMyAodm9pZCk7CiAKICNlbmRpZiAvKiAhIEdSVUJfU01C
SU9TX0hFQURFUiAqLwotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
