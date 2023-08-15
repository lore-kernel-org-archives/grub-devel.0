Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CE6CC0015E
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 12:01:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVsih-0006D1-1Y; Tue, 15 Aug 2023 08:00:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lersek@redhat.com>) id 1qVsie-0006CG-3c
 for grub-devel@gnu.org; Tue, 15 Aug 2023 08:00:16 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lersek@redhat.com>) id 1qVsib-0002DT-Aq
 for grub-devel@gnu.org; Tue, 15 Aug 2023 08:00:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1692100811;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t3cR7fTIQuP+lDtbKxMKlLLsRZmUoBAR0ZDiCfDSuNE=;
 b=FEOy47098gqi+P7DchmXjjQRs3ktzIYEAbHkJBD7gWnRJROHzUSNm5LcanQDpo51z+aXUO
 UN9AyrsxzW4AQysdDoL1weGuadMJmgTCoUpqAgUxvMObWsTm4ltHyY6eco+viFX8NErgtP
 qnLMqKItcZy05wNNdlFijwkf35tfVB0=
Received: from mimecast-mx02.redhat.com (66.187.233.73 [66.187.233.73]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-556-Ce8FDw20PeydSqKisFlS4w-1; Tue, 15 Aug 2023 08:00:08 -0400
X-MC-Unique: Ce8FDw20PeydSqKisFlS4w-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 8279928088A2;
 Tue, 15 Aug 2023 12:00:07 +0000 (UTC)
Received: from [10.39.193.142] (unknown [10.39.193.142])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id E719A1121314;
 Tue, 15 Aug 2023 12:00:05 +0000 (UTC)
Message-ID: <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
Date: Tue, 15 Aug 2023 14:00:04 +0200
MIME-Version: 1.0
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Ard Biesheuvel <ardb@kernel.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: Frank Scheiner <frank.scheiner@web.de>,
 Oliver Steffen <osteffen@redhat.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
From: Laszlo Ersek <lersek@redhat.com>
In-Reply-To: <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lersek@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.04,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gOC8xNS8yMyAxMDoxNywgQXJkIEJpZXNoZXV2ZWwgd3JvdGU6Cj4gT24gVHVlLCAxNSBBdWcg
MjAyMyBhdCAwNTo0MiwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KPiA8cGhjb2RlckBn
bWFpbC5jb20+IHdyb3RlOgo+Pj4KPj4+IC4KPj4+Cj4+PiBBcmQgdGhpbmtzIHRoYXQgYSA2NCBi
aXQgYWxpZ25tZW50IGZvciBFRkkgR1VJRHMgaXMgYSBtaXN0YWtlIC0gc2VlIFsxXQo+Pj4gYW5k
IFsyXS4gSGVuY2UgTGludXggdXNlcyBgX19hbGlnbmVkKF9fYWxpZ25vZl9fKHUzMikpYCBmb3Ig
ImVmaV9ndWlkX3QiCj4+PiBzaW5jZSAyMDE5Lgo+Pgo+Pgo+PiBNeSBwYXRjaCBwcmVzZW50cyBh
IHJlbGlhYmlsaXR5IHBhcmFkaWdtOiBhY2NlcHQgYWxsIGlucHV0cywgcHJvZHVjZSBvdXRwdXRz
IHRoYXQgYXJlIGFsd2F5cyBhbGlnbmVkIHRvIDgtYnl0ZS4gSXQgY2FuIG1ha2Ugc2Vuc2UgZXZl
biB0aG91Z2ggSSBhZ3JlZSB0aGF0IHJlcXVpcmluZyA4LWJ5dGUgYWxpZ25tZW50IGZvciBVVUlE
IGlzIHdlaXJkLiBZZXQgaXQncyBkaWZmaWN1bHQgdG8ga25vdyBpZiBzb21lIG9ic2N1cmUgZmly
bXdhcmUgZG9lcyByZWx5IG9uIGl0IGluIHNvbWUgb25lIGluIGEgdGhvdXNhbmQgZWRnZSBjYXNl
Cj4gCj4gKzEKPiAKPiBUaGUgTGludXggc2lkZSBjaGFuZ2UgZW5zdXJlcyB0aGF0IHRoZSBPUyBk
b2VzIG5vdCBwcmVzZW50IG1pc2FsaWduZWQKPiBHVUlEcyB0byB0aGUgZmlybXdhcmUuCj4gCj4g
VGhlIHByb2JsZW0gd2l0aCA4LWJ5dGUgYWxpZ25tZW50IGlzIHRoYXQgaXQgZGV2aWF0ZXMgZnJv
bSBFREsyLCBhbmQKPiBjb3VsZCByZXN1bHQgaW4gc3RydWN0IGxheW91dCBjaGFuZ2VzIGR1ZSB0
byBwYWRkaW5nLiBHaXZlbiB0aGF0IEVESzIKPiB1c2VzIDMyLWJpdCBhbGlnbm1lbnQgb25seSwg
c29tZSBvZiB0aGUgc3RydWN0IHR5cGVzIGl0IGRlZmluZXMgbWlnaHQKPiBzdWRkZW5seSBuZWVk
IHRoZSBfX3BhY2tlZCBhdHRyaWJ1dGUgb24gMzItYml0IGJ1aWxkcyBpZiB0aGUgYWxpZ25tZW50
Cj4gb2YgdGhlIEdVSUQgdHlwZSBpcyBpbmNyZWFzZWQgdG8gNjQgYml0cy4KPiAKPiBFLmcuLAo+
IAo+IHN0cnVjdCB7Cj4gICB2b2lkICoKPiAgIGd1aWQKPiB9Cj4gCj4gd2lsbCBoYXZlIG5vIHBh
ZGRpbmcgaW4gMzItYml0IEVESzIgYmFzZWQgZmlybXdhcmUgYnVpbGRzLCBldmVuIGlmIHRoZQo+
IHNwZWMgY2xhaW1zIHRoYXQgR1VJRHMgYXJlIDY0LWJpdCBhbGlnbmVkLgo+IAo+IFNvIHRoZSBs
b3dlc3QgcmlzayBjaGFuZ2UgZm9yIExpbnV4IHdhcyB0byBpbmNyZWFzZSB0byAzMi1iaXQKPiBh
bGlnbm1lbnQsIGFzIGl0IGZpeGVzIGFueSBwb3RlbnRpYWwgaXNzdWVzIHdpdGggbWlzYWxpZ25l
ZAo+IGxvYWQtbXVsdGlwbGUgaW5zdHJ1Y3Rpb25zIG9uIEFSTSwgYW5kIG90aGVyIGFyY2hpdGVj
dHVyZXMgZG9uJ3QgY2FyZQo+IHRoYXQgbXVjaCBhYm91dCBhbGlnbm1lbnQgYW55d2F5Lgo+IAoK
VGhpcyBpcyB0ZXJyaWJsZS4KCkZpcnN0LCB0aGUgSXRhbml1bSBmaXJtd2FyZSBpbiBxdWVzdGlv
biBjbGVhcmx5IGVuZm9yY2VzIHRoZSA4LWJ5dGUKYWxpZ25tZW50LiAoQlRXLCBoYXZlIHdlIGNo
ZWNrZWQgSXRhbml1bSB3aXRoIGEgNC1ieXRlIGJ1dCBub3QgOC1ieXRlCmFsaWdubWVudD8pIEVk
azIgaGFzIGtpbGxlZCBvZmYgSXRhbml1bSBzdXBwb3J0LCBidXQgdGhlIFVFRkkgc3BlYyBzdGls
bApzcGVjaWZpZXMgYSBiaW5kaW5nIGZvciBJdGFuaXVtLiBBbmQsIHdlJ3JlIGhhdmluZyB0aGlz
IGRpc2N1c3Npb24gaW4KdGhlIGZpcnN0IHBsYWNlIGJlY2F1c2Ugb2YgSXRhbml1bS4gU28gd2Ug
bmVlZCB0byBtYWtlIHVwIG91ciBtaW5kcwphYm91dCBhZGhlcmluZyB0byB0aGUgOC1ieXRlIGFs
aWdubWVudCBvciBub3QuCgpTZWNvbmQsIHRoZSBmYWN0IHRoYXQgZWRrMiBkb2VzIG5vdCBhbGln
biBFRklfR1VJRCB0byA4IGJ5dGVzLCBjb250cmFyeQp0byB0aGUgc3BlYywgaXMgYWJzb2x1dGVs
eSB0ZXJyaWJsZS4gSSBkb24ndCB1bmRlcnN0YW5kIHRoZW4gaG93IGl0CndvcmtlZCBvbiBJdGFu
aXVtIGJlZm9yZSBJdGFuaXVtIHN1cHBvcnQgd2FzIGtpbGxlZC4KCldoYXQgSSBjYW4gaW1hZ2lu
ZSBpcyB0aGUgZm9sbG93aW5nIHNpdHVhdGlvbjoKLSB0aGUgVUVGSSBzcGVjIGRvZXMgbm90IG1h
dGNoIHJlYWxpdHkgKHRoZSByZWZlcmVuY2UgaW1wbGVtZW50YXRpb24pLAphbmQgdGhlIGFjdHVh
bGx5IHJlcXVpcmVkIGFsaWdubWVudCBpcyA0IGJ5dGVzIG9ubHkKLSBJdGFuaXVtIGlzIGhhcHB5
IHdpdGggdGhlIDQgYnl0ZXMgYWxpZ25tZW50IHRvbyAoSUlVQyBncnViJ3MgbWFsbG9jCmFsaWdu
cyBhdCAxIGJ5dGUgYnkgZGVmYXVsdCwgc28gdGhlIDQtYnl0ZSBhbGlnbm1lbnQgY291bGQgc3Rp
bGwgYmUKdmlvbGF0ZWQgaW4gcHJhY3RpY2UpCgpJJ2QgcmVhbGx5IGxpa2UgaWYgZWRrMiBjaGFu
Z2VkIEVGSV9HVUlEIHRvIG1hdGNoIHRoZSBzcGVjLCBidXQgYQpnaXQtZ3JlcCBmb3IgRUZJX0dV
SUQgaW4gZWRrMiBoZWFkZXIgZmlsZXMgcmV0dXJucyA4MDArIGxpbmVzLiBOb29uZQpldmVyIHdp
bGwgYXVkaXQgYWxsIHRob3NlIGxpbmVzLCB0byBjaGVjayBmb3IgdGhlIHBvdGFudGlhbCBwYWRk
aW5nCmluY3JlYXNlIHRoYXQgeW91IHJhaXNlLiBBYnNvbHV0ZWx5IHRlcnJpYmxlLgoKRWl0aGVy
IHdheSwgSSdkIHNheSBncnViIHN0aWxsIG5lZWRzIHR3byBkaXN0aW5jdCB0eXBlcywgb25lIHBh
Y2tlZAoqYW5kKiBhbGlnbmVkIChhdCA0IGJ5dGVzKSwgYW5kIGFub3RoZXIgb25seSBwYWNrZWQg
KGJ1dCBub3QgYWxpZ25lZCkuCgpMYXN6bG8KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
