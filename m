Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D56C0E7718A
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 08:13:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOBeD-0001zB-1p; Thu, 19 Dec 2024 03:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBeB-0001yj-FC
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:39 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBe9-0008V7-VQ
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:39 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-38633b5dbcfso435847f8f.2
 for <grub-devel@gnu.org>; Thu, 19 Dec 2024 00:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734595955; x=1735200755; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SSkmt5xiKlHdXMYGmOZlZdJzBVyD0WjfzhVR5EAZzUE=;
 b=ScxA5Y4PAOEQ6esFKWsusAA4O6raNfq4I6xzwi5dsH7Vl1loek+5sjKziHBRDWKJNL
 PqRwVBWCLYg+PVC8LDQlB9Inq4ccQ52Y/77gZyBrokSNgOvttIZfI2Usgh67kBvs4/mi
 Ts/spz0ux2Q4uCOsVotqdfGiJmqD6EmeS+kUnEgRNEQkKeSE57BpO3YD9zkmUs8mlsYC
 qSOgC7jfeqP/7DY4Hp8OKjaIcRqzRszZeSwmI6G26fRHVuUaUcnBUQ57LkT3p18DRP7a
 l9zZppvGFTKaKntsiuYIxAuPWVVcx1vYffE//qzIJYtLe52t7NZW5Dy6Er+sHXMXnXlw
 tGuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734595955; x=1735200755;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SSkmt5xiKlHdXMYGmOZlZdJzBVyD0WjfzhVR5EAZzUE=;
 b=UH/7B9M5skl2eC5ZV5NEWlHvjXI2aesjsKVHvCFFOUzbTTedNzgrY5/p8101uk3tWg
 1ibotigUrpHczulTBz+pNIoCciz7UB1mPRDqOlUJFAGVkKnvlg6lgEgC6UCWx1y+XE3i
 wGrPU5GJNinRQ8hKT2kpZp3JjVoSbAHAfRpY8r+egw28M9vlthntYqYU0KnFH6bBamvW
 P08k9njSw6gEnZpAG7H/KqC8b/o7sHWluItDYY2Cy9s5TQKQ5t8agOEEXGzVm9iDL32p
 NAmkOolBkLyz9fanadTE1oD7MDQA6YTx/NhypX4ZbHMEbxZc3uGlDkv1Yo+femOceCHh
 KufA==
X-Gm-Message-State: AOJu0YyP0sP0iadVYrEvAgjnogQ9PivB6soOkQ8QVBwsn8S6x2M5rize
 mcntGs0buUxCoqAUllbfz8OpnRM4COm699/CBCRbj36Gr9Dn+a6g4N5tGxRLQBW/0JL0i2lk2jX
 q
X-Gm-Gg: ASbGncshkUfScCEZTwGy33pGkyNQwK4t2Ux6uF29JAH6jJ6JQ+xBKYuK0Q7sNXVPdTQ
 kw7E3tqY9q864gfflTHEwUCiueJWzkPRvIb/MpxyyNw8QeW6qjBtU50lebE8jEq5B3V4tAYH6P2
 IXzgrJ43dr8Qh5O2sroHcT1E2fGY9D/11fPoFEu3Ez00B9U0aAxDYivAZ1lqKQo8i1YQdzNKEGk
 5IiQDDX82sPpJg1PrCS6tngEPk2Pzj/XQOvVVj63jkHSUw3LbOVMU4pVTosfLeAYgf2YvWOvTvB
 q/ENfuyP
X-Google-Smtp-Source: AGHT+IFd3JgI5ufJNcI713xkn9fqPXyzhYYtZT17vLMUYKgBwwf7eORwLG5UEau6jyP1sTDn55sH6Q==
X-Received: by 2002:adf:ab19:0:b0:38a:1ba4:d066 with SMTP id
 ffacd0b85a97d-38a1ba4d3e7mr1028509f8f.27.1734595955676; 
 Thu, 19 Dec 2024 00:12:35 -0800 (PST)
Received: from localhost (111-240-151-87.dynamic-ip.hinet.net.
 [111.240.151.87]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-219dc96291bsm7147895ad.14.2024.12.19.00.12.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Dec 2024 00:12:35 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 04/10] tss2: Fix the missing authCommand
Date: Thu, 19 Dec 2024 16:12:14 +0800
Message-ID: <20241219081220.22076-5-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241219081220.22076-1-glin@suse.com>
References: <20241219081220.22076-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yl90cG0yX3JlYWRwdWJsaWMoKSBhbmQgZ3J1Yl90cG0yX3Rlc3RwYXJtcygpIGRpZG4ndCBj
aGVjawonYXV0aENvbW1hbmQnIHdoZW4gbWFyc2hhbGluZyB0aGUgaW5wdXQgZGF0YSBidWZmZXIu
IEN1cnJlbnRseSwgdGhlcmUgaXMKbm8gY2FsbGVyIHVzaW5nIG5vbi1OVUxMICdhdXRoQ29tbWFu
ZCcuIEhvd2V2ZXIsIHRvIGF2b2lkIHRoZSBwb3RlbnRpYWwKaXNzdWUsIHRoZSBjb25kaXRpb25h
bCBjaGVjayBpcyBhZGRlZCB0byBpbnNlcnQgJ2F1dGhDb21tYW5kJyBpbnRvIHRoZQppbnB1dCBi
dWZmZXIgaWYgbmVjZXNzYXJ5LgoKQWxzbyBmaXggYSBmZXcgcG9pbnRlciBjaGVja3MuCgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3Rz
czIvdHBtMl9jbWQuYyB8IDEwICsrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlv
bnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3Rw
bTJfY21kLmMgYi9ncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYwppbmRleCBjZDBjNmZkMzEu
LjIxMWQ4MDdkNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKKysr
IGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKQEAgLTM0MSw2ICszNDEsOCBAQCBncnVi
X3RwbTJfcmVhZHB1YmxpYyAoY29uc3QgVFBNSV9ESF9PQkpFQ1RfdCBvYmplY3RIYW5kbGUsCiAg
IC8qIE1hcnNoYWwgKi8KICAgZ3J1Yl90cG0yX2J1ZmZlcl9pbml0ICgmaW4pOwogICBncnViX3Rw
bTJfYnVmZmVyX3BhY2tfdTMyICgmaW4sIG9iamVjdEhhbmRsZSk7CisgIGlmIChhdXRoQ29tbWFu
ZCAhPSBOVUxMKQorICAgIGdydWJfVHNzMl9NVV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsICgm
aW4sIGF1dGhDb21tYW5kKTsKICAgaWYgKGluLmVycm9yICE9IDApCiAgICAgcmV0dXJuIFRQTV9S
Q19GQUlMVVJFOwogCkBAIC0zOTgsNyArNDAwLDcgQEAgZ3J1Yl90cG0yX2xvYWQgKGNvbnN0IFRQ
TUlfREhfT0JKRUNUX3QgcGFyZW50X2hhbmRsZSwKICAgLyogTWFyc2hhbCAqLwogICBncnViX3Rw
bTJfYnVmZmVyX2luaXQgKCZpbik7CiAgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIgKCZpbiwg
cGFyZW50X2hhbmRsZSk7Ci0gIGlmIChhdXRoQ29tbWFuZCkKKyAgaWYgKGF1dGhDb21tYW5kICE9
IE5VTEwpCiAgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwgKCZpbiwg
YXV0aENvbW1hbmQpOwogICBncnViX1RzczJfTVVfVFBNMkJfTWFyc2hhbCAoJmluLCBpblByaXZh
dGUtPnNpemUsIGluUHJpdmF0ZS0+YnVmZmVyKTsKICAgZ3J1Yl9Uc3MyX01VX1RQTTJCX1BVQkxJ
Q19NYXJzaGFsICgmaW4sIGluUHVibGljKTsKQEAgLTQ2MSw5ICs0NjMsOSBAQCBncnViX3RwbTJf
bG9hZGV4dGVybmFsIChjb25zdCBUUE1TX0FVVEhfQ09NTUFORF90ICphdXRoQ29tbWFuZCwKIAog
ICAvKiBNYXJzaGFsICovCiAgIGdydWJfdHBtMl9idWZmZXJfaW5pdCAoJmluKTsKLSAgaWYgKGF1
dGhDb21tYW5kKQorICBpZiAoYXV0aENvbW1hbmQgIT0gTlVMTCkKICAgICBncnViX1RzczJfTVVf
VFBNU19BVVRIX0NPTU1BTkRfTWFyc2hhbCAoJmluLCBhdXRoQ29tbWFuZCk7Ci0gIGlmIChpblBy
aXZhdGUpCisgIGlmIChpblByaXZhdGUgIT0gTlVMTCkKICAgICBncnViX1RzczJfTVVfVFBNMkJf
U0VOU0lUSVZFX01hcnNoYWwgKCZpbiwgaW5Qcml2YXRlKTsKICAgZWxzZQogICAgIGdydWJfdHBt
Ml9idWZmZXJfcGFja191MTYgKCZpbiwgMCk7CkBAIC0xMDIzLDYgKzEwMjUsOCBAQCBncnViX3Rw
bTJfdGVzdHBhcm1zIChjb25zdCBUUE1UX1BVQkxJQ19QQVJNU190ICpwYXJtcywKICAgLyogTWFy
c2hhbCAqLwogICBncnViX3RwbTJfYnVmZmVyX2luaXQgKCZpbik7CiAgIGdydWJfVHNzMl9NVV9U
UE1UX1BVQkxJQ19QQVJNU19NYXJzaGFsICgmaW4sIHBhcm1zKTsKKyAgaWYgKGF1dGhDb21tYW5k
ICE9IE5VTEwpCisgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwgKCZp
biwgYXV0aENvbW1hbmQpOwogICBpZiAoaW4uZXJyb3IgIT0gMCkKICAgICByZXR1cm4gVFBNX1JD
X0ZBSUxVUkU7CiAKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
