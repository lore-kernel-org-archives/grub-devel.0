Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E403BD2D8F9
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 11:13:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkh0s-0005ZA-QW; Tue, 27 Jan 2026 06:13:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1vkh0p-0005Y9-T3
 for grub-devel@gnu.org; Tue, 27 Jan 2026 06:13:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1vkh0n-0007Sa-Sa
 for grub-devel@gnu.org; Tue, 27 Jan 2026 06:13:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1769512410;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=qBB0493pQCW54CBNPrJv12ZGxheOyRbM6lF32hkrAp4=;
 b=PHiaZJz+GcHRYS4asHK1bqidxUh1dOuFKhreHgH3Q9IL3nUpHvHk778ZLWBiX09dj7GEA8
 DVCjIJJ+rGY3f653t5RodGihWZ1auhaueJkuOil70xei7miPYGDCH6q4xvfRrIUt1fnvz3
 exkmB4BeWEHPC7m6/EnAd3BvKnzA7gc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-644-GZG6BadTNMu8cTvHrFOstg-1; Tue,
 27 Jan 2026 06:13:29 -0500
X-MC-Unique: GZG6BadTNMu8cTvHrFOstg-1
X-Mimecast-MFC-AGG-ID: GZG6BadTNMu8cTvHrFOstg_1769512408
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5157519775D6
 for <grub-devel@gnu.org>; Tue, 27 Jan 2026 11:13:28 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.34.28])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 10FB01956095
 for <grub-devel@gnu.org>; Tue, 27 Jan 2026 11:13:27 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 6EBE0180009C; Tue, 27 Jan 2026 12:13:25 +0100 (CET)
Date: Tue, 27 Jan 2026 12:13:25 +0100
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] 00_header: Omit loading efi_uga on non-x86 EFI platforms
Message-ID: <aXibgdk64My2zcH8@sirius.home.kraxel.org>
References: <20260126081924.271609-1-mchang@suse.com>
 <aXc8h9HUaxSRsq1i@sirius.home.kraxel.org>
 <6j3deqqbfcfzuzcuswydpkshu4vhdd3jlkvf4en3xicgsnfurm@egyxfemxmomt>
MIME-Version: 1.0
In-Reply-To: <6j3deqqbfcfzuzcuswydpkshu4vhdd3jlkvf4en3xicgsnfurm@egyxfemxmomt>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gJwkU6QzfbhXedAAsbJPLnzukDRGc0SAqi64VaD8X2I_1769512408
X-Mimecast-Originator: redhat.com
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKYW4gMjcsIDIwMjYgYXQgMTA6MDU6MjdBTSArMDgwMCwgTWljaGFlbCBDaGFuZyB3
cm90ZToKPiBPbiBNb24sIEphbiAyNiwgMjAyNiBhdCAxMToxMzoxNkFNICswMTAwLCBHZXJkIEhv
ZmZtYW5uIHdyb3RlOgo+ID4gICBIaSwKPiA+IAo+ID4gPiBIb3dldmVyIHRoZSBlZmlfdWdhIG1v
ZHVsZSBpcyBvbmx5IGVuYWJsZWQgZm9yIHg4Nl82NC1lZmkgYW5kIGkzODYtZWZpLgo+ID4gPiBU
aGUgc2NyaXB0IHNob3VsZCB0aGVyZWZvcmUgY2hlY2sgdGhlIENQVSB0YXJnZXQgYmVmb3JlIGF0
dGVtcHRpbmcgdG8KPiA+ID4gbG9hZCBpdC4KPiA+IAo+ID4gT3IganVzdCByZW1vdmUgZWZpX3Vn
YT8KPiA+IAo+ID4gdGlhbm9jb3JlIGhhcyByZW1vdmVkIHVnYSBzdXBwb3J0IGZyb20gdGhlIHNv
dXJjZSB0cmVlIGxhc3QgeWVhciwgbm90aW5nCj4gPiB0aGF0ICJUaGUgVUdBIEkvTyBhbmQgRHJh
dyBwcm90b2NvbHMgYXJlIGRlcHJlY2F0ZWQgc2luY2UgVUVGSSAyLjAgd2FzCj4gPiBpbnRyb2R1
Y2VkIi4gIFVFRkkgMi4wIHNwZWMgd2FzIHJlbGVhc2VkIGluIEphbnVhcnkgMjAwNi4KPiA+IAo+
ID4gaHR0cHM6Ly9naXRodWIuY29tL3RpYW5vY29yZS9lZGsyL3B1bGwvMTEyMDAKPiAKPiBUaGFu
a3MgZm9yIHRoZSBpbmZvLiBZZXMsIGl0IGxvb2tzIGxpa2UgYSB2aWFibGUgZGVjaXNpb24gdG8g
cmVtb3ZlIGl0Cj4gYXMgd2VsbC4gSG93ZXZlciB0aGUgcGF0Y2ggaXMgaW50ZW5kZWQgYXMgYSBx
dWljayBmaXggZm9yIHRoZSByZWxlYXNlZAo+IDIuMTQgYnJhbmNoLCB3aGVyZSBlZmlfdWdhIGlz
IHN0aWxsIGEgc3VwcG9ydGVkIG1vZHVsZS4KPiAKPiBQZXJoYXBzIGEgc2VwYXJhdGUgZHJvcCBy
ZXF1ZXN0IHRvIGRyb3AgaXQgaW4gdGhlIG5leHQgR1JVQiByZWxlYXNlCj4gd291bGQgYmUgYmV0
dGVyLCBhbmQgd291bGQgYWxzbyBhbGxvdyBtb3JlIHRpbWUgdG8gY29sbGVjdCBmZWVkYmFjay4K
CldlbGwsIHRoZSByZW1vdmFsIGNhbiBiZSBzdGFnZWQgaW4gdHdvIHN0ZXBzLCBmaXJzdCByZW1v
dmUgZnJvbSB0aGUKY29uZmlnLCBhbmQgaW4gY2FzZSBub2JvZHkgbWlzc2VzIGl0IGZvciBvbmUg
cmVsZWFzZSBjeWNsZSBwdXJnZSBpdApjb21wbGV0ZWx5IGZyb20gdGhlIGNvZGUgYmFzZS4KCklN
SE8gcmVtb3ZhbCBmcm9tIHRoZSBjb25maWcgaXMgZmluZSBldmVuIGZvciB0aGUgMi4xNCBicmFu
Y2guCgp0YWtlIGNhcmUsCiAgR2VyZAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
