Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F3859CA0FFE
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:47:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKnB-0004SK-5f; Tue, 02 Sep 2025 02:46:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmj-00040e-L7
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:31 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmh-0001IR-Db
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:29 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3cbb3ff70a0so3113375f8f.2
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:46:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756795586; x=1757400386; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8OEYKmC8I//Ot0k+5TtVlQ7DA7XRG1wCGGIlI6QlzTI=;
 b=e2AVYG/B95ksCObid7JU/h5HwTZnlO7FkClnk5rjdtBI7Huv+OLkM36tBJYfOlSili
 lF+SmJubyUs4Dhn9nxcHXvxVSNIDdaty1E7qJJ4HW2MFIQ+hnKySEbDd0DLVT/3rBuWq
 R4PLvwaey6ajpu2V8SrZ94VxKn65cXU5NrM5T8uRoDlXD6I5sCyMU/JU64bx4vJ4ffQ9
 WQyvUmrIZFc13mK3x6SfwXpDk8JPyk+lYwLRZwEmdpG9FanlojPsGUiiBqxsyv+ymmBT
 tNoymvhCm8WtfmKazCRscClfWtLKC/vgJvGMKcRI38CguIRP9fZ2cN/3HoKdhDyrHSJn
 GWfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756795586; x=1757400386;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8OEYKmC8I//Ot0k+5TtVlQ7DA7XRG1wCGGIlI6QlzTI=;
 b=R/wWQIIYKoIftVzcB2vn7POmb64FcXyRQZqFNsaI/AL3Tfh5gdXcSV9W46iiiG+hZX
 ai3rixtPMozUE0lJfUN4DzHqpxrDR4CvD+B2JIHvqS9If9XHPGjUJL8eD8XcLqmEWHv+
 jT/wm9Pwh6fTkrb224UXsyIyf/MsjeuZzv6AwLabkBHHZfe8RaQP2Jdnr0SQACrAT0mQ
 fzIHBFiwuAlqYAEJFr1tNsryatpc1+YBB3mNpUWFQAoOQsk7l8wlUnxqxoeuPxiF9cC6
 0b+RlvSggMVDJsawpDEesz8UT+k98fvwSW8y4S9liqk2ps4YlDFf5SCenE5c8BG+fP8D
 fMWA==
X-Gm-Message-State: AOJu0YxLuASFDKNKpjCW7Xz1U+f2NllKNS2bm0jxYq8ZfEXchW3wtNT3
 NSFmV5+8k8c+znMMrwrxRf2+SFtje4l+D/iW47Ec8gJ20s7SjFG60BEhzFePmlpVx/JZgsPiVNf
 sZmCq
X-Gm-Gg: ASbGncu0zqYwy8ygyLst4MCVNLDvmO26CTk2eODMcG/9F1cxfxiP2VGNxoQX+BJ6Rt2
 pYk77oMAz8s/iPUKfAwH5HDYefYdJnPoMCJ+so0GCFPzjwVQz2L75bvrpfMXb7yit8Jr2FwpFxF
 i9tzxOxYNU2fQbPgaazVhiuBG9nXUDWTu3Pl0o/M27gBjBBw1DdwF8ogDZuzPD1I8BjDjpwiyUx
 Sf55HbhZBgOOoRFAkkNcN7B0QusaI0CbEsJYUky1qjQXL7cETxsv54/RJnX/m7lHuIJLQ7CU1rc
 IZo7Y7q2aPquhAnjZYugx3dvLjv+pZKOfvTTLZ9XR+aZpctSGv9Ee7tnGPbBcmJMWnM6WmtO/a4
 ItY8+FbK3JtERNVWvte6k2ESLgRis6fR/d2qonRUGKxdXjrtTBjfEhDZWhWBZviHJagVOxCAA97
 6DXkbqqtNJafiSjd2+VtySdIYiHg==
X-Google-Smtp-Source: AGHT+IFUyBoB9Jv9nbsXFWEtMgitP35OdF8ildRhDqpvlyk7JgmyqxoUVyUlaHbgrIl2VveXhqvOLg==
X-Received: by 2002:a05:6000:1ace:b0:3cd:4ff9:c49c with SMTP id
 ffacd0b85a97d-3d1dd81d929mr6386224f8f.1.1756795585639; 
 Mon, 01 Sep 2025 23:46:25 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24905da1884sm123121185ad.95.2025.09.01.23.46.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:46:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 6/8] util/grub-editenv: wire list_variables to optional
 fs_envblk
Date: Tue,  2 Sep 2025 14:46:02 +0800
Message-ID: <20250902064605.206895-7-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250902064605.206895-1-mchang@suse.com>
References: <20250902064605.206895-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=mchang@suse.com; helo=mail-wr1-x429.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIGxpc3RfdmFyaWFibGVzIHNvIHRoYXQgaXQgYWxzbyBwcmludHMg
ZW50cmllcyBmcm9tCnRoZSBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIG9uZSBpcyBw
cmVzZW50LiBUaGUgZnVuY3Rpb24gZmlyc3QKbGlzdHMgYWxsIHZhcmlhYmxlcyBmcm9tIHRoZSBm
aWxlIGJhc2VkIGVudmJsaywgdGhlbiBpdGVyYXRlcyBvdmVyIHRoZQpleHRlcm5hbCBlbnZibGsg
YW5kIHByaW50cyB0aG9zZSBhcyB3ZWxsLgoKVGhlIG91dHB1dCBmb3JtYXQgcmVtYWlucyB0aGUg
c2FtZSBhcyBiZWZvcmUuIFRoZSBjaGFuZ2UgbWFrZXMgaXQKcG9zc2libGUgdG8gaW5zcGVjdCB2
YXJpYWJsZXMgcmVnYXJkbGVzcyBvZiB3aGV0aGVyIHRoZXkgYXJlIHN0b3JlZCBpbgp0aGUgZmls
ZSBlbnZibGsgb3IgaW4gdGhlIHJlc2VydmVkIGJsb2NrLgoKU2lnbmVkLW9mZi1ieTogTWljaGFl
bCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBh
MTNAZ21haWwuY29tPgotLS0KIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCA3ICsrKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVu
di5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCBiMmFhYzhlMWYuLjQxNWMxYmZkZiAxMDA2
NDQKLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWItZWRpdGVudi5jCkBA
IC0zMzMsMTAgKzMzMywxNyBAQCBzdGF0aWMgdm9pZAogbGlzdF92YXJpYWJsZXMgKGNvbnN0IGNo
YXIgKm5hbWUpCiB7CiAgIGdydWJfZW52YmxrX3QgZW52YmxrOworICBncnViX2VudmJsa190IGVu
dmJsa19mcyA9IE5VTEw7CiAKICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAobmFtZSk7Cisg
IGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsaywgJmVudmJsa19mcywgcmVhZF9lbnZibGtfZnMp
OwogICBncnViX2VudmJsa19pdGVyYXRlIChlbnZibGssIE5VTEwsIHByaW50X3Zhcik7CiAgIGdy
dWJfZW52YmxrX2Nsb3NlIChlbnZibGspOworICBpZiAoZW52YmxrX2ZzKQorICAgIHsKKyAgICAg
IGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsa19mcywgTlVMTCwgcHJpbnRfdmFyKTsKKyAgICAg
IGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGtfZnMpOworICAgIH0KIH0KIAogc3RhdGljIHZvaWQK
LS0gCjIuNTAuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
