Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0E29C30653
	for <grub-devel@archiver.kernel.org>; Wed, 26 Jun 2024 10:18:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMPjB-0004XX-Mb; Wed, 26 Jun 2024 06:18:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sMPjA-0004XM-OK
 for grub-devel@gnu.org; Wed, 26 Jun 2024 06:18:12 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sMPj5-000352-Rq
 for grub-devel@gnu.org; Wed, 26 Jun 2024 06:18:12 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-3621ac606e1so280538f8f.1
 for <grub-devel@gnu.org>; Wed, 26 Jun 2024 03:18:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719397084; x=1720001884; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=71q1mT3+2XDOxp0k09bzrdkUIF4gk84i01x6pFnNHPc=;
 b=TaGirSfdT6n7FJGz9zkWMqPfMPXqM7uihZujFko1uZZeYJCSAU5HkYmsOnSu4Jn3ab
 Cu2EEntzGAeUZ5QRIaWJaneMgUiEqnLSOMx2Fn5umANLDoTJqG7En183N/TNpcEMr8ba
 GzFik+ZKczjdLhBw+Tfnk3h7+l5H96JTArRdTDdG1CV6b9HEErn5hi3T78/WOItw2XVc
 sB4ZnRG6E3MxQGXUJm5R3m7B2M22o6BxLYqGMucU5M3Oeflb6tJ7Keft/Fc8cDsNgw/z
 xmrZfrpc4XM7YsR73ch9AHA8DAPnx9rdloDzWr35P5qmjtrLWz9RhC6dBZHIP3E/NJHz
 FdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719397084; x=1720001884;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=71q1mT3+2XDOxp0k09bzrdkUIF4gk84i01x6pFnNHPc=;
 b=MYpkrvelnh5WAjnaSX1JowX76jyiiL0QW35p0OvWAM5r4cXanzkIpEXqOBau0Z0K/9
 3giJhFG58ktQSThC9HxdphkV+ZlEK3m0CBHkGoHp4rNliJeF2rgjIusZnbZ9SBbgQnUG
 YSfJjj8Dldqi/tZ/deZdWAqrwcPk4QhNa0f5D1pXT/OIY9khBvM+HfvAPyaX97CYUOba
 pGY4qtF3mdfjxeXGN9Jw/v/+L/tQhK0VImQfw0VnQGlLIaamiccwhXflaG6RpX/TDaUG
 Ea3GoAC3Zz5vkaxiGcsIvMZmZW5VyiXEDgIWYMswNzNLtgcVffOaLoSv8YVwIcX5+wEn
 VbEg==
X-Gm-Message-State: AOJu0YyljN6x2vfGg++WS+xl3ewvjKC35XKfQ3gRiGKuNdVG04hsANpx
 LoZN1HBpDDrrC3zkTjt1ZxgIQGVctruHf1/QkGjCAMWV8NGpkmVM41b+VE75pYXeh+uMV2BOjNL
 Z
X-Google-Smtp-Source: AGHT+IGlyhhDZ9Yzf/k5LTuhf0Ba7qt3ZNRZMdQq2MofL+R6W+hAf3FjpRvMGmRXTrsrtxmgXl3Vww==
X-Received: by 2002:a05:6000:110d:b0:363:d234:c790 with SMTP id
 ffacd0b85a97d-366e332e1eemr9938032f8f.29.1719397083837; 
 Wed, 26 Jun 2024 03:18:03 -0700 (PDT)
Received: from localhost (36-229-177-120.dynamic-ip.hinet.net.
 [36.229.177.120]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-706a7045f3esm1190426b3a.178.2024.06.26.03.18.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Jun 2024 03:18:03 -0700 (PDT)
Date: Wed, 26 Jun 2024 18:17:54 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3 1/6] ieee1275/powerpc: implements fibre channel
 discovery for ofpathname
Message-ID: <dzclxon2ihrae47uibfcf6att6flyzp3ho7ybfa4nn3gqcapwk@aszekd5ggyw5>
References: <20240606123727.38614-1-avnish@linux.ibm.com>
 <20240606123727.38614-2-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240606123727.38614-2-avnish@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::435;
 envelope-from=mchang@suse.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, daniel.kiper@oracle.com,
 brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Avnish Chouhan <avnish@linux.ibm.com>, Diego Domingos <diegodo@br.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdW4gMDYsIDIwMjQgYXQgMDY6MDc6MjJQTSBHTVQsIEF2bmlzaCBDaG91aGFuIHdy
b3RlOgo+IGdydWItb2ZwYXRobmFtZSBkb2Vzbid0IHdvcmsgd2l0aCBmaWJyZSBjaGFubmVsIGJl
Y2F1c2UgdGhlcmUgaXMgbm8KPiBmdW5jdGlvbiBjdXJyZW50bHkgaW1wbGVtZW50ZWQgZm9yIGl0
Lgo+IFRoaXMgcGF0Y2ggZW5hYmxlcyBpdCBieSBwcml2aWRpbmcgYSBmdW5jdGlvbiB0aGF0IGxv
b2tzIGZvciB0aGUgcG9ydAo+IG5hbWUsIGJ1aWxkaW5nIHRoZSBlbnRpcmUgcGF0aCBmb3IgT0Yg
ZGV2aWNlcy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEaWVnbyBEb21pbmdvcyA8ZGllZ29kb0Bici5p
Ym0uY29tPgo+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJt
LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jIHwgNDkgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA0
OSBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9v
ZnBhdGguYyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+IGluZGV4IGE2MTUzZDM1
OTU0Li4wZjVkNTRlOWYyZCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2Zw
YXRoLmMKPiArKysgYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPiBAQCAtMzUwLDYg
KzM1MCwzOCBAQCBvZl9wYXRoX29mX2lkZShjb25zdCBjaGFyICpzeXNfZGV2bmFtZSBfX2F0dHJp
YnV0ZV9fKCh1bnVzZWQpKSwgY29uc3QgY2hhciAqZGV2aQo+ICAgIHJldHVybiByZXQ7Cj4gIH0K
PiAgCj4gKwo+ICtzdGF0aWMgdm9pZAo+ICtvZl9mY19wb3J0X25hbWUgKGNvbnN0IGNoYXIgKnBh
dGgsIGNvbnN0IGNoYXIgKnN1YnBhdGgsIGNoYXIgKnBvcnRfbmFtZSkKPiArewo+ICsgIGNoYXIg
KmJuYW1lLCAqYmFzZXBhdGgsICpwOwo+ICsgIGludCBmZDsKPiArCj4gKyAgYm5hbWUgPSB4bWFs
bG9jIChzaXplb2YgKGNoYXIpICogMTUwKTsKCldoeSBub3QgYGNoYXIgYm5hbWVbMTUwXWAgZm9y
IHNpbXBsaWN0eSA/IElzIHRoZXJlIGFueSByZWFzb24gYmVoaW5kIHRoZSBtYWdpYyBudW1iZXIK
MTUwPwoKPiArICBiYXNlcGF0aCA9IHhtYWxsb2MgKHN0cmxlbiAocGF0aCkpOwo+ICsKPiArICAv
KiBHZW5lcmF0ZSB0aGUgcGF0aCB0byBnZXQgcG9ydCBuYW1lIGluZm9ybWF0aW9uIGZyb20gdGhl
IGRyaXZlICovCj4gKyAgc3RybmNweSAoYmFzZXBhdGgsIHBhdGgsIHN1YnBhdGgtcGF0aCk7Cj4g
KyAgYmFzZXBhdGhbc3VicGF0aC1wYXRoIC0gMV0gPSAnXDAnOwoKSSB0aGluayBpdCBjYW4gYmUg
cmVwbGFjZWQgYnkgYHN0cm5kdXAoKWAgZm9yIHNpbXBsaWNpdHkuICAKCj4gKyAgcCA9IGdldF9i
YXNlbmFtZSAoYmFzZXBhdGgpOwo+ICsgIHNucHJpbnRmIChibmFtZSwgc2l6ZW9mIChjaGFyKSAq
IDE1MCwgIiVzL2ZjX3RyYW5zcG9ydC8lcy9wb3J0X25hbWUiLCBiYXNlcGF0aCwgcCk7Cj4gKwo+
ICsgIC8qIFJlYWQgdGhlIGluZm9ybWF0aW9uIGZyb20gdGhlIHBvcnQgbmFtZSAqLwo+ICsgIGZk
ID0gb3BlbiAoYm5hbWUsIE9fUkRPTkxZKTsKPiArICBpZiAoZmQgPCAwKQo+ICsgICAgZ3J1Yl91
dGlsX2Vycm9yIChfKCJjYW5ub3Qgb3BlbiBgJXMnOiAlcyIpLCBibmFtZSwgc3RyZXJyb3IgKGVy
cm5vKSk7Cj4gKwo+ICsgIGlmIChyZWFkIChmZCwgcG9ydF9uYW1lLCBzaXplb2YgKGNoYXIpICox
OSkgPCAwKQo+ICsgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3QgcmVhZCBgJXMnOiAlcyIp
LCBibmFtZSwgc3RyZXJyb3IgKGVycm5vKSk7CgpUaGUgY2FsbGVyIGhhcyB0aGUgcG9ydF9uYW1l
J3Mgc2l6ZSBzZXQgdG8gYHNpemVvZiAoY2hhcikgKiAxN2AsIHRoZQpyZWFkKCkgbWF5IHJlYWxs
eSBiZSBvdmVycmVhZGluZywgYW5kIG92ZXJmbG93aW5nIHBvcnRfbmFtZS4KCk1vcmVvdmVyIHRo
ZSBmdW5jdGlvbiBkaWRuJ3QgaGF2ZSBhIHdheSB0byBjaGVjayB0byBzaXplIG9mIHBvcnRfbmFt
ZS4KCj4gKwo+ICsgIHNzY2FuZiAocG9ydF9uYW1lLCAiMHglcyIsIHBvcnRfbmFtZSk7Cj4gKwo+
ICsgIGNsb3NlIChmZCk7Cj4gKwo+ICsgIGZyZWUgKGJuYW1lKTsKPiArICBmcmVlIChiYXNlcGF0
aCk7Cj4gK30KPiArCj4gICNpZmRlZiBfX3NwYXJjX18KPiAgc3RhdGljIGNoYXIgKgo+ICBvZl9w
YXRoX29mX252bWUoY29uc3QgY2hhciAqc3lzX2Rldm5hbWUgX19hdHRyaWJ1dGVfXygodW51c2Vk
KSksCj4gQEAgLTU3Nyw2ICs2MDksMTYgQEAgb2ZfcGF0aF9vZl9zY3NpKGNvbnN0IGNoYXIgKnN5
c19kZXZuYW1lIF9fYXR0cmlidXRlX18oKHVudXNlZCkpLCBjb25zdCBjaGFyICpkZXYKPiAgICBk
aWdpdF9zdHJpbmcgPSB0cmFpbGluZ19kaWdpdHMgKGRldmljZSk7Cj4gICAgaWYgKHN0cm5jbXAg
KG9mX3BhdGgsICIvdmRldmljZS8iLCBzaXplb2YgKCIvdmRldmljZS8iKSAtIDEpID09IDApCj4g
ICAgICB7Cj4gKyAgICAgIGlmIChzdHJzdHIgKG9mX3BhdGgsICJ2ZmMtY2xpZW50IikpCj4gKyAg
ICAgICAgewo+ICsJICAgY2hhciAqIHBvcnRfbmFtZSA9IHhtYWxsb2MgKHNpemVvZiAoY2hhcikg
KiAxNyk7CgpBZ2FpbiB3aHkgbm90IGBjaGFyIHBvcnRfbmFtZVsxN11gID8gQW5kIGxhY2tpbmcg
b2YgZGVzY3JpcHRpb24gZm9yCm1hZ2ljIG51bWJlciAxNy4KCj4gKwkgICBvZl9mY19wb3J0X25h
bWUgKHN5c2ZzX3BhdGgsIHAsIHBvcnRfbmFtZSk7CgpQbGVhc2UgYWRkIGFuIGFyZ3VtZW50LCBw
b3J0X25hbWVfc2l6ZSwgZm9yIGJvdW5kYXJ5IGNoZWNraW5nIGluCm9mX2ZjX3BvcnRfbmFtZSgp
LiAKCj4gKwo+ICsgICAgICAgICAgc25wcmludGYgKGRpc2ssIHNpemVvZiAoZGlzayksICIvJXNA
JXMiLCBkaXNrX25hbWUsIHBvcnRfbmFtZSk7Cj4gKwkgICBmcmVlIChwb3J0X25hbWUpOwo+ICsg
ICAgICAgIH0KPiArICAgICAgZWxzZQo+ICsgICAgICAgIHsKPiAgICAgICAgdW5zaWduZWQgbG9u
ZyBpZCA9IDB4ODAwMCB8ICh0Z3QgPDwgOCkgfCAoYnVzIDw8IDUpIHwgbHVuOwo+ICAgICAgICBp
ZiAoKmRpZ2l0X3N0cmluZyA9PSAnXDAnKQo+ICAJewo+IEBAIC01OTAsNiArNjMyLDEzIEBAIG9m
X3BhdGhfb2Zfc2NzaShjb25zdCBjaGFyICpzeXNfZGV2bmFtZSBfX2F0dHJpYnV0ZV9fKCh1bnVz
ZWQpKSwgY29uc3QgY2hhciAqZGV2Cj4gIAkgIHNucHJpbnRmKGRpc2ssIHNpemVvZiAoZGlzayks
Cj4gIAkJICAgIi8lc0AlMDRseDAwMDAwMDAwMDAwMDolYyIsIGRpc2tfbmFtZSwgaWQsICdhJyAr
IChwYXJ0IC0gMSkpOwo+ICAJfQo+ICsJfQo+ICsgICAgfSBlbHNlIGlmIChzdHJzdHIgKG9mX3Bh
dGgsICJmaWJyZS1jaGFubmVsIikgfHwgKHN0cnN0ciAob2ZfcGF0aCwgInZmYy1jbGllbnQiKSkp
ewo+ICsgICAgICAgIGNoYXIgKiBwb3J0X25hbWUgPSB4bWFsbG9jIChzaXplb2YgKGNoYXIpICog
MTcpOwo+ICsgICAgICAgIG9mX2ZjX3BvcnRfbmFtZSAoc3lzZnNfcGF0aCwgcCwgcG9ydF9uYW1l
KTsKPiArCj4gKwkgc25wcmludGYgKGRpc2ssIHNpemVvZiAoZGlzayksICIvJXNAJXMiLCBkaXNr
X25hbWUsIHBvcnRfbmFtZSk7Cj4gKwkgZnJlZSAocG9ydF9uYW1lKTsKCkRpdHRvLgoKVGhhbmtz
LApNaWNoYWVsCgoKPiAgICAgIH0KPiAgICBlbHNlCj4gICAgICB7Cj4gCj4gX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcg
bGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
