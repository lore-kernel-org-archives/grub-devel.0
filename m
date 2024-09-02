Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EFA3ECD13CF
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 08:20:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sl2IL-0007ux-El; Mon, 02 Sep 2024 04:20:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sl2II-0007uh-0L
 for grub-devel@gnu.org; Mon, 02 Sep 2024 04:20:14 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sl2IE-00027q-TF
 for grub-devel@gnu.org; Mon, 02 Sep 2024 04:20:13 -0400
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-5a108354819so4909519a12.0
 for <grub-devel@gnu.org>; Mon, 02 Sep 2024 01:20:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725265208; x=1725870008; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=gJKpi6YtohgsmXoLjGjxYSgH4xi7PLO+UfbH3dYql5w=;
 b=WfBM3Hq6hSaBMQnSp8oY6mAyN0g+aAtvDGoLghxQ1VGQU9luo6ljHwTsm6CTn8Noae
 2feBWGNg57dgIPwDkt7m6yelXZDIWW0326RB3qaeeW4gUbt+ffYXlZZyIksy5G9gRQgY
 cVyKHWfx0BwGvQ1n6phYeq8JKFbrmE2sZ9n9HWdE4odcVF3bgHdSzMMOmsczhB13kXoS
 h0A1aDm3RzGTvFGQISZSjnkvIdETLZGF5/CQDK3IGZQBVpdSVJXRlhpyVs3+RUJLl94V
 aPoeF39bH4ACP5w5OhBTdb0RBPmayPPgYsxLhS3S+AYweiqJ+fPncDKJx74dfqU16yJe
 kQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725265208; x=1725870008;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gJKpi6YtohgsmXoLjGjxYSgH4xi7PLO+UfbH3dYql5w=;
 b=dx+U2SUGAeQ9MVJtLZiQml7VuvDjDKO9XYmDmhtRHaNw4bJMX2bwV6s0g6wVdgjqYj
 ZOcPsW1xXywhBxcudBR4YteO/9UBi4A9vXF3mnslhtB4scsS04OSyfOg76cdOSFKTkMn
 va49r+X330IeTiCgnsQ/XUrxqCmQaBo5lLkvQl6yEnixths2ffQ566i2aiDnu68OtMpM
 q+CHwE3qKQBwB88SW0OybKlhAuF57pF+hbXFIVAohYumRIbpaC/8FtaQ+B9b3NpCw7XH
 nuCOZx+vdEQuX1JoDrNk/aKdSzGRtuaKtcLMiyd1odxHf4JZugTnlSUR9nx+YuCnbqTp
 iVGw==
X-Gm-Message-State: AOJu0YzpUk6UxtEDiXcHS5RzcBeb2S6iBBQvudaXqQ5zccb6BF6hG0Ei
 trM+c+x/qTY5cBx0o1mMQSM+jAnWXWmRFgu9Wwv9pExJlR2IHaAzJMB8/DANvSA=
X-Google-Smtp-Source: AGHT+IEWnb4SvO2L5rsIy8hV7QK2dR6YGpAn9liw2Ih6K4xfFm4XENVviknNp76geH3Mp0btYg8OZw==
X-Received: by 2002:a05:6402:2350:b0:5c0:a8d0:8c59 with SMTP id
 4fb4d7f45d1cf-5c21ed8a150mr9310592a12.30.1725265207269; 
 Mon, 02 Sep 2024 01:20:07 -0700 (PDT)
Received: from GaryLaptop (111-240-137-250.dynamic-ip.hinet.net.
 [111.240.137.250]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-5c226c6a462sm4882994a12.14.2024.09.02.01.20.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 02 Sep 2024 01:20:06 -0700 (PDT)
Date: Mon, 2 Sep 2024 16:19:57 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 21/25] cryptodisk: Fallback to passphrase
Message-ID: <20240902081957.kvsyd7gqr2i5rctp@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-22-glin@suse.com>
 <20240830161028.3qgya7f44tud4xgj@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240830161028.3qgya7f44tud4xgj@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=glin@suse.com; helo=mail-ed1-x536.google.com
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

T24gRnJpLCBBdWcgMzAsIDIwMjQgYXQgMDY6MTA6MjhQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE5OjA0UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gRnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNv
bHBAb3JhY2xlLmNvbT4KPiA+Cj4gPiBJZiBhIHByb3RlY3RvciBpcyBzcGVjaWZpZWQsIGJ1dCBp
dCBmYWlscyB0byB1bmxvY2sgdGhlIGRpc2ssIGZhbGwgYmFjawo+ID4gdG8gYXNraW5nIGZvciB0
aGUgcGFzc3BocmFzZS4gSG93ZXZlciwgYW4gZXJyb3Igd2FzIHNldCBpbmRpY2F0aW5nIHRoYXQK
PiA+IHRoZSBwcm90ZWN0b3IocykgZmFpbGVkLiBMYXRlciBjb2RlIChlLmcuLCBMVUtTIGNvZGUp
IGZhaWxzIGFzCj4gPiBgZ3J1Yl9lcnJub2AgaXMgbm93IHNldC4gUHJpbnQgdGhlIGV4aXN0aW5n
IGVycm9ycyBvdXQgZmlyc3QsIGJlZm9yZQo+ID4gcHJvY2VlZGluZyB3aXRoIHRoZSBwYXNzcGhy
YXNlLgo+IAo+IFRoaXMgYmVoYXZpb3IgaGFzIHRvIGJlIGRvY3VtZW50ZWQgaW4gdGhlIEdSVUIg
ZG9jcy4KPiAKSSdsbCBhZGRyZXNzIHRoZSBiZWhhdmlvciBpbiB0aGUgc2VjdGlvbiBmb3IgVFBN
MiBrZXkgcHJvdGVjdG9yLgoKPiA+IFNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmlj
ay5jb2xwQG9yYWNsZS5jb20+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNl
LmNvbT4KPiA+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5j
b20+Cj4gPiAtLS0KPiA+ICBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCAxNyArKysrKysr
KysrKysrKysrLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBi
L2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwo+ID4gaW5kZXggNmY3Mzk0OTQyLi4xYTk5NGQ5
MzUgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKPiA+ICsrKyBi
L2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwo+ID4gQEAgLTExNjcsNiArMTE2NywxMCBAQCBn
cnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKPiA+ICAJ
ICByZXQgPSBjci0+cmVjb3Zlcl9rZXkgKHNvdXJjZSwgZGV2LCBjYXJncyk7Cj4gPiAgCSAgaWYg
KHJldCAhPSBHUlVCX0VSUl9OT05FKQo+ID4gIAkgICAgewo+ID4gKwkgICAgICAvKiBSZXNldCBr
ZXkgZGF0YSB0byB0cmlnZ2VyIHRoZSBwYXNzcGhyYXNlIHByb21wdCBsYXRlciAqLwo+ID4gKwkg
ICAgICBjYXJncy0+a2V5X2RhdGEgPSBOVUxMOwo+ID4gKwkgICAgICBjYXJncy0+a2V5X2xlbiA9
IDA7Cj4gPiArCj4gPiAgCSAgICAgIHBhcnQgPSBncnViX3BhcnRpdGlvbl9nZXRfbmFtZSAoc291
cmNlLT5wYXJ0aXRpb24pOwo+ID4gIAkgICAgICBncnViX2RwcmludGYgKCJjcnlwdG9kaXNrIiwK
PiA+ICAJCQkgICAgInJlY292ZXJlZCBhIGtleSBmcm9tIGtleSBwcm90ZWN0b3IgJXMgYnV0IGl0
ICIKPiA+IEBAIC0xMTkyLDcgKzExOTYsNiBAQCBncnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2Vf
cmVhbCAoY29uc3QgY2hhciAqbmFtZSwKPiA+ICAJCSAgc291cmNlLT5uYW1lLCBzb3VyY2UtPnBh
cnRpdGlvbiAhPSBOVUxMID8gIiwiIDogIiIsCj4gPiAgCQkgIHBhcnQgIT0gTlVMTCA/IHBhcnQg
OiBOXygiVU5LTk9XTiIpLCBkZXYtPnV1aWQpOwo+ID4gICAgICAgIGdydWJfZnJlZSAocGFydCk7
Cj4gPiAtICAgICAgZ290byBlcnJvcjsKPiA+ICAgICAgfQo+ID4KPiA+ICAgIGlmIChjYXJncy0+
a2V5X2xlbikKPiA+IEBAIC0xMjA3LDYgKzEyMTAsMTggQEAgZ3J1Yl9jcnlwdG9kaXNrX3NjYW5f
ZGV2aWNlX3JlYWwgKGNvbnN0IGNoYXIgKm5hbWUsCj4gPiAgICAgICAgdW5zaWduZWQgbG9uZyB0
cmllcyA9IDM7Cj4gPiAgICAgICAgY29uc3QgY2hhciAqdHJpZXNfZW52Owo+ID4KPiA+ICsgICAg
ICAvKgo+ID4gKyAgICAgICAqIFByaW50IHRoZSBlcnJvciBmcm9tIGtleSBwcm90ZWN0b3JzIGFu
ZCBjbGVhciBncnViX2Vycm5vLgo+IAo+IEkgdGhpbmsgeW91IHNob3VsZCBleHBsYWluIHdoeSB5
b3UgaGF2ZSB0byBkbyBpdCBoZXJlLiBTb21ldGhpbmcgc2ltaWxhcgo+IHRvIHRoZSBjb21taXQg
bWVzc2FnZS4uLgo+IApJdCdzIG1haW5seSB0byBwcmludCB0aGUgZXJyb3IgZnJvbSB0aGUga2V5
IHByb3RlY3Rvci4gSSdsbCBhZGQgbW9yZQpjb21tZW50cyBmb3IgdGhhdC4KCj4gPiArICAgICAg
ICogU2luY2UgJy0tcHJvdGVjdG9yJyBkb2Vzbid0IG5vdCBjb2V4aXN0IHdpdGggJy0tcGFzc3dv
cmQnIGFuZAo+IAo+IHMvZG9lc24ndCBub3QvY2Fubm90Lz8KPiAKV2lsbCBmaXggaXQgaW4gdGhl
IG5leHQgdmVyc2luby4KCj4gPiArICAgICAgICogJy0ta2V5LWZpbGUnLCBvbmx5ICJjYXJncy0+
a2V5X2xlbiA9PSAwIiBpcyBleHBlY3RlZCBpZiBhbGwKPiA+ICsgICAgICAgKiBrZXkgcHJvdGVj
dG9ycyBmYWlsLgo+ID4gKyAgICAgICAqLwo+ID4gKyAgICAgIGlmIChncnViX2Vycm5vKQo+IAo+
IGlmIChncnViX2Vycm5vICE9IEdSVUJfRVJSX05PTkUpCj4gCk9rLiBJJ2xsIGZpeCBpdC4KCkdh
cnkgTGluCgo+ID4gKwl7Cj4gPiArCSAgZ3J1Yl9wcmludF9lcnJvciAoKTsKPiA+ICsJICBncnVi
X2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiA+ICsJfQo+IAo+IERhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
