Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58A4FC282EC
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 13:42:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsipO-0005jJ-UJ; Thu, 13 Mar 2025 09:42:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsipM-0005iu-Rv
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:42:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsipK-0002LZ-Sx
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:42:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57494 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198127AblCMNmS (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 14:42:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 14:42:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Subject: Re: [PATCH v3 01/10] tpm2_key_protector: dump PCRs on policy fail
Message-ID: <20250313134215.6ocu2ig3mueckyfg@tomti.i.net-space.pl>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-2-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250113030713.2119-2-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gTW9uLCBKYW4gMTMsIDIwMjUgYXQgMTE6MDc6MDRBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gUENSIG1pc21hdGNoaW5nIGlzIG9uZSBjb21tb24gY2F1c2Ugb2Yg
VFBNIGtleSB1bnNlYWxpbmcgZmFpbC4gU2luY2UgdGhlCj4gc3lzdGVtIG1heSBiZSBjb21wcm9t
aXNlZCwgaXQgaXMgbm90IHNhZmUgdG8gYm9vdCBpbnRvIE9TIHRvIGdldCB0aGUgUENSCj4gdmFs
dWVzIGFuZCBUUE0gZXZlbnRsb2cgZm9yIHRoZSBmdXJ0aGVyIGludmVzdGlnYXRpb24uCj4KPiBU
byBwcm92aWRlIHNvbWUgaGludHMsIEdSVUIgbm93IGR1bXBzIFBDUnMgb24gcG9saWN5IGZhaWws
IHNvIHRoZSB1c2VyCj4gY2FuIGNoZWNrIHRoZSBjdXJyZW50IFBDUiB2YWx1ZXMuIFBDUiAwfjE1
IGFyZSBjaG9zZW4gdG8gY292ZXIgdGhlCj4gZmlybXdhcmUsIGJvb3Rsb2FkZXIsIGFuZCBPUy4K
Pgo+IFRoZSBzYW1wbGUgb3V0cHV0Ogo+Cj4gUENSIE1pc21hdGNoaW5nISBDaGVjayBmaXJtd2Fy
ZSBhbmQgYm9vdGxvYWRlciBiZWZvcmUgdHlwaW5nIHBhc3NwaHJhc2UhCgpzL01pc21hdGNoaW5n
L01pc21hdGNoLwoKVGhpcyBzdWdnZXN0cyB0aGF0IHRoaXMgZHVtcCBtYXkgbm90IGJlIHByb2R1
Y2VkIGJ5IHRoZSBjb2RlIGJlbG93LgpQbGVhc2UgZml4IGl0IGFzIG5lZWRlZC4KCj4gVFBNIFBD
UiBbc2hhMjU2XToKPiAgIDAwOiAxMTVjODliZmEwZTU5ZTA1MGNkYTVkMjY2NDAzMWQyMjUzMDVm
MzU4MmNmMGMyYWZjYjdjMWYxYWMyYTdjZjhkCj4gICAwMTogMDc5YjNlYWRjYTI1ZTEwMjQ4ZGFl
YTRiMWQ1MDhlNWNmYjcwM2RiMjgzODZiZTgwOWEwYjM3NWMwYTBhODBhNQo+ICAgMDI6IDJjZDhl
YzNkZTZhMDdlMWZkMzk2NzYxMDBkYjU3YmE2MjM3MmU4MjBjMTk4MTJmZWU1NTg5OWY2NTc0NmUx
OTIKPiAgIDAzOiA5NDIzYjU4NWQ0ZWFjMDVjOTdhMGMwNmJjYTg4OThhZDBjYTUxOWE2YjgxMGRj
YjkxMTI5YmNkYzEwZjRiMTEyCj4gICAwNDogZmEzNmJmNWM5MTEwZDM4OTFmMDQwZTIxNDZkMTU3
NDg0Y2Q0MTEyM2ZhOGZhZjRiYzZiOTFkYjNkMTJiNzBjYQo+ICAgMDU6IDEzZTllYTllMzhlNTI1
OGU2ZWUyYjZhZTk0YTNjZWNlMDEzNzQ5MGVmOTVjNjVjYWFhYzEwY2RmNWUxYmM0MGQKPiAgIDA2
OiAzYWMxMGQ3NDkwNTRhODE4ODA2Nzg4ZjRlNGVhYTJmYjRkZDdkMTNjZTBlOTlkYzE3NTE0NWI2
M2MzNGJiNzFjCj4gICAwNzogYTY2NTdhNjBmNzc5MjhjYWQ2MTRhN2FkMTUzYWI5YWUwYmVkNDhl
MzNiNzAzNDhhZTExYTI2NzYyMDAyYjNiYwo+ICAgMDg6IDQyZTA0ZjViYWMxOTY1NTM1Y2I2YmRi
MzBjNjJiYjE5OWIxYmEyMWQxZWM2YjIyZDBkYTE1OWRmYzkyNWI4YmIKPiAgIDA5OiA1YzgzZThi
ZTc5ZDRhNDMyZTZkNDA5NjEwZGUzODllZTZmMWFjMGMxOTNmMzhkODRhOWZmOTRmMzYwYmQ0NThi
Cj4gICAxMDogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMAo+ICAgMTE6IDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAKPiAgIDEyOiAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwCj4gICAxMzog
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMAo+ICAgMTQ6IDg5NGRkOGU0Y2ExYmI2MmUwNTVmNjc0ZjkzOTBhMzljNDY0M2ViZGQx
MDE0NzAyZmVlZjAwMGM0N2UzNmEwMDMKPiAgIDE1OiAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwCj4gICAxNjogMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+
ICAgMTc6IGZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmYKPiAgIDE4OiBmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmCj4gICAxOTogZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZgo+ICAgMjA6IGZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmYKPiAgIDIxOiBmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmCj4gICAyMjogZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZgo+ICAgMjM6IDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAKPiBl
cnJvcjogZmFpbGVkIHRvIHVuc2VhbCBzZWFsZWQga2V5IChUUE0yX1Vuc2VhbDogMHg5OWQpLgo+
IGVycm9yOiBubyBrZXkgcHJvdGVjdG9yIHByb3ZpZGVkIGEgdXNhYmxlIGtleSBmb3IgbHVrcyAo
YWYxNmU0OGYtNzQ2Yi00YTEyLWFhZTEtYzE0ZGNlZTQyOWUwKS4KPgo+IElmIHRoZSB1c2VyIGhh
cHBlbnMgdG8gaGF2ZSB0aGUgUENSIHZhbHVlcyBmb3Iga2V5IHNlYWxpbmcsIHRoZSBQQ1IgZHVt
cAo+IGNhbiBiZSB1c2VkIHRvIGlkZW50aWZ5IHRoZSBjaGFuZ2VkIFBDUnMgYW5kIG5hcnJvdyBk
b3duIHRoZSBzY29wZSBmb3IKPiBjbG9zZXIgaW5zcGVjdGlvbi4KPgo+IFBsZWFzZSBub3RlIHRo
YXQgdGhlIFBDUiBkdW1wIGlzIHRydXN0d29ydGh5IG9ubHkgaWYgdGhlIEdSVUIgYmluYXJ5IGlz
Cj4gYXV0aGVudGljLCBzbyB0aGUgdXNlciBoYXMgdG8gY2hlY2sgdGhlIEdSVUIgYmluYXJ5IHRo
b3JvdWdobHkgYmVmb3JlCj4gdXNpbmcgdGhlIFBDUiBkdW1wLgo+Cj4gU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KCklmIHlvdSBmaXggdGhlIG5pdCBtZW50aW9uZWQgYWJvdmUg
eW91IGNhbiBhZGQgbXkgUkIgdG8gdGhpcyBwYXRjaC4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
