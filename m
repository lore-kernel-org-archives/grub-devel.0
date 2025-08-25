Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A9B32CA0FE1
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 11:19:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqVB1-0007c2-6d; Mon, 25 Aug 2025 07:16:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uqVAu-0007aM-6Y
 for grub-devel@gnu.org; Mon, 25 Aug 2025 07:15:44 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uqVAq-0003fb-Iz
 for grub-devel@gnu.org; Mon, 25 Aug 2025 07:15:43 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57OMdZ9E014640;
 Mon, 25 Aug 2025 11:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=9UQ4TjsD6vVbdfBuN
 LpgeiZpaZOgYduX1WbITPUartw=; b=ciQz15jPNNhAXIMnINWn7x5rdhmejyqSC
 YXU6W2t4xSt1wPzQPY31YQ8YfEh26qvn5/GPzfCUGu1YXDwmcUJZSqTPGn1uNw+w
 MXuSvPH4Lw2X2TUs6Y0Yh63gnIOmxhkCBu1Es3V8v0gf7aGowATfhsfR/NUvtSk/
 quiR/fziLTX8mQFsQgxIrmRGSmA1Q1pLKpIaw5TTSFIBxOx+qAKowxyKeXxu5j5H
 uPSsoL0VpoEnovqGfOZkgv1dOPayJd8rF9MBLJG9ZkGJRBDYVAlFAk6glB42S1dR
 J3/acDwWQg8rHZ+Ky2BTIiYdfKg69JUfUIV+pAONyn4Vgdnx+/M8Q==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48q32v8rkk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Aug 2025 11:15:37 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57PA3pKR002528;
 Mon, 25 Aug 2025 11:15:36 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48qrypdgc0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Aug 2025 11:15:36 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57PBFWdO61538652
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 11:15:32 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BB14C20040;
 Mon, 25 Aug 2025 11:15:32 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6E46720043;
 Mon, 25 Aug 2025 11:15:29 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.23.29])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Aug 2025 11:15:29 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v9 15/21] powerpc_ieee1275: Introduce use_static_keys flag
Date: Mon, 25 Aug 2025 16:38:37 +0530
Message-Id: <20250825110843.82675-16-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250825110843.82675-1-sudhakar@linux.ibm.com>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: AVw02ApdWU4-xVvCktVaqdxn0liPKP4-
X-Proofpoint-GUID: AVw02ApdWU4-xVvCktVaqdxn0liPKP4-
X-Authority-Analysis: v=2.4 cv=AfSxH2XG c=1 sm=1 tr=0 ts=68ac45d9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=JOsAXdDZoF8thfMWQuoA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAwMCBTYWx0ZWRfX3Tr6/IgUu8Cc
 a0AIsv7cd4tEtOBbK++2Us/ZEA8azEBamuu1T/fNkb6SzUsO1T7YtiyVnwnX8g/1efe/OzsoS6C
 ZrAq4Gd58npjfBcae4zWpq5jDFB4W7SLq4XGrWenGFbpvMy8mkH4Wh/tGiF/K7A18FRugL9WUai
 tJQ3QN7Iu3mpx4UWPbyWgatoB0aoXdsLdUbSnuQ7v7o9jHE5YQDloMQDuEnc6D8XhaWT72Oqpnt
 B9KoZZYBLMLaVYcZXxbopO5kCLUkw/Aer0W3vQu9Uuxuwcqv4FijvS3Polxys39GdaHaoK9YF57
 +Jb61P+zDHdQZPUvwUtdm21XblLa3ffPvxFhQNdyaQmdJMKbl9vIuvmtfJicgteXlRVbRvyr6Mc
 oUx1E4IU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_05,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2508230000
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SW50cm9kdWNlIHRoZSB1c2Vfc3RhdGljX2tleXMgZmxhZyB0byBpbmRpY2F0ZSB0aGF0IHN0YXRp
YyBrZXlzIGFyZSB0byBiZSB1c2VkCnJhdGhlciB0aGFuIGtleXMgZnJvbSB0aGUgUEtTIHN0b3Jh
Z2UncyBkYiB2YXJpYWJsZS4gVGhpcyBmbGFnIGlzIHNldCB3aGVuClNlY3VyZSBCb290IGlzIGVu
YWJsZWQgd2l0aCBQS1MgYnV0IHRoZSBkYiB2YXJpYWJsZSBpcyBub3QgcHJlc2VudCBpbiB0aGUg
UEtTIHN0b3JhZ2UuClRoZSBhcHBlbmRlZHNpZyBtb2R1bGUgd291bGQgdXNlIHRoaXMgZmxhZyB0
byBleHRyYWN0IHRoZSBzdGF0aWMga2V5cyBmcm9tCnRoZSBHUlVCIEVMRiBOb3RlIGFuZCBzdG9y
ZWQgaW4gdGhlIGRiIGxpc3QuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIC4uLi9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYyB8
IDIxICsrKysrKysrKysrKysrKysrKy0KIC4uLi9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZv
cm1fa2V5c3RvcmUuaCB8ICAxICsKIDIgZmlsZXMgY2hhbmdlZCwgMjEgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEy
NzUvcGxhdGZvcm1fa2V5c3RvcmUuYyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUv
cGxhdGZvcm1fa2V5c3RvcmUuYwppbmRleCBlZWI1NjlmZDEuLjRhNjhmMjFhOCAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jCisr
KyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYwpA
QCAtNTYsOSArNTYsMTggQEAgc3RhdGljIGdydWJfc2l6ZV90IHBrc19tYXhfb2JqZWN0X3NpemU7
CiAgKiB1c2Vfa2V5c3RvcmU6CiAgKiBGYWxzZTogU3RhdGljIGtleSBtYW5hZ2VtZW50ICh1c2Ug
YnVpbHQtaW4gS2V5cykuIFRoaXMgaXMgZGVmYXVsdC4KICAqIFRydWU6IER5bmFtaWMga2V5IG1h
bmFnZW1lbnQgKHVzZSBQbGF0Zm9ybSBLZXlTb3RyZSkuCisgKgorICogdXNlX3N0YXRpY19rZXlz
OgorICogRmFsc2U6IERvZXMgbm90IGVuZm9yY2UgdGhlIHVzZSBvZiAgdGhlIHN0YXRpYyBrZXkg
YXMgYSBkZWZhdWx0IGtleSBmcm9tCisgICAgICAgICAgdGhlIEdSVUIgRUxGIE5vdGUuIFRoaXMg
aXMgZGVmYXVsdC4KKyAqIFRydWU6IEVuZm9yY2UgdGhlIHVzZSBvZiB0aGUgc3RhdGljIGtleSBh
cyBhIGRlZmF1bHQga2V5IGZyb20gdGhlCisgKiAgICAgICBHUlVCIEVMRiBOb3RlIGlmIGRiIHZh
cmlhYmxlIGlzIG5vdCBhdmFpbGFibGUgaW4gUEtTIHdoZW4gdXNlX2tleXN0b3JlCisgKiAgICAg
ICBpcyBzZXQgdG8gdHJ1ZQorICoKICAqLwogZ3J1Yl9wa3NfdCBncnViX3Brc19rZXlzdG9yZSA9
IHsgLmRiID0gTlVMTCwgLmRieCA9IE5VTEwsIC5kYl9lbnRyaWVzID0gMCwgLmRieF9lbnRyaWVz
ID0gMCwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC51c2Vfa2V5c3RvcmUgPSBm
YWxzZSwgLnBrc19zdXBwb3J0ZWQgPSBmYWxzZX07CisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAudXNlX2tleXN0b3JlID0gZmFsc2UsIC5wa3Nfc3VwcG9ydGVkID0gZmFsc2UsCisg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAudXNlX3N0YXRpY19rZXlzID0gZmFsc2V9
OwogCiAvKgogICogSW1wb3J0IHRoZSBHbG9iYWxseSBVbmlxdWUgSWRlbnRpZmllciAoR1VJRCks
IEVGSSBTaWduYXR1cmUgRGF0YWJhc2UgKEVTRCksCkBAIC0zMTIsNiArMzIxLDE2IEBAIGdydWJf
cGtzX2tleXN0b3JlX2luaXQgKHZvaWQpCiAgICAgICBncnViX21lbXNldCAoJmdydWJfcGtzX2tl
eXN0b3JlLCAwLCBzaXplb2YgKGdydWJfcGtzX3QpKTsKICAgICAgIC8qIFJlYWQgZGIgZnJvbSBQ
S1MuICovCiAgICAgICByYyA9IHJlYWRfc2J2YXJfZnJvbV9wa3MgKDAsIERCLCAmZ3J1Yl9wa3Nf
a2V5c3RvcmUuZGIsICZncnViX3Brc19rZXlzdG9yZS5kYl9lbnRyaWVzKTsKKyAgICAgIGlmIChy
YyA9PSBHUlVCX0VSUl9VTktOT1dOX0NPTU1BTkQpCisgICAgICAgIHsKKyAgICAgICAgICByYyA9
IEdSVUJfRVJSX05PTkU7CisgICAgICAgICAgLyoKKyAgICAgICAgICAgKiBUaGUgZGIgdmFyaWFi
bGUgd29uJ3QgYmUgYXZhaWxhYmxlIGJ5IGRlZmF1bHQgaW4gUEtTLgorICAgICAgICAgICAqIFNv
LCBpdCB3aWxsIHVzZSB0aGUgc3RhdGljIGtleSBhcyBhIGRlZmF1bHQga2V5IGZyb20gdGhlIEdS
VUIgRUxGIE5vdGUuCisgICAgICAgICAgICovCisgICAgICAgICAgZ3J1Yl9wa3Nfa2V5c3RvcmUu
dXNlX3N0YXRpY19rZXlzID0gdHJ1ZTsKKyAgICAgICAgfQorCiAgICAgICBpZiAocmMgPT0gR1JV
Ql9FUlJfTk9ORSkKICAgICAgICAgewogICAgICAgICAgIC8qIFJlYWQgZGJ4IGZyb20gUEtTLiAq
LwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuaCBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3Jl
LmgKaW5kZXggOGI2YmEyZTVmLi5kNzVjYWM1ZTEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9w
b3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmgKKysrIGIvaW5jbHVkZS9ncnViL3Bv
d2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaApAQCAtOTcsNiArOTcsNyBAQCBzdHJ1
Y3QgZ3J1Yl9wa3MKICAgZ3J1Yl91aW50MzJfdCBkYnhfZW50cmllczsvKiBTaXplIG9mIGZvcmJp
ZGRlbiBzaWduYXR1cmUgZGF0YWJhc2UuICovCiAgIGJvb2wgcGtzX3N1cHBvcnRlZDsgICAgICAg
LyogRmxhZyB0byBpbmRpY2F0ZSB0aGUgYXZhaWxhYmlsaXR5IG9mIFBLUyBzdXBwb3J0LiAqLwog
ICBib29sIHVzZV9rZXlzdG9yZTsgICAgICAgIC8qIEZsYWcgdG8gaW5kaWNhdGUgdGhlIGtleSBt
YW5hZ2VtZW50IG1vZGUuICovCisgIGJvb2wgdXNlX3N0YXRpY19rZXlzOyAgICAgLyogRmxhZyB0
byBpbmRpY2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMuICovCiB9IEdSVUJfUEFDS0VEOwogdHlwZWRl
ZiBzdHJ1Y3QgZ3J1Yl9wa3MgZ3J1Yl9wa3NfdDsKIAotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0
KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
