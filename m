Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 915CDC27C4F
	for <grub-devel@archiver.kernel.org>; Thu, 13 Jun 2024 07:41:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHf5I-0000Sq-D1; Thu, 13 Jun 2024 03:41:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1sHf5H-0000SP-CS
 for grub-devel@gnu.org; Thu, 13 Jun 2024 03:41:23 -0400
Received: from relay3.mymailcheap.com ([217.182.119.157])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1sHf5F-000401-Kr
 for grub-devel@gnu.org; Thu, 13 Jun 2024 03:41:23 -0400
Received: from nf2.mymailcheap.com (nf2.mymailcheap.com [54.39.180.165])
 by relay3.mymailcheap.com (Postfix) with ESMTPS id 30A3D3E9BE
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 09:41:19 +0200 (CEST)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 by nf2.mymailcheap.com (Postfix) with ESMTPSA id 2988540099
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 07:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=aosc.io; s=default;
 t=1718264477; bh=BoVPCfjkDyyIXPf3hzc8+OYG/KEErkUJzUtusjCXRoA=;
 h=Date:From:To:Subject:From;
 b=WOELo0izi5LvelkTwATsgDihr910WgqAy39nhN2dc69r1bUrUcKjvNRfsyQZC1gDg
 X8yXfHDr1weMtWsA1XtSzkO0Cqdoxxt/Zos5ZJaUvA7YYs2S1phnke49pZe1/b0+cr
 WvzG1ZOBUviIWispCQ9LjGNY/0Si/621TTwz35Yc=
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail20.mymailcheap.com (Postfix) with ESMTPSA id 8858141133
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 07:41:16 +0000 (UTC)
MIME-Version: 1.0
Date: Thu, 13 Jun 2024 15:41:16 +0800
From: Mingcong Bai <jeffbai@aosc.io>
To: Grub Devel <grub-devel@gnu.org>
Subject: [PATCH v2] util/grub-mkrescue: use capitalised paths for removable
 EFI  images
Message-ID: <958414047b2e8c305dd4d73feb9718e6@aosc.io>
X-Sender: jeffbai@aosc.io
Organization: Anthon Open Source Community
X-Spamd-Result: default: False [0.01 / 10.00]; BAYES_SPAM(0.11)[60.72%];
 MIME_GOOD(-0.10)[text/plain];
 ASN(0.00)[asn:16276, ipnet:51.83.0.0/16, country:FR];
 ARC_NA(0.00)[]; RCVD_COUNT_ONE(0.00)[1]; MISSING_XM_UA(0.00)[];
 MIME_TRACE(0.00)[0:+]; RCPT_COUNT_ONE(0.00)[1];
 HAS_ORG_HEADER(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 TO_DN_ALL(0.00)[]; FROM_HAS_DN(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 PREVIOUSLY_DELIVERED(0.00)[grub-devel@gnu.org];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCVD_TLS_ALL(0.00)[]
X-Rspamd-Server: nf2.mymailcheap.com
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 2988540099
Received-SPF: pass client-ip=217.182.119.157; envelope-from=jeffbai@aosc.io;
 helo=relay3.mymailcheap.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UGVyIFVFRkkgU3BlY2lmaWNhdGlvbiwgc2VjdGlvbiAzLjQuMS4xOgoKLi4uIElmIEZpbGVQYXRo
TGlzdFswXSBwb2ludHMgdG8gYSBkZXZpY2UgdGhhdCBzdXBwb3J0cyB0aGUKRUZJX1NJTVBMRV9G
SUxFX1NZU1RFTV9QUk9UT0NPTCwgdGhlbiB0aGUgc3lzdGVtIGZpcm13YXJlIHdpbGwgYXR0ZW1w
dCAKdG8gYm9vdApmcm9tIGEgcmVtb3ZhYmxlIG1lZGlhIEZpbGVQYXRoTGlzdFswXSBieSBhZGRp
bmcgYSBkZWZhdWx0IGZpbGUgbmFtZSBpbiAKdGhlCmZvcm0gXEVGSVxCT09UXEJPT1R7bWFjaGlu
ZSB0eXBlIHNob3J0LW5hbWV9LkVGSS4KCldoaWxlIEZBVCA8IDMyIGZpbGVzeXN0ZW1zIGFyZSBu
b3QgY2FzZSBzZW5zaXRpdmUgKHdoaWNoIGdydWItbWtyZXNjdWUgCmNyZWF0ZXMKYXMgYSBGQVQx
MiBpbWFnZSB2aWEgbWZvcm1hdCB3aXRoIGEgc2l6ZSBvZiAyLjg4TWlCKSwgaXQgc2VlbXMgdGhh
dApzb21lIG9mIExvb25nc29uJ3MgTG9vbmdBcmNoLWJhc2VkIGZpcm13YXJlIChuYW1lbHkgdGhv
c2UgZm91bmQgb24gdGhlaXIKbGF0ZXN0IFhBNjEyMDAgYm9hcmRzKSBzZWVtcyB0byB0cmVhdCB0
aGlzIGZpbGUgc3lzdGVtIGFzIApjYXNlLXNlbnNpdGl2ZS4gSW4KdGhpcyBjYXNlLCBhdCBsZWFz
dCB0aGUgWEE2MTIwMCBib2FyZCBzZWVtcyBpbmNhcGFibGUgb2YgaWRlbnRpZnlpbmcKL2VmaS9i
b290L2Jvb3Rsb29uZ2FyY2g2NC5lZmkgYXMgYSB2YWxpZCByZW1vdmFibGUgRUZJIGltYWdlLgoK
SW4gYW55IGNhc2UsIGFjY29yZGluZyB0byB0aGUgVUVGSSBTcGVjaWZpY2F0aW9uLCBhbGwgcGF0
aHMgYW5kIGltYWdlCmZpbGVuYW1lcyBzaG91bGQgYmUgY2FwaXRhbGlzZWQgKHdpdGggdGhlIGV4
Y2VwdGlvbiBvZiBCT09UeDY0LkVGSSwgCmFjY29yZGluZwp0byBzZWN0aW9uIDMuNS4xLjEsIGZv
ciBzb21lIHJlYXNvbikgdG8gc3RheSBjb21wbGlhbnQuIFRoZSBMb29uZ3NvbiAKY2FzZSBpcwpv
bmx5IG9uZSBleGFtcGxlIG9mIHVzZXJzIHJ1bm5pbmcgaW50byBidWdneSBmaXJtd2FyZSBhbmQg
dW5ib290YWJsZSAKR1JVQgpJU08gaW1hZ2VzLgoKU2lnbmVkLW9mZi1ieTogTWluZ2NvbmcgQmFp
IDxqZWZmYmFpQGFvc2MuaW8+Ci0tLQogIHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIHwgMjAgKysrKysr
KysrKy0tLS0tLS0tLS0KICAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMTAgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rcmVzY3VlLmMgYi91dGlsL2dydWIt
bWtyZXNjdWUuYwppbmRleCAyNzY5NmUwMzQuLmNmYjc0OTk2NyAxMDA2NDQKLS0tIGEvdXRpbC9n
cnViLW1rcmVzY3VlLmMKKysrIGIvdXRpbC9ncnViLW1rcmVzY3VlLmMKQEAgLTc2OSw4ICs3Njks
OCBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQogICAgICAgIHx8IHNvdXJjZV9kaXJz
W0dSVUJfSU5TVEFMTF9QTEFURk9STV9SSVNDVjY0X0VGSV0pCiAgICAgIHsKICAgICAgICBGSUxF
ICpmOwotICAgICAgY2hhciAqZWZpZGlyX2VmaSA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwg
aXNvOTY2MF9kaXIsICJlZmkiKTsKLSAgICAgIGNoYXIgKmVmaWRpcl9lZmlfYm9vdCA9IGdydWJf
dXRpbF9wYXRoX2NvbmNhdCAoMywgaXNvOTY2MF9kaXIsIAoiZWZpIiwgImJvb3QiKTsKKyAgICAg
IGNoYXIgKmVmaWRpcl9lZmkgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGlzbzk2NjBfZGly
LCAiRUZJIik7CisgICAgICBjaGFyICplZmlkaXJfZWZpX2Jvb3QgPSBncnViX3V0aWxfcGF0aF9j
b25jYXQgKDMsIGlzbzk2NjBfZGlyLCAKIkVGSSIsICJCT09UIik7CiAgICAgICAgY2hhciAqaW1n
bmFtZSwgKmltZzMyLCAqaW1nNjQsICppbWdfbWFjID0gTlVMTDsKICAgICAgICBjaGFyICplZmlp
bWdmYXQsICppc29fdXVpZF9maWxlLCAqZGlza2RpciwgKmRpc2tkaXJfdXVpZDsKICAgICAgICBn
cnViX2luc3RhbGxfbWtkaXJfcCAoZWZpZGlyX2VmaV9ib290KTsKQEAgLTc5MiwzOSArNzkyLDM5
IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAgICAgICAgZnJlZSAoZGlza2Rpcl91
dWlkKTsKICAgICAgICBmcmVlIChkaXNrZGlyKTsKCi0gICAgICBpbWduYW1lID0gZ3J1Yl91dGls
X3BhdGhfY29uY2F0ICgyLCBlZmlkaXJfZWZpX2Jvb3QsIAoiYm9vdGlhNjQuZWZpIik7CisgICAg
ICBpbWduYW1lID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0ICgyLCBlZmlkaXJfZWZpX2Jvb3QsIAoi
Qk9PVElBNjQuRUZJIik7CiAgICAgICAgbWFrZV9pbWFnZV9md2Rpc2tfYWJzIChHUlVCX0lOU1RB
TExfUExBVEZPUk1fSUE2NF9FRkksIAoiaWE2NC1lZmkiLCBpbWduYW1lKTsKICAgICAgICBmcmVl
IChpbWduYW1lKTsKCiAgICAgICAgZ3J1Yl9pbnN0YWxsX3B1c2hfbW9kdWxlICgicGFydF9hcHBs
ZSIpOwotICAgICAgaW1nNjQgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGVmaWRpcl9lZmlf
Ym9vdCwgCiJib290eDY0LmVmaSIpOworICAgICAgaW1nNjQgPSBncnViX3V0aWxfcGF0aF9jb25j
YXQgKDIsIGVmaWRpcl9lZmlfYm9vdCwgCiJCT09UeDY0LkVGSSIpOwogICAgICAgIG1ha2VfaW1h
Z2VfYWJzIChHUlVCX0lOU1RBTExfUExBVEZPUk1fWDg2XzY0X0VGSSwgIng4Nl82NC1lZmkiLCAK
aW1nNjQpOwogICAgICAgIGdydWJfaW5zdGFsbF9wb3BfbW9kdWxlICgpOwoKICAgICAgICBncnVi
X2luc3RhbGxfcHVzaF9tb2R1bGUgKCJwYXJ0X2FwcGxlIik7Ci0gICAgICBpbWczMiA9IGdydWJf
dXRpbF9wYXRoX2NvbmNhdCAoMiwgZWZpZGlyX2VmaV9ib290LCAKImJvb3RpYTMyLmVmaSIpOwor
ICAgICAgaW1nMzIgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGVmaWRpcl9lZmlfYm9vdCwg
CiJCT09USUEzMi5FRkkiKTsKICAgICAgICBtYWtlX2ltYWdlX2FicyAoR1JVQl9JTlNUQUxMX1BM
QVRGT1JNX0kzODZfRUZJLCAiaTM4Ni1lZmkiLCAKaW1nMzIpOwogICAgICAgIGdydWJfaW5zdGFs
bF9wb3BfbW9kdWxlICgpOwoKLSAgICAgIGltZ25hbWUgPSBncnViX3V0aWxfcGF0aF9jb25jYXQg
KDIsIGVmaWRpcl9lZmlfYm9vdCwgCiJib290YXJtLmVmaSIpOworICAgICAgaW1nbmFtZSA9IGdy
dWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgZWZpZGlyX2VmaV9ib290LCAKIkJPT1RBUk0uRUZJIik7
CiAgICAgICAgbWFrZV9pbWFnZV9hYnMgKEdSVUJfSU5TVEFMTF9QTEFURk9STV9BUk1fRUZJLCAi
YXJtLWVmaSIsIAppbWduYW1lKTsKICAgICAgICBmcmVlIChpbWduYW1lKTsKCi0gICAgICBpbWdu
YW1lID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0ICgyLCBlZmlkaXJfZWZpX2Jvb3QsIAoiYm9vdGFh
NjQuZWZpIik7CisgICAgICBpbWduYW1lID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0ICgyLCBlZmlk
aXJfZWZpX2Jvb3QsIAoiQk9PVEFBNjQuRUZJIik7CiAgICAgICAgbWFrZV9pbWFnZV9hYnMgKEdS
VUJfSU5TVEFMTF9QTEFURk9STV9BUk02NF9FRkksICJhcm02NC1lZmkiLCAKaW1nbmFtZSk7CiAg
ICAgICAgZnJlZSAoaW1nbmFtZSk7CgotICAgICAgaW1nbmFtZSA9IGdydWJfdXRpbF9wYXRoX2Nv
bmNhdCAoMiwgZWZpZGlyX2VmaV9ib290LCAKImJvb3Rsb29uZ2FyY2g2NC5lZmkiKTsKKyAgICAg
IGltZ25hbWUgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGVmaWRpcl9lZmlfYm9vdCwgCiJC
T09UTE9PTkdBUkNINjQuRUZJIik7CiAgICAgICAgbWFrZV9pbWFnZV9md2Rpc2tfYWJzIChHUlVC
X0lOU1RBTExfUExBVEZPUk1fTE9PTkdBUkNINjRfRUZJLAogIAkJCSAgICAgImxvb25nYXJjaDY0
LWVmaSIsCiAgCQkJICAgICBpbWduYW1lKTsKICAgICAgICBmcmVlIChpbWduYW1lKTsKCi0gICAg
ICBpbWduYW1lID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0ICgyLCBlZmlkaXJfZWZpX2Jvb3QsIAoi
Ym9vdHJpc2N2MzIuZWZpIik7CisgICAgICBpbWduYW1lID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0
ICgyLCBlZmlkaXJfZWZpX2Jvb3QsIAoiQk9PVFJJU0NWMzIuRUZJIik7CiAgICAgICAgbWFrZV9p
bWFnZV9hYnMgKEdSVUJfSU5TVEFMTF9QTEFURk9STV9SSVNDVjMyX0VGSSwgInJpc2N2MzItZWZp
IiwgCmltZ25hbWUpOwogICAgICAgIGZyZWUgKGltZ25hbWUpOwoKLSAgICAgIGltZ25hbWUgPSBn
cnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGVmaWRpcl9lZmlfYm9vdCwgCiJib290cmlzY3Y2NC5l
ZmkiKTsKKyAgICAgIGltZ25hbWUgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGVmaWRpcl9l
ZmlfYm9vdCwgCiJCT09UUklTQ1Y2NC5FRkkiKTsKICAgICAgICBtYWtlX2ltYWdlX2FicyAoR1JV
Ql9JTlNUQUxMX1BMQVRGT1JNX1JJU0NWNjRfRUZJLCAicmlzY3Y2NC1lZmkiLCAKaW1nbmFtZSk7
CiAgICAgICAgZnJlZSAoaW1nbmFtZSk7CgotLSAKMi40My40CgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
