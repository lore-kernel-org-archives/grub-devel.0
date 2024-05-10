Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FEFEC10F1A
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 00:54:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5EVv-0006lS-ON; Thu, 09 May 2024 20:53:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s5EVm-0006jd-2A
 for grub-devel@gnu.org; Thu, 09 May 2024 20:53:22 -0400
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s5EVg-0000rR-Ig
 for grub-devel@gnu.org; Thu, 09 May 2024 20:53:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715302388; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=/OYZzTkI85JLD9QY9VlnEyX2fRIRi6JyGRyEzNBfWdc=;
 b=MwDH19kSKjd23tsA8XexKmJrf7jSwOTvbDz2Yd5bhe0adqVJlVbW8SHxk045HuV6MBSry0PFdg0JPnb+PfdK8i6Qf0WHToc30hGMVpjzxaFyrTYvmk0vPAqI7q+nbWd47h0jBSBiFpU5OM6XRLrVRSCKNPmiJ3zMVyJdICmEoUk=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R711e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033045046011;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0W68Gd5I_1715302378; 
Received: from
 x31i01179.sqa.na131.tbsite.net(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W68Gd5I_1715302378) by smtp.aliyun-inc.com;
 Fri, 10 May 2024 08:53:07 +0800
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: [PATCH v11 0/2] Introduce EROFS support
Date: Fri, 10 May 2024 08:52:54 +0800
Message-Id: <20240510005256.1192695-1-hsiangkao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
Received-SPF: pass client-ip=115.124.30.113;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-113.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01,
 UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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

RVJPRlMgWzFdIGlzIGEgbGlnaHR3ZWlnaHQgcmVhZC1vbmx5IGZpbGVzeXN0ZW0gZGVzaWduZWQg
Zm9yIHBlcmZvcm1hbmNlCndoaWNoIGhhcyBhbHJlYWR5IGJlZW4gc2hpcHBlZCBpbiBtb3N0IExp
bnV4IGRpc3RyaWJ1dGlvbnMgYXMgd2VsbCBhcyB3aWRlbHkKdXNlZCBpbiBzZXZlcmFsIHNjZW5h
cmlvcywgc3VjaCBhcyBBbmRyb2lkIHN5c3RlbSBwYXJ0aXRpb25zLCBjb250YWluZXIKaW1hZ2Vz
LCBhbmQgcm9vdGZzIGZvciBlbWJlZGRlZCBkZXZpY2VzLgoKVGhpcyBwYXRjaCBicmluZ3MgRVJP
RlMgdW5jb21wcmVzc2VkIHN1cHBvcnQgdG9nZXRoZXIgd2l0aCByZWxhdGVkIHRlc3RzLgpOb3cs
IGl0J3MgcG9zc2libGUgdG8gYm9vdCBkaXJlY3RseSB0aHJvdWdoIEdSVUIgd2l0aCBhbiBFUk9G
UyByb290ZnMuCgpFUk9GUyBjb21wcmVzc2VkIGZpbGVzIHdpbGwgYmUgc3VwcG9ydGVkIGxhdGVy
IHNpbmNlIGl0IGhhcyBtb3JlIHdvcmsgdG8KcG9saXNoLgoKWzFdIGh0dHBzOi8vZXJvZnMuZG9j
cy5rZXJuZWwub3JnCgpjaGFuZ2Vsb2cgc2luY2UgdjEwOgotIEZpeCBjb3Zlcml0eSB3YXJuaW5n
cyByZXBvcnRlZCBieSBEYW5pZWw6CiAgIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2
ZWwvMjAyNDA1MDkxNzU3MTQuZmNjZmVyeHZmZnlsa2hoeUB0b210aS5pLm5ldC1zcGFjZS5wbAoK
VGVzdGVkLWJ5IExpbmsgKENvbW1pdCAxKTogaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUv
aHRtbC9ncnViLWRldmVsLzIwMjQtMDUvbXNnMDAwMDEuaHRtbApSZXZpZXdlZC1ieSBMaW5rIChD
b21taXQgMik6IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8y
MDI0LTA0L21zZzAwMTAxLmh0bWwKCllpZmFuIFpoYW8gKDIpOgogIGZzL2Vyb2ZzOiBBZGQgc3Vw
cG9ydCBmb3IgRVJPRlMKICBmcy9lcm9mczogQWRkIHRlc3RzIGZvciBFUk9GUyBpbiBncnViLWZz
LXRlc3RlcgoKIC5naXRpZ25vcmUgICAgICAgICAgICAgICAgICAgfCAgICAxICsKIElOU1RBTEwg
ICAgICAgICAgICAgICAgICAgICAgfCAgICA4ICstCiBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAg
ICAgIHwgICAgNyArCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgIHwgICAgMyArLQogZ3J1
Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICB8ICAgIDUgKwogZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMg
ICAgICAgICB8IDEwMDggKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogdGVzdHMv
ZXJvZnNfdGVzdC5pbiAgICAgICAgICB8ICAgMjAgKwogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rl
ci5pbiB8ICAgMzIgKy0KIDggZmlsZXMgY2hhbmdlZCwgMTA3MiBpbnNlcnRpb25zKCspLCAxMiBk
ZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvZnMvZXJvZnMuYwogY3Jl
YXRlIG1vZGUgMTAwNjQ0IHRlc3RzL2Vyb2ZzX3Rlc3QuaW4KCkludGVyZGlmZiBhZ2FpbnN0IHYx
MDoKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvZXJvZnMuYyBiL2dydWItY29yZS9mcy9lcm9m
cy5jCmluZGV4IGI4MjIxMmIxNi4uMTRjODZmNDM1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMv
ZXJvZnMuYworKysgYi9ncnViLWNvcmUvZnMvZXJvZnMuYwpAQCAtMzk2LDcgKzM5Niw3IEBAIGVy
b2ZzX21hcF9ibG9ja3NfY2h1bmttb2RlIChncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwKICAgICB1
bml0ID0gRVJPRlNfQkxPQ0tfTUFQX0VOVFJZX1NJWkU7CiAKICAgY2h1bmtiaXRzID0gbm9kZS0+
ZGF0YS0+c2IubG9nMl9ibGtzeiArIChjaHVua19mb3JtYXQgJiBFUk9GU19DSFVOS19GT1JNQVRf
QkxLQklUU19NQVNLKTsKLSAgaWYgKGNodW5rYml0cyA+IDY0KQorICBpZiAoY2h1bmtiaXRzID4g
NjMpCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImludmFsaWQgY2h1
bmtiaXRzICV1IEAgaW5vZGUgJSIgUFJJdUdSVUJfVUlOVDY0X1QsCiAJCSAgICAgICBjaHVua2Jp
dHMsIG5vZGUtPmlubyk7CiAKQEAgLTc4NywxMSArNzg3LDEzIEBAIGVyb2ZzX2Rpcl9pdGVyIChj
b25zdCBjaGFyICpmaWxlbmFtZSwgZW51bSBncnViX2ZzaGVscF9maWxldHlwZSBmaWxldHlwZSwK
IHsKICAgc3RydWN0IGdydWJfZXJvZnNfZGlyX2N0eCAqY3R4ID0gZGF0YTsKICAgc3RydWN0IGdy
dWJfZGlyaG9va19pbmZvIGluZm8gPSB7MH07CisgIGdydWJfZXJyX3QgZXJyOwogCiAgIGlmICgh
bm9kZS0+aW5vZGVfbG9hZGVkKQogICAgIHsKLSAgICAgIGVyb2ZzX3JlYWRfaW5vZGUgKGN0eC0+
ZGF0YSwgbm9kZSk7Ci0gICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKyAgICAgIGVy
ciA9IGVyb2ZzX3JlYWRfaW5vZGUgKGN0eC0+ZGF0YSwgbm9kZSk7CisgICAgICBpZiAoZXJyICE9
IEdSVUJfRVJSX05PTkUpCisgICAgICAgIHJldHVybiAwOwogICAgIH0KIAogICBpZiAobm9kZS0+
aW5vZGVfbG9hZGVkKQpAQCAtOTUzLDExICs5NTUsMTAgQEAgZ3J1Yl9lcm9mc19sYWJlbCAoZ3J1
Yl9kZXZpY2VfdCBkZXZpY2UsIGNoYXIgKipsYWJlbCkKICAgICB9CiAKICAgKmxhYmVsID0gZ3J1
Yl9zdHJuZHVwICgoY2hhciAqKSBkYXRhLT5zYi52b2x1bWVfbmFtZSwgc2l6ZW9mIChkYXRhLT5z
Yi52b2x1bWVfbmFtZSkpOwotICBpZiAoISpsYWJlbCkKLSAgICByZXR1cm4gZ3J1Yl9lcnJubzsK
LQogICBncnViX2ZyZWUgKGRhdGEpOwogCisgIGlmICghKmxhYmVsKQorICAgIHJldHVybiBncnVi
X2Vycm5vOwogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KIApAQCAtMTAwNCw0ICsxMDA1LDQg
QEAgR1JVQl9NT0RfSU5JVCAoZXJvZnMpCiBHUlVCX01PRF9GSU5JIChlcm9mcykKIHsKICAgZ3J1
Yl9mc191bnJlZ2lzdGVyICgmZ3J1Yl9lcm9mc19mcyk7CiB9CgotLSAKMi4zOS4zCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
