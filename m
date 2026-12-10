Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991F7606A325
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA5c7J7b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1s-0007DC-1l; Thu, 10 Dec 2026 08:17:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm7-0004mj-6H
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:15 -0500
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm5-0002Uw-Jy
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:14 -0500
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-86346e86670so282774a34.3
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892311; cv=none;
 d=google.com; s=arc-20260327;
 b=sjEsKPUFKkw518jnRpAbbdRDQY+oCYrK6jlHqFiR3Fvy1yF8nquhEI3Gbo22+1q6Kn
 4JlAcTott/iHvTspoX65jQQhvOkgGTGCHAQBhe35oYdKIHGENuptZlp/dUkeq+HcBSr1
 5wda+ZoJUu4i2ZbzAzsL74nIYXhaq2Dw4PkosmyGjUu06yL/3JpIXDHZ2X54RiuGaWVd
 VrTae5obkZk5JiRcJWG0Ou+mIsx7WKg/gOawiRf/a4+rZGYb/ye0iZzL7D7XxyxxPvRd
 0tCzU/dPOvT2DfBkobE295MSVqShUHuT7tQBI4kQqwXUlW766UwP8mNnjCQ7SO/0g8XH
 TR8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=ibcpUskM8FVFlP8zxs0+lJlfCJLDicoeOgXgSKpZwqA=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=tC6ip94wq0dUzvD1tQBUcHWWQCybzlilGESmhQIGd0fbKUUk2BqlpTzgnplbSy1H8b
 mXDST8PnEcX2imjysFM9XocMglJk+8BW+4it6eGIYpG6S0Nmum2rSoFR3SunkZoEn0a+
 hxeyKSc3kYM9r9Yhef3tgm8PNII6mx+gr84wWPSQTVth7PTtEDCNo925UxgoQOJn9WlS
 xliLIQQy2/Npda+EZ+Q/vwC6v6DIymlOE0Txz4XVMgyl/vmC1hEZcoi4dBwjW9UwCNZT
 EhiEjdhSKFGEFjc4ev3rchGvcn5PdBRmRj2Ff86myhcBtKA9AOl+D9bYaMVRr/KsAWGv
 cLMQ==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892311; x=1797497111; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ibcpUskM8FVFlP8zxs0+lJlfCJLDicoeOgXgSKpZwqA=;
 b=MA5c7J7bWyNMAifdDFJVVMtL4OANLSZ7K9Ge4OXQ9Bm7nFYkLqzVNUAhaQ9EcwSJDg
 LXf12BwNOqsAdSmkpqIEsvHYfAoVrbIQ9UkDO6AVKQ6wxgO/3e8ddUsdKtScXA6k3ZFD
 DvZOhTSD8yk470YpbMTJx5YpcTP3gjhNhvyCkjW2/RIDYnls7DMlZY4GO/7oJfKo9NV5
 W1ftFRoJBOz/GoLQEcp9bAhX+mHKALzFSeTm2pXxpAwSZZu3p0RPl29rCkbkiuu59bXj
 6BIS1DsbWtloFUqjT5qDqGYHmwuCucbh/gv6MGMbbQujYaKGqrA9PuE46x+u8YvIRbwW
 1vbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892311; x=1797497111;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ibcpUskM8FVFlP8zxs0+lJlfCJLDicoeOgXgSKpZwqA=;
 b=vyHBVDf3AD7UvA/i7xAkKXkBnetWfeUVtHLnuDi05SwnNopFeTyAWZyyYJ3NKi/Y4t
 F5Es1Y9cbswCvYC62Et3KnwuOf7jcQRdR9oenV3JQRx5Jmgtq092ueFArqBzvb4P3uBr
 aG9aauEmS4EC77wnnlIf7+r6F0qBWc8O2HL33g8oXyhyjT/qbp8/XzGupxBEzAA4ht6X
 1z/lOpuh8fW/viJWZVVgSWDKUyqVDmpbPCK7eaXZ2ZTX1Cvle5OekiE4ucnZ15o9K7WT
 5czOW8+/qfJsD7omY3ZSEOl4SSdiOfrr1f/hw+qvQ3PhccE367YZxNYOHtti31Mxao/D
 mTnQ==
X-Gm-Message-State: APuU4Z+NUmSblnWxWH6kEY3yneqH6iU5yGdSXnATvnb5oFINhY2rJK2O
 TbbbSrs7ZZMNEKnVLpbqKeyrRuxVoL7xKtXSA/TknOdGOVGGtYY5bLdKX6EkOKW4JHTE52PNn3T
 mXShMhd94Wh9sMso3Wh2+/iwT/in9A0oAYQv1
X-Gm-Gg: AZFdTZde1DQH+tKet1ZXDqMfXqnag1MdFRx0dQi0YIVg5HVGsGE4hNMb23sEmpr/nav
 FzGzjclhnRi4KVV5QeXxRK/EN0Z8pr/bTkgkkB/kDEd2QN/T/OJ5jPYJz59AG5GfWeHtcy9FVe3
 tA0Fe67f9t95Snop3KlE+40vkDwqzu27MalKI+zr+fKsuJStcSCQ8qCaxMiO2Mm8CdeD1CD35wg
 r8wm9SJ2B/iSxcanPELOkhPKrbG6i41gJLx89TRC77vdQlqyuEkt5rnw0LrMtqtjxjQWImn5wx7
 CkW2KCjTN0vCqsQq5G3JQiivIyS/U0/xrKMLK2N9STsaC76ger7WmEuta3y7JUBh5ratPzwtAw4
 mkWclaPZqG3ptsemjy7wbH/iSE3+y4HohRQ==
X-Received: by 2002:a9d:60f6:0:b0:862:b558:4c04 with SMTP id
 46e09a7af769-86444195301mr4210191a34.0.1796892311272; Thu, 10 Dec 2026
 00:45:11 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:10 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:10 -0800
X-Gm-Features: Aa3M54rBK0CimwQEGrnQ5tkRqOIvQoC84tOvSrR50TrWgRjUiFrtbtq729lPzPw
Message-ID: <CAPbPpgMt6UCm8O1UTzeENBsFpoqAVonsUMevuwMG0WMgJpTBnA@mail.gmail.com>
Subject: [PATCH 1/7] fs/bfs: Fix heap overflow in long-symlink read
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::32b;
 envelope-from=anyashprasad.work@gmail.com; helo=mail-ot1-x32b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:17:41 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cmVhZF9zeW1saW5rKCkgdHJ1bmNhdGVkIHRoZSA2NC1iaXQgaW5vZGUgc2l6ZSB0byBncnViX3Np
emVfdCBhbmQKYWxsb2NhdGVkIHN5bXNpemUgKyAxIGJ5dGVzLiBXaXRoIHNpemUgMHhGRkZGRkZG
RkZGRkZGRkZGIChvcgoweEZGRkZGRkZGIG9uIDMyLWJpdCB0YXJnZXRzKSwgc3ltc2l6ZSArIDEg
d3JhcHMgdG8gMCBzbyBncnViX21hbGxvYwooMCkgcmV0dXJucyBhIHRpbnkgaGVhcCBibG9jayBh
bmQgcmVhZF9iZnNfZmlsZSgpIG92ZXJmbG93cyBpdDsgb24KMzItYml0IHRhcmdldHMgc2l6ZXMg
Pj0gNCBHaUIgYWxzbyBzaWxlbnRseSB3cmFwcGVkIGJlZm9yZSBhbGxvY2F0aW9uLgoKS2VlcCBz
eW1zaXplIGFzIGdydWJfdWludDY0X3QsIGNoZWNrIHN5bXNpemUgKyAxIGludG8gZ3J1Yl9zaXpl
X3Qgd2l0aApncnViX2FkZCAoKSwgYW5kIHJlcG9ydCBHUlVCX0VSUl9PVVRfT0ZfUkFOR0UgYmVm
b3JlIHJldHVybmluZyBOVUxMIHNvCmNhbGxlcnMgaW4gZnNoZWxwLmMgb2JzZXJ2ZSBhbiBlcnJv
ciBpbnN0ZWFkIG9mIEdSVUJfRVJSX05PTkUuCgpBc3Npc3RlZC1ieTogTXVzZSBBSSwgR29vZ2xl
IEFudGlncmF2aXR5ClNpZ25lZC1vZmYtYnk6IEFueWFzaCBQcmFzYWQgPGFueWFzaHByYXNhZC53
b3JrQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvYmZzLmMgfCAxMiArKysrKysrKysrLS0K
IDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9mcy9iZnMuYyBiL2dydWItY29yZS9mcy9iZnMuYwppbmRleCA3OGFl
YjA1Li5kZjVkZTZmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYmZzLmMKKysrIGIvZ3J1Yi1j
b3JlL2ZzL2Jmcy5jCkBAIC0yNSw2ICsyNSw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9maWxlLmg+CiAj
aW5jbHVkZSA8Z3J1Yi9tbS5oPgogI2luY2x1ZGUgPGdydWIvbWlzYy5oPgorI2luY2x1ZGUgPGdy
dWIvc2FmZW1hdGguaD4KICNpbmNsdWRlIDxncnViL2Rpc2suaD4KICNpbmNsdWRlIDxncnViL2Rs
Lmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgpAQCAtNzgzLDggKzc4NCwxNSBAQCByZWFkX3N5
bWxpbmsgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlKQogICBlbHNlCiAjZW5kaWYKICAgICB7Ci0g
ICAgICBncnViX3NpemVfdCBzeW1zaXplID0gZ3J1Yl9iZnNfdG9fY3B1NjQgKG5vZGUtPmluby5z
aXplKTsKLSAgICAgIGFsbG9jID0gZ3J1Yl9tYWxsb2MgKHN5bXNpemUgKyAxKTsKKyAgICAgIGdy
dWJfdWludDY0X3Qgc3ltc2l6ZSA9IGdydWJfYmZzX3RvX2NwdTY0IChub2RlLT5pbm8uc2l6ZSk7
CisgICAgICBncnViX3NpemVfdCBhbGxvY19zaXplOworCisgICAgICBpZiAoZ3J1Yl9hZGQgKHN5
bXNpemUsIDEsICZhbGxvY19zaXplKSkKKwl7CisJICBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRf
T0ZfUkFOR0UsIE5fKCJzeW1saW5rIHNpemUgb3ZlcmZsb3ciKSk7CisJICByZXR1cm4gTlVMTDsK
Kwl9CisgICAgICBhbGxvYyA9IGdydWJfbWFsbG9jIChhbGxvY19zaXplKTsKICAgICAgIGlmICgh
YWxsb2MpCiAJcmV0dXJuIE5VTEw7CiAgICAgICBlcnIgPSByZWFkX2Jmc19maWxlIChub2RlLT5k
aXNrLCBub2RlLT5zYiwgJm5vZGUtPmlubywgMCwKYWxsb2MsIHN5bXNpemUsIDAsIDApOwotLSAK
Mi41Ni4xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
