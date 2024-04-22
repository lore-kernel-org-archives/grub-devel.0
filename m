Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72087C4345F
	for <grub-devel@archiver.kernel.org>; Mon, 22 Apr 2024 17:46:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ryxjX-0006QR-RF; Mon, 22 Apr 2024 13:45:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1ryxjT-0006Pg-DC
 for grub-devel@gnu.org; Mon, 22 Apr 2024 13:45:36 -0400
Received: from d.mail.sonic.net ([64.142.111.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1ryxjR-0003H4-MP
 for grub-devel@gnu.org; Mon, 22 Apr 2024 13:45:35 -0400
Received: from 192-184-189-83.static.sonic.net
 (192-184-189-83.static.sonic.net [192.184.189.83])
 (authenticated bits=0)
 by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 43MHjT4C020132;
 Mon, 22 Apr 2024 10:45:29 -0700
From: Forest <forestix@nom.one>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: development@efficientek.com
Subject: Re: [PATCH v2] cryptodisk: allow the user to retry failed passphrases
Date: Mon, 22 Apr 2024 10:45:29 -0700
Message-ID: <lu6d2jdffiuksomjl4ki3vohur85d55pfc@sonic.net>
References: <97561jd84or7mmdeugqh05lkdq168be1s5@sonic.net>
In-Reply-To: <97561jd84or7mmdeugqh05lkdq168be1s5@sonic.net>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVZLj4ab3Xj8TsQZ4uOQg58ttbdvdON1c8gicf3DiPU39kY8VrpZhOsdY9iZtbywqBkq86isifj2hhlE+cCPcKnI
X-Sonic-ID: C;RmP2G9AA7xGDVaX2+3YsPg== M;hPsLHNAA7xGDVaX2+3YsPg==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.50; envelope-from=forestix@nom.one;
 helo=d.mail.sonic.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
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

T24gU3VuLCAwNyBBcHIgMjAyNCAxNDo1MjozMiAtMDcwMCwgRm9yZXN0IHdyb3RlOgoKPkNoYW5n
ZXMgc2luY2UgbGFzdCByZXY6Cj4tIHJlcGxhY2Ugc29tZSBzcGFjZXMgd2l0aCB0YWJzCj4tIGJl
dHRlciBleHBsYWluIHRoZSBjbGVhcmluZyBvZiBncnViX2Vycm5vCj4tIGxldCBhbiBlbnZpcm9u
bWVudCB2YXJpYWJsZSBvdmVycmlkZSB0aGUgbnVtYmVyIG9mIHBhc3NwaHJhc2UgdHJpZXMKCkFz
IGEgbmV3IGNvbnRyaWJ1dG9yLCBpcyB0aGVyZSBzb21ldGhpbmcgSSBzaG91bGQgZG8gdG8gZW5z
dXJlIG15IHBhdGNoCmlzbid0IG92ZXJsb29rZWQ/ICBJJ20gbm90IHN1cmUgd2hhdCB0aGUgZGV2
ZWxvcG1lbnQgY2FkZW5jZSBoZXJlIGlzIGxpa2UsCmFuZCBzaW5jZSBuZXcgcGF0Y2hlcyB0byB0
aGUgc2FtZSBjb2RlIGhhdmUgYXJyaXZlZCBpbiB0aGUgd2Vla3Mgc2luY2UgSQpzdWJtaXR0ZWQg
dGhpcyBvbmUsIEknbSBzdGFydGluZyB0byB3b3JyeSB0aGF0IEkgbWlnaHQgaGF2ZSB0byBzdGFy
dCBhbGwKb3ZlciBhZ2FpbiBvbiBhIG5ldyBjb2RlIGJhc2UuCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
