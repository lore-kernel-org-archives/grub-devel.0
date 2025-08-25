Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70160C8303F
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 19:22:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqckV-00031x-5O; Mon, 25 Aug 2025 15:21:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqckP-00031C-8s
 for grub-devel@gnu.org; Mon, 25 Aug 2025 15:20:53 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqck8-0002xB-NF
 for grub-devel@gnu.org; Mon, 25 Aug 2025 15:20:51 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-afe9f6caf9eso30106866b.3
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 12:20:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756149630; x=1756754430; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gOYTPsQqcc/Rwkzg55MGDXMao7z+wCs+cQbhJd72xjw=;
 b=fiN6bDLvmuxMt7Z2gG52SFOUGchHs9FiZ1Vz0oEHAVajqT27UplJC/8xe4ZhsR+lsq
 psSWTjTp1v6L1eSgzocIzXRxELjpb4nAW8KJITfgUL6C4NS5G8jAsVmRMsSF1xdwEyc0
 Sm5dr+LOPq0RE2Qkcp60tpa+yC+OL2AaTJmIbIx6nzPu+FfFMlQq7lvGekn/K0X0o4tm
 jlyjtzXxp2jgeHe5xlIbGaPZgSJp65C5F5dxcrkQBjt5ekoQ5nQPWAvYaMgKBBeGxSdT
 O0HsYp9+OB1V7JITe9TsIeO0JupyLABotgsgx2WRpuNa3ay6UL56jKibDRWVYYCcTqbx
 2cqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756149630; x=1756754430;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=gOYTPsQqcc/Rwkzg55MGDXMao7z+wCs+cQbhJd72xjw=;
 b=c+L7OkvT6iCNVSduvxPjRTlPjH+2had+gmcSDZTeq2velcrjg7khHiJV/60sRLcJmP
 /+Zf3S5jlZXcOUf7n3+jZyPOFHXc3GwsQOeroboGAC5H43Mtg4jTNkT9m/dOV/sJTFsW
 73Z1CqbZZlmtSSgJDeNiJuuiLmr+cPs6zuTSv9azJ4heNftBss9NzDLKpHo/EtZUGzsy
 RahB8ERjaB31a8u6T6PlR7n2R16AliGx6LNyxMU44W5NU3MEvPBQYIpeJ/X0l86qyqsS
 KM9EnXPUS+2BN+PcRd5LCRPlpBmOGdgIOgbydmozVupvgBsJUIETudI0w4Jb/uTehjxh
 IZ5Q==
X-Gm-Message-State: AOJu0Ywkye9K3nM09Hb9CS8C6rsM+Nq8Sagwbd3hvw5su1Gz9ExRb7RO
 1XA5ufaGudvWSW17orfUHMEydPy6gKo+CQyw4/srVnZsSppNyrbUqE3XJFgikn1gyZsGbbDaJxa
 gs7tq0eTSqMwY5T5FwJS87MpcaYeli9A=
X-Gm-Gg: ASbGncv0aNjTX2k0mMIO+kp1/+tX5Hs44Rd9tHp15XHGGqYUd+/zrygvpecq/TpWusX
 NdCn1tSJY8N4UFlTNnfY0iFbhbIAhmeaPKDhNI/IYrHkIBDgO9cPt1EuF+zwELARy2qMxoeTZxv
 5AFCNWmQk6JdEuZIt5wkOClmCxWbBk3ts5nPScUGIS3QxIHaOPY0gb0+xKU/dVQ2A3VfIeenz8J
 xiynX0=
X-Google-Smtp-Source: AGHT+IHhsDYdUjgfER1cfhqtFiJNokvxMdQBMRCZIhcz0JzIIKMxuQH9u1FYUHWiYLq32PD+KGckYTls+3SagwH0T4g=
X-Received: by 2002:a17:907:d88:b0:afe:23f6:b3b3 with SMTP id
 a640c23a62f3a-afe295cc513mr1370935466b.39.1756149630038; Mon, 25 Aug 2025
 12:20:30 -0700 (PDT)
MIME-Version: 1.0
References: <20250418145400.55884-1-adhamilt@gmail.com>
 <20250418145400.55884-3-adhamilt@gmail.com>
 <aKyeabEu21BAN+/e@tomti.i.net-space.pl>
In-Reply-To: <aKyeabEu21BAN+/e@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 25 Aug 2025 14:20:18 -0500
X-Gm-Features: Ac12FXwVW8nDGrvZ6Wl3k1pHv0TDhYfepO6y-zUCAVNFy4WjzWW3N_a9xC_WUTM
Message-ID: <CA+04=DY-dc4oOVu4r0OKoQpj1NAUUKMCAF=+fen4gDB-6Teo_A@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] date_unit_test: test dates outside of 32-bit unix
 range
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, masayuki.moriyama@miraclelinux.com, 
 andrea.biardi@viavisolutions.com, Vladimir Serbinenko <phcoder@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

PiA+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX3NlYyA9PSBkdC5zZWNvbmQsICJ0aW1lICVk
IGJhZCBzZWNvbmQ6ICVkIHZzICVkIiwgdiwKPiA+ICsgIGdydWJfZGF0ZXRpbWUydW5peHRpbWUg
KCZkdCwgJmJhY2spOwo+ID4gKwo+ID4gKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fc2VjID09
IGR0LnNlY29uZCwgInRpbWUgJWxsZCBiYWQgc2Vjb25kOiAlZCB2cyAlZCIsIChsb25nIGxvbmcp
diwKPgo+IE1pc3Npbmcgc3BhY2UgYmVmb3JlICJ2Ii4uLgpBZ3JlZWQsIHdpbGwgZml4IGluIHY0
LgoKPiA+ICAgICAgICAgICAgICAgICAgIGctPnRtX3NlYywgZHQuc2Vjb25kKTsKPiA+IC0gIGdy
dWJfdGVzdF9hc3NlcnQgKGctPnRtX21pbiA9PSBkdC5taW51dGUsICJ0aW1lICVkIGJhZCBtaW51
dGU6ICVkIHZzICVkIiwgdiwKPiA+ICsgIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21pbiA9PSBk
dC5taW51dGUsICJ0aW1lICVsbGQgYmFkIG1pbnV0ZTogJWQgdnMgJWQiLCAobG9uZyBsb25nKXYs
Cj4KPiBEaXR0by4uLiBIZXJlIGFuZCBiZWxvdy4uLgpBZ3JlZWQsIHdpbGwgZml4IGluIHY0LgoK
PiA+IC0gIGdydWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwgKzEsIC0yMTMzMTU2MjU1LCBH
UlVCX0lOVDMyX01JTiwKPiA+ICsgIGdydWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwgKzEs
IDk3ODIyNDU1MiwgLTIxMzMxNTYyNTUsIC0yMTEwMDk0MzIxLCBHUlVCX0lOVDMyX01JTiwKPiA+
ICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0lOVDMyX01BWCB9Owo+ID4gKyAgZ3J1Yl9p
bnQ2NF90IHRlc3RzNjRbXSA9IHsgNTc3NDk2NTIwMExMLCA0MTA4NzAwNzI1TEwsIC01MDI5MTc5
NzkyTEwgfTsKPgo+IEl0IHdvdWxkIGJlIG5pY2UgdG8ga25vdyBob3cgdGhlc2UgdmFsdWVzIHdl
cmUgY2hvc2VuLi4uCkFncmVlZCwgSSB3aWxsIGludmVzdGlnYXRlIGFuZCBhZGQgYXBwcm9wcmlh
dGUgY29tbWVudGFyeSBpbiB2NC4KCj4gPiArICAgICAgZm9yIChpID0gMDsgaSA8IEFSUkFZX1NJ
WkUgKHRlc3RzNjQpOyBpKyspCj4gPiArICAgICAgICBkYXRlX3Rlc3QgKHRlc3RzNjRbaV0pOwo+
ID4gKyAgICAgIGZvciAoaSA9IDA7IGkgPCAxMDAwMDAwMDsgaSsrKQo+ID4gKyAgICAgICAgewo+
ID4gKyAgICAgICAgICAvKiBSYW5nZXMgZnJvbSAwMDY0IHRvIDY4NjkuICAqLwo+Cj4gSG93IHdl
cmUgeW91IGNvbWUgdXAgd2l0aCB0aGlzIHJhbmdlPwpJIHdpbGwgaW52ZXN0aWdhdGUgYW5kIGFk
ZCBhcHByb3ByaWF0ZSBjb21tZW50YXJ5IGluIHY0LgoKPiA+Cj4gPiA+ICsgICAgICAgICAgZ3J1
Yl9pbnQ2NF90IHggPSByYW5kICgpICsgKHJhbmQgKCkgJSAxMDAgLSAyOCkgKiAoZ3J1Yl91aW50
NjRfdClHUlVCX0lOVDMyX01BWDsKPiA+Cj4gV2hlcmUgdGhlc2UgbnVtYmVycyBjb21lIGZyb20/
Ckkgd2lsbCBpbnZlc3RpZ2F0ZSBhbmQgYWRkIGFwcHJvcHJpYXRlIGNvbW1lbnRhcnkgaW4gdjQu
Cgo+Cj4gLi4uIGFuZCBtaXNzaW5nIHNwYWNlIGJlZm9yZSBHUlVCX0lOVDMyX01BWC4uLgpBZ3Jl
ZWQsIHdpbGwgZml4IGluIFY0LgoKPiA+ICBzdGF0aWMgdm9pZAo+ID4gIGRhdGVfdGVzdF9pdGVy
ICh2b2lkKQo+ID4gIHsKPiA+IC0gIGdydWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwgKzEs
IC0yMTMzMTU2MjU1LCBHUlVCX0lOVDMyX01JTiwKPiA+ICsgIGdydWJfaW50MzJfdCB0ZXN0c1td
ID0geyAtMSwgMCwgKzEsIDk3ODIyNDU1MiwgLTIxMzMxNTYyNTUsIC0yMTEwMDk0MzIxLCBHUlVC
X0lOVDMyX01JTiwKPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0lOVDMyX01BWCB9
Owo+ID4gKyAgZ3J1Yl9pbnQ2NF90IHRlc3RzNjRbXSA9IHsgNTc3NDk2NTIwMExMLCA0MTA4NzAw
NzI1TEwsIC01MDI5MTc5NzkyTEwgfTsKPgo+IC4uLiBhbmQgSSB0aGluayBpdCB3b3VsZCBiZSBt
b3JlIGNvcnJlY3QgdG8gY2FzdCB0aGVzZSB2YWx1ZXMgdG8KPiBncnViX2ludDY0X3QgaW5zdGVh
ZCBvZiB1c2luZyAiTEwiLi4uCk9rLCBJIHdpbGwgbWFrZSB0aGlzIGNoYW5nZSBpbiB2NC4KClRo
YW5rcywKQW5kcmV3CgoKT24gTW9uLCBBdWcgMjUsIDIwMjUgYXQgMTI6MzPigK9QTSBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPiB3cm90ZToKPgo+IE9uIEZyaSwgQXByIDE4
LCAyMDI1IGF0IDA5OjU0OjAwQU0gLTA1MDAsIEFuZHJldyBIYW1pbHRvbiB3cm90ZToKPiA+IFNp
Z25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+ID4g
U2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Cj4gPiAg
c3RhdGljIHZvaWQKPgo+IFsuLi5dCj4KPiA+ICBkYXRlX3Rlc3RfaXRlciAodm9pZCkKPiA+ICB7
Cj4gPiAtICBncnViX2ludDMyX3QgdGVzdHNbXSA9IHsgLTEsIDAsICsxLCAtMjEzMzE1NjI1NSwg
R1JVQl9JTlQzMl9NSU4sCj4gPiArICBncnViX2ludDMyX3QgdGVzdHNbXSA9IHsgLTEsIDAsICsx
LCA5NzgyMjQ1NTIsIC0yMTMzMTU2MjU1LCAtMjExMDA5NDMyMSwgR1JVQl9JTlQzMl9NSU4sCj4g
PiAgICAgICAgICAgICAgICAgICAgICAgICAgR1JVQl9JTlQzMl9NQVggfTsKPiA+ICsgIGdydWJf
aW50NjRfdCB0ZXN0czY0W10gPSB7IDU3NzQ5NjUyMDBMTCwgNDEwODcwMDcyNUxMLCAtNTAyOTE3
OTc5MkxMIH07Cj4KPiAuLi4gYW5kIEkgdGhpbmsgaXQgd291bGQgYmUgbW9yZSBjb3JyZWN0IHRv
IGNhc3QgdGhlc2UgdmFsdWVzIHRvCj4gZ3J1Yl9pbnQ2NF90IGluc3RlYWQgb2YgdXNpbmcgIkxM
Ii4uLgo+Cj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
