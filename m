Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB92ECE79AD
	for <grub-devel@archiver.kernel.org>; Wed, 20 Sep 2023 05:40:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qipwO-0002IB-QS; Wed, 20 Sep 2023 01:40:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1qipwM-0002Hw-ES
 for grub-devel@gnu.org; Wed, 20 Sep 2023 01:39:58 -0400
Received: from relay1.mymailcheap.com ([144.217.248.100])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1qipwK-0005b7-Ki
 for grub-devel@gnu.org; Wed, 20 Sep 2023 01:39:58 -0400
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
 by relay1.mymailcheap.com (Postfix) with ESMTPS id 330D03E876
 for <grub-devel@gnu.org>; Wed, 20 Sep 2023 05:39:54 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 by nf1.mymailcheap.com (Postfix) with ESMTPSA id B251A4007F
 for <grub-devel@gnu.org>; Wed, 20 Sep 2023 05:39:48 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by mail20.mymailcheap.com (Postfix) with ESMTPSA id 8431740874
 for <grub-devel@gnu.org>; Wed, 20 Sep 2023 05:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=aosc.io; s=default;
 t=1695188388; bh=Ig/m1f/kKKliDKLPRPVrRHsrC0TCS4IThuSxQViqRq8=;
 h=Date:From:To:Subject:From;
 b=kjDuLGJHETJf0z8NkQd5+rejzJEBGIallxid81iwzeXnp3X7I95XiWHaVHRV9JegD
 3BoNYssD8ES2DovKmCDXwGkY55/pobjLfpxnH+PDCyKQ5n8NxLRADbfECrfm4ZiGSj
 of4V1ZSL8DFrjOYYFnrSxU7+mjPF34oaNUIzc3Rs=
MIME-Version: 1.0
Date: Tue, 19 Sep 2023 22:39:47 -0700
From: jeffbai@aosc.io
To: grub-devel@gnu.org
Subject: [PATCH] util/grub-mkrescue: specify -iso-level 3 in xorriso options
Message-ID: <4cc8af80062837238ec026d30783eecb@aosc.io>
X-Sender: jeffbai@aosc.io
X-Rspamd-Queue-Id: B251A4007F
X-Rspamd-Server: nf1.mymailcheap.com
X-Spamd-Result: default: False [-0.10 / 10.00]; MIME_GOOD(-0.10)[text/plain];
 FROM_EQ_ENVFROM(0.00)[]; FUZZY_BLOCKED(0.00)[rspamd.com];
 RCVD_COUNT_ONE(0.00)[1]; ARC_NA(0.00)[];
 ASN(0.00)[asn:16276, ipnet:51.83.0.0/16, country:FR];
 MIME_TRACE(0.00)[0:+]; RCVD_TLS_ALL(0.00)[];
 FROM_NO_DN(0.00)[];
 PREVIOUSLY_DELIVERED(0.00)[grub-devel@gnu.org];
 RCVD_VIA_SMTP_AUTH(0.00)[]; RCPT_COUNT_ONE(0.00)[1];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; TO_DN_NONE(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[]
X-Rspamd-Action: no action
Received-SPF: permerror client-ip=144.217.248.100;
 envelope-from=jeffbai@aosc.io; helo=relay1.mymailcheap.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 T_SPF_PERMERROR=0.01 autolearn=ham autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBpcyBuZWVkZWQgZm9yIGFyY2hpdGVjdHVyZXMgd2hvc2UgRUZJIGV4ZWN1dGFibGVzIGhh
cyBmaWxlIG5hbWVzIAp0aGF0CmV4Y2VlZHMgdGhlIDguMyAoZXh0ZW5zaW9uLnN1ZmZpeCkgY29u
dmVudGlvbiwgc3VjaCBhcyBMb29uZ0FyY2g2NAooYm9vdGxvb25nYXJjaDY0LmVmaSkuCgpTaWdu
ZWQtb2ZmLWJ5OiBNaW5nY29uZyBCYWkgPGplZmZiYWlAYW9zYy5pbz4KLS0tCiAgdXRpbC9ncnVi
LW1rcmVzY3VlLmMgfCAyICsrCiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIGIvdXRpbC9ncnViLW1rcmVzY3VlLmMKaW5k
ZXggYWJjYzFjMmY1Li4yNzY5NmUwMzQgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5j
CisrKyBiL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5jCkBAIC01MTQsNiArNTE0LDggQEAgbWFpbiAoaW50
IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgIHhvcnJpc29fcHVzaCAoIi1hcyIpOwogICAgeG9ycmlz
b19wdXNoICgibWtpc29mcyIpOwogICAgeG9ycmlzb19wdXNoICgiLWdyYWZ0LXBvaW50cyIpOwor
ICB4b3JyaXNvX3B1c2ggKCItaXNvLWxldmVsIik7CisgIHhvcnJpc29fcHVzaCAoIjMiKTsKCiAg
ICBpc285NjYwX2RpciA9IGdydWJfdXRpbF9tYWtlX3RlbXBvcmFyeV9kaXIgKCk7CiAgICBncnVi
X3V0aWxfaW5mbyAoInRlbXBvcmFyeSBpc285NjYwIGRpciBpcyBgJXMnIiwgaXNvOTY2MF9kaXIp
OwotLSAKMi4zOS4xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
