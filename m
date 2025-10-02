Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 48289CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 16:12:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4Luc-0008Ot-5G; Thu, 02 Oct 2025 12:12:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4Lua-0008Of-Tx
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:12:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4LuN-000053-H4
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:12:08 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33268 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278106AblJBQLs (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 18:11:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 18:11:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3 8/9] 00_header.in: wire grub.cfg to use env_block when
 present
Message-ID: <20251002161147.pdd6fl6z5o6a3x7a@tomti.i.net-space.pl>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-9-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002064622.154952-9-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDI6NDY6MjFQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIGV4dGVuZHMgdGhlIGdlbmVyYXRlZCBn
cnViLmNmZyBzbyB0aGF0IGl0IGNhbiB1c2UgdGhlCj4gZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxv
Y2sgd2hlbiB0aGUgdmFyaWFibGUgZW52X2Jsb2NrIGlzIGRlZmluZWQuCj4gRHVyaW5nIGJvb3Qs
IGlmIGVudl9ibG9jayBpcyBzZXQsIGdydWIuY2ZnIGJ1aWxkcyBhIGRldmljZSBwYXRoIGZvciBp
dCwKPiBleHBvcnRzIHRoZSB2YXJpYWJsZSwgYW5kIHRoZW4gbG9hZHMgaXRzIGNvbnRlbnRzIGlu
IGFkZGl0aW9uIHRvIHRoZQo+IG5vcm1hbCBncnViZW52IGZpbGUuCj4KPiBXaGVuIEdSVUIgd3Jp
dGVzIHZhcmlhYmxlcyBzdWNoIGFzIG5leHRfZW50cnkgb3Igc2F2ZWRfZW50cnksIHRoZSBzYXZl
Cj4gY29tbWFuZHMgYXJlIGNoYW5nZWQgdG8gd3JpdGUgaW50byBlbnZfYmxvY2sgaWYgaXQgaXMg
c2V0LCBhbmQgdG8gZmFsbAo+IGJhY2sgdG8gdGhlIGdydWJlbnYgZmlsZSBvdGhlcndpc2UuIElu
IHRoaXMgd2F5IHRoZSBleHRlcm5hbCBlbnZpcm9ubWVudAo+IGJsb2NrIGlzIHVzZWQgYXV0b21h
dGljYWxseSwgYW5kIGV4aXN0aW5nIGNvbW1hbmRzIGxpa2Ugc2F2ZWRlZmF1bHQgb3IKPiBzYXZl
X2VudiBkbyBub3QgbmVlZCB0byBjaGFuZ2UuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENo
YW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEz
QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
