Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A00C5C19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 13:10:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to081-0003Sj-5L; Fri, 28 Feb 2025 08:10:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <b@horn.uk>) id 1to07z-0003QD-HO
 for grub-devel@gnu.org; Fri, 28 Feb 2025 08:10:07 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <b@horn.uk>) id 1to07x-0007q2-Jq
 for grub-devel@gnu.org; Fri, 28 Feb 2025 08:10:07 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4394a823036so20330985e9.0
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 05:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=horn.uk; s=google; t=1740748202; x=1741353002; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Ozm5iQVAG5fGGqoxLlxoYP8H3b3+CCI8sQHvKFBktC8=;
 b=AIcVc5zxvGduUdsK1s7zPD6V8+WPCUjafkMZxzVh2LVQglAsHHn+cwQiPKDdVA8/Sz
 VCzjJ6QnswAFqT/R1QFODMHubsln/1ebdHH0zgG5mErMgTh79Ttl98GKy6W8d2DqyPyf
 XijbLBQzCE5XB4/q1ZIcU6Dn/P5FLx4tvose/i3TknGIL2M5xfZL+E1sqet1sbyVyC/t
 EcsVY9V9g1MNckO29PL7V8xLLK0YTFkjAA0/YTGXiEim6CWBMk5f/ofsgr6kBLGstqJo
 ZoPyD4rPzFafSl7xLB5FRz+Fwxq8tyF04P9sddkuuSmTtUoZGT3O+GTovC3QLfMUeLy0
 EOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740748202; x=1741353002;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Ozm5iQVAG5fGGqoxLlxoYP8H3b3+CCI8sQHvKFBktC8=;
 b=e6vA9E1ALSfEU7vj39VK3Qnfk4ZxWzeY90Bnvy3HkqwtttfTKXvMFpWH5X6gVpBsvq
 D4Nt68uPhcDt2hqHe7VlTXFtcEzwH6OoovNxGq09aKwg/PNqm21VhIh57p+XDertmKOF
 AB3/lnee705uS2tLxpCPRsG0a6vhg8uEqTffOEldvf3zsb2+OR2cSQAoh7ScFCzIl+lc
 tCus9oLFD92n5W/uojQFPoUhtVYwfP7GboMskwoBRHUJRbK9b161dP9m7o6xG378lm7U
 1ZiZBPsEjB0m1FWxCImaRWCVgwLu3vL34fFODxBcuPVGj9GLStu+kB/10sr9cIOPheY5
 407Q==
X-Gm-Message-State: AOJu0YwbIRUIl6cpwwLGmt15kE9eMoiqptnFwgEIWVXBCxLXim5ws9Ig
 pSVcBRYOTiAxWLzVY7WTEzqrTFwjYblUdwoLZ0tVFoB/sT5wMZL/sogbRNeIZWghQMDbPVQpy1p
 kyG3GJQ==
X-Gm-Gg: ASbGnctJYx15hEF1+NhFGGj8nWtmLDAT8cC+6puuY7QXcQpNQ3fw0e1h6sDWJ0rWnwE
 ewz/BQCCswTRIk4rSCtLJxMxnUDTDT15QmVhBAwlIbZFjMSgfhvI2CtltweLzxm0FHYZsp5UOoz
 WL0BbrnPJIC9YK4yJ5w+RPFlMYI12hqf8h50y4x6S+hmACXG3o7TOgmie8riUYXROyTo3m+TXfj
 Fywfty7gpI0grAAGSP1Nk8is4Lt2oJnQE0wAd1wH5p/2vebF+7h2Q7td0Fz8JjjV3031VliWaP6
 hmPdo/N49wxRPcz5PTdKPdB0RwKCA6TU9qrxZzE+CZ2fTbPZ/Kx6IEkECldH9iLRvVtWX63uTya
 QvIkn0+YX7ecauC+3
X-Google-Smtp-Source: AGHT+IEO03My/GFdTmvdjvr3F1LNg3HTqtT95flV9epc7mzVx5xhhpwy1+jWM9tDzpaFBme8o3zA9A==
X-Received: by 2002:a05:600c:a47:b0:439:969e:d80f with SMTP id
 5b1f17b1804b1-43ba6773869mr29016625e9.31.1740748202037; 
 Fri, 28 Feb 2025 05:10:02 -0800 (PST)
Received: from localhost.localdomain
 (host81-135-239-159.range81-135.btcentralplus.com. [81.135.239.159])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43aba539450sm87068235e9.21.2025.02.28.05.10.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 28 Feb 2025 05:10:01 -0800 (PST)
From: B Horn <b@horn.uk>
To: grub-devel@gnu.org
Cc: B Horn <b@horn.uk>,
	Andreas Klauer <andreas.klauer@metamorpher.de>
Subject: [PATCH] fs/ntfs: Check at->attr_cur after calling next_attribute()
Date: Fri, 28 Feb 2025 13:07:06 +0000
Message-ID: <20250228130739.84606-2-b@horn.uk>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::329; envelope-from=b@horn.uk;
 helo=mail-wm1-x329.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gc29tZSBOVEZTIHZvbHVtZXMgR1JVQiB3b3VsZCBlbnRlciBhbiBpbmZpbml0ZSBsb29wIHdo
ZW4KbmV4dF9hdHRyaWJ1dGUoKSByZXR1cm5lZCBOVUxMLCB3aGljaCBjYW4gaGFwcGVuIGluIG5v
cm1hbCBjYXNlcyB3aGVuCnRoZSBlbmQgb2YgdGhlIGF0dHJpYnV0ZSBsaXN0IGlzIHJlYWNoZWQu
ClRoaXMgd291bGQgdHJpZ2dlciBhIE5VTEwgZGVyZWYsIGJ1dCBhcyB0aGUgbnVsbCBwYWdlIGlz
IG1hcHBlZCBvbiB0aGUKbWFqb3JpdHkgb2YgZmlybXdhcmUsIGFuIGluZmluaXRlIGxvb3Agd291
bGQgb2NjdXIgYXMgdGhlIHdoaWxlIGxvb3AKZGlkbid0IG1ha2UgYW55IHByb2dyZXNzLgoKRml4
aW5nIHRoaXMgYnkgdmVyaWZ5aW5nIHRoZSB2YWx1ZSBvZiBhdC0+YXR0cl9jdXIgb24gdGhlIG5l
eHQgaXRlcmF0aW9uCm9mIHRoZSBsb29wLCBhZnRlciBpdCBoYXMgYmVlbiBzZXQgdG8gdGhlIHJl
c3VsdCBvZiBuZXh0X2F0dHJpYnV0ZSgpLgpBbHNvIHJlbW92aW5nIHRoZSByZWR1bmRhbnQgY2hl
Y2sgYWdhaW5zdCBtZnRfZW5kIGFzIHRoZQpuZXh0X2F0dHJpYnV0ZSgpIHNob3VsZCBoYW5kbGUg
dGhhdCBub3cuCkEgcG9pbnRlciB0byB0aGUgZW5kIG9mIHRoZSBidWZmZXIgaXMgc3RvcmVkIGlu
IGF0LT5lbmQsIHdoaWNoIGlzCmluaXRpYWxpemVkIHRoZSBzYW1lIHdheSBhcyBtZnRfZW5kIHdh
cy4KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRleC5waHA/NjY4NTUK
ClJlcG9ydGVkLWJ5OiBBbmRyZWFzIEtsYXVlciA8YW5kcmVhcy5rbGF1ZXJAbWV0YW1vcnBoZXIu
ZGU+ClNpZ25lZC1vZmYtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgotLS0KIGdydWItY29yZS9mcy9u
dGZzLmMgfCA1ICstLS0tCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDQgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL250ZnMuYyBiL2dydWItY29yZS9mcy9u
dGZzLmMKaW5kZXggOTYwODMzYTM0Li43NzUzMWU2MjcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9m
cy9udGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwpAQCAtMzExLDggKzMxMSw2IEBAIGZy
ZWVfYXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCkKIHN0YXRpYyBncnViX3VpbnQ4X3Qg
KgogZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0
cikKIHsKLSAgZ3J1Yl91aW50OF90ICptZnRfZW5kOwotCiAgIGlmIChhdC0+ZmxhZ3MgJiBHUlVC
X05URlNfQUZfQUxTVCkKICAgICB7CiAgICAgcmV0cnk6CkBAIC0zODYsOCArMzg0LDcgQEAgZmlu
ZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKICAg
ICAgIHJldHVybiBOVUxMOwogICAgIH0KICAgYXQtPmF0dHJfY3VyID0gYXQtPmF0dHJfbnh0Owot
ICBtZnRfZW5kID0gYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdS
VUJfTlRGU19CTEtfU0hSKTsKLSAgd2hpbGUgKGF0LT5hdHRyX2N1ciA8IG1mdF9lbmQgJiYgKmF0
LT5hdHRyX2N1ciAhPSAweEZGKQorICB3aGlsZSAoYXQtPmF0dHJfY3VyICYmICphdC0+YXR0cl9j
dXIgIT0gMHhGRikKICAgICB7CiAgICAgICBhdC0+YXR0cl9ueHQgPSBuZXh0X2F0dHJpYnV0ZSAo
YXQtPmF0dHJfY3VyLCBhdC0+ZW5kKTsKICAgICAgIGlmICgqYXQtPmF0dHJfY3VyID09IEdSVUJf
TlRGU19BVF9BVFRSSUJVVEVfTElTVCkKLS0gCjIuNDguMQoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
