Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95CA3C282CD
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 16:51:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp8zu-0004cL-PL; Mon, 03 Mar 2025 11:50:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tp8zm-0004aN-M2
 for grub-devel@gnu.org; Mon, 03 Mar 2025 11:50:24 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tp8zg-0002vB-Hy
 for grub-devel@gnu.org; Mon, 03 Mar 2025 11:50:21 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 523GF7Z0002207;
 Mon, 3 Mar 2025 16:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=hbXzG+/6aTyHsAp+1T8px8NDZBg5lnP/SpnZFfjRf
 yY=; b=IoeI15b5bJdQM+PaE8R/7G4kfy8o5/CB6Jz3CgY+8vQ/gBBGvu5yqWaTU
 06cDLsxFrOQ2qtxaG30jlE5OcL4zpYA5lzazBePWZH8HwiMhO+Amq9B38peq6Bap
 6VDg90z4MBx/8GuC5g8Wddyi94a47+PMpDTeH5xlie4okFstv6CLb+uGKIJNtYAG
 mI9ns63fe+faq8lBON1Zn8KkJPC3ysY+vHHUhWnDpyGyDnnxHaMsX/rN9TbL+JuB
 FHtMMneeFuSqJwPQqO4oFApj+GMy0Vd5rhGUDAy6V4RmkpChb2/wt5hdjZUlQOqI
 d5hdDQipJgjlR0JbU1Glo+J1LDreQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 454xr4wg70-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 03 Mar 2025 16:50:09 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 523EZpmY020928;
 Mon, 3 Mar 2025 16:50:09 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 454esjrnpy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 03 Mar 2025 16:50:09 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 523Go1nV31654420
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 3 Mar 2025 16:50:01 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5E2312004B;
 Mon,  3 Mar 2025 16:50:01 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4C65A20040;
 Mon,  3 Mar 2025 16:49:58 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.61.250.61])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  3 Mar 2025 16:49:57 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mamatha4@linux.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v2] powerpc: increase MIN RMA size for CAS negotiation
Date: Mon,  3 Mar 2025 22:19:22 +0530
Message-ID: <20250303164922.38585-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ZZiBoXGnbDz3S4BtavxEFVQKY621ljto
X-Proofpoint-ORIG-GUID: ZZiBoXGnbDz3S4BtavxEFVQKY621ljto
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-03_08,2025-03-03_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0
 adultscore=0 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502100000 definitions=main-2503030126
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.01, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q2hhbmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxsIHJlc3VsdApp
biBtb3JlIG1lbW9yeSBhdCBib290IHRpbWUgZm9yIFBvd2VyUEMuIFdoZW4gdlRQTSwgU2VjdXJl
IEJvb3Qgb3IKRkFEdW1wIGFyZSBlbmFibGVkIG9uIFBvd2VyUEMsIHRoZSA1MTIgTUIgUk1BIG1l
bW9yeSBpcyBub3Qgc3VmZmljaWVudCBmb3IKYm9vdGluZy4gV2l0aCB0aGlzIDUxMiBNQiBSTUEs
IEdSVUIyIHJ1bnMgb3V0IG9mIG1lbW9yeSBhbmQgZmFpbHMgdG8KYm9vdCB0aGUgbWFjaGluZS4g
U29tZXRpbWVzIGV2ZW4gdXNhZ2Ugb2YgQ0RST00gd2hpY2ggcmVxdWlyZXMgbW9yZQptZW1vcnkg
Zm9yIGluc3RhbGxhdGlvbiBhbG9uZyB3aXRoIHRoZSBvcHRpb25zIG1lbnRpb25lZCBhYm92ZSB0
cm91Ymxlcwp0aGUgYm9vdCBtZW1vcnkgYW5kIHJlc3VsdCBpbiBib290IGZhaWx1cmVzLiBJbmNy
ZWFzaW5nIHRoZSBSTUEgc2l6ZQp3aWxsIHJlc29sdmVzIG11bHRpcGxlIG91dCBvZiBtZW1vcnkg
aXNzdWVzIG9ic2VydmVkIGluIFBvd2VyUEMuCgpGYWlsdXJlIGRldGFpbHMgKEdSVUIyIGRlYnVn
cyk6CgogIGtlcm4vaWVlZTEyNzUvaW5pdC5jOjU1MDogbW0gcmVxdWVzdGVkIHJlZ2lvbiBvZiBz
aXplIDg1MTMwMDAsIGZsYWdzIDEKICBrZXJuL2llZWUxMjc1L2luaXQuYzo1NjM6IENhbm5vdCBz
YXRpc2Z5IGFsbG9jYXRpb24gYW5kIHJldGFpbiBtaW5pbXVtIHJ1bnRpbWUgc3BhY2UKICBrZXJu
L2llZWUxMjc1L2luaXQuYzo1NTA6IG1tIHJlcXVlc3RlZCByZWdpb24gb2Ygc2l6ZSA4NTEzMDAw
LCBmbGFncyAwCiAga2Vybi9pZWVlMTI3NS9pbml0LmM6NTYzOiBDYW5ub3Qgc2F0aXNmeSBhbGxv
Y2F0aW9uIGFuZCByZXRhaW4gbWluaW11bSBydW50aW1lIHNwYWNlCiAga2Vybi9maWxlLmM6MjE1
OiBDbG9zaW5nIGAvcHBjL3BwYzY0L2luaXRyZC5pbWcnIC4uLgogIGtlcm4vZGlzay5jOjI5Nzog
Q2xvc2luZyBgaWVlZTEyNzUvL3ZkZXZpY2Uvdi1zY3NpQDMwMDAwMDY3L2Rpc2tAODMwMDAwMDAw
MDAwMDAwMCcuLi4KICBrZXJuL2Rpc2suYzozMTE6IENsb3NpbmcgYGllZWUxMjc1Ly92ZGV2aWNl
L3Ytc2NzaUAzMDAwMDA2Ny9kaXNrQDgzMDAwMDAwMDAwMDAwMDAnIHN1Y2NlZWRlZC4KICBrZXJu
L2ZpbGUuYzoyMjU6IENsb3NpbmcgYC9wcGMvcHBjNjQvaW5pdHJkLmltZycgZmFpbGVkIHdpdGgg
My4KICBrZXJuL2ZpbGUuYzoxNDg6IE9wZW5pbmcgYC9wcGMvcHBjNjQvaW5pdHJkLmltZycgc3Vj
Y2VlZGVkLgogIGVycm9yOiAuLi8uLi9ncnViLWNvcmUva2Vybi9tbS5jOjU1MjpvdXQgb2YgbWVt
b3J5LgoKU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29t
PgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8IDMxICsrKysrKysrKysrKysr
KysrKysrKysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyNyBpbnNlcnRpb25zKCspLCA0IGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBi
L2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCBkZmJkMGI4Li4zNGU5ZTEzIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC04NTIsNyArODUyLDcgQEAgZ3J1Yl9pZWVlMTI3NV9p
Ym1fY2FzICh2b2lkKQogICAgIC52ZWMxID0gMHg4MCwgLyogaWdub3JlICovCiAgICAgLnZlYzJf
c2l6ZSA9IDEgKyBzaXplb2YgKHN0cnVjdCBvcHRpb25fdmVjdG9yMikgLSAyLAogICAgIC52ZWMy
ID0gewotICAgICAgMCwgMCwgLTEsIC0xLCAtMSwgLTEsIC0xLCA1MTIsIC0xLCAwLCA0OAorICAg
ICAgMCwgMCwgLTEsIC0xLCAtMSwgLTEsIC0xLCA3NjgsIC0xLCAwLCA0OAogICAgIH0sCiAgICAg
LnZlYzNfc2l6ZSA9IDIgLSAxLAogICAgIC52ZWMzID0gMHgwMGUwLCAvKiBhc2sgZm9yIEZQICsg
Vk1YICsgREZQIGJ1dCBkb24ndCBoYWx0IGlmIHVuc2F0aXNmaWVkICovCkBAIC04ODksNiArODg5
LDEwIEBAIGdydWJfY2xhaW1faGVhcCAodm9pZCkKIHsKICAgZ3J1Yl9lcnJfdCBlcnI7CiAgIGdy
dWJfdWludDMyX3QgdG90YWwgPSBIRUFQX01BWF9TSVpFOworI2lmIGRlZmluZWQoX19wb3dlcnBj
X18pCisgIGdydWJfdWludDMyX3QgaWJtX2NhX3N1cHBvcnRfcmVib290ID0gMDsKKyAgZ3J1Yl9z
c2l6ZV90IGFjdHVhbDsKKyNlbmRpZgogCiAgIGVyciA9IGdydWJfaWVlZTEyNzVfdG90YWxfbWVt
ICgmcm1vX3RvcCk7CiAKQEAgLTkwMSwxMSArOTA1LDMwIEBAIGdydWJfY2xhaW1faGVhcCAodm9p
ZCkKICAgICBncnViX21tX2FkZF9yZWdpb25fZm4gPSBncnViX2llZWUxMjc1X21tX2FkZF9yZWdp
b247CiAKICNpZiBkZWZpbmVkKF9fcG93ZXJwY19fKQorICAvKiBDaGVjayBpZiBpdCdzIGEgQ0FT
IHJlYm9vdCB3aXRoIGJlbG93IHByb3BlcnR5LiBJZiBzbywgd2Ugd2lsbCBza2lwIENBUyBjYWxs
ICovCisgIGlmIChncnViX2llZWUxMjc1X2dldF9pbnRlZ2VyX3Byb3BlcnR5IChncnViX2llZWUx
Mjc1X2Nob3NlbiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJp
Ym0sY2xpZW50LWFyY2hpdGVjdHVyZS1zdXBwb3J0LXJlYm9vdCIsCisgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAmaWJtX2NhX3N1cHBvcnRfcmVib290LAorICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mIChpYm1fY2Ffc3VwcG9y
dF9yZWJvb3QpLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgJmFj
dHVhbCkgPj0gMCkKKyAgICBncnViX2RwcmludGYgKCJpZWVlMTI3NSIsICJpYm0sY2xpZW50LWFy
Y2hpdGVjdHVyZS1zdXBwb3J0LXJlYm9vdDogJXVcbiIsCisgICAgICAgICAgICAgICAgICBpYm1f
Y2Ffc3VwcG9ydF9yZWJvb3QpOworCiAgIGlmIChncnViX2llZWUxMjc1X3Rlc3RfZmxhZyAoR1JV
Ql9JRUVFMTI3NV9GTEFHX0NBTl9UUllfQ0FTX0ZPUl9NT1JFX01FTU9SWSkpCiAgICAgewotICAg
ICAgLyogaWYgd2UgaGF2ZSBhbiBlcnJvciwgZG9uJ3QgY2FsbCBDQVMsIGp1c3QgaG9wZSBmb3Ig
dGhlIGJlc3QgKi8KLSAgICAgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSAmJiBybW9fdG9wIDwg
KDUxMiAqIDEwMjQgKiAxMDI0KSkKLQlncnViX2llZWUxMjc1X2libV9jYXMgKCk7CisgICAgICAv
KgorICAgICAgICogSWYgd2UgaGF2ZSBhbiBlcnJvciBvciB0aGUgcmVib290IGlzIGRldGVjdGVk
IGFzIENBUyByZWJvb3QsCisgICAgICAgKiBkb24ndCBjYWxsIENBUywganVzdCBob3BlIGZvciB0
aGUgYmVzdC4KKyAgICAgICAqIEFsb25nIHdpdGggdGhlIGFib3ZlLCBpZiB0aGUgcm1vX3RvcCBp
cyA1MTIgTUIgb3IgYWJvdmUuIFdlCisgICAgICAgKiB3aWxsIHNraXAgdGhlIENBUyBjYWxsLiBU
aG91Z2ggaWYgd2UgY2FsbCBDQVMsIHRoZSBybW9fdG9wIHdpbGwKKyAgICAgICAqIGJlIHNldCB0
byA3NjggTUIgdmlhIENBUyBWZWN0b3IyLiBUaGlzIGNvbmRpdGlvbiBpcyByZXF1aXJlZCB0byBh
dm9pZCB0aGUKKyAgICAgICAqIGlzc3VlIHdoZXJlIHRoZSBvbGRlciBMaW51eCBrZXJuZWxzIGFy
ZSBzdGlsbCB1c2luZyBybW9fdG9wIGFzIDUxMiBNQi4KKyAgICAgICAqIElmIHdlIGNhbGwgQ0FT
IHdoZXJlIHJtb190b3AgaXMgbGVzcyB0aGVuIDc2OCBNQiwgdGhpcyB3aWxsIHJlc3VsdCBpbiBh
biBpc3N1ZQorICAgICAgICogZHVlIHRvIElCTSBDQVMgcmVib290IGZlYXR1cmUgYW5kIHdlIHdv
bid0IGJlIGFibGUgdG8gYm9vdCB0aGUgbmV3ZXIga2VybmVsLgorICAgICAgICogVGhlIG1hY2hp
bmUgd2lsbCBib290IHdpdGggdGhlIGxhc3QgYm9vdGVkIGtlcm5lbCB3aGljaCBoYXMgcm1vX3Rv
cCBhcyA1MTIgTUIuCisgICAgICAgKi8KKyAgICAgIGlmICghaWJtX2NhX3N1cHBvcnRfcmVib290
ICYmIGVyciA9PSBHUlVCX0VSUl9OT05FICYmIHJtb190b3AgPCAoNTEyICogMTAyNCAqIDEwMjQp
KQorICAgICAgICBncnViX2llZWUxMjc1X2libV9jYXMgKCk7CiAgICAgfQogI2VuZGlmCiAKLS0g
CjIuMzkuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
