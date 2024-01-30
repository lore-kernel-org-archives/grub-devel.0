Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98D7DC46CD2
	for <grub-devel@archiver.kernel.org>; Tue, 30 Jan 2024 10:18:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rUlCM-0005Su-Df; Tue, 30 Jan 2024 05:18:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <krishang@linux.ibm.com>)
 id 1rUlCK-0005Rm-2W
 for grub-devel@gnu.org; Tue, 30 Jan 2024 05:18:32 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <krishang@linux.ibm.com>)
 id 1rUlCH-0005Jb-Dc
 for grub-devel@gnu.org; Tue, 30 Jan 2024 05:18:31 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40UAHRFQ006773
 for <grub-devel@gnu.org>; Tue, 30 Jan 2024 10:18:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=xA3e+QuuHCjUMTe2qF9F54VHeY7hmM7Y5lutVxCrXW0=;
 b=Wf9iy48Ud6A3iOI/+BP5TjadNOhb13Q6EjUf3zDDVUOk0PqkMkNy2Cmg1P3QjMo9ATQy
 Mex9Xa+kBakOcAyTbyJ/9+zM8lsnpE1wwmRyqlEFBqtBPo6pgviqYzuHLCAwBxTIbhgY
 baCGDrQ4q4Q6Xkf7CavAQ6TJ1Hfh+0IGOqpLpE8vwWh3cT3z2G6DTsf4JbMD3j08ai/V
 z9WLes6AJmOYoFW2wSWqxEwPJWP1+9Wv4gYfH8tw9mLGwbDXBkjn9999PVKh8iMYzxOD
 34/8uqBOCQd7qYT3K31M4aduiZKSszjayUjhk7dHYFrAe9PCWxMeBKm6sEeqxgsGUwjE fg== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3vxy7kg0qf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 30 Jan 2024 10:18:23 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 40U8kfFd007188
 for <grub-devel@gnu.org>; Tue, 30 Jan 2024 10:18:22 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3vwev25mn4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 30 Jan 2024 10:18:22 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 40UAIJL61770134
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 30 Jan 2024 10:18:20 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CA5DA2007E;
 Tue, 30 Jan 2024 10:18:19 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3679D2007A;
 Tue, 30 Jan 2024 10:18:19 +0000 (GMT)
Received: from ltcden6-lp50.aus.stglabs.ibm.com (unknown [9.3.101.157])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 30 Jan 2024 10:18:19 +0000 (GMT)
From: Krishan Gopal Saraswat <krishang@linux.ibm.com>
To: grub-devel@gnu.org
Cc: Krishan Gopal Saraswat <krishang@linux.ibm.com>
Subject: [PATCH] Skip tests if tool/dependency is not installed
Date: Tue, 30 Jan 2024 04:18:13 -0600
Message-Id: <20240130101813.599946-1-krishang@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: v0n5iOyK8lqVNIUUiYSc-y2qXj1cPkE3
X-Proofpoint-GUID: v0n5iOyK8lqVNIUUiYSc-y2qXj1cPkE3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-30_05,2024-01-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0
 lowpriorityscore=0 mlxscore=0 bulkscore=0 priorityscore=1501
 malwarescore=0 adultscore=0 clxscore=1011 phishscore=0 impostorscore=0
 mlxlogscore=650 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2401300074
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=krishang@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

Q3VycmVudGx5IG1hbnkgdGVzdHMgZW5kcyB1cCBpbiBhbiBFUlJPUiBzdGF0ZSBkdWUgdG8gdGhl
IGVudmlyb25tZW50IG5vdApoYXZpbmcgcmVsZXZhbnQgdG9vbHMsIG1ham9ybHkgYmVpbmcgZHVl
IHRvIGRpZmZlcmVudCBmaWxlIHN5c3RlbXMuCgpGb3IgZXhhbXBsZSBiZWZvcmUgdGhpcyBwYXRj
aCB0aGUgbnRmcyB0ZXN0IGZhaWxzIHdpdGggdGhlIGZvbGxvd2luZyBlcnJvcjoKCiAgICBta2Zz
Lm50ZnMgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgbnRmcy4KICAgIEVSUk9SIG50ZnNfdGVz
dCAoZXhpdCBzdGF0dXM6IDk5KQoKVGhpcyB3YXMgY2F1c2VkIGR1ZSB0byBpdCByZXR1cm5pbmcg
OTkgZXhpdCBzdGF0dXMsIHdoaWNoIHJlcHJlc2VudHMgRVJST1IuCklmIGEgcGFydGljdWxhciB0
b29sIGlzIG5vdCBpbnN0YWxsZWQvIGRlcGVuZGVjaWVzIG5vdCBtZXQsIGl0IHNob3VsZCBnbyB0
bwpTS0lQIHN0YXRlLgoKQWZ0ZXIgdGhpcyBwYXRjaCwgbnRmcyB0ZXN0IHNraXBzIGlmIHRoZSB0
b29sIGlzIG5vdCBhdmFpbGFibGUsIHdpdGggdGhlCmZvbGxvd2luZyBtZXNzYWdlOgoKICAgIG1r
ZnMubnRmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCBudGZzLgogICAgU0tJUCBudGZzX3Rl
c3QgKGV4aXQgc3RhdHVzOiA3NykKCk1hbnkgc3VjaCB0ZXN0IGNhc2VzIGhhZCBzaW1pbGFyIGZh
aWx1cmVzIGFuZCBoYXZlIGJlZW4gbW9kaWZpZWQgdG8gU0tJUCBzdGF0ZS4KClRoZSBmb2xsb3dp
bmcgdGVzdCBjYXNlcyBhbHNvIGhhZCBzaW1pbGFyIGZhaWx1cmVzIGFuZCBoYXZlIGJlZW4gbW9k
aWZpZWQgZnJvbQpFUlJPUiB0byBTS0lQIHN0YXRlOgogICAgaGZzcGx1c190ZXN0LCBudGZzX3Rl
c3QsIHJlaXNlcmZzX3Rlc3QsIGYyZnNfdGVzdCwgbmlsZnMyX3Rlc3QsIHJvbWZzX3Rlc3QsIGV4
ZmF0X3Rlc3QsIHVkZl90ZXN0LCBoZnNfdGVzdCwgamZzX3Rlc3QsIGJ0cmZzX3Rlc3QsIHpmc190
ZXN0LCB4ZnNfdGVzdAoKU2lnbmVkLW9mZi1ieTogS3Jpc2hhbiBHb3BhbCBTYXJhc3dhdCA8a3Jp
c2hhbmdAbGludXguaWJtLmNvbT4KLS0tCiBidHJmc190ZXN0LmluICAgIHwgMiArLQogZXhmYXRf
dGVzdC5pbiAgICB8IDIgKy0KIGYyZnNfdGVzdC5pbiAgICAgfCAyICstCiBoZnNfdGVzdC5pbiAg
ICAgIHwgNCArKy0tCiBoZnNwbHVzX3Rlc3QuaW4gIHwgMiArLQogamZzX3Rlc3QuaW4gICAgICB8
IDIgKy0KIG5pbGZzMl90ZXN0LmluICAgfCAyICstCiBudGZzX3Rlc3QuaW4gICAgIHwgNCArKy0t
CiByZWlzZXJmc190ZXN0LmluIHwgMiArLQogcm9tZnNfdGVzdC5pbiAgICB8IDIgKy0KIHVkZl90
ZXN0LmluICAgICAgfCAyICstCiB4ZnNfdGVzdC5pbiAgICAgIHwgMiArLQogemZzX3Rlc3QuaW4g
ICAgICB8IDIgKy0KIDEzIGZpbGVzIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDE1IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2J0cmZzX3Rlc3QuaW4gYi9idHJmc190ZXN0LmluCmluZGV4
IDBkMDk4YzkuLmEwN2QyZTUgMTAwNjQ0Ci0tLSBhL2J0cmZzX3Rlc3QuaW4KKysrIGIvYnRyZnNf
dGVzdC5pbgpAQCAtMTIsNyArMTIsNyBAQCBmaQogCiBpZiAhIHdoaWNoIG1rZnMuYnRyZnMgPi9k
ZXYvbnVsbCAyPiYxOyB0aGVuCiAgICBlY2hvICJta2ZzLmJ0cmZzIG5vdCBpbnN0YWxsZWQ7IGNh
bm5vdCB0ZXN0IGJ0cmZzLiIKLSAgIGV4aXQgOTkKKyAgIGV4aXQgNzcKIGZpCiAKICJAYnVpbGRk
aXJAL2dydWItZnMtdGVzdGVyIiBidHJmcwpkaWZmIC0tZ2l0IGEvZXhmYXRfdGVzdC5pbiBiL2V4
ZmF0X3Rlc3QuaW4KaW5kZXggNzkzOWYyNS4uN2FjZGUxOSAxMDA2NDQKLS0tIGEvZXhmYXRfdGVz
dC5pbgorKysgYi9leGZhdF90ZXN0LmluCkBAIC0xMiw3ICsxMiw3IEBAIGZpCiAKIGlmICEgd2hp
Y2ggbWtmcy5leGZhdCA+L2Rldi9udWxsIDI+JjE7IHRoZW4KICAgIGVjaG8gIm1rZnMuZXhmYXQg
bm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgZXhGQVQuIgotICAgZXhpdCA5OQorICAgZXhpdCA3
NwogZmkKIAogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIGV4ZmF0CmRpZmYgLS1naXQgYS9m
MmZzX3Rlc3QuaW4gYi9mMmZzX3Rlc3QuaW4KaW5kZXggODVmOGNjOC4uYTAyMGEwZiAxMDA2NDQK
LS0tIGEvZjJmc190ZXN0LmluCisrKyBiL2YyZnNfdGVzdC5pbgpAQCAtMTIsNyArMTIsNyBAQCBm
aQogCiBpZiAhIHdoaWNoIG1rZnMuZjJmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4KICBlY2hvICJt
a2ZzLmYyZnMgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgZjJmcy4iCi0gZXhpdCA5OQorIGV4
aXQgNzcKIGZpCiAKIApkaWZmIC0tZ2l0IGEvaGZzX3Rlc3QuaW4gYi9oZnNfdGVzdC5pbgppbmRl
eCA5NjBmMWNiLi4wNzc2ODNjIDEwMDY0NAotLS0gYS9oZnNfdGVzdC5pbgorKysgYi9oZnNfdGVz
dC5pbgpAQCAtMTIsMTIgKzEyLDEyIEBAIGZpCiAKIGlmICEgd2hpY2ggbWtmcy5oZnMgPi9kZXYv
bnVsbCAyPiYxOyB0aGVuCiAgICBlY2hvICJta2ZzLmhmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3Qg
dGVzdCBIRlMuIgotICAgZXhpdCA5OQorICAgZXhpdCA3NwogZmkKIAogaWYgISBncmVwIC1xIG1h
Y19yb21hbiAvcHJvYy9tb2R1bGVzICYmICEgbW9kcHJvYmUgbWFjX3JvbWFuOyB0aGVuCiAgICBl
Y2hvICJubyBtYWMtcm9tYW4gc3VwcG9ydDsgY2Fubm90IHRlc3QgSEZTLiIKLSAgIGV4aXQgOTkK
KyAgIGV4aXQgNzcKIGZpCiAKICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiBoZnMKZGlmZiAt
LWdpdCBhL2hmc3BsdXNfdGVzdC5pbiBiL2hmc3BsdXNfdGVzdC5pbgppbmRleCBmNzI3Y2YwLi5j
YjM2YTM2IDEwMDY0NAotLS0gYS9oZnNwbHVzX3Rlc3QuaW4KKysrIGIvaGZzcGx1c190ZXN0Lmlu
CkBAIC0xMiw3ICsxMiw3IEBAIGZpCiAKIGlmICEgd2hpY2ggbWtmcy5oZnNwbHVzID4vZGV2L251
bGwgMj4mMTsgdGhlbgogICAgZWNobyAibWtmcy5oZnNwbHVzIG5vdCBpbnN0YWxsZWQ7IGNhbm5v
dCB0ZXN0IGhmc3BsdXMuIgotICAgZXhpdCA5OQorICAgZXhpdCA3NwogZmkKIAogIkBidWlsZGRp
ckAvZ3J1Yi1mcy10ZXN0ZXIiIGhmc3BsdXMKZGlmZiAtLWdpdCBhL2pmc190ZXN0LmluIGIvamZz
X3Rlc3QuaW4KaW5kZXggZDEzNzgwZS4uODZmOWViZSAxMDA2NDQKLS0tIGEvamZzX3Rlc3QuaW4K
KysrIGIvamZzX3Rlc3QuaW4KQEAgLTEyLDcgKzEyLDcgQEAgZmkKIAogaWYgISB3aGljaCBta2Zz
LmpmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4KICAgIGVjaG8gIm1rZnMuamZzIG5vdCBpbnN0YWxs
ZWQ7IGNhbm5vdCB0ZXN0IEpGUy4iCi0gICBleGl0IDk5CisgICBleGl0IDc3CiBmaQogCiAiQGJ1
aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgamZzCmRpZmYgLS1naXQgYS9uaWxmczJfdGVzdC5pbiBi
L25pbGZzMl90ZXN0LmluCmluZGV4IDhjYzkzNzUuLjcxOTk3MmYgMTAwNjQ0Ci0tLSBhL25pbGZz
Ml90ZXN0LmluCisrKyBiL25pbGZzMl90ZXN0LmluCkBAIC0xMiw3ICsxMiw3IEBAIGZpCiAKIGlm
ICEgd2hpY2ggbWtmcy5uaWxmczIgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCiAgICBlY2hvICJta2Zz
Lm5pbGZzMiBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCBuaWxmczIuIgotICAgZXhpdCA5OQor
ICAgZXhpdCA3NwogZmkKIAogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIG5pbGZzMgpkaWZm
IC0tZ2l0IGEvbnRmc190ZXN0LmluIGIvbnRmc190ZXN0LmluCmluZGV4IGMyYjA4ZDIuLmRhNzNj
NTkgMTAwNjQ0Ci0tLSBhL250ZnNfdGVzdC5pbgorKysgYi9udGZzX3Rlc3QuaW4KQEAgLTEyLDEy
ICsxMiwxMiBAQCBmaQogCiBpZiAhIHdoaWNoIG1rZnMubnRmcyA+L2Rldi9udWxsIDI+JjE7IHRo
ZW4KICAgIGVjaG8gIm1rZnMubnRmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCBudGZzLiIK
LSAgIGV4aXQgOTkKKyAgIGV4aXQgNzcKIGZpCiAKIGlmICEgd2hpY2ggc2V0ZmF0dHIgPi9kZXYv
bnVsbCAyPiYxOyB0aGVuCiAgICBlY2hvICJzZXRmYXR0ciBub3QgaW5zdGFsbGVkOyBjYW5ub3Qg
dGVzdCBudGZzLiIKLSAgIGV4aXQgOTkKKyAgIGV4aXQgNzcKIGZpCiAKICJAYnVpbGRkaXJAL2dy
dWItZnMtdGVzdGVyIiBudGZzCmRpZmYgLS1naXQgYS9yZWlzZXJmc190ZXN0LmluIGIvcmVpc2Vy
ZnNfdGVzdC5pbgppbmRleCAzNzIyNmMwLi4zNmUzNGMzIDEwMDY0NAotLS0gYS9yZWlzZXJmc190
ZXN0LmluCisrKyBiL3JlaXNlcmZzX3Rlc3QuaW4KQEAgLTEyLDcgKzEyLDcgQEAgZmkKIAogaWYg
ISB3aGljaCBta2ZzLnJlaXNlcmZzID4vZGV2L251bGwgMj4mMTsgdGhlbgogICAgZWNobyAibWtm
cy5yZWlzZXJmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCByZWlzZXJmcy4iCi0gICBleGl0
IDk5CisgICBleGl0IDc3CiBmaQogCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgcmVpc2Vy
ZnMKZGlmZiAtLWdpdCBhL3JvbWZzX3Rlc3QuaW4gYi9yb21mc190ZXN0LmluCmluZGV4IGY5Njhl
OWIuLjk4YmI1MGMgMTAwNjQ0Ci0tLSBhL3JvbWZzX3Rlc3QuaW4KKysrIGIvcm9tZnNfdGVzdC5p
bgpAQCAtNCw3ICs0LDcgQEAgc2V0IC1lCiAKIGlmICEgd2hpY2ggZ2Vucm9tZnMgPi9kZXYvbnVs
bCAyPiYxOyB0aGVuCiAgICBlY2hvICJnZW5yb21mcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVz
dCByb21mcy4iCi0gICBleGl0IDk5CisgICBleGl0IDc3CiBmaQogCiAiQGJ1aWxkZGlyQC9ncnVi
LWZzLXRlc3RlciIgcm9tZnMKZGlmZiAtLWdpdCBhL3VkZl90ZXN0LmluIGIvdWRmX3Rlc3QuaW4K
aW5kZXggMzAyYjI4YS4uODk2OGZiMSAxMDA2NDQKLS0tIGEvdWRmX3Rlc3QuaW4KKysrIGIvdWRm
X3Rlc3QuaW4KQEAgLTEyLDcgKzEyLDcgQEAgZmkKIAogaWYgISB3aGljaCBta3VkZmZzID4vZGV2
L251bGwgMj4mMTsgdGhlbgogICAgZWNobyAibWt1ZGZmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3Qg
dGVzdCBVREYuIgotICAgZXhpdCA5OQorICAgZXhpdCA3NwogZmkKIAogIkBidWlsZGRpckAvZ3J1
Yi1mcy10ZXN0ZXIiIHVkZgpkaWZmIC0tZ2l0IGEveGZzX3Rlc3QuaW4gYi94ZnNfdGVzdC5pbgpp
bmRleCA1ZTAyOWMxLi44YTY0OGFhIDEwMDY0NAotLS0gYS94ZnNfdGVzdC5pbgorKysgYi94ZnNf
dGVzdC5pbgpAQCAtMTIsNyArMTIsNyBAQCBmaQogCiBpZiAhIHdoaWNoIG1rZnMueGZzID4vZGV2
L251bGwgMj4mMTsgdGhlbgogICAgZWNobyAibWtmcy54ZnMgbm90IGluc3RhbGxlZDsgY2Fubm90
IHRlc3QgeGZzLiIKLSAgIGV4aXQgOTkKKyAgIGV4aXQgNzcKIGZpCiAKIApkaWZmIC0tZ2l0IGEv
emZzX3Rlc3QuaW4gYi96ZnNfdGVzdC5pbgppbmRleCA1OGNjMjViLi41ZDBmMDdkIDEwMDY0NAot
LS0gYS96ZnNfdGVzdC5pbgorKysgYi96ZnNfdGVzdC5pbgpAQCAtMTIsNyArMTIsNyBAQCBmaQog
CiBpZiAhIHdoaWNoIHpwb29sID4vZGV2L251bGwgMj4mMTsgdGhlbgogICAgZWNobyAienBvb2wg
bm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKLSAgIGV4aXQgOTkKKyAgIGV4aXQgNzcK
IGZpCiAKICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnMKLS0gCjIuMzkuMwoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
