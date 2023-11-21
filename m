Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78E88C61D90
	for <grub-devel@archiver.kernel.org>; Tue, 21 Nov 2023 16:22:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5TVA-0002B6-Tn; Tue, 21 Nov 2023 11:21:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r5TV1-0002AD-Th
 for grub-devel@gnu.org; Tue, 21 Nov 2023 11:21:21 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r5TUz-0008Nf-2w
 for grub-devel@gnu.org; Tue, 21 Nov 2023 11:21:19 -0500
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E29EE3F5D7
 for <grub-devel@gnu.org>; Tue, 21 Nov 2023 16:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700583669;
 bh=/IAleI5EULsH1HgdL/yeOhjU9dH1G1DAxxJhY1/IZhI=;
 h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type;
 b=JIFxDOO1Xjrsszqst+UDsL3oGXCLUdrIU1aATBx0x6R89PXeFevKExQp4oseYbp5T
 lh1AvHtw+ng7atm+hs1amcSTA2ZDa4qVAokc3yNrj5OzjYAA/4uzFZ+bxJwy/u3LDc
 XjGu1p2vsmcKxauWRfM4Zne5ifD4LYDJJnuwBZ165StKXCU8ypi896Dz7w0/AiplXU
 9pDP1+9+Dpbv4ZGg/ZneIIJZQRGXDTB75b61VxxWcGwxjiC3iuMkmBdataqBK4Oebv
 kAXRxDq7zaDLFhwoTIbcOU9AJ+WZlkLxqf67+a6NO7eLl3SghbN9JNCVR6yQixs5ei
 /SBnAbhaghm3g==
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-6ce270bc429so6043525a34.2
 for <grub-devel@gnu.org>; Tue, 21 Nov 2023 08:21:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700583669; x=1701188469;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/IAleI5EULsH1HgdL/yeOhjU9dH1G1DAxxJhY1/IZhI=;
 b=NfL0YC8A64dqI0E0ru+vNMEOMR02TJbKoeDhLOwtlDxw0b6bnwYlLaGHA1RozZVfJi
 kWzF/X9Pw+H5h1Azo7ZEVBSaoi9VVGLzTyyFKLoCkGLAv5boZBGC9HMjlZT7XOWdDkxb
 nxHI6IIn745N+f3iW4iQHqa8N+RmBUhcDFwiQajXYelYuELkuDG8hDfwoJUwGRZEo2rR
 fZLwye8cAtnuwxl8ltrj25A/NrujqUfXKZwF9qBCqJCnzpkgRkibtA5eoXGcaCpwnomb
 2yW19u6ZZqc0Yi2UnP3KizGyajbCeNkg2cb2c5FthoeWnL3TRJPE3QLFHDaIUbw1IeMG
 hdlQ==
X-Gm-Message-State: AOJu0Yy05f1Ds3qDECHZKCB7wnwpTmuklOV1n0UE+OvwjdruEX5dQPp6
 SfFQQPtDGKOq6ymrzUhHHKYPllNnlJkVK+ddKdgs0wPxZ55coITh6t9ayaTD7wmXfLYMrQPdc5e
 1IMpJMv99XqjqPnCgeR3QN9k43gylT/JFxgPv/32/Rdu/bIbKB/NI/sg=
X-Received: by 2002:a05:6871:8a0:b0:1f9:6d7d:b27b with SMTP id
 r32-20020a05687108a000b001f96d7db27bmr2684708oaq.0.1700583668952; 
 Tue, 21 Nov 2023 08:21:08 -0800 (PST)
X-Google-Smtp-Source: AGHT+IE0YdJQ4jv39i3NFfIhoBvvL4NISo9hoBKBzbFMDdP7nrid/XR68J3lju+VP6+yOwglDOkBFM5qDFiUBQxRW8o=
X-Received: by 2002:a05:6871:8a0:b0:1f9:6d7d:b27b with SMTP id
 r32-20020a05687108a000b001f96d7db27bmr2684691oaq.0.1700583668733; Tue, 21 Nov
 2023 08:21:08 -0800 (PST)
MIME-Version: 1.0
From: Mate Kukri <mate.kukri@canonical.com>
Date: Tue, 21 Nov 2023 16:20:58 +0000
Message-ID: <CAAfJHtrqkM65==n6ta1O5w07KGyMw5GCrPKLLv7u6_kL+-oVsQ@mail.gmail.com>
Subject: [PATCH] grub-install: Delay copying files to grubdir after
 install_device was validated.
To: grub-devel@gnu.org
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_SORBS_WEB=1.5, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

UHJldmlvdXNseSBncnViLWluc3RhbGwgY29waWVkIG1vZHVsZXMgdG8gZ3J1YmRpciBiZWZvcmUg
ZG9pbmcgYW55IHZhbGlkYXRpb24gb24KdGhlIGluc3RhbGxfZGV2aWNlLgoKV2hlbiBncnViLWlu
c3RhbGwgd2FzIGNhbGxlZCB3aXRoIGFuIGludmFsaWQgaW5zdGFsbF9kZXZpY2UsIG1vZHVsZXMK
d2VyZSBhbHJlYWR5IGNvcGllZCB0byAvYm9vdCBiZWZvcmUgaXQgZm91bmQgb3V0IGFuZCB3YXMg
Zm9yY2VkIHRvIHJlbHkKb24gYXRleGl0IHJvbGxiYWNrLgoKVGhpcyBwYXRjaCBkZWxheXMgY29w
eWluZyB0aGUgbW9kdWxlcyBhZnRlciBhdCBsZWFzdCBzb21lIGluc3RhbGxfZGV2aWNlCnZhbGlk
YXRpb24gd2FzIGRvbmUsIGFuZCB0aHVzIHJlZHVjZXMgcmVsaWFuY2Ugb24gc3VjY2Vzc2Z1bCBy
b2xsYmFjay4KLS0tCiB1dGlsL2dydWItaW5zdGFsbC5jIHwgMTQgKysrKysrKy0tLS0tLS0KIDEg
ZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggNTY1NTA1
ZmQyLi40MDAwNzgxYzkgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKKysrIGIvdXRp
bC9ncnViLWluc3RhbGwuYwpAQCAtMTQyOSwxMyArMTQyOSw2IEBAIG1haW4gKGludCBhcmdjLCBj
aGFyICphcmd2W10pCiAgICAgICAgfQogICAgIH0KCi0gIGdydWJfaW5zdGFsbF9jb3B5X2ZpbGVz
IChncnViX2luc3RhbGxfc291cmNlX2RpcmVjdG9yeSwKLSAgICAgICAgICAgICAgICAgICAgICAg
ICAgZ3J1YmRpciwgcGxhdGZvcm0pOwotCi0gIGNoYXIgKmVudmZpbGUgPSBncnViX3V0aWxfcGF0
aF9jb25jYXQgKDIsIGdydWJkaXIsICJncnViZW52Iik7Ci0gIGlmICghZ3J1Yl91dGlsX2lzX3Jl
Z3VsYXIgKGVudmZpbGUpKQotICAgIGdydWJfdXRpbF9jcmVhdGVfZW52YmxrX2ZpbGUgKGVudmZp
bGUpOwotCiAgIHNpemVfdCBuZGV2ID0gMDsKCiAgIC8qIFdyaXRlIGRldmljZSB0byBhIHZhcmlh
YmxlIHNvIHdlIGRvbid0IGhhdmUgdG8gdHJhdmVyc2UgL2RldgpldmVyeSB0aW1lLiAgKi8KQEAg
LTE1NTcsNiArMTU1MCwxMyBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQogICAgICAg
IH0KICAgICB9CgorICBncnViX2luc3RhbGxfY29weV9maWxlcyAoZ3J1Yl9pbnN0YWxsX3NvdXJj
ZV9kaXJlY3RvcnksCisgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViZGlyLCBwbGF0Zm9y
bSk7CisKKyAgY2hhciAqZW52ZmlsZSA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgZ3J1YmRp
ciwgImdydWJlbnYiKTsKKyAgaWYgKCFncnViX3V0aWxfaXNfcmVndWxhciAoZW52ZmlsZSkpCisg
ICAgZ3J1Yl91dGlsX2NyZWF0ZV9lbnZibGtfZmlsZSAoZW52ZmlsZSk7CisKICAgY2hhciAqZWZp
X3NpZ25lZCA9IE5VTEw7CiAgIHN3aXRjaCAocGxhdGZvcm0pCiAgICAgewotLQoyLjM5LjIKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
