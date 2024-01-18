Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56335C47258
	for <grub-devel@archiver.kernel.org>; Thu, 18 Jan 2024 00:51:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQGcl-0002vX-Na; Wed, 17 Jan 2024 19:51:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rQGci-0002vB-LX
 for grub-devel@gnu.org; Wed, 17 Jan 2024 19:51:12 -0500
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rQGcf-0003Gg-5R
 for grub-devel@gnu.org; Wed, 17 Jan 2024 19:51:11 -0500
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 1CD9439DCE2
 for <grub-devel@gnu.org>; Thu, 18 Jan 2024 01:51:26 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id brjF2CUE11kT for <grub-devel@gnu.org>;
 Thu, 18 Jan 2024 01:50:10 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPS id 886D439DCCC
 for <grub-devel@gnu.org>; Thu, 18 Jan 2024 01:50:09 +0100 (CET)
Message-ID: <68f3c032-efc5-44e6-abf5-33aa9b9eddd1@plouf.fr.eu.org>
Date: Thu, 18 Jan 2024 01:49:47 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Conditionally show or hide
 chain and efi menu entries
Content-Language: en-US
To: grub-devel@gnu.org
References: <0bfa8061-1bae-4c30-a746-333919629228@plouf.fr.eu.org>
 <CAEaD8JPkP8OsOKM2-rB5G+Uq0fEFLRr_JvLOn=NXLXc6Ya+dug@mail.gmail.com>
 <160a8964-9c8f-4574-a153-82961f600706@plouf.fr.eu.org>
 <CAEaD8JMJ_6TKYH-C+maV03g6NE25EcpNys8_W=uG2RBYNN4Tcw@mail.gmail.com>
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <CAEaD8JMJ_6TKYH-C+maV03g6NE25EcpNys8_W=uG2RBYNN4Tcw@mail.gmail.com>
Received-SPF: pass client-ip=178.132.17.28;
 envelope-from=pascal@plouf.fr.eu.org; helo=bamako.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTcvMDEvMjAyNCBhdCAxNzo0OCwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6Cj4gTGUgbWVyLiAxNyBqYW52LiAyMDI0LCAxODoxMCwgUGFzY2FsIEhhbWJvdXJnIDxwYXNj
YWxAcGxvdWYuZnIuZXUub3JnPiBhCj4gw6ljcml0IDoKPj4gT24gMTcvMDEvMjAyNCBhdCAwNDox
NSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6Cj4+Pj4gK2lmIFsgIlwkZ3J1
Yl9wbGF0Zm9ybSIgIT0gImVmaSIgXTsgdGhlbgo+Pj4KPj4+IFRoaXMgaXMgbm90IHRoZSByaWdo
dCBjaGVjay4gT25seSAicGMiIHBsYXRmb3JtIHN1cHBvcnRzIGNoYWlubG9hZGluCj4+PiBib290
IHNlY3Rvci4gQWxsIG90aGVyOiBjb3JlYm9vdCwgcWVtdSwgZW11LCBpZWVlMTI3NSwgeGVuIGFu
ZAo+Pj4gbm9uLXg4Ni4gVGhlIG9ubHkgb25lIHdoaWNoIG1pZ2h0IGlzIHhlbl9wdmggYnV0IHRo
aXMgbmVlZHMgdG8gYmUKPj4+IGNoZWNrZWQKCiBGcm9tIAo8aHR0cHM6Ly93aWtpLnhlbnByb2pl
Y3Qub3JnL3dpa2kvVW5kZXJzdGFuZGluZ190aGVfVmlydHVhbGl6YXRpb25fU3BlY3RydW0jUFZI
PjoKCiJUaGlzIGlzIGV4YWN0bHkgd2hhdCBQVkggaXMuIEl04oCZcyBhIGZ1bGx5IFBWIGtlcm5l
bCBtb2RlLCBydW5uaW5nIHdpdGggCnBhcmF2aXJ0dWFsaXplZCBkaXNrIGFuZCBuZXR3b3JrLCBw
YXJhdmlydHVhbGl6ZWQgaW50ZXJydXB0cyBhbmQgdGltZXJzLCAKbm8gZW11bGF0ZWQgZGV2aWNl
cyBvZiBhbnkga2luZCAoYW5kIHRodXMgbm8gcWVtdSksIG5vIEJJT1Mgb3IgbGVnYWN5IGJvb3Qi
CgpJZiBJIHVuZGVyc3RhbmQgY29ycmVjdGx5LCAibm8gQklPUyBvciBsZWdhY3kgYm9vdCIgaW1w
bGllcyBubyBib290IApzZWN0b3IgY2hhaW5sb2FkaW5nLgoKPj4gSSBleHBlY3Qgb3MtcHJvYmVy
IHRvIHJlcG9ydCBib290IHR5cGUgImNoYWluIiBvbmx5IG9uIHBsYXRmb3JtcyB3aGljaAo+PiBz
dXBwb3J0IGNoYWlubG9hZGluZy4gSXNuJ3QgaXQgZW5vdWdoID8KPiAKPiBPcy1wcm9iZXIgaGFz
IG5vIGlkZWEgaG93IHN5c3RlbSBpcyBib290ZWQuIEFuZCBvbmUgb2YgbXkgc3lzdGVtcyBjYW4g
Ym9vdAo+IGFzIGFueSBvZiBjb3JlYm9vdCwgbXVsdGlib290LCBFRkksIFBDIG9yIHhlbi4gVGhl
biBJIGNhbiBydW4gcWVtdSB2ZXJzaW9uCj4gdXNpbmcgd2hvbGUgZGlzay4gVGhpcyB0b2dldGhl
ciBtZWFucyB0aGF0IHRoZSBzYW1lIGRpc2sgY2FuIGJvb3QgaW4gYW55Cj4gd2F5LgoKRmluZSwg
dGhlbiBhc3N1bWUgdGhhdCBvcy1wcm9iZXIgYm9vdCB0eXBlICJjaGFpbiIgYWN0dWFsbHkgbWVh
bnMgIkJJT1MgCmJvb3Qgc2VjdG9yIiBhbmQgc2hvdyBtZW51IGVudHJpZXMgb25seSBpZiBncnVi
X3RhcmdldCA9IHBjID8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
