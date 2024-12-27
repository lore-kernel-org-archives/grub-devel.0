Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A212E77188
	for <grub-devel@archiver.kernel.org>; Fri, 27 Dec 2024 00:28:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tQyDK-0001v9-8O; Thu, 26 Dec 2024 19:28:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <debian@felixdoerre.de>)
 id 1tQyDI-0001up-NV
 for grub-devel@gnu.org; Thu, 26 Dec 2024 19:28:24 -0500
Received: from dogcraft.de ([2a01:4f9:4b:1948::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <debian@felixdoerre.de>)
 id 1tQyDG-0007GJ-GX
 for grub-devel@gnu.org; Thu, 26 Dec 2024 19:28:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=felixdoerre.de; s=gen; h=Content-Transfer-Encoding:Content-Type:Subject:
 From:To:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c3/RgFWNF3iUS8NToDWKFFsjRABDXMRJpAVkNwlD89k=; b=o+n7L3BctiseDVdbriUVUz80k0
 HHmpxOg9xlZFXrSgByhT5cQ3dx3qjR2X99t635v505x5LK080Zo7D6MOZKvkeMsdLHUisVHCQLsdi
 9Lgizp1tySYbrd9yOZXJJmVMWvSnqzCv/XbuCLNrBX7bwVW4Jb2hfUL4qWLl1D4nDs14vf+Mk3/lz
 HMdZBPKQlY1yh9far7lwCC3e8fJFUytFefAhqLPGTrYRumhWyCuG7vzPwSBUvsBiCUWJYPdJI16dM
 QEZ8N/HmEWbMD3hf19zYu1u5gh8LhL5QxlRpMkYxV4J6H3QGB0YcRLiC8Moh4gsNOdMPqoaCEVcFK
 7lKuPdsw==;
Received: from
 dynamic-2a02-3100-5dc5-c700-857f-82f1-5345-662c.310.pool.telefonica.de
 ([2a02:3100:5dc5:c700:857f:82f1:5345:662c]:41928)
 by dogcraft.de with esmtpsa (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (Exim 4.96) (envelope-from <debian@felixdoerre.de>)
 id 1tQyD8-009vtJ-0Y for grub-devel@gnu.org;
 Fri, 27 Dec 2024 01:28:15 +0100
Message-ID: <4c7ecc19-b2f4-4a85-b3f1-b3103d4f2ac2@felixdoerre.de>
Date: Fri, 27 Dec 2024 01:28:13 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
Subject: [PATCH] grub-mkconfig/10_linux: fix zfs root pool-name identification
Received-SPF: pass client-ip=2a01:4f9:4b:1948::2;
 envelope-from=debian@felixdoerre.de; helo=dogcraft.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
From: =?utf-8?q?Felix_D=C3=B6rre_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Felix_D=C3=B6rre?= <debian@felixdoerre.de>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBnZW5lcmF0aW5nIGdydWItY29uZmlnLCB3ZSB1c2Ugb3VyIG93biB0b29sICJncnViX3By
b2JlIiB0bwppZGVudGlmeSB0aGUgbmFtZSBvZiB0aGUgenBvb2wgd2hlcmUgdGhlIGZpbGVzeXN0
ZW0gcm9vdCBpcyBzdG9yZWQuCkhvd2V2ZXIsIHRoaXMgYXBwcm9hY2ggaXMgZmxhd2VkLiBaRlMg
Y29udGludW91c2x5IGFkZHMgbmV3IGZlYXR1cmVzLCBhbmQKdXN1YWxseSB0aGUgcG9vbCB3aGVy
ZSB0aGUgcm9vdCBmaWxlc3lzdGVtIGlzIHN0b3JlZCB3aWxsIHVzZSBtb3JlIGZlYXR1cmVzCnRo
YW4gYXJlIGN1cnJlbnRseSBpbXBsZW1lbnRlZCBpbiBncnViLiBUaGF0J3Mgd2h5IG1vc3QgaW5z
dGFsbGF0aW9uIGd1aWRlcwpzdWdnZXN0IHRvIGhhdmUgYSBwb29sIHRoYXQgZ3J1YiBjYW4gcmVh
ZCwgYW5kIGEgZGlmZmVyZW50IHBvb2wgZm9yIHJvb3QKd2hlcmUgYWxsIGZlYXR1cmVzIGFyZSBl
bmFibGVkLgoKSGF2aW5nIHR3byBwb29scyBzdGlsbCBjYXVzZXMgdGhlIGRldGVjdGlvbiBsb2dp
YyB0byBmYWlsLCBhcyBncnViX3Byb2JlIHdpbGwgbm90IGJlCmFibGUgdG8gdW5kZXJzdGFuZCB0
aGUgcG9vbCB3aGVyZSAiLyIgaXMgb24gYW5kIGRldGVybWluZSBpdHMgbGFiZWwuCkNvbmNlcHR1
YWxseSBpdCBkb2VzIG5vdCBtYWtlIHNlbnNlLCB0aGF0IGdydWIgdHJpZXMgdG8gcGFyc2UgdGhp
cyBwb29sIHdpdGgKaXRzIG93biB0b29sLCBhcyBncnViIHdpbGwgbmV2ZXIgb3BlbiBvciByZWFk
IHRoaXMgcG9vbCwgaXQganVzdCBuZWVkcyB0byBwYXNzCml0cyBsYWJlbCBhcyByb290IGRldmlj
ZSB0byBpbml0cmFtZnMgYW5kIG5ldmVyIG9wZW4gb3IgZmluZCBpdC4KCkZvciB0aGlzIHJlYXNv
biBncnViIHNob3VsZCBub3QgdXNlIGl0cyBvd24gdG9vbCB0byBkZXRlcm1pbmUgdGhlIHBvb2wg
bmFtZSwgYnV0IGFueQpvdGhlciB6ZnMgb3IgZ2VuZXJhbCBsaW51eCB0b29sIHRoYXQgY2FuIGlk
ZW50aWZ5IHRoZSBjdXJyZW50bHkgbW91bnRlZCBwb29sLgoKQnVnOiBodHRwczovL3NhdmFubmFo
LmdudS5vcmcvYnVncy8/NTk2MTQKQnVnOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/
NTg1NTUKLS0tCiAgdXRpbC9ncnViLmQvMTBfbGludXguaW4gfCA1ICsrLS0tCiAgMSBmaWxlIGNo
YW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGls
L2dydWIuZC8xMF9saW51eC5pbiBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCmluZGV4IGNjMzkz
YmU3ZS4uYWIzNTNjODVmIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8xMF9saW51eC5pbgorKysg
Yi91dGlsL2dydWIuZC8xMF9saW51eC5pbgpAQCAtNzMsOSArNzMsOCBAQCBjYXNlIHgiJEdSVUJf
RlMiIGluCiAgCSAgICBHUlVCX0NNRExJTkVfTElOVVg9InJvb3RmbGFncz1zdWJ2b2w9JHtyb290
c3Vidm9sfSAke0dSVUJfQ01ETElORV9MSU5VWH0iCiAgCWZpOzsKICAgICAgeHpmcykKLQlycG9v
bD1gJHtncnViX3Byb2JlfSAtLWRldmljZSAke0dSVUJfREVWSUNFfSAtLXRhcmdldD1mc19sYWJl
bCAyPi9kZXYvbnVsbCB8fCB0cnVlYAotCWJvb3Rmcz0iYG1ha2Vfc3lzdGVtX3BhdGhfcmVsYXRp
dmVfdG9faXRzX3Jvb3QgLyB8IHNlZCAtZSAicyxAJCwsImAiCi0JTElOVVhfUk9PVF9ERVZJQ0U9
IlpGUz0ke3Jwb29sfSR7Ym9vdGZzJS99IgorCWJvb3Rmcz1gZmluZG1udCAtLWRpcmVjdGlvbiBi
YWNrd2FyZCAtLWZpcnN0LW9ubHkgLS1ub2hlYWRpbmdzIC1vIFNPVVJDRSAvYAorCUxJTlVYX1JP
T1RfREVWSUNFPSJaRlM9JHtib290ZnN9IgogIAk7OwogIGVzYWMKICAKLS0gCjIuNDUuMgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
