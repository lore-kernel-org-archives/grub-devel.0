Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02664CFA466
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 11:49:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNV4M-0005RO-M4; Mon, 24 Nov 2025 06:49:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vNV4B-0005Jc-53
 for grub-devel@gnu.org; Mon, 24 Nov 2025 06:49:21 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vNV49-0004xv-OW
 for grub-devel@gnu.org; Mon, 24 Nov 2025 06:49:10 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49818 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279338AblKXLtH (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Nov 2025 12:49:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Nov 2025 12:49:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, pjones@redhat.com,
 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com
Subject: Re: [PATCH v2 5/5] blsuki: error out if unexpected arguments are
 supplied
Message-ID: <20251124114906.of75fv5r33s4usz6@tomti.i.net-space.pl>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
 <20251124093947.4040532-6-radoslav.kolev@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251124093947.4040532-6-radoslav.kolev@suse.com>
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

QWRkaW5nIEFsZWMsIFBldGVyLCBTdGV2ZSwgTWFydGEsIExlbywgTHVjYSwgTWF0ZSBhbmQgSnVs
aWFuLiBQbGVhc2UKa2VlcCB0aGVzZSBmb2xrcyBpbiB0aGUgbG9vcCBmb3IgdGhpcyBwYXRjaCBz
ZXQuCgpPbiBNb24sIE5vdiAyNCwgMjAyNSBhdCAxMTozOTo0N0FNICswMjAwLCBSYWRvc2xhdiBL
b2xldiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIGNhbiBiZSBlc3BlY2lhbGx5IGhlbHBm
dWwsIGFzIHRoZSBGZWRvcmEgdmVyc2lvbiBvZiB0aGUgYmxzY2ZnCj4gYWN0dWFsbHkgbWFkZSB1
c2Ugb2YgYXJndW1lbnRzLiBJbiBjYXNlIG9mIG9sZCBjb25maWdzL3NjcmlwdHMgdGhlCj4gbmV3
IGltcGxlbWVudGF0aW9uIHdpbGwgbm93IGVycm9yIG91dCBpbnN0ZWFkIG9mIGZhbGxpbmcgYmFj
ayB0bwo+IGRlZmF1bHRzIHNpbGVudGx5Lgo+Cj4gU2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29s
ZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvY29tbWFuZHMv
YmxzdWtpLmMgfCA4ICsrKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyks
IDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3Vr
aS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gaW5kZXggMGZkNDQ1OGU2Li4wOWY2
YmI0ZWYgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gQEAgLTE0NTQsOSArMTQ1NCwxMSBAQCBibHN1
a2lfY21kIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgZW51bSBibHN1a2lfY21kX3R5cGUg
Y21kX3R5cGUpCj4gIH0KPgo+ICBzdGF0aWMgZ3J1Yl9lcnJfdAo+IC1ncnViX2NtZF9ibHNjZmcg
KGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYyBfX2F0dHJpYnV0ZV9fICgodW51
c2VkKSksCj4gK2dydWJfY21kX2Jsc2NmZyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGlu
dCBhcmdjLAo+ICAJCSBjaGFyICoqYXJncyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCj4gIHsK
PiArICBpZiAoYXJnYyAhPSAwKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9BUkdVTUVOVCwgTl8oIm5vIGFyZ3VtZW50cyBleHBlY3RlZCwgc2VlIC0taGVscCIpKTsKPiAg
ICByZXR1cm4gYmxzdWtpX2NtZCAoY3R4dCwgQkxTVUtJX0JMU19DTUQpOwo+ICB9Cj4KPiBAQCAt
MTQ2NCw5ICsxNDY2LDExIEBAIHN0YXRpYyBncnViX2V4dGNtZF90IGJsc19jbWQ7Cj4KPiAgI2lm
ZGVmIEdSVUJfTUFDSElORV9FRkkKPiAgc3RhdGljIGdydWJfZXJyX3QKPiAtZ3J1Yl9jbWRfdWtp
IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVu
dXNlZCkpLAo+ICtncnViX2NtZF91a2kgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQg
YXJnYywKPiAgCQkgY2hhciAqKmFyZ3MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQo+ICB7Cj4g
KyAgaWYgKGFyZ2MgIT0gMCkKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
QVJHVU1FTlQsIE5fKCJubyBhcmd1bWVudHMgZXhwZWN0ZWQsIHNlZSAtLWhlbHAiKSk7Cj4gICAg
cmV0dXJuIGJsc3VraV9jbWQgKGN0eHQsIEJMU1VLSV9VS0lfQ01EKTsKPiAgfQoKSSBhbSBub3Qg
Y29udmluY2VkIHdlIGhhdmUgdG8gaGF2ZSB0aGlzLiBJIHdhbnQgdG8gaGVhciBvdGhlciBmb2xr
cwpvcGluaW9uIGhlcmUuIElmIHlvdSBjb252aW5jZSBtZSB0byBoYXZlIHRoaXMgYmVoYXZpb3Ig
Zm9yIHRoZXNlCmNvbW1hbmRzIEkgdGhpbmsgdGhpcyBleGNlcHRpb24gaGF2ZSB0byBiZSBkb2N1
bWVudGVkIGluIHRoZSBHUlVCCmRvY3VtZW50YXRpb24uCgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
