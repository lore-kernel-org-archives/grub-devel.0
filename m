Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A720AC47DAF
	for <grub-devel@archiver.kernel.org>; Sat, 20 Jan 2024 20:12:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rRHhA-0002Nw-7c; Sat, 20 Jan 2024 15:12:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rRHh4-0002LE-Rt; Sat, 20 Jan 2024 15:11:54 -0500
Received: from domu-toccata.ens-lyon.fr ([140.77.166.138]
 helo=sonata.ens-lyon.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rRHh3-0005AC-9a; Sat, 20 Jan 2024 15:11:54 -0500
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 31D6CA02CE;
 Sat, 20 Jan 2024 21:11:51 +0100 (CET)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id axW8NGdskopE; Sat, 20 Jan 2024 21:11:51 +0100 (CET)
Received: from begin (aamiens-653-1-111-57.w83-192.abo.wanadoo.fr
 [83.192.234.57])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 127F8A02CD;
 Sat, 20 Jan 2024 21:11:51 +0100 (CET)
Received: from samy by begin with local (Exim 4.97)
 (envelope-from <samuel.thibault@ens-lyon.org>)
 id 1rRHh0-00000007KQR-2o2V; Sat, 20 Jan 2024 21:11:50 +0100
Date: Sat, 20 Jan 2024 21:11:50 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>, bug-hurd@gnu.org
Subject: Re: [PATCH] hurd: Find proper ld.so on 64bit systems
Message-ID: <20240120201150.t4td3br6c6uho257@begin>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
 bug-hurd@gnu.org
References: <20240120201014.3ycze57us6zzsjgp@begin>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240120201014.3ycze57us6zzsjgp@begin>
Organization: I am not organized
User-Agent: NeoMutt/20170609 (1.8.3)
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogU2FtdWVsIFRoaWJhdWx0IDxzYW11ZWwudGhpYmF1bHRAZW5zLWx5b24u
b3JnPgoKU2FtdWVsIFRoaWJhdWx0LCBsZSBzYW0uIDIwIGphbnYuIDIwMjQgMjE6MTA6MTQgKzAx
MDAsIGEgZWNyaXQ6Cj4gLS0tCj4gIHV0aWwvZ3J1Yi5kLzEwX2h1cmQuaW4gfCAxMSArKysrKysr
KystLQo+ICAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+
IAo+IGRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8xMF9odXJkLmluIGIvdXRpbC9ncnViLmQvMTBf
aHVyZC5pbgo+IGluZGV4IDdkMWU0NjM5MS4uZjljMzk0ZWNiIDEwMDY0NAo+IC0tLSBhL3V0aWwv
Z3J1Yi5kLzEwX2h1cmQuaW4KPiArKysgYi91dGlsL2dydWIuZC8xMF9odXJkLmluCj4gQEAgLTkx
LDcgKzkxLDE0IEBAIGlmICR7YXRfbGVhc3Rfb25lfSA7IHRoZW4gOiA7IGVsc2UKPiAgICBleGl0
IDAKPiAgZmkKPiAgCj4gLWlmICR7YWxsX29mX3RoZW19ICYmIHRlc3QgLWUgL2xpYi9sZC5zby4x
IDsgdGhlbiA6IDsgZWxzZQo+ICtpZiB0ZXN0IC1lICcvbGliL2xkLnNvLjEnIDsgdGhlbgo+ICsg
IExEX1NPPS9saWIvbGQuc28uMQo+ICtmaQo+ICtpZiB0ZXN0IC1lICcvbGliL2xkLXg4Ni02NC5z
by4xJyA7IHRoZW4KPiArICBMRF9TTz0vbGliL2xkLXg4Ni02NC5zby4xCj4gK2ZpCj4gKwo+ICtp
ZiAke2FsbF9vZl90aGVtfSAmJiB0ZXN0IC1uICIkTERfU08iIDsgdGhlbiA6IDsgZWxzZQo+ICAg
IGdldHRleHQgIlNvbWUgSHVyZCBzdHVmZiBmb3VuZCwgYnV0IG5vdCBlbm91Z2ggdG8gYm9vdC4i
ID4mMgo+ICAgIGVjaG8gPiYyCj4gICAgZXhpdCAxCj4gQEAgLTIxMCw3ICsyMTcsNyBAQCBFT0YK
PiAgCQkJJGhvc3RfcG9ydHMgXFwKPiAgCQkJLS1leGVjLXNlcnZlci10YXNrPSdcJHtleGVjLXRh
c2t9JyAtVCB0eXBlZCAnXCR7cm9vdH0nIFxcCj4gIAkJCSdcJChmcy10YXNrPXRhc2stY3JlYXRl
KScgJHJlc3VtZV90YXNrCj4gLQltb2R1bGUJCS9saWIvbGQuc28uMSBleGVjIC9odXJkL2V4ZWMg
J1wkKGV4ZWMtdGFzaz10YXNrLWNyZWF0ZSknCj4gKwltb2R1bGUJCSRMRF9TTyBleGVjIC9odXJk
L2V4ZWMgJ1wkKGV4ZWMtdGFzaz10YXNrLWNyZWF0ZSknCj4gIH0KPiAgRU9GCj4gIAo+IC0tIAo+
IDIuNDMuMAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
