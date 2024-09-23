Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C2A0CF9C5B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 05:57:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssc4y-000354-QX; Mon, 23 Sep 2024 01:57:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc4u-00034T-O6
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:57:44 -0400
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc4s-0003Ou-PN
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:57:44 -0400
Received: by mail-qt1-x82e.google.com with SMTP id
 d75a77b69052e-457ce5fda1aso32849251cf.1
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 22:57:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727071061;
 x=1727675861; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=KDOEFSsg1La6q2812N+MdYD1HRD6k/ss7vHgJGI6up0=;
 b=oEJsYJUNoodheH/A9wY58B/VLY1bHsNWOZUjDClRBOf+QmKnKLxkcml31eZ87Gi5rr
 KXcz4mSGy09EK2usYZvW9qScmVR9fCP3xW99tzFN5YM6LnNoBVga4A/ugHijLd4s1k0W
 5pvNVSrxBOx2yY+XNCy5m5niZJCHatPfy52bW+lZI6SQr2Q0i6+bDIzP4fVy2WuQKXXC
 Y2+qrATCBuvLA09SCua0QvF7SrQm1lPpKVy3HXHrfbaWDJAovuXwjVx5DSn8sLd535xA
 uO7XHesICnNZIAtlsSfg1tRiLe7qjHSkJPEA3SjBeBrAg/EG9WyWDyoVNdLU4DtZPmNY
 OhrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727071061; x=1727675861;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=KDOEFSsg1La6q2812N+MdYD1HRD6k/ss7vHgJGI6up0=;
 b=ssihnPZUphSnWDFBi87O2os6W49JXHXgw++3TF4NRaffF/ZW9Q2ac127bWo+Z1Ql9o
 XtDVPTv4owmm/JcfLVx9GjQuttEJnP7oV81KjqhD3n+ppg70zHh3ozH9d/2wfyZ4cXx7
 wntbpxaI6gGBQgSQNGi88HmAG6zQUTOG3qkZ8OnAjjJB46rXCBp3upD1EjvHzK8Ht1Hr
 uAGY3EpT7smpC3fKUKsnMgdz9DSsragHkITOyhRL85DXu+MyLcgONBj0yqLd7xsTwJ24
 RQkUAuy0s4NEQR2raS859l/fpVMI2acAiQEsVqwiZYkLyeFhpCHjtyoG6s+omezisd4L
 0mSw==
X-Forwarded-Encrypted: i=1;
 AJvYcCXSWCGKRpcqeA77KVk9DF1R7rVQ3VsTrL+RAzhwsTzdK/NlD6lgXf7sF33Q2FJWXVe0uktHVUk5bp+2@gnu.org
X-Gm-Message-State: AOJu0YzUER8d46aK9PQJG5IzYzObZGszk/5XlUAJcmaqBbD3CX46/iFK
 qa//6NS2F3z40RhSPK0KRUgT09M7v7n27jdXon6nXMnLpn1YCA3cZwQen5wl5Q==
X-Google-Smtp-Source: AGHT+IGx/mpi1+hiBKufI/Ws46DsV1d4vL9fjuP+Q+XDSA9gQ2drDEL4MOz3I7q4VHJb6eHNDd6gIA==
X-Received: by 2002:ac8:7fcc:0:b0:458:35f7:3952 with SMTP id
 d75a77b69052e-45b228a9eeamr184901581cf.40.1727071061294; 
 Sun, 22 Sep 2024 22:57:41 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-45b178f2dd6sm43787271cf.74.2024.09.22.22.57.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 22:57:40 -0700 (PDT)
Date: Mon, 23 Sep 2024 00:57:31 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: dkiper@net-space.pl, phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: [PATCH] tests: Let grub_cmd_cryptomount by default operate in
 /tmp rather than in /
Message-ID: <20240923005731.5f8e3f25@crass-HP-ZBook-15-G2>
In-Reply-To: <9956308756800479343@scdbackup.webframe.org>
References: <1633330877280052563@scdbackup.webframe.org>
 <9956308756800479343@scdbackup.webframe.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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

T24gU3VuLCAxOCBBdWcgMjAyNCAyMzo0MToxNiArMDIwMAoiVGhvbWFzIFNjaG1pdHQiIDxzY2Ri
YWNrdXBAZ214Lm5ldD4gd3JvdGU6Cgo+IEhpLAo+IAo+IGkgcG9zdCB0aGlzIGFzIGJhc2Ugb2Yg
ZGlzY3Vzc2lvbiwgbm90IHlldCBhcyBzaW5jZXJlIHBhdGNoIHByb3Bvc2FsLgo+IAo+IEl0IHNl
ZW1zIGRlc2lyYWJsZSB0byBidW5kbGUgdGhlIHRlbXBvcmFyeSBkYXRhIG9mIGVhY2ggcGFydGlj
dWxhciB0ZXN0Cj4gaW4gdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4gaW4gYSBzaW5nbGUg
ZGlyZWN0b3J5LCBhcyBpdCBzZWVtcwo+IGludGVuZGVkIGJ5IHRoZSBjb2RlIGJ1dCBjdXJyZW50
bHkgaXMgbm90IGFjaGlldmVkLgo+IFNvIGkgcHJvcG9zZSB0byBkZWZhdWx0IFRNUERJUiB0byAi
L3RtcCIgYW5kIHRvIGV4cG9ydCBpdCBhZnRlciBpdAo+IHdhcyBhdWdtZW50ZWQgYnkgYSB0ZXN0
IHNwZWNpZmljIHN1YmRpcmVjdG9yeSBjb21wb25lbnQuCgpJIHRoaW5rIGEgbG90IG9mIHlvdXIg
aGVhZGFjaGVzIGNvbWVzIGZyb20gbm90IGV4cG9ydGluZyBUTVBESVIgaW4gdGhlCnNoZWxsIHRo
YXQgcnVucyB0aGUgbWFrZSBjaGVjay4gVGhpcyBpcyBhbiB1bmRvY3VtZW50ZWQgYXNzdW1wdGlv
biBvZgp0aGUgY29kZS4gRGVmYXVsdGluZyB0byBUTVBESVIgdG8gL3RtcCBhcyB5b3UncmUgc3Vn
Z2VzdGluZyBzZWVtcyBsaWtlCmEgZ29vZCBpZGVhLgoKPiAKPiBJbiBvcmRlciB0byBsZXQgdGVz
dHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4gZmluYWxseSByZW1vdmUgdGhpcyB3b3JrCj4gZGly
ZWN0b3J5LCB3ZSBjYW4gZWl0aGVyIGRvICJybSAtcmYiIG9yIGxldCB0aGUgc3Vib3JkaW5hdGUg
d29ya2VycyBjbGVhbgo+IHVwIHRoZWlyIHdvcmsgZGlyZWN0b3JpZXMgd2hpY2ggdGhleSBjcmVh
dGUgYXMgc3ViZGlyZWN0b3JpZXMuCj4gSSBhbSBpbiBmYXZvciBvZiB0aGUgbGF0dGVyLgo+IAo+
IFRoaXMgaW1wbGllcyBhIHBvc3NpYmx5IGludHJ1c2l2ZSBjaGFuZ2UgaW4KPiAgIHRlc3RzL3V0
aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbgo+IHdoZXJlIGkgcHJvcG9zZSB0byBkcm9wIHRo
ZSBldmFsdWF0aW9uIG9mIGEgdmFyaWFibGUgbmFtZWQgUkVULCB3aGljaCBpCj4gY2Fubm90IGZp
bmQgdG8gYmUgc2V0IG9yIHVzZWQgYW55d2hlcmUgaW4gdGhlIGdpdCByZXBvIHRyZWUuCgpZb3Ug
Y2F1Z2h0IGFuIG92ZXJzaWdodCBvbiBteSBwYXJ0LiBUaGUgZmlyc3QgbGluZSBvZiB0aGUgY2xl
YW51cCgpCmZ1bmN0aW9uIHNob3VsZCBiZSAnUkVUPSIkPyInLiBTaW5jZSBjbGVhbnVwIGlzIG9u
bHkgY2FsbGVkIG9uIGVycm9yIG9yCmV4aXQsICQ/IHdpbGwgdGVsbCB3aGV0aGVyIHRoZSBzY3Jp
cHQgaXMgZXhpdGluZyBpbiBlcnJvciBvciBub3QuIElmIGl0CmV4aXRzIGluIGVycm9yLCB3ZSBk
b24ndCB3YW50IHRvIGNsZWFudXAgdGhlIHRlc3Qgc28gdGhhdCBpdCBjYW4gYmUKZnVydGhlciBk
ZWJ1Z2dlZC4KCj4gQW5vdGhlciBjaGFuZ2Ugd291bGQgYmUgaW4KPiAgIHRlc3RzL3V0aWwvZ3J1
Yi1zaGVsbC5pbgo+IHdoZXJlIGkgcHJvcG9zZSB0byBmaW5hbGx5IHJlbW92ZSB0aGUgd29yayBk
aXJlY3RvcnkuCj4gSW4gb3JkZXIgdG8gYXZvaWQgbGFyZ2UgY29sYXRlcmFsIGRhbWFnZSwgaSBw
cm9wb3NlIHJtZGlyIHJhdGhlciB0aGFuCj4gInJtIC1yZiIuIChJZiBkZWJyaXMgcmVtYWlucyBp
biB0aGUgd29yayBkaXJlY3RvcnkgdGhhbiB0aGlzIHNob3VsZCBiZQo+IGludmVzdGlnYXRlZCBi
eSB0aGUgdXNlci4pCgpJJ20gZmluZSB3aXRoIHRoaXMuCgo+IAo+IEZpbmFsbHkgaSBwcm9wb3Nl
IHRvIHJlbW92ZSBhIHJlZ3VsYXIgZmlsZSB3aGljaCB0aGUgbGFzdCB0ZXN0IG9mCj4gZ3J1Yl9j
bWRfY3J5cHRvbW91bnQuaW4gY3VycmVudGx5IGxlYXZlcyBpbiAvdG1wLgoKU291bmRzIGdvb2Qu
Cgo+IAo+IEkgYWRkIGEgZGlmZiB0byB0aGUgY29kZSB3aGljaCBub3cgd29ya3MgZm9yIG1lIGFu
ZCBsZWF2ZXMgbm8gZGVicmlzCgpJJ3ZlIHJld29ya2VkIHRoaXMgaW50byBzZXZlcmFsIHBhdGNo
ZXMgd2l0aCBzb21lIGltcHJvdmVtZW50cy4gSSB0aGluawppdCBzaG91bGQgd29yayBmb3IgeW91
LCBidXQgbGV0IG1lIGtub3cgaWYgeW91IGhhdmUgaXNzdWVzIG9yIGNvbW1lbnRzLgoKR2xlbm4K
Cj4gaW4gL3RtcCBhZnRlcgo+ICAgbWFrZSBjaGVjayBURVNUUz1ncnViX2NtZF9jcnlwdG9tb3Vu
dAo+IEluIGNhc2Ugc29tZWJvZHkgZmluZHMgcGFydHMgb2YgaXQgdXNlZnVsOgo+ICAgU2lnbmVk
LW9mZi1ieTogVGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0Pgo+IAo+IAo+IEhhdmUg
YSBuaWNlIGRheSA6KQo+IAo+IFRob21hcwo+IAo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+IAo+IGRpZmYg
LS1naXQgYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbiBiL3Rlc3RzL2dydWJfY21kX2Ny
eXB0b21vdW50LmluCj4gaW5kZXggZjRkOGYzNTQ3Li41Y2U5N2ZhMDYgMTAwNjQ0Cj4gLS0tIGEv
dGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4KPiArKysgYi90ZXN0cy9ncnViX2NtZF9jcnlw
dG9tb3VudC5pbgo+IEBAIC0zNyw2ICszNyw4IEBAIGZpCj4gCj4gIENPTU1PTl9PUFRTPScke1Y6
Ky0tZGVidWc9JFZ9IC0tY3Mtb3B0cz0iLS1wYmtkZi1mb3JjZS1pdGVyYXRpb25zIDEwMDAiJwo+
IAo+ICtkZWJ1Zz0ke0dSVUJfU0hFTExfREVGQVVMVF9ERUJVRzotJEdSVUJfVEVTVF9ERUZBVUxU
X0RFQlVHfQo+ICsKPiAgX3Rlc3RjYXNlKCkgewo+ICAgICAgbG9jYWwgRVhQRUNURURSRVM9JDEK
PiAgICAgIGxvY2FsIExPR1BSRUZJWD0kMgo+IEBAIC00NiwxMCArNDgsMjIgQEAgX3Rlc3RjYXNl
KCkgewo+IAo+ICAgICAgIyBDcmVhdGUgYSBzdWJkaXIgaW4gVE1QRElSIGZvciBlYWNoIHRlc3Rj
YXNlCj4gICAgICBfVE1QRElSPSRUTVBESVIKPiAtICAgIFRNUERJUj0kVE1QRElSL2BlY2hvIC1u
ICIkKGRhdGUgKyVzKS4kTE9HUFJFRklYIiB8IHNlZCAtZSAncyxbIC9dLF8sZycgLWUgJ3MsOiQs
LGcnYAo+ICsgICAgVE1QRElSPSIke1RNUERJUjotL3RtcH0iL2BlY2hvIC1uICIkKGRhdGUgKyVz
KS4kTE9HUFJFRklYIiB8IHNlZCAtZSAncyxbIC9dLF8sZycgLWUgJ3MsOiQsLGcnYAo+ICsgICAg
ZXhwb3J0IFRNUERJUgo+ICAgICAgbWtkaXIgLXAgIiRUTVBESVIiCj4gCj4gICAgICBvdXRwdXQ9
YCIkQCIgMj4mMWAgfHwgcmVzPSQ/Cj4gKwo+ICsgICAgaWYgWyAteiAiJGRlYnVnIiBdOyB0aGVu
Cj4gKyAgICAgICAgaWYgISBybWRpciAiJFRNUERJUiIgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCj4g
KyAgICAgICAgICAgIGVjaG8KPiArICAgICAgICAgICAgZWNobyAiTm90ZTogVGVtcG9yYXJ5IGRp
cmVjdG9yeSBjYW5ub3QgYmUgcmVtb3ZlZDoiCj4gKyAgICAgICAgICAgIGVjaG8gIiAgICAgICAg
JFRNUERJUiIKPiArICAgICAgICAgICAgZWNobyAiICAgICAgUGxlYXNlIGluc3BlY3QgYW5kIHJl
bW92ZSBtYW51YWxseS4iCj4gKyAgICAgICAgICAgIGVjaG8KPiArICAgICAgICBmaQo+ICsgICAg
ZmkKPiArICAgIHVuc2V0IFRNUERJUgo+ICAgICAgVE1QRElSPSRfVE1QRElSCj4gCj4gICAgICBp
ZiBbICIkcmVzIiAtZXEgIiRFWFBFQ1RFRFJFUyIgXTsgdGhlbgo+IEBAIC0xODIsNCArMTk2LDYg
QEAgZXZhbCB0ZXN0Y2FzZSAiJ0xVS1MyIHRlc3Qgd2l0aCBzZWNvbmQga2V5IHNsb3QgYW5kIGZp
cnN0IHNsb3QgdXNpbmcgZGlmZmVyZW50IHAKPiAgICAgIEBidWlsZGRpckAvZ3J1Yi1zaGVsbC1s
dWtzLXRlc3RlciAkTFVLUzJfQ09NTU9OX09QVFMgJENPTU1PTl9PUFRTIFwKPiAgICAgICAgICAi
LS1jcy1zY3JpcHQ9JyRjc3NjcmlwdCciCj4gCj4gK3Rlc3QgLW4gIiRkZWJ1ZyIgfHwgcm0gIiRj
c3NjcmlwdCIKPiArCgpMb29rcyBnb29kLgoKPiAgZXhpdCAwCj4gZGlmZiAtLWdpdCBhL3Rlc3Rz
L3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1s
dWtzLXRlc3Rlci5pbgo+IGluZGV4IGIyYThhOTFiNC4uMjBlYmVjYWNmIDEwMDY0NAo+IC0tLSBh
L3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbgo+ICsrKyBiL3Rlc3RzL3V0aWwv
Z3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbgo+IEBAIC0xNDYsNyArMTQ2LDcgQEAgY2xlYW51cCgp
IHsKPiAgICAgIGlmIFsgLWUgIiRsdWtzZGV2IiBdOyB0aGVuCj4gICAgICAgICAgY3J5cHRzZXR1
cCBjbG9zZSAiJGx1a3NkZXYiCj4gICAgICBmaQo+IC0gICAgaWYgWyAteiAiJGRlYnVnIiBdICYm
IFsgIiR7UkVUOi0xfSIgLWVxIDAgXTsgdGhlbgo+ICsgICAgaWYgWyAteiAiJGRlYnVnIiBdIDsg
dGhlbgo+ICAgICAgICAgIHJtIC1yZiAiJGx1a3N0ZXN0ZGlyIiB8fCA6Cj4gICAgICBmaQo+ICB9
Cj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiBiL3Rlc3RzL3V0aWwvZ3J1
Yi1zaGVsbC5pbgo+IGluZGV4IGFlNWY3MTFmZS4uOThmN2U3Mzk0IDEwMDY0NAo+IC0tLSBhL3Rl
c3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgo+ICsrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgo+
IEBAIC03MTEsNiArNzExLDcgQEAgdGVzdCAtbiAiJGRlYnVnIiB8fCBybSAtZiAiJHtpc29maWxl
fSIKPiAgdGVzdCAtbiAiJGRlYnVnIiB8fCBybSAtcmYgIiR7cm9tX2RpcmVjdG9yeX0iCj4gIHRl
c3QgLW4gIiRkZWJ1ZyIgfHwgcm0gLWYgIiR7dG1wZmlsZX0iICIke2NmZ2ZpbGV9IiAiJHtnb3V0
ZmlsZX0iCj4gIHRlc3QgLW4gIiRkZWJ1ZyIgfHwgcm0gLWYgIiR3b3JrX2RpcmVjdG9yeS9ydW4u
c2giCj4gK3Rlc3QgLW4gIiRkZWJ1ZyIgfHwgcm1kaXIgIiR3b3JrX2RpcmVjdG9yeSIKPiAKPiAg
ZXhpdCAkcmV0Cj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
