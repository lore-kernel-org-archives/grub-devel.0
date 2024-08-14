Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5E54C3DA4A
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 13:45:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seEIj-0000VN-NW; Wed, 14 Aug 2024 09:44:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seEIh-0000N0-Kq
 for grub-devel@gnu.org; Wed, 14 Aug 2024 09:44:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seEIg-0005Qm-4K
 for grub-devel@gnu.org; Wed, 14 Aug 2024 09:44:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33522 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2139668AbkHNNo0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Aug 2024 15:44:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Aug 2024 15:44:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] docs: Document all GRUB modules
Message-ID: <20240814134425.op6c55hh5bfiwfvo@tomti.i.net-space.pl>
References: <20240804163251.4676-1-adhamilt@gmail.com>
 <20240804163251.4676-2-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240804163251.4676-2-adhamilt@gmail.com>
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

T24gU3VuLCBBdWcgMDQsIDIwMjQgYXQgMTE6MzI6NTFBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFkZCBkb2N1bWVudGF0aW9uIGZvciBhbGwgR1JVQiBtb2R1bGVzIGNvbnRhaW5l
ZCBpbiB0aGUgc291cmNlIGNvZGUgdHJlZS4KPiBXaGVuIHBvc3NpYmxlLCBjcm9zcy1yZWZlcmVu
Y2VzIHRvIGFkZGl0aW9uYWwgZGV0YWlsIG9uIGNvbW1hbmRzIHdhcyBhZGRlZAo+IGZyb20gdGhl
aXIgY29ycmVzcG9uZGluZyBtb2R1bGUgZG9jdW1lbnRhdGlvbi4gSW4gYWRkaXRpb24sIGRvY3Vt
ZW50YXRpb24KPiBmb3IgdGhlIGZpbGUgY29tbWFuZCB3YXMgYWRkZWQuCj4KPiBTaWduZWQtb2Zm
LWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBE
YW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKVGhhbmsgeW91IGZvciBkb2N1
bWVudGluZyBhbGwgdGhlc2UgbW9kdWxlcyBhbmQgY29tbWFuZHMhCkl0IGlzIHJlYWxseSB1c2Vm
dWwhCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
