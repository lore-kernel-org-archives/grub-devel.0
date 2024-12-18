Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A0F7E77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:59:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvV7-0003U2-9j; Wed, 18 Dec 2024 09:58:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvV6-0003R8-9k
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:12 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvV0-0005r0-Pm
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:11 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BICvnkC032381;
 Wed, 18 Dec 2024 14:58:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=w6un8Z17N8t8Xpu07
 4YghGvtjGfm4DbetoSnEAOq2L8=; b=U4V0vgzC2jjy2femtcdE9ZYQRwyj9gQqO
 Nv5BfZxnbHQp/Tb+x1sdkB3wi+wuZr7n01MH2Yooe18VH8AHUEKvGYzKc/cL3iSv
 Q2O3CvC+SIzA5em8CngBURK4IPu0ONejgccstQV0xl9+hft/0bdsA5cEYF0sbo7z
 0wYCSSIvdsEugP7oZYOZA6k4q/UVugBEpeSq8+UeULLJ/cl+W/vRwheajdzD4nRB
 rV162F2WVYMD5LbirtCGIgtlwgG/JXJoTx/OliWElXQvVIvspD1rBql1dj/qBo0D
 dwzAKMKVoEpuhgnuqcp/OLgJD9oELUc/Qra4Khd1wofVispX/I0wQ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43kkehbnye-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:01 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIDt0wv014383;
 Wed, 18 Dec 2024 14:58:00 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 43hq21r1ge-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:00 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIEvuuS55574972
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:57:57 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D270D2004D;
 Wed, 18 Dec 2024 14:57:56 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 934A120040;
 Wed, 18 Dec 2024 14:57:54 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:57:54 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 02/21] docs/grub: Document signing grub under UEFI
Date: Wed, 18 Dec 2024 20:26:28 +0530
Message-ID: <20241218145647.1390837-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: DIMhbqeLuwUvxPL83L54LsSBPYGwqeJ_
X-Proofpoint-ORIG-GUID: DIMhbqeLuwUvxPL83L54LsSBPYGwqeJ_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 mlxscore=0 malwarescore=0 bulkscore=0
 mlxlogscore=999 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.19.0-2411120000 definitions=main-2412180113
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.116, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpCZWZvcmUgYWRkaW5nIGluZm9y
bWF0aW9uIGFib3V0IGhvdyBncnViIGlzIHNpZ25lZCB3aXRoIGFuIGFwcGVuZGVkCnNpZ25hdHVy
ZSBzY2hlbWUsIGl0J3Mgd29ydGggYWRkaW5nIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IGl0
CmNhbiBjdXJyZW50bHkgYmUgc2lnbmVkIGZvciBVRUZJLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVs
IEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDE4ICsrKysr
KysrKysrKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDE3IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4
IDIwMGU3NDdhZi4uYzA3ZDVkMGRjIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9k
b2NzL2dydWIudGV4aQpAQCAtODU3Miw2ICs4NTcyLDcgQEAgZW52aXJvbm1lbnQgdmFyaWFibGVz
IGFuZCBjb21tYW5kcyBhcmUgbGlzdGVkIGluIHRoZSBzYW1lIG9yZGVyLgogKiBNZWFzdXJlZCBC
b290OjogICAgICAgICAgICAgICAgICAgIE1lYXN1cmluZyBib290IGNvbXBvbmVudHMKICogTG9j
a2Rvd246OiAgICAgICAgICAgICAgICAgICAgICAgICBMb2NrZG93biB3aGVuIGJvb3Rpbmcgb24g
YSBzZWN1cmUgc2V0dXAKICogVFBNMiBrZXkgcHJvdGVjdG9yOjogICAgICAgICAgICAgICBNYW5h
Z2luZyBkaXNrIGtleSB3aXRoIFRQTTIga2V5IHByb3RlY3RvcgorKiBTaWduaW5nIEdSVUIgaXRz
ZWxmOjogICAgICAgICAgICAgIEVuc3VyaW5nIHRoZSBpbnRlZ3JpdHkgb2YgdGhlIEdSVUIgY29y
ZSBpbWFnZQogQGVuZCBtZW51CiAKIEBub2RlIEF1dGhlbnRpY2F0aW9uIGFuZCBhdXRob3Jpc2F0
aW9uCkBAIC04NjUyLDcgKzg2NTMsNyBAQCBjb21tYW5kcy4KIAogR1JVQidzIEBmaWxle2NvcmUu
aW1nfSBjYW4gb3B0aW9uYWxseSBwcm92aWRlIGVuZm9yY2VtZW50IHRoYXQgYWxsIGZpbGVzCiBz
dWJzZXF1ZW50bHkgcmVhZCBmcm9tIGRpc2sgYXJlIGNvdmVyZWQgYnkgYSB2YWxpZCBkaWdpdGFs
IHNpZ25hdHVyZS4KLVRoaXMgZG9jdW1lbnQgZG9lcyBAc3Ryb25ne25vdH0gY292ZXIgaG93IHRv
IGVuc3VyZSB0aGF0IHlvdXIKK1RoaXMgc2VjdGlvbiBkb2VzIEBzdHJvbmd7bm90fSBjb3ZlciBo
b3cgdG8gZW5zdXJlIHRoYXQgeW91cgogcGxhdGZvcm0ncyBmaXJtd2FyZSAoZS5nLiwgQ29yZWJv
b3QpIHZhbGlkYXRlcyBAZmlsZXtjb3JlLmltZ30uCiAKIElmIGVudmlyb25tZW50IHZhcmlhYmxl
IEBjb2Rle2NoZWNrX3NpZ25hdHVyZXN9CkBAIC05MTE5LDYgKzkxMjAsMjEgQEAgY29tbWFuZCB0
aHJvdWdoIHRoZSBzd3RwbSBjb250cm9sIGNoYW5uZWwuCiAjIEBrYmR7c3d0cG1faW9jdGwgLXMg
LS11bml4IHN3dHBtLXN0YXRlL2N0cmx9CiBAZW5kIGV4YW1wbGUKIAorQG5vZGUgU2lnbmluZyBH
UlVCIGl0c2VsZgorQHNlY3Rpb24gU2lnbmluZyBHUlVCIGl0c2VsZgorVG8gZW5zdXJlIGEgY29t
cGxldGUgc2VjdXJlLWJvb3QgY2hhaW4sIHRoZXJlIG11c3QgYmUgYSB3YXkgZm9yIHRoZSBjb2Rl
IHRoYXQKK2xvYWRzIEdSVUIgdG8gdmVyaWZ5IHRoZSBpbnRlZ3JpdHkgb2YgdGhlIGNvcmUgaW1h
Z2UuCitUaGlzIGlzIHVsdGltYXRlbHkgcGxhdGZvcm0tc3BlY2lmaWMgYW5kIGluZGl2aWR1YWwg
cGxhdGZvcm1zIGNhbiBkZWZpbmUgdGhlaXIKK293biBtZWNoYW5pc21zLiBIb3dldmVyLCB0aGVy
ZSBhcmUgZ2VuZXJhbC1wdXJwb3NlIG1lY2hhbmlzbXMgdGhhdCBjYW4gYmUgdXNlZAord2l0aCBH
UlVCLgorQHNlY3Rpb24gU2lnbmluZyBHUlVCIGZvciBVRUZJIHNlY3VyZSBib290CitPbiBVRUZJ
IHBsYXRmb3JtcywgQGZpbGV7Y29yZS5pbWd9IGlzIGEgUEUgYmluYXJ5LiBUaGVyZWZvcmUsIGl0
IGNhbiBiZSBzaWduZWQKK3dpdGggYSB0b29sIHN1Y2ggYXMgQGNvbW1hbmR7cGVzaWdufSBvciBA
Y29tbWFuZHtzYnNpZ259LiBSZWZlciB0byB0aGUKK3N1Z2dlc3Rpb25zIGluIEBweHJlZntVRUZJ
IHNlY3VyZSBib290IGFuZCBzaGltfSB0byBlbnN1cmUgdGhhdCB0aGUgZmluYWwKK2ltYWdlIHdv
cmtzIHVuZGVyIFVFRkkgc2VjdXJlIGJvb3QgYW5kIGNhbiBtYWludGFpbiB0aGUgc2VjdXJlLWJv
b3QgY2hhaW4uIEl0Cit3aWxsIGFsc28gYmUgbmVjZXNzYXJ5IHRvIGVucm9sIHRoZSBwdWJsaWMg
a2V5IHVzZWQgaW50byBhIHJlbGV2YW50IGZpcm13YXJlCitrZXkgZGF0YWJhc2UuCisKIEBub2Rl
IFBsYXRmb3JtIGxpbWl0YXRpb25zCiBAY2hhcHRlciBQbGF0Zm9ybSBsaW1pdGF0aW9ucwogCi0t
IAoyLjQzLjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
