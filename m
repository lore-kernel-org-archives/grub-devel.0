Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB4F606A31D
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW6rvysH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1o-0007Ae-1r; Thu, 10 Dec 2026 08:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm8-0004ms-AY
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:16 -0500
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm6-0002V0-My
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:16 -0500
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-862b273ed58so197806a34.2
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892313; cv=none;
 d=google.com; s=arc-20260327;
 b=ciKyWo6cYOIXzgskSygvneHUvpQIyTrmlCXDsSiroKrPk3+EgQtd4LRxc+L9YIgw/J
 aLpoTk+lQP90O25tIHpGqrOPXBUX+QlAsYz0UZ7zTWwtwb4V5Q5f8RN/ZpX2J3ZZtG2J
 jTjxBWSx8X4oUqM9X//sssTd+01BRU/zirZkny+r/s7QKChTrFtw+VKYxriXU8CbRDhi
 VNx/fH6jarqXBGxmJe6rxqfwVKbIm8A/dPZmLJjqCJ8kxwM3eVaOsW3lCBFhvvCnIu8G
 1pa4Fp1ITHZb208mtpYokcrE4qqHh80uJahL0N+/dGJUWHSPp5VCvLxCHCbpJB6qGqQ1
 zY9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=b1M3n26Axp5KEmbz9zGeiVhAW7l1xIn4Tbd6cs9LryI=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=SYfftywGa/RGlMtZ7S8q4sDuBMAFijMLapvD/1pxccNS0ahtF6qAoLMqJy3rIpQsvH
 g420DqD/cgTQCJM22wUxKU2uoG6rbcPPZvd2d2NjCBzOpcnWe+TYK/2vWtBsU4glC4Mq
 ejplIU7FI1eI0QzFZQacGW63T/OduyvkZVSIFpEAy9t4/NwcW4vU9OGwoGv4T+r6oaXk
 X21jpPb2rNxDAEhSiDkbQMuvdhhq/tNnGhJszcMdQ7AeQybJGra8u/Hnwz47GXyQIkKM
 5JWDXKglznHwhwNXFgkwUsq2sxLTKk7Gv/f8va9d0L1tCsTrO1/Kx2JJBZCWvlWXYZAp
 WqOg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892313; x=1797497113; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b1M3n26Axp5KEmbz9zGeiVhAW7l1xIn4Tbd6cs9LryI=;
 b=lW6rvysHhIVThBQ6i7DFeBctcOnOi2QV+nRWwZ8nOoeiK+xsOZWoifI0TAXfjqZyNq
 ckyGh/9x6wLzUSGXy9S3mLgCpFHHlCYoAkOslJAPxSxlNhk/YKUNSfzUkgOSjUsIz9ww
 TJaLWEGIWksJVHDP16KQkeUtrMAgzMThy0t3DYLVEZhyAYRY+k8gvCjGffubhNMVA2yW
 PWeImOXEB0wl8eFpRmQId8Yz9XQJSPc58z+0P1rqm+61zcFg+NgiygQKRIjWHE0RLIrr
 oN7fqYZJpUO9NZbcaP4Q58HUIoYIDQBijgRU0Ii0ejiCr9bobSGbhEqQtqTC4ZN4cDaS
 rwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892313; x=1797497113;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=b1M3n26Axp5KEmbz9zGeiVhAW7l1xIn4Tbd6cs9LryI=;
 b=aenUPAeFrME+YYGiaRxqt+inNTPWuXqrhf5MJpn62nzBmRY69JLZS8lIYtvtWRuDf5
 0F7BfX6nnRgzaNsYVPUJhl1Sxl7sVy18FK3mXF0wztAZVgFgb0i/hAxzGL+BJqPmltIn
 3zmTTsln0BNP+B7azvsvUfWh6lIB08opC6b9Zz1Fr4fdR4ODlF04zSPG/LJTf5IrB/XO
 bRSuKDSbv8SSQrAwcKD5t2Uu1N3XqiadRRiLtziHW+1c9jQWLt5TG6/WwCmIolxT/HHe
 kQDczu2sC30PJk94comegKY6XN5JPWUAzzTfyamjzmyUZ5uEnXV8pMVO7c5oDEg5fCD0
 WzWA==
X-Gm-Message-State: APuU4Z/v/hNTsV1/noSWwxsznSaUsrylInnOwQr7TQKoBZqgyeVV1aUZ
 K6mvYCxODMEpChtdmK3DXI5CqaFs4IzoFbsoOdVu9R3wDWyw7qjlpH27Nw6u9sKe3qlNUO0HxBk
 PyzOlr/kyy/0q54JcX3nEm+J8i1Cy64k8A3mT
X-Gm-Gg: AZFdTZfcd83zz57R/1KIl9+7x8uRRrTPxDC9aakDRHVow1v+uY7ULal5P1lnK2cQLAh
 9zD6MHbHfdyni5fwUy8/AI3vBhbqElbA6fVWRhTcLqbHiZlYwtYlyFRGAfL9BNoYUREXsxSWq4W
 utwXKeRZ98KT1BUWUrAq2llVyKG54cmt3bsp3dyaJaOUijLk5j3AuHh4RCkSGuG70TQmazAeeyJ
 2UtHjO8nM0FaklRSFnQf522qdaAx724svhiv61AseXydnjRROzDTGz4ZPgUDxkgrJ8b7Jlr+QGY
 j6hViJE5W2b402FYP93ik0Rd+7g3Hte9YpMoULmAqBAgpG4SaJLomPi0b1k/q7Fme1pG4fA0r/+
 WG14leHkGF2y/n98fmaJpDcC7hMLReUQhqXqPXlJOzjfZPgJEeIBsGb0=
X-Received: by 2002:a05:6830:a197:20b0:862:b556:3713 with SMTP id
 46e09a7af769-8643c13424dmr4676199a34.1.1796892312982; Thu, 10 Dec 2026
 00:45:12 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:11 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:11 -0800
X-Gm-Features: Aa3M54racg3WDRTYtZz2hlfM6Ih1HVuvMkZYk8adW1uu4SyvMo3QRVGZK-6_8nU
Message-ID: <CAPbPpgOHngEz+YkdU7_fMiiuuKFZdjrRjo=6m3XnnLLfVon-sw@mail.gmail.com>
Subject: [PATCH 2/7] fs/bfs: Fix buffer overflow and OOB read in read_bfs_attr
 ()
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::335;
 envelope-from=anyashprasad.work@gmail.com; helo=mail-ot1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW4gcmVhZF9iZnNfYXR0cigpLCB0aGUgc21hbGxfZGF0YSBsb29wIGhhZCB0d28gbWVtb3J5LXNh
ZmV0eSBidWdzOgoKMS4gVGhlIGNvcHkgbGVuZ3RoIHRvb2sgdGhlIGxhcmdlciBvZiBsZW4gYW5k
IGVsLT52YWx1ZV9sZW4gaW5zdGVhZCBvZgogICB0aGUgc21hbGxlciwgYWxsb3dpbmcgYSBjcmFm
dGVkIHNtYWxsX2RhdGEgZWxlbWVudCB0byBvdmVyZmxvdyB0aGUKICAgY2FsbGVyJ3MgOC1ieXRl
IHN0YWNrIHZpZCBidWZmZXIgaW4gZ3J1Yl9iZnNfdXVpZCgpLgoyLiBOZWl0aGVyIGVsX25hbWUg
KyBlbC0+bmFtZV9sZW4gbm9yIGRhdGEgKyBlbC0+dmFsdWVfbGVuIHdhcyBib3VuZGVkCiAgIGFn
YWluc3QgdGhlIGVuZCBvZiB0aGUgc2ItPmJzaXplIGlub2RlIGJ1ZmZlciwgYW5kIG5hbWVbZWwt
Pm5hbWVfbGVuXQogICBtaXNzZWQgZ3J1Yl9iZnNfdG9fY3B1MTYoKSBhbmQgYSBuYW1lIGxlbmd0
aCBjaGVjaywgYWxsb3dpbmcgb3V0LW9mLQogICBib3VuZHMgaGVhcCByZWFkcyBvbiBjcmFmdGVk
IGF0dHJpYnV0ZXMgbmVhciB0aGUgZW5kIG9mIHRoZSBibG9jay4KCkJvdW5kIGVhY2ggc21hbGxf
ZGF0YSBlbGVtZW50IGFnYWluc3QgdGhlIHJlbWFpbmluZyBpbm9kZSBibG9jayBieXRlcywKY29t
cGFyZSBlbF9uYW1lX2xlbiBhZ2FpbnN0IGdydWJfc3RybGVuIChuYW1lKSBiZWZvcmUgZ3J1Yl9t
ZW1jbXAgKCksCmFuZCBjbGFtcCBjb3B5IHRvIG1pbiAobGVuLCBlbF92YWx1ZV9sZW4pLgoKQXNz
aXN0ZWQtYnk6IE11c2UgQUksIEdvb2dsZSBBbnRpZ3Jhdml0eQpTaWduZWQtb2ZmLWJ5OiBBbnlh
c2ggUHJhc2FkIDxhbnlhc2hwcmFzYWQud29ya0BnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Zz
L2Jmcy5jIHwgMzEgKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDIxIGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9mcy9iZnMuYyBiL2dydWItY29yZS9mcy9iZnMuYwppbmRleCBkZjVkZTZmLi45M2ZiMmY4
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYmZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2Jmcy5j
CkBAIC05OTcsMjggKzk5NywzOSBAQCByZWFkX2Jmc19hdHRyIChncnViX2Rpc2tfdCBkaXNrLAog
ewogICBncnViX3VpbnQ4X3QgKnB0ciA9IChncnViX3VpbnQ4X3QgKikgaW5vLT5zbWFsbF9kYXRh
OwogICBncnViX3VpbnQ4X3QgKmVuZCA9ICgoZ3J1Yl91aW50OF90ICopIGlubyArIGdydWJfYmZz
X3RvX2NwdTMyIChzYi0+YnNpemUpKTsKKyAgZ3J1Yl9zaXplX3QgbmFtZV9sZW4gPSBncnViX3N0
cmxlbiAobmFtZSk7CgotICB3aGlsZSAocHRyICsgc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9iZnNfc21h
bGxfZGF0YV9lbGVtZW50X2hlYWRlcikgPCBlbmQpCisgIHdoaWxlICgoZ3J1Yl9zaXplX3QpIChl
bmQgLSBwdHIpCisJID49IHNpemVvZiAoc3RydWN0IGdydWJfYmZzX3NtYWxsX2RhdGFfZWxlbWVu
dF9oZWFkZXIpKQogICAgIHsKICAgICAgIHN0cnVjdCBncnViX2Jmc19zbWFsbF9kYXRhX2VsZW1l
bnRfaGVhZGVyICplbDsKICAgICAgIGNoYXIgKmVsX25hbWU7CiAgICAgICBncnViX3VpbnQ4X3Qg
KmRhdGE7CisgICAgICBncnViX3NpemVfdCBlbF9uYW1lX2xlbiwgZWxfdmFsdWVfbGVuLCBlbF9z
aXplOworCiAgICAgICBlbCA9IChzdHJ1Y3QgZ3J1Yl9iZnNfc21hbGxfZGF0YV9lbGVtZW50X2hl
YWRlciAqKSBwdHI7Ci0gICAgICBpZiAoZWwtPm5hbWVfbGVuID09IDApCisgICAgICBlbF9uYW1l
X2xlbiA9IGdydWJfYmZzX3RvX2NwdTE2IChlbC0+bmFtZV9sZW4pOworICAgICAgaWYgKGVsX25h
bWVfbGVuID09IDApCisJYnJlYWs7CisgICAgICBlbF92YWx1ZV9sZW4gPSBncnViX2Jmc190b19j
cHUxNiAoZWwtPnZhbHVlX2xlbik7CisgICAgICBlbF9zaXplID0gc2l6ZW9mICgqZWwpICsgZWxf
bmFtZV9sZW4gKyAzICsgZWxfdmFsdWVfbGVuOworICAgICAgaWYgKGVsX3NpemUgPiAoZ3J1Yl9z
aXplX3QpIChlbmQgLSBwdHIpKQogCWJyZWFrOwogICAgICAgZWxfbmFtZSA9IChjaGFyICopIChl
bCArIDEpOwotICAgICAgZGF0YSA9IChncnViX3VpbnQ4X3QgKikgZWxfbmFtZSArIGdydWJfYmZz
X3RvX2NwdTE2IChlbC0+bmFtZV9sZW4pICsgMzsKLSAgICAgIHB0ciA9IGRhdGEgKyBncnViX2Jm
c190b19jcHUxNiAoZWwtPnZhbHVlX2xlbikgKyAxOwotICAgICAgaWYgKGdydWJfbWVtY21wIChu
YW1lLCBlbF9uYW1lLCBncnViX2Jmc190b19jcHUxNiAoZWwtPm5hbWVfbGVuKSkgPT0gMAotCSAg
JiYgbmFtZVtlbC0+bmFtZV9sZW5dID09IDApCisgICAgICBkYXRhID0gKGdydWJfdWludDhfdCAq
KSBlbF9uYW1lICsgZWxfbmFtZV9sZW4gKyAzOworICAgICAgaWYgKGVsX25hbWVfbGVuID09IG5h
bWVfbGVuCisJICAmJiBncnViX21lbWNtcCAobmFtZSwgZWxfbmFtZSwgZWxfbmFtZV9sZW4pID09
IDApCiAJewotCSAgZ3J1Yl9zaXplX3QgY29weTsKLQkgIGNvcHkgPSBsZW47Ci0JICBpZiAoZ3J1
Yl9iZnNfdG9fY3B1MTYgKGVsLT52YWx1ZV9sZW4pID4gY29weSkKLQkgICAgY29weSA9IGdydWJf
YmZzX3RvX2NwdTE2IChlbC0+dmFsdWVfbGVuKTsKKwkgIGdydWJfc2l6ZV90IGNvcHkgPSBsZW47
CisKKwkgIGlmIChlbF92YWx1ZV9sZW4gPCBjb3B5KQorCSAgICBjb3B5ID0gZWxfdmFsdWVfbGVu
OwogCSAgZ3J1Yl9tZW1jcHkgKGJ1ZiwgZGF0YSwgY29weSk7CiAJICByZXR1cm4gY29weTsKIAl9
CisgICAgICBpZiAoZWxfc2l6ZSArIDEgPiAoZ3J1Yl9zaXplX3QpIChlbmQgLSBwdHIpKQorCWJy
ZWFrOworICAgICAgcHRyICs9IGVsX3NpemUgKyAxOwogICAgIH0KCiAgIGlmIChpbm8tPmF0dHIu
bGVuICE9IDApCi0tIAoyLjU2LjEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
