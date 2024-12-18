Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65C21E77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:56:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvSi-0002yB-Ao; Wed, 18 Dec 2024 09:55:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kzak@redhat.com>) id 1tNvIS-0006nF-S1
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:45:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kzak@redhat.com>) id 1tNvIM-0001Uo-6Q
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:45:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1734533099;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Vn60nRsdeISg5F5xT1auCNjSlK4JTo/5ET489DMXjaE=;
 b=ejXV8EE7xxZA+dlXlpOKnrADqS6Qmzjc2evz5G+vc+Opv7/hYnuFLR8y0fZ8fRWwNuGHTf
 0I77fr9EHh5QdATANJMuqh83j2qh4MQWHkznjKsPIh8b0pbFrx3CofxdEETYgEszbsplX0
 PSlLgPlX9EYprHgqdNyu6kAJqb+TC8c=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-342-GaKwasT9NSq52txUBsufdg-1; Wed,
 18 Dec 2024 09:44:55 -0500
X-MC-Unique: GaKwasT9NSq52txUBsufdg-1
X-Mimecast-MFC-AGG-ID: GaKwasT9NSq52txUBsufdg
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 80F371955DD1; Wed, 18 Dec 2024 14:44:53 +0000 (UTC)
Received: from ws.net.home (unknown [10.45.225.204])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8FEA0196BB69; Wed, 18 Dec 2024 14:44:50 +0000 (UTC)
Date: Wed, 18 Dec 2024 15:44:45 +0100
From: Karel Zak <kzak@redhat.com>
To: Zdenek Kabelac <zdenek.kabelac@gmail.com>
Cc: Michael Chang <mchang@suse.com>, Glass Su <glass.su@suse.com>, 
 Heming Zhao <heming.zhao@suse.com>,
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, 
 grub-devel@gnu.org, util-linux@vger.kernel.org
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
Message-ID: <hdqz3hun3f5ftfwvimlopkmuujimtz5ilovkuajqesy6p4a7jd@7w6nkryhr2y7>
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
 <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
 <yjiu3c3e4aknayawhw7lw52kev6fvp4wm6n6wte4t27hx3fr4u__21682.4523567752$1734439545$gmane$org@cc5bu2ij2ia3>
 <dbc7728b-352b-4982-a171-d8f177388a19@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <dbc7728b-352b-4982-a171-d8f177388a19@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kzak@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-1.116,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 18 Dec 2024 09:55:42 -0500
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

T24gV2VkLCBEZWMgMTgsIDIwMjQgYXQgMTE6MTI6NTlBTSBHTVQsIFpkZW5layBLYWJlbGFjIHdy
b3RlOgo+IFNvcnJ5IHRvIHNheSB0aGlzLCBidXQgdGhlIGZhY3QgdGhlICdzb21lb25lJyBoYXMg
Y3JlYXRlZCAnR1VJRCcgZm9yIEdQVAo+IHdpdGggdGhlIG5hbWUgJ0JJT1MgYm9vdCcgZG9lc24n
dCByZWFsbHkgbWFrZSBhbnl0aGluZyBpbiB0aGUgTGludXggd29ybGQgLQo+IHNvIGZhciBJIHdh
cyBub3QgZXZlbiBhd2FyZSBzdWNoIHBhcnRpdGlvbiB0eXBlIGV4aXN0cyAobm90IHVzaW5nIHRo
aXMKPiBteXNlbGYpLgoKWWVzLCBwYXJ0aXRpb24gdHlwZXMgYXJlIGEgbGVnYWN5IGZyb20gdGhl
IHByZXZpb3VzIGNlbnR1cnkuIFRoZXkgaGF2ZQp2ZXJ5IGxpbWl0ZWQgcmVsZXZhbmNlIGluIHRv
ZGF5J3Mgd29ybGQuIFRoZXkgbWF5IG1ha2Ugc2Vuc2UgZm9yCnRoaW5ncyBsaWtlIGZpcm13YXJl
cyBvciBTeXN0ZW1kIERpc2NvdmVyYWJsZSBQYXJ0aXRpb25zLCBidXQgaW4gbW9zdApjYXNlcywg
aXQgaXMgb25seSB0aGUgZGV2aWNlIGNvbnRlbnQgdGhhdCBtYXR0ZXJzLiBJdCBpcyBpbXBvcnRh
bnQgdG8Kbm90ZSB0aGF0IHdlIGhhdmUgbm8gd2F5IG9mIHN5bmNocm9uaXppbmcgZGV2aWNlIGNv
bnRlbnQgYW5kIGRldmljZQp0eXBlcy4gQWRkaXRpb25hbGx5LCBmb3IgTGludXgsIGRldmljZSB0
eXBlcyBoYXZlIGhhZCBubyBtZWFuaW5nIHNpbmNlCnRoZSBiZWdpbm5pbmcuCgo+IFdlbGwgcHJv
dGVjdGlvbiBuZWVkcyB0byBiZSBmcm9tIGFsbCBzaWRlcyBoZXJlIC0gb3RoZXJ3aXNlIGl0IG1h
a2VzIG5vCj4gc2Vuc2UuICBXaGVuIHRoZSBncnViIHNlZXMgc29tZSBzaWduYXR1cmUsIGl0IG11
c3QgYmUgdGVsbGluZyB0byBhIHVzZXIgYW5kCj4gbm90IGp1c3QgbGV0IHVzZXIgdG8gbG9vc2Ug
aGlzIGRhdGEgYmxpbmRseS4KClllcywgdGhpcyBiZWhhdmlvciBzaG91bGQgYmUgc3RhbmRhcmQg
Zm9yIGFsbCBta2ZzLWxpa2UgYW5kCnBhcnRpdGlvbmluZyB0b29scy4gVGhlIHVzZSBvZiAtLWZv
cmNlIHNob3VsZCBiZSByZXF1aXJlZCBpbiBvcmRlciB0bwpwZXJmb3JtIGFueSBwb3RlbnRpYWxs
eSByaXNreSBhY3Rpb25zLgoKPiBBbmQgaW4gdGhlIHNhbWUgd2F5IGJsa2lkIHNob3VsZCBleHBv
c2UgaW5zdGFsbGVkIGdydWIgbG9hZGVyIC0gY3VycmVudGx5Cj4gdGhlIHBhcnRpdGlvbiB3aXRo
IGluc3RhbGxlZCBncnViIGxvb2tzICdlbXB0eScgd2l0aCBibGtpZC4uLi4KClRoZSBpc3N1ZSBJ
IHNlZSBpcyB0aGF0IGJvb3QgbG9hZGVycyBjYW4gY29leGlzdCB3aXRoIGZpbGVzeXN0ZW1zIG9u
CnRoZSBzYW1lIGRldmljZS4gVGhpcyBjYW4gbGVhZCB0byB1bmV4cGVjdGVkIHdhcm5pbmdzIHdo
ZW4gYXR0ZW1wdGluZwp0byB2aWV3IHRoZSBjb250ZW50cyBvZiB0aGUgZGV2aWNlIHVzaW5nIG1r
ZnMgdG9vbHMuCgogICAgS2FyZWwKCi0tIAogS2FyZWwgWmFrICA8a3pha0ByZWRoYXQuY29tPgog
aHR0cDovL2thcmVsemFrLmJsb2dzcG90LmNvbQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
