Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1EA89C369D1
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 10:57:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7BJF-0004z7-TO; Tue, 22 Apr 2025 06:57:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1u7BJD-0004yl-Ia
 for grub-devel@gnu.org; Tue, 22 Apr 2025 06:56:59 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1u7BJA-0003T2-Qx
 for grub-devel@gnu.org; Tue, 22 Apr 2025 06:56:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1745319414;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xKZnmUzjOjL4IpS4+mgifAytcKnwU7Lw0qmyjFXJ2oE=;
 b=iL2CCOu0G1a01+iAiBeQVF6zgxB9eKzQgQ1FkHS085dMHYXihyAAedt58sE7wKl7oD25xN
 Jjs1khEqbYpN6eIoB5RTljn9fjfbE9MmrNAWrZ2305JdgBhs4J4fFfQMiJcLNIlLbWqzsb
 eBUwolwvKsvzdY9Vuf5gKQfd4TNltRU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-54-Aq8leCriOHe1ZllB_Thhhw-1; Tue,
 22 Apr 2025 06:56:51 -0400
X-MC-Unique: Aq8leCriOHe1ZllB_Thhhw-1
X-Mimecast-MFC-AGG-ID: Aq8leCriOHe1ZllB_Thhhw_1745319409
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1C55519560A6; Tue, 22 Apr 2025 10:56:44 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.32.45])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6C7E3180045C; Tue, 22 Apr 2025 10:56:43 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id B30BC18003A9; Tue, 22 Apr 2025 12:56:40 +0200 (CEST)
Date: Tue, 22 Apr 2025 12:56:40 +0200
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
Message-ID: <jhax7lmh4kthvka7l72y3pczvpoh5yfpqowdikgcohxm3efwh7@zuuxv7j2l7o4>
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-4-alec.r.brown@oracle.com>
 <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
 <IA1PR10MB68301BE778ED45723089760FBCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
 <CAEaD8JOyLp-yvy1cB+m8RMgytJK_QyOjJkqGtX-Njvh_pcrM9g@mail.gmail.com>
 <IA1PR10MB68307FE56A7B95CA4BC8681FBCB12@IA1PR10MB6830.namprd10.prod.outlook.com>
 <CAEaD8JMycyghMYgCdV6SNxS2j+WdPHKdiAOgtoNYpgo0CZMvSQ@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAEaD8JMycyghMYgCdV6SNxS2j+WdPHKdiAOgtoNYpgo0CZMvSQ@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fj56jmO4VY-xqZq3crWhkP9hAA6GtUejDl8lmCshgkg_1745319409
X-Mimecast-Originator: redhat.com
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.411,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
From: Gerd Hoffmann via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>, Alec Brown <alec.r.brown@oracle.com>,
 christopher.obbard@linaro.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org,
 Oliver Steffen <osteffen@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

ICBIaSwKCj4gPiA+IENhbiBHUlVCIHBhcnNlIGltYWdlIGFuZCBnZXQga2VybmVsIGFuZCBpbml0
cmQgb3V0IG9mIGl0IGFuZCBsb2FkCj4gPiA+IGxpa2UgTGludXg/IFdoYXQgcHJldmVudHMgYWRk
IGRvaW5nIHNvLiBUaGlzIGlzIG5vdCBhIHByb2JsZW0gZm9yCj4gPiA+IHRoaXMgcGF0Y2ggcGVy
IHNlIGJ1dCBJIHdhbnQgdG8gdW5kZXJzdGFuZAoKPiA+IElmIHdlIGFyZW4ndCB1dGlsaXppbmcg
dGhlIEVGSSBzdHViIGluIHRoZSBVS0ksIHdlIGNvdWxkIHBhcnNlIHRoZQo+ID4ga2VybmVsIGFu
ZCBpbml0cmQgZnJvbSB0aGUgc2VjdGlvbiBkYXRhIGFuZCBsb2FkIGl0IGZyb20gdGhlcmUuIElu
Cj4gPiB0aGF0IGNhc2UsIEkgc3VwcG9zZSBpdCB3b3VsZCBiZSBwb3NzaWJsZSB0byBsb2FkIGl0
IGZvciBhIGNvcmVib290Cj4gPiBvciBCSU9TIG1hY2hpbmUuCgpXZWxsLCB5ZXMgYW5kIG5vLiAg
QSBVS0kgaXMgbW9yZSB0aGFuIGp1c3QgYSBwYWNrYWdpbmcgZm9ybWF0IC4uLgoKVGhlIHN5c3Rl
bWQtc3R1YiBjYW4gZm9yIGV4YW1wbGUgbG9hZCBleHRlbnNpb25zLCB3aGljaCB1c2VzIEVGSQpw
cm90b2NvbHMgZm9yIGZpbGVzeXN0ZW0gYWNjZXNzLiAgVGhhdCBjb21lcyB3aXRoIGNoYWxsZW5n
ZXMgZXZlbiBpbiBFRkkKbW9kZSBiZWNhdXNlIGdydWIgZG9lcyBub3QgcmVnaXN0ZXIgRUZJX1NJ
TVBMRV9GSUxFU1lTVEVNX1BST1RPQ09MCmluc3RhbmNlcyBmb3IgdGhlIG5vbi1FU1AgZmlsZXN5
c3RlbXMgaXQgaXMgYWJsZSB0byByZWFkLCBzbyB0aGF0IGNhbgp3b3JrIG9ubHkgZm9yIFVLSXMg
bG9hZGVkIGZyb20gdGhlIEVTUC4KCkFsc28gdGhlIGluaXRyZCAoc3lzdGVtZC1ncHQtYXV0by1n
ZW5lcmF0b3IgdG8gYmUgZXhhY3QpIHdpbGwgbG9vayBmb3IKdGhlIExvYWRlckRldmljZVBhcnRV
VUlEIEVGSSB2YXJpYWJsZSB0byBmaWd1cmUgd2hpY2ggZGlzayBpdCBoYXMgYmVlbgpib290ZWQg
ZnJvbSB3aGVuIHNlYXJjaGluZyBmb3IgdGhlIHJvb3QgZmlsZXN5c3RlbSwgd2hpY2ggb2J2aW91
c2x5IGlzCm5vdCBnb2luZyB0byB3b3JrIG9uIEJJT1MvY29yZWJvb3QuICBUaGVyZSBhcmUgd2F5
cyB0byBoYWNrIGFyb3VuZCB0aGF0CmxpbWl0YXRpb24sIGZvciBleGFtcGxlIGJ5IGltcGxlbWVu
dGluZyB0aGUgcm9vdCBmaWxlc3lzdGVtIHNlYXJjaCBpbgpncnViICsgcGF0Y2ggdGhlIGtlcm5l
bCBjb21tYW5kIGxpbmUuCgpXZSBldmVuIGhhZCBhIHByb3RvdHlwZSBmb3IgdGhlIGxhdHRlciwg
dG8gYWxsb3cgaHlicmlkIEJJT1MvVUVGSSBjbG91ZAppbWFnZXMgdXNpbmcgVUtJcywgYnV0IGF0
IHRoZSBlbmQgb2YgdGhlIGRheSBkcm9wcGVkIHRoZSBiYWxsIG9uIHRoaXMKYW5kIHdlbnQgZm9y
IHNlcGFyYXRlIFVLSSBpbWFnZXMgZm9yIGEgbnVtYmVyIG9mIHJlYXNvbnMuCgo+IEkgcHJvcG9z
ZSB0aGVuIHRvIGhhdmUgc29tZSBraW5kIG9mICJ1a2kiIGNvbW1hbmQgd2hpY2ggd291bGQgbWFw
IHRvCj4gRUZJIGNoYWlubG9hZGVyIGZvciBub3cgYW5kIGxhdGVyIHdlIGNhbiBhZGQgaW1wbGVt
ZW50YXRpb24gZm9yCj4gbm9uLUVGSS4KCkFsaWFzaW5nICd1a2knIHRvICdjaGFpbmxvYWRlcicg
aXMgcHJvYmFibHkgYSBnb29kIGlkZWEsIGV2ZW4gb2Ygb25seQpmb3IgYmV0dGVyIHVzYWJpbGl0
eS4gIEl0J3Mgbm90IG9idmlvdXMgdGhhdCAnY2hhaW5sb2FkZXInIHNob3VsZCBiZQp1c2VkIHRv
IGxvYWQgVUtJcy4KCldoZW4gaXQgY29tZXMgdG8gaW1wbGVtZW50ICd1a2knIGZvciBub24tRUZJ
IHN5c3RlbXMgSSBoYXZlIG15IGRvdWJ0cwp0aGF0IHRoaXMgYWRkcyBtdWNoIHZhbHVlIGR1ZSB0
byBVS0lzIGJlaW5nIGRlc2lnbmVkIGZvciBFRkkgc3lzdGVtcwphcyBvdXRsaW5lZCBhYm92ZS4K
Cm15IHR3byBjZW50cywKICBHZXJkCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
