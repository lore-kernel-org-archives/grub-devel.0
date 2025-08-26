Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87D16CA0EFA
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 15:38:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqvkS-0007jw-Vm; Tue, 26 Aug 2025 11:38:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqvk9-0007fB-BZ
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:37:55 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqvjy-0001Sq-3q
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:37:50 -0400
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-61c3360bbaeso4259348a12.1
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 08:37:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756222655; x=1756827455; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MVrmITCOO7yDPl+K/Gu9YiY2WBZfXVkrTFRciIGZBIQ=;
 b=dV9t8AUmwxw3Sf+jFumxNVxv67OTn0njFIwSageFndZrtXveOTcUS6kyov4BwtTWjd
 I+DrsJd1XRk8kcWhEw/e84Yr/f7XHxF0zft0GnXUwf6fEbV6O9/TTcT1SGdtCfe1hItu
 LWLBJ6nHXm8+4Dhto04lBfTg7UD7b7YzWj+K0U4N2M6Jf5FEihMeZFmrxtJMIeqytB/9
 YSZ2diys4steAHhvKqXL5Tijv0AhsrIj7FbxJk35xjF1zvn03a702VvLWPLP4ke++mXR
 U5/uKdHEER/FVSXtx/rf38FO7BZkGnYg9eMdOl0cHbEj0zwZd4Wn4m0T/sXCyI3n5Hqu
 tQRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756222655; x=1756827455;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=MVrmITCOO7yDPl+K/Gu9YiY2WBZfXVkrTFRciIGZBIQ=;
 b=jYZD1+eJacgmAZKMysDVbxwR3G6H3WDTaXy0QZ+TS+722jAFigamFT96aN0ZLQZYOA
 1TUGz6eRWa9CuKf9StSMYZQcDND82G0FGe4bvjm0nPeFqhYcPtaBNiZo41XXPvhqk2+0
 jjbzHXORVBemmmG1mA5sMLkYGvv1a40UmChar/whaome/MPZTVXR+KQ0PacINdDc4ko/
 ECwjSz8fhoLlEz0+qouShQauDq7J0MaTP9Tn8x02dy3GD5f1j4yLWAHpZVrg9jFOSHPl
 ZC3QZ1qhnnGmaR0IILOe2ow9ZKxs6E5s4WXHvB9wSN9uK8cjBUtFUgAy+hEmOrlXfVfM
 pxVg==
X-Gm-Message-State: AOJu0Yzk5hsrXVVOrFE3UivvLKJYHxH1/NVXAyUXIowATPWkjepY08pW
 F2U1L2V3lpmp5EG2M/AZ8fuD1id8ptKrDUu3gy8Ge8u6stUD7gK6efOMarDIpfhtoO+2lJDlB2F
 2F9vJsLRKnuRUAKfoh3L0njy8aulO7is=
X-Gm-Gg: ASbGncuTBr0AUTPMICra6ij206UHrhaUDx9bHkMouMxLZuEvIF/T6JpKi0rZO3yY0+A
 NX8nc6ZesztQ5ss52yMPrcw2EHIbS1xk4KcybZpfZm5navoQ51OwP1g5q8wUOKqTYDPXs8WUeEd
 5uwAa0cnlPtxfh/3fqij9ph9/GZmeqUIvBFGQ8175XjhU0KKuIVhE2m6ppE5YjqOjUq/XxpuxY8
 4oe/PE=
X-Google-Smtp-Source: AGHT+IH29VHAqrhZ/dbtX8Rvc07d6OuiB/Fwgcm/zXll0xcScJcPJiQXbXUfBGVXk1ABxto26/lF2lYQn6guZ3T9OZ8=
X-Received: by 2002:a17:907:9723:b0:afc:b558:970f with SMTP id
 a640c23a62f3a-afe28fe85d6mr1583328966b.11.1756222655279; Tue, 26 Aug 2025
 08:37:35 -0700 (PDT)
MIME-Version: 1.0
References: <20250826002826.51477-1-adhamilt@gmail.com>
 <20250826002826.51477-2-adhamilt@gmail.com>
 <20250825223046.0d5b4f54@crass-HP-ZBook-15-G2>
In-Reply-To: <20250825223046.0d5b4f54@crass-HP-ZBook-15-G2>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Tue, 26 Aug 2025 10:37:23 -0500
X-Gm-Features: Ac12FXxK5jrYmHCJR27p3j6bt8nWCRgnNzEiVOk9zWcvzyKidZ1d91xUiTcq96k
Message-ID: <CA+04=DZPX9eh-24jat3qzSpukrnPHoMKZQGfYXnYHe_UMkO+pA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] tests: Split ZFS ZSTD Test Into New File
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x532.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhhbmsgeW91IGZvciB0aGUgcmV2aWV3LgoKPiBUaGlzIHNob3VsZCBleGl0IDk5IGZvciBoYXJk
IGVycm9yLCB3aGljaCBtZWFucyB0aGF0IHRoZSB0ZXN0IGZhaWxlZAo+IGR1ZSB0byBzb21lIHJl
YXNvbiB0aGF0IHdhcyBub3QgYW4gYWN0dWFsIGZhaWx1cmUgKGVnLiBiZWNhdXNlIHRoZSB0ZXN0
Cj4gY291bGRuJ3QgYmUgcnVuIGJlY2F1c2Ugb2Ygc29tZSBlbnZpcm9ubWVudGFsIHJlYXNvbiku
CgpPaywgSSBkaWRuJ3QgcmVhbGl6ZSB0aGlzIHdhcyB0aGUgZXhwZWN0ZWQgYmVoYXZpb3IgaW4g
YSBjYXNlIGxpa2UKdGhpcywgSSB3aWxsIG1ha2UgdGhpcyBjaGFuZ2UgdG9uaWdodCBpbiBhIHYz
LgoKVGhhbmtzIQpBbmRyZXcKCk9uIE1vbiwgQXVnIDI1LCAyMDI1IGF0IDEwOjMx4oCvUE0gR2xl
bm4gV2FzaGJ1cm4KPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4gd3JvdGU6Cj4KPiBPbiBN
b24sIDI1IEF1ZyAyMDI1IDE5OjI4OjI0IC0wNTAwCj4gQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWls
dEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gPiBTcGxpdCBaRlMgWlNURCB0ZXN0IGludG8gaXRzIG93
biB0ZXN0IHNjcmlwdC4gQWRkIGEgY2hlY2sKPiA+IHRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8g
c2VlIGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxsZWQKPiA+IG9uIHRoZSBob3N0IHN1cHBvcnRz
ICJ6c3RkIiBjb21wcmVzc2lvbiBiZWZvcmUgcnVubmluZyB0aGUKPiA+IHRlc3QgYW5kIHNraXAg
dGhlIHRlc3QgaWYgbm90LiBJdCBzZWVtcyBhdCBsZWFzdCBzb21lIHpmcy1mdXNlCj4gPiBiaW5h
cmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0aGUgY3VycmVudCB0ZXN0
Cj4gPiB3aWxsIGZhaWwgaW4gdGhhdCBjYXNlLiBTcGxpdHRpbmcgaW50byBhIG5ldyBmaWxlIHdp
bGwgYXZvaWQKPiA+IG1hc2tpbmcgb3RoZXIgdGVzdCBmYWlsdXJlcyBkdWUgdG8gbWlzc2luZyB6
c3RkIHN1cHBvcnQuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhh
bWlsdEBnbWFpbC5jb20+Cj4gPiAtLS0KPiA+ICAuZ2l0aWdub3JlICAgICAgICAgICAgIHwgIDEg
Kwo+ID4gIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgfCAgNiArKysrKysKPiA+ICB0ZXN0cy96ZnNf
dGVzdC5pbiAgICAgIHwgIDEgLQo+ID4gIHRlc3RzL3pmc196c3RkX3Rlc3QuaW4gfCAzMCArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysKPiA+ICA0IGZpbGVzIGNoYW5nZWQsIDM3IGluc2Vy
dGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvemZz
X3pzdGRfdGVzdC5pbgo+ID4KPiA+IGRpZmYgLS1naXQgYS8uZ2l0aWdub3JlIGIvLmdpdGlnbm9y
ZQo+ID4gaW5kZXggNTI0ZjJlNmQwLi42N2FkMmQyNmQgMTAwNjQ0Cj4gPiAtLS0gYS8uZ2l0aWdu
b3JlCj4gPiArKysgYi8uZ2l0aWdub3JlCj4gPiBAQCAtMjgzLDMgKzI4Myw0IEBAIHdpZHRoc3Bl
Yy5iaW4KPiA+ICAveGZzX3Rlc3QKPiA+ICAveHpjb21wcmVzc190ZXN0Cj4gPiAgL3pmc190ZXN0
Cj4gPiArL3pmc196c3RkX3Rlc3QKPiA+IGRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRlZiBi
L01ha2VmaWxlLnV0aWwuZGVmCj4gPiBpbmRleCAwMzgyNTNiMzcuLjcwM2U4YzA4ZCAxMDA2NDQK
PiA+IC0tLSBhL01ha2VmaWxlLnV0aWwuZGVmCj4gPiArKysgYi9NYWtlZmlsZS51dGlsLmRlZgo+
ID4gQEAgLTkxMSw2ICs5MTEsMTIgQEAgc2NyaXB0ID0gewo+ID4gICAgY29tbW9uID0gdGVzdHMv
emZzX3Rlc3QuaW47Cj4gPiAgfTsKPiA+Cj4gPiArc2NyaXB0ID0gewo+ID4gKyAgdGVzdGNhc2Ug
PSBuYXRpdmU7Cj4gPiArICBuYW1lID0gemZzX3pzdGRfdGVzdDsKPiA+ICsgIGNvbW1vbiA9IHRl
c3RzL3pmc196c3RkX3Rlc3QuaW47Cj4gPiArfTsKPiA+ICsKPiA+ICBzY3JpcHQgPSB7Cj4gPiAg
ICB0ZXN0Y2FzZSA9IG5hdGl2ZTsKPiA+ICAgIG5hbWUgPSBjcGlvX3Rlc3Q7Cj4gPiBkaWZmIC0t
Z2l0IGEvdGVzdHMvemZzX3Rlc3QuaW4gYi90ZXN0cy96ZnNfdGVzdC5pbgo+ID4gaW5kZXggMGQw
YTU3ZjdkLi41OGNjMjViMjIgMTAwNjQ0Cj4gPiAtLS0gYS90ZXN0cy96ZnNfdGVzdC5pbgo+ID4g
KysrIGIvdGVzdHMvemZzX3Rlc3QuaW4KPiA+IEBAIC0xOSw3ICsxOSw2IEBAIGZpCj4gPiAgIkBi
dWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19sempiCj4gPiAgIkBidWlsZGRpckAvZ3J1Yi1m
cy10ZXN0ZXIiIHpmc19nemlwCj4gPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc196
bGUKPiA+IC0iQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKPiA+ICAiQGJ1aWxk
ZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3JhaWR6Mwo+ID4gICJAYnVpbGRkaXJAL2dydWItZnMt
dGVzdGVyIiB6ZnNfcmFpZHoyCj4gPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19y
YWlkego+ID4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4gYi90ZXN0cy96ZnNf
enN0ZF90ZXN0LmluCj4gPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+ID4gaW5kZXggMDAwMDAwMDAw
Li4xYjhhMjAyMTIKPiA+IC0tLSAvZGV2L251bGwKPiA+ICsrKyBiL3Rlc3RzL3pmc196c3RkX3Rl
c3QuaW4KPiA+IEBAIC0wLDAgKzEsMzAgQEAKPiA+ICsjIUBCVUlMRF9TSEVCQU5HQAo+ID4gKwo+
ID4gK3NldCAtZQo+ID4gKwo+ID4gK2lmIFsgIngkRVVJRCIgPSAieCIgXSA7IHRoZW4KPiA+ICsg
IEVVSUQ9YGlkIC11YAo+ID4gK2ZpCj4gPiArCj4gPiAraWYgWyAiJEVVSUQiICE9IDAgXSA7IHRo
ZW4KPiA+ICsgICBleGl0IDk5Cj4gPiArZmkKPiA+ICsKPiA+ICtpZiAhIHdoaWNoIHpwb29sID4v
ZGV2L251bGwgMj4mMTsgdGhlbgo+Cj4gVXNlIGJ1aWx0aW4gY29tbWFuZCAtdiBpbnN0ZWFkIG9m
IHdoaWNoLgo+Cj4gPiArICAgZWNobyAienBvb2wgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3Qg
emZzLiIKPiA+ICsgICBleGl0IDk5Cj4gPiArZmkKPiA+ICsKPiA+ICtpZiAhIHdoaWNoIHpmcyA+
L2Rldi9udWxsIDI+JjE7IHRoZW4KPiA+ICsgICBlY2hvICJ6ZnMgbm90IGluc3RhbGxlZDsgY2Fu
bm90IHRlc3QgemZzLiIKPiA+ICsgICBleGl0IDk5Cj4gPiArZmkKPiA+ICsKPiA+ICsjIElmIE9w
ZW5aRlMgaXMgbm90IGluc3RhbGxlZCAob25seSB6ZnMtZnVzZSBmb3IgZXhhbXBsZSkgdGhlbgo+
ID4gKyMgc2tpcCBaU1REIGNvbXByZXNzaW9uIHRlc3RpbmcuCj4gPiAraWYgISB6ZnMgZ2V0IDI+
JjEgfCBncmVwIC1GICJjb21wcmVzc2lvbiIgfCBncmVwIC1GICJ6c3RkIjsgdGhlbgo+ID4gKyAg
IGVjaG8gInpmcyB6c3RkIGNvbXByZXNzaW9uIG5vdCBzdXBwb3J0ZWQ7IGNhbm5vdCB0ZXN0IHpm
cyB6c3RkLiIKPiA+ICsgICBleGl0IDc3Cj4KPiBUaGlzIHNob3VsZCBleGl0IDk5IGZvciBoYXJk
IGVycm9yLCB3aGljaCBtZWFucyB0aGF0IHRoZSB0ZXN0IGZhaWxlZAo+IGR1ZSB0byBzb21lIHJl
YXNvbiB0aGF0IHdhcyBub3QgYW4gYWN0dWFsIGZhaWx1cmUgKGVnLiBiZWNhdXNlIHRoZSB0ZXN0
Cj4gY291bGRuJ3QgYmUgcnVuIGJlY2F1c2Ugb2Ygc29tZSBlbnZpcm9ubWVudGFsIHJlYXNvbiku
Cj4KPiBHbGVubgo+Cj4gPiArZmkKPiA+ICsKPiA+ICsiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3Rl
ciIgemZzX3pzdGQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
