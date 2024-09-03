Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00480CD342F
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 05:25:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slM2E-0003dn-NS; Tue, 03 Sep 2024 01:24:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1slM2B-0003dY-6k
 for grub-devel@gnu.org; Tue, 03 Sep 2024 01:24:55 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1slM27-0006Qc-SF
 for grub-devel@gnu.org; Tue, 03 Sep 2024 01:24:54 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2f4f5dbd93bso46946611fa.2
 for <grub-devel@gnu.org>; Mon, 02 Sep 2024 22:24:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725341088; x=1725945888; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=5+SusrnF8ueL51OSY40nzMvIi+g+PUdsPMLomVhAEd4=;
 b=ILRK/4/jqis2JMGtm45QT5MzkWmhVM08ZTHPDGTspUCFXhdbi3aAr7Waq4THpGkEKy
 DlqtAwZ/DFNYttfjjsp551in0+ZzW3nBEEHVQUIS+z8MpHlCPbbBvp9KQrW6a4df9+Fa
 FofGofL4ObUQrzuNOpPmsy40NSg90mhdULr6xjLWlyn6nvONQUD2iRuB2ZiSe//GPltV
 ciE4McB7ear/tyqut9vLpPBy/ftnz77/EhA7f3qHQyhXYSrv4hih1crvXD+XxLVSun3q
 KVmpv/zexJFdKlrlz1dI4Ze2EHjL1o9PTvkjfFlTze1aaf9W3hiERcUxtop+zFDvta+3
 YO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725341088; x=1725945888;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5+SusrnF8ueL51OSY40nzMvIi+g+PUdsPMLomVhAEd4=;
 b=fRsivn0uwg5Ta1KcvbTrhX/hT/buJfxFjDcdOd36dOjH/gzgUYNDjvHIN5h/IZREda
 Dsv8xYfJ68KiGAcrlxnqiyX1SrY6gASQ4bIvki/GtXNFOf2XRvk6cbZv8iLZhA6XWrRq
 WSmWkUhhTJI+YgcMJHAHlTqXYdM2OVQEnU9VL4vpVu2J5ifqqQ0a9tb22NENCtziVU7b
 6Dxjgp82E4/Qo04Czeow4VMnVn8lcNnT7CtdYBc2TZBi7cE6HjAR7+176Po/d95oDtBS
 PT1xpTKpGx9OQ4Rx3aoBe/dg8O1kqtuqjJ63oF9HkHhlcKeu37tXyOCSbuUa37IVSj2g
 MSCw==
X-Gm-Message-State: AOJu0YxxDiQyvOFko1dzR+aOWKCly2J6m+qqvbnySQmOX28jbxWYXfRJ
 o9bcoBFFPF1IvvxQUDopsDy/FN9ht4hqc815ibN86Qnjmew5yuhfOzQ342dizAw=
X-Google-Smtp-Source: AGHT+IG9NfQh2jgd0IWhv2ohhlxhvvtJoo9rmwbzq4umXxOTjIlHdkOmo3wSCqI4GgQSEfaoW+4ckw==
X-Received: by 2002:a05:651c:b13:b0:2ef:2c27:6680 with SMTP id
 38308e7fff4ca-2f636a0d368mr39453721fa.12.1725341087818; 
 Mon, 02 Sep 2024 22:24:47 -0700 (PDT)
Received: from GaryLaptop (111-240-137-250.dynamic-ip.hinet.net.
 [111.240.137.250]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-205152b3175sm73591915ad.54.2024.09.02.22.24.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 02 Sep 2024 22:24:47 -0700 (PDT)
Date: Tue, 3 Sep 2024 13:24:41 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 23/25] diskfilter: look up cryptodisk devices first
Message-ID: <20240903052441.54pwqqktyjvbzbp2@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-24-glin@suse.com>
 <20240830163150.orferffddhqraudk@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240830163150.orferffddhqraudk@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMzAsIDIwMjQgYXQgMDY6MzE6NTBQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE5OjA2UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gV2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5n
IHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwgZ3J1Yi5jZmcgbWF5Cj4gPiBsb29rIGxpa2UgdGhp
czoKPiA+Cj4gPiAgIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tdHBtMmtleT0oaGQwLGdwdDEp
L2Jvb3QvZ3J1YjIvc2VhbGVkLnRwbQo+ID4gICBjcnlwdG9tb3VudCAtdSA8UEFSVC1VVUlEPiAt
UCB0cG0yCj4gPiAgIHNlYXJjaCAtLWZzLXV1aWQgLS1zZXQ9cm9vdCA8RlMtVVVJRD4KPiA+Cj4g
PiBTaW5jZSB0aGUgZGlzayBzZWFyY2ggb3JkZXIgaXMgYmFzZWQgb24gdGhlIG9yZGVyIG9mIG1v
ZHVsZSBsb2FkaW5nLCB0aGUKPiA+IGF0dGFja2VyIGNvdWxkIGluc2VydCBhIG1hbGljaW91cyBk
aXNrIHdpdGggdGhlIHNhbWUgRlMtVVVJRCByb290IHRvCj4gPiB0cmljayBncnViMiB0byBib290
IGludG8gdGhlIG1hbGljaW91cyByb290IGFuZCBmdXJ0aGVyIGR1bXAgbWVtb3J5IHRvCj4gPiBz
dGVhbCB0aGUgdW5zZWFsZWQga2V5Lgo+ID4KPiA+IERvIGRlZmVuZCBhZ2FpbnN0IHN1Y2ggYW4g
YXR0YWNrLCB3ZSBjYW4gc3BlY2lmeSB0aGUgaGludCBwcm92aWRlZCBieQo+ID4gJ2dydWItcHJv
YmUnIHRvIHNlYXJjaCB0aGUgZW5jcnlwdGVkIHBhcnRpdGlvbiBmaXJzdDoKPiA+Cj4gPiBzZWFy
Y2ggLS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50PSdjcnlwdG91dWlkLzxQQVJULVVVSUQ+JyA8
RlMtVVVJRD4KPiA+Cj4gPiBIb3dldmVyLCBmb3IgTFZNIG9uIGFuIGVuY3J5cHRlZCBwYXJ0aXRp
b24sIHRoZSBzZWFyY2ggaGludCBwcm92aWRlZCBieQo+ID4gJ2dydWItcHJvYmUnIGlzOgo+ID4K
PiA+ICAgLS1oaW50PSdsdm1pZC88VkctVVVJRD4vPExWLVVVSUQ+Jwo+ID4KPiA+IEl0IGRvZXNu
J3QgZ3VhcmFudGVlIHRvIGxvb2sgdXAgdGhlIGxvZ2ljYWwgdm9sdW1lIGZyb20gdGhlIGVuY3J5
cHRlZAo+ID4gcGFydGl0aW9uLCBzbyB0aGUgYXR0YWNrZXIgbWF5IGhhdmUgdGhlIGNoYW5jZSB0
byBmb29sIGdydWIyIHRvIGJvb3QKPiA+IGludG8gdGhlIG1hbGljaW91cyBkaXNrLgo+ID4KPiA+
IFRvIG1pbmltaXplIHRoZSBhdHRhY2sgc3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBk
aXNrIGRldmljZSBzZWFyY2gKPiA+IGluIGRpc2tmaWx0ZXIgdG8gbG9vayB1cCBjcnlwdG9kaXNr
IGRldmljZXMgZmlyc3QgYW5kIHRoZW4gb3RoZXJzLCBzbwo+ID4gdGhhdCB0aGUgYXV0by11bmxv
Y2tlZCBkaXNrIHdpbGwgYmUgZm91bmQgZmlyc3QsIG5vdCB0aGUgYXR0YWNrZXIncyBkaXNrLgo+
ID4KPiA+IENjOiBGYWJpYW4gVm9ndCA8ZnZvZ3RAc3VzZS5jb20+Cj4gPiBTaWduZWQtb2ZmLWJ5
OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2Vy
IDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gPiAtLS0KPiA+ICBncnViLWNvcmUvZGlzay9kaXNr
ZmlsdGVyLmMgfCAzNSArKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLQo+ID4gIDEg
ZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQo+ID4KPiA+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgYi9ncnViLWNvcmUvZGlzay9k
aXNrZmlsdGVyLmMKPiA+IGluZGV4IDIxZTIzOTUxMS4uZGYxOTkyMzA1IDEwMDY0NAo+ID4gLS0t
IGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCj4gPiArKysgYi9ncnViLWNvcmUvZGlzay9k
aXNrZmlsdGVyLmMKPiA+IEBAIC0yMjYsMTUgKzIyNiwzMiBAQCBzY2FuX2RldmljZXMgKGNvbnN0
IGNoYXIgKmFybmFtZSkKPiA+ICAgIGludCBuZWVkX3Jlc2NhbjsKPiA+Cj4gPiAgICBmb3IgKHB1
bGwgPSAwOyBwdWxsIDwgR1JVQl9ESVNLX1BVTExfTUFYOyBwdWxsKyspCj4gPiAtICAgIGZvciAo
cCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5leHQpCj4gPiAtICAgICAgaWYgKHAt
PmlkICE9IEdSVUJfRElTS19ERVZJQ0VfRElTS0ZJTFRFUl9JRAo+ID4gLQkgICYmIHAtPmRpc2tf
aXRlcmF0ZSkKPiA+IC0Jewo+ID4gLQkgIGlmICgocC0+ZGlza19pdGVyYXRlKSAoc2Nhbl9kaXNr
X2hvb2ssIE5VTEwsIHB1bGwpKQo+ID4gLQkgICAgcmV0dXJuOwo+ID4gLQkgIGlmIChhcm5hbWUg
JiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQo+ID4gLQkgICAgcmV0dXJu
Owo+ID4gLQl9Cj4gPiArICAgIHsKPiA+ICsgICAgICAvKiBsb29rIHVwIHRoZSBjcnl0b2Rpc2sg
ZGV2aWNlcyBmaXJzdCAqLwo+ID4gKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsg
cDsgcCA9IHAtPm5leHQpCj4gPiArCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBU
T0RJU0tfSUQKPiA+ICsJICAgICYmIHAtPmRpc2tfaXRlcmF0ZSkKPiA+ICsJICB7Cj4gPiArCSAg
ICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKPiA+
ICsJICAgICAgcmV0dXJuOwo+ID4gKwkgICAgaWYgKGFybmFtZSAmJiBpc19sdl9yZWFkYWJsZSAo
ZmluZF9sdiAoYXJuYW1lKSwgMSkpCj4gPiArCSAgICAgIHJldHVybjsKPiA+ICsJICAgIGJyZWFr
Owo+ID4gKwkgIH0KPiA+ICsKPiA+ICsgICAgICAvKiBjaGVjayB0aGUgZGV2aWNlcyBvdGhlciB0
aGFuIGNyeXRvZGlzayAqLwo+ID4gKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsg
cDsgcCA9IHAtPm5leHQpCj4gPiArCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBU
T0RJU0tfSUQpCj4gPiArCSAgY29udGludWU7Cj4gPiArCWVsc2UgaWYgKHAtPmlkICE9IEdSVUJf
RElTS19ERVZJQ0VfRElTS0ZJTFRFUl9JRAo+IAo+IEkgdGhpbmsgeW91IGNhbiBkcm9wICJpZiAo
cC0+aWQgPT0gR1JVQl9ESVNLX0RFVklDRV9DUllQVE9ESVNLX0lEKSIuLi4KPiAKT2ssIEknbGwg
ZHJvcCB0aGUgaWYgc3RhdGVtZW50LgoKR2FyeSBMaW4KCj4gPiArCSAgICAmJiBwLT5kaXNrX2l0
ZXJhdGUpCj4gPiArCSAgewo+ID4gKwkgICAgaWYgKChwLT5kaXNrX2l0ZXJhdGUpIChzY2FuX2Rp
c2tfaG9vaywgTlVMTCwgcHVsbCkpCj4gPiArCSAgICAgIHJldHVybjsKPiA+ICsJICAgIGlmIChh
cm5hbWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQo+ID4gKwkgICAg
ICByZXR1cm47Cj4gPiArCSAgfQo+ID4gKyAgICB9Cj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
