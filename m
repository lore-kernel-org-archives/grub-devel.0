Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46456CFB45C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 14:51:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syBY2-0002Ks-7P; Tue, 08 Oct 2024 10:50:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syBY0-0002Kj-AA
 for grub-devel@gnu.org; Tue, 08 Oct 2024 10:50:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syBXy-0004BW-R5
 for grub-devel@gnu.org; Tue, 08 Oct 2024 10:50:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33742 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2230174AbkJHOum (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Oct 2024 16:50:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Oct 2024 16:50:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: Re: [PATCH v7 04/10] modules: load module sections at page-aligned
 addresses
Message-ID: <20241008145039.vmsxog7iz6362rac@tomti.i.net-space.pl>
References: <20241004144132.193965-1-mate.kukri@canonical.com>
 <20241004144132.193965-5-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241004144132.193965-5-mate.kukri@canonical.com>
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

T24gRnJpLCBPY3QgMDQsIDIwMjQgYXQgMDM6NDE6MjZQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBDdXJyZW50bHkgd2UgbG9hZCBtb2R1bGUgc2VjdGlvbnMgYXQgd2hhdGV2ZXIgYWxpZ25t
ZW50IGdjYytsZCBoYXBwZW5lZAo+IHRvIGR1bXAgaW50byB0aGUgRUxGIHNlY3Rpb24gaGVhZGVy
LCB3aGljaCBpcyBvZnRlbiBsZXNzIHRoZW4gdGhlIHBhZ2UKPiBzaXplLiBTaW5jZSBOWCBwcm90
ZWN0aW9ucyBhcmUgcGFnZSBiYXNlZCwgdGhpcyBhbGlnbm1lbnQgbXVzdCBiZQo+IHJvdW5kZWQg
dXAgdG8gcGFnZSBzaXplIG9uIHBsYXRmb3JtcyBzdXBwb3J0aW5nIE5YIHByb3RlY3Rpb25zLgo+
Cj4gVGhpcyBwYXRjaCBzd2l0Y2hlcyBFRkkgcGxhdGZvcm1zIHRvIGxvYWQgbW9kdWxlIHNlY3Rp
b25zIGF0IDRrQgo+IHBhZ2UtYWxpZ25lZCBhZGRyZXNzZXMuCj4KPiBJdCB0aGVuIGNoYW5nZXMg
dGhlIGFsbG9jYXRpb24gc2l6ZSBjb21wdXRhdGlvbiBhbmQgdGhlIGxvYWRlciBjb2RlIGluCj4g
Z3J1Yl9kbF9sb2FkX3NlZ21lbnRzKCkgdG8gYWxpZ24gdGhlIGxvY2F0aW9ucyBhbmQgc2l6ZXMg
dXAgdG8gdGhlc2UKPiBib3VuZGFyaWVzLCBhbmQgZmlsbHMgYW55IGFkZGVkIHBhZGRpbmcgd2l0
aCB6ZXJvcy4KPgo+IEFsbCBvZiB0aGlzIGhhcHBlbnMgYmVmb3JlIHJlbG9jYXRpb25zIGFyZSBh
cHBsaWVkLCBzbyB0aGUgcmVsb2NhdGlvbnMKPiBmYWN0b3IgdGhhdCBpbiB3aXRoIG5vIGNoYW5n
ZS4KPgo+IFNpZ25lZC1vZmYtYnk6IFBldGVyIEpvbmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KPiBT
aWduZWQtb2ZmLWJ5OiBMYXN6bG8gRXJzZWsgPGxlcnNla0ByZWRoYXQuY29tPgo+IFNpZ25lZC1v
ZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgo+IFNp
Z25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KClJldmll
d2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
