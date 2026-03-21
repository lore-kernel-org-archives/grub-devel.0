Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B45F01094461
	for <grub-devel@archiver.kernel.org>; Sat, 21 Mar 2026 08:25:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w3rd5-0005zD-P5; Sat, 21 Mar 2026 04:24:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@ziyao.cc>) id 1w3rd1-0005yz-H4
 for grub-devel@gnu.org; Sat, 21 Mar 2026 04:24:15 -0400
Received: from sender4-op-o14.zoho.com ([136.143.188.14])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@ziyao.cc>) id 1w3rcy-0004fm-Vr
 for grub-devel@gnu.org; Sat, 21 Mar 2026 04:24:15 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1774081447; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=D2KTJqbG0lR7iHd5r3OlEeTn26NiDA6lq01WqQqP4FPaBvCdLiJl0v1JmBo3W5jz7LCOMs7czBdiZqLcK1Lv4qJNZEnCEXdaKbLiygXC+AijI8dNxgvCjA/gftQLth9/K5/MX0dwvFhmjJWmBOai6bzum1uo2cWqZbcXMsogZVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1774081447;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=6VgzlO+sg66DvxVwcT+pdGz8tvZlKYmKiXrnvdbiXyg=; 
 b=TqaAGtVN6w/pBwQeH6YJAe3RGGcKFd/sls2LPyDNOhG+E3thCK+9l2VmUIs9skQEcBSlXu+bOP0enyrq8uEoObJUTPYe466F23+oXZKA2kZ0+5beUPJvFbJnnyFPftFtbU4p0UnBYgCxfwTniiq6VtorFS45xwmS5tNgZpEr+iU=
ARC-Authentication-Results: i=1; mx.zohomail.com; dkim=pass  header.i=ziyao.cc;
 spf=pass  smtp.mailfrom=me@ziyao.cc;
 dmarc=pass header.from=<me@ziyao.cc>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1774081447; 
 s=zmail; d=ziyao.cc; i=me@ziyao.cc;
 h=Date:Date:From:From:To:To:Cc:Cc:Subject:Subject:Message-ID:References:MIME-Version:Content-Type:In-Reply-To:Message-Id:Reply-To;
 bh=6VgzlO+sg66DvxVwcT+pdGz8tvZlKYmKiXrnvdbiXyg=;
 b=kwfBBJrQYsowKmC4ZTEI3v+6ROJz7eVdaGJG5U1z7ilxj+beiyI35+VKrTGizLtd
 GiRuBIrDLFK62f0kPqqMcuF2vvM1NnDQg36e4KX0f8nxw6riAy684QjrfFU/QktQ+gy
 hxHW1jGDnGqkQ+XzSow7sAnNvqWhwNCTiEMMA0tM=
Received: by mx.zohomail.com with SMTPS id 1774081444690708.8023977112244;
 Sat, 21 Mar 2026 01:24:04 -0700 (PDT)
Date: Sat, 21 Mar 2026 08:23:58 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Use medany instead of large model for RISCV
Message-ID: <ab5VnutXW8ubjfdX@pie>
References: <20260320144415.411971-1-tgamblin@baylibre.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260320144415.411971-1-tgamblin@baylibre.com>
X-ZohoMailClient: External
Received-SPF: pass client-ip=136.143.188.14; envelope-from=me@ziyao.cc;
 helo=sender4-op-o14.zoho.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Yao Zi via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Yao Zi <me@ziyao.cc>, jason@montleon.com,
 Trevor Gamblin <tgamblin@baylibre.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXIgMjAsIDIwMjYgYXQgMTA6NDQ6MTVBTSAtMDQwMCwgVHJldm9yIEdhbWJsaW4g
d3JvdGU6Cj4gRnJvbTogSmFzb24gTW9udGxlb24gPGphc29uQG1vbnRsZW9uLmNvbT4KPiAKPiBV
cHN0cmVhbS1TdGF0dXM6IFN1Ym1pdHRlZCBbaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3Mv
PzY1OTA5XQo+IAo+IFNpZ25lZC1vZmYtYnk6IEphc29uIE1vbnRsZW9uIDxqYXNvbkBtb250bGVv
bi5jb20+Cj4gU2lnbmVkLW9mZi1ieTogVHJldm9yIEdhbWJsaW4gPHRnYW1ibGluQGJheWxpYnJl
LmNvbT4KPiAtLS0KPiBXZSBoYXZlIHJlY2VudGx5IGFkZGVkIHRoaXMgdG8gdGhlIG9wZW5lbWJl
ZGRlZC1jb3JlIGxheWVyIHRvIGhlbHAgd2l0aCBSSVNDLVYKPiBidWlsZHMgb24gY2VydGFpbiBw
bGF0Zm9ybXMgKGUuZy4gdGhlIFZpc2lvbkZpdmUgMikuIEkgaGF2ZSBsZWZ0IHRoZSBwYXRjaCBh
cyBpdAo+IGlzIHRoZXJlLCBpbmNsdWRpbmcgdGhlIGxpbmsgdG8gdGhlIG9yaWdpbmFsIGJ1ZyBz
dWJtaXNzaW9uIGFuZCB0aGUgYXV0aG9yJ3MKPiBhdHRyaWJ1dGlvbi4gSmFzb24sIGlmIHlvdSB3
b3VsZCBsaWtlIHRvIGNoYW5nZSB0aGUgYXR0cmlidXRpb24gb3IgYW55dGhpbmcKPiBhYm91dCB0
aGUgcGF0Y2gsIGxldCBtZSBrbm93IGFuZCBJIGNhbiByZS1zdWJtaXQuCgpIb3dldmVyIG9uIHJp
c2N2NjQsIG1lZGFueSBtZW1vcnkgbW9kZWwgb25seSBhbGxvd3MgYWRkcmVzc2luZyBpbiArLTJH
aUIKcmFuZ2UsIHdoaWxlIGxhcmdlIG1lbW9yeSBtb2RlbCBjb3VsZCBpbmRleCB0aGUgd2hvbGUg
NjQtYml0IGFkZHJlc3MKc3BhY2UuIFRoaXMgcGF0Y2ggd291bGQgYnJlYWsgY2FzZXMgdGhhdCBn
cnViIGNvcmUgYW5kIGR5bmFtaWNhbGx5CmxvYWRlZCBtb2R1bGVzIChpLmUuIEVGSSBtZW1vcnkg
YWxsb2NhdGVkIHdpdGggdHlwZSBFRklfTE9BREVSX0NPREUpIGFyZQpsb2NhdGVkIHRvbyBmYXIg
YXdheSB0byBhZGRyZXNzIGVhY2ggb3RoZXIgd2l0aCBtZWRhbnkgY29kZSBtb2RlbC4KClRoZSBp
c3N1ZSByZXBvcnRlZCBpbiB5b3VyIGxpbmsgaXMgcmVsYXRlZCB0byBoYW5kbGluZyBvZiBSX1JJ
U0NWX0FMSUdOCnJlbG9jYXRpb25zLCB3aGljaCBzaG91bGRuJ3QgaGFwcGVuIGFueW1vcmUgaW4g
R3J1YiAyLjE0KyBhcyBjb21taXQKOGZlZjUzM2NmNjk1ICgiY29uZmlndXJlOiBBZGQgLW1uby1y
ZWxheCBvbiByaXNjdioiKSBpcyBhIGZpeCBmb3IgaXQuCgpUaGFua3MsCllhbyBaaQoKPiAgY29u
ZmlndXJlLmFjIHwgNiArKysrLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJl
LmFjCj4gaW5kZXggZDE5ZmI2MjVkLi4yYTA3MGM1NzcgMTAwNjQ0Cj4gLS0tIGEvY29uZmlndXJl
LmFjCj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAgLTE2NzUsNyArMTY3NSw3IEBAIGZpXQo+ICAK
PiAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyIKPiAgCj4gLWlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9
IHg4Nl82NCB8fCB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSBzcGFyYzY0IHx8IHRlc3QgIiR0YXJnZXRf
Y3B1IiA9IHJpc2N2NjQgOyB0aGVuCj4gK2lmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHg4Nl82NCB8
fCB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSBzcGFyYzY0IDsgdGhlbgo+ICAgICMgVXNlIGxhcmdlIG1v
ZGVsIHRvIHN1cHBvcnQgNEcgbWVtb3J5Cj4gICAgQUNfQ0FDSEVfQ0hFQ0soW3doZXRoZXIgb3B0
aW9uIC1tY21vZGVsPWxhcmdlIHdvcmtzXSwgZ3J1Yl9jdl9jY19tY21vZGVsLCBbCj4gICAgICBD
RkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tY21vZGVsPWxhcmdlIgo+IEBAIC0xNjg1LDkgKzE2ODUs
MTEgQEAgaWYgdGVzdCAiJHRhcmdldF9jcHUiID0geDg2XzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1
IiA9IHNwYXJjNjQgfHwgdGVzdCAiJHRhcmdldF8KPiAgICBdKQo+ICAgIGlmIHRlc3QgIngkZ3J1
Yl9jdl9jY19tY21vZGVsIiA9IHh5ZXM7IHRoZW4KPiAgICAgIFRBUkdFVF9DRkxBR1M9IiRUQVJH
RVRfQ0ZMQUdTIC1tY21vZGVsPWxhcmdlIgo+IC0gIGVsaWYgdGVzdCAiJHRhcmdldF9jcHUiID0g
c3BhcmM2NCB8fCB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSByaXNjdjY0OyB0aGVuCj4gKyAgZWxpZiB0
ZXN0ICIkdGFyZ2V0X2NwdSIgPSBzcGFyYzY0OyB0aGVuCj4gICAgICBUQVJHRVRfQ0ZMQUdTPSIk
VEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1tZWRhbnkiCj4gICAgZmkKPiArZWxpZiB0ZXN0ICIkdGFy
Z2V0X2NwdSIgPSByaXNjdjY0IDsgdGhlbgo+ICsgICAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9D
RkxBR1MgLW1jbW9kZWw9bWVkYW55Igo+ICBmaQo+ICAKPiAgIyBTdGFjayBzbWFzaGluZyBwcm90
ZWN0b3IuCj4gLS0gCj4gMi41My4wCj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2
ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
