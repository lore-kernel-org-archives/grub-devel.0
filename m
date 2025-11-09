Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B425DCCFA13
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 02:44:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHvPJ-0003RL-8U; Sat, 08 Nov 2025 21:43:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvPH-0003Qm-AX
 for grub-devel@gnu.org; Sat, 08 Nov 2025 21:43:55 -0500
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvPE-0002G3-Cj
 for grub-devel@gnu.org; Sat, 08 Nov 2025 21:43:54 -0500
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-b710601e659so313419666b.1
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 18:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762656230;
 x=1763261030; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=VCmn4RbUnCALio3l8yT/5Mo0bhLnh5kzKft4Nl4SeSc=;
 b=jDRyUy6gbQeP84Srlxs8dNscIy3t5//2nd0GBcen1rAvU+CGlegPvOYWZvkS5lESHI
 PaicMT1i88qimYmjl/ifI6cLagGnet9Y3x7VeSYRnDwef6HmeOmpMFsEPGmXK7qMsQvd
 PG/srTGtZpb+Cnfjb18gNAjGaoq4XMX3mKJ2kyWvM7xGxSuLYcKm1Wo9iLbkwqCX87e8
 SLBafpSMZNBSJGc1WstOjvbO6/VmyEIfs8huwcQXbFuqcMel290aKpyICg/lXk1LYgzd
 VlDXI+qPn7h7HuQSGZTzQ5UHH5SyGTMor72hrtfsVH2suJlDnai2jGZ2LYyx4CBuiS7E
 AtQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762656230; x=1763261030;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=VCmn4RbUnCALio3l8yT/5Mo0bhLnh5kzKft4Nl4SeSc=;
 b=MgALejuL9A3fzJmwFFHvnlP6jgEg8cR+awAgSJ6zUsXEru8Uq3rxfH6DEJl3ibR3O+
 9+FlwoxcaGcT+7LuHz4monIYa+KAFcG9yX3jY9ZfHP/PpBJv0/OsYT5xdDsFcCU8g8Rf
 U8YH9GsE5qBAQN1dQTi/GDgGy3ftLmCLscd5BAZ+FOI1EogSaNYRPxwVtkntbpB3lNQ4
 G/ZpVt0rEK9Q9ZX7VRPo9R8s9LAzE7WnvC/bucBgH6p8vUo7g1ynPSbJKNUKrwRmKr4t
 T75RUkLK7hgNAhZdGTcXwWhE/wMSOLj/+g0/t+q+FbHqOhWFy58E1dx9d3YEc1MxWlkD
 3Mww==
X-Gm-Message-State: AOJu0YxUGJgqvh8MzH9vjRs4Xw3nxi0GW0rqxm2ktnNTffPDcLMwA9x/
 28CoxFMJpRdxvSiLTMLkMi1T9bZXUDHja4psk/Bk1/iNq/nIsW1uzmBGH5Z6HWPuxg==
X-Gm-Gg: ASbGncuAHsC4tMFfyPUA+0Pu8PcegXew3AWympBVo6sStyIKjPb/Hz23s6XULkpqr6t
 q7UOTAGQhlFDq9WJf2pkt9p3vZmIQJUc301kx0910V1l5/XUvTByhC5WXx7rxx1Zcm3fe7VdzCP
 swSY4UYbVBjSGeZrQ/YUqAwcM0HS+FzbDIfh7mUSdagjvUl7C6nqJhDhNpUIi9Cwm97hJ1GzhwX
 gCT8ta2r+hppIUmrfFD4b27+CI4YshHTl8iH9B5tA3Zg/evmGq5GP1UIzz2pp8Hwe1CscaRXesI
 R+PoS/DMQes9jGZ1An8vbtmap1lbnxDtyw5htIJZ4JX775llEAZTytmv3NSw2p+R+m6Fri4kT56
 ymeCKIgvW3gI0UXfzc+UtLOJdW7BLt3ckZ0BpR3osl9xyp0HgYE6F7qNPwGQNAmShuw0LuycEOE
 +B6Vo3b+VEY+Zzx4ym0FY=
X-Google-Smtp-Source: AGHT+IE0cKpj6Gr3HNI7M93N3KUWmuZs9TviIYOZ1kJYqf3nhB3v/SJxClMtfblrtscktdo5A/m1MA==
X-Received: by 2002:a17:907:2d88:b0:b72:3c8:e33e with SMTP id
 a640c23a62f3a-b72e04c5466mr385688166b.51.1762656229567; 
 Sat, 08 Nov 2025 18:43:49 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bf4fbd8csm693215966b.24.2025.11.08.18.43.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 18:43:49 -0800 (PST)
Date: Sat, 8 Nov 2025 20:43:36 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Andrew Hamilton
 <adhamilt@gmail.com>, lsandova@redhat.com
Subject: Re: [PATCH v4 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20251108204336.7ad8fe9c@crass-HP-ZBook-15-G2>
In-Reply-To: <20251106131611.ydesjw77fzf55gkw@tomti.i.net-space.pl>
References: <20251106040435.146539-1-adhamilt@gmail.com>
 <20251106040435.146539-2-adhamilt@gmail.com>
 <20251106131611.ydesjw77fzf55gkw@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=development@efficientek.com; helo=mail-ej1-x634.google.com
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

T24gVGh1LCA2IE5vdiAyMDI1IDE0OjE2OjExICswMTAwCkRhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cgo+IE9uIFdlZCwgTm92IDA1LCAyMDI1IGF0IDEwOjA0OjI1UE0g
LTA2MDAsIEFuZHJldyBIYW1pbHRvbiB3cm90ZToKPiA+IFNwbGl0IFpGUyBaU1REIHRlc3QgaW50
byBpdHMgb3duIHRlc3Qgc2NyaXB0LiBBZGQgYSBjaGVjawo+ID4gdG8gdGhlIG5ldyB0ZXN0IHNj
cmlwdCB0byBzZWUgaWYgdGhlIHpmcyB1dGlsaXR5IGluc3RhbGxlZAo+ID4gb24gdGhlIGhvc3Qg
c3VwcG9ydHMgInpzdGQiIGNvbXByZXNzaW9uIGJlZm9yZSBydW5uaW5nIHRoZQo+ID4gdGVzdCBh
bmQgc2tpcCAvIGVycm9yLW91dCB0aGUgdGVzdCBpZiBub3QuIEl0IHNlZW1zIGF0IGxlYXN0IHNv
bWUKPiA+IHpmcy1mdXNlIGJpbmFyaWVzIGRvIG5vdCBzdXBwb3J0IHpzdGQgY29tcHJlc3Npb24g
YW5kIHRoZSBjdXJyZW50Cj4gPiB0ZXN0IHdpbGwgZmFpbCBpbiB0aGF0IGNhc2UuIFNwbGl0dGlu
ZyBpbnRvIGEgbmV3IGZpbGUgd2lsbCBhdm9pZAo+ID4gbWFza2luZyBvdGhlciB0ZXN0IGZhaWx1
cmVzIGR1ZSB0byBtaXNzaW5nIHpzdGQgc3VwcG9ydC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBB
bmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KPiA+IC0tLQo+ID4gIC5naXRpZ25v
cmUgICAgICAgICAgICAgfCAgMSArCj4gPiAgTWFrZWZpbGUudXRpbC5kZWYgICAgICB8ICA2ICsr
KysrKwo+ID4gIHRlc3RzL3pmc190ZXN0LmluICAgICAgfCAgMSAtCj4gPiAgdGVzdHMvemZzX3pz
dGRfdGVzdC5pbiB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ID4gIDQgZmls
ZXMgY2hhbmdlZCwgMzcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ID4gIGNyZWF0ZSBt
b2RlIDEwMDY0NCB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluCj4gPgo+ID4gZGlmZiAtLWdpdCBhLy5n
aXRpZ25vcmUgYi8uZ2l0aWdub3JlCj4gPiBpbmRleCA1MjRmMmU2ZDAuLjY3YWQyZDI2ZCAxMDA2
NDQKPiA+IC0tLSBhLy5naXRpZ25vcmUKPiA+ICsrKyBiLy5naXRpZ25vcmUKPiA+IEBAIC0yODMs
MyArMjgzLDQgQEAgd2lkdGhzcGVjLmJpbgo+ID4gIC94ZnNfdGVzdAo+ID4gIC94emNvbXByZXNz
X3Rlc3QKPiA+ICAvemZzX3Rlc3QKPiA+ICsvemZzX3pzdGRfdGVzdAo+ID4gZGlmZiAtLWdpdCBh
L01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUudXRpbC5kZWYKPiA+IGluZGV4IDkxNzIwZTYy
Ny4uN2I5MWMwYjYxIDEwMDY0NAo+ID4gLS0tIGEvTWFrZWZpbGUudXRpbC5kZWYKPiA+ICsrKyBi
L01ha2VmaWxlLnV0aWwuZGVmCj4gPiBAQCAtOTE0LDYgKzkxNCwxMiBAQCBzY3JpcHQgPSB7Cj4g
PiAgICBjb21tb24gPSB0ZXN0cy96ZnNfdGVzdC5pbjsKPiA+ICB9Owo+ID4KPiA+ICtzY3JpcHQg
PSB7Cj4gPiArICB0ZXN0Y2FzZSA9IG5hdGl2ZTsKPiA+ICsgIG5hbWUgPSB6ZnNfenN0ZF90ZXN0
Owo+ID4gKyAgY29tbW9uID0gdGVzdHMvemZzX3pzdGRfdGVzdC5pbjsKPiA+ICt9Owo+ID4gKwo+
ID4gIHNjcmlwdCA9IHsKPiA+ICAgIHRlc3RjYXNlID0gbmF0aXZlOwo+ID4gICAgbmFtZSA9IGNw
aW9fdGVzdDsKPiA+IGRpZmYgLS1naXQgYS90ZXN0cy96ZnNfdGVzdC5pbiBiL3Rlc3RzL3pmc190
ZXN0LmluCj4gPiBpbmRleCAwZDBhNTdmN2QuLjU4Y2MyNWIyMiAxMDA2NDQKPiA+IC0tLSBhL3Rl
c3RzL3pmc190ZXN0LmluCj4gPiArKysgYi90ZXN0cy96ZnNfdGVzdC5pbgo+ID4gQEAgLTE5LDcg
KzE5LDYgQEAgZmkKPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2x6amIKPiA+
ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2d6aXAKPiA+ICAiQGJ1aWxkZGlyQC9n
cnViLWZzLXRlc3RlciIgemZzX3psZQo+ID4gLSJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6
ZnNfenN0ZAo+ID4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfcmFpZHozCj4gPiAg
IkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejIKPiA+ICAiQGJ1aWxkZGlyQC9n
cnViLWZzLXRlc3RlciIgemZzX3JhaWR6Cj4gPiBkaWZmIC0tZ2l0IGEvdGVzdHMvemZzX3pzdGRf
dGVzdC5pbiBiL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4KPiA+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0
Cj4gPiBpbmRleCAwMDAwMDAwMDAuLmZhMTg3YjA2MQo+ID4gLS0tIC9kZXYvbnVsbAo+ID4gKysr
IGIvdGVzdHMvemZzX3pzdGRfdGVzdC5pbgo+ID4gQEAgLTAsMCArMSwzMCBAQAo+ID4gKyMhQEJV
SUxEX1NIRUJBTkdACj4gPiArCj4gPiArc2V0IC1lCj4gPiArCj4gPiAraWYgWyAieCRFVUlEIiA9
ICJ4IiBdIDsgdGhlbgo+ID4gKyAgRVVJRD1gaWQgLXVgCj4gPiArZmkKPiA+ICsKPiA+ICtpZiBb
ICIkRVVJRCIgIT0gMCBdIDsgdGhlbgo+ID4gKyAgIGV4aXQgOTkKPiA+ICtmaQo+ID4gKwo+ID4g
K2lmICEgd2hpY2ggenBvb2wgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCj4gPiArICAgZWNobyAienBv
b2wgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKPiA+ICsgICBleGl0IDk5Cj4gPiAr
ZmkKPiA+ICsKPiA+ICtpZiAhIHdoaWNoIHpmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiA+ICsg
ICBlY2hvICJ6ZnMgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKPiA+ICsgICBleGl0
IDk5Cj4gPiArZmkKPiA+ICsKPiA+ICsjIElmIE9wZW5aRlMgaXMgbm90IGluc3RhbGxlZCAob25s
eSB6ZnMtZnVzZSBmb3IgZXhhbXBsZSkgdGhlbgo+ID4gKyMgcmVwb3J0IGZhaWwgZm9yIFpTVEQg
Y29tcHJlc3Npb24gdGVzdGluZy4KPiA+ICtpZiAhIHpmcyBnZXQgMj4mMSB8IGdyZXAgLUYgImNv
bXByZXNzaW9uIiB8IGdyZXAgLUYgInpzdGQiOyB0aGVuCj4gPiArICAgZWNobyAiemZzIHpzdGQg
Y29tcHJlc3Npb24gbm90IHN1cHBvcnRlZDsgY2Fubm90IHRlc3QgemZzIHpzdGQuIgo+ID4gKyAg
IGV4aXQgOTkKPiAKPiBJIHRoaW5rIHlvdSBzaG91bGQgcmV0dXJuIDc3IGluc3RlYWQgb2YgOTkg
aW4gYWxsIGNhc2VzLi4uCgpUaGUgcmV0dXJuIHZhbHVlcyBzaG91bGQgcmVtYWluIGFzIDk5LCB3
aGljaCByZXByZXNlbnRzIGEgZmFpbHVyZSBvZiBhCnRlc3QgdGhhdCBpcyBub3QgYmVjYXVzZSB0
aGUgYWN0dWFsIHRoaW5nIHdlIHdhbnQgdG8gdGVzdCBmYWlscy4gVGhpcwppbmNsdWRlcyBmYWls
dXJlIHRvIHByb3Blcmx5IHNldHVwIHRoZSBlbnZpcm9ubWVudC4gemZzLWZ1c2UgaXMgbm90CmFk
ZXF1YXRlIHRvIHJ1biB0aGUgdGVzdHMgYW5kIHRoZSBvbmUgcnVubmluZyB0aGUgdGVzdHMgc2hv
dWxkIGJlCm5vdGlmaWVkIG9mIHRoYXQuIEZvciBwcm9wZXIgdGVzdGluZyB0aGUga2VybmVsIG1v
ZHVsZSBzaG91bGQgYmUgdXNlZC4KCkEgcmV0dXJuIG9mIDc3IGluZGljYXRlcyB0aGF0IHRoZSB0
ZXN0IGRvZXMgbm90IGFwcGx5IHRvIHRoZSBHUlVCCmNvbmZpZ3VyYXRpb24sIHdoaWNoIGl0IGRv
ZXMgaW4gdGhpcyBjYXNlLiBJZiBHUlVCIHdlcmUgYnVpbHQgZm9yIGEKdGFyZ2V0IHRoYXQgZG9l
cyBub3Qgc3VwcG9ydCBaRlMsIHRoZW4gYSA3NyB3b3VsZCBiZSBhcHByb3ByaWF0ZS4gQSA3Nwpt
aWdodCBhbHNvIGJlIGFwcHJvcHJpYXRlIGZvciB0ZXN0cyB0aGF0IHRlc3QgZmVhdHVyZXMgdGhh
dCBhcmUKY29uZGl0aW9uYWxseSBjb21waWxlZC4gR1JVQiBjYW4gYmUgY29tcGlsZWQgd2l0aG91
dCBaRlMgc3VwcG9ydCwgYnV0CnRoYXQncyBvbmx5IGZvciB0aGUgdXNlci1zcGFjZSB1dGlsaXRp
ZXMuIFRoZSB0YXJnZXQgemZzIG1vZHVsZSBpcwp1bmNvbmRpdGlvbmFsbHkgYnVpbHQuCgpHbGVu
bgoKPiBPdGhlcndpc2UgcGF0Y2hlcyBMR1RNLiBTbywgeW91IGNhbiBhZGQgbXkgUkIgdG8gYWxs
IG9mIHRoZW0gYWZ0ZXIKPiBmaXhpbmcgdGhlIGlzc3VlIG1lbnRpb25lZCBhYm92ZS4KPiAKPiBE
YW5pZWwKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Xwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
