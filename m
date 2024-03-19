Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C315DC54E60
	for <grub-devel@archiver.kernel.org>; Tue, 19 Mar 2024 12:13:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmYKV-0006gA-7O; Tue, 19 Mar 2024 08:12:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rmYKS-0006fh-RP
 for grub-devel@gnu.org; Tue, 19 Mar 2024 08:12:28 -0400
Received: from mail-qk1-x72f.google.com ([2607:f8b0:4864:20::72f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rmYKN-0003X0-SE
 for grub-devel@gnu.org; Tue, 19 Mar 2024 08:12:28 -0400
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-78850c6609bso218123985a.0
 for <grub-devel@gnu.org>; Tue, 19 Mar 2024 05:12:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710850343; x=1711455143; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=gQt0odOmvw5H6hpmT06UGP+RKK8QTRgUqYE6UvCuvfw=;
 b=ZXXf2b9KbEK3A4aeiAeHsgqdATb++1uwpCtAq+P/rex6OilORYyNi6/5I7l+zqQcug
 AkfWEI3mwANxkzHzOwDqTw9EWDQoaa5/gru6zVcaksZNQQCRzddC99eM6hy55KwcLpB9
 cRXrleLArjU83o+Liu81Ph8F2omraFkLCW5Ho=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710850343; x=1711455143;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=gQt0odOmvw5H6hpmT06UGP+RKK8QTRgUqYE6UvCuvfw=;
 b=KUhNmHXDgUEB6lrLYwxNtrQmVQ9LQ6nt8+xTXMe76GpZAh2fV9umNiEkNeSzjr4yyb
 uiyMVZ8dDHYiUzK8hm/Es6nubDBapTKhRzbLfDNbVqjBxoLU+M4klbxs4fEA75cZmlPc
 k7NR8oIkIZ1nEaGqBWTdyMDKkfHiraCbG+KocuXSsT6FJfoPw2Igb3DHCRuEsQwjIXaB
 tkF694agLwVd6uS7NBGDfrXA0Kur+xMaOPPLmjfGuYRody0BISAfG7F8hyCtGAYGubkN
 EBOKk8MK/BzEMA//Ppq4iUH+4FcfJ79CIzgLTyC7uUZ+9BX3BZR8H06rYzJa4GVngiKn
 jf8Q==
X-Forwarded-Encrypted: i=1;
 AJvYcCXD8iu16GamYtBc86jjt4iAbhyw7y01TrhfyY77mKaHYIVsoHlzj3DKvYFM3/Vlk+wSltT5dHQlqRrYtVd7YQtPUG8=
X-Gm-Message-State: AOJu0YwM9SKGSuG7m8uFLujISBVKAtSPgWLWw3xJwqWyHKQPTOxF3Mdl
 KKv0/RvHDyx9AUsxYQWoeyBVardwTbdoXHrQZ0JmxssciEizqKccGEvWeTsTp8U=
X-Google-Smtp-Source: AGHT+IHujs1BIDKf3HnuE/+uXlGopEJkkf1KUyI/0UKnM59OyfByEdnWC59U0Xr2iWMQqy+fEMEi9Q==
X-Received: by 2002:a05:620a:2408:b0:788:2b2f:4d74 with SMTP id
 d8-20020a05620a240800b007882b2f4d74mr20664050qkn.18.1710850342651; 
 Tue, 19 Mar 2024 05:12:22 -0700 (PDT)
Received: from localhost ([85.31.135.62]) by smtp.gmail.com with ESMTPSA id
 c14-20020a37e10e000000b007883a49baeesm5393735qkm.4.2024.03.19.05.12.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Mar 2024 05:12:22 -0700 (PDT)
Date: Tue, 19 Mar 2024 13:12:20 +0100
To: Ross Lagerwall <ross.lagerwall@citrix.com>
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
Message-ID: <ZfmBJKJVXcTBzgDr@macbook>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com>
 <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
 <CAG7k0Ep6fDfjKXj-iwuGh=pF_BS-1EaT9kRm1xJTZ=bmt=3+rA@mail.gmail.com>
 <d2be3727-3a94-408f-a751-e91792c9d15c@suse.com>
 <CAG7k0EoHs7WZrgL4ixZWvfc1VUv40pQe=qt8WTLMdQhBv54ngA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAG7k0EoHs7WZrgL4ixZWvfc1VUv40pQe=qt8WTLMdQhBv54ngA@mail.gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::72f;
 envelope-from=roger.pau@cloud.com; helo=mail-qk1-x72f.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.422,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: =?utf-8?q?Roger_Pau_Monn=C3=A9_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>,
 Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTQsIDIwMjQgYXQgMDI6MjQ6MzFQTSArMDAwMCwgUm9zcyBMYWdlcndhbGwg
d3JvdGU6Cj4gT24gVGh1LCBNYXIgMTQsIDIwMjQgYXQgMTozN+KAr1BNIEphbiBCZXVsaWNoIDxq
YmV1bGljaEBzdXNlLmNvbT4gd3JvdGU6Cj4gPgo+ID4gT24gMTQuMDMuMjAyNCAxMDozMCwgUm9z
cyBMYWdlcndhbGwgd3JvdGU6Cj4gPiA+IE9uIFRodSwgTWFyIDE0LCAyMDI0IGF0IDc6MjTigK9B
TSBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+IHdyb3RlOgo+ID4gPj4KPiA+ID4+IE9u
IDEzLjAzLjIwMjQgMTY6MDcsIFJvc3MgTGFnZXJ3YWxsIHdyb3RlOgo+ID4gPj4+IEluIGFkZGl0
aW9uIHRvIHRoZSBleGlzdGluZyBhZGRyZXNzIGFuZCBFTEYgbG9hZCB0eXBlcywgc3BlY2lmeSBh
IG5ldwo+ID4gPj4+IG9wdGlvbmFsIFBFIGJpbmFyeSBsb2FkIHR5cGUuIFRoaXMgbmV3IHR5cGUg
aXMgYSB1c2VmdWwgYWRkaXRpb24gc2luY2UKPiA+ID4+PiBQRSBiaW5hcmllcyBjYW4gYmUgc2ln
bmVkIGFuZCB2ZXJpZmllZCAoaS5lLiB1c2VkIHdpdGggU2VjdXJlIEJvb3QpLgo+ID4gPj4KPiA+
ID4+IEFuZCB0aGUgY29uc2lkZXJhdGlvbiB0byBoYXZlIEVMRiBzaWduYWJsZSAoYnkgd2hhdGV2
ZXIgZXh0ZW5zaW9uIHRvCj4gPiA+PiB0aGUgRUxGIHNwZWMpIHdlbnQgbm93aGVyZT8KPiA+ID4+
Cj4gPiA+Cj4gPiA+IEknbSBub3Qgc3VyZSBpZiB5b3UncmUgcmVmZXJyaW5nIHRvIHNvbWUgb25n
b2luZyB3b3JrIHRvIGNyZWF0ZSBzaWduYWJsZQo+ID4gPiBFTEZzIHRoYXQgSSdtIG5vdCBhd2Fy
ZSBvZi4KPiA+Cj4gPiBTb21ldGhpbmcgbXVzdCBoYXZlIGJlZW4gaW52ZW50ZWQgYWxyZWFkeSB0
byBtYWtlIExpbnV4IG1vZHVsZXMgc2lnbmFibGUuCj4gCj4gTGludXggbW9kdWxlIHNpZ25hdHVy
ZXMgb3BlcmF0ZSBvdXRzaWRlIG9mIHRoZSBFTEYgY29udGFpbmVyLiBJbiBmYWN0LAo+IEFGQUlL
IHRoZSBhY3R1YWwgc2lnbmVkIGNvbnRlbnQgY291bGQgYmUgYW55dGhpbmcuIFRoZSBmaWxlIGZv
cm1hdCBpczoKPiAKPiAqIENvbnRlbnQgKGkuZS4gRUxGIGJpbmFyeSkKPiAqIFNpZ25hdHVyZSBv
ZiBjb250ZW50IGluIFBLQ1M3IGZvcm1hdAo+ICogU2lnbmF0dXJlIGluZm8sIGluY2x1ZGluZyBz
aWduYXR1cmUgbGVuZ3RoCj4gKiBNYWdpYyBtYXJrZXI6ICJ+TW9kdWxlIHNpZ25hdHVyZSBhcHBl
bmRlZH5cbiIKPiAKPiBUaGlzIGtpbmQgb2YgYXJyYW5nZW1lbnQgZG9lcyBpbmRlZWQgd29yayBi
dXQgaXQgaXMgZnJhZ2lsZS4gU2luY2UgdGhlCj4gc2lnbmF0dXJlIGlzIG9uIHRoZSBlbnRpcmUg
Y29udGVudHMgYW5kIHRvb2xzIHRoYXQgdW5kZXJzdGFuZCBFTEYgZG9uJ3QKPiBwYXJzZSB0aGUg
c2lnbmF0dXJlLCBhbnkgdHJhbnNmb3JtYXRpb24gb2YgdGhlIGJpbmFyeSAoZS5nLiB0bwo+IHN0
cmlwIG91dCBkZWJ1Z2luZm8pIHdpbGwgY2F1c2UgdGhlIHNpZ25hdHVyZSB0byBiZSBsb3N0IC8g
aW52YWxpZGF0ZWQuCj4gCj4gTmV2ZXJ0aGVsZXNzLCB0aGlzIGNvdWxkIHN0aWxsIGJlIGFuIG9w
dGlvbiBmb3IgWGVuIGlmIHRoaXMgaXMKPiBkZWVtZWQgdG8gYmUgYSBwcmVmZXJyZWQgc29sdXRp
b24gYnkgb3RoZXJzLiBJdCB3b3VsZCBiZSBnb29kIHRvIGhlYXIKPiBzb21lIG9waW5pb25zIG9u
IHRoaXMuCgpObywgSU1PIHRoZSBQRSByb3V0ZSBpcyBsaWtlbHkgdGhlIGJlc3Qgb25lLCBhcyB0
aGVyZSdzIGFscmVhZHkgYWxsCnRoZSB0b29saW5nIGFyb3VuZCBpdCwgYW5kIGl0J3Mgd2hhdCBv
dGhlciBPU2VzIHVzZSB0byBwZXJmb3JtIHNlY3VyZQpib290LgoKSXQgd291bGQgaGF2ZSBiZWVu
IG5pY2UgZm9yIEVMRiB0byBncm93IGFuIGV4dGVuc2lvbiB0byB0aGUgc3BlYyBmb3IKaW1hZ2Ug
aW50ZWdyaXR5IGRhdGEsIGJ1dCBJIGRvbid0IHNlZSBteXNlbGYgZG9pbmcgdGhlIHdvcmsgVEJI
LgoKVGhhbmtzLCBSb2dlci4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
