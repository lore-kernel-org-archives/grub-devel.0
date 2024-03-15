Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E937BC54E66
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 04:07:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkyqM-0002X6-LQ; Fri, 15 Mar 2024 00:06:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rkyqK-0002Wj-KR
 for grub-devel@gnu.org; Fri, 15 Mar 2024 00:06:52 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rkyqI-0003Sm-8q
 for grub-devel@gnu.org; Fri, 15 Mar 2024 00:06:52 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d4832d7f44so8356811fa.0
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 21:06:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710475608; x=1711080408; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=HVKgF/LofkeXyvvqbfnubvsaU9KUSs7FWu3tpSTlVnk=;
 b=WX/NHPpgk9IfEt7Iayt+1V55uGpylDR1Q/4pniLxm2cSFBq8kzCuIMApzPeOWRPKhn
 Loj3fodzf7n4TjNXXgoTltA/Ym0j16XwswyXRocPL95cAQ4l0eigiAw/mz7j26Qu2E9y
 yTn+RRHSlx9060wq+uJXSCX6ZyIDp8MqCytyaJiIB7A5Qbj639CPbLTAX6b6xT2RU1rw
 8b0Kwhk0dAmyH+D+VaJD+WJsTPEF9MEl5V7/Ji3BAYWBuv3YUHBSUI0oxT/AJ5v7ItRF
 kWSIxkFTFO1sM4GQjIYyL+5YqoduBYmXHxcjZFL8ZAWBduXvmu9x/bSlHCk1slVMMa3+
 SCzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710475608; x=1711080408;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HVKgF/LofkeXyvvqbfnubvsaU9KUSs7FWu3tpSTlVnk=;
 b=SgGlq71f9AtiNz4UIqeBqXt9Ebm6oRFHV3vvMvUO3PCGFfYkUU7+N13ixaoeD+pMd8
 lm64on0jldccB7tyZ98As6VZMX+etbcjesAn/lzQDydoOQm4fQiRTCAMK/041BWcpOna
 KybCYbQFaGhAZWnO8jk56N0g3/1Mkeye4cum2ltjUmlOTHhEhhb2dkd108bD7gvC59U0
 2y/U5kdtnX4OL5PUYV7/tFGOBS40ocKvWv69QFv4R3HX+3pafmSv3R5G9vhV8+wOIacK
 1Bd/buFu9fLgma0aVMvhgLFUL5yceGhQOhSy6VNjP21IR8Upx1KdSNbqq7Qfp4ka7f58
 izHg==
X-Gm-Message-State: AOJu0Ywak2Aqqrs4T24raksTnmnlgqwnhq+DO8FYyfyEbDGhuNkwOwyh
 kgjwvLHnXG8Z+nLAFDhY3PtBqshy7El58BafrsXzZMzdipuC72ixtKfuYeQA+nPCU8nGdntPxDy
 3p7s=
X-Google-Smtp-Source: AGHT+IEOkMqoevLNMe2b4W/H86vA1CHVFtnBzZvGWa+9xaSgXbFDrmhv9cYzGUZNPxCOalfxLMYqFQ==
X-Received: by 2002:a2e:874d:0:b0:2d4:54f2:c409 with SMTP id
 q13-20020a2e874d000000b002d454f2c409mr2465595ljj.38.1710475607595; 
 Thu, 14 Mar 2024 21:06:47 -0700 (PDT)
Received: from localhost (118-168-133-24.dynamic-ip.hinet.net.
 [118.168.133.24]) by smtp.gmail.com with ESMTPSA id
 t9-20020a17090ad14900b0029ba8f43336sm1822503pjw.20.2024.03.14.21.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Mar 2024 21:06:47 -0700 (PDT)
Date: Fri, 15 Mar 2024 12:06:44 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/6] ieee1275/powerpc: enables device mapper discovery
Message-ID: <nwsd3cyw72e6xw4pjbwqixo5v3yr7u2fk5aoezowilblqtaupz@f5vqde2q5vld>
References: <20230508135840.47765-1-avnish@linux.vnet.ibm.com>
 <20230508135840.47765-3-avnish@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230508135840.47765-3-avnish@linux.vnet.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=mchang@suse.com; helo=mail-lj1-x234.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, meghanaprakash@in.ibm.com,
 brking@linux.vnet.ibm.com, mchauras@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com, rharwood@redhat.com, mlewando@redhat.com,
 Diego Domingos <diegodo@br.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMDgsIDIwMjMgYXQgMDE6NTg6MzZQTSArMDAwMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gRnJvbTogRGllZ28gRG9taW5nb3MgPGRpZWdvZG9AYnIuaWJtLmNvbT4KPiAKPiBU
aGlzIHBhdGNoIGVuYWJsZXMgdGhlIGRldmljZSBtYXBwZXIgZGlzY292ZXJ5IG9uIG9mcGF0aC5j
LiBDdXJyZW50bHksCj4gd2hlbiB3ZSBhcmUgZGVhbGluZyB3aXRoIGEgZGV2aWNlIGxpa2UgL2Rl
di9kbS0qIHRoZSBvZnBhdGggcmV0dXJucyBudWxsCj4gc2luY2UgdGhlcmUgaXMgbm8gZnVuY3Rp
b24gaW1wbGVtZW50ZWQgdG8gaGFuZGxlIHRoaXMgY2FzZS4KPiAKPiBUaGlzIHBhdGNoIGltcGxl
bWVudHMgYSBmdW5jdGlvbiB0aGF0IHdpbGwgbG9vayBpbnRvIC9zeXMvYmxvY2svZG0tKgo+IGRl
dmljZXMgYW5kIHNlYXJjaCByZWN1cnNpdmVseSBpbnNpZGUgc2xhdmVzIGRpcmVjdG9yeSB0byBm
aW5kIHRoZSByb290Cj4gZGlzay4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEaWVnbyBEb21pbmdvcyA8
ZGllZ29kb0Bici5pYm0uY29tPgo+IC0tLQo+IGdydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGgu
YyB8IDY0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLQo+IDEgZmls
ZSBjaGFuZ2VkLCA2MyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyBiL2dydWItY29yZS9vc2RlcC9saW51
eC9vZnBhdGguYwo+IGluZGV4IDBmNWQ1NGU5ZjJkLi5jYzg0OWQ5Yzk0YyAxMDA2NDQKPiAtLS0g
YS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPiArKysgYi9ncnViLWNvcmUvb3NkZXAv
bGludXgvb2ZwYXRoLmMKPiBAQCAtMzcsNiArMzcsNyBAQAo+ICNpbmNsdWRlIDxmY250bC5oPgo+
ICNpbmNsdWRlIDxlcnJuby5oPgo+ICNpbmNsdWRlIDxjdHlwZS5oPgo+ICsjaW5jbHVkZSA8ZGly
ZW50Lmg+Cj4gCj4gI2lmZGVmIF9fc3BhcmNfXwo+IHR5cGVkZWYgZW51bQo+IEBAIC03NTUsMTMg
Kzc1Niw3NCBAQCBzdHJpcF90cmFpbGluZ19kaWdpdHMgKGNvbnN0IGNoYXIgKnApCj4gICByZXR1
cm4gbmV3Owo+IH0KPiAKPiArc3RhdGljIGNoYXIgKgo+ICtnZXRfc2xhdmVfZnJvbV9kbShjb25z
dCBjaGFyICogZGV2aWNlKXsKPiArICBjaGFyICpjdXJyX2RldmljZSwgKnRtcDsKPiArICBjaGFy
ICpkaXJlY3Rvcnk7Cj4gKyAgY2hhciAqcmV0ID0gTlVMTDsKPiArCj4gKyAgZGlyZWN0b3J5ID0g
Z3J1Yl9zdHJkdXAgKGRldmljZSk7Cj4gKyAgdG1wID0gZ2V0X2Jhc2VuYW1lKGRpcmVjdG9yeSk7
Cj4gKyAgY3Vycl9kZXZpY2UgPSBncnViX3N0cmR1cCAodG1wKTsKPiArICAqdG1wID0gJ1wwJzsK
PiArCj4gKyAgLyogUmVjdXJzaXZlbHkgY2hlY2sgZm9yIHNsYXZlcyBkZXZpY2VzIHNvIHdlIGNh
biBmaW5kIHRoZSByb290IGRldmljZSAqLwo+ICsgIHdoaWxlICgoY3Vycl9kZXZpY2VbMF0gPT0g
J2QnKSAmJiAoY3Vycl9kZXZpY2VbMV0gPT0gJ20nKSAmJiAoY3Vycl9kZXZpY2VbMl0gPT0gJy0n
KSl7Cj4gKyAgICBESVIgKmRwOwo+ICsgICAgc3RydWN0IGRpcmVudCAqZXA7Cj4gKyAgICBjaGFy
KiBkZXZpY2VfcGF0aDsKPiArCj4gKyAgICBkZXZpY2VfcGF0aCA9IGdydWJfeGFzcHJpbnRmICgi
L3N5cy9ibG9jay8lcy9zbGF2ZXMiLCBjdXJyX2RldmljZSk7Cj4gKyAgICBkcCA9IG9wZW5kaXIo
ZGV2aWNlX3BhdGgpOwo+ICsgICAgZnJlZShkZXZpY2VfcGF0aCk7Cj4gKwo+ICsgICAgaWYgKGRw
ICE9IE5VTEwpCj4gKyAgICAgIHsKPiArICAgICAgICBlcCA9IHJlYWRkaXIgKGRwKTsKPiArICAg
ICAgICB3aGlsZSAoZXAgIT0gTlVMTCkKPiArICAgICAgICAgIHsKPiArCSAgICAgLyogYXZvaWQg
c29tZSBzeXN0ZW0gZGlyZWN0b3JpZXMgKi8KPiArICAgICAgICAgICAgaWYgKCFzdHJjbXAoZXAt
PmRfbmFtZSwiLiIpKQo+ICsgICAgICAgICAgICAgIGdvdG8gbmV4dF9kaXI7Cj4gKyAgICAgICAg
ICAgIGlmICghc3RyY21wKGVwLT5kX25hbWUsIi4uIikpCj4gKyAgICAgICAgICAgICAgZ290byBu
ZXh0X2RpcjsKPiArCj4gKwkgICAgIGZyZWUgKGN1cnJfZGV2aWNlKTsKPiArCSAgICAgZnJlZSAo
cmV0KTsKPiArCSAgICAgY3Vycl9kZXZpY2UgPSBncnViX3N0cmR1cCAoZXAtPmRfbmFtZSk7Cj4g
KwkgICAgIHJldCA9IGdydWJfeGFzcHJpbnRmICgiJXMlcyIsIGRpcmVjdG9yeSwgY3Vycl9kZXZp
Y2UpOwo+ICsJICAgICBicmVhazsKPiArCj4gKyAgICAgICAgICAgIG5leHRfZGlyOgo+ICsgICAg
ICAgICAgICBlcCA9IHJlYWRkaXIgKGRwKTsKPiArICAgICAgICAgICAgY29udGludWU7Cj4gKyAg
ICAgICAgICB9Cj4gKyAgICAgICAgY2xvc2VkaXIgKGRwKTsKPiArICAgICAgfQo+ICsgICAgZWxz
ZQo+ICsgICAgICBncnViX3V0aWxfd2FybiAoXygiY2Fubm90IG9wZW4gZGlyZWN0b3J5IGAlcyci
KSwgZGV2aWNlX3BhdGgpOwoKVGhpcyB3aWxsIGxlYWQgdG8gVUFGIChVc2UgQWZ0ZXIgRnJlZSkg
Zm9yIHRoZSBkZXZpY2VfcGF0aCBwb2ludGVyLgoKVGhhbmtzLApNaWNhaGVsCgo+ICsgIH0KPiAr
Cj4gKyAgZnJlZSAoZGlyZWN0b3J5KTsKPiArICBmcmVlIChjdXJyX2RldmljZSk7Cj4gKwo+ICsg
IHJldHVybiByZXQ7Cj4gK30KPiArCj4gY2hhciAqCj4gZ3J1Yl91dGlsX2Rldm5hbWVfdG9fb2Zw
YXRoIChjb25zdCBjaGFyICpzeXNfZGV2bmFtZSkKPiB7Cj4gLSAgY2hhciAqbmFtZV9idWYsICpk
ZXZpY2UsICpkZXZub2RlLCAqZGV2aWNlbm9kZSwgKm9mcGF0aDsKPiArICBjaGFyICpuYW1lX2J1
ZiwgKmRldmljZSwgKmRldm5vZGUsICpkZXZpY2Vub2RlLCAqb2ZwYXRoLCAqcmVhbG5hbWU7Cj4g
Cj4gICBuYW1lX2J1ZiA9IHhyZWFscGF0aCAoc3lzX2Rldm5hbWUpOwo+IAo+ICsgIHJlYWxuYW1l
ID0gZ2V0X3NsYXZlX2Zyb21fZG0gKG5hbWVfYnVmKTsKPiArICBpZiAocmVhbG5hbWUpCj4gKyAg
ICB7Cj4gKyAgICAgIGZyZWUgKG5hbWVfYnVmKTsKPiArICAgICAgbmFtZV9idWYgPSByZWFsbmFt
ZTsKPiArICAgIH0KPiArCj4gICBkZXZpY2UgPSBnZXRfYmFzZW5hbWUgKG5hbWVfYnVmKTsKPiAg
IGRldm5vZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKG5hbWVfYnVmKTsKPiAgIGRldmljZW5v
ZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKGRldmljZSk7Cj4gCj4gX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlz
dAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
