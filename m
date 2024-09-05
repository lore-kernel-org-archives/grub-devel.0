Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CEABFCD5BC4
	for <grub-devel@archiver.kernel.org>; Thu,  5 Sep 2024 12:54:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smBzr-0001u8-Lf; Thu, 05 Sep 2024 08:53:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1smBzp-0001ts-Ff
 for grub-devel@gnu.org; Thu, 05 Sep 2024 08:53:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1smBzm-0000bb-ME
 for grub-devel@gnu.org; Thu, 05 Sep 2024 08:53:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35226 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78689AbkIEMxr (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Sep 2024 14:53:47 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Sep 2024 14:53:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v5 1/5] Import libgcrypt 1.10.3
Message-ID: <20240905125346.dolxv5pslkywfwtz@tomti.i.net-space.pl>
References: <20240903172934.26772-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240903172934.26772-1-phcoder@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gVHVlLCBTZXAgMDMsIDIwMjQgYXQgMDg6Mjk6MzBQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBXZSBjdXJyZW50bHkgdXNlIGFuIG9sZCB2ZXJzaW9uIG9mIGxpYmNyeXB0
IHdoaWNoCj4gcmVzdWx0cyBpbiB1cyBoYXZpbmcgZmV3ZXIgY2lwaGVycyBhbmQgbWlzc2luZyBv
biBtYW55Cj4gb3RoZXIgaW1wcm92ZW1lbnRzLgo+Cj4gU2lnbmVkLW9mZi1ieTogVmxhZGltaXIg
U2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+CgpOb3cgYXQgbGVhc3QgaXQgYnVpbGRzIGJ1
dC4uLgoKQ291bGQgeW91IHVwZGF0ZSBsaWJnY3J5cHQgdG8gdGhlIGxhdGVzdCB2ZXJzaW9uLCAx
LjExLjA/CgpXaGVuIEkgYXBwbHkgdGhlIHBhdGNoZXMgZ2l0IGNvbXBsYWlucyBpbiB0aGUgZm9s
bG93aW5nIHdheToKCiAgQXBwbHlpbmc6IEltcG9ydCBsaWJnY3J5cHQgMS4xMC4zCiAgLmdpdC9y
ZWJhc2UtYXBwbHkvcGF0Y2g6MTY0NjI5OiBzcGFjZSBiZWZvcmUgdGFiIGluIGluZGVudC4KICAg
ICAgICAgICAgaWYgdGVzdCAiJGNyb3NzX2NvbXBpbGluZyIgPSB5ZXM7IHRoZW4gOgogIC5naXQv
cmViYXNlLWFwcGx5L3BhdGNoOjE2NDczNjogc3BhY2UgYmVmb3JlIHRhYiBpbiBpbmRlbnQuCiAg
ICAgICAgICAgIGlmIHRlc3QgIiRjcm9zc19jb21waWxpbmciID0geWVzOyB0aGVuIDoKICAuZ2l0
L3JlYmFzZS1hcHBseS9wYXRjaDoxODU5NTM6IHRyYWlsaW5nIHdoaXRlc3BhY2UuCiAgICogQ29w
eXJpZ2h0IChDKSAxOTk0LCAxOTk2LCAxOTk3LCAxOTk4LAogIC5naXQvcmViYXNlLWFwcGx5L3Bh
dGNoOjE4NTk2MjogdHJhaWxpbmcgd2hpdGVzcGFjZS4KICAgIGRvCiAgLmdpdC9yZWJhc2UtYXBw
bHkvcGF0Y2g6MTg1OTcxOiB0cmFpbGluZyB3aGl0ZXNwYWNlLgogICAgICB9CiAgd2FybmluZzog
c3F1ZWxjaGVkIDE1IHdoaXRlc3BhY2UgZXJyb3JzCiAgd2FybmluZzogMjAgbGluZXMgYWRkIHdo
aXRlc3BhY2UgZXJyb3JzLgogIEFwcGx5aW5nOiBJbXBvcnQgYjY0ZGVjIGZyb20gZ3BnLWVycm9y
CiAgQXBwbHlpbmc6IEFkanVzdCBpbXBvcnQgc2NyaXB0LCBkZWZpbml0aW9ucyBhbmQgQVBJIHVz
ZXJzIGZvciBsaWJnY3J5cHQgMS4xMAogIC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjg2ODogdHJh
aWxpbmcgd2hpdGVzcGFjZS4KCiAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6ODY5OiB0cmFpbGlu
ZyB3aGl0ZXNwYWNlLgoKICAuZ2l0L3JlYmFzZS1hcHBseS9wYXRjaDo4NzI6IHRyYWlsaW5nIHdo
aXRlc3BhY2UuCgogIC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjg4MjogdHJhaWxpbmcgd2hpdGVz
cGFjZS4KCiAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6ODk0OiB0cmFpbGluZyB3aGl0ZXNwYWNl
LgoKICB3YXJuaW5nOiBzcXVlbGNoZWQgMTUgd2hpdGVzcGFjZSBlcnJvcnMKICB3YXJuaW5nOiAy
MCBsaW5lcyBhZGQgd2hpdGVzcGFjZSBlcnJvcnMuCiAgQXBwbHlpbmc6IEFkZCBEU0EgYW5kIFJT
QSBTRVhQIHRlc3RzCiAgQXBwbHlpbmc6IGtlY2NhazogRGlzYWJsZSBhY2NlbGVyYXRpb24gd2l0
aCBTU0UgYXNtCiAgLmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6Mjk6IHRyYWlsaW5nIHdoaXRlc3Bh
Y2UuCgogIC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjMyOiB0cmFpbGluZyB3aGl0ZXNwYWNlLgoK
ICB3YXJuaW5nOiAyIGxpbmVzIGFkZCB3aGl0ZXNwYWNlIGVycm9ycy4KCkkgYW0gT0sgd2l0aCB3
YXJuaW5ncyBmcm9tIG9yaWdpbmFsIGxpYmdjcnlwdCBpbXBvcnQgYnV0IG91ciBwYXRjaGVzCnNo
b3VsZCBiZSBjbGVhbi4KCldoZW4gSSBydW4gYm9vdHN0cmFwIEkgY2FuIHNlZSB0aGlzOgoKICBJ
bXBvcnRpbmcgbGliZ2NyeXB0Li4uCiAgV0FSTklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiBi
bGFrZTIuYwogIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBhIG1vZHVsZTogZWNjLWN1cnZlcy5jCiAg
V0FSTklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiBlY2MtZWNkaC5jCiAgV0FSTklORzogQyBm
aWxlIGlzbid0IGEgbW9kdWxlOiBlY2MtZWNkc2EuYwogIFdBUk5JTkc6IEMgZmlsZSBpc24ndCBh
IG1vZHVsZTogZWNjLWVkZHNhLmMKICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVj
Yy1nb3N0LmMKICBXQVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVjYy1taXNjLmMKICBX
QVJOSU5HOiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6IGVjYy1zbTIuYwogIFdBUk5JTkc6IEMgZmls
ZSBpc24ndCBhIG1vZHVsZTogZ29zdC1zLWJveC5jCiAgV0FSTklORzogQyBmaWxlIGlzbid0IGEg
bW9kdWxlOiBwb2x5MTMwNS5jCiAgV0FSTklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiBwcmlt
ZWdlbi5jCiAgcGF0Y2hpbmcgZmlsZSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhl
ci9tZC5jCiAgcGF0Y2hpbmcgZmlsZSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhl
ci9rZWNjYWsuYwogIEh1bmsgIzEgc3VjY2VlZGVkIGF0IDI1MyAob2Zmc2V0IDIgbGluZXMpLgoK
UGxlYXNlIGZpeCB0aGUgd2FybmluZ3MgYW5kIGh1bmsgY29tcGxhaW50LgoKSSBkbyBub3QgbWVu
dGlvbiB0aGF0IENvdmVyaXR5IGNvbXBsYWlucyB0b28uIFRob3VnaCBJIGRvIG5vdCBzZW5kIG1v
cmUKZGV0YWlscyBiZWNhdXNlIHRoZXkgbWF5IG5vdCBhcHBseSB0byBuZXdlciBsaWJnY3J5cHQu
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
