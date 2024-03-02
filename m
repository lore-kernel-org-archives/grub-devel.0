Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43299C54798
	for <grub-devel@archiver.kernel.org>; Sat,  2 Mar 2024 06:31:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rgItj-0003Ie-2Z; Sat, 02 Mar 2024 01:31:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <teo.en.ming@protonmail.com>)
 id 1rgIth-0003IT-Ij
 for grub-devel@gnu.org; Sat, 02 Mar 2024 01:31:01 -0500
Received: from mail-4318.protonmail.ch ([185.70.43.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <teo.en.ming@protonmail.com>)
 id 1rgItZ-0004oE-0E
 for grub-devel@gnu.org; Sat, 02 Mar 2024 01:30:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1709361048; x=1709620248;
 bh=c7cPHygyEuDmkM9AZTesk2PpYU7+Eo+N55a1/m7SGeo=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=YDpJlxtMUBaq8mo33lukxxkL+8KMqX5r9FhgFr8e5+jYryDRyK0NKlYwiEc4XHJTZ
 gHrCc2+Oia9P2Bfi7AaF6wrZ5w5wg2Oa6WXtTu9m2aMQ5zWvRwAzQrDjRz+5wvlM2T
 VW8NzAqJDJJcy0FNqtkeyX4FqxdqdYryiZSyo2FqzcIpIu432YJQE/cO7VMYQ6rG+q
 DRchI6qx6rvaHrgSEV91wNo8QkZXdpZwkR0ufUKciPDChodJ2dfTPWWCsn+PhLevGG
 A5qfKBMfm1GIPNRPSGwF4LkCJUiFafE4tT0dFB0tXDb1iwTqU/ZRDuXUVQoIaMCfF7
 7zoF974wfTdTQ==
Date: Sat, 02 Mar 2024 06:30:28 +0000
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: Critical Boot Loader Vulnerability in Shim Impacts Nearly All
 Linux Distros
Message-ID: <clYqxsTFpxXoIW0oksIFJgF4DPEaVcSGSukmPQ7G67X_0bOw-MAiS-VFeTGGBUQ1k7PMDdEsaONhVKboBrAukGQCScJwXoX3bePY9QkWCSU=@protonmail.com>
In-Reply-To: <CAEaD8JOXKg++WHFWfWWtZe3D4yQP_pJ-XP3F1CbxgjH-mPW-uQ@mail.gmail.com>
References: <ZC6Ky3QGprKujpqaRScDMwWGnGYC4svo6WiZRLOl8SJ9OnaCuC9cnS1-dKKNVqEU2Oppck_ahFZmftTPkm_ORY4R02UWxTgrBAydVFRHiUQ=@protonmail.com>
 <CAEaD8JOXKg++WHFWfWWtZe3D4yQP_pJ-XP3F1CbxgjH-mPW-uQ@mail.gmail.com>
Feedback-ID: 39510961:user:proton
MIME-Version: 1.0
Received-SPF: pass client-ip=185.70.43.18;
 envelope-from=teo.en.ming@protonmail.com; helo=mail-4318.protonmail.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
From: Turritopsis Dohrnii Teo En Ming via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Turritopsis Dohrnii Teo En Ming <teo.en.ming@protonmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, ceo@teo-en-ming-corp.com
Content-Type: multipart/mixed; boundary="===============4839370609152367560=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.

--===============4839370609152367560==
Content-Type: multipart/alternative;
 boundary="b1_ngQTPJcpBkzbL0HjxtIlEH0j7JAxICffJ8Ax9ghLZuY"

This is a multi-part message in MIME format.

--b1_ngQTPJcpBkzbL0HjxtIlEH0j7JAxICffJ8Ax9ghLZuY
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64

Tm90ZWQgd2l0aCB0aGFua3MuCgpSZWdhcmRzLAoKTXIuIFR1cnJpdG9wc2lzIERvaHJuaWkgVGVv
IEVuIE1pbmcKVGFyZ2V0ZWQgSW5kaXZpZHVhbCBpbiBTaW5nYXBvcmUKCk9uIEZyaWRheSwgRmVi
cnVhcnkgOXRoLCAyMDI0IGF0IDM6NDMgUE0sIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtv
IDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFNoaW0gaXMgbm90IGEgY29tcG9uZW50IG9m
IGdydWIKPgo+IExlIHZlbi4gOSBmw6l2ci4gMjAyNCwgMDc6NDEsIFR1cnJpdG9wc2lzIERvaHJu
aWkgVGVvIEVuIE1pbmcgdmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gYSDDqWNy
aXQgOgo+Cj4+IFN1YmplY3Q6IENyaXRpY2FsIEJvb3QgTG9hZGVyIFZ1bG5lcmFiaWxpdHkgaW4g
U2hpbSBJbXBhY3RzIE5lYXJseSBBbGwgTGludXggRGlzdHJvcwo+Pgo+PiBHb29kIGRheSBmcm9t
IFNpbmdhcG9yZSwKPj4KPj4gSSBoYXZlIGp1c3QgY29tZSBhY3Jvc3MgdGhpcyBhcnRpY2xlLgo+
Pgo+PiBBcnRpY2xlOiBDcml0aWNhbCBCb290IExvYWRlciBWdWxuZXJhYmlsaXR5IGluIFNoaW0g
SW1wYWN0cyBOZWFybHkgQWxsIExpbnV4IERpc3Ryb3MKPj4gTGluazogaHR0cHM6Ly90aGVoYWNr
ZXJuZXdzLmNvbS8yMDI0LzAyL2NyaXRpY2FsLWJvb3Rsb2FkZXItdnVsbmVyYWJpbGl0eS1pbi5o
dG1sCj4+Cj4+IE1heSBJIGtub3cgaWYgU2hpbSBpcyBhbiBpbXBvcnRhbnQgY29tcG9uZW50IG9m
IEdOVSBHcnViPwo+Pgo+PiBUaGFuayB5b3UuCj4+Cj4+IFJlZ2FyZHMsCj4+Cj4+IE1yLiBUdXJy
aXRvcHNpcyBEb2hybmlpIFRlbyBFbiBNaW5nCj4+IFRhcmdldGVkIEluZGl2aWR1YWwgaW4gU2lu
Z2Fwb3JlCj4+IEJsb2dzOgo+PiBodHRwczovL3RkdGVtY2VydHMuYmxvZ3Nwb3QuY29tCj4+IGh0
dHBzOi8vdGR0ZW1jZXJ0cy53b3JkcHJlc3MuY29tCj4+IEdJTVAgYWxzbyBzdGFuZHMgZm9yIEdv
dmVybm1lbnQtSW5kdWNlZCBNZWRpY2FsIFByb2JsZW1zLgo+Pgo+PiBfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBHcnViLWRldmVsIG1haWxpbmcgbGlz
dAo+PiBHcnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbA==

--b1_ngQTPJcpBkzbL0HjxtIlEH0j7JAxICffJ8Ax9ghLZuY
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0iZm9udC1mYW1pbHk6IEFyaWFsLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDE0
cHg7Ij48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6IHN5c3RlbS11aSwgc2Fucy1zZXJpZjsgZm9u
dC1zaXplOiAwLjg3NXJlbTsiPk5vdGVkIHdpdGggdGhhbmtzLjwvc3Bhbj48L2Rpdj48ZGl2IHN0
eWxlPSJmb250LWZhbWlseTogQXJpYWwsIHNhbnMtc2VyaWY7IGZvbnQtc2l6ZTogMTRweDsiPjxz
cGFuIHN0eWxlPSJmb250LWZhbWlseTogc3lzdGVtLXVpLCBzYW5zLXNlcmlmOyBmb250LXNpemU6
IDAuODc1cmVtOyI+PGJyPjwvc3Bhbj48L2Rpdj48ZGl2IHN0eWxlPSJmb250LWZhbWlseTogQXJp
YWwsIHNhbnMtc2VyaWY7IGZvbnQtc2l6ZTogMTRweDsiPjxzcGFuIHN0eWxlPSJmb250LWZhbWls
eTogc3lzdGVtLXVpLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDAuODc1cmVtOyI+UmVnYXJkcyw8
L3NwYW4+PC9kaXY+PGRpdiBzdHlsZT0iZm9udC1mYW1pbHk6IEFyaWFsLCBzYW5zLXNlcmlmOyBm
b250LXNpemU6IDE0cHg7Ij48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6IHN5c3RlbS11aSwgc2Fu
cy1zZXJpZjsgZm9udC1zaXplOiAwLjg3NXJlbTsiPjxicj48L3NwYW4+PC9kaXY+PGRpdiBzdHls
ZT0iZm9udC1mYW1pbHk6IEFyaWFsLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDE0cHg7Ij48c3Bh
biBzdHlsZT0iZm9udC1mYW1pbHk6IHN5c3RlbS11aSwgc2Fucy1zZXJpZjsgZm9udC1zaXplOiAw
Ljg3NXJlbTsiPk1yLiBUdXJyaXRvcHNpcyBEb2hybmlpIFRlbyBFbiBNaW5nPC9zcGFuPjwvZGl2
PjxkaXYgc3R5bGU9ImZvbnQtZmFtaWx5OiBBcmlhbCwgc2Fucy1zZXJpZjsgZm9udC1zaXplOiAx
NHB4OyI+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OiBzeXN0ZW0tdWksIHNhbnMtc2VyaWY7IGZv
bnQtc2l6ZTogMC44NzVyZW07Ij5UYXJnZXRlZCBJbmRpdmlkdWFsIGluIFNpbmdhcG9yZTwvc3Bh
bj48L2Rpdj48ZGl2IHN0eWxlPSJmb250LWZhbWlseTogQXJpYWwsIHNhbnMtc2VyaWY7IGZvbnQt
c2l6ZTogMTRweDsiPjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTogc3lzdGVtLXVpLCBzYW5zLXNl
cmlmOyBmb250LXNpemU6IDAuODc1cmVtOyI+PGJyPjwvc3Bhbj48L2Rpdj48ZGl2IHN0eWxlPSJm
b250LWZhbWlseTogQXJpYWwsIHNhbnMtc2VyaWY7IGZvbnQtc2l6ZTogMTRweDsiPjxzcGFuIHN0
eWxlPSJmb250LWZhbWlseTogc3lzdGVtLXVpLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDAuODc1
cmVtOyI+T24gRnJpZGF5LCBGZWJydWFyeSA5dGgsIDIwMjQgYXQgMzo0MyBQTSwgVmxhZGltaXIg
J3BoY29kZXInIFNlcmJpbmVua28gJmx0O3BoY29kZXJAZ21haWwuY29tJmd0OyB3cm90ZTo8L3Nw
YW4+PC9kaXY+PGRpdiBjbGFzcz0icHJvdG9ubWFpbF9xdW90ZSI+DQogICAgICAgIDxibG9ja3F1
b3RlIGNsYXNzPSJwcm90b25tYWlsX3F1b3RlIiB0eXBlPSJjaXRlIj4NCiAgICAgICAgICAgIDxk
aXYgZGlyPSJhdXRvIj48ZGl2PlNoaW0gaXMgbm90IGEgY29tcG9uZW50IG9mIGdydWI8YnI+PGJy
PjxkaXYgY2xhc3M9ImdtYWlsX3F1b3RlIj48ZGl2IGNsYXNzPSJnbWFpbF9hdHRyIiBkaXI9Imx0
ciI+TGUgdmVuLiA5IGbDqXZyLiAyMDI0LCAwNzo0MSwgVHVycml0b3BzaXMgRG9ocm5paSBUZW8g
RW4gTWluZyB2aWEgR3J1Yi1kZXZlbCAmbHQ7PGEgaHJlZj0ibWFpbHRvOmdydWItZGV2ZWxAZ251
Lm9yZyIgcmVsPSJub3JlZmVycmVyIG5vZm9sbG93IG5vb3BlbmVyIiB0YXJnZXQ9Il9ibGFuayI+
Z3J1Yi1kZXZlbEBnbnUub3JnPC9hPiZndDsgYSDDqWNyaXQgOjxicj48L2Rpdj48YmxvY2txdW90
ZSBzdHlsZT0ibWFyZ2luOjAgMCAwIC44ZXg7Ym9yZGVyLWxlZnQ6MXB4ICNjY2Mgc29saWQ7cGFk
ZGluZy1sZWZ0OjFleCIgY2xhc3M9ImdtYWlsX3F1b3RlIj5TdWJqZWN0OiBDcml0aWNhbCBCb290
IExvYWRlciBWdWxuZXJhYmlsaXR5IGluIFNoaW0gSW1wYWN0cyBOZWFybHkgQWxsIExpbnV4IERp
c3Ryb3M8YnI+DQo8YnI+DQpHb29kIGRheSBmcm9tIFNpbmdhcG9yZSw8YnI+DQo8YnI+DQpJIGhh
dmUganVzdCBjb21lIGFjcm9zcyB0aGlzIGFydGljbGUuPGJyPg0KPGJyPg0KQXJ0aWNsZTogQ3Jp
dGljYWwgQm9vdCBMb2FkZXIgVnVsbmVyYWJpbGl0eSBpbiBTaGltIEltcGFjdHMgTmVhcmx5IEFs
bCBMaW51eCBEaXN0cm9zPGJyPg0KTGluazogPGEgdGFyZ2V0PSJfYmxhbmsiIHJlbD0ibm9yZWZl
cnJlciBub2ZvbGxvdyBub29wZW5lciIgaHJlZj0iaHR0cHM6Ly90aGVoYWNrZXJuZXdzLmNvbS8y
MDI0LzAyL2NyaXRpY2FsLWJvb3Rsb2FkZXItdnVsbmVyYWJpbGl0eS1pbi5odG1sIj5odHRwczov
L3RoZWhhY2tlcm5ld3MuY29tLzIwMjQvMDIvY3JpdGljYWwtYm9vdGxvYWRlci12dWxuZXJhYmls
aXR5LWluLmh0bWw8L2E+PGJyPg0KPGJyPg0KTWF5IEkga25vdyBpZiBTaGltIGlzIGFuIGltcG9y
dGFudCBjb21wb25lbnQgb2YgR05VIEdydWI/PGJyPg0KPGJyPg0KVGhhbmsgeW91Ljxicj4NCjxi
cj4NClJlZ2FyZHMsPGJyPg0KPGJyPg0KTXIuIFR1cnJpdG9wc2lzIERvaHJuaWkgVGVvIEVuIE1p
bmc8YnI+DQpUYXJnZXRlZCBJbmRpdmlkdWFsIGluIFNpbmdhcG9yZTxicj4NCkJsb2dzOjxicj4N
CjxhIHRhcmdldD0iX2JsYW5rIiByZWw9Im5vcmVmZXJyZXIgbm9mb2xsb3cgbm9vcGVuZXIiIGhy
ZWY9Imh0dHBzOi8vdGR0ZW1jZXJ0cy5ibG9nc3BvdC5jb20iPmh0dHBzOi8vdGR0ZW1jZXJ0cy5i
bG9nc3BvdC5jb208L2E+PGJyPg0KPGEgdGFyZ2V0PSJfYmxhbmsiIHJlbD0ibm9yZWZlcnJlciBu
b2ZvbGxvdyBub29wZW5lciIgaHJlZj0iaHR0cHM6Ly90ZHRlbWNlcnRzLndvcmRwcmVzcy5jb20i
Pmh0dHBzOi8vdGR0ZW1jZXJ0cy53b3JkcHJlc3MuY29tPC9hPjxicj4NCkdJTVAgYWxzbyBzdGFu
ZHMgZm9yIEdvdmVybm1lbnQtSW5kdWNlZCBNZWRpY2FsIFByb2JsZW1zLjxicj4NCjxicj4NCjxi
cj4NCjxicj4NCjxicj4NCjxicj4NCjxicj4NCjxicj4NCjxicj4NCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fPGJyPg0KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3Q8YnI+DQo8YSByZWw9Im5vcmVmZXJyZXIgbm9mb2xsb3cgbm9vcGVuZXIiIHRhcmdldD0iX2Js
YW5rIiBocmVmPSJtYWlsdG86R3J1Yi1kZXZlbEBnbnUub3JnIj5HcnViLWRldmVsQGdudS5vcmc8
L2E+PGJyPg0KPGEgdGFyZ2V0PSJfYmxhbmsiIHJlbD0ibm9yZWZlcnJlciBub2ZvbGxvdyBub29w
ZW5lciIgaHJlZj0iaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbCI+aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbDwv
YT48YnI+DQo8L2Jsb2NrcXVvdGU+PC9kaXY+PC9kaXY+PC9kaXY+DQoNCiAgICAgICAgPC9ibG9j
a3F1b3RlPjxicj4NCiAgICA8L2Rpdj4=


--b1_ngQTPJcpBkzbL0HjxtIlEH0j7JAxICffJ8Ax9ghLZuY--



--===============4839370609152367560==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4839370609152367560==--


