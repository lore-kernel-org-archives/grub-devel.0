Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 702E4C25B76
	for <grub-devel@archiver.kernel.org>; Sat,  8 Jun 2024 05:50:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFoyE-0002mv-Kb; Sat, 08 Jun 2024 01:50:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <udo@hypervisor.org>)
 id 1sFhaM-0004X0-OF
 for grub-devel@gnu.org; Fri, 07 Jun 2024 17:57:22 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <udo@hypervisor.org>)
 id 1sFhaK-00039R-Im
 for grub-devel@gnu.org; Fri, 07 Jun 2024 17:57:22 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1717797434; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=G6SM9BWSdC6L86Vsexy8EBt/iiFlq24ODmXKTvbHOOADldRuf4WuZh1DovXzGaea4L
 bfmYJmVQaXaYn8M4231rKZNfiHrxe+iUByrZYqdiMAsX/YyHy+Xrbm+J3NBpVGgPQBFU
 jg7y5wfKhPegbzviZ1sixUm5SnTPeVEDR8BNj44Z8RQB3zYsf0yaXl6gMDsaiyq1or8o
 xE8jqMxhxUjQQxC1JNcb5AG5hMFoftNawanxIbAMEpJ4rBVIu13HQQb4YZzb96Ye0yHb
 WAaAkiPh4AFcuMlty4X6WtEcTAWHopVJbvebxowgfQL3azMaMrxfQLX3EimDzwmxwnXb
 OZ3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1717797434;
 s=strato-dkim-0002; d=strato.com;
 h=Message-ID:Subject:Cc:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=GFrH5jYfEW7ZaE6jaEjVda6tXfbD9VoIPGlPwYTdBAw=;
 b=ETXKb2YChL4NM6v5NwPmYKw0JpvK7Zl+gIMKSjNqVn3qBDiWQmIGVViBD9DRrr1kAS
 cphWGtA9K3o/mG5KN0zp6ftX1vTkgUYl0l5FUeiL7+4NaPvR7E66to+UeeIhsKkYHgoX
 aUtZUelY4UCLRHqIeI2blPSAFx8J/pTYlAcgKh6XMgWjTEOT3ImimEDzqXqkXUPxCp6o
 rvmdJtPlkHfPej2nRe56cpRgdxDdClxyPGWYhxzkTXiJHJm79o5qyjceYQwuQAqj9PQN
 OLBuxziZCNogQbapJQOp1n9N7P5DQuV7PBfO/LweCajExn2AHR/9852k4quALkzfTtuw
 j7Ew==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1717797434;
 s=strato-dkim-0002; d=hypervisor.org;
 h=Message-ID:Subject:Cc:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=GFrH5jYfEW7ZaE6jaEjVda6tXfbD9VoIPGlPwYTdBAw=;
 b=mQ+OW5IxBinEoXDtXvIp7aCF2wR+bFzXRTVOE06igVpBkir9rfJF8ew+HOgULKGJqc
 DNRsV1B9IbnG4EFUcYqqEfrIV4nUx5VkR+97UnK9SFmYW2zKpA3/XxBfY2rf4iBKsWQo
 hW+mx+508vBmOMV53edWyF/iTl8ILu2cObeFhjTzPNaAl3Sman1NAjDvhHGyIbhnz4xb
 35FHmy0tSrJQY+ZgapNhIUWNBHpwykyPwG+ttL1Zq208Lh7L28mPD0QIITLLlH8pX6GU
 w6W/15z09gZiZyDRmXXnR+0aG9ZVd0P7ctB0Ngqx/DhETx/BiRnIZRlPs/G3xmNvQ4wz
 YdXQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1717797434;
 s=strato-dkim-0003; d=hypervisor.org;
 h=Message-ID:Subject:Cc:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=GFrH5jYfEW7ZaE6jaEjVda6tXfbD9VoIPGlPwYTdBAw=;
 b=zvZabkklH2CkGhBjhwjR/mGAMT2DnCIN6SFOk5kElQsxmkK7UUpQBRd9i+vX9i0ECh
 P+NEc5onkw6c6eYaVVDg==
X-RZG-AUTH: ":OWgLVUixa/orYEjgByCmMbha6U0z53RZBchi0p8VsT1fAA5ylDfCvwqw4ZH5Ic8Y8HsF8LM="
Received: from x220.hypervisor.org by smtp.strato.de (RZmta 50.5.0 DYNA|AUTH)
 with ESMTPSA id t0604d057LvEtg0
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Fri, 7 Jun 2024 23:57:14 +0200 (CEST)
Date: Fri, 7 Jun 2024 23:57:14 +0200
From: Udo Steinberg <udo@hypervisor.org>
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: Benjamin Herrenschmidt <benh@amazon.com>, Glenn Washburn
 <development@efficientek.com>
Subject: [PATCH] term/ns8250-spcr: Add one more 16550 debug type.
Message-ID: <20240607235714.6c24b573@x220.hypervisor.org>
X-Mailer: X-Mailer 5.0 Gold
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.23; envelope-from=udo@hypervisor.org;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 08 Jun 2024 01:50:29 -0400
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

SGkgYWxsLAoKYmVsb3cgaXMgYSBwYXRjaCBmb3IgcGlja2luZyB1cCB0aGUgY29ycmVjdCBVQVJU
IGFkZHJlc3MgZnJvbSB0aGUgQUNQSSBTUENSCnRhYmxlIG9uIG1vZGVybiBBV1MgYmFyZS1tZXRh
bCBpbnN0YW5jZXMuCgpDQzogQmVuamFtaW4gYW5kIEdsZW5uIGZvciByZXZpZXcuCgpDaGVlcnMs
ClVkbwoKLS0KCkZyb20gZGRiMmIwZjBkYTRmNWY2YmUxM2E3MGQ1YThkN2RmZjZmOTBlMjIwOCBN
b24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKRnJvbTogVWRvIFN0ZWluYmVyZyA8dWRvQGh5cGVydmlz
b3Iub3JnPgpEYXRlOiBGcmksIDcgSnVuIDIwMjQgMjM6NDQ6NDMgKzAyMDAKU3ViamVjdDogW1BB
VENIXSB0ZXJtL25zODI1MC1zcGNyOiBBZGQgb25lIG1vcmUgMTY1NTAgZGVidWcgdHlwZS4KClR5
cGUgMHgxIHdhcyBpbnRyb2R1Y2VkIHdpdGggdGhlIEFDUEkgREJHUCB0YWJsZSBhbmQgdHlwZSAw
eDEyIHdhcyBpbnRyb2R1Y2VkCndpdGggdGhlIEFDUEkgREJHMiB0YWJsZS4gVHlwZSAweDEyIGlz
IHVzZWQgYnkgdGhlIEFDUEkgU1BDUiB0YWJsZSBvbiByZWNlbnQKQVdTIGJhcmUtbWV0YWwgaW5z
dGFuY2VzIChjNmkvYzdpKS4gQWxzbyBnaXZlIGVhY2ggZGVidWcgdHlwZSBhIHByb3BlciBuYW1l
LgoKU2lnbmVkLW9mZi1ieTogVWRvIFN0ZWluYmVyZyA8dWRvQGh5cGVydmlzb3Iub3JnPgotLS0K
IGdydWItY29yZS90ZXJtL25zODI1MC1zcGNyLmMgfCAzICsrLQogaW5jbHVkZS9ncnViL2FjcGku
aCAgICAgICAgICB8IDUgKysrLS0KIDIgZmlsZXMgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAz
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL25zODI1MC1zcGNyLmMg
Yi9ncnViLWNvcmUvdGVybS9uczgyNTAtc3Bjci5jCmluZGV4IGQ1MmI1MmMyNi4uNGVmYWFmNzY4
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvdGVybS9uczgyNTAtc3Bjci5jCisrKyBiL2dydWItY29y
ZS90ZXJtL25zODI1MC1zcGNyLmMKQEAgLTM4LDcgKzM4LDggQEAgZ3J1Yl9uczgyNTBfc3Bjcl9p
bml0ICh2b2lkKQogICAgIGdydWJfZHByaW50ZiAoInNlcmlhbCIsICJTUENSIHRhYmxlIHJldmlz
aW9uICVkIDwgMiwgY29udGludWluZyBhbnl3YXlcbiIsCiAJCSAgKGludCkgc3Bjci0+aGRyLnJl
dmlzaW9uKTsKICAgaWYgKHNwY3ItPmludGZfdHlwZSAhPSBHUlVCX0FDUElfU1BDUl9JTlRGX1RZ
UEVfMTY1NTAgJiYKLSAgICAgIHNwY3ItPmludGZfdHlwZSAhPSBHUlVCX0FDUElfU1BDUl9JTlRG
X1RZUEVfMTY1NTBYKQorICAgICAgc3Bjci0+aW50Zl90eXBlICE9IEdSVUJfQUNQSV9TUENSX0lO
VEZfVFlQRV8xNjU1MF9EQkdQICYmCisgICAgICBzcGNyLT5pbnRmX3R5cGUgIT0gR1JVQl9BQ1BJ
X1NQQ1JfSU5URl9UWVBFXzE2NTUwX0RCRzIpCiAgICAgcmV0dXJuIE5VTEw7CiAgIC8qIEZvciBu
b3csIHdlIG9ubHkgc3VwcG9ydCBieXRlIGFjY2Vzc2VzLiAqLwogICBpZiAoc3Bjci0+YmFzZV9h
ZGRyLmFjY2Vzc19zaXplICE9IEdSVUJfQUNQSV9HRU5BRERSX1NJWkVfQllURSAmJgpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL2FjcGkuaCBiL2luY2x1ZGUvZ3J1Yi9hY3BpLmgKaW5kZXggZjI4
NjJkYTc0Li4xMDQ2ZjIyZDcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9hY3BpLmgKKysrIGIv
aW5jbHVkZS9ncnViL2FjcGkuaApAQCAtMjAwLDggKzIwMCw5IEBAIHN0cnVjdCBncnViX2FjcGlf
Z2VuYWRkciB7CiBzdHJ1Y3QgZ3J1Yl9hY3BpX3NwY3IgewogICBzdHJ1Y3QgZ3J1Yl9hY3BpX3Rh
YmxlX2hlYWRlciBoZHI7CiAgIGdydWJfdWludDhfdCBpbnRmX3R5cGU7Ci0jZGVmaW5lIEdSVUJf
QUNQSV9TUENSX0lOVEZfVFlQRV8xNjU1MCAgMHgwMAotI2RlZmluZSBHUlVCX0FDUElfU1BDUl9J
TlRGX1RZUEVfMTY1NTBYIDB4MDEKKyNkZWZpbmUgR1JVQl9BQ1BJX1NQQ1JfSU5URl9UWVBFXzE2
NTUwICAgICAgMHgwMAorI2RlZmluZSBHUlVCX0FDUElfU1BDUl9JTlRGX1RZUEVfMTY1NTBfREJH
UCAweDAxCisjZGVmaW5lIEdSVUJfQUNQSV9TUENSX0lOVEZfVFlQRV8xNjU1MF9EQkcyIDB4MTIK
ICAgZ3J1Yl91aW50OF90IHJlc2VydmVkXzBbM107CiAgIHN0cnVjdCBncnViX2FjcGlfZ2VuYWRk
ciBiYXNlX2FkZHI7CiAgIGdydWJfdWludDhfdCBpbnRlcnJ1cHRfdHlwZTsKLS0gCjIuNDUuMgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
