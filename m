Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6EDEC25B10
	for <grub-devel@archiver.kernel.org>; Mon,  6 May 2024 20:18:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s44mj-0000Ij-7z; Mon, 06 May 2024 16:18:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s44me-0000Hb-Iy
 for grub-devel@gnu.org; Mon, 06 May 2024 16:18:00 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s44mc-0006aB-Et
 for grub-devel@gnu.org; Mon, 06 May 2024 16:18:00 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-34eb52bfca3so1645995f8f.0
 for <grub-devel@gnu.org>; Mon, 06 May 2024 13:17:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1715026676;
 x=1715631476; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=op2G+t158L3/bZ7nrCPwiI8sKvf9fKQuohZ4aA3/b18=;
 b=FrOR85c7E6DtNf242mF+sszkH9fntfTSdL9dtgrWBdItwauqMyRt2TpUiKb04R5vDB
 lqonuhJJNoZ3A1LK9ADwTxX+z0ufxLetdMvhEfphuzZkavdDmzeRrTlNdyU/ffU+clME
 NElHi/N1mbeY89aDaluso9EkwFvaoaCw8wh3vgcZC8scLOhzfKmrQ+j+k4ufTRQI2QR4
 9aAkKb+9RcEiCjSQjIVVmZ/q7mBlTDWpy7IdwSqeo5EuiJ2iQ91lgWVaxHzOvGNuCMiD
 /8jRtlvs/EPANbNkFA8xy8IkAxpqtl3xcqLGsbabbsIM/qt7saZHy0wdSLm6TmbsHs4m
 GcoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715026676; x=1715631476;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=op2G+t158L3/bZ7nrCPwiI8sKvf9fKQuohZ4aA3/b18=;
 b=J0F866C13VqkKMDt8kjy2OfGLNa64f3DQZP/seDA5OJcG8QihnVLqM5cdgUa0wrTPf
 ZXZSIsibfwWUgM/4ynmle61IJzV3F7WjO34OHty3daqpsPIaXFlwLbjI9Cfm///ypFnm
 k6nvwYzUGBY++ecc9oFHVfpLJo3gvmuhJE2jY/QNw+0QNBQddo27P7pMMs5mIZcIUY7E
 v9aj47rPKLGQPgFywzYyMDKyOzReVOaC5HHN1UVm2hpvy5zolYZb1FVKmLa9V4JHDZT/
 HdFKeScwYJ9nJWPTVl5LaSIrf9rKaR497T9wEaA6JbmGuQATvgO6a78+3hEdGlexJnho
 ZORQ==
X-Gm-Message-State: AOJu0Yx5nAAFAXeAcFIeLJ2RFrhj2I/BdJpAxitIXRmEieqCk61ktCFK
 BebhG7whJVj7Y8uXca4zv6t11ywSRP+5oTDmXX+3vyXArL/5sE2yVnLaXQ+/oTUTAtnaKSc3maU
 =
X-Google-Smtp-Source: AGHT+IEmr2vW13NC5CM80p3ncS/P2aBU6kbdvzk9t/s7MsWlPpBO/tLE9racsmwzbvUCT4TEjbFhSA==
X-Received: by 2002:adf:e504:0:b0:34a:4227:e9e8 with SMTP id
 j4-20020adfe504000000b0034a4227e9e8mr9826641wrm.47.1715026675715; 
 Mon, 06 May 2024 13:17:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 (185-183-34-46.hosted-by-worldstream.net.
 [185.183.34.46]) by smtp.gmail.com with ESMTPSA id
 my37-20020a1709065a6500b00a59ae892a68sm3000488ejc.167.2024.05.06.13.17.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 06 May 2024 13:17:55 -0700 (PDT)
Date: Mon, 6 May 2024 15:17:45 -0500
From: Glenn Washburn <development@efficientek.com>
To: Horst Prote <prote@fmi.uni-stuttgart.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: bug #61620: Grub2 fails to detect LVM volumes with: error: disk
 `lvmid/*/*' not found
Message-ID: <20240506151729.42b61a5b@crass-HP-ZBook-15-G2>
In-Reply-To: <20240502184016.19058b8d@fmi.uni-stuttgart.de>
References: <20240403102359.3904b63c@fmi.uni-stuttgart.de>
 <20240426182719.5d2d7a1f@crass-HP-ZBook-15-G2>
 <20240502184016.19058b8d@fmi.uni-stuttgart.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=development@efficientek.com; helo=mail-wr1-x429.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCAyIE1heSAyMDI0IDE4OjQwOjE2ICswMjAwCkhvcnN0IFByb3RlIDxwcm90ZUBmbWku
dW5pLXN0dXR0Z2FydC5kZT4gd3JvdGU6Cgo+IE9uIDI2LjA0LjIwMjQsIEdsZW5uIFdhc2hidXJu
IHdyb3RlOgo+IAo+ID4gT24gV2VkLCAzIEFwciAyMDI0IDEwOjIzOjU5ICswMjAwCj4gPiBIb3Jz
dCBQcm90ZSA8cHJvdGVAZm1pLnVuaS1zdHV0dGdhcnQuZGU+IHdyb3RlOgo+ID4gCj4gPiA+IEhp
LAo+ID4gPiAKPiA+ID4gY291bGQgdGhlIHBhdGNoIHN1cHBsaWVkIGluIGJ1ZyAjNjE2MjAKPiA+
ID4gKGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz9mdW5jPWRldGFpbGl0ZW0maXRlbV9p
ZD02MTYyMCkgcGxlYXNlIGJlCj4gPiA+IHJldmlld2VkIGFuZCBhcHBsaWVkLiAgCj4gPiAKPiA+
IFVuZm9ydHVuYXRlbHksIHRoZSBpc3N1ZXMgdHJhY2tlciBpcyBtb3N0bHkgdW51c2VkLiBQYXRj
aGVzIGFyZQo+ID4gZXhjbHVzaXZlbHkgcmV2aWV3ZWQgb24gdGhpcyBsaXN0LiBJdCB3b3VsZCBi
ZSBuaWNlIGlmIHBhdGNoZXMKPiA+IHN1Ym1pdHRlZCBvbiB0aGUgaXNzdWUgdHJhY2tlciB3ZXJl
IGF1dG9tYXRpY2FsbHkgc3VibWl0dGVkIHRvIHRoaXMKPiA+IGxpc3QsIGJ1dCBhbGFzIHRoZXkg
YXJlIG5vdC4gVGhlcmUgc2hvdWxkIGJlIHJlYWxseSBhbm5veWluZyBibGlua2luZwo+ID4gdGV4
dCBvbiB0aGUgaXNzdWUgdHJhY2tlciBzYXlpbmcgdGhhdCBwYXRjaGVzIHdpbGwgbm90IGJlIGxv
b2tlZCBhdAo+ID4gdW5sZXNzIHRoZXkgYXJlIHNlbnQgdG8gdGhpcyBsaXN0IGZvciByZXZpZXcu
Cj4gPiAKPiA+IFdvdWxkIHlvdSBiZSB3aWxsaW5nIHRvIHN1Ym1pdCB0aGUgcGF0Y2ggdG8gdGhl
IGxpc3Qgc28gaXQgY2FuIGJlCj4gPiByZXZpZXdlZD8KPiBPSywgaGVyZSBpcyB0aGUgcGF0Y2gg
ZnJvbSBidWcgIzYxNjIwIGFzIHN1cHBsaWVkIGJ5Cj4gaHR0cHM6Ly9zYXZhbm5haC5nbnUub3Jn
L3VzZXJzL3JvZ2llcjc3NwoKVGhhbmsgeW91IEhvcnN0LAoKVW5mb3J0dW5hdGVseSwgdGhpcyBo
YXMgYSBuZWFyIHplcm8gY2hhbmNlIG9mIGV2ZW4gYmVpbmcgbG9va2VkIGF0IGJ5CkRhbmllbCBm
b3IgdmFyaW91cyByZWFzb25zLiBUaGUgZm9yZW1vc3QgYmVpbmcgdGhhdCBpdHMgYSBwYXRjaCBh
Z2FpbnN0CmEgZGViaWFuIHZlcnNpb24gb2YgMi4wMiwgYW5kIG5vdCBjdXJyZW50IG1hc3Rlci4g
VGhlIHBhdGNoIGlzIGFsc28gbm90CmluIGFuIGFjY2VwdGFibGUgZm9ybSBmb3IgdGhpcyBsaXN0
IChzZWUgb3RoZXIgcGF0Y2hlcyBzdWJtaXR0ZWQgaGVyZSkuCgpJJ3ZlIGxvb2tlZCBhdCB0aGUg
aXNzdWUgYW5kIGl0IGlzIGEgbGl0dGxlIHdvcnJ5aW5nLiBJJ20gc3VycHJpc2VkCnRoZXJlIGhh
dmVuJ3QgYmVlbiBtb3JlIGNvbXBsYWludHMgb3IgdGhhdCBJJ3ZlIG5vdCB5ZXQgcnVuIGludG8g
dGhpcwooSSBzdXBwb3NlIEkgbm9yIG1hbnkgb3RoZXJzIGhhdmUgYSBWRyB0aGF0IGhhcyBiZWVu
IGNoYW5nZWQgbW9yZSB0aGFuCjIyMCB0aW1lcykuIEknbGwgc3VibWl0IGEgcHJvcGVyIHBhdGNo
IHRvIHRoZSBsaXN0IHRvIGdldCB0aGUgYmFsbAptb3Zpbmcgb24gdGhpcy4KCkdsZW5uCgo+IAo+
IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+IElu
ZGV4OiBncnViMi0yLjAyK2Rmc2cxL2dydWItY29yZS9kaXNrL2x2bS5jCj4gPT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQo+
IC0tLSBncnViMi0yLjAyK2Rmc2cxLm9yaWcvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKPiArKysgZ3J1
YjItMi4wMitkZnNnMS9ncnViLWNvcmUvZGlzay9sdm0uYwo+IEBAIC0yNTMsNyArMjUzLDcgQEAg
ZXJyb3JfcGFyc2luZ19tZXRhZGF0YToKPiAKPiAgICBwID0gcSA9IChjaGFyICopcHRyOwo+IAo+
IC0gIGlmIChncnViX2FkZCAoKGdydWJfc2l6ZV90KW1ldGFkYXRhYnVmLCAoZ3J1Yl9zaXplX3Qp
bWRhX3NpemUsICZwdHIpKQo+ICsgIGlmIChncnViX2FkZCAocHRyLCAoZ3J1Yl9zaXplX3QpZ3J1
Yl9sZV90b19jcHU2NCAocmxvY24tPnNpemUpLCAmcHRyKSkKPiAgICAgIGdvdG8gZXJyb3JfcGFy
c2luZ19tZXRhZGF0YTsKPiAKPiAgICBtZGFfZW5kID0gKGNoYXIgKilwdHI7Cj4gLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+IAo+ID4gR2xlbm4K
PiBIb3JzdAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
