Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D65FE94130
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 21:52:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoskH-0007IF-PQ; Fri, 06 Oct 2023 17:52:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoskF-0007Hw-Iu
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:52:27 -0400
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoskD-0002R0-K7
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:52:27 -0400
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-57b68556d6dso1420027eaf.1
 for <grub-devel@gnu.org>; Fri, 06 Oct 2023 14:52:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696629143;
 x=1697233943; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Zcw9SK8LqTXyKyTzdB46xnscq01+f+DVue+hiUQiuPM=;
 b=XKJxV8KTKraPEFGCRxOZkkG1UztcJd327Af8MjXwihU3AzXLGnGQqha7n6RpzuNaNc
 4JyHCMcbT83YXiFCShrP62Tt8bsm+9m/wCl15sXM5N4mmatqupUbZmKvkdbMEObSPL2H
 pkMDc4QGe+tUGaed5Dn20CLNbZxNQXLcgK51MPrHhuaaWw1ruK8meDXKKKoiSJPcCahO
 VqAfZIsGTy1EYDE1PRNCZtxDIqa/sm3aN98Ar0KHmvFD9dseyvFJ08c3zYbham//M2aO
 hKYnsUD9VAX6ROjHxllndVgtpAaxyIh4oMVSrX7rJeJfp7ZYtIBxs3emcspbYjUof8sL
 6tCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696629143; x=1697233943;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Zcw9SK8LqTXyKyTzdB46xnscq01+f+DVue+hiUQiuPM=;
 b=DAnoGMcsDHffCtciue9soSleyP03qi6tRMuRB2O93W8pucf5J3Mn8F30Q1TnBtcoeg
 YV1y60rE4of4MpUldMw73qRc+cL4Fcvh3XNsGuZ9v4HcgG+rNpn//2joykdqC/z2Ze2z
 PZV4oSdCai/MY1nRc+zTtQiBa6EljkT8al3xaLhIYrS3ckZzlSf3uBeq9SjpywU1YA/f
 ObhoqJCFdyEfnBsj/9BBgVzJ5Ma9XDqKA01UFzqApiGPWxjG77tokFDd+4qcnYgXlg4u
 79pRC/8c7PIVAQQpcPO9soqF7lbyzBsMfW7kr4xmpDhvMIDKQ/NHGRkoctOK2wWp3nFv
 wqJg==
X-Gm-Message-State: AOJu0Yzi1vFmV4tMUc9CUYXlsS59I6MXGbbQyCL7f2AymCp25H0tdBa3
 i/1eFDU4lOjJqyeqx4UCC3BzRp/Dt6Nheg34nx0=
X-Google-Smtp-Source: AGHT+IGGg1DFlrce6a0Z1CPhGV8+xHcDWjNtBzf+AJs66ppk2M45fscTuxjPLgQeV/Std9aM33+6BA==
X-Received: by 2002:a4a:9bd2:0:b0:57b:3a07:1820 with SMTP id
 b18-20020a4a9bd2000000b0057b3a071820mr9297183ook.6.1696629143547; 
 Fri, 06 Oct 2023 14:52:23 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 y12-20020a4ad64c000000b0057b43a25deasm519507oos.3.2023.10.06.14.52.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Oct 2023 14:52:23 -0700 (PDT)
Date: Fri, 6 Oct 2023 16:52:08 -0500
From: Glenn Washburn <development@efficientek.com>
To: ValdikSS <iam@valdikss.org.ru>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Message-ID: <20231006165208.39ee1bf9@crass-HP-ZBook-15-G2>
In-Reply-To: <d915475b-57c5-3fcc-81e4-9a3835f46b14@valdikss.org.ru>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
 <96635f88-3d2f-02af-1b81-b0d48b1970c2@valdikss.org.ru>
 <20231006133351.5c796fe0@crass-HP-ZBook-15-G2>
 <d915475b-57c5-3fcc-81e4-9a3835f46b14@valdikss.org.ru>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::c34;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc34.google.com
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

T24gRnJpLCA2IE9jdCAyMDIzIDIzOjI3OjM0ICswMzAwClZhbGRpa1NTIDxpYW1AdmFsZGlrc3Mu
b3JnLnJ1PiB3cm90ZToKCj4gT24gMDYuMTAuMjAyMyAyMTozMywgR2xlbm4gV2FzaGJ1cm4gd3Jv
dGU6Cj4gPiBUaGlzIGdpdmVzIG1lIG1vcmUgY29uZmlkZW5jZSBpbiB1c2luZyAxMjcsIGFsdGhv
dWdoIGl0cyBub3QgY2xlYXIgdG8KPiA+IG1lIHdpdGhvdXQgZGlnZ2luZyBpbiB0aGUgc3lzbGlu
dXggY29kZSB0aGF0IDEyNyBpcyBhY3R1YWxseSBiZWluZwo+ID4gdXNlZCBhcyB0aGUgdHJhbnNm
ZXIgc2l6ZSAob3Igd2hlbiBpdCBpcykuIEl0IGFwcGVhcnMgdG8gYmUgYSBoYXJkIG1heAo+ID4g
dHJhbnNmZXIsIHdoaWNoIG1lYW5zIHRoZSBhY3R1YWwgdHJhbnNmZXIgc2l6ZSBjb3VsZCBiZSBs
b3dlci4gSW4gdGhpcwo+ID4gc2VyaWVzLCB3ZSdyZSB1c2luZyAxMjcgYXMgdGhlIHRyYW5zZmVy
IHNpemUgYWx3YXlzLiBTbyBxdWVzdGlvbnMgdGhhdAo+ID4gd291bGQgaGVscCBjbGVhciB0aGF0
IHVwIGFyZTogd2hlcmUgZG9lcyBNYXhUcmFuc2ZlciB1bHRpbWF0ZWx5IGNvbWUKPiA+IGZyb20g
YW5kIHdoZW4gY2FuIGl0IGJlIGxlc3MgdGhhbiAxMjc/IEhvdyBpcyBkaXNrLm1heHRyYW5zZmVy
IHVzZWQgYW5kCj4gPiB3aGVuIGRvZXMgaXQgbm90IHJlcHJlc2VudCB0aGUgYWN0dWFsIHRyYW5z
ZmVyIHNpemUuCj4gCj4gSSBoYXZlbid0IHN0dWRpZWQgc3lzbGludXggY29kZSBkZWVwbHksIGJ1
dCBpdCBzZWVtcyB0aGV5IGhhdmUgYSAKPiBmYWxsYmFjayBjb2RlIHdoaWNoIGRlY3JlYXNlcyBy
ZWFkaW5nIHNlY3RvciBudW1iZXIgb24gZmFpbHVyZXMgaWYgCj4gbGFyZ2VyIHJlYWRzIHdlcmUg
dW5zdWNjZXNzZnVsLgo+IEdSVUIganVzdCBmYWxscyBiYWNrIHRvIENIUyByZWFkaW5nIGlmIGlu
dDEzX2V4dGVuc2lvbnMgcmVhZCBmYWlsZWQuCj4gCj4gSSd2ZSBjaGVja2VkIHdpdGggc2VhYmlv
cyBkZWJ1Z2dpbmcgY2FwYWJpbGl0aWVzIGluIHFlbXUuCj4gCj4gZGlza19vcCBkPTB4MDAwZjNh
MjAgbGJhPTY1NDQgYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3IGNtZD0yCj4gZGlza19vcCBkPTB4
MDAwZjNhMjAgbGJhPTY2NzEgYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3IGNtZD0yCj4gZGlza19v
cCBkPTB4MDAwZjNhMjAgbGJhPTY3OTggYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3IGNtZD0yCj4g
ZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTY5MjUgYnVmPTB4MDAwMTAwMDAgY291bnQ9MTI3IGNt
ZD0yCj4gZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTcwNTIgYnVmPTB4MDAwMTAwMDAgY291bnQ9
MTI3IGNtZD0yCj4gZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTcxNzkgYnVmPTB4MDAwMTAwMDAg
Y291bnQ9MTI3IGNtZD0yCj4gZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTczMDYgYnVmPTB4MDAw
MTAwMDAgY291bnQ9MTI3IGNtZD0yCj4gZGlza19vcCBkPTB4MDAwZjNhMjAgbGJhPTc0MzMgYnVm
PTB4MDAwMTAwMDAgY291bnQ9MTI3IGNtZD0yCj4gCj4gPiBPaywgdGhpcyBsZW5kcyBtb3JlIHdl
aWdodCB0byBub3QgdGFraW5nIHRob3NlIHZhbHVlcyB0b28gc2VyaW91c2x5Cj4gPiB0aGVuLiBE
byB5b3UgaGF2ZSBhbiBleHBsYW5hdGlvbiBvZiBob3cgeW91IGdvdCBhbiBNQlIgd2l0aCBzZWN0
b3JzID09Cj4gPiAyPyBJIHdvdWxkIGhhdmUgYSBoYXJkIHRpbWUgYmVsaWV2aW5nIHRoYXQgZGVi
aWFuIHdvdWxkIHByb2R1Y2UgdGhhdC4KPiAKPiBUaGF0IHdhcyBqdXN0IGEgcmVndWxhciBhdXRv
bWF0aWMgRGViaWFuIGluc3RhbGxhdGlvbiBpbiBhIFZNIG9uIGEgOEdCIAo+IGRpc2sgc2l6ZS4K
PiBDaGVjayB0aGUgdGhyZWFkCj4gaHR0cHM6Ly9saXN0cy5kZWJpYW4ub3JnL2RlYmlhbi1ib290
LzIwMjMvMDcvbXNnMDAwNDMuaHRtbAoKU3RyYW5nZSwgcGVyaGFwcyB0aGF0J3Mgd29ydGggcmVw
b3J0aW5nIGFzIGEgYnVnIHRvIERlYmlhbi4KCkdsZW5uCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
