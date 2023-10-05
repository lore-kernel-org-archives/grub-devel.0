Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C30CE92705
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 14:29:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoPLs-0002VZ-Bv; Thu, 05 Oct 2023 10:29:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lersek@redhat.com>) id 1qoPLq-0002VB-QB
 for grub-devel@gnu.org; Thu, 05 Oct 2023 10:29:18 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lersek@redhat.com>) id 1qoPLp-0004uJ-2Y
 for grub-devel@gnu.org; Thu, 05 Oct 2023 10:29:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696516156;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vqk69za/BFNrREYOLPiTTJK9IYaytmbmeSoXieGpa2o=;
 b=jDIPLFMR1A7fTTRy/pRlLp3Nzho/yYjdzO0NULHsv6Ob1Ca/7VypxsraV/hkO/D084ujvK
 bxfZptHs+UOZQpmPwgRpC8436volyEdREow+7XGeC8JZccbveCII4hf/DUzrSlSbpiCCsL
 cfeORY540UosEht0nPpOc5Gh86c8obY=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-635-XHL1Nw-YP8yaaxxcHxo4dw-1; Thu, 05 Oct 2023 10:29:12 -0400
X-MC-Unique: XHL1Nw-YP8yaaxxcHxo4dw-1
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.rdu2.redhat.com
 [10.11.54.2])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 5C285101B041;
 Thu,  5 Oct 2023 14:29:12 +0000 (UTC)
Received: from [10.39.194.153] (unknown [10.39.194.153])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 9365840C6EA8;
 Thu,  5 Oct 2023 14:29:10 +0000 (UTC)
Message-ID: <94a7d6a2-d148-8bd2-6b9a-85e78380faf1@redhat.com>
Date: Thu, 5 Oct 2023 16:29:09 +0200
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] Revert "kern/misc: Add a format specifier GUIDs"
To: Oliver Steffen <osteffen@redhat.com>, grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Pedro Miguel Justo <pmsjt@texair.net>, Frank Scheiner
 <frank.scheiner@web.de>, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Ard Biesheuvel <ardb@kernel.org>
References: <20231005104757.190226-1-osteffen@redhat.com>
 <20231005104757.190226-4-osteffen@redhat.com>
From: Laszlo Ersek <lersek@redhat.com>
In-Reply-To: <20231005104757.190226-4-osteffen@redhat.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.2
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

T24gMTAvNS8yMyAxMjo0NywgT2xpdmVyIFN0ZWZmZW4gd3JvdGU6Cj4gVGhpcyByZXZlcnRzIGNv
bW1pdCBmODJkYmYyYmQ4NzFlOWNjZTMyN2I1MTFhMzkzZmZhNTQzZDdmNjllLgo+IAo+IFNpZ25l
ZC1vZmYtYnk6IE9saXZlciBTdGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPgo+IC0tLQo+ICBn
cnViLWNvcmUva2Vybi9taXNjLmMgfCA4MSArKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAyMSBpbnNlcnRpb25zKCspLCA2MCBkZWxl
dGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIvZ3J1Yi1j
b3JlL2tlcm4vbWlzYy5jCj4gaW5kZXggYjU3MjQ5YWNiLi4wODU0ZmVmYzAgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4g
QEAgLTI0LDcgKzI0LDYgQEAKPiAgI2luY2x1ZGUgPGdydWIvdGVybS5oPgo+ICAjaW5jbHVkZSA8
Z3J1Yi9lbnYuaD4KPiAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+IC0jaW5jbHVkZSA8Z3J1Yi90
eXBlcy5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9jaGFyc2V0Lmg+Cj4gIAo+ICB1bmlvbiBwcmludGZf
YXJnCj4gQEAgLTM2LDggKzM1LDcgQEAgdW5pb24gcHJpbnRmX2FyZwo+ICAgICAgewo+ICAgICAg
ICBJTlQsIExPTkcsIExPTkdMT05HLAo+ICAgICAgICBVTlNJR05FRF9JTlQgPSAzLCBVTlNJR05F
RF9MT05HLCBVTlNJR05FRF9MT05HTE9ORywKPiAtICAgICAgU1RSSU5HLAo+IC0gICAgICBHVUlE
Cj4gKyAgICAgIFNUUklORwo+ICAgICAgfSB0eXBlOwo+ICAgIGxvbmcgbG9uZyBsbDsKPiAgfTsK
PiBAQCAtNzgxLDkgKzc3OSw2IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpm
bXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gICAgICAgIHN3aXRjaCAoYykKPiAgCXsK
PiAgCWNhc2UgJ3AnOgo+IC0JICBpZiAoKihmbXQpID09ICdHJykKPiAtCSAgICArK2ZtdDsKPiAt
CSAgLyogRmFsbCB0aHJvdWdoLiAqLwo+ICAJY2FzZSAneCc6Cj4gIAljYXNlICdYJzoKPiAgCWNh
c2UgJ3UnOgo+IEBAIC04OTksMTAgKzg5NCw2IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25z
dCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gIAkgICAgYXJncy0+cHRy
W2N1cm5dLnR5cGUgPSBVTlNJR05FRF9MT05HTE9ORzsKPiAgCSAgZWxzZQo+ICAJICAgIGFyZ3Mt
PnB0cltjdXJuXS50eXBlID0gVU5TSUdORURfSU5UOwo+IC0JICBpZiAoKihmbXQpID09ICdHJykg
ewo+IC0JICAgIGFyZ3MtPnB0cltjdXJuXS50eXBlID0gR1VJRDsKPiAtCSAgICArK2ZtdDsKPiAt
CSAgfQo+ICAJICBicmVhazsKPiAgCWNhc2UgJ3MnOgo+ICAJICBhcmdzLT5wdHJbY3Vybl0udHlw
ZSA9IFNUUklORzsKPiBAQCAtOTQ0LDcgKzkzNSw2IEBAIHBhcnNlX3ByaW50Zl9hcmdzIChjb25z
dCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsIHZhX2xpc3QgYXJnc19pbikK
PiAgCWFyZ3MtPnB0cltuXS5sbCA9IHZhX2FyZyAoYXJnc19pbiwgbG9uZyBsb25nKTsKPiAgCWJy
ZWFrOwo+ICAgICAgICBjYXNlIFNUUklORzoKPiAtICAgICAgY2FzZSBHVUlEOgo+ICAJaWYgKHNp
emVvZiAodm9pZCAqKSA9PSBzaXplb2YgKGxvbmcgbG9uZykpCj4gIAkgIGFyZ3MtPnB0cltuXS5s
bCA9IHZhX2FyZyAoYXJnc19pbiwgbG9uZyBsb25nKTsKPiAgCWVsc2UKPiBAQCAtOTYyLDI3ICs5
NTIsNiBAQCB3cml0ZV9jaGFyIChjaGFyICpzdHIsIGdydWJfc2l6ZV90ICpjb3VudCwgZ3J1Yl9z
aXplX3QgbWF4X2xlbiwgdW5zaWduZWQgY2hhciBjaAo+ICAgICgqY291bnQpKys7Cj4gIH0KPiAg
Cj4gLXN0YXRpYyB2b2lkCj4gLXdyaXRlX251bWJlciAoY2hhciAqc3RyLCBncnViX3NpemVfdCAq
Y291bnQsIGdydWJfc2l6ZV90IG1heF9sZW4sIGdydWJfc2l6ZV90IGZvcm1hdDEsCj4gLQkgICAg
IGNoYXIgcmlnaHRmaWxsLCBjaGFyIHplcm9maWxsLCBjaGFyIGMsIGxvbmcgbG9uZyB2YWx1ZSkK
PiAtewo+IC0gIGNoYXIgdG1wWzMyXTsKPiAtICBjb25zdCBjaGFyICpwID0gdG1wOwo+IC0gIGdy
dWJfc2l6ZV90IGxlbjsKPiAtICBncnViX3NpemVfdCBmaWxsOwo+IC0KPiAtICBsZW4gPSBncnVi
X2xsdG9hICh0bXAsIGMsIHZhbHVlKSAtIHRtcDsKPiAtICBmaWxsID0gbGVuIDwgZm9ybWF0MSA/
IGZvcm1hdDEgLSBsZW4gOiAwOwo+IC0gIGlmICghIHJpZ2h0ZmlsbCkKPiAtICAgIHdoaWxlIChm
aWxsLS0pCj4gLSAgICAgIHdyaXRlX2NoYXIgKHN0ciwgY291bnQsIG1heF9sZW4sIHplcm9maWxs
KTsKPiAtICB3aGlsZSAoKnApCj4gLSAgICB3cml0ZV9jaGFyIChzdHIsIGNvdW50LCBtYXhfbGVu
LCAqcCsrKTsKPiAtICBpZiAocmlnaHRmaWxsKQo+IC0gICAgd2hpbGUgKGZpbGwtLSkKPiAtICAg
ICAgd3JpdGVfY2hhciAoc3RyLCBjb3VudCwgbWF4X2xlbiwgemVyb2ZpbGwpOwo+IC19Cj4gLQo+
ICBzdGF0aWMgaW50Cj4gIGdydWJfdnNucHJpbnRmX3JlYWwgKGNoYXIgKnN0ciwgZ3J1Yl9zaXpl
X3QgbWF4X2xlbiwgY29uc3QgY2hhciAqZm10MCwKPiAgCQkgICAgIHN0cnVjdCBwcmludGZfYXJn
cyAqYXJncykKPiBAQCAtMTA2NSw0MCArMTAzNCwzMiBAQCBncnViX3ZzbnByaW50Zl9yZWFsIChj
aGFyICpzdHIsIGdydWJfc2l6ZV90IG1heF9sZW4sIGNvbnN0IGNoYXIgKmZtdDAsCj4gICAgICAg
IHN3aXRjaCAoYykKPiAgCXsKPiAgCWNhc2UgJ3AnOgo+IC0JICBpZiAoKihmbXQpID09ICdHJykK
PiAtCSAgICB7Cj4gLQkgICAgICArK2ZtdDsKPiAtCSAgICAgIGdydWJfZ3VpZF90ICpndWlkID0g
KGdydWJfZ3VpZF90ICopKGdydWJfYWRkcl90KSBjdXJhcmc7Cj4gLQkgICAgICB3cml0ZV9udW1i
ZXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCA4LCAwLCAnMCcsICd4JywgZ3VpZC0+ZGF0YTEpOwo+
IC0JICAgICAgd3JpdGVfY2hhciAoc3RyLCAmY291bnQsIG1heF9sZW4sICctJyk7Cj4gLQkgICAg
ICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCA0LCAwLCAnMCcsICd4JywgZ3Vp
ZC0+ZGF0YTIpOwo+IC0JICAgICAgd3JpdGVfY2hhciAoc3RyLCAmY291bnQsIG1heF9sZW4sICct
Jyk7Cj4gLQkgICAgICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCA0LCAwLCAn
MCcsICd4JywgZ3VpZC0+ZGF0YTMpOwo+IC0JICAgICAgd3JpdGVfY2hhciAoc3RyLCAmY291bnQs
IG1heF9sZW4sICctJyk7Cj4gLQkgICAgICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBtYXhf
bGVuLCAyLCAwLCAnMCcsICd4JywgZ3VpZC0+ZGF0YTRbMF0pOwo+IC0JICAgICAgd3JpdGVfbnVt
YmVyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgMiwgMCwgJzAnLCAneCcsIGd1aWQtPmRhdGE0WzFd
KTsKPiAtCSAgICAgIHdyaXRlX2NoYXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCAnLScpOwo+IC0J
ICAgICAgd3JpdGVfbnVtYmVyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgMiwgMCwgJzAnLCAneCcs
IGd1aWQtPmRhdGE0WzJdKTsKPiAtCSAgICAgIHdyaXRlX251bWJlciAoc3RyLCAmY291bnQsIG1h
eF9sZW4sIDIsIDAsICcwJywgJ3gnLCBndWlkLT5kYXRhNFszXSk7Cj4gLQkgICAgICB3cml0ZV9u
dW1iZXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCAyLCAwLCAnMCcsICd4JywgZ3VpZC0+ZGF0YTRb
NF0pOwo+IC0JICAgICAgd3JpdGVfbnVtYmVyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgMiwgMCwg
JzAnLCAneCcsIGd1aWQtPmRhdGE0WzVdKTsKPiAtCSAgICAgIHdyaXRlX251bWJlciAoc3RyLCAm
Y291bnQsIG1heF9sZW4sIDIsIDAsICcwJywgJ3gnLCBndWlkLT5kYXRhNFs2XSk7Cj4gLQkgICAg
ICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCAyLCAwLCAnMCcsICd4JywgZ3Vp
ZC0+ZGF0YTRbN10pOwo+IC0JICAgICAgYnJlYWs7Cj4gLQkgICAgfQo+IC0JICBlbHNlCj4gLQkg
ICAgewo+IC0JICAgICAgd3JpdGVfY2hhciAoc3RyLCAmY291bnQsIG1heF9sZW4sICcwJyk7Cj4g
LQkgICAgICB3cml0ZV9jaGFyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgJ3gnKTsKPiAtCSAgICAg
IGMgPSAneCc7Cj4gLQkgICAgfQo+ICsJICB3cml0ZV9jaGFyIChzdHIsICZjb3VudCwgbWF4X2xl
biwgJzAnKTsKPiArCSAgd3JpdGVfY2hhciAoc3RyLCAmY291bnQsIG1heF9sZW4sICd4Jyk7Cj4g
KwkgIGMgPSAneCc7Cj4gIAkgIC8qIEZhbGwgdGhyb3VnaC4gKi8KPiAgCWNhc2UgJ3gnOgo+ICAJ
Y2FzZSAnWCc6Cj4gIAljYXNlICd1JzoKPiAgCWNhc2UgJ2QnOgo+ICAJY2FzZSAnbyc6Cj4gLQkg
IHdyaXRlX251bWJlciAoc3RyLCAmY291bnQsIG1heF9sZW4sIGZvcm1hdDEsIHJpZ2h0ZmlsbCwg
emVyb2ZpbGwsIGMsIGN1cmFyZyk7Cj4gKwkgIHsKPiArCSAgICBjaGFyIHRtcFszMl07Cj4gKwkg
ICAgY29uc3QgY2hhciAqcCA9IHRtcDsKPiArCSAgICBncnViX3NpemVfdCBsZW47Cj4gKwkgICAg
Z3J1Yl9zaXplX3QgZmlsbDsKPiArCj4gKwkgICAgbGVuID0gZ3J1Yl9sbHRvYSAodG1wLCBjLCBj
dXJhcmcpIC0gdG1wOwo+ICsJICAgIGZpbGwgPSBsZW4gPCBmb3JtYXQxID8gZm9ybWF0MSAtIGxl
biA6IDA7Cj4gKwkgICAgaWYgKCEgcmlnaHRmaWxsKQo+ICsJICAgICAgd2hpbGUgKGZpbGwtLSkK
PiArCQl3cml0ZV9jaGFyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgemVyb2ZpbGwpOwo+ICsJICAg
IHdoaWxlICgqcCkKPiArCSAgICAgIHdyaXRlX2NoYXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCAq
cCsrKTsKPiArCSAgICBpZiAocmlnaHRmaWxsKQo+ICsJICAgICAgd2hpbGUgKGZpbGwtLSkKPiAr
CQl3cml0ZV9jaGFyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgemVyb2ZpbGwpOwo+ICsJICB9Cj4g
IAkgIGJyZWFrOwo+ICAKPiAgCWNhc2UgJ2MnOgoKQWNrZWQtYnk6IExhc3psbyBFcnNlayA8bGVy
c2VrQHJlZGhhdC5jb20+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
