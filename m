Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 023CACF34B0
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 15:59:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swOE6-0003ih-8o; Thu, 03 Oct 2024 11:58:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swOE3-0003iF-EE
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:58:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1swOE1-0005fS-TQ
 for grub-devel@gnu.org; Thu, 03 Oct 2024 11:58:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48884 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2232015AbkJCP6m (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Oct 2024 17:58:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Oct 2024 17:58:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <20241003155841.yrduydixi3j7gfpf@tomti.i.net-space.pl>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gRnJpLCBTZXAgMDYsIDIwMjQgYXQgMDU6MTA6NTJQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gR0lUIHJlcG8gZm9yIHYxOTogaHR0cHM6Ly9naXRodWIuY29tL2xj
cC9ncnViMi90cmVlL3RwbTItdW5sb2NrLXYxOQo+Cj4gVGhpcyBwYXRjaCBzZXJpZXMgaXMgYmFz
ZWQgb24gIkF1dG9tYXRpYyBUUE0gRGlzayBVbmxvY2siKCoxKSBwb3N0ZWQgYnkKPiBIZXJuYW4g
R2F0dGEgdG8gaW50cm9kdWNlIHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1ld29yayBhbmQgVFBNMiBz
dGFjawo+IHRvIEdSVUIyLCBhbmQgdGhpcyBjb3VsZCBiZSBhIHVzZWZ1bCBmZWF0dXJlIGZvciB0
aGUgc3lzdGVtcyB0bwo+IGltcGxlbWVudCBmdWxsIGRpc2sgZW5jcnlwdGlvbi4KPgo+IFRvIHN1
cHBvcnQgVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQoKjIpLCBwYXRjaCAxfjcsOS0xNiBhcmUgZ3Jh
YmJlZCBmcm9tCj4gRGFuaWVsIEF4dGVucydzICJhcHBlbmRlZCBzaWduYXR1cmUgc2VjdXJlIGJv
b3Qgc3VwcG9ydCIgKCozKSB0byBpbXBvcnQKPiBsaWJ0YXNuMSBpbnRvIGdydWIyLiBCZXNpZGVz
LCB0aGUgbGlidGFzbjEgdmVyc2lvbiBpcyB1cGdyYWRlZCB0bwo+IDQuMTkuMCBpbnN0ZWFkIG9m
IDQuMTYuMCBpbiB0aGUgb3JpZ2luYWwgcGF0Y2guCgpJIHRyaWVkIHRvIGJ1aWxkIHRoaXMgcGF0
Y2ggc2V0IGFuZCBnb3QgdGhpcyBlcnJvcnM6CgogIC4vY29uZmlndXJlIC0tdGFyZ2V0PWkzODYg
LS13aXRoLXBsYXRmb3JtPXBjIC4uLgogIG1ha2UKICAuLi4KICB0ZXN0cy9hc24xL3Rlc3RzL1Rl
c3Rfb3ZlcmZsb3cuYzogSW4gZnVuY3Rpb24g4oCYdGVzdF9vdmVyZmxvd+KAmToKICB0ZXN0cy9h
c24xL3Rlc3RzL1Rlc3Rfb3ZlcmZsb3cuYzo0ODo1MDogZXJyb3I6IGxlZnQgc2hpZnQgb2YgbmVn
YXRpdmUgdmFsdWUgWy1XZXJyb3I9c2hpZnQtbmVnYXRpdmUtdmFsdWVdCiAgICAgICAgIHVuc2ln
bmVkIGxvbmcgbnVtID0gKChsb25nKSBHUlVCX1VJTlRfTUFYKSA8PCAyOwogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXn4KICBjYzE6IGFsbCB3YXJu
aW5ncyBiZWluZyB0cmVhdGVkIGFzIGVycm9ycwoKTWF5IEkgYXNrIHlvdSB0byB0ZXN0IDMyLWJp
dCBidWlsZHMsIGUuZy4gYXMgYWJvdmUsIGJlZm9yZSBwb3N0aW5nIG5leHQKdmVyc2lvbnMgb2Yg
cGF0Y2hlcz8KCkkgd2lsbCBzZW5kIG1vcmUgY29tbWVudHMgaW4gdGhlIGZvbGxvd2luZyBkYXlz
LiBJIHdpbGwgZHJvcCB5b3UgYSBsaW5lCndoZW4geW91IGNhbiByZXBvc3QgdGhlIHBhdGNoIHNl
dC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
