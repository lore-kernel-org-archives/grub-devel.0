Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78657CCA476
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 09:41:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8F2l-0001Yd-1V; Mon, 13 Oct 2025 05:40:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8F2h-0001YS-Sn
 for grub-devel@gnu.org; Mon, 13 Oct 2025 05:40:36 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8F2b-0006n5-92
 for grub-devel@gnu.org; Mon, 13 Oct 2025 05:40:34 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59D0PQ5w023819;
 Mon, 13 Oct 2025 09:40:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=kyRoRCblLQAu0vQmQG83M6rIOww/ehH+bYer1k03M
 9o=; b=jEP8y4Y298oZCRcq/ZrBZfCtEkIrNphOARdZoQ6mNi+y9J66doiy0eYwH
 GTitVvIxxFE86deYvnjLiWLAguVudpL15PL784NnkV9ZARdyuGWLiGSM0ceM4NHs
 PKxvXGZILe84TB4nYAu+NHTowJTnWqdkGro7ftVFDY7g/wmYxu7afJgqe08vnbGs
 Tc3QTEMJOBrHTEMsQRk+/H5xnZtWlGQT2SQIFVLUdzZT9/pYeL0KgGA+3Ptahk3F
 FldtLCaQTzWYeUULfneM3JErfZRyqEHzyDsGpcsyKYf4h8f0wCHzzc1i6Ah5SLR7
 inNCTw6DgFI8fjNkgnDoT8aFcc28A==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49qevyqwvf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Oct 2025 09:40:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59D93ZAT015219;
 Mon, 13 Oct 2025 09:40:21 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 49r1jrwc7u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Oct 2025 09:40:21 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59D9eF8548562546
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 13 Oct 2025 09:40:15 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C1962200C6;
 Mon, 13 Oct 2025 09:40:15 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1160F200CA;
 Mon, 13 Oct 2025 09:40:14 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.1.4])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 13 Oct 2025 09:40:13 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchang@suse.com, msuchanek@suse.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v3] Mandatory install device check for PowerPC
Date: Mon, 13 Oct 2025 15:09:59 +0530
Message-ID: <20251013093959.25163-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 2K5jzvg0erWJIMMA8eiix4yT_HJPH6du
X-Authority-Analysis: v=2.4 cv=eJkeTXp1 c=1 sm=1 tr=0 ts=68ecc906 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=x6icFKpwvdMA:10 a=VnNF1IyMAAAA:8 a=vOZuHjzKXen9nx8uHusA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAxNCBTYWx0ZWRfX0zx57n4WjQPm
 5ZTS/f9eJ7c3FWi9bfz9qSGfhbLRYKZ044GhsO6gBjtN0szfedT00r86zcYDa5wTNDzkXtTZA/s
 jnYCcVrmcp6DNbB2stKXVv/s6ueGlm/EpD+184tmJVr2j4gD9wuw8z+Zb4qP6aVBD9zUChCmF2B
 x6/LDEq3p3V010lpY8TzYwS7BbnpFpUZ3CnpHec1ITT+xhXsOiWHAKv5UmykZJi/4JT92odill3
 pcFb7VafFvF6q/jKf5+iylpGLyFSq3DzeH4Ed/aIaY2HoCpai0wRtZGZp+s3bq+jonN8R0yPtAS
 lqoy4Mwb9omtBp0O0ya47m0ucR9KtEGCqYzwq+pUgJFBgSsuuf68uxdEWrseKCwAyOhHuBvDdpj
 FNYhhh6SrE6VvS2m/LnneZj5CeMn1g==
X-Proofpoint-GUID: 2K5jzvg0erWJIMMA8eiix4yT_HJPH6du
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-13_03,2025-10-06_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0
 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510110014
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

VGhpcyBwYXRjaCBhZGRzIGEgY2hlY2sgb24gaW5zdGFsbF9kZXZpY2Ugd2hpbGUgaW5zdGFsbGlu
ZyBncnViIGZvciBQb3dlclBDLgpJZiBpbnN0YWxsX2RldmljZSBpcyBub3QgbWVudGlvbmVkIGlu
IGdydWIyLWluc3RhbGwgYW5kIG1hY2hpbmUgaXMgZGV0ZWN0ZWQKYXMgUG93ZXJQQywgdGhlIGVy
cm9yIHdpbGwgYmUgdGhyb3duIGFuZCBpdCB3aWxsIHRlcm1pbmF0ZXMgdGhlIGdydWIyLWluc3Rh
bGwKb3BlcmF0aW9uLiBSdW5uaW5nIGdydWIyLWluc3RhbGwgb24gUG93ZXJQQyB3aXRob3V0IHRo
ZSBpbnN0YWxsX2RldmljZSBtYXkKcmVzdWx0IGluIGJvb3RsaXN0IGNvcnJ1cHRpb24uIFdoZW4g
bm8gaW5zdGFsbCBkZXZpY2UgaXMgc3BlY2lmaWVkLCBpdCBhdHRlbXB0cwp0byBsb2FkIGltYWdl
cyBmcm9tIHRoZSBmaWxlc3lzdGVtLCB3aGljaCBsZWFkcyB0byBudnJhbSBib290bGlzdCBjb3Jy
dXB0aW9uLgpUaGUgaWRlYSBpcyB0byBmYWlsIHRoZSBvcGVyYXRpb24gYW5kIGF2b2lkIGNyZWF0
aW5nIHRoZSBpbnZhbGlkIGJvb3QgZW50cnkuCgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhh
biA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogdXRpbC9ncnViLWluc3RhbGwuYyB8IDEzICsr
KysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggMDYwMjQ2
NS4uZjczODliMyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYworKysgYi91dGlsL2dy
dWItaW5zdGFsbC5jCkBAIC0xMjg5LDYgKzEyODksMTkgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIg
KmFyZ3ZbXSkKIAkgICAgICBpc19wcmVwID0gMDsKIAkgICAgfQogCX0KKyNpZiBkZWZpbmVkKF9f
cG93ZXJwY19fKQorICAgICBlbHNlCisgICAgICAgeworICAgICAgICAgLyoKKwkgICAqIEFzIHRo
ZSBtYWNoaW5lIGhhcyBiZWVuIGRldGVjdGVkIGFzIFBvd2VyUEMgYW5kIG5vdCB0aGUgUG93ZXJN
YWMuIFdlIG5lZWQgdG8gY2hlY2sKKwkgICAqIHdoZXRoZXIgdGhlIGluc3RhbGxfZGV2aWNlIGhh
cyBiZWVuIG1lbnRpb25lZCB3aGlsZSBpbnN0YWxsaW5nLiBJZiBubyBkZXZpY2UgaGFzIGJlZW4K
KwkgICAqIG1lbnRpb25lZCwgd2UgbmVlZCB0byBleGl0IGFuZCBtYXJrIGl0IGFzIGFuIGVycm9y
IGFzIHRoZSBpbnN0YWxsX2RldmljZSBpcyByZXF1aXJlZCBmb3IKKwkgICAqIFBvd2VyUEMgaW5z
dGFsbGF0aW9uLiBBbiBpbnN0YWxsYXRpb24gd2l0aCBubyBkZXZpY2UgbWVudGlvbmVkIG1heSBs
ZWFkIHRvIGNvcnJ1cHRpb25zLgorCSAgICovCisgICAgICAgICAgaWYgKCFpbnN0YWxsX2Rldmlj
ZSkKKyAgICAgICAgICAgIGdydWJfdXRpbF9lcnJvciAoIiVzIiwgXygiaW5zdGFsbCBkZXZpY2Ug
aXNuJ3Qgc3BlY2lmaWVkIHJlcXVpcmVkIGZvciBQb3dlclBDIikpOworICAgICAgIH0KKyNlbmRp
ZiAvKiBfX3Bvd2VycGNfXyAqLwogICAgIH0KIAogICBzaXplX3QgbmRldiA9IDA7Ci0tIAoyLjQ3
LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
