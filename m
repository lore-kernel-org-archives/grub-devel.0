Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2BB1DC021B2
	for <grub-devel@archiver.kernel.org>; Tue, 25 Feb 2025 12:23:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmtyO-0007BQ-0A; Tue, 25 Feb 2025 07:23:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1tmtyJ-00079W-8a
 for grub-devel@gnu.org; Tue, 25 Feb 2025 07:23:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1tmtyH-0000zB-6L
 for grub-devel@gnu.org; Tue, 25 Feb 2025 07:23:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1740486211;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=tgq+lyhap9QZSGWvg9H9nBZhxbckMld8ZSEoP2a5rp4=;
 b=KVFZA7zVdVGOGw4Zmov6X2OJBoZdd1+Oc7B9LoV8gDuydlr+j5Kwy/ClwBOCjNih+Kl2OW
 EHe1sSvfUUkzYt+wOGCekWLUsm8UJMFRnw/7EQloUNaRhjM/5dJtTmycOp/YMTft6/EoSg
 3gH3ccyBZ1J/f0xhV96sYXf27gjmcVk=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-680-G1-5D7kFMY2LIxYCryzkJQ-1; Tue,
 25 Feb 2025 07:23:28 -0500
X-MC-Unique: G1-5D7kFMY2LIxYCryzkJQ-1
X-Mimecast-MFC-AGG-ID: G1-5D7kFMY2LIxYCryzkJQ_1740486207
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 03E2018EAB38; Tue, 25 Feb 2025 12:23:26 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.45.224.219])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 88AC71800357; Tue, 25 Feb 2025 12:23:24 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 109891800091; Tue, 25 Feb 2025 13:23:22 +0100 (CET)
Date: Tue, 25 Feb 2025 13:23:22 +0100
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, ross.philipson@oracle.com, 
 christopher.obbard@linaro.org, daniel.kiper@oracle.com,
 jan.setjeeilers@oracle.com, 
 mate.kukri@canonical.com, pjones@redhat.com, 93sam@debian.org,
 phcoder@gmail.com
Subject: Re: [PATCH 3/3] blsuki: Add uki command to load Unified Kernel Image
 entries
Message-ID: <kmvkjqgawmd33hsrjyw76h7d3grxx66qyhrgewxth3i4jvhaz4@y332eewfglpl>
References: <20250214164045.1238572-1-alec.r.brown@oracle.com>
 <20250214164045.1238572-4-alec.r.brown@oracle.com>
 <ee3274c6-fbd4-4a4f-a750-7c0fd74a614b@oracle.com>
MIME-Version: 1.0
In-Reply-To: <ee3274c6-fbd4-4a4f-a750-7c0fd74a614b@oracle.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: D3hoAqBVVUzec9IQ8smbtUjHEFk-GLsO-Kx7A7j__bY_1740486207
X-Mimecast-Originator: redhat.com
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.443,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiA+ICsgIGNvZmZfaGVhZGVyID0gJihwZS0+Y29mZl9oZWFkZXIpOwo+ID4gKyAgc2VjdGlvbl9v
ZmZzZXQgPSBkb3MtPnBlX2ltYWdlX2hlYWRlcl9vZmZzZXQgKyBzaXplb2YgKCpwZSk7Cj4gPiAr
Cj4gPiArICBmb3IgKGludCBpID0gMDsgaSA8IGNvZmZfaGVhZGVyLT5udW1fc2VjdGlvbnM7IGkr
KykKPiA+ICsgICAgewo+ID4gKyAgICAgIGNoYXIgKnZhbDsKPiA+ICsgICAgICBjaGFyICprZXk7
Cj4gCj4gSSBkb24ndCBxdWl0ZSB1bmRlcnN0YW5kIHRoaXMuIFNvIGV2ZXJ5IHNlY3Rpb24gZm91
bmQgaW4gdGhlIFBFIGJlY29tZXMgYQo+IGtleS92YWwgcGFpciBmb3IgdGhpcyBHUlVCIG1lbnUg
b3B0aW9uPyBJdCBzZWVtcyBsaWtlIHlvdSB3b3VsZCBub3Qgd2FudCB0bwo+IGRvIHRoYXQgZm9y
IG5vbi1VS0kgcmVsYXRlZCBzZWN0aW9ucyAobGlrZSBkYXRhLCByZWxvYyBzZWN0aW9ucywgZXRj
KS4KClRoZXJlIGlzIGEgJy5vc3JlbCcgd2hpY2ggaXMgZm9ybWF0ZWQgbGlrZSAvZXRjL29zLXJl
bGVhc2UgYW5kIGNhbiBiZQp1c2VkIHRvIGNyZWF0ZSBwcmV0dHkgYW5kIGRlc2NyaXB0aXZlIG1l
bnUgdGl0bGVzLgoKU28sIHllcywgdGhpcyBzaG91bGQgb25seSB0cnkgdG8gcGFyc2Ugc2VjdGlv
bnMgd2hpY2ggYXJlIGV4cGVjdGVkIHRvIGJlCmluIHRoaXMgZm9ybWF0LgoKdGFrZSBjYXJlLAog
IEdlcmQKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
