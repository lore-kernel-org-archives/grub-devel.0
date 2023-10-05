Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0755E92702
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 14:24:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoPHG-0005Wj-HY; Thu, 05 Oct 2023 10:24:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lersek@redhat.com>) id 1qoPHF-0005WQ-Ee
 for grub-devel@gnu.org; Thu, 05 Oct 2023 10:24:33 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lersek@redhat.com>) id 1qoPHD-0002d9-T7
 for grub-devel@gnu.org; Thu, 05 Oct 2023 10:24:33 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696515870;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=UCtfE5hJam+DKaieQT3YagswjmBjbLOHHvbSmMd5ir8=;
 b=EarTp68xymCe2EeV0erUE8SeFi6+BYmODZeDhrppcLOc/hnZTHMd48yepTS6vezESiAdXO
 u5DuOTwo9eJHHyJFQd96TKnFX9XLoW6wdfU0E/Yf/MmU/CxNMliAula5eMGrInKRsYMeZG
 nwzdOV8WCkHQlJQdPPmBls8qeB8A27g=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-509-o0Yg5bS7NJS8rGdSdZHcow-1; Thu, 05 Oct 2023 10:24:20 -0400
X-MC-Unique: o0Yg5bS7NJS8rGdSdZHcow-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 66167101B04A;
 Thu,  5 Oct 2023 14:24:19 +0000 (UTC)
Received: from [10.39.194.153] (unknown [10.39.194.153])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 8F291492C37;
 Thu,  5 Oct 2023 14:24:17 +0000 (UTC)
Message-ID: <19e2b8a6-a286-6445-818a-28346e9a8597@redhat.com>
Date: Thu, 5 Oct 2023 16:24:16 +0200
MIME-Version: 1.0
Subject: Re: [PATCH 1/4] bli: don't use %pG format specifier
To: Oliver Steffen <osteffen@redhat.com>, grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Pedro Miguel Justo <pmsjt@texair.net>, Frank Scheiner
 <frank.scheiner@web.de>, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Ard Biesheuvel <ardb@kernel.org>
References: <20231005104757.190226-1-osteffen@redhat.com>
 <20231005104757.190226-2-osteffen@redhat.com>
From: Laszlo Ersek <lersek@redhat.com>
In-Reply-To: <20231005104757.190226-2-osteffen@redhat.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.10
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lersek@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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

T24gMTAvNS8yMyAxMjo0NywgT2xpdmVyIFN0ZWZmZW4gd3JvdGU6Cj4gV2UgYXJlIGFib3V0IHRv
IHJldmVydCB0aGUgdW5pZmllZCBHVUlEIHR5cGUgYW5kIGl0J3MgcHJpbnRmIGZvcm1hdAo+IHNw
ZWNpZmllciwgc28gZG8gdXNlIHRoZSBleHBsaWNpdCBwcmludGYgc3RhdGVtZW50IGZvciB0aGUg
cGFydGl0aW9uCj4gVVVJRCBoZXJlIGluc3RyZWFkLgo+IAo+IFNpZ25lZC1vZmYtYnk6IE9saXZl
ciBTdGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvY29tbWFu
ZHMvYmxpLmMgfCA5ICsrKysrKysrLQo+ICAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibGku
YyBiL2dydWItY29yZS9jb21tYW5kcy9ibGkuYwo+IGluZGV4IGUwZDhhNTRmNy4uMmEzOTMzOTI1
IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibGkuYwo+ICsrKyBiL2dydWItY29y
ZS9jb21tYW5kcy9ibGkuYwo+IEBAIC03MCw3ICs3MCwxNCBAQCBnZXRfcGFydF91dWlkIChjb25z
dCBjaGFyICpkZXZpY2VfbmFtZSwgY2hhciAqKnBhcnRfdXVpZCkKPiAgICAgICAgZ290byBmYWls
Owo+ICAgICAgfQo+ICAKPiAtICAqcGFydF91dWlkID0gZ3J1Yl94YXNwcmludGYgKCIlcEciLCAm
ZW50cnkuZ3VpZCk7Cj4gKyAgKnBhcnRfdXVpZCA9IGdydWJfeGFzcHJpbnRmICgKPiArCQkgIiUw
OHgtJTA0eC0lMDR4LSUwMnglMDJ4LSUwMnglMDJ4JTAyeCUwMnglMDJ4JTAyeCIsCj4gKwkJIGdy
dWJfbGVfdG9fY3B1MzIgKGVudHJ5Lmd1aWQuZGF0YTEpLAo+ICsJCSBncnViX2xlX3RvX2NwdTE2
IChlbnRyeS5ndWlkLmRhdGEyKSwKPiArCQkgZ3J1Yl9sZV90b19jcHUxNiAoZW50cnkuZ3VpZC5k
YXRhMyksCj4gKwkJIGVudHJ5Lmd1aWQuZGF0YTRbMF0sIGVudHJ5Lmd1aWQuZGF0YTRbMV0sIGVu
dHJ5Lmd1aWQuZGF0YTRbMl0sCj4gKwkJIGVudHJ5Lmd1aWQuZGF0YTRbM10sIGVudHJ5Lmd1aWQu
ZGF0YTRbNF0sIGVudHJ5Lmd1aWQuZGF0YTRbNV0sCj4gKwkJIGVudHJ5Lmd1aWQuZGF0YTRbNl0s
IGVudHJ5Lmd1aWQuZGF0YTRbN10pOwo+ICAgIGlmICgqcGFydF91dWlkID09IE5VTEwpCj4gICAg
ICBzdGF0dXMgPSBncnViX2Vycm5vOwo+ICAKClJldmlld2VkLWJ5OiBMYXN6bG8gRXJzZWsgPGxl
cnNla0ByZWRoYXQuY29tPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
