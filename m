Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A382C83F17
	for <grub-devel@archiver.kernel.org>; Mon, 14 Jul 2025 18:49:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubODQ-0000u2-3m; Mon, 14 Jul 2025 14:47:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN77-0003u9-Nq
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:37:18 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN75-0006fT-KX
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:37:17 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56EAsTfl007702;
 Mon, 14 Jul 2025 17:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=OXg/UdK8NNx7B9ABO
 S+Ty0E84ODVohJQah4MbaZVkTo=; b=a/Fl6wZ0hFQbX5IZosrkJ3BQpdmjVPUwl
 +jWF9H1lkpxoyLHITNqZEn9Gj36oeMftaCOStaC+/uB+G7XRIQGSoPTC3VMnIT32
 bgj4OvN0tydGKjU6aNRHkXUIFzurA7xeN35ZsYp4qXlsSxv9N9Rw4DWhbwA9tu/D
 Tp8e+/Q4puXa0kggWo0+lpTtR2Wb7H+L354yjWEbovfxuuCtlUIoRLu/CB2CQFeh
 UQ1446DsaGVwPiQ+POwPCjeD6lPgeyMzATDYYNhpcxgZ1mcBFJciLfgOKeKtPPsn
 BoXP9D9mjxmodhRuOg70EkGyAxEoODK7h48G4qzSMxJ3fpuqzic2w==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47vdfmdut9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:37:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56EFXm34021906;
 Mon, 14 Jul 2025 17:37:10 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 47v4r2xjvt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:37:10 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56EHb7hx44892524
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Jul 2025 17:37:07 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 06FA320043;
 Mon, 14 Jul 2025 17:37:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8ADFB20040;
 Mon, 14 Jul 2025 17:37:04 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.31.22])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Jul 2025 17:37:04 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v5 21/21] appendedsig: Documentation
Date: Mon, 14 Jul 2025 23:05:13 +0530
Message-Id: <20250714173513.68324-22-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250714173513.68324-1-sudhakar@linux.ibm.com>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: r2maHXGSyU4vZNPEua5VrGA7ZDSLTgQH
X-Authority-Analysis: v=2.4 cv=JOI7s9Kb c=1 sm=1 tr=0 ts=68754047 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=RcPb9AQN96hYh-cCOUcA:9
X-Proofpoint-ORIG-GUID: r2maHXGSyU4vZNPEua5VrGA7ZDSLTgQH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzE0MDEwNCBTYWx0ZWRfX2jDmWXpbEDj0
 r9GI051ZkSDAu8q4sjLPOnXU6ugdsvvB6YkZwO7MKl+c+/uu6vuIxUdSYKcdsdOOlcgUmCht6d0
 12iiE9YYTQpc+sVvQvYpWIg6U52nH8jiAQZpQpmmS9cHNeW953gyr42/1h5OTyUx2jm023q5NYy
 +tW/Ip7kImeL9SkfX3m+yabetrDgOogEHsspf8gK3YN8UZXUMj+ib5USDbBrzPTI2IYQ32iMGIc
 99i8jZ/Lw6c/QL0wjjtHAF45S7za/muwyTGXCHjMSrs9bY6i716qgFwMFQaQAgN4QsAvJOpkml7
 V4pRiolyXnGDToYjVJuaty2/euY2RcHLy0KrLU79XFzqYuqFt4MMQoK5kZiPa/Ope3Cw98adOnH
 FJ+xBV6bNU7UON2OzhWHPwjkDguxMzATpgoye0BZXG8oGL13bM74Qs/iphJ4gBIlewhl5okI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-14_01,2025-07-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 mlxlogscore=999 malwarescore=0 clxscore=1015 bulkscore=0
 priorityscore=1501 mlxscore=0 spamscore=0 adultscore=0 impostorscore=0
 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507140104
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

VGhpcyBleHBsYWlucyBob3cgc3RhdGljIGFuZCBkeW5hbWljIGtleSBhcHBlbmRlZCBzaWduYXR1
cmVzIGNhbiBiZSB1c2VkIHRvIGZvcm0gcGFydCBvZgphIHNlY3VyZSBib290IGNoYWluLCBhbmQg
ZG9jdW1lbnRzIHRoZSBjb21tYW5kcyBhbmQgdmFyaWFibGVzIGludHJvZHVjZWQuCgpTaWduZWQt
b2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmll
d2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZG9jcy9n
cnViLnRleGkgfCA3NSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0t
LS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDU4IGluc2VydGlvbnMoKyksIDE3IGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggNTYx
ZjMwMWNmLi5hZjYzZmU0ZjcgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3Mv
Z3J1Yi50ZXhpCkBAIC02NDIwLDkgKzY0MjAsMTIgQEAgeW91IGZvcmdldCBhIGNvbW1hbmQsIHlv
dSBjYW4gcnVuIHRoZSBjb21tYW5kIEBjb21tYW5ke2hlbHB9CiAqIFs6OiAgICAgICAgICAgICAg
ICAgICAgICAgICAgIENoZWNrIGZpbGUgdHlwZXMgYW5kIGNvbXBhcmUgdmFsdWVzCiAqIGFjcGk6
OiAgICAgICAgICAgICAgICAgICAgICAgIExvYWQgQUNQSSB0YWJsZXMKICogYXBwZW5kX2FkZF9k
Yl9jZXJ0OjogICAgICAgICAgQWRkIGFuIFguNTA5IGNlcnRpZmljYXRlIHRvIHRoZSBkYiBsaXN0
Ci0qIGFwcGVuZF9saXN0X2RiOjogICAgICAgICAgICAgIExpc3QgdHJ1c3RlZCBjZXJ0aWZpY2F0
ZXMgZnJvbSB0aGUgZGIgbGlzdAorKiBhcHBlbmRfYWRkX2RiX3NpZzo6ICAgICAgICAgICBBZGQg
YW4gWC41MDkgY2VydGlmaWNhdGUvYmluYXJ5IGhhc2ggdG8gdGhlIGRiIGxpc3QKKyogYXBwZW5k
X2FkZF9kYnhfc2lnOjogICAgICAgICAgQWRkIGFuIFguNTA5IGNlcnRpZmljYXRlL2JpbmFyeSBo
YXNoIHRvIHRoZSBkYnggbGlzdAorKiBhcHBlbmRfbGlzdF9kYjo6ICAgICAgICAgICAgICBMaXN0
IHRydXN0ZWQgY2VydGlmaWNhdGVzL2JpbmFyeSBoYXNoZXMgZnJvbSB0aGUgZGIgbGlzdAorKiBh
cHBlbmRfbGlzdF9kYng6OiAgICAgICAgICAgICBMaXN0IGNlcnRpZmljYXRlcyBhbmQgYmluYXJ5
L2NlcnRpZmljYXRlIGhhc2hlcyBmcm9tIHRoZSBkYnggbGlzdAogKiBhcHBlbmRfcm1fZGJ4X2Nl
cnQ6OiAgICAgICAgICBSZW1vdmUgYSBjZXJ0aWZpY2F0ZSBmcm9tIHRoZSBkYiBsaXN0Ci0qIGFw
cGVuZF92ZXJpZnk6OiAgICAgICAgICAgICAgIFZlcmlmeSBhcHBlbmRlZCBkaWdpdGFsIHNpZ25h
dHVyZSB1c2luZyBkYiBsaXN0CisqIGFwcGVuZF92ZXJpZnk6OiAgICAgICAgICAgICAgIFZlcmlm
eSBhcHBlbmRlZCBkaWdpdGFsIHNpZ25hdHVyZSB1c2luZyBkYiBhbmQgZGJ4IGxpc3QKICogYXV0
aGVudGljYXRlOjogICAgICAgICAgICAgICAgQ2hlY2sgd2hldGhlciB1c2VyIGlzIGluIHVzZXIg
bGlzdAogKiBiYWNrZ3JvdW5kX2NvbG9yOjogICAgICAgICAgICBTZXQgYmFja2dyb3VuZCBjb2xv
ciBmb3IgYWN0aXZlIHRlcm1pbmFsCiAqIGJhY2tncm91bmRfaW1hZ2U6OiAgICAgICAgICAgIExv
YWQgYmFja2dyb3VuZCBpbWFnZSBmb3IgYWN0aXZlIHRlcm1pbmFsCkBAIC02NTYzLDE2ICs2NTY2
LDQ4IEBAIGNlcnRpZmljYXRlcyB0aGVtc2VsdmVzLikKIFNlZSBAeHJlZntVc2luZyBhcHBlbmRl
ZCBzaWduYXR1cmVzfSBmb3IgbW9yZSBpbmZvcm1hdGlvbi4KIEBlbmQgZGVmZm4KIAorQG5vZGUg
YXBwZW5kX2FkZF9kYl9zaWcKK0BzdWJzZWN0aW9uIGFwcGVuZF9hZGRfZGJfc2lnCisKK0BkZWZm
biBDb21tYW5kIGFwcGVuZF9hZGRfZGJfc2lnIGhhc2hfZmlsZQorUmVhZCBhIGJpbmFyeS9jZXJ0
aWZpY2F0ZSBoYXNoIGZyb20gdGhlIGZpbGUgQHZhcntoYXNoX2ZpbGV9CithbmQgYWRkIGl0IHRv
IEdSVUIncyBpbnRlcm5hbCBkYiBsaXN0LiBUaGVzZSBoYXNoIGFyZSB1c2VkIHRvIHZhbGlkYXRl
IGxpbnV4IGltYWdlCitpbnRlZ3JpdHkgaWYgYXBwZW5kZWQgc2lnbmF0dXJlcyB2YWxpZGF0aW9u
IGZhaWxlZCB3aGVuIHRoZSBlbnZpcm9ubWVudCB2YXJpYWJsZQorQGNvZGV7Y2hlY2tfYXBwZW5k
ZWRfc2lnbmF0dXJlc30gaXMgc2V0IHRvIEBjb2Rle2VuZm9yY2V9LgorCitTZWUgQHhyZWZ7VXNp
bmcgYXBwZW5kZWQgc2lnbmF0dXJlc30gZm9yIG1vcmUgaW5mb3JtYXRpb24uCitAZW5kIGRlZmZu
CisKK0Bub2RlIGFwcGVuZF9hZGRfZGJ4X3NpZworQHN1YnNlY3Rpb24gYXBwZW5kX2FkZF9kYnhf
c2lnCisKK0BkZWZmbiBDb21tYW5kIGFwcGVuZF9hZGRfZGJ4X3NpZyBoYXNoX2ZpbGUKK1JlYWQg
YSBiaW5hcnkvY2VydGlmaWNhdGUgaGFzaCBmcm9tIHRoZSBmaWxlIEB2YXJ7aGFzaF9maWxlfQor
YW5kIGFkZCBpdCB0byBHUlVCJ3MgaW50ZXJuYWwgZGJ4IGxpc3QuIFRoZXNlIGhhc2ggYXJlIHVz
ZWQgdG8gcmVzdHJpY3QgdmFsaWRhdGlvbgorb2YgbGludXggaW1hZ2UgaW50ZWdyaXR5IHVzaW5n
IGRiIGxpc3QgaWYgYXBwZW5kZWQgc2lnbmF0dXJlcyB2YWxpZGF0aW9uIGZhaWxlZAord2hlbiB0
aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgQGNvZGV7Y2hlY2tfYXBwZW5kZWRfc2lnbmF0dXJlc30g
aXMgc2V0IHRvIEBjb2Rle2VuZm9yY2V9LgorCitTZWUgQHhyZWZ7VXNpbmcgYXBwZW5kZWQgc2ln
bmF0dXJlc30gZm9yIG1vcmUgaW5mb3JtYXRpb24uCitAZW5kIGRlZmZuCisKIEBub2RlIGFwcGVu
ZF9saXN0X2RiCiBAc3Vic2VjdGlvbiBhcHBlbmRfbGlzdF9kYgogCiBAZGVmZm4gQ29tbWFuZCBh
cHBlbmRfbGlzdF9kYgotTGlzdCBhbGwgWC41MDkgY2VydGlmaWNhdGVzIHRydXN0ZWQgYnkgR1JV
QiBmb3IgdmFsaWRhdGluZyBhcHBlbmRlZCBzaWduYXR1cmVzLgotVGhlIG91dHB1dCBpcyBhIG51
bWJlcmVkIGxpc3Qgb2YgY2VydGlmaWNhdGVzLCBzaG93aW5nIHRoZSBjZXJ0aWZpY2F0ZSdzIHNl
cmlhbAotbnVtYmVyIGFuZCBDb21tb24gTmFtZS4KK0xpc3QgYWxsIFguNTA5IGNlcnRpZmljYXRl
cyBhbmQgYmluYXJ5IGhhc2hlcyB0cnVzdGVkIGJ5IEdSVUIgZm9yIHZhbGlkYXRpbmcKK2FwcGVu
ZGVkIHNpZ25hdHVyZXMuIFRoZSBvdXRwdXQgaXMgYSBudW1iZXJlZCBsaXN0IG9mIGNlcnRpZmlj
YXRlcyBhbmQgYmluYXJ5IGhhc2hlcywKK3Nob3dpbmcgdGhlIGNlcnRpZmljYXRlJ3Mgc2VyaWFs
IG51bWJlciBhbmQgQ29tbW9uIE5hbWUuCisKK1NlZSBAeHJlZntVc2luZyBhcHBlbmRlZCBzaWdu
YXR1cmVzfSBmb3IgbW9yZSBpbmZvcm1hdGlvbi4KK0BlbmQgZGVmZm4KKworQG5vZGUgYXBwZW5k
X2xpc3RfZGJ4CitAc3Vic2VjdGlvbiBhcHBlbmRfbGlzdF9kYngKIAotVGhlIGNlcnRpZmljYXRl
IG51bWJlciBjYW4gYmUgdXNlZCBhcyBhbiBhcmd1bWVudCB0bwotQGNvbW1hbmR7YXBwZW5kX3Jt
X2RieF9jZXJ0fSAoQHB4cmVme2FwcGVuZF9ybV9kYnhfY2VydH0pLgorQGRlZmZuIENvbW1hbmQg
YXBwZW5kX2xpc3RfZGJ4CitMaXN0IGFsbCB0aGUgZGlzdHJ1c3RlZCB4NTA5IGNlcnRpZmljYXRl
cyBhbmQgYmluYXJ5L2NlcnRpZmljYXRlIGhhc2hlcy4KK1RoZSBvdXRwdXQgaXMgYSBudW1iZXJl
ZCBsaXN0IG9mIGNlcnRpZmljYXRlcyBhbmQgYmluYXJ5L2NlcnRpZmljYXRlIGhhc2hlcywKK3No
b3dpbmcgdGhlIGNlcnRpZmljYXRlJ3Mgc2VyaWFsIG51bWJlciBhbmQgQ29tbW9uIE5hbWUuCiAK
IFNlZSBAeHJlZntVc2luZyBhcHBlbmRlZCBzaWduYXR1cmVzfSBmb3IgbW9yZSBpbmZvcm1hdGlv
bi4KIEBlbmQgZGVmZm4KQEAgLTY1OTcsMTIgKzY2MzIsMTIgQEAgaW5mb3JtYXRpb24uCiBAbm9k
ZSBhcHBlbmRfdmVyaWZ5CiBAc3Vic2VjdGlvbiBhcHBlbmRfdmVyaWZ5CiAKLUBkZWZmbiBDb21t
YW5kIGFwcGVuZF92ZXJpZnkgZmlsZQotVmVyaWZpZXMgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIG9u
IEB2YXJ7ZmlsZX0gYWdhaW5zdCB0aGUgdHJ1c3RlZCBYLjUwOSBjZXJ0aWZpY2F0ZXMKLWtub3du
IHRvIEdSVUIgKFNlZSBAcHhyZWZ7YXBwZW5kX2xpc3RfZGJ9LCBAcHhyZWZ7YXBwZW5kX2FkZF9k
Yl9jZXJ0fSwgYW5kCi1AcHhyZWZ7YXBwZW5kX3JtX2RieF9jZXJ0fSkuCi1FeGl0IGNvZGUgQGNv
ZGV7JD99IGlzIHNldCB0byAwIGlmIHRoZSBzaWduYXR1cmUgdmFsaWRhdGVzCi1zdWNjZXNzZnVs
bHkuICBJZiB2YWxpZGF0aW9uIGZhaWxzLCBpdCBpcyBzZXQgdG8gYSBub24temVybyB2YWx1ZS4K
K0BkZWZmbiBDb21tYW5kIGFwcGVuZF92ZXJpZnkgc2lnbmVkX2ZpbGUKK1ZlcmlmaWVzIGFuIGFw
cGVuZGVkIHNpZ25hdHVyZSBvbiBAdmFye3NpZ25lZF9maWxlfSBhZ2FpbnN0IHRoZSB0cnVzdGVk
IFguNTA5IGNlcnRpZmljYXRlcwora25vd24gdG8gR1JVQiAoU2VlIEBweHJlZnthcHBlbmRfbGlz
dF9kYn0sQHB4cmVme2FwcGVuZF9saXN0X2RieH0sIEBweHJlZnthcHBlbmRfYWRkX2RiX2NlcnR9
LAorQHB4cmVme2FwcGVuZF9hZGRfZGJfc2lnfSwgQHB4cmVme2FwcGVuZF9hZGRfZGJ4X3NpZ30s
IGFuZCBAcHhyZWZ7YXBwZW5kX3JtX2RieF9jZXJ0fSkuCitFeGl0IGNvZGUgQGNvZGV7JD99IGlz
IHNldCB0byAwIGlmIHRoZSBzaWduYXR1cmUgdmFsaWRhdGVzIHN1Y2Nlc3NmdWxseS4KK0lmIHZh
bGlkYXRpb24gZmFpbHMsIGl0IGlzIHNldCB0byBhIG5vbi16ZXJvIHZhbHVlLgogCiBTZWUgQHhy
ZWZ7VXNpbmcgYXBwZW5kZWQgc2lnbmF0dXJlc30sIGZvciBtb3JlIGluZm9ybWF0aW9uLgogQGVu
ZCBkZWZmbgpAQCAtODkyNSwxMCArODk2MCwxNiBAQCBUbyBlbmFibGUgYXBwZW5kZWQgc2lnbmF0
dXJlIHZlcmlmaWNhdGlvbiwgbG9hZCB0aGUgYXBwZW5kZWRzaWcgbW9kdWxlIGFuZCBhbgogeDUw
OSBjZXJ0aWZpY2F0ZSBmb3IgdmVyaWZpY2F0aW9uLiBCdWlsZGluZyB0aGUgYXBwZW5kZWRzaWcg
bW9kdWxlIGludG8gdGhlCiBjb3JlIGdydWIgaW1hZ2UgaXMgcmVjb21tZW5kZWQuCiAKLUNlcnRp
ZmljYXRlcyBjYW4gYmUgbWFuYWdlZCBhdCBib290IHRpbWUgdXNpbmcgdGhlIEBweHJlZnthcHBl
bmRfYWRkX2RiX2NlcnR9LAotQHB4cmVme2FwcGVuZF9ybV9kYnhfY2VydH0gYW5kIEBweHJlZnth
cHBlbmRfbGlzdF9kYn0gY29tbWFuZHMuCi1DZXJ0aWZpY2F0ZXMgY2FuIGFsc28gYmUgYnVpbHQg
aW4gdG8gdGhlIGNvcmUgaW1hZ2UgdXNpbmcgdGhlIEBjb2Rley0teDUwOX0KLXBhcmFtZXRlciB0
byBAY29tbWFuZHtncnViLWluc3RhbGx9IG9yIEBjb21tYW5ke2dydWItbWtpbWFnZX0uCitGb3Ig
c3RhdGljIGtleSBzZWN1cmUgYm9vdCwgY2VydGlmaWNhdGVzIHdpbGwgYmUgYnVpbHQgaW4gdG8g
dGhlIGNvcmUgaW1hZ2UgdXNpbmcKK3RoZSBAY29kZXstLXg1MDl9IHBhcmFtZXRlciB0byBAY29t
bWFuZHtncnViLWluc3RhbGx9IG9yIEBjb21tYW5ke2dydWItbWtpbWFnZX0uCitJdCBhbGxvd3Mg
bGlzdGluZyB0aGUgdHJ1c3RlZCBjZXJ0aWZpY2F0ZXMgYW5kIGJpbmFyeSBoYXNoZXMgYXQgYm9v
dCB0aW1lIHVzaW5nCitAcHhyZWZ7YXBwZW5kX2xpc3RfZGJ9IGNvbW1hbmQuCisKK0ZvciBkeW5h
bWljIGtleSBzZWN1cmUgYm9vdCwgaXQgbG9hZHMgdGhlIGRiIGFuZCBkYnggZnJvbSBQbGF0Zm9y
bSBLZXlTdG9yZSAoUEtTKS4KK0l0IGFsbG93cyBsaXN0aW5nIHRoZSB0cnVzdGVkIGNlcnRpZmlj
YXRlcyBhbmQgYmluYXJ5IGhhc2hlcyBhdCBib290IHRpbWUgdXNpbmcKK0BweHJlZnthcHBlbmRf
bGlzdF9kYn0gYW5kIGxpc3RpbmcgZGlzdHJ1c3RlZCBjZXJ0aWZpY2F0ZXMgYW5kIGJpbmFyeS9j
ZXJ0aWZpY2F0ZQoraGFzaGVzIGF0IGJvb3QgdGltZSB1c2luZyBAcHhyZWZ7YXBwZW5kX2xpc3Rf
ZGJ4fSBjb21tYW5kcy4KKwogQSBmaWxlIGNhbiBiZSBleHBsaWNpdGx5IHZlcmlmaWVkIHVzaW5n
IHRoZSBAcHhyZWZ7YXBwZW5kX3ZlcmlmeX0gY29tbWFuZC4KIAogT25seSBzaWduYXR1cmVzIG1h
ZGUgd2l0aCB0aGUgU0hBLTI1NiBvciBTSEEtNTEyIGhhc2ggYWxnb3JpdGhtIGFyZSBzdXBwb3J0
ZWQsCi0tIAoyLjM5LjUgKEFwcGxlIEdpdC0xNTQpCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
