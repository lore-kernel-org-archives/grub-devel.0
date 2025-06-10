Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6545C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 16:00:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1NV-0003pu-8q; Tue, 10 Jun 2025 11:59:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1GU-0006ku-KJ
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:51:55 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1GT-0007W2-0m
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:51:54 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ABF2Lh007588;
 Tue, 10 Jun 2025 15:51:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=iAEqiH4X2SHtWHg6x
 VbhV8AmkdsWFX+qrnCSzt1R5p8=; b=fzOHRxJgPTUynelbDAqmgUiHXx5jMKTJB
 HrBhSbZtD7ZAmZrIVC/3K4gbd8rLeISvEmvCET3AxVT4SiZiLmXSmtH8QC4ouH2Y
 ijbz47Tsy5O/9J6K9heBBqylCLv2THxTsFnsDvSslV8qjFMac5acIxHOG4YmLAGj
 Qhg3eP0+tF/BFLIhzxtOJkgweMtdDrDNR4pjkiIX/OysHToQYJt4CkFqLDITh7a4
 vVmTp2gEEQbwflBWJY8Sb7SUe9FCj3dRCjZu0DPP3WsuqpPnnq58J+dFLiYSeaZP
 0OjlVrKTV2A1xNkcjgPPoyeaaCob4HlzDAzmUnsuO1AtG3K/Zp6+g==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474bunybes-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:51:49 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ACGOvU015184;
 Tue, 10 Jun 2025 15:51:48 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 474yrtbddy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:51:48 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFpi5C52691384
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:51:44 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C6F4620043;
 Tue, 10 Jun 2025 15:51:44 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BEF7220040;
 Tue, 10 Jun 2025 15:51:41 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:51:41 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 02/25] docs/grub: Document signing GRUB under UEFI
Date: Tue, 10 Jun 2025 21:20:36 +0530
Message-ID: <20250610155100.440044-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=H4Hbw/Yi c=1 sm=1 tr=0 ts=68485495 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=6IFa9wvqVegA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=bcbO8iTLAfmGqmdM7hEA:9 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyNyBTYWx0ZWRfX2V1clm7/gOCP
 L9Sb688JDxQD23H+hWb/DyJcr6XXXmn3JEZVHs+5jv1/fMOQrdA+kZqqxs66Q+0aMiN2OrR3kg1
 llsetZo1hv7EgLdWWWRTgNYArdv2dmIt24+GlfIsD4tlaMZqy5VacesvNJacmSq9ja2eF2IBZKe
 RrdE1+EMSyOr2gMwPNV/pddHaOUVT9srxjXYyzmWb1SxDPyKRaivco8yDmk68r5TGVq3Sn4Tp/L
 bHyITvOwaQdJ1NrItMu2h7NxXKlkNkZhhCrhDQnMGLlRKcRDQ9BR2+9aPYUdsJOKuMA6XpLrptj
 dCyQmROu5WODB5+KV38EVqGnHLLha1UorUxzqfukjibAGiwRWJ2U1YfZxUa1I/8Dt3zZ1o+3Mzc
 BATnd3U1L4ELF7lx4GQbgqnE/o/RxD93EU3ptsmwTBeCiPvorWOR4n5ylg0DC4ZDl0cUSYb/
X-Proofpoint-GUID: DXlEZVs36KVToo-PRCrPC39MUWH1BCUM
X-Proofpoint-ORIG-GUID: DXlEZVs36KVToo-PRCrPC39MUWH1BCUM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 mlxlogscore=999 phishscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0
 clxscore=1015 adultscore=0 priorityscore=1501 malwarescore=0 mlxscore=0
 impostorscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100127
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpCZWZvcmUgYWRkaW5nIGluZm9y
bWF0aW9uIGFib3V0IGhvdyBncnViIGlzIHNpZ25lZCB3aXRoIGFuIGFwcGVuZGVkCnNpZ25hdHVy
ZSBzY2hlbWUsIGl0J3Mgd29ydGggYWRkaW5nIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IGl0
CmNhbiBjdXJyZW50bHkgYmUgc2lnbmVkIGZvciBVRUZJLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVs
IEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAxOCArKysrKysrKysrKysrKysr
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAzNGIzNDg0ZGMu
LjMyMGZhMjEyNCAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRl
eGkKQEAgLTg2NzUsNiArODY3NSw3IEBAIGVudmlyb25tZW50IHZhcmlhYmxlcyBhbmQgY29tbWFu
ZHMgYXJlIGxpc3RlZCBpbiB0aGUgc2FtZSBvcmRlci4KICogTWVhc3VyZWQgQm9vdDo6ICAgICAg
ICAgICAgICAgICAgICBNZWFzdXJpbmcgYm9vdCBjb21wb25lbnRzCiAqIExvY2tkb3duOjogICAg
ICAgICAgICAgICAgICAgICAgICAgTG9ja2Rvd24gd2hlbiBib290aW5nIG9uIGEgc2VjdXJlIHNl
dHVwCiAqIFRQTTIga2V5IHByb3RlY3Rvcjo6ICAgICAgICAgICAgICAgTWFuYWdpbmcgZGlzayBr
ZXkgd2l0aCBUUE0yIGtleSBwcm90ZWN0b3IKKyogU2lnbmluZyBHUlVCIGl0c2VsZjo6ICAgICAg
ICAgICAgICBFbnN1cmluZyB0aGUgaW50ZWdyaXR5IG9mIHRoZSBHUlVCIGNvcmUgaW1hZ2UKIEBl
bmQgbWVudQogCiBAbm9kZSBBdXRoZW50aWNhdGlvbiBhbmQgYXV0aG9yaXNhdGlvbgpAQCAtODc1
NSw3ICs4NzU2LDcgQEAgY29tbWFuZHMuCiAKIEdSVUIncyBAZmlsZXtjb3JlLmltZ30gY2FuIG9w
dGlvbmFsbHkgcHJvdmlkZSBlbmZvcmNlbWVudCB0aGF0IGFsbCBmaWxlcwogc3Vic2VxdWVudGx5
IHJlYWQgZnJvbSBkaXNrIGFyZSBjb3ZlcmVkIGJ5IGEgdmFsaWQgZGlnaXRhbCBzaWduYXR1cmUu
Ci1UaGlzIGRvY3VtZW50IGRvZXMgQHN0cm9uZ3tub3R9IGNvdmVyIGhvdyB0byBlbnN1cmUgdGhh
dCB5b3VyCitUaGlzIHNlY3Rpb24gZG9lcyBAc3Ryb25ne25vdH0gY292ZXIgaG93IHRvIGVuc3Vy
ZSB0aGF0IHlvdXIKIHBsYXRmb3JtJ3MgZmlybXdhcmUgKGUuZy4sIENvcmVib290KSB2YWxpZGF0
ZXMgQGZpbGV7Y29yZS5pbWd9LgogCiBJZiBlbnZpcm9ubWVudCB2YXJpYWJsZSBAY29kZXtjaGVj
a19zaWduYXR1cmVzfQpAQCAtOTM2Myw2ICs5MzY0LDIxIEBAIHdoaWNoIGluY3JlYXNlcyB0aGUg
cmlzayBvZiBwYXNzd29yZCBsZWFrYWdlIGR1cmluZyB0aGUgcHJvY2Vzcy4gTW9yZW92ZXIsIHRo
ZQogc3VwZXJ1c2VyIGxpc3QgbXVzdCBiZSB3ZWxsIG1haW50YWluZWQsIGFuZCB0aGUgcGFzc3dv
cmQgdXNlZCBjYW5ub3QgYmUKIHN5bmNocm9uaXplZCB3aXRoIExVS1Mga2V5IHJvdGF0aW9uLgog
CitAbm9kZSBTaWduaW5nIEdSVUIgaXRzZWxmCitAc2VjdGlvbiBTaWduaW5nIEdSVUIgaXRzZWxm
CitUbyBlbnN1cmUgYSBjb21wbGV0ZSBzZWN1cmUtYm9vdCBjaGFpbiwgdGhlcmUgbXVzdCBiZSBh
IHdheSBmb3IgdGhlIGNvZGUgdGhhdAorbG9hZHMgR1JVQiB0byB2ZXJpZnkgdGhlIGludGVncml0
eSBvZiB0aGUgY29yZSBpbWFnZS4KK1RoaXMgaXMgdWx0aW1hdGVseSBwbGF0Zm9ybS1zcGVjaWZp
YyBhbmQgaW5kaXZpZHVhbCBwbGF0Zm9ybXMgY2FuIGRlZmluZSB0aGVpcgorb3duIG1lY2hhbmlz
bXMuIEhvd2V2ZXIsIHRoZXJlIGFyZSBnZW5lcmFsLXB1cnBvc2UgbWVjaGFuaXNtcyB0aGF0IGNh
biBiZSB1c2VkCit3aXRoIEdSVUIuCitAc2VjdGlvbiBTaWduaW5nIEdSVUIgZm9yIFVFRkkgc2Vj
dXJlIGJvb3QKK09uIFVFRkkgcGxhdGZvcm1zLCBAZmlsZXtjb3JlLmltZ30gaXMgYSBQRSBiaW5h
cnkuIFRoZXJlZm9yZSwgaXQgY2FuIGJlIHNpZ25lZAord2l0aCBhIHRvb2wgc3VjaCBhcyBAY29t
bWFuZHtwZXNpZ259IG9yIEBjb21tYW5ke3Nic2lnbn0uIFJlZmVyIHRvIHRoZQorc3VnZ2VzdGlv
bnMgaW4gQHB4cmVme1VFRkkgc2VjdXJlIGJvb3QgYW5kIHNoaW19IHRvIGVuc3VyZSB0aGF0IHRo
ZSBmaW5hbAoraW1hZ2Ugd29ya3MgdW5kZXIgVUVGSSBzZWN1cmUgYm9vdCBhbmQgY2FuIG1haW50
YWluIHRoZSBzZWN1cmUtYm9vdCBjaGFpbi4gSXQKK3dpbGwgYWxzbyBiZSBuZWNlc3NhcnkgdG8g
ZW5yb2xsIHRoZSBwdWJsaWMga2V5IHVzZWQgaW50byBhIHJlbGV2YW50IGZpcm13YXJlCitrZXkg
ZGF0YWJhc2UuCisKIEBub2RlIFBsYXRmb3JtIGxpbWl0YXRpb25zCiBAY2hhcHRlciBQbGF0Zm9y
bSBsaW1pdGF0aW9ucwogCi0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
