Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B723C54E76
	for <grub-devel@archiver.kernel.org>; Sat, 18 Nov 2023 21:02:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4SSc-0007cC-Pb; Sat, 18 Nov 2023 16:02:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r4SSb-0007X6-M3
 for grub-devel@gnu.org; Sat, 18 Nov 2023 16:02:37 -0500
Received: from mail-vs1-xe29.google.com ([2607:f8b0:4864:20::e29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r4SSZ-0004SQ-Or
 for grub-devel@gnu.org; Sat, 18 Nov 2023 16:02:37 -0500
Received: by mail-vs1-xe29.google.com with SMTP id
 ada2fe7eead31-45da062101bso1148443137.2
 for <grub-devel@gnu.org>; Sat, 18 Nov 2023 13:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1700341355;
 x=1700946155; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Ay2Zl1XJNfpr+58DCjBwf2NZc2HwYYHv+dJ7MFDx4/Q=;
 b=gyAUaQmLDN0sUnkmjA1yXDVBraoOKuqsDPLOO9CWLzfnngryMgIG0RcJPRhQdBbVoY
 qT9LbwL0zJCpZMUPq4PU67g1HODkhg10oGlNsPQqZIuHiIHT1/4EFHD18KCfXjLMDAZZ
 3BSpI9S0g0Bu+5AWpdd8jY6oJ0tDq46bwvS75L4K5GZqv4/ltfpI24DmaYDXBU8/bQsY
 o475+fWJBVZlhZT+yFViiYbrV0B+H6//0nQR0NA8llZ5ml6CrNh7+iccsL/Ga3cd5LZ1
 1Cr5xEidv2m7Bx5DHtv33RxxVRy4pG9xU+VOR7RMFjTO0/ctLF9niVhTTcBbnsJ47jC1
 vHKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700341355; x=1700946155;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Ay2Zl1XJNfpr+58DCjBwf2NZc2HwYYHv+dJ7MFDx4/Q=;
 b=bbRp1+bPZUIiONQqXcJFhbUgUKfVmJneo1RkWCpnVMwuzf3HhgUIe/14K7YdTKvJz3
 2NZcmUt9VM3Mg8Z8Nk1MgvzdG/HTp0xjVSzOFlVxardf+uV2q7d3u9otYBVd+gky7mLa
 +GJA++9zrmhMnJOdrTVlKFM1owMcIFj4btb41guXJpPRqv7gjzitbszWOfHoE3CO3D//
 vEfPDZQlP+mLnf/3ZpVco5pVpjvJ1I5OHizjFLXCN8fThYvjldJ3IK+BAJwxY5k2/0Ec
 hAE7fQp6ilVa6DU3oy5aSEGOTe6B8ZBRnRXwo3W0+4nxiCyS/leP8j4pOEBDWmwwF810
 J3pQ==
X-Gm-Message-State: AOJu0YzPoE43/YvOw6Y4ZheSjB82kdTkUefQvCjagxxcnYm+asVdk1K1
 8RdEnuf45//nlB7hzxLTuV11OA==
X-Google-Smtp-Source: AGHT+IHGZj8fYFGscAT3LTyD9OKw8IvCzjZSFwZ4LbicNmy5o7tuBMapqUXCglTFnzTTKRdZfOlj7w==
X-Received: by 2002:a05:6102:200b:b0:462:77d0:8d32 with SMTP id
 p11-20020a056102200b00b0046277d08d32mr3255453vsr.25.1700341354753; 
 Sat, 18 Nov 2023 13:02:34 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 c21-20020a056102319500b0045765b2ec50sm732519vsh.20.2023.11.18.13.02.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 18 Nov 2023 13:02:34 -0800 (PST)
Date: Sat, 18 Nov 2023 15:02:28 -0600
From: Glenn Washburn <development@efficientek.com>
To: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, Heinrich Schuchardt <xypron.glpk@gmx.de>, Chris
 Coulson <chris.coulson@canonical.com>
Subject: Re: [PATCH] efi: Initialize canary to non-zero value
Message-ID: <20231118132010.076299e0@crass-HP-ZBook-15-G2>
In-Reply-To: <CADWks+a=BZGgR4yq_SrUK=nuejLxPUR7nm1sdb+L6b4E43jTaw@mail.gmail.com>
References: <20231112032342.2889770-1-development@efficientek.com>
 <cd0c4bfb-314d-4d6c-a342-1eed700a15a1@gmx.de>
 <20231113161850.ua3m7friwwujv2kl@tomti.i.net-space.pl>
 <20231113211748.0ca1369b@crass-HP-ZBook-15-G2>
 <CADWks+a=BZGgR4yq_SrUK=nuejLxPUR7nm1sdb+L6b4E43jTaw@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e29;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe29.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCAxNCBOb3YgMjAyMyAwNDowNTowMCArMDAwMApEaW1pdHJpIEpvaG4gTGVka292IDxk
aW1pdHJpLmxlZGtvdkBjYW5vbmljYWwuY29tPiB3cm90ZToKCj4gT24gVHVlLCAxNCBOb3YgMjAy
MywgMDM6MTkgR2xlbm4gV2FzaGJ1cm4sIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4g
d3JvdGU6Cj4gCj4gPiBPbiBNb24sIDEzIE5vdiAyMDIzIDE3OjE4OjUwICswMTAwCj4gPiBEYW5p
ZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4KPiA+ID4gT24gU3VuLCBO
b3YgMTIsIDIwMjMgYXQgMDg6MjI6NDJBTSArMDEwMCwgSGVpbnJpY2ggU2NodWNoYXJkdCB3cm90
ZToKPiA+ID4gPiBPbiAxMS8xMi8yMyAwNDoyMywgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiA+
ID4gPiBUaGUgY2FuYXJ5LCBfX3N0YWNrX2Noa19ndWFyZCwgaXMgaW4gdGhlIEJTUyBhbmQgc28g
d2lsbCBnZXQKPiA+IGluaXRpYWxpemVkIHRvCj4gPiA+ID4gPiB6ZXJvIGlmIGl0IGlzIG5vdCBl
eHBsaWNpdGx5IGluaXRpYWxpemVkLiBJZiB0aGUgVUVGSSBmaXJtd2FyZSBkb2VzCj4gPiBub3QK
PiA+ID4gPiA+IHN1cHBvcnQgdGhlIFJORyBwcm90b2NvbCwgdGhlbiB0aGUgY2FuYXJ5IHdpbGwg
bm90IGJlIHJhbmRvbWl6ZWQgYW5kCj4gPiB3aWxsCj4gPiA+ID4gPiBiZSB1c2VkIGFzIHplcm8u
IFRoaXMgc2VlbXMgbGlrZSBhIHBvc3NpYmx5IGVhc2llciB2YWx1ZSB0byB3cml0ZSBieQo+ID4g
YW4KPiA+ID4gPiA+IGF0dGFja2VyLiBJbml0aWFsaXplIGNhbmFyeSB0byBzdGF0aWMgcmFuZG9t
IGJ5dGVzLCBzbyB0aGF0IGl0IGlzCj4gPiBzdGlsbAo+ID4gPiA+ID4gcmFuZG9tIHdoZW4gdGhl
cmUgaXMgbm90IFJORyBwcm90b2NvbC4KPiA+Cj4gPiBVZ2guIHMvbm90L25vLwo+ID4KPiA+ID4g
PiA+Cj4gPiA+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRA
ZWZmaWNpZW50ZWsuY29tPgo+ID4gPiA+Cj4gPiA+ID4gUmV2aWV3ZWQtYnk6IEhlaW5yaWNoIFNj
aHVjaGFyZHQgPHh5cHJvbi5nbHBrQGdteC5kZT4KPiA+ID4KPiA+ID4gUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gPiA+Cj4gPiA+ID4gPiAtLS0K
PiA+ID4gPiA+ICAgZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyB8IDIgKy0KPiA+ID4gPiA+ICAg
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gPiA+ID4gPgo+
ID4gPiA+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMgYi9ncnViLWNv
cmUva2Vybi9lZmkvaW5pdC5jCj4gPiA+ID4gPiBpbmRleCAwZTI4YmVhMTdhNzYuLmI4NWQ5OGNh
NDdmZCAxMDA2NDQKPiA+ID4gPiA+IC0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKPiA+
ID4gPiA+ICsrKyBiL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKPiA+ID4gPiA+IEBAIC00MSw3
ICs0MSw3IEBAIHN0YXRpYyBncnViX2d1aWRfdCBybmdfcHJvdG9jb2xfZ3VpZCA9Cj4gPiBHUlVC
X0VGSV9STkdfUFJPVE9DT0xfR1VJRDsKPiA+ID4gPiA+Cj4gPiA+ID4gPiAgIHN0YXRpYyBncnVi
X2VmaV91aW50OF90IHN0YWNrX2Noa19ndWFyZF9idWZbMzJdOwo+ID4gPiA+ID4KPiA+ID4gPiA+
IC1ncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFyZDsKPiA+ID4gPiA+ICtncnViX2FkZHJfdCBf
X3N0YWNrX2Noa19ndWFyZCA9IChncnViX2FkZHJfdCkgMHg5MmYyYjdlMmYxOTNiMjVjOwo+ID4K
PiA+IEp1c3Qgbm93IHJlZmxlY3Rpbmcgb24gdGhpcyBJIGhhZCB0aGUgaWRlYSB0aGF0IHBlcmhh
cHMgZXZlbiBiZXR0ZXIgaXMKPiA+IHRvIGhhdmUgdGhpcyByYW5kb21seSBnZW5lcmF0ZWQgYXQg
YnVpbGQgdGltZSBhbmQgaW5zZXJ0ZWQgYXMgYW4KPiA+IGF1dG9jb25mIHZhcmlhYmxlLiBUaGVu
IGV2ZXJ5IGJ1aWxkIHdvdWxkIGhhdmUgYSBkaWZmZXJlbnQgY2FuYXJ5Lgo+ID4gSSB0aGluayBJ
J2xsIHNlbmQgYSBwYXRjaCBmb3IgdGhpcyBzb29uLgo+ID4KPiAKPiAKPiBCdXQgcGxlYXNlIGlu
c3VyZSBpdCBpcyByZXByb2R1Y2libGUgKGFzIGluIHJlcHJvZHVjaWJsZSBidWlsZHMgaW5pdGlh
dGl2ZSkuCgpUaGlzIGlzIGEgZ29vZCBpZGVhLgoKPiBCdXQgYWxzbywgb25lIGFscmVhZHkgaGFz
IHRpbWUgYW5kIGRhdGUgbWFjcm9zIHRoYXQgYXJlIHVuaXF1ZSBhbmQKPiByZXByb2R1Y2libGUg
aW4gbW9zdCBkaXN0cm9zLiBDYW4geW91IHVzZSBUSU1FIG1hY3JvIGFzIGVpdGhlciB0aGUgcmFu
ZG9tCj4gdmFsdWUgb3IgdGhlIHNlZWQgdG8gbWFrZSBhIHN1aXRhYmxlIHJhbmRvbSBudW1iZXI/
Cj4gaHR0cHM6Ly9yZXByb2R1Y2libGUtYnVpbGRzLm9yZy9kb2NzL3NvdXJjZS1kYXRlLWVwb2No
LyBhbmQgYWxsIHRoZSB3YXlzIGl0Cj4gaXMgYWxyZWFkeSBhdmFpbGFibGUgYXQgY3BwIHRpbWUu
CgpUaGlzIGxpbmsgc2VlbXMgdG8gYmUgc3VnZ2VzdGluZyB0byB1c2UgdGhlIFNPVVJDRV9EQVRF
X0VQT0NICmVudmlyb25tZW50IHZhcmlhYmxlIGlmIGl0IGV4aXN0cy4gSXMgdGhpcyB3aGF0IHlv
dSBtZWFuIGJ5ICJUSU1FCm1hY3JvIj8gSWYgbm90LCBjb3VsZCB5b3UgZXhwbGFpbiBmdXJ0aGVy
PwoKSSdtIHdvbmRlcmluZyBpZiBpdCBtaWdodCBiZSBiZXR0ZXIgdG8gcHJvdmlkZSBhCi0tZW5h
YmxlLXN0YWNrLXByb3RlY3Rvci1pbml0PSBjb25maWd1cmUgb3B0aW9uIGluc3RlYWQuIEkgbGlr
ZSB0aGUKaWRlYSBvZiBub3QgaGF2aW5nIHRoaXMgYW5kIGV2ZXJ5dGhpbmcgYmUgYXV0b21hdGVk
IGJhc2VkIG9uIHRoZQpyZXByb2R1Y2libGUgdmFsdWUsIHdoaWNoIHdvdWxkIGNyZWF0ZSBsZXNz
IHdvcmsgZm9yIHRob3NlIHVzaW5nIHRoaXMKZmVhdHVyZS4gSG93ZXZlciwgSSdtIGNvbmNlcm5l
ZCB0aGF0IHRoZSByZXByb2R1Y2libGUgdmFsdWUgaXRzZWxmIG1heQpub3QgYmUgc3VpdGFibGUg
YXMgYSBjYW5hcnkgYW5kIHRoYXQgb3RoZXIgdG9vbHMvZGVwZW5kZW5jaWVzIG1pZ2h0IGJlCnJl
cXVpcmVkIHRvIG1ha2UgaXQgbW9yZSBzdWl0YWJsZSAoZWcuIHNoYTFzdW0pLiBEbyB5b3UgaGF2
ZSBhbnkKdGhvdWdodHMgb24gdGhpcz8KCkdsZW5uCgo+IAo+IAo+IAo+ID4gPgo+ID4gPiBJIHdv
dWxkIGFkZCBsYXN0IHNlbnRlbmNlIGZyb20gdGhlIGNvbW1pdCBtZXNzYWdlIGJlZm9yZSB0aGlz
IGxpbmUuCj4gPiA+IEkgY2FuIGRvIGl0IGZvciB5b3UgYmVmb3JlIHB1c2guLi4KPiA+Cj4gPiBT
dXJlLiBBbmQgcGxlYXNlIHJlbW92ZSB0aGUgJ3QnIG1lbnRpb25lZCBhYm92ZSBpbiB0aGUgY29t
bWl0IG1lc3NhZ2UuCj4gPgo+ID4gR2xlbm4KPiA+Cj4gPiA+Cj4gPiA+ID4gPgo+ID4gPiA+ID4g
ICB2b2lkIF9fYXR0cmlidXRlX18gKChub3JldHVybikpCj4gPiA+ID4gPiAgIF9fc3RhY2tfY2hr
X2ZhaWwgKHZvaWQpCj4gPiA+Cj4gPiA+IERhbmllbAo+ID4KPiA+IF9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gPiBHcnViLWRldmVsIG1haWxpbmcgbGlz
dAo+ID4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCj4gPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
