Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7FB95CAC593
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 11:07:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy6zq-0005F0-O4; Mon, 15 Sep 2025 07:03:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uy6zh-0005Cn-Va
 for grub-devel@gnu.org; Mon, 15 Sep 2025 07:03:38 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uy6zT-0004cI-K0
 for grub-devel@gnu.org; Mon, 15 Sep 2025 07:03:37 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58F7XWkb011685;
 Mon, 15 Sep 2025 11:03:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=eopEOBjLH5cgV/Bi2
 4Ct6x4v+b0UaNZGz3UQuymWVF4=; b=Jgc1m4DGd1wv4YgYz0R+dGT4CFkcp4UQE
 LE0qic/9dhQaunrK0xxkrcs0dfzDRjsMHwrkb8Bn3qh1/PCqA4u2V8EmB0uYcmJM
 wlSFLkPY2YQwIIqPUSyxMPDJf1I51Ibyu4taj3Lx/Q+J2Z86f9PTQmRPUzo8Lu9R
 HDU7onYhGN2ct1dgMs+tdEkX3zSk0ThNDlJmEwaGSMQT5+W7trUYt/Tg4JyJ448G
 7pwAjOcAUY4iAQTiQpNDjYpXOFTxAtxlr+jYR4zABeyCVPH1TWlpblvhvr/YsHNJ
 nxBHDG2XXfIaxB2qmhvyBY/yB4Z8xta6CJ/tyVt1hlSsqAgWpN3Vg==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 494y1x1m8s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 11:03:17 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58FB1TFD028945;
 Mon, 15 Sep 2025 11:03:16 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 494y1x1m8q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 11:03:16 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58F8t4lO018632;
 Mon, 15 Sep 2025 11:03:15 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 495n5m5u03-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 11:03:15 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58FB3BCI56033570
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 15 Sep 2025 11:03:11 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 65B1320043;
 Mon, 15 Sep 2025 11:03:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BB0C020040;
 Mon, 15 Sep 2025 11:03:07 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.79.204.18])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 15 Sep 2025 11:03:07 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v11 02/22] crypto: Move storage for grub_crypto_pk_* to
 crypto.c
Date: Mon, 15 Sep 2025 16:31:09 +0530
Message-Id: <20250915110129.20898-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250915110129.20898-1-sudhakar@linux.ibm.com>
References: <20250915110129.20898-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTEzMDAxMCBTYWx0ZWRfX1t2vhwgqRuHe
 mDyX9lpeZpEV6YanaECgf9cBCLrhacxXQSzoHdW9ymzon9sIHM2TWnXeORDXUdWDxL6zrhZN5Cp
 Oqi1mnsWlMmocH7aTd+f1GdSjSJMAP6VMw/hzfD6teS9518NiHc1Bm9aL2WR05yqyE0UXzj4nrR
 D5zBGsrJ0OfrGbaIhmUupexnHItZAOFJcoYh6g5905eeIFWMiGP9nB4HG0SpqjyO7ymwe+qBiFC
 ZaqwIIDKaLG6MI67JgC0r4O9kDpSmfdiUxy0GNa9cYJQbepr7e0aLO+7uUvpIDd5B35vAUu7+4S
 1BZrezbGjccqFBkZNleow4Cd8rNMeIjDI3z48PH3GDOFtsJcmepgGKZi+iztVg8wojVjdHdBVjA
 O94j9crt
X-Proofpoint-ORIG-GUID: -Rw9N3gOGF89oLP_0kBdv0-KwVI0vnMK
X-Authority-Analysis: v=2.4 cv=euPfzppX c=1 sm=1 tr=0 ts=68c7f275 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=yJojWOMRYYMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=bcbO8iTLAfmGqmdM7hEA:9 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: KrqiZoiGjiaEwff3UFICDFwOWb-aRLgr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-15_04,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509130010
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpUaGUgd2F5IGdjcnlfcnNhIGFu
ZCBmcmllbmRzICh0aGUgYXN5bW1ldHJpYyBjaXBoZXJzKSBhcmUgbG9hZGVkIGZvciB0aGUKcGdw
IG1vZHVsZSBpcyBhIGJpdCBxdWlya3kuCgppbmNsdWRlL2dydWIvY3J5cHRvLmggY29udGFpbnM6
CiAgZXh0ZXJuIHN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKCmNvbW1h
bmRzL3BncC5jIGNvbnRhaW5zIHRoZSBhY3R1YWwgc3RvcmFnZToKICBzdHJ1Y3QgZ2NyeV9wa19z
cGVjICpncnViX2NyeXB0b19wa19yc2E7CgpBbmQgdGhlIG1vZHVsZSBpdHNlbGYgc2F2ZXMgdG8g
dGhlIHN0b3JhZ2UgaW4gcGdwLmM6CiAgR1JVQl9NT0RfSU5JVChnY3J5X3JzYSkKICB7CiAgICBn
cnViX2NyeXB0b19wa19yc2EgPSAmX2djcnlfcHVia2V5X3NwZWNfcnNhOwogIH0KClRoaXMgaXMg
YW5ub3lpbmc6IGdjcnlfcnNhIG5vdyBoYXMgYSBkZXBlbmRlbmN5IG9uIHBncCEKCldlIHdhbnQg
dG8gYmUgYWJsZSB0byBicmluZyBpbiBnY3J5X3JzYSB3aXRob3V0IGJyaW5naW5nIGluIFBHUCwK
c28gbW92ZSB0aGUgc3RvcmFnZSB0byBjcnlwdG8uYy4KClByZXZpb3VzbHksIGdjcnlfcnNhIGRl
cGVuZGVkIG9uIHBncCBhbmQgbXBpLiBOb3cgaXQgZGVwZW5kcyBvbgpjcnlwdG8gYW5kIG1waS4g
QXMgcGdwIGRlcGVuZHMgb24gY3J5cHRvLCB0aGlzIGRvZXNuJ3QgYWRkIGFueSBuZXcKbW9kdWxl
IGRlcGVuZGVuY2llcyB1c2luZyB0aGUgUEdQIHZlcmZpZXIuCgpbRldJVywgdGhlIHN0b3J5IGlz
IGRpZmZlcmVudCBmb3IgdGhlIHN5bW1ldHJpYyBjaXBoZXJzLiBjcnlwdG9kaXNrCmFuZCBmcmll
bmRzICh6ZnMgZW5jcnlwdGlvbiBldGMpIHVzZSBncnViX2NyeXB0b19sb29rdXBfY2lwaGVyX2J5
X25hbWUoKQp0byBnZXQgYSBjaXBoZXIgaGFuZGxlLiBUaGF0IGRlcGVuZHMgb24gZ3J1Yl9jaXBo
ZXJzIGJlaW5nIHBvcHVsYXRlZApieSBwZW9wbGUgY2FsbGluZyBncnViX2NpcGhlcl9yZWdpc3Rl
ci4gaW1wb3J0X2djcnkucHkgZW5zdXJlcyB0aGF0IHRoZQpzeW1tZXRyaWMgY2lwaGVycyBjYWxs
IGl0Ll0KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgpTaWdu
ZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJl
dmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2Vk
LWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6
IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRz
L3BncC5jIHwgNCAtLS0tCiBncnViLWNvcmUvbGliL2NyeXB0by5jICAgfCA0ICsrKysKIDIgZmls
ZXMgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9jb21tYW5kcy9wZ3AuYyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwppbmRl
eCBlNjE4ODc4NjIuLjI1MWVkMWIwNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3Bn
cC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwpAQCAtMTM2LDEwICsxMzYsNiBAQCBz
dHJ1Y3Qgc2lnbmF0dXJlX3Y0X2hlYWRlcgogICBncnViX3VpbnQxNl90IGhhc2hlZF9zdWI7CiB9
IEdSVUJfUEFDS0VEOwogCi1zdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19kc2E7
Ci1zdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19lY2RzYTsKLXN0cnVjdCBnY3J5
X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKLQogc3RydWN0CiB7CiAgIGNvbnN0IGNoYXIg
Km5hbWU7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2NyeXB0by5jIGIvZ3J1Yi1jb3JlL2xp
Yi9jcnlwdG8uYwppbmRleCBkZDYwZGQ0YWMuLjI5MmI3NDdiMiAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2xpYi9jcnlwdG8uYworKysgYi9ncnViLWNvcmUvbGliL2NyeXB0by5jCkBAIC0xNzAsNiAr
MTcwLDEwIEBAIGdydWJfbWRfdW5yZWdpc3RlciAoZ2NyeV9tZF9zcGVjX3QgKmNpcGhlcikKICAg
ICAgIH0KIH0KIAorc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZHNhOworc3Ry
dWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZWNkc2E7CitzdHJ1Y3QgZ2NyeV9wa19z
cGVjICpncnViX2NyeXB0b19wa19yc2E7CisKIHZvaWQKIGdydWJfY3J5cHRvX2hhc2ggKGNvbnN0
IGdjcnlfbWRfc3BlY190ICpoYXNoLCB2b2lkICpvdXQsIGNvbnN0IHZvaWQgKmluLAogCQkgIGdy
dWJfc2l6ZV90IGlubGVuKQotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
