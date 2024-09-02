Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1672ACA0ED3
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 07:22:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sl1Nt-0002lP-CJ; Mon, 02 Sep 2024 03:21:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sl1Np-0002l8-UR
 for grub-devel@gnu.org; Mon, 02 Sep 2024 03:21:54 -0400
Received: from mail-ej1-x643.google.com ([2a00:1450:4864:20::643])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sl1No-0004OI-30
 for grub-devel@gnu.org; Mon, 02 Sep 2024 03:21:53 -0400
Received: by mail-ej1-x643.google.com with SMTP id
 a640c23a62f3a-a89c8db505bso172251866b.0
 for <grub-devel@gnu.org>; Mon, 02 Sep 2024 00:21:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725261709; x=1725866509; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=0DOeVY41Kh8ZfVekl4GqTwha/zscmqABkt9dUgQGW8c=;
 b=ARpozbZ99cwvTUueOxftQdk84htkb3PZSDfq4jE1ynqNsQg1BCY3lgvnhmbkU2s2gn
 37+bd5H2DRUFC3ZLZbCI4OVJEcb9zjVJu4sHaYkkXSlgqkUa171hyBU9xQv+sKXgfGKK
 HFXyFz4yYuwPRFja55vbeZT4SoEPUTj0w8AfJxoEcg/sM1oXh8FGf5QSOhIHfS1XiuPd
 /1ILZeFWYTZgP3kGQKzZoZyw7PLpEUl2S7O1BL9aF8+uHQZPQbKzzQirDDUlo+Ei4fVN
 BLOtS3plK4cVPCrZVqE3O+Rz4sbRbiocJCM0NallLdaAv6/4Ew9uXIkVbEjRhcObYYy2
 DsUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725261709; x=1725866509;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0DOeVY41Kh8ZfVekl4GqTwha/zscmqABkt9dUgQGW8c=;
 b=rHrbjBx2KLlJIAeVXp7jXSzz89a4GWGhN5ObzCRBCacHKpwYetkHwQrNfwusZjb8Np
 Khzd5phKiCPqyGPnoerNbhpaE2QitX6KN2iuv0j2XmY+uMDh4WITEFoLColt+zz+8FO7
 A+Wxjbbl+bc0yr+LssD+OOg4QAGZseQ3mRAJy9LhR0eWlheAN1n2pkacE8cBec4h0Qd3
 ZO4EPc73W7+E8NDVBfjQkCoZLmmyyoOXQmaGHwB4FQS5rXpppj51D1dTvQjJbQgYyknm
 zVnj2Tb7lZvrxikLsy/ZRlNYhaF2qIINAU2CmsOqUsVaWdNMIC9dUFA9F8IHgLHG9NYs
 king==
X-Gm-Message-State: AOJu0YzKb1wXj90wkiW2IsdzQ3/Y/V5wp10uMorjWpM/Wu2r0+Y6N0oX
 +YXRr7iyuOsC+nQwC1HTOw+laJL2lMu/0EIw64I50RkMsJU0Sf8gPahYwLlW6WU=
X-Google-Smtp-Source: AGHT+IE4pa3H5PjXE5V2sR/URoXGNa/YlHLbuN5KfTcD8MPARQxaIr+I5tjND2nHHcNgDHnUe4vbIA==
X-Received: by 2002:a17:907:7421:b0:a89:9bb9:a0f5 with SMTP id
 a640c23a62f3a-a899bb9a137mr418168866b.36.1725261708671; 
 Mon, 02 Sep 2024 00:21:48 -0700 (PDT)
Received: from GaryLaptop (111-240-137-250.dynamic-ip.hinet.net.
 [111.240.137.250]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a8989009096sm516726966b.48.2024.09.02.00.21.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 02 Sep 2024 00:21:48 -0700 (PDT)
Date: Mon, 2 Sep 2024 15:21:40 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 20/25] tpm2_key_protector: Implement NV index
Message-ID: <20240902072140.gioidppc4ewndy5o@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-21-glin@suse.com>
 <20240830160316.eamn2yyjbs6326jf@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240830160316.eamn2yyjbs6326jf@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::643;
 envelope-from=glin@suse.com; helo=mail-ej1-x643.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMzAsIDIwMjQgYXQgMDY6MDM6MTZQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE5OjAzUE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gRnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNv
bHBAb3JhY2xlLmNvbT4KPiA+Cj4gPiBDdXJyZW50bHkgd2l0aCB0aGUgVFBNMiBwcm90ZWN0b3Is
IG9ubHkgU1JLIG1vZGUgaXMgc3VwcG9ydGVkIGFuZAo+ID4gTlYgaW5kZXggc3VwcG9ydCBpcyBq
dXN0IGEgc3R1Yi4gSW1wbGVtZW50IHRoZSBOViBpbmRleCBvcHRpb24uCj4gPgo+ID4gTm90ZTog
VGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGguIGdydWIyX3Byb3Rl
Y3QKPiA+IGhhcyBub3QgYmVlbiB1cGRhdGVkLiB0cG0yLXRvb2xzIGNhbiBiZSB1c2VkIHRvIGlu
c2VydCBhIGtleSBpbnRvCj4gPiB0aGUgTlYgaW5kZXguCj4gPgo+ID4gQW4gZXhhbXBsZSBvZiBp
bnNlcnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKPiA+Cj4gPiAgICMgR2V0IHJhbmRvbSBr
ZXkuCj4gPiAgIHRwbTJfZ2V0cmFuZG9tIDMyID4ga2V5LmRhdAo+ID4KPiA+ICAgIyBDcmVhdGUg
cHJpbWFyeSBvYmplY3QuCj4gPiAgIHRwbTJfY3JlYXRlcHJpbWFyeSAtQyBvIC1nIHNoYTI1NiAt
RyBlY2MgLWMgcHJpbWFyeS5jdHgKPiA+Cj4gPiAgICMgQ3JlYXRlIHBvbGljeSBvYmplY3QuIGBw
Y3JzLmRhdGAgY29udGFpbnMgdGhlIFBDUiB2YWx1ZXMgdG8gc2VhbCBhZ2FpbnN0Lgo+ID4gICB0
cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQKPiA+ICAgdHBtMl9wb2xpY3lwY3Ig
LVMgc2Vzc2lvbi5kYXQgLWwgc2hhMjU2OjcsMTEgLWYgcGNycy5kYXQgLUwgcG9saWN5LmRhdAo+
ID4gICB0cG0yX2ZsdXNoY29udGV4dCBzZXNzaW9uLmRhdAo+ID4KPiA+ICAgIyBTZWFsIGtleSBp
bnRvIFRQTS4KPiA+ICAgY2F0IGtleS5kYXQgfCB0cG0yX2NyZWF0ZSAtQyBwcmltYXJ5LmN0eCAt
dSBrZXkucHViIC1yIGtleS5wcml2IC1MIHBvbGljeS5kYXQgLWktCj4gPiAgIHRwbTJfbG9hZCAt
QyBwcmltYXJ5LmN0eCAtdSBrZXkucHViIC1yIGtleS5wcml2IC1uIHNlYWxpbmcubmFtZSAtYyBz
ZWFsaW5nLmN0eAo+ID4gICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4
ODEwMDAwMDAKPiA+Cj4gPiBUaGVuIHRvIHVuc2VhbCB0aGUga2V5IGluIGdydWIsIGFkZCB0aGlz
IHRvIGdydWIuY2ZnOgo+ID4KPiA+ICAgdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLS1tb2RlPW52
IC0tbnZpbmRleD0weDgxMDAwMDAwIC0tcGNycz03LDExCj4gPiAgIGNyeXB0b21vdW50IC11IDxV
VUlEPiAtLXByb3RlY3RvciB0cG0yCj4gCj4gUGxlYXNlIGFkZCB0aGlzIHRvIHRoZSBHUlVCIGRv
Y3VtZW50YXRpb24uCj4gClN1cmUuCgo+ID4gU2lnbmVkLW9mZi1ieTogUGF0cmljayBDb2xwIDxw
YXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgo+ID4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXgu
aWJtLmNvbT4KPiA+IC0tLQo+ID4gIC4uLi9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9k
dWxlLmMgICAgICB8IDI3ICsrKysrKysrKysrKysrKystLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwg
MjMgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYyBiL2dydWItY29yZS9j
b21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKPiA+IGluZGV4IGE5ODEwOWM0My4u
YWU0MTJlNmY0IDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3By
b3RlY3Rvci9tb2R1bGUuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3By
b3RlY3Rvci9tb2R1bGUuYwo+ID4gQEAgLTk4MSwxMSArOTgxLDMwIEBAIGdydWJfdHBtMl9wcm90
ZWN0b3Jfc3JrX3JlY292ZXIgKGNvbnN0IHN0cnVjdCBncnViX3RwbTJfcHJvdGVjdG9yX2NvbnRl
eHQgKmN0eCwKPiA+ICB9Cj4gPgo+ID4gIHN0YXRpYyBncnViX2Vycl90Cj4gPiAtZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0yX3Byb3RlY3Rvcl9j
b250ZXh0ICpjdHggX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ID4gLQkJCQlncnViX3VpbnQ4
X3QgKiprZXkgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ID4gLQkJCQlncnViX3NpemVfdCAq
a2V5X3NpemUgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQo+ID4gK2dydWJfdHBtMl9wcm90ZWN0
b3JfbnZfcmVjb3ZlciAoY29uc3Qgc3RydWN0IGdydWJfdHBtMl9wcm90ZWN0b3JfY29udGV4dCAq
Y3R4LAo+ID4gKwkJCQlncnViX3VpbnQ4X3QgKiprZXksIGdydWJfc2l6ZV90ICprZXlfc2l6ZSkK
PiA+ICB7Cj4gPiAtICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfTk9UX0lNUExFTUVOVEVE
X1lFVCwgTl8oIk5WIEluZGV4IG1vZGUgaXMgbm90IGltcGxlbWVudGVkIHlldCIpKTsKPiA+ICsg
IFRQTV9IQU5ETEUgc2VhbGVkX2hhbmRsZSA9IGN0eC0+bnY7Cj4gPiArICB0cG0ya2V5X3BvbGlj
eV90IHBvbGljeV9zZXEgPSBOVUxMOwo+ID4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gPiArCj4gPiAr
ICAvKiBDcmVhdGUgYSBiYXNpYyBwb2xpY3kgc2VxdWVuY2UgYmFzZWQgb24gdGhlIGdpdmVuIFBD
UiBzZWxlY3Rpb24gKi8KPiA+ICsgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3Jfc2ltcGxlX3Bv
bGljeV9zZXEgKGN0eCwgJnBvbGljeV9zZXEpOwo+ID4gKyAgaWYgKGVyciAhPSBHUlVCX0VSUl9O
T05FKQo+ID4gKyAgICBnb3RvIGV4aXQ7Cj4gPiArCj4gPiArICBlcnIgPSBncnViX3RwbTJfcHJv
dGVjdG9yX3Vuc2VhbCAocG9saWN5X3NlcSwgc2VhbGVkX2hhbmRsZSwga2V5LCBrZXlfc2l6ZSk7
Cj4gPiArCj4gPiArICAvKiBQb3AgZXJyb3IgbWVzc2FnZXMgb24gc3VjY2VzcyAqLwo+ID4gKyAg
aWYgKGVyciA9PSBHUlVCX0VSUl9OT05FKQo+ID4gKyAgICB3aGlsZSAoZ3J1Yl9lcnJvcl9wb3Ag
KCkpOwo+IAo+IEhtbW0uLi4gV2h5IGRvZXMgdW5zZWFsIHN1Y2Nlc3MgY2xlYXIgd2hvbGUgZXJy
b3Igc3RhY2s/Cj4gSWYgaXQgaXMgY29ycmVjdCBpdCBiZWdzIGZvciBjb21tZW50IGhlcmUuCj4g
Ckl0J3MgbWlycm9yZWQgZnJvbSBzcmsgbW9kZSB3aGljaCBtYXkgZ29lcyB0aHJvdWdoIHNldmVy
YWwgcG9saWN5CnNlcXVlbmNlcy4gRm9yIG52aW5kZXgsIGl0IG9ubHkgdHJpZXMgb25lIHBvbGlj
eSBzZXF1ZW5jZSwgc28sIHllcywgaXQncwpyZWR1bmRhbnQgdG8gcG9wIGdydWIgZXJyb3JzLgoK
R2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
