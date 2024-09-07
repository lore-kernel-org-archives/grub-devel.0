Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C9CA9E6FE53
	for <grub-devel@archiver.kernel.org>; Sat,  7 Sep 2024 08:32:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smqrG-0007ns-Q4; Sat, 07 Sep 2024 04:31:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1smqrF-0007mw-J3
 for grub-devel@gnu.org; Sat, 07 Sep 2024 04:31:49 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1smqrD-0005Zn-RF
 for grub-devel@gnu.org; Sat, 07 Sep 2024 04:31:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1725697892; x=1726302692; i=scdbackup@gmx.net;
 bh=1NcY0MNYbgooW1POGsry5y5AapFEQzEE14RhQUYIaGU=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=nin7nbCKug2mVBdGB9CXpTcdB8GUdlJRWPOsdGWIi9iH2mb0zTzF8tU/NxsUWfQE
 Rb9ne7PXxl2XZkH9DJ5ABQFBN3eSCAHSnIxRzR7Ua7uAuBBrZvdE0JOMOLqbf0iJk
 4kYAjHDZiTdr7qaNsZDFORfg5LuZ58xF3XeAlE5+SZ5xGDK3bP3aw7Ve3wLdZckvo
 CYBIVh20LRN/deuj+RMnoB9srphZdo78AxeZ8bZcV/OBwmxdv67WZfuPuqicmzGjD
 rK5Sjj0zw2gKsaPlKUE2Ixi9iHGtu0LRaNSvb8fQYqffStg+0809q2MBCi3cGAY14
 HoC0n88Tdg/kuGQ+Gw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.172.163]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MKKUp-1sSpX12Lnj-00RBuR; Sat, 07 Sep 2024 10:31:32 +0200
Date: Sat, 07 Sep 2024 10:30:45 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
References: <85fba0d5-de51-4736-9252-13576664cbc2@plouf.fr.eu.org>
In-Reply-To: <85fba0d5-de51-4736-9252-13576664cbc2@plouf.fr.eu.org>
Message-Id: <29963309928969934189@scdbackup.webframe.org>
X-Provags-ID: V03:K1:bzFwOkbmccO7Oh8ATOjX32yNZhFG46vxXYGpjbF6be+4CcmseYr
 hg+gASpStA8grIzp5EpmukyJ23hHSsM6ydYQwB0FZBVdVSJaGRhvsL0rlujMRwQqjL36hh0
 b+0dbbZ+X/+6FVMM+m+4pgqRuMT80+SFmfOoPvvl4nNadVR0eo3fO8fAjdwYIQunrMoVM64
 RjAJ32VWscCKVSeue+YxA==
UI-OutboundReport: notjunk:1;M01:P0:Abh1pXBjkDk=;ThbpqS7KEQ7jzVQrKB42Yj2Al7P
 fGA8vD03rfUlud2KP6hHc/0ivcILWZG/nNAfet/MB6Hr8g+gI7NwTLureR5O/iUubsLQmxtkR
 4U1yKjxoQuuhGoseCunkh9XwAk5f4KcMDXmf73Bc5XH5u1fvRgPLQ4zIRcQ+xtpX7k+isTW4a
 RSuMiglgFJPuhrcy3dyvaoSVXwj2SNGxCu7equ27ShcT8MuvE6GrQB1c1D2u6haLQgt8PnyEE
 N8EbRqmhtEavqN8weIcgken8mBx1vxnLndMe4j94IR7SuLWGy0OdPXyh+nWzTeFAQbeG/7d8L
 g7mfwbcKz48rT+uOQSRsp4/o8iarTGPGjNf5cvlAMEbWisqj/fuqv0JrnOcKxCl/LWX70cFyz
 kgTzSq4XUSCe+2kFq9ueOHLZ+3EqwyVeU4AJVv1jF+dIptxFft72/Tn5rdxwDqtJdKBKyMnri
 92wpkmcf943t/LyRJ10NDJQgioZmT9a4cfNoWRna1S9ezpLi3SlSD4tVM7dtUoksR36tldi5Z
 1erO40NloYlVQheugjEYDzqTNps+n/ne7NLqqti9UBKEZgQ+/+hH9wOAM0I58Ir3riornzuho
 tF6DfY3Bq7H8G9yL5xjDVkhp+v4IR3+LPxILLCPjoot8jbdFXRGFx0woT3TAibJgAmJL+ATIn
 oyZRiJlkOJot3TRpfCBniy4aGDWNa733k0BEqB8/xfvShr/Qou2jZrnR8mORv+0UFgmknXhF9
 xvz1Lawj7aype2u49LWAyI7J/RMCvEykLXrxIrYFGpKHrHRGT1XDcO+Y57xVE+ZejRGD28Nli
 E+xk5Ev5rQWOn8MTBHmj63udSDQoIhbU+42N/Z6pV0ZsvmoyaD2WizXndu1H3QpvQaJZuJhJA
 XJ/4Ga7FAnBMOEw==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, safinaskar@zohomail.com, pete@akeo.ie,
 adrian15sgd@gmail.com, adrian.gibanel@btactic.com, pascal@plouf.fr.eu.org
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpQYXNjYWwgSGFtYm91cmcgd3JvdGU6Cj4gV2hlbgo+IGJvb3RpbmcgZnJvbSBhIEVGSSBw
YXJ0aXRpb24gb24gYSByZWd1bGFyIGRpc2ssIHRoZW4gJHJvb3QgaXMgc2V0IHRvIHRoZQo+IEVG
SSBwYXJ0aXRpb24gKGhkWCxZKS4gV2hlbiBib290aW5nIGZyb20gYSBFRkkgRWwgVG9yaXRvIGlt
YWdlIG9uIGEgQ0QsCj4gdGhlbiAkcm9vdCBpcyBzZXQgdG8gdGhlIHdob2xlIENEIChjZFgpLCBh
bmQgdGhlIEVsIFRvcml0byBpbWFnZSBpcyBub3QKPiB2aXNpYmxlLgoKVGhhdCdzIGEgc3VycHJp
c2UgdG8gbWUuCgpJIHdyb3RlIChiZWZvcmUga25vd2luZyB0aGlzIGluZm9ybWF0aW9uKToKPiA+
IEkgY2FuIGNvbmZpcm0gdGhhdCBtYW55IGRpc3RybyBJU09zIGhhdmUgYSBjb3B5IG9mIHRoZSBm
aWxlIHRyZWUgb2YgdGhlaXIKPiA+IEVGSSBzeXN0ZW0gcGFydGl0aW9uIGFzIGZpbGUgdHJlZSAi
L0VGSS9ib290IiBpbiB0aGUgSVNPIDk2NjAgZmlsZXN5c3RlbS4KPiA+IFRoaXMgY29weSBub3Jt
YWxseSBwbGF5cyBubyByb2xlIGluIGJvb3RpbmcKClBhc2NhbCBIYW1ib3VyZyB3cm90ZToKPiBJ
dCBwbGF5cyBhIHJvbGUgaW4gRGViaWFuIElTT2h5YnJpZCBpbWFnZXMgd2hlbiBib290aW5nIGZy
b20gQ0Qgd2l0aCBhCj4gbW9ub2xpdGhpYyBzaWduZWQgR1JVQiBpbWFnZSB3aGljaCBmZXRjaGVz
IGFuIGVhcmx5IGdydWIuY2ZnIGluIHRoZSBFRkkKPiBwYXJ0aXRpb24sIGJlY2F1c2UgR1JVQiBk
b2VzIG5vdCBzZWUgdGhlIEVsIFRvcml0byBpbWFnZSBhbmQgY2FuIHJlYWQKPiB0aGUgZWFybHkg
Z3J1Yi5jZmcgb25seSBmcm9tIHRoZSBJU08gOTY2MCBmaWxlc3lzdGVtLgoKSSB3YXMgZGlzYmVs
aWV2aW5nIGVub3VnaCB0byBtYWtlIGEgRFZEK1JXIGZyb20KZGViaWFuLTEyLjcuMC1hbWQ2NC1u
ZXRpbnN0LmlzbyB3aXRoIC9FRkkvZGViaWFuL2dydWIuY2ZnIHJlbW92ZWQgZnJvbQp0aGUgSVNP
IGZpbGVzeXN0ZW06CgogIHhvcnJpc28gLWluZGV2IGRlYmlhbi0xMi43LjAtYW1kNjQtbmV0aW5z
dC5pc28gXAogICAgICAgICAgLW91dGRldiAvZGV2L3NyMyBcCiAgICAgICAgICAtYmxhbmsgYXNf
bmVlZGVkIFwKICAgICAgICAgIC1ybSAvRUZJL2RlYmlhbi9ncnViLmNmZyAtLSBcCiAgICAgICAg
ICAtYm9vdF9pbWFnZSBhbnkgcmVwbGF5IFwKICAgICAgICAgIC1hc3Nlc3NfaW5kZXZfZmVhdHVy
ZXMgcmVwbGF5CgpJbmRlZWQgd2hlbiBib290aW5nIHRoaXMgRFZEIG9uIHJlYWwgaXJvbiwgaSBl
bmQgdXAgYXQgYSAiZ3J1Yj4iIHByb21wdC4KVGhlIG9yaWdpbmFsIGRlYmlhbi0xMi43LjAtYW1k
NjQtbmV0aW5zdC5pc28gcHV0IGxhdGVyIG9uIHRoZSBzYW1lIERWRApib290cyB0byB0aGUgaW5z
dGFsbGVyIG1lbnUuCgpUaGVyZSByZW1haW5zIG15IGN1cmlvc2l0eSB3aHkgdGhpcyBkaWZmZXJl
bmNlIGJldHdlZW4gYm9vdGluZyB2aWEKRWwgVG9yaXRvIGFuZCB2aWEgcGFydGl0aW9uIHRhYmxl
IGZyb20gdGhlIHNhbWUgRkFUIGZpbGVzeXN0ZW0gZXhpc3RzCmFuZCB3aGV0aGVyIHRoaXMgaXMg
YSBidWcuCihXZWxsLCBieSB0cmFkaXRpb24gaXQgcHJvYmFibHkgaXMgYSBmZWF0dXJlIG5vdy4p
CgoKSGF2ZSBhIG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
