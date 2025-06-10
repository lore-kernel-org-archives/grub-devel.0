Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D2E8C5B543
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 15:58:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1LO-0001Q1-EF; Tue, 10 Jun 2025 11:56:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Iy-0007Tm-8C
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:54:28 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Iw-0007qT-4H
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:54:27 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AC5JPk017418;
 Tue, 10 Jun 2025 15:54:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=nPkOjzh0DXDCh3EIZ
 1QgAE5+fOzOX0LXd3PNlL4gGnI=; b=KOEyZoETSrS+cVlGldIvhuoImGG3GlodM
 vyV+cCdZynXGDqfeOPxHrHdzAg0VP/Fbq1+5yZQHxx7nHoFglBuI0Yhaj94D35LT
 NGcR61PQcOqF1zPuPak5BIkdrH1x6Jkm/Ug1a6OjjvEAuaHpNYr+zMadffcUTCSS
 GVRwgCq3kB4UKkyaI5dgztgV+QIYFvrQZWhKeuVSR2HpSm6PYb7upN1+mkDmeGfl
 8R9vpWQgT03NKlemKBVHcbNz1OYa0k13/Puc2LbEUsv4lxd3p78cW11GNrKM9yYG
 qrZjaa8BxG52sMDoftvKGjELJyxEXNgi7YW6pz99vHjm8tjGKhzSw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474hgueehu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:54:23 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ACDAXR015210;
 Tue, 10 Jun 2025 15:54:23 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 474yrtbdpu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:54:22 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFsJ3N20578626
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:54:19 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 615FC20043;
 Tue, 10 Jun 2025 15:54:19 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 325BC20040;
 Tue, 10 Jun 2025 15:54:16 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:54:15 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Subject: [PATCH v3 22/25] appendedsig: Reads the default DB keys from ELF Note
Date: Tue, 10 Jun 2025 21:20:56 +0530
Message-ID: <20250610155100.440044-23-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Pfr/hjhd c=1 sm=1 tr=0 ts=6848552f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=6IFa9wvqVegA:10 a=VnNF1IyMAAAA:8 a=L4gIg5xpTTSseJZ9meYA:9
X-Proofpoint-GUID: DydjtjDz2z2-t5NCRMbAZosFtzi9YB7x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyMiBTYWx0ZWRfX9s7CVbeffPd8
 o2aLivZS++z4rEfFJZKosq3NCJhQ/2CVywiUYorZbwFBRlVMEeytTeFbvQFuSh3wFgeAovpZGVK
 r6RESfUI+3OFgTnY2gJl0jM6hjqvNZBHn9pa621A1GJrK5Z4soUdl01adaRPTuUX6s0Gnivgor1
 kjuCAvnMj54gbzsO/zXd5rNbTtXAcZiE7IME06mJWzSVD2YrYWcJQ6Lww/6dj3FqB2bcosqsasW
 DBBootpLCuLk11aA4wPE5GNaJmYw1T1D0FQ+479kdFwd69Rmcd2DCmNmB87mnp8G29X74bcBoJE
 WMdJU2j+Qyx2I20zHo68qbMqm3n/1MOfcJGci2i+514zV38is/+CqeCxnMUdCck93XuTivA2bgK
 EaeYEknRkJplm9J+VkhuYrOyvslqvMJfGxaLQPpmCIIxXsYC5M21eqEHF77R9JT3lXhw7KDH
X-Proofpoint-ORIG-GUID: DydjtjDz2z2-t5NCRMbAZosFtzi9YB7x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0
 priorityscore=1501 impostorscore=0 suspectscore=0 adultscore=0
 clxscore=1015 phishscore=0 bulkscore=0 malwarescore=0 mlxlogscore=999
 mlxscore=0 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2505280000 definitions=main-2506100122
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

RnJvbTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgoKSWYgU2Vj
dXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIFBLUyBhbmQgdGhlIHVzZV9zdGF0aWNfa2V5cyBmbGFn
IGlzIHNldCwKdGhlbiByZWFkIHRoZSBEQiBkZWZhdWx0IGtleXMgZnJvbSB0aGUgRUxGIG5vdGUg
YW5kIHN0b3JlIHRoZW0gaW4gdGhlIHRydXN0ZWQgbGlzdCBidWZmZXIuCgpTaWduZWQtb2ZmLWJ5
OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5
OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5p
c2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRz
L2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgfCA1OSArKysrKysrKysrKysrKy0tLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDQzIGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKaW5kZXggYWM0YzhlZGUxLi42
MmQ0Y2E3NDAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBl
bmRlZHNpZy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNp
Zy5jCkBAIC0xMDUxLDcgKzEwNTEsNyBAQCBjcmVhdGVfZGlzdHJ1c3RlZF9saXN0ICh2b2lkKQog
ICogcGFyc2UgaXQsIGFuZCBhZGQgaXQgdG8gdGhlIHRydXN0ZWQgbGlzdC4KICAqLwogc3RhdGlj
IGdydWJfZXJyX3QKLWJ1aWxkX3N0YXRpY190cnVzdGVkX2xpc3QgKGNvbnN0IHN0cnVjdCBncnVi
X21vZHVsZV9oZWFkZXIgKmhlYWRlcikKK2J1aWxkX3N0YXRpY190cnVzdGVkX2xpc3QgKGNvbnN0
IHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlciwgY29uc3QgZ3J1Yl9ib29sX3QgaXNf
cGtzKQogewogICBncnViX2Vycl90IGVyciA9IEdSVUJfRVJSX05PTkU7CiAgIHN0cnVjdCBncnVi
X2ZpbGUgcHNldWRvX2ZpbGU7CkBAIC0xMDcwLDYgKzEwNzAsMTMgQEAgYnVpbGRfc3RhdGljX3Ry
dXN0ZWRfbGlzdCAoY29uc3Qgc3RydWN0IGdydWJfbW9kdWxlX2hlYWRlciAqaGVhZGVyKQogICBp
ZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCiAgICAgcmV0dXJuIGVycjsKIAorICBpZiAoaXNfcGtz
ID09IHRydWUpCisgICAgeworICAgICAgZXJyID0gaXNfZGlzdHJ1c3RlZF9jZXJ0X2hhc2ggKGNl
cnRfZGF0YSwgY2VydF9kYXRhX3NpemUpOworICAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05F
KQorICAgICAgICByZXR1cm4gZXJyOworICAgIH0KKwogICBlcnIgPSBhZGRfY2VydGlmaWNhdGUg
KGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUsICZkYiwgMSk7CiAgIGdydWJfZnJlZSAoY2VydF9k
YXRhKTsKIApAQCAtMTEyMiw2ICsxMTI5LDI1IEBAIGZyZWVfZGlzdHJ1c3RlZF9saXN0ICh2b2lk
KQogICBncnViX21lbXNldCAoJmRieCwgMCwgc2l6ZW9mIChkYngpKTsKIH0KIAorc3RhdGljIGdy
dWJfZXJyX3QKK2xvYWRfc3RhdGljX2tleXMgKGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9oZWFk
ZXIgKmhlYWRlciwgY29uc3QgZ3J1Yl9ib29sX3QgaXNfcGtzKQoreworICBpbnQgcmMgPSBHUlVC
X0VSUl9OT05FOworCisgIEZPUl9NT0RVTEVTIChoZWFkZXIpCisgICAgeworICAgICAgLyogTm90
IGFuIEVMRiBtb2R1bGUsIHNraXAuICAqLworICAgICAgaWYgKGhlYWRlci0+dHlwZSAhPSBPQkpf
VFlQRV9YNTA5X1BVQktFWSkKKyAgICAgICAgY29udGludWU7CisKKyAgICAgIHJjID0gYnVpbGRf
c3RhdGljX3RydXN0ZWRfbGlzdCAoaGVhZGVyLCBpc19wa3MpOworICAgICAgaWYgKHJjICE9IEdS
VUJfRVJSX05PTkUpCisgICAgICAgIHJldHVybiByYzsKKyAgICB9CisKKyAgcmV0dXJuIHJjOwor
fQorCiBHUlVCX01PRF9JTklUIChhcHBlbmRlZHNpZykKIHsKICAgaW50IHJjOwpAQCAtMTE0MCwy
NiArMTE2NiwyNyBAQCBHUlVCX01PRF9JTklUIChhcHBlbmRlZHNpZykKIAogICBpZiAoIWdydWJf
cGtzX3VzZV9rZXlzdG9yZSAmJiBDSEVDS19TSUdTID09IENIRUNLX1NJR1NfRk9SQ0VEKQogICAg
IHsKLSAgICAgIEZPUl9NT0RVTEVTIChoZWFkZXIpCisgICAgICByYyA9IGxvYWRfc3RhdGljX2tl
eXMgKGhlYWRlciwgZmFsc2UpOworICAgICAgaWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCiAgICAg
ICAgIHsKLSAgICAgICAgICAvKiBOb3QgYW4gRUxGIG1vZHVsZSwgc2tpcC4gICovCi0gICAgICAg
ICAgaWYgKGhlYWRlci0+dHlwZSAhPSBPQkpfVFlQRV9YNTA5X1BVQktFWSkKLSAgICAgICAgICAg
IGNvbnRpbnVlOwotCi0gICAgICAgICAgcmMgPSBidWlsZF9zdGF0aWNfdHJ1c3RlZF9saXN0ICho
ZWFkZXIpOwotICAgICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQotICAgICAgICAgICAg
ewotICAgICAgICAgICAgICBmcmVlX3RydXN0ZWRfbGlzdCAoKTsKLSAgICAgICAgICAgICAgZ3J1
Yl9lcnJvciAocmMsICJzdGF0aWMgdHJ1c3RlZCBsaXN0IGNyZWF0aW9uIGZhaWxlZCIpOwotICAg
ICAgICAgICAgfQotICAgICAgICAgIGVsc2UKLSAgICAgICAgICAgIGdydWJfZHByaW50ZiAoImFw
cGVuZGVkc2lnIiwgInRoZSB0cnVzdGVkIGxpc3Qgbm93IGhhcyAlIiBQUkl1R1JVQl9TSVpFICIg
c3RhdGljIGtleXNcbiIsCi0gICAgICAgICAgICAgICAgICAgICAgICAgIGRiLmtleV9lbnRyaWVz
KTsKKyAgICAgICAgICBmcmVlX3RydXN0ZWRfbGlzdCAoKTsKKyAgICAgICAgICBncnViX2Vycm9y
IChyYywgInN0YXRpYyB0cnVzdGVkIGxpc3QgY3JlYXRpb24gZmFpbGVkIik7CiAgICAgICAgIH0K
KyAgICAgIGVsc2UKKyAgICAgICAgZ3J1Yl9kcHJpbnRmICgiYXBwZW5kZWRzaWciLCAidGhlIHRy
dXN0ZWQgbGlzdCBub3cgaGFzICUiIFBSSXVHUlVCX1NJWkUgIiBzdGF0aWMga2V5c1xuIiwKKyAg
ICAgICAgICAgICAgICAgICAgICBkYi5rZXlfZW50cmllcyk7CiAgICAgfQogICBlbHNlIGlmIChn
cnViX3Brc191c2Vfa2V5c3RvcmUgJiYgQ0hFQ0tfU0lHUyA9PSBDSEVDS19TSUdTX0ZPUkNFRCkK
ICAgICB7Ci0gICAgICByYyA9IGNyZWF0ZV90cnVzdGVkX2xpc3QgKCk7CisgICAgICBpZiAoZ3J1
Yl9wa3Nfa2V5c3RvcmUudXNlX3N0YXRpY19rZXlzID09IHRydWUpCisgICAgICAgIHsKKyAgICAg
ICAgICBncnViX3ByaW50ZiAoIldhcm5pbmc6IGRiIHZhcmlhYmxlIGlzIG5vdCBhdmFpbGFibGUg
YXQgUEtTIGFuZCB1c2luZyBhIHN0YXRpYyBrZXlzICIKKyAgICAgICAgICAgICAgICAgICAgICAg
ImFzIGEgZGVmYXVsdCBrZXkgaW4gdHJ1c3RlZCBsaXN0XG4iKTsKKyAgICAgICAgICByYyA9IGxv
YWRfc3RhdGljX2tleXMgKGhlYWRlciwgZ3J1Yl9wa3Nfa2V5c3RvcmUudXNlX3N0YXRpY19rZXlz
KTsKKyAgICAgICAgfQorICAgICAgZWxzZQorICAgICAgICByYyA9IGNyZWF0ZV90cnVzdGVkX2xp
c3QgKCk7CisKICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQogICAgICAgICB7CiAgICAg
ICAgICAgZnJlZV90cnVzdGVkX2xpc3QgKCk7Ci0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
