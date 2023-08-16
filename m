Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E97F7C001DF
	for <grub-devel@archiver.kernel.org>; Wed, 16 Aug 2023 09:55:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWDFN-00010x-5d; Wed, 16 Aug 2023 05:55:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWDFH-00010d-9J
 for grub-devel@gnu.org; Wed, 16 Aug 2023 05:55:19 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWDFA-0006AA-N2
 for grub-devel@gnu.org; Wed, 16 Aug 2023 05:55:16 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692179708; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=YRDbmDhkJ9RBiRE25jJIYg8A1P3FEG4PDyEhOW3O/0Tv+gcg+vNuFg+OyPi2G0uuEg
 8uNyIMTRRknBGqGli9B7bVnPt8wOAQJGaXOMICZufFpwEhq2+tkyoqF+IulzinYOkI9z
 KmjwgiQpuJdwiKfmV1TeD/VvtJjlegj33/tiqrCuD3MB2t+LJxSWcZHin8JI6qAU6h9i
 LqPSJ34doR9tLnqwZl1JGIiWNEkNXdMcwe0wnr32zULiy1D+XJ/20LH9IFn3O+eYdNu/
 AkBU9Y78MheKvE8j37unDKy47gqrbTuiPGX9Su9WEyYTjUo0xyX48k+QhOm3PlKzj8zZ
 yjNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692179708;
 s=strato-dkim-0002; d=strato.com;
 h=Message-Id:Date:Subject:To:From:Cc:Date:From:Subject:Sender;
 bh=LzERLfbJmGTkr1IGIPSpyCSgthjjpKlzL7CEigAMlPo=;
 b=Jr7vcrTSTELqCxPpRsNrljYAO0F8C/wFFSLJ38gj++e5/7uwVCob1jxkOnP/NiWziw
 byddZ8/H99PTf1c7f9VtgDdwwfzq5GlIZLI7weHD/08RwP+M5lntcI7gf2aNEQ4aWScT
 35H9EeX7SpSaGM0KtV7vemWMeSBNceflpax7LRx/wBeLs48QJD+xWJpiQaYdQpPevgUJ
 gi08t4EPxjhvjEycY82J21M8calGUZZIeuBVrWVhcS8SKv8Ln0voYq4PdzIiB6muFVQK
 dLRrZFYoRoSCOlFuex5EyJgRkeIFHjvl/uSKJOkMu54WH0asCPaZ6+JbLQZDob8bsIwt
 oIug==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692179708;
 s=strato-dkim-0002; d=aepfle.de;
 h=Message-Id:Date:Subject:To:From:Cc:Date:From:Subject:Sender;
 bh=LzERLfbJmGTkr1IGIPSpyCSgthjjpKlzL7CEigAMlPo=;
 b=qXr2iplGLYS8f4ZHtZtEa7+mPZ/WyjzTl+RYFW145Akk9ReEqhHspZYaBRmQB8EhOc
 cVmrwjbFkS4i/Gc7izA0b3yeldHRCRiDmJ7UEsu4e7/XccgGm4ZYRpi6M/jreZeqVrg7
 y3nJ+MckvqXYlICjZwYKlxQQGI0NcV1WQH8urn5cN99Mm+APt1mj8uKGQmCHEwzbveuq
 cCcw2CITW6I6oDS11ETCeWpVCl1B60CK3SDWcNGOYaEpPv5kZjwxvbYsQpVxG44iJ+gi
 WaKO7Veyggv7VM9OGNqd8jj/Oeg5xqAz05st9nPvPSKpAQRPR0AGtKTiVa+duF4ZASQS
 5YmQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692179708;
 s=strato-dkim-0003; d=aepfle.de;
 h=Message-Id:Date:Subject:To:From:Cc:Date:From:Subject:Sender;
 bh=LzERLfbJmGTkr1IGIPSpyCSgthjjpKlzL7CEigAMlPo=;
 b=FXdQiSz36iThL/vVPnzvVXKNICvOaqVHvLRCeiuP+MraFrVKP/F2u+aB6uzIbLqFYb
 +riciztz7LxSPbVqMwCA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QXkBR9MXjAuzpIG0mv9coXAg4w9Qn7QZQtc33/hXBfXXAjm9rL8YUM0Or9FyzRhw=="
Received: from sender by smtp.strato.de (RZmta 49.8.0 AUTH)
 with ESMTPSA id n86f7az7G9t735k
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Wed, 16 Aug 2023 11:55:07 +0200 (CEST)
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: [PATCH v1] readd build dependency for startup_raw.S
Date: Wed, 16 Aug 2023 11:55:01 +0200
Message-Id: <20230816095501.18368-1-olaf@aepfle.de>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.21; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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

c3RhcnR1cF9yYXcuUyBpbmNsdWRlcyBhIGdlbmVyYXRlZCBmaWxlLCBhbmQgdXNlZCB0byBoYXZl
IGEgZGVwZW5kZW5jeQppbiB0aGUgTWFrZWZpbGUgdG8gbWFrZSBzdXJlIHRoZSBnZW5lcmF0ZWQg
ZmlsZSBleGlzdHMgcHJpb3IKY29tcGlsYXRpb24uIFRoaXMgZGVwZW5kZW5jeSB3YXMgcmVtb3Zl
ZCwgYW5kIGFzIGEgcmVzdWx0IGJ1aWxkaW5nCnN0YXJ0dXBfcmF3LlMgcmFuZG9tbHkgZmFpbHM6
CgouLi8uLi8yMDIzMDgxNFQxODEyNDkuNGZkY2IzMzliL2dydWItY29yZS9ib290L2kzODYvcGMv
c3RhcnR1cF9yYXcuUzoxMjk6MTA6IGZhdGFsIGVycm9yOiByc19kZWNvZGVyLmg6IE5vIHN1Y2gg
ZmlsZSBvciBkaXJlY3RvcnkKICAxMjkgfCAjaW5jbHVkZSA8cnNfZGVjb2Rlci5oPgogICAgICB8
ICAgICAgICAgIF5+fn5+fn5+fn5+fn5+CmNvbXBpbGF0aW9uIHRlcm1pbmF0ZWQuCm1ha2U6ICoq
KiBbTWFrZWZpbGU6MzQ2NTQ6IGJvb3QvaTM4Ni9wYy9sem1hX2RlY29tcHJlc3NfaW1hZ2Utc3Rh
cnR1cF9yYXcub10gRXJyb3IgMQoKRml4ZXMgY2MyODQxMTI5NjUyICgiRml4IG1ha2UgZGlzdCBv
biBub24tcGMuIikKClNpZ25lZC1vZmYtYnk6IE9sYWYgSGVyaW5nIDxvbGFmQGFlcGZsZS5kZT4K
LS0tCgpUaGUgcmVmZXJlbmNlZCBjb21taXQgcmVtb3ZlZCBhbHNvIGEgZGVwZW5kZW5jeSBmb3Ig
bWlwcy4KSSBjYW4gbm90IHRlc3QgbWlwcywgc28gSSBsZWZ0IG1pcHMgYXMgaXQgaXMuCgogZ3J1
Yi1jb3JlL01ha2VmaWxlLmFtIHwgMiArKwogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5hbSBiL2dydWItY29yZS9NYWtlZmls
ZS5hbQppbmRleCBmMGNiMmYyY2MuLmE1MDIwYzQzMiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01h
a2VmaWxlLmFtCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5hbQpAQCAtNjIsNiArNjIsOCBAQCBn
cnViX3NjcmlwdC55eS5jOiBncnViX3NjcmlwdC55eS5oCiByc19kZWNvZGVyLmg6ICQoc3JjZGly
KS9saWIvcmVlZF9zb2xvbW9uLmMKIAkkKFRBUkdFVF9DQykgJChUQVJHRVRfQ1BQRkxBR1MpICQo
VEFSR0VUX0NGTEFHUykgLU9zIC1JJCh0b3BfYnVpbGRkaXIpIC1TIC1EU1RBTkRBTE9ORSAtbyAk
QCAkPCAtZzAgLW1yZWdwYXJtPTMgLWZmcmVlc3RhbmRpbmcKIAorYm9vdC9pMzg2L3BjL3N0YXJ0
dXBfcmF3LlM6ICQoYnVpbGRkaXIpL3JzX2RlY29kZXIuaAorCiBDTEVBTkZJTEVTICs9IGdydWJf
c2NyaXB0Lnl5LmMgZ3J1Yl9zY3JpcHQueXkuaAogCiBpbmNsdWRlICQoc3JjZGlyKS9NYWtlZmls
ZS5jb3JlLmFtCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
