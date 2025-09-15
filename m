Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC862CAC593
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 11:08:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy70y-0005YY-S4; Mon, 15 Sep 2025 07:04:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uy70n-0005VQ-Rx
 for grub-devel@gnu.org; Mon, 15 Sep 2025 07:04:47 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uy70Z-0004nw-RH
 for grub-devel@gnu.org; Mon, 15 Sep 2025 07:04:44 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58F9OrFk017409;
 Mon, 15 Sep 2025 11:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=ZuEa2mw54DGu8fNOw
 WhPpZ25m1YQ7DlxedsUNo3Fgvc=; b=mLQzP2UMbeW1XR+wMXiL0ERQKPx/j0rw7
 SUay1cNGd9CkpudtMBPzV+FY4l6O6cLwLe1La4cIE5BA/02ZV1mvBoTTd57yrgID
 BzpYuSkMLx4wItHsOVly8hWzG8U5snq9Gd7XUHIld1K2fcfrvHti00IbD7vtsRN1
 lL8QGae2a2wKEfFVnm4gorOOL4xEKOgDM4zy0lQJT4o8DjEWiECbM5m1xYHkX2jV
 QzKGhTxMzQWjx73As+1CI34g21mDldV41An8OCj5UrwyKqIDtw4Er/qhbWznxb6h
 SeJWwaFwsQH20oYBcoTy17bpc/rmQXu+lvGK2Q98r5IIa+oP1q8ew==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 496g530fry-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 11:04:26 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58F94Guo009363;
 Mon, 15 Sep 2025 11:04:25 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 495nn35qtu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 11:04:25 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58FB4LZe54460728
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 15 Sep 2025 11:04:21 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BB70420043;
 Mon, 15 Sep 2025 11:04:21 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4749B20040;
 Mon, 15 Sep 2025 11:04:18 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.79.204.18])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 15 Sep 2025 11:04:18 +0000 (GMT)
To: grub-devel@gnu.org
Subject: [PATCH v11 16/22] powerpc_ieee1275: Introduce use_static_keys flag
Date: Mon, 15 Sep 2025 16:31:23 +0530
Message-Id: <20250915110129.20898-17-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250915110129.20898-1-sudhakar@linux.ibm.com>
References: <20250915110129.20898-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: c7EaE6JEuyw-nzdOF49vRcfgeIR9iSeS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE1MDA4NiBTYWx0ZWRfX3PjKAvX+W5oX
 S8Df6UCXu3xptFiQPmK6dlJDRaXp1HuSha7eoLvxBgR5l1pPLXkiJWkgIQdIwCEUNiVzU9Txtdk
 Yj8c8uCu/P2E2NG/idUiaExN5JCFIzGWNKD+2XV/7vnetm6SnqFuUh4XiOjdFUttrD75YF1oKxp
 Zpx7pMHN295vUYgQcGL2oIGg12fkYy2r11Z56tEf73SRm7yoehdfdRFgE2Op1Jm37EnKKCl10EH
 27jm7xu8XvCzKYAnlrfe6jdCBCaPb45gjL/ayowktYsQ8VO8pYnFC2rBRXQYLjjs0+2gr+i252u
 qYZA3S6E5pfpV2W6iTieod8sPy85JmTr+kYgz9YPDOpsuRzweUADRSn96ZOn3DFkLJs2k6UFQGO
 5eGrTrwQ
X-Proofpoint-ORIG-GUID: c7EaE6JEuyw-nzdOF49vRcfgeIR9iSeS
X-Authority-Analysis: v=2.4 cv=UJ7dHDfy c=1 sm=1 tr=0 ts=68c7f2ba cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=TUujoUjzTK7IkITjtbkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-15_04,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 suspectscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509150086
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
From: Sudhakar Kuppusamy via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW50cm9kdWNlIHRoZSB1c2Vfc3RhdGljX2tleXMgZmxhZyB0byBpbmRpY2F0ZSB0aGF0IHN0YXRp
YyBrZXlzIGFyZSB0byBiZSB1c2VkCnJhdGhlciB0aGFuIGtleXMgZnJvbSB0aGUgUEtTIHN0b3Jh
Z2UncyBkYiB2YXJpYWJsZS4gVGhpcyBmbGFnIGlzIHNldCBpZgpzZWN1cmUgYm9vdCBpcyBlbmFi
bGVkIHdpdGggUEtTIHdoZW4gdGhlIGRiIHZhcmlhYmxlIGlzIG5vdCBwcmVzZW50IG9yCmVtcHR5
IGluIHRoZSBQS1Mgc3RvcmFnZS4KClRoZSBhcHBlbmRlZHNpZyBtb2R1bGUgd291bGQgdXNlIHRo
aXMgZmxhZyB0byBleHRyYWN0IHRoZSBzdGF0aWMga2V5cyBmcm9tCnRoZSBHUlVCIEVMRiBOb3Rl
IGFuZCBzdG9yZWQgaW4gdGhlIGRiIGxpc3QuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2Vy
IDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZu
aXNoQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgotLS0KIC4uLi9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuYyB8IDI1ICsrKysrKysrKysrKysrKysrLS0KIC4uLi9ncnViL3Bvd2VycGMvaWVlZTEy
NzUvcGxhdGZvcm1fa2V5c3RvcmUuaCB8ICAxICsKIDIgZmlsZXMgY2hhbmdlZCwgMjQgaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9wb3dl
cnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMgYi9ncnViLWNvcmUva2Vybi9wb3dlcnBj
L2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMKaW5kZXggN2QwYWQ2N2U5Li5kM2I4ZGE4MTUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuYworKysgYi9ncnViLWNvcmUva2Vybi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tl
eXN0b3JlLmMKQEAgLTUwLDkgKzUwLDE5IEBACiAKIHN0YXRpYyBncnViX3VpbnQzMl90IHBrc19t
YXhfb2JqZWN0X3NpemUgPSAwOwogCi0vKiBQbGF0Zm9ybSBLZXlTdG9yZSBkYiBhbmQgZGJ4LiAq
LworLyoKKyAqIFBsYXRmb3JtIEtleVN0b3JlIGRiIGFuZCBkYngsIHVzZV9zdGF0aWNfa2V5cyBm
YWxnIHRvCisgKiBpbmRpY2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMuCisgKgorICogdXNlX3N0YXRp
Y19rZXlzOgorICogRmFsc2U6IERvZXMgbm90IGVuZm9yY2UgdGhlIHVzZSBvZiAgdGhlIHN0YXRp
YyBrZXkgYXMgYSBkZWZhdWx0IGtleSBmcm9tCisgICAgICAgICAgdGhlIEdSVUIgRUxGIE5vdGUu
IFRoaXMgaXMgZGVmYXVsdC4KKyAqIFRydWU6IEVuZm9yY2UgdGhlIHVzZSBvZiB0aGUgc3RhdGlj
IGtleSBhcyBhIGRlZmF1bHQga2V5IGZyb20gdGhlCisgKiAgICAgICBHUlVCIEVMRiBOb3RlIGlm
IGRiIHZhcmlhYmxlIGlzIG5vdCBhdmFpbGFibGUgaW4gUEtTIHdoZW4gdXNlX2tleXN0b3JlCisg
KiAgICAgICBpcyBzZXQgdG8gdHJ1ZQorICovCiBzdGF0aWMgZ3J1Yl9wa3NfdCBwa3Nfa2V5c3Rv
cmUgPSB7IC5kYiA9IE5VTEwsIC5kYnggPSBOVUxMLCAuZGJfZW50cmllcyA9IDAsCi0gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIC5kYnhfZW50cmllcyA9IDB9OworICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAuZGJ4X2VudHJpZXMgPSAwLCAudXNlX3N0YXRpY19r
ZXlzID0gZmFsc2V9OwogLyoKICAqIHBrc191c2Vfa2V5c3RvcmU6IEtleSBNYW5hZ2VtZW50IE1v
ZGVzCiAgKiBGYWxzZTogU3RhdGljIGtleSBtYW5hZ2VtZW50ICh1c2UgYnVpbHQtaW4gS2V5cyku
IFRoaXMgaXMgZGVmYXVsdC4KQEAgLTMzMiw2ICszNDIsMTcgQEAgZ3J1Yl9wa3Nfa2V5c3RvcmVf
aW5pdCAodm9pZCkKIAogICAvKiBSZWFkIGRiIGZyb20gUEtTLiAqLwogICByYyA9IHJlYWRfc2J2
YXJfZnJvbV9wa3MgKDAsIFBLU19TQlZBUl9EQiwgJnBrc19rZXlzdG9yZS5kYiwgJnBrc19rZXlz
dG9yZS5kYl9lbnRyaWVzKTsKKyAgaWYgKHJjID09IEdSVUJfRVJSX0ZJTEVfTk9UX0ZPVU5EIHx8
IHJjID09IEdSVUJfRVJSX0JBRF9OVU1CRVIpCisgICAgeworICAgICAgcmMgPSBHUlVCX0VSUl9O
T05FOworICAgICAgLyoKKyAgICAgICAqIFRoaXMgZmxhZyBpcyBzZXQgdG8gdHJ1ZSBiZWNhdXNl
IHNlY3VyZSBib290IGlzIGVuYWJsZWQgd2l0aCBQS1MsCisgICAgICAgKiBhbmQgdGhlIGRiIHZh
cmlhYmxlIGlzIG5vdCBwcmVzZW50IG9yIGVtcHR5IGluIHRoZSBQS1Mgc3RvcmFnZS4KKyAgICAg
ICAqIEl0IGVuZm9yY2VzIHRoZSB1c2Ugb2Ygc3RhdGljIGtleXMgZnJvbSB0aGUgR1JVQiBFTEYg
Tm90ZS4KKyAgICAgICAqLworICAgICAgcGtzX2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5cyA9IHRy
dWU7CisgICAgfQorCiAgIGlmIChyYyA9PSBHUlVCX0VSUl9OT05FKQogICAgIHsKICAgICAgIC8q
IFJlYWQgZGJ4IGZyb20gUEtTLiAqLwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMv
aWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaCBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUx
Mjc1L3BsYXRmb3JtX2tleXN0b3JlLmgKaW5kZXggYjE4YmQ0Njg4Li4yNDY0OWIyYjEgMTAwNjQ0
Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmgK
KysrIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaApA
QCAtOTUsNiArOTUsNyBAQCBzdHJ1Y3QgZ3J1Yl9wa3MKICAgZ3J1Yl9wa3Nfc2RfdCAqZGJ4OyAg
ICAgICAvKiBGb3JiaWRkZW4gc2lnbmF0dXJlIGRhdGFiYXNlLiAqLwogICBncnViX3VpbnQzMl90
IGRiX2VudHJpZXM7IC8qIFNpemUgb2Ygc2lnbmF0dXJlIGRhdGFiYXNlLiAqLwogICBncnViX3Vp
bnQzMl90IGRieF9lbnRyaWVzOy8qIFNpemUgb2YgZm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFz
ZS4gKi8KKyAgYm9vbCB1c2Vfc3RhdGljX2tleXM7ICAgICAvKiBGbGFnIHRvIGluZGljYXRlIHVz
ZSBvZiBzdGF0aWMga2V5cy4gKi8KIH0gR1JVQl9QQUNLRUQ7CiB0eXBlZGVmIHN0cnVjdCBncnVi
X3BrcyBncnViX3Brc190OwogCi0tIAoyLjM5LjUgKEFwcGxlIEdpdC0xNTQpCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
