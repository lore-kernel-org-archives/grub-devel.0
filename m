Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4F58CCD183
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 03:05:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8VLd-0005fR-CO; Mon, 13 Oct 2025 23:05:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8VLb-0005f9-PP
 for grub-devel@gnu.org; Mon, 13 Oct 2025 23:05:11 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8VLZ-0003IX-2N
 for grub-devel@gnu.org; Mon, 13 Oct 2025 23:05:11 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3ee12807d97so3280171f8f.0
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 20:05:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760411104; x=1761015904; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=csJens7fIUVcL9CLWzUWQaKm+0bN7Mym3ajlWrKlW/M=;
 b=KA6utd3M6XGuHeS6+5xxazl600NnkHtjoL16KYqT5oFkMe0CCRQtsaYhgU5o/xs/Lp
 GTh/Nza0ZxeZKBdTxSUUl9r4SMOqwrMEXLbSUUe8ydYexvnDRcC4UWFKehY5zhQr9Qiz
 YraV7825n0bDvuxksY5R0V6YduqMIOQLRln+gnb/N/i83LdZFLM63e9O4hFLv2tiVMIA
 x7GrJCwAWqIog69NZueD/Tf8vRVAKI16pj9JSMg3c75r/Ai9uxViDqBuSjmN/Ejq4NbR
 0tJ/s5UXsMHXpWoa+NZSUWpNczhYmwudKfnP9qHzF3Eh6M6fh0ncFR+kpheUjAqNQTbf
 KiWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760411104; x=1761015904;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=csJens7fIUVcL9CLWzUWQaKm+0bN7Mym3ajlWrKlW/M=;
 b=Hbw4hFBA4eIyDW5cdxVHOR3Ti/ATP8Y9RAYEBDkKM/wQEQnk7Snqv9cx4D3abQmj6b
 OvhCccebK1FVShnOuyCFecrTGg52LXAlX/Hxbwt8GOGNEuB5yueWrE+3Gk4j3DEf14LW
 wE4bViVOfMTWzxWR7oSAaA/oDlJ9XjyshsVfr4nzQmelEUTHNT0MMTMSarU4707PpEdS
 +nY80fsfHZXfbUi69rOfxF2FwdwQGJgJxzVJ1zoILbf2eOcLKlPnMfcXOV139TGLfa3Y
 vuxWleYaVOzXu434BG217klk4Buk/jOviSBt9aaVVzfhnQOUK7Q6iaD8WSC5u0L9edxY
 fLrg==
X-Gm-Message-State: AOJu0Yy1Er/nFOB2mS9V/QBKWIXlydCyLFJFCge6cLHNjPc+7jr/hXx2
 ZweifK+DJbtrZ8gCA6hdVxpZXeo3MXyWBPhVjSOfEuAOLnYWvIvdGxkxKaCQCxHOmnA=
X-Gm-Gg: ASbGnctwnqDheTRmtoRsSjK3QZ7dOVjsQkHVk3VFMcQ1J13HdGrFtP4sjJXh3xH7QtK
 Glo9bNLvyW8IpZuRI1l+9kXYh7o22Mz8ZlU5irg3f3h+vluXf6BmtqRkJgtw19+IwTnF2kBuNhL
 ryyC7Er3DaOhRAx3x32JZyhf7fCL0l7qHDXaxSWIDIIJq70Uxd3pa/IwXJNa3Qd8i2Ukt7DQ7sW
 J/Xh39CA/wejfpUSysEhZNnyYN+GYlMHei0jdVzh925CSyCppmm5fk583v4LAsABLuMMVBdek0O
 d/0nN9J9Q0vqW5BXZIYzeWfNKJvZ7Xdx8Dbz9zRo/27Hl76lCPSPRdE/Fa8RY7kCwxUY4iyfMjG
 B5J9/uPhvkuCTRlu9/Q7yzBPMVmCG0iLR47FqryrB36xFGQLzG9GZgBDUi0qLzvZ8mUGQRWvt
X-Google-Smtp-Source: AGHT+IF5H7XHo/rXRWO8ajGOXUBjMxOn3OteCY5hqgX72nBfFagSSUOPmeDwZvie4oql4e35LGywsA==
X-Received: by 2002:a05:6000:2dc5:b0:3ec:1b42:1f8d with SMTP id
 ffacd0b85a97d-4266e7cdc81mr13965701f8f.10.1760411104424; 
 Mon, 13 Oct 2025 20:05:04 -0700 (PDT)
Received: from GaryLaptop (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-b678df952cbsm10500651a12.45.2025.10.13.20.05.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 20:05:03 -0700 (PDT)
Date: Tue, 14 Oct 2025 11:04:59 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 13/13] kern/misc: Implement faster grub_memcpy() for
 aligned buffers
Message-ID: <lte6eumhzvjd3whylwoxgyxgnlhyijc4yetmpsywlxdcpokcyo@lmkhscfhyb75>
References: <20250902071805.2584-1-glin@suse.com>
 <20250902071805.2584-14-glin@suse.com>
 <20251013151733.y475hsqzgcosyw63@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013151733.y475hsqzgcosyw63@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDU6MTc6MzNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IFdoZW4geW91IGZpeCBtaW5vciBpc3N1ZXMgZm9yIGVhcmxpZXIgcGF0Y2hlcyB0aGVu
IHlvdSBjYW4gYWRkIG15IFJCIHRvCj4gYWxsIG9mIHRoZW0gZXhjZXB0IHRoaXMgb25lLi4uCj4g
ClRoYW5rcyEKCj4gT24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMDM6MTg6MDVQTSArMDgwMCwgR2Fy
eSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBXaGVuIGJvdGggImRlc3QiIGFuZCAic3Jj
IiBhcmUgYWxpZ25lZCwgY29weWluZyB0aGUgZGF0YSBpbiBjaHVua3MKPiA+ICh1bnNpZ25lZCBs
b25nKSBpcyBtb3JlIGVmZmljaWVudCB0aGFuIGEgYnl0ZS1ieS1ieXRlIGNvcHkuCj4gPgo+ID4g
QWxzbyB0d2VhayAnX19hZWFiaV9tZW1jcHkoKScsICdfX2FlYWJpX21lbWNweTQoKScsIGFuZAo+
ID4gJ19fYWVhYmlfbWVtY3B5OCgpJywgc2luY2UgJ2dydWJfbWVtY3B5KCknIGlzIG5vdCBpbmxp
bmUgYW55bW9yZS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMgfCAgOCArKysrLS0t
LQo+ID4gIGdydWItY29yZS9rZXJuL21pc2MuYyAgICAgICAgfCAzMCArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysKPiA+ICBpbmNsdWRlL2dydWIvbWlzYy5oICAgICAgICAgIHwgIDggKy0t
LS0tLS0KPiA+ICAzIGZpbGVzIGNoYW5nZWQsIDM1IGluc2VydGlvbnMoKyksIDExIGRlbGV0aW9u
cygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIGIv
Z3J1Yi1jb3JlL2tlcm4vY29tcGlsZXItcnQuYwo+ID4gaW5kZXggZWRhNjg5YTBjLi44ZjM4NjVl
OTUgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jCj4gPiArKysg
Yi9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jCj4gPiBAQCAtMjQsNyArMjQsNyBAQAo+ID4g
IHZvaWQgKiBHUlVCX0JVSUxUSU5fQVRUUgo+ID4gIG1lbWNweSAodm9pZCAqZGVzdCwgY29uc3Qg
dm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQo+ID4gIHsKPiA+IC0JcmV0dXJuIGdydWJfbWVtbW92
ZSAoZGVzdCwgc3JjLCBuKTsKPiA+ICsJcmV0dXJuIGdydWJfbWVtY3B5IChkZXN0LCBzcmMsIG4p
Owo+ID4gIH0KPiA+ICB2b2lkICogR1JVQl9CVUlMVElOX0FUVFIKPiA+ICBtZW1tb3ZlICh2b2lk
ICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCj4gPiBAQCAtMzcyLDExICsz
NzIsMTEgQEAgZ3J1Yl9pbnQzMl90Cj4gPiAgX19hZWFiaV9pZGl2IChncnViX2ludDMyX3QgYSwg
Z3J1Yl9pbnQzMl90IGIpCj4gPiAgICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJfX2RpdnNpMyIp
KSk7Cj4gPiAgdm9pZCAqX19hZWFiaV9tZW1jcHkgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNy
YywgZ3J1Yl9zaXplX3QgbikKPiA+IC0gIF9fYXR0cmlidXRlX18gKChhbGlhcyAoImdydWJfbWVt
Y3B5IikpKTsKPiA+ICsgIF9fYXR0cmlidXRlX18gKChhbGlhcyAoIm1lbWNweSIpKSk7Cj4gPiAg
dm9pZCAqX19hZWFiaV9tZW1jcHk0ICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJf
c2l6ZV90IG4pCj4gPiAtICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJncnViX21lbWNweSIpKSk7
Cj4gPiArICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJtZW1jcHkiKSkpOwo+ID4gIHZvaWQgKl9f
YWVhYmlfbWVtY3B5OCAodm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBu
KQo+ID4gLSAgX19hdHRyaWJ1dGVfXyAoKGFsaWFzICgiZ3J1Yl9tZW1jcHkiKSkpOwo+ID4gKyAg
X19hdHRyaWJ1dGVfXyAoKGFsaWFzICgibWVtY3B5IikpKTsKPiA+ICB2b2lkICpfX2FlYWJpX21l
bXNldCAodm9pZCAqcywgaW50IGMsIGdydWJfc2l6ZV90IG4pCj4gPiAgICBfX2F0dHJpYnV0ZV9f
ICgoYWxpYXMgKCJtZW1zZXQiKSkpOwo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vy
bi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKPiA+IGluZGV4IDJiNzkyMjM5My4uMDE2
OTMyNTgzIDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gPiArKysgYi9n
cnViLWNvcmUva2Vybi9taXNjLmMKPiA+IEBAIC05OSw2ICs5OSwzNiBAQCBncnViX21lbW1vdmUg
KHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKPiA+ICAgIHJldHVy
biBkZXN0Owo+ID4gIH0KPiA+Cj4gPiArc3RhdGljIHZvaWQgKgo+ID4gK19fbWVtY3B5X2FsaWdu
ZWQgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKPiA+ICt7Cj4g
PiArICB1bnNpZ25lZCBsb25nICpkdyA9ICh1bnNpZ25lZCBsb25nICopIGRlc3Q7Cj4gPiArICBj
b25zdCB1bnNpZ25lZCBsb25nICpzdyA9IChjb25zdCB1bnNpZ25lZCBsb25nICopIHNyYzsKPiAK
PiBJIHRoaW5rIHlvdSBzaG91bGQgdXNlIGdydWJfYWRkcl90IGluc3RlYWQgb2YgdW5zaWduZWQg
bG9uZyBoZXJlLgo+IApXaWxsIGZpeCBpdCBpbiB2NS4KCj4gPiArICBncnViX3VpbnQ4X3QgKmQ7
Cj4gPiArICBjb25zdCBncnViX3VpbnQ4X3QgKnM7Cj4gPiArCj4gPiArICBmb3IgKDsgbiA+PSBz
aXplb2YgKHVuc2lnbmVkIGxvbmcpOyBuIC09IHNpemVvZiAodW5zaWduZWQgbG9uZykpCj4gCj4g
RGl0dG8uLi4KPiAKPiA+ICsgICAgKmR3KysgPSAqc3crKzsKPiA+ICsKPiA+ICsgIGQgPSAoZ3J1
Yl91aW50OF90ICopIGR3Owo+ID4gKyAgcyA9IChjb25zdCBncnViX3VpbnQ4X3QgKikgc3c7Cj4g
PiArICBmb3IgKDsgbiA+IDA7IG4tLSkKPiA+ICsgICAgKmQrKyA9ICpzKys7Cj4gPiArCj4gPiAr
ICByZXR1cm4gZGVzdDsKPiA+ICt9Cj4gPiArCj4gPiArdm9pZCAqCj4gPiArZ3J1Yl9tZW1jcHkg
KHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKPiA+ICt7Cj4gCj4g
SSB0aGluayBpdCBkb2VzIG5vdCBtYWtlIHNlbnNlIHRvIGNhbGwgX19tZW1jcHlfYWxpZ25lZCgp
IGZvciBuIHNtYWxsZXIKPiB0aGFuIGF0IGxlYXN0IHNpemVvZihncnViX2FkZHJfdCkuCj4gClJp
Z2h0LiBJJ2xsIGZpeCBpdCBpbiB2NS4KCj4gPiArICAvKiBDaGVjayBpZiAnZGVzdCcgYW5kICdz
cmMnIGFyZSBhbGlnbmVkICovCj4gPiArICBpZiAoKChncnViX2FkZHJfdCkgZGVzdCAmIChzaXpl
b2YgKHVuc2lnbmVkIGxvbmcpIC0gMSkpID09IDAgJiYKPiA+ICsgICAgICAoKGdydWJfYWRkcl90
KSBzcmMgJiAoc2l6ZW9mICh1bnNpZ25lZCBsb25nKSAtIDEpKSA9PSAwKQo+ID4gKyAgICByZXR1
cm4gX19tZW1jcHlfYWxpZ25lZCAoZGVzdCwgc3JjLCBuKTsKPiAKPiBJIHRoaW5rIHRoZXJlIGlz
IGEgcGxhY2UgZm9yIGZ1cnRoZXIgb3B0aW1pemF0aW9uLiBJIGNhbiBpbWFnaW5lIHRoYXQgaWYK
PiB0aGVyZSBpcyB0aGUgc2FtZSBvZmZzZXQgeCBmb3Igc3JjIGFuZCBkZXN0IGZyb20gYWxpZ25l
ZCBhZGRyZXNzZXMgdGhlbgo+IHdlIGNhbiBjb3B5IGRhdGEgaW4gYnl0ZXMgdXAgdG8gYWxpZ25l
ZCBhZGRyZXNzZXMgdGhhbiBzd2l0Y2ggdG8KPiBzaXplb2YoZ3J1Yl9hZGRyX3QpIGNvcHkgYW5k
IGZpbmFsbHksIGlmIG5lZWRlZCwgY29weSBkYXRhIGluIGJ5dGVzIHVwCj4gdG8gdGhlIGVuZC4K
PiAKPiBUaGVyZSBpcyBhbHNvIHRoaXJkIGNhc2Ugd2hlbiBzcmMgYW5kIGRlc3Qgb2Zmc2V0cyBh
cmUgZGlmZmVyZW50LiBUaGVuCj4gcHJvYmFibHkgaXQgd291bGQgbWFrZSBzZW5zZSB0byBtYWtl
IHVuYWxpZ25lZCByZWFkcyBhbmQgYWxpZ25lZCB3cml0ZXMKPiAodGhpcyBjYW4gYmUgc3Ryb25n
bHkgZGVwZW5kZWQgb24gdGFyZ2V0cykuIEhvd2V2ZXIsIEkgYW0gbm90IHN1cmUgaG93Cj4gdGhp
cyB3b3VsZCBwYXkgb2ZmIGJlY2F1c2UgaXQgd2lsbCBtYWtlIGNvZGUgbW9yZSBjb21wbGljYXRl
ZC4gVGhvdWdoIGlmCj4geW91IGFyZSBpbnRlcmVzdGVkIGluIGRvaW5nIHRoaXMgdGhlbiBJIHN1
cHBvc2UgeW91IHNob3VsZCB0YWtlIGEgbG9vawo+IGF0IGZ1bmN0aW9ucyBmb3IgdW5hbGlnbmVk
IGFjY2Vzc2VzIGluIGluY2x1ZGUvZ3J1Yi90eXBlcy5oLgo+IApJIGFjdHVhbGx5IHRyaWVkIHRv
IGltaXRhdGUgbWVtY3B5KCkgaW4gZ2xpYmMgYnV0IGZvdW5kIGl0J3MgY29tcGxleCB0bwptYWlu
dGFpbi4gU2luY2UgX19tZW1jcHlfYWxpZ25lZCgpIGFscmVhZHkgYnJpbmdzIHNvbWUgbm90aWNl
YWJsZQppbXByb3ZlbWVudHMsIEkgZGVjaWRlZCB0byBrZWVwIGl0IHNpbXBsZSwgYXMgbGVhc3Qg
Zm9yIHRoaXMgcGF0Y2ggc2V0LgoKR2FyeSBMaW4KCj4gPiArICByZXR1cm4gZ3J1Yl9tZW1tb3Zl
IChkZXN0LCBzcmMsIG4pOwo+ID4gK30KPiAKPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
