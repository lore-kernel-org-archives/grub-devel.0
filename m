Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CC02C48BF6
	for <grub-devel@archiver.kernel.org>; Mon, 26 Feb 2024 13:55:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rebS1-0005kh-QE; Mon, 26 Feb 2024 08:55:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1rebRl-0005he-S5
 for grub-devel@gnu.org; Mon, 26 Feb 2024 08:55:09 -0500
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1rebRe-0007au-I6
 for grub-devel@gnu.org; Mon, 26 Feb 2024 08:55:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.de; s=s31663417;
 t=1708955700; x=1709560500; i=ml.lawnick@gmx.de;
 bh=JRQ/IO/+nb+11ljJxGRJ4RRqnjULqXFmMWs+pR4xo6k=;
 h=X-UI-Sender-Class:Date:Subject:To:References:From:In-Reply-To;
 b=Pzi8s9hM8ABRRcJVniPS7q9InhSsu9HvKmEqZMofhGmxDY0qWMldXZ57j1sC3aAd
 wMf8VN8S1p3j3Ezc4pCdG5MtMZpLbj9P3kCP0Hczl7QzuYN/J8Cqoob3pWiyK1Nmx
 NOnC4u0btryiK63slfJfmaNi0+/Jztz7qa1jGcuIRX9BjMqNLTG9d7Cu18ZxXC8gA
 xyidCt4i2TtnFWSDZj3TJi+EX7Lirdcn+syJbsGoQnv7BJRSDiwdPsHZ+14oQKb10
 gjADZQwLtyaN/KCmTz7AQzPaxtx5e9PE8HsruRNqX+cC+DHi/8H//IQ93/3NY1fD3
 m5+ptdr0iaMFUBrG4w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [172.30.9.9] ([131.228.32.169]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N6siz-1qpgAl1KRj-018Ms8 for
 <grub-devel@gnu.org>; Mon, 26 Feb 2024 14:55:00 +0100
Message-ID: <f49b9a87-d74d-4e82-9387-b284322df676@gmx.de>
Date: Mon, 26 Feb 2024 14:54:59 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Need help: alternative module inclusion - duplicate symbols
Content-Language: en-GB
To: grub-devel@gnu.org
References: <3de0a942-cf6d-45d6-b60e-031a09b15bb4@gmx.de>
 <CAEaD8JOiknC_v86zm_OcFMwv=Og0nqnOnq0mZS-YkjUvpGJnbw@mail.gmail.com>
In-Reply-To: <CAEaD8JOiknC_v86zm_OcFMwv=Og0nqnOnq0mZS-YkjUvpGJnbw@mail.gmail.com>
X-Provags-ID: V03:K1:mZsi1GwIo/peB7XGcbrSeQ2DZBGI7PGJOgT9yV231UGRUZao0j6
 49F3Apd9v/ww0w1vqICogYc2E4XY4I7np0xv1vN5xCVMDl9mnSkWVqRaDxktz4vGMBNOPfC
 Axt+/iC7Q9zaEJU6JqCdJx2AKLTYAlBCfw9UFYCfmUrdlrHhKZCXwYSQ51i1gQn5g6nKZZo
 tNg4ccwO2Maj5/quy/75Q==
UI-OutboundReport: notjunk:1;M01:P0:REkD28eumjc=;hf61hWMA+Rr2LClhQJlP+dplLwi
 F3hjZBgKDxHwgDgWNwtR5nBf05K+W2C2qZBHHWx1LcstQ9r8VjufwlB+o0jw0NEpL+JctnV7H
 bFFw9/5fvQ/yWfbUlPUwkujd0OWlF32DgOJIW8eQyQ5U7FkdUdjFTscclweIHZUr3U4KkTaDM
 a+BJKXucaljJC1AukIeMOo2GAtS44SjxiqJreWYrZRHI543/bjdeSiV83KIIjseUi1LhvDPIz
 FcXQB/0q3rbN4ExTkSz60wMaOSJMWQ9N+WM2BqDQGb9+kyKG55rTQoDNL2abxPcDgGVr4b8FW
 VQk1NbTapLrqFWXbLIqz+rUOBeaQlAguEwTEm2BVUiPbaHIlWss1oblwiC6qOhzfkGjwj+iNs
 wNxGL0ozYKa73dx0xhHAgyEqIueB8xQFvSw69sxP71+nUCnyvAJ5S1nS5Vdln/bv5BGUi59ZM
 bieyUakHOpwAZ5reIw05tY3JwCAeduIdKEWQusUpRv1wm6GCgfIee3NjmpYrzUjjvxlozttbZ
 eT+ZN3r3bH1SMjGE/3Vvj/Nyxx73pR9LlPdikjei+J09RgYCFoLs2q4hN0VqJjvIYKxH6jz2L
 PBl+b48EQAQ03vF0Oh3gJiSCRBhsG6DUZr5ix4g9K12MdtOANiib+G5r/TA14Y6QyOaZkoXIz
 KVAOrGpH2ssWNboXKyapR04g2wYslxAZXvmfdaDkmowtMH3opCgKLxNgFdrwhtoRG3vJMxnUL
 cStZ3b0oUgJVYI9Aln5yshmuIFtY9t3Pp7ROENh9ypicEHpOUPXEndeP6NLJ7Gv9BeFgZUb8R
 y+lRPtHUxx2a/31FJuGxWj7aLtyCsBoPm1IFxhwW15acM=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Michael Lawnick via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Lawnick <ml.lawnick@gmx.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXNpbmcgZnVuY3Rpb24gcG9pbnRlcnMgc29sdmVzIHRoZSBkdXBsaWNhdGUgc3ltYm9sIHByb2Js
ZW0uCkJ1dCBzdGlsbCB0aGVyZSBpcyBhIHdheSBuZWVkZWQgdG8gZ2V0IHRoZSBpbmZvcm1hdGlv
biBwYXNzZWQgaW50byBidWlsZC4KRlBHQSBpcyBzbyBlc3NlbnRpYWwgaW4gbXkgdXNlIGNhc2Ug
dGhhdCB0aGUgY29uZmlndXJhdGlvbiBtdXN0IGJlCmNvbXBpbGVkLWluLiBCdXQgYXMgdGhlIHNv
dXJjZXMgYXJlIHVuZGVyIGdpdCBhICNkZWZpbmUgaXMgbm90IGEgZ29vZApvcHRpb24uCgpBbSAy
Ni4wMi4yMDI0IHVtIDE0OjM4IHNjaHJpZWIgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua286
Cj4gWW91IGNhbiBhZGQgYSBkaXNwYXRjaGVyIHdoaWNoIHN3aXRjaGVzIGJldHdlZW4gMiBtb2R1
bGVzLiBFLmcuCj4gcmVhbF9kb19zdHVmZiAoLi4uKTsKPiBmYWtlX2RvX3N0dWZmKC4uLik7Cj4K
PiBzdGF0aWMgaW50ICgqZG9fc3R1ZmYpKCAuLi4pOwo+IEFuZCBzd2l0Y2ggcG9pbnRlciBiZXR3
ZWVuIDIgaW1wbGVtZW50YXRpb25zLiBTZWUgdGVybWluYWwgb3V0cHV0IGFuZAo+IGdydWJfeHB1
dHMgZm9yIGV4YW1wbGVzCj4KPiBPbiBNb24sIEZlYiAyNiwgMjAyNCBhdCAxOjUx4oCvUE0gTWlj
aGFlbCBMYXduaWNrIHZpYSBHcnViLWRldmVsCj4gPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6
Cj4+Cj4+IEhpIGdyb3VwLAo+Pgo+PiBob3BlIHlvdSBjYW4gaGVscCBtZToKPj4gSSBoYXZlIG1v
ZHVsZXMgcGNpX2ZwZ2EuYyBhbmQgcGNpX2ZwZ2FfZW11bC5jIHdpdGggc2FtZSBmdW5jdGlvbnMg
aW4KPj4gdGhlbSBidXQgZGlmZmVyZW50IGltcGxlbWVudGF0aW9uLCBvbmUgZm9yIHRoZSByZWFs
IGRldmljZSwgdGhlIG90aGVyCj4+IG9uZSBpcyBqdXN0IGVtdWxhdGluZy4KPj4KPj4gV2hhdCBJ
IG5vdyB3YW50IGlzIGJlaW5nIGFibGUgdG8gaW5jbHVkZSBvbmUgb2YgYm90aCB2ZXJzaW9ucyB0
aHJvdWdoCj4+IGJ1aWxkIGNvbW1hbmQuIEkgc3RhcnRlZCB3aXRoIHRoaXM6Cj4+Cj4+IE1ha2Vm
aWxlLmNvcmUuZGVmOgo+PiAuLi4KPj4gbW9kdWxlID0gewo+PiAgIG5hbWUgPSBwY2lfZnBnYTsK
Pj4gICBjb21tb24gPSBzdGFydGxpYi9ib2FyZC9wY2lfZnBnYS5jOwo+PiAgIGVuYWJsZSA9IGVm
aTsKPj4gfTsKPj4KPj4gbW9kdWxlID0gewo+PiAgIG5hbWUgPSBwY2lfZnBnYV9lbXVsOwo+PiAg
IGNvbW1vbiA9IHN0YXJ0bGliL2JvYXJkL3BjaV9mcGdhX2VtdWwuYzsKPj4gICBlbmFibGUgPSBl
Zmk7Cj4+IH07Cj4+IC4uLgo+Pgo+PiBidXQgdGhlbiBJIGdldCBkdXBsaWNhdGUgc3ltYm9scyBl
cnJvciBldmVuIHdpdGhvdXQgZ2l2aW5nIHBjaV9mcGdhIG9yCj4+IHBjaV9mcGdhX2VtdWwgb24g
dGhlIGJ1aWxkLgo+Pgo+PiBGb3IgdXNpbmcgZGlmZmVyZW50IHBhY2thZ2VzIHRoYW4gJ2NvbW1v
bicgbGlrZSB0aGlzCj4+IG1vZHVsZSA9IHsKPj4gICBuYW1lID0gcGNpX2ZwZ2E7Cj4+ICAgcGNp
X2ZwZ2EgPSBzdGFydGxpYi9ib2FyZC9wY2lfZnBnYS5jOwo+PiAgIGVuYWJsZSA9IGVmaTsKPj4g
fTsKPj4gSSBjb3VsZCBub3QgZmluZCBtZWFucyB0byBnZXQgcGNpX2ZwZ2EgaW5jbHVkZWQuCj4+
Cj4+IFNhbWUgcHJvYmxlbSBpZiB0cnlpbmcgdG8gYXBwcm9hY2ggaXQgdmlhIGRpZmZlcmVudCBl
bmFibGUgZmxhZzogSG93IHRvIGRvPwo+Pgo+PiBDYW4gYW55Ym9keSBoZWxwPyBJbiBkb2NzIEkg
Y291bGRuJ3QgZmluZCB1c2FibGUgaGludHMuCj4+Cj4+IC0tCj4+IEtSCj4+IE1pY2hhZWwKPj4K
Pj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPj4gR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4+IGh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKPgo+Cj4KCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
