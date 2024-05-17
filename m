Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 884C5C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 12:57:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7x8z-0004DN-2Q; Fri, 17 May 2024 08:57:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7x8w-0004CX-V5
 for grub-devel@gnu.org; Fri, 17 May 2024 08:57:02 -0400
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7x8u-000504-Dt
 for grub-devel@gnu.org; Fri, 17 May 2024 08:57:02 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715950612; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=r0CQdvVIm20Au+o92DgWQPWIJ8KiJe2AkX/QIRCdiy8=;
 b=VhYE755poGx/ZR2mgdXnFNpByzA0k18nG8wHWtsF50KC56E4ydKATWut/NoaSsxPgZwFFkL7wW6Ro8E8Opyu2nfxyxeEmgPlFQMDxymZo/+4YszDbXHnj0b3Wg9QFf1jfRnRbi1tsQYswyD5TXTT6HHHr7tgGn25qdIslWFFM2U=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R821e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033068173054;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0W6ejzHw_1715950602; 
Received: from
 x31i01179.sqa.na131.tbsite.net(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6ejzHw_1715950602) by smtp.aliyun-inc.com;
 Fri, 17 May 2024 20:56:51 +0800
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: [PATCH v14 0/3] Introduce EROFS support
Date: Fri, 17 May 2024 20:56:38 +0800
Message-Id: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
Received-SPF: pass client-ip=115.124.30.124;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-124.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

WyBUaGlzIGlzIGEgUkVTRU5EIHZlcnNpb24gb2YgdjEzIGR1ZSB0byBhIG1pcy1maXguIF0KCkhp
IGZvbGtzLAoKRVJPRlMgWzFdIGlzIGEgbGlnaHR3ZWlnaHQgcmVhZC1vbmx5IGZpbGVzeXN0ZW0g
ZGVzaWduZWQgZm9yIHBlcmZvcm1hbmNlCndoaWNoIGhhcyBhbHJlYWR5IGJlZW4gc2hpcHBlZCBp
biBtb3N0IExpbnV4IGRpc3RyaWJ1dGlvbnMgYXMgd2VsbCBhcyB3aWRlbHkKdXNlZCBpbiBzZXZl
cmFsIHNjZW5hcmlvcywgc3VjaCBhcyBBbmRyb2lkIHN5c3RlbSBwYXJ0aXRpb25zLCBjb250YWlu
ZXIKaW1hZ2VzLCBhbmQgcm9vdGZzIGZvciBlbWJlZGRlZCBkZXZpY2VzLgoKVGhpcyBwYXRjaCBi
cmluZ3MgRVJPRlMgdW5jb21wcmVzc2VkIHN1cHBvcnQgdG9nZXRoZXIgd2l0aCByZWxhdGVkIHRl
c3RzLgpOb3csIGl0J3MgcG9zc2libGUgdG8gYm9vdCBkaXJlY3RseSB0aHJvdWdoIEdSVUIgd2l0
aCBhbiBFUk9GUyByb290ZnMuCgpFUk9GUyBjb21wcmVzc2VkIGZpbGVzIHdpbGwgYmUgc3VwcG9y
dGVkIGxhdGVyIHNpbmNlIGl0IGhhcyBtb3JlIHdvcmsgdG8KcG9saXNoLgoKWzFdIGh0dHBzOi8v
ZXJvZnMuZG9jcy5rZXJuZWwub3JnCgp2MTI6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWIt
ZGV2ZWwvMjAyNDA1MTcwNDQwNTQuMjc1MjM3NS0xLWhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNv
bQpjaGFuZ2Vsb2cgc2luY2UgdjEyOgotIEFkZHJlc3MgQUxJR05fVVBfT1ZGKCkgc3VnZ2VzdGVk
IGJ5IERhbmllbDoKICAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1kZXZlbC9aa2N2N0c3
TUpCZzhzS2lFQHRvbXRpLmkubmV0LXNwYWNlLnBsCgpUZXN0ZWQtYnkgTGluayAoQ29tbWl0IDEp
OiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0wNS9t
c2cwMDAwMS5odG1sClJldmlld2VkLWJ5IExpbmsgKENvbW1pdCAyKTogaHR0cHM6Ly9saXN0cy5n
bnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDQvbXNnMDAxMDEuaHRtbApSZXZp
ZXdlZC1ieSBMaW5rIChDb21taXQgMik6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2
ZWwvWmtaOGZkZCtaQ2tUK3Q3bkB0b210aS5pLm5ldC1zcGFjZS5wbC8KCkdhbyBYaWFuZyAoMSk6
CiAgc2FmZW1hdGg6IEFkZCBBTElHTl9VUF9PVkYoKSB0aGF0IGNoZWNrcyBmb3Ige292ZXIsdW5k
ZXJ9ZmxvdwoKWWlmYW4gWmhhbyAoMik6CiAgZnMvZXJvZnM6IEFkZCBzdXBwb3J0IGZvciBFUk9G
UwogIGZzL2Vyb2ZzOiBBZGQgdGVzdHMgZm9yIEVST0ZTIGluIGdydWItZnMtdGVzdGVyCgogLmdp
dGlnbm9yZSAgICAgICAgICAgICAgICAgICB8ICAgIDEgKwogSU5TVEFMTCAgICAgICAgICAgICAg
ICAgICAgICB8ICAgIDggKy0KIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgfCAgICA3ICsK
IGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICAgfCAgICAzICstCiBncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYgIHwgICAgNSArCiBncnViLWNvcmUvZnMvZXJvZnMuYyAgICAgICAgIHwgMTAw
MCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIvc2FmZW1h
dGguaCAgICAgIHwgICAxNiArCiB0ZXN0cy9lcm9mc190ZXN0LmluICAgICAgICAgIHwgICAyMCAr
CiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgICAzMiArLQogOSBmaWxlcyBjaGFuZ2Vk
LCAxMDgwIGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0
IGdydWItY29yZS9mcy9lcm9mcy5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvZXJvZnNfdGVz
dC5pbgoKSW50ZXJkaWZmIGFnYWluc3QgdjEyOgoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9l
cm9mcy5jIGIvZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMKaW5kZXggNjMwZjk1ZTc1Li40NmNmYzJlNWMg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9lcm9mcy5jCisrKyBiL2dydWItY29yZS9mcy9lcm9m
cy5jCkBAIC00MDUsMTAgKzQwNSw4IEBAIGVyb2ZzX21hcF9ibG9ja3NfY2h1bmttb2RlIChncnVi
X2ZzaGVscF9ub2RlX3Qgbm9kZSwKICAgaWYgKGdydWJfYWRkIChwb3MsIGVyb2ZzX2lub2RlX3hh
dHRyX2lib2R5X3NpemUgKG5vZGUpLCAmcG9zKSkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JV
Ql9FUlJfT1VUX09GX1JBTkdFLCAiY2h1bmttYXAgcG9zaXRpb24gb3ZlcmZsb3cgd2hlbiBhZGRp
bmcgeGF0dHIgc2l6ZSIpOwogCi0gIC8qIHBvcyA9IEFMSUdOX1VQKHBvcywgdW5pdCkgKi8KLSAg
aWYgKGdydWJfYWRkIChwb3MsIHVuaXQgLSAxLCAmcG9zKSkKKyAgaWYgKEFMSUdOX1VQX09WRiAo
cG9zLCB1bml0LCAmcG9zKSkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09G
X1JBTkdFLCAicG9zaXRpb24gb3ZlcmZsb3cgd2hlbiBzZWVraW5nIGF0IHRoZSBzdGFydCBvZiBj
aHVua21hcCIpOwotICBwb3MgJj0gfih1bml0IC0gMSk7CiAKICAgLyogTm8gb3ZlcmZsb3cgZm9y
IG11bHRpcGxpY2F0aW9uIGFzIGNodW5rYml0cyA+PSA5IGFuZCBzaXplb2YodW5pdCkgPD0gOC4g
Ki8KICAgaWYgKGdydWJfYWRkIChwb3MsIGNodW5rbnIgKiB1bml0LCAmcG9zKSkKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oIGIvaW5jbHVkZS9ncnViL3NhZmVtYXRoLmgKaW5k
ZXggZmJkOWI1OTI1Li5iYWFlYTBlZjQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0
aC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oCkBAIC0zMiw2ICszMiwyMiBAQAogCiAj
ZGVmaW5lIGdydWJfY2FzdChhLCByZXMpCWdydWJfYWRkICgoYSksIDAsIChyZXMpKQogCisjZGVm
aW5lIEFMSUdOX1VQX09WRih2LCBhbGlnbiwgcmVzKSAJCQlcCisoewkJCQkJCQlcCisgIGJvb2wg
X19mYWlsZWQ7CQkJCQlcCisgIHR5cGVvZih2KSBhOwkJCQkJCVwKKwkJCQkJCQlcCisgIF9fZmFp
bGVkID0gZ3J1Yl9zdWIgKCh0eXBlb2YodikpKGFsaWduKSwgMSwgJmEpOwlcCisgIGlmIChfX2Zh
aWxlZCA9PSBmYWxzZSkJCQkJXAorICAgIHsJCQkJCQkJXAorICAgIF9fZmFpbGVkID0gZ3J1Yl9h
ZGQgKHYsIGEsIHJlcyk7CQkJXAorICAgIGlmIChfX2ZhaWxlZCA9PSBmYWxzZSkJCQkJXAorICAg
ICAgewkJCQkJCQlcCisgICAgICAgICoocmVzKSAmPSB+YTsJCQkJCVwKKyAgICAgIH0JCQkJCQkJ
XAorICAgIH0JCQkJCQkJXAorX19mYWlsZWQ7fSkKKwogI2Vsc2UKICNlcnJvciBnY2MgNS4xIG9y
IG5ld2VyIG9yIGNsYW5nIDguMCBvciBuZXdlciBpcyByZXF1aXJlZAogI2VuZGlmCgotLSAKMi4z
OS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
