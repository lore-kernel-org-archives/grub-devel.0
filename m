Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 529EBC41535
	for <grub-devel@archiver.kernel.org>; Fri, 22 Dec 2023 14:19:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGgMY-0004l8-Au; Fri, 22 Dec 2023 09:18:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rGgMW-0004ku-Np
 for grub-devel@gnu.org; Fri, 22 Dec 2023 09:18:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rGgMU-0006EE-GD
 for grub-devel@gnu.org; Fri, 22 Dec 2023 09:18:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37784 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2208988AbjLVOSp (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 22 Dec 2023 15:18:45 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 22 Dec 2023 15:18:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, osteffen@redhat.com, mate.kukri@canonical.com
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
Message-ID: <20231222141844.okcmcog7yw4ayp3g@tomti.i.net-space.pl>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZYPmj-z84DpRk7OQ@dj3ntoo>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gVGh1LCBEZWMgMjEsIDIwMjMgYXQgMDE6MTc6MzVBTSAtMDYwMCwgT3NrYXJpIFBpcmhvbmVu
IHdyb3RlOgo+IEZpeGVzIGJ1aWxkIGZhaWx1cmUgZHVlIHRvIHRoZSBleHRyYV9kZXBzLmxzdCBm
aWxlIG5vdCBleGlzdGluZyBpbiB0aGUKPiB0YXJiYWxsLiBGb3VuZCB3aGlsZSB0cnlpbmcgdG8g
cGFja2FnZSBHUlVCIDIuMTIgZm9yIEdlbnRvby4KPgo+IG1ha2VbM106ICoqKiBObyBydWxlIHRv
IG1ha2UgdGFyZ2V0ICcvdmFyL3RtcC9wb3J0YWdlL3N5cy1ib290L2dydWItMi4xMi93b3JrL2dy
dWItMi4xMi9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QnLCBuZWVkZWQgYnkgJ3N5bWluZm8ubHN0
Jy4gIFN0b3AuCj4KPiBGaXhlczogODlmYmUwY2FjIChncnViLWNvcmUvTWFrZWZpbGUuYW06IE1h
a2UgcGF0aCB0byBleHRyYV9kZXBzLmxzdCByZWxhdGl2ZSB0byAkKHRvcF9zcmNkaXIpL2dydWIt
Y29yZSkKPiBGaXhlczogMTU0ZGNiMWFlIChidWlsZDogQWxsb3cgZXhwbGljaXQgbW9kdWxlIGRl
cGVuZGVuY2llcykKPgo+IFNpZ25lZC1vZmYtYnk6IE9za2FyaSBQaXJob25lbiA8eHhjM25jb3Jl
ZHh4QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
