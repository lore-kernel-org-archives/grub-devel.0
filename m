Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B19FDC3601E
	for <grub-devel@archiver.kernel.org>; Mon, 14 Apr 2025 02:37:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u49hI-00083d-Q9; Sun, 13 Apr 2025 22:37:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <TonyWWang-oc@zhaoxin.com>)
 id 1u49hF-00083P-Fb
 for grub-devel@gnu.org; Sun, 13 Apr 2025 22:37:17 -0400
Received: from mx2.zhaoxin.com ([61.152.208.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <TonyWWang-oc@zhaoxin.com>)
 id 1u49hC-0003JZ-QG
 for grub-devel@gnu.org; Sun, 13 Apr 2025 22:37:17 -0400
X-ASG-Debug-ID: 1744598221-1eb14e119c22d30001-Td4drV
Received: from ZXSHMBX1.zhaoxin.com (ZXSHMBX1.zhaoxin.com [10.28.252.163]) by
 mx2.zhaoxin.com with ESMTP id kVAhTWBecGh1Jbjg (version=TLSv1.2
 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NO);
 Mon, 14 Apr 2025 10:37:01 +0800 (CST)
X-Barracuda-Envelope-From: TonyWWang-oc@zhaoxin.com
X-Barracuda-RBL-Trusted-Forwarder: 10.28.252.163
Received: from ZXSHMBX3.zhaoxin.com (10.28.252.165) by ZXSHMBX1.zhaoxin.com
 (10.28.252.163) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.44; Mon, 14 Apr
 2025 10:37:01 +0800
Received: from ZXSHMBX3.zhaoxin.com ([fe80::8cc5:5bc6:24ec:65f2]) by
 ZXSHMBX3.zhaoxin.com ([fe80::8cc5:5bc6:24ec:65f2%6]) with mapi id
 15.01.2507.044; Mon, 14 Apr 2025 10:37:01 +0800
X-Barracuda-RBL-Trusted-Forwarder: 10.28.252.163
Received: from tony.zhaoxin.com (10.32.65.152) by ZXBJMBX03.zhaoxin.com
 (10.29.252.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.44; Mon, 14 Apr
 2025 09:20:12 +0800
From: Tony W Wang-oc <TonyWWang-oc@zhaoxin.com>
To: <grub-devel@gnu.org>
CC: <CobeChen@zhaoxin.com>, <TimGuo@zhaoxin.com>, <LeoLiu-oc@zhaoxin.com>,
 <SherryZhang@zhaoxin.com>, <JoanneBao@glenfly.com>, <JasonHe@zhaoxin.com>
Subject: [PATCH] i386: Reduce the time of set VESA mode by clearing FB
 directly for Zhaoxin/Glenfly card
Date: Mon, 14 Apr 2025 09:21:06 +0800
X-ASG-Orig-Subj: [PATCH] i386: Reduce the time of set VESA mode by clearing FB
 directly for Zhaoxin/Glenfly card
Message-ID: <20250414012106.54782-1-TonyWWang-oc@zhaoxin.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
X-Originating-IP: [10.32.65.152]
X-ClientProxiedBy: zxbjmbx1.zhaoxin.com (10.29.252.163) To
 ZXBJMBX03.zhaoxin.com (10.29.252.7)
X-Moderation-Data: 4/14/2025 10:36:59 AM
X-Barracuda-Connect: ZXSHMBX1.zhaoxin.com[10.28.252.163]
X-Barracuda-Start-Time: 1744598221
X-Barracuda-Encrypted: ECDHE-RSA-AES128-GCM-SHA256
X-Barracuda-URL: https://10.28.252.36:4443/cgi-mod/mark.cgi
X-Virus-Scanned: by bsmtpd at zhaoxin.com
X-Barracuda-Scan-Msg-Size: 2557
X-Barracuda-BRTS-Status: 1
X-Barracuda-Bayes: INNOCENT GLOBAL 0.0000 1.0000 -2.0210
X-Barracuda-Spam-Score: -2.02
X-Barracuda-Spam-Status: No,
 SCORE=-2.02 using global scores of TAG_LEVEL=1000.0
 QUARANTINE_LEVEL=1000.0 KILL_LEVEL=9.0 tests=
X-Barracuda-Spam-Report: Code version 3.2, rules version 3.2.3.139929
 Rule breakdown below
 pts rule name              description
 ---- ---------------------- --------------------------------------------------
Received-SPF: pass client-ip=61.152.208.219;
 envelope-from=TonyWWang-oc@zhaoxin.com; helo=mx2.zhaoxin.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_PBL=3.335,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hpbGUgY2FsbGluZyBWQklPUyB0byBzZXQgVkVTQSBtb2RlLCBCSU9TL0dSVUIgY2FuIGluZGlj
YXRlIFZCSU9TIHRvIGNsZWFyCmZyYW1lIGJ1ZmZlciwgaXQgY2FuIGFsc28gaW5kaWNhdGUgVkJJ
T1MgdG8gc2tpcCB0aGlzIGFuZCBkbyB0aGUgY2xlYXJpbmcKaXRzZWxmIGJ5IGFjY2VzcyBsaW5l
YXIgZnJhbWUgYnVmZmVyIGRpcmVjdGx5LgoKWmhhb3hpbi9HbGVuZmx5IFZCSU9TIGlzIHJ1bm5p
bmcgYXQgcmVhbCBtb2RlIGFuZCBjYW4gb25seSBhY2Nlc3MgdGhlIGZpcnN0CjFNIG1lbW9yeSwg
d2hpY2ggbWVhbnMgaXQgY2FuJ3QgYWNjZXNzIGxpbmVhciBmcmFtZSBidWZmZXIgZGlyZWN0bHku
IFNvIHRoZQpmaXJzdCB3YXkgd2lsbCB0YWtlIG1vcmUgdGltZS4KCkFkZCBhIHBhdGNoIGhlcmUg
dG8gdXNlIHRoZSBzZWNvbmQgd2F5IHRvIHNhdmUgdGltZSBmb3IgWmhhb3hpbi9HbGVuZmx5IGNh
cmQuCgpTaWduZWQtb2ZmLWJ5OiBKb2FubmUgQmFvIDxKb2FubmVCYW9AZ2xlbmZseS5jb20+ClNp
Z25lZC1vZmYtYnk6IFRvbnkgVyBXYW5nLW9jIDxUb255V1dhbmctb2NAemhhb3hpbi5jb20+ClRl
c3RlZC1ieTogU2hlcnJ5IFpoYW5nIDxTaGVycnlaaGFuZ0B6aGFveGluLmNvbT4KU3VnZ2VzdGVk
LWJ5OiBKYXNvbiBIZSA8SmFzb25IZUB6aGFveGluLmNvbT4KLS0tCiBncnViLWNvcmUvdmlkZW8v
aTM4Ni9wYy92YmUuYyB8IDMyICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZp
bGUgY2hhbmdlZCwgMzIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS92aWRl
by9pMzg2L3BjL3ZiZS5jIGIvZ3J1Yi1jb3JlL3ZpZGVvL2kzODYvcGMvdmJlLmMKaW5kZXggYTBi
YjlhZjA5Li43YWQ3Y2ZlZWMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS92aWRlby9pMzg2L3BjL3Zi
ZS5jCisrKyBiL2dydWItY29yZS92aWRlby9pMzg2L3BjL3ZiZS5jCkBAIC02NDMsNiArNjQzLDM4
IEBAIGdydWJfdmJlX3NldF92aWRlb19tb2RlIChncnViX3VpbnQzMl90IHZiZV9tb2RlLAogICBp
ZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FKQogICAgIHJldHVybiBncnViX2Vycm5vOwog
CisgIGdydWJfdWludDMyX3Qgc3RyaW5nX3NlZyA9IChjb250cm9sbGVyX2luZm8ub2VtX3N0cmlu
Z19wdHIgJiAweEZGRkYwMDAwKSA+PiAxNjsKKyAgZ3J1Yl91aW50MzJfdCBzdHJpbmdfb2Zmc2V0
ID0gY29udHJvbGxlcl9pbmZvLm9lbV9zdHJpbmdfcHRyICYgMHhGRkZGOworICBjb25zdCBjaGFy
ICogb2VtX3N0cmluZyA9IChjb25zdCBjaGFyICopIChzdHJpbmdfc2VnIDw8IDQpICsgc3RyaW5n
X29mZnNldDsKKworICBpZiAodmJlX21vZGUgPj0gMHgxMDAgJiYgb2VtX3N0cmluZyAhPSBOVUxM
ICYmICpvZW1fc3RyaW5nICE9ICdcMCcpCisgICAgeworICAgICAgaWYgKGdydWJfc3RybmNtcChv
ZW1fc3RyaW5nLCAiWmhhb3hpbiIsIDcpID09IDAgfHwgZ3J1Yl9zdHJuY21wKG9lbV9zdHJpbmcs
ICJHbGVuZmx5IiwgNykgPT0gMCkKKyAgICAgICAgeworICAgICAgICAgIGdydWJfdWludDhfdCAq
IGZiX3B0cjsKKyAgICAgICAgICBzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gbG9jYWxfbW9k
ZV9pbmZvOworICAgICAgICAgIGdydWJfc2l6ZV90IHBhZ2Vfc2l6ZTsKKyAgICAgICAgICBncnVi
X3NpemVfdCB2cmFtX3NpemUgPSBjb250cm9sbGVyX2luZm8udG90YWxfbWVtb3J5IDw8IDE2Owor
ICAgICAgICAgIGxvY2FsX21vZGVfaW5mby5oZWlnaHQgPSBuZXdfdmJlX21vZGVfaW5mby55X3Jl
c29sdXRpb247CisKKyAgICAgICAgICBpZiAoY29udHJvbGxlcl9pbmZvLnZlcnNpb24gPj0gMHgz
MDApCisgICAgICAgICAgICBsb2NhbF9tb2RlX2luZm8ucGl0Y2ggPSBuZXdfdmJlX21vZGVfaW5m
by5saW5fYnl0ZXNfcGVyX3NjYW5fbGluZTsKKyAgICAgICAgICBlbHNlCisgICAgICAgICAgICBs
b2NhbF9tb2RlX2luZm8ucGl0Y2ggPSBuZXdfdmJlX21vZGVfaW5mby5ieXRlc19wZXJfc2Nhbl9s
aW5lOworCisgICAgICAgICAgZmJfcHRyID0gKGdydWJfdWludDhfdCAqKSBuZXdfdmJlX21vZGVf
aW5mby5waHlzX2Jhc2VfYWRkcjsKKworICAgICAgICAgIHBhZ2Vfc2l6ZSA9IGxvY2FsX21vZGVf
aW5mby5waXRjaCAqIGxvY2FsX21vZGVfaW5mby5oZWlnaHQ7CisKKyAgICAgICAgICBpZiAodnJh
bV9zaXplID49IDIgKiBwYWdlX3NpemUpCisgICAgICAgICAgICBncnViX21lbXNldChmYl9wdHIs
IDAsIDIgKiBwYWdlX3NpemUpOworICAgICAgICAgIGVsc2UKKyAgICAgICAgICAgIGdydWJfbWVt
c2V0KGZiX3B0ciwgMCwgcGFnZV9zaXplKTsKKworICAgICAgICAgIHZiZV9tb2RlIHw9IDEgPDwg
MTU7CisgICAgICAgIH0KKyAgICB9CisKICAgLyogVHJ5IHRvIHNldCB2aWRlbyBtb2RlLiAgKi8K
ICAgc3RhdHVzID0gZ3J1Yl92YmVfYmlvc19zZXRfbW9kZSAodmJlX21vZGUsIDApOwogICBpZiAo
c3RhdHVzICE9IEdSVUJfVkJFX1NUQVRVU19PSykKLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
