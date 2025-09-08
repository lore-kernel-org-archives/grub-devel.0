Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC2BDCA1017
	for <grub-devel@archiver.kernel.org>; Mon,  8 Sep 2025 01:05:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvQIr-0000du-Pi; Sun, 07 Sep 2025 21:04:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uvQIm-0000dT-B4
 for grub-devel@gnu.org; Sun, 07 Sep 2025 21:04:12 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uvQIc-0000MC-9S
 for grub-devel@gnu.org; Sun, 07 Sep 2025 21:04:11 -0400
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-b00a9989633so726953866b.0
 for <grub-devel@gnu.org>; Sun, 07 Sep 2025 18:04:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1757293435; x=1757898235; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=VhMyPc2C+ot570zRXF5bqzhetm+bo26c+zynGzxaQjM=;
 b=OS11bKhVHrGOk25v/75Bjv7o7s5SWZtnKCq64nVncT7VqAEDnsvZ3AQ4+rglfuw+xO
 rtqI610rHJ/Nf2ET/Sr5ID4AyDiijkDgLQimLfZ+zAML8fFS6HDdImboZLgvHuE1cL7G
 sndrPZA1NsRxYnStLR0AT4gRbfr6XSEwCNegC+rsQdTPBMX/AcLNzyNjE0TQN9f91rY7
 LCE0hluXOVJVRPtm15RdtP35rfr8raPIB3I7WQP74TrCRILbDdN8uXUgbFIgmOyQ3sBB
 8Y/rYQEPHqAbedm/F7REctj5kezizPx6DPkklyfttc8F4wv6EHAW67EchLWBY1i1/U9T
 JSZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757293435; x=1757898235;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=VhMyPc2C+ot570zRXF5bqzhetm+bo26c+zynGzxaQjM=;
 b=gIoebC07zOLQcNtS0ViTgH4dnkXuWrOGnaV3d/rF8QjG8FGLLaygNLgrEAet3JUA6U
 suFfgFIUVnqOfxKD592M02/jl18rI2KW8bvwhfMwJkCYab6qMKljAPiKD/UQbJON70bl
 hlM3AB6q4Gu4VrvjEnDw/zb2E5wnyHMEl3gfQrMEYWyXztowu3FqER1qyzbO9Dse1MN6
 QgU9coCwVd1I5hwPoG3YNGZ67NfM3jfhRgeXTOjaFNhl/9goFM/xbbOK8CJBgKsHJkBI
 ysFBc4TII0lYY0TPBUssGoS42Ws5E9oZiOxNjv8u+3LuIhPgE8HsQh27CExUfwpoTCjw
 1LKQ==
X-Gm-Message-State: AOJu0YwbiXFVGyRkUrjJnDUJUO8fxQMmEJcrocIzXW2EvyetE3KWzD8b
 0xnSS3Fn75XBcxVOzHIigK9P35GnYNXh0t0vfh7ooIxifAjN3xI4O+FNkm8UTlLFFaGI4VFFfR7
 Zj1xBcjt/sNwwrdDwbtUXRebLaZWL7CjSCv1J
X-Gm-Gg: ASbGnctS3LnEwe0eQDpMR7yvC8TNxhy3qsc7MPkyJB4jvdMp9TTQHeTxch6/hc1AIvh
 ksgTPLHU604lNc1l3oauBLyW2062Ao0uCCb8sMjLinHkQAyJlunjXxxeqNetq9gtTAmrOgWKd6R
 /xqQrRTnxgRVgmJ/02nWAy4RTS2jTk64QD7xhjZ2aKETI/N3c7//3arrMHVyg6sFH42Wj88lQ0r
 nLlw7pV3wOZpIt0Jg==
X-Google-Smtp-Source: AGHT+IG2UA6ahXSto7PozTtBkhtDWUr73jhMOVl3jPvYctj1jFWYoJSHu3pUsOxzKiebCtTGknRyZmiVuXSyA+3Sba0=
X-Received: by 2002:a17:907:7f0a:b0:afe:8420:1152 with SMTP id
 a640c23a62f3a-b04931f512emr1106787866b.18.1757293435133; Sun, 07 Sep 2025
 18:03:55 -0700 (PDT)
MIME-Version: 1.0
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sun, 7 Sep 2025 20:03:43 -0500
X-Gm-Features: Ac12FXxPQEYeXv7eokefU1JWrAch4y2pwPLQJaKHpUaL5g7PbKuBRtq047nIwPo
Message-ID: <CA+04=DbR5kPWe0uos0p_t_6QdKqmdLn4rOxAVouiZED0jmK5NQ@mail.gmail.com>
Subject: GRUB GIT Slowness - Savannah New Paths for RO Clones?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGVsbG8sCgpUb2RheSBhdCBvbmUgcG9pbnQsIHdoaWxlIHRyeWluZyB0byBjbG9uZSBHUlVCIEdJ
VCBhcyB3ZWxsIGFzIEdOVUxJQgpHSVQgKGZyb20gYm9vdHN0cmFwKSBJIHdhcyBnZXR0aW5nIHNv
bWUgdmVyeSBzbG93IHBlcmZvcm1hbmNlLgoKSSBzdHVtYmxlZCB1cG9uIGEgcG9zdCBmcm9tIFNh
dmFubmFoIFVzZXJzOiAiQ0dJVCBhbmQgR0lUV0VCIG1pcnJvcnMgYWN0aXZhdGVkIjoKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9zYXZhbm5haC11c2Vycy8yMDI1LTA1L21zZzAw
MDAyLmh0bWwKCkl0IGluZGljYXRlcyBzb21lIG5ldyBsaW5rcyAoZm9yIHJlYWQtb25seSBjbG9u
ZXMgcGVyaGFwcyksIHdoaWNoIGdhdmUKbWUgc2lnbmlmaWNhbnRseSBpbXByb3ZlZCBjbG9uZSBw
ZXJmb3JtYW5jZS4uLiBmb3IgR1JVQiBpdCB3YXM6Cmh0dHBzOi8vaHR0cHMuZ2l0LnNhdmFubmFo
LmdudS5vcmcvZ2l0L2dydWIuZ2l0CihjZ2l0IGxpbms6IGh0dHBzOi8vY2dpdC5naXQuc2F2YW5u
YWguZ251Lm9yZy9jZ2l0L2dydWIuZ2l0KQoKSSBhc3N1bWUgZm9yIEdOVUxJQiBpdCB3b3VsZCBi
ZToKaHR0cHM6Ly9odHRwcy5naXQuc2F2YW5uYWguZ251Lm9yZy9naXQvZ251bGliLmdpdAoKU2hv
dWxkIHRoZSBpbnN0cnVjdGlvbnMgaGVyZTogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2dpdC8/
Z3JvdXA9Z3J1YgpiZSB1cGRhdGVkIHRvIHBvaW50IHRvIHRoZSBuZXcgbGluaz8gQWxzbywgd2Ug
Y291bGQgdGhpbmsgYWJvdXQKdXBkYXRpbmcgdGhlIGJvb3RzdHJhcCBjbG9uZSBVUkwgZGVmYXVs
dCBmb3IgR05VTElCLgoKSXJvbmljYWxseSwgSSBzZWUgYW4gdXBkYXRlIHdhcyBqdXN0IG1hZGUg
bGVzcyB0aGFuIHR3byBob3VycyBhZ28gdG8KR05VTElCJ3MgdmVyc2lvbiBvZiBib290c3RyYXAg
dG8gbWFrZSB0aGlzIGNoYW5nZToKaHR0cHM6Ly9jZ2l0LmdpdC5zYXZhbm5haC5nbnUub3JnL2Nn
aXQvZ251bGliLmdpdC9jb21taXQvP2lkPTE1M2YwYjcwMDNjMjNhODEzODI1M2RjNDIwYTRjN2E3
ZDY4MmEyZmEKClBsZWFzZSBsZXQgbWUga25vdyBpZiB5b3UnZCBsaWtlIG1lIHRvIHN1Ym1pdCBh
IHBhdGNoIGZvciB0aGUgR1JVQgpkb2NzLi4uIEkgZG9uJ3QgaGF2ZSB0aGUgYWJpbGl0eSB0byBj
aGFuZ2UgdGhlIHdlYnNpdGUgY29udGVudCB0aG91Z2gsCkkgYXNzdW1lIHRoYXQnZCBiZSBEYW5p
ZWw/CgoKVGhhbmtzLApBbmRyZXcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
