Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 158B3CEF172
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 14:55:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syBcf-00035K-P9; Tue, 08 Oct 2024 10:55:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syBcb-00034u-JH
 for grub-devel@gnu.org; Tue, 08 Oct 2024 10:55:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syBca-0004u9-8j
 for grub-devel@gnu.org; Tue, 08 Oct 2024 10:55:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33750 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2241984AbkJHOza (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Oct 2024 16:55:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Oct 2024 16:55:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: Re: [PATCH v7 05/10] nx: add memory attribute get/set API
Message-ID: <20241008145529.k4v2v5d6avebaguf@tomti.i.net-space.pl>
References: <20241004144132.193965-1-mate.kukri@canonical.com>
 <20241004144132.193965-6-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241004144132.193965-6-mate.kukri@canonical.com>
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

T24gRnJpLCBPY3QgMDQsIDIwMjQgYXQgMDM6NDE6MjdQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBGb3IgTlgsIHdlIG5lZWQgdG8gc2V0IHRoZSBwYWdlIGFjY2VzcyBwZXJtaXNzaW9uIGF0
dHJpYnV0ZXMgZm9yIHdyaXRlCj4gYW5kIGV4ZWN1dGUgcGVybWlzc2lvbnMuCj4KPiBUaGlzIHBh
dGNoIGFkZHMgdHdvIG5ldyBwcmltaXRpdmVzLCBncnViX3NldF9tZW1fYXR0cnMoKSBhbmQKPiBn
cnViX2NsZWFyX21lbV9hdHRycygpLCBhbmQgYXNzb2NpYXRlZCBjb25zdGFudCBkZWZpbml0aW9u
cywgdG8gYmUgdXNlZAo+IGZvciB0aGF0IHB1cnBvc2UuCj4KPiBGb3IgbW9zdCBwbGF0Zm9ybXMs
IGl0IGFkZHMgYSBkdW1teSBpbXBsZW1lbnRhdGlvbi4KPgo+IE9uIEVGSSBwbGF0Zm9ybXMsIGl0
IGltcGxlbWVudHMgdGhlIHByaW1pdGl2ZXMgdXNpbmcgdGhlIEVGSQo+IE1lbW9yeSBBdHRyaWJ1
dGUgUHJvdG9jb2wgKGRlZmluZWQgaW4gVUVGSSAyLjEwIHNwZWNpZmljYXRpb24pLgo+Cj4gU2ln
bmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+IFNpZ25lZC1vZmYt
Ynk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgo+IFNpZ25l
ZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKVGhvdWdoIG9uZSBu
aXQgYmVsb3cuLi4KCj4gK2dydWJfZXJyX3QKPiArZ3J1Yl91cGRhdGVfbWVtX2F0dHJzIChncnVi
X2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLAo+ICsJCSAgICAgICBncnViX21lbV9hdHRy
X3Qgc2V0X2F0dHJzLCBncnViX21lbV9hdHRyX3QgY2xlYXJfYXR0cnMpCj4gK3sKPiArICBncnVi
X2VmaV9tZW1vcnlfYXR0cmlidXRlX3Byb3RvY29sX3QgKnByb3RvOwo+ICsgIGdydWJfZWZpX3Bo
eXNpY2FsX2FkZHJlc3NfdCBwaHlzYWRkciA9IGFkZHI7Cj4gKyAgc3RhdGljIGdydWJfZ3VpZF90
IHByb3RvY29sX2d1aWQgPSBHUlVCX0VGSV9NRU1PUllfQVRUUklCVVRFX1BST1RPQ09MX0dVSUQ7
Cj4gKyAgZ3J1Yl9lZmlfc3RhdHVzX3QgZWZpX3N0YXR1cyA9IEdSVUJfRUZJX1NVQ0NFU1M7Cj4g
KyAgZ3J1Yl9lZmlfdWludDY0X3QgdWVmaV9zZXRfYXR0cnMsIHVlZmlfY2xlYXJfYXR0cnM7Cj4g
Kwo+ICsKCi4uLiByZWR1bmRhbnQgZW1wdHkgbGluZS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
