Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C951C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 19:21:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxuHv-0004Gx-U0; Tue, 31 Oct 2023 15:20:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuHu-0004Ff-Ov
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:20:30 -0400
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuHt-0001mm-34
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:20:30 -0400
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-6b1d1099a84so6051932b3a.1
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 12:20:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698780027; x=1699384827; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=b4Gl4Zrqhx4+EzbkSWUxN5lyNUGefr/Lk/2aWVwdLoU=;
 b=dNKyGHTV7cchcDhItAFRbq7L8hwr/8UV54DCU7ihbXaGypYeQYQvz50LRTv6UeVgXO
 QDMZ29SRcLWfVwb8z0sD/kdPWSQlX1pzjUcZYrT2ofFXkHBUxMJtgVDLdS8AtKSkkqwz
 XU7Hqs5n2hrLq6jYIVd51XJUDTky9wl8t0u9TEH92taAETwa9K9uxwxjQsmxPZ0ZT/Ok
 KswE4mygyMcvwR6PMx8dHcqaSs+eSHGqUaWfLB7zIBjcdkQTAc86G2CxG99wOdtmRwCO
 Y+OcBA9Rg/YpS1RPvcOKE5IuK181/QBsM5iy0cOY0Dgf1/eSCb8FUqNla9+hRbkS8eWN
 qE9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698780027; x=1699384827;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=b4Gl4Zrqhx4+EzbkSWUxN5lyNUGefr/Lk/2aWVwdLoU=;
 b=Lnzp6SdKiCCI2aS/3XEYKg647AUX8QU3vZPRu9Q8xjT1Q7PnFMG/2YRq1wKoF6agFx
 24Iq6Yrkdk1wagcV7o3YfHLXqqsivfsVXmt4hTg+crKvG17wyJzrbS5eQTQsH2Q1Uk+E
 lAYVQYplqCy4ZdfD/SrNOrpgnSvcIb/9oJAS68HXqLOX7gHLHLX25MYWI2HGm+2T/6S3
 0MKZRKzrjcZVbn34RhJvasQcM8YbQOzsp2sAIJ7NMmv6auj8UahJNOTNJC2GpSgsiwSk
 xEWakv52rvm2BxR9KBNFPVL7YP4uHt97bhWKtC6UjD8/11ah9xaceCsu+HYEp/1PKai4
 pWgQ==
X-Gm-Message-State: AOJu0YxevtyxaJmRQjDJTFeMW9ok1bcenlI0C2Nzp7QnNw55Ib2Iy4qZ
 GQ1F0/IhTLX9qXkYN96SnmzholwjPQy9uEGGVf+uJsazjh1HwUBT
X-Google-Smtp-Source: AGHT+IH+wC/iEW9gp9ZPQpXIewL0pSIIeoNP78MnZAIQvO7/D1whaibWnETuxX8CDtnvHvQaFdUuRJ41xLXGGrFXTAU=
X-Received: by 2002:a05:6a21:66cb:b0:180:eef7:b3dc with SMTP id
 ze11-20020a056a2166cb00b00180eef7b3dcmr3281237pzb.13.1698780026620; Tue, 31
 Oct 2023 12:20:26 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 20:20:14 +0100
Message-ID: <CAEaD8JMLsYauLmh46t8vcVTf8cdMV0LVbfOLD3+GVuAyi4-KrQ@mail.gmail.com>
Subject: [PATCH] acpi: Mark MADT entries as packed.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000000a56370609080c09"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x42f.google.com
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

--0000000000000a56370609080c09
Content-Type: text/plain; charset="UTF-8"

No alignment is guaranteed and in fact on my ia64 sapic is aligned
to 4 bytes instead of 8 and causes a trap. It affects only rarely used
lsacpi command and so went unnoticed.

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000000a56370609080c09
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-acpi-Mark-MADT-entries-as-packed.patch"
Content-Disposition: attachment; 
	filename="0001-acpi-Mark-MADT-entries-as-packed.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_loepr9az0>
X-Attachment-Id: f_loepr9az0

RnJvbSA5ZDAzYWIwNGRmM2I3MjMwNThmYjBiN2MzMDU3NmUxMzMwY2JhZDVkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVHVlLCAzMSBPY3QgMjAyMyAxODoyNzoxOSArMDEwMApTdWJqZWN0OiBbUEFUQ0hd
IGFjcGk6IE1hcmsgTUFEVCBlbnRyaWVzIGFzIHBhY2tlZC4KCk5vIGFsaWdubWVudCBpcyBndWFy
YW50ZWVkIGFuZCBpbiBmYWN0IG9uIG15IGlhNjQgc2FwaWMgaXMgYWxpZ25lZAp0byA0IGJ5dGVz
IGluc3RlYWQgb2YgOCBhbmQgY2F1c2VzIGEgdHJhcC4gSXQgYWZmZWN0cyBvbmx5IHJhcmVseSB1
c2VkCmxzYWNwaSBjb21tYW5kIGFuZCBzbyB3ZW50IHVubm90aWNlZC4KClNpZ25lZC1vZmYtYnk6
IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGluY2x1ZGUvZ3J1
Yi9hY3BpLmggfCAxMCArKysrKy0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCsp
LCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9hY3BpLmggYi9pbmNs
dWRlL2dydWIvYWNwaS5oCmluZGV4IDE3YWFkYjgwMi4uODcyMjBlMzM3IDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvYWNwaS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9hY3BpLmgKQEAgLTExMiw3ICsx
MTIsNyBAQCBzdHJ1Y3QgZ3J1Yl9hY3BpX21hZHRfZW50cnlfbGFwaWMKICAgZ3J1Yl91aW50OF90
IGFjcGlpZDsKICAgZ3J1Yl91aW50OF90IGFwaWNpZDsKICAgZ3J1Yl91aW50MzJfdCBmbGFnczsK
LX07Cit9IEdSVUJfUEFDS0VEOwogCiBzdHJ1Y3QgZ3J1Yl9hY3BpX21hZHRfZW50cnlfaW9hcGlj
CiB7CkBAIC0xMjEsNyArMTIxLDcgQEAgc3RydWN0IGdydWJfYWNwaV9tYWR0X2VudHJ5X2lvYXBp
YwogICBncnViX3VpbnQ4X3QgcGFkOwogICBncnViX3VpbnQzMl90IGFkZHJlc3M7CiAgIGdydWJf
dWludDMyX3QgZ2xvYmFsX3N5c19pbnRlcnJ1cHQ7Ci19OworfSBHUlVCX1BBQ0tFRDsKIAogc3Ry
dWN0IGdydWJfYWNwaV9tYWR0X2VudHJ5X2ludGVycnVwdF9vdmVycmlkZQogewpAQCAtMTQ4LDcg
KzE0OCw3IEBAIHN0cnVjdCBncnViX2FjcGlfbWFkdF9lbnRyeV9zYXBpYwogICBncnViX3VpbnQ4
X3QgcGFkOwogICBncnViX3VpbnQzMl90IGdsb2JhbF9zeXNfaW50ZXJydXB0X2Jhc2U7CiAgIGdy
dWJfdWludDY0X3QgYWRkcjsKLX07Cit9IEdSVUJfUEFDS0VEOwogCiBzdHJ1Y3QgZ3J1Yl9hY3Bp
X21hZHRfZW50cnlfbHNhcGljCiB7CkBAIC0xNjAsNyArMTYwLDcgQEAgc3RydWN0IGdydWJfYWNw
aV9tYWR0X2VudHJ5X2xzYXBpYwogICBncnViX3VpbnQzMl90IGZsYWdzOwogICBncnViX3VpbnQz
Ml90IGNwdV91aWQ7CiAgIGdydWJfdWludDhfdCBjcHVfdWlkX3N0clswXTsKLX07Cit9IEdSVUJf
UEFDS0VEOwogCiBzdHJ1Y3QgZ3J1Yl9hY3BpX21hZHRfZW50cnlfcGxhdGZvcm1faW50X3NvdXJj
ZQogewpAQCAtMTcyLDcgKzE3Miw3IEBAIHN0cnVjdCBncnViX2FjcGlfbWFkdF9lbnRyeV9wbGF0
Zm9ybV9pbnRfc291cmNlCiAgIGdydWJfdWludDhfdCBzYXBpY192ZWN0b3I7CiAgIGdydWJfdWlu
dDMyX3QgZ2xvYmFsX3N5c19pbnQ7CiAgIGdydWJfdWludDMyX3Qgc3JjX2ZsYWdzOwotfTsKK30g
R1JVQl9QQUNLRUQ7CiAKIGVudW0KICAgewotLSAKMi4zOS4yCgo=
--0000000000000a56370609080c09
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000000a56370609080c09--

