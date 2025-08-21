Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D36DCA0EF8
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 08:00:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up0Bb-0001EP-EU; Thu, 21 Aug 2025 03:58:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0BZ-0001D7-HS
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:58:13 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0BV-0001dX-Fm
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:58:13 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57KJ4IED007905;
 Thu, 21 Aug 2025 07:58:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=q5PhyaSKad64izJne
 kew/Om03s1BUOyAObRREKIKgX0=; b=hOdjwOz/OiVT0OqrGKw90Z9ORBZgNPv+7
 XvcwHeHCT45Hqq1wJrwYFCHSEzn/JsCHFh68PkK+I3QJISNtibE5nf5fKxZ9t+pC
 atOPBOooMoo+vRt7+E8dm9jKgsNJH6O40knxVEIT/P/BxpGZMcPobcvPWbav9k0J
 PS3i3kVyjw8MTkS/XGq4UdPPJMcujxOLxvPvac17yhPU+zDChZZ3YYcFuiockbVb
 fPjuVIF9mg9805JUK0n5UAQIwrrvsiP4cmU1CNB5CrRXLKWkfNWwhLTx3qqtKnAF
 /mQk7UBgUziz/D0TSy/KDWU5gwwQBjq9p0YMhHjR39Sv6GvnQRcwA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48n38vya2r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:58:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57L6jpS2027184;
 Thu, 21 Aug 2025 07:58:02 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48my4w79vq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:58:02 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57L7vx9B62915036
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Aug 2025 07:57:59 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E2ABC2004D;
 Thu, 21 Aug 2025 07:57:58 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2B1F620043;
 Thu, 21 Aug 2025 07:57:56 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.6])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 21 Aug 2025 07:57:55 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 18/20] docs/grub: Document signing GRUB under UEFI
Date: Thu, 21 Aug 2025 13:25:11 +0530
Message-Id: <20250821075513.82881-19-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250821075513.82881-1-sudhakar@linux.ibm.com>
References: <20250821075513.82881-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: B5SDHpNZu40qxziNGmryHhwOHKWcVjiI
X-Proofpoint-GUID: B5SDHpNZu40qxziNGmryHhwOHKWcVjiI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE5MDIyMiBTYWx0ZWRfX3DWJCynoCw+8
 DpjKy3RN5vZ6lLSyAN1ejmzaK6h7cmos9AQGc1cs7rVPdrjBelG76XTGaqVwuj4xRJAOVwWmb2a
 JJjSQ9Cx3EAYzJq+RlAsFr2CNXRkbqomzmiX7fDHqcpZaFsXjZ2TJ7SWCC6IbzPQ0W+CLgv6TXh
 Gsm4mJj4DbNPUFffYEFi0/y/sI7zR1Hzfz66n9Ii+231tHlfGicrCItx9e2ZqOWURrCLJshAQAQ
 avtOFt3eRZIc6kC+zaYrgoXH42QhNNQNvPNYFxfhQooF6ycwjQI7Mko0EHLrKMa8CFJKFRPRNE0
 yhQvUl9HLBc6cURqn99QePHW1W68qJtm5ypjYar1CYJqAfu4y/S+Rd19IsNLNfUQzKPnPTSRsQP
 1c4WNQbx6OWUrQc7Veyux30Bafpf2w==
X-Authority-Analysis: v=2.4 cv=a9dpNUSF c=1 sm=1 tr=0 ts=68a6d18b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=2OwXVqhp2XgA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=bcbO8iTLAfmGqmdM7hEA:9 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-21_01,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 adultscore=0 impostorscore=0
 malwarescore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2508110000 definitions=main-2508190222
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpCZWZvcmUgYWRkaW5nIGluZm9y
bWF0aW9uIGFib3V0IGhvdyBHUlVCIGlzIHNpZ25lZCB3aXRoIGFuIGFwcGVuZGVkCnNpZ25hdHVy
ZSBzY2hlbWUsIGl0J3Mgd29ydGggYWRkaW5nIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IGl0
CmNhbiBjdXJyZW50bHkgYmUgc2lnbmVkIGZvciBVRUZJLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVs
IEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAxOCArKysrKysrKysrKysrKysr
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAxNWYwODdmMjcu
LjcyZWU4ZDA4YyAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRl
eGkKQEAgLTg2NzUsNiArODY3NSw3IEBAIGVudmlyb25tZW50IHZhcmlhYmxlcyBhbmQgY29tbWFu
ZHMgYXJlIGxpc3RlZCBpbiB0aGUgc2FtZSBvcmRlci4KICogTWVhc3VyZWQgQm9vdDo6ICAgICAg
ICAgICAgICAgICAgICAgIE1lYXN1cmluZyBib290IGNvbXBvbmVudHMKICogTG9ja2Rvd246OiAg
ICAgICAgICAgICAgICAgICAgICAgICAgIExvY2tkb3duIHdoZW4gYm9vdGluZyBvbiBhIHNlY3Vy
ZSBzZXR1cAogKiBUUE0yIGtleSBwcm90ZWN0b3I6OiAgICAgICAgICAgICAgICAgTWFuYWdpbmcg
ZGlzayBrZXkgd2l0aCBUUE0yIGtleSBwcm90ZWN0b3IKKyogU2lnbmluZyBHUlVCIGl0c2VsZjo6
ICAgICAgICAgICAgICAgIEVuc3VyaW5nIHRoZSBpbnRlZ3JpdHkgb2YgdGhlIEdSVUIgY29yZSBp
bWFnZQogQGVuZCBtZW51CiAKIEBub2RlIEF1dGhlbnRpY2F0aW9uIGFuZCBhdXRob3Jpc2F0aW9u
CkBAIC04NzU1LDcgKzg3NTYsNyBAQCBjb21tYW5kcy4KIAogR1JVQidzIEBmaWxle2NvcmUuaW1n
fSBjYW4gb3B0aW9uYWxseSBwcm92aWRlIGVuZm9yY2VtZW50IHRoYXQgYWxsIGZpbGVzCiBzdWJz
ZXF1ZW50bHkgcmVhZCBmcm9tIGRpc2sgYXJlIGNvdmVyZWQgYnkgYSB2YWxpZCBkaWdpdGFsIHNp
Z25hdHVyZS4KLVRoaXMgZG9jdW1lbnQgZG9lcyBAc3Ryb25ne25vdH0gY292ZXIgaG93IHRvIGVu
c3VyZSB0aGF0IHlvdXIKK1RoaXMgc2VjdGlvbiBkb2VzIEBzdHJvbmd7bm90fSBjb3ZlciBob3cg
dG8gZW5zdXJlIHRoYXQgeW91cgogcGxhdGZvcm0ncyBmaXJtd2FyZSAoZS5nLiwgQ29yZWJvb3Qp
IHZhbGlkYXRlcyBAZmlsZXtjb3JlLmltZ30uCiAKIElmIGVudmlyb25tZW50IHZhcmlhYmxlIEBj
b2Rle2NoZWNrX3NpZ25hdHVyZXN9CkBAIC05MzYzLDYgKzkzNjQsMjEgQEAgd2hpY2ggaW5jcmVh
c2VzIHRoZSByaXNrIG9mIHBhc3N3b3JkIGxlYWthZ2UgZHVyaW5nIHRoZSBwcm9jZXNzLiBNb3Jl
b3ZlciwgdGhlCiBzdXBlcnVzZXIgbGlzdCBtdXN0IGJlIHdlbGwgbWFpbnRhaW5lZCwgYW5kIHRo
ZSBwYXNzd29yZCB1c2VkIGNhbm5vdCBiZQogc3luY2hyb25pemVkIHdpdGggTFVLUyBrZXkgcm90
YXRpb24uCiAKK0Bub2RlIFNpZ25pbmcgR1JVQiBpdHNlbGYKK0BzZWN0aW9uIFNpZ25pbmcgR1JV
QiBpdHNlbGYKK1RvIGVuc3VyZSBhIGNvbXBsZXRlIHNlY3VyZS1ib290IGNoYWluLCB0aGVyZSBt
dXN0IGJlIGEgd2F5IGZvciB0aGUgY29kZSB0aGF0Citsb2FkcyBHUlVCIHRvIHZlcmlmeSB0aGUg
aW50ZWdyaXR5IG9mIHRoZSBjb3JlIGltYWdlLgorVGhpcyBpcyB1bHRpbWF0ZWx5IHBsYXRmb3Jt
LXNwZWNpZmljIGFuZCBpbmRpdmlkdWFsIHBsYXRmb3JtcyBjYW4gZGVmaW5lIHRoZWlyCitvd24g
bWVjaGFuaXNtcy4gSG93ZXZlciwgdGhlcmUgYXJlIGdlbmVyYWwtcHVycG9zZSBtZWNoYW5pc21z
IHRoYXQgY2FuIGJlIHVzZWQKK3dpdGggR1JVQi4KK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiBmb3Ig
VUVGSSBzZWN1cmUgYm9vdAorT24gVUVGSSBwbGF0Zm9ybXMsIEBmaWxle2NvcmUuaW1nfSBpcyBh
IFBFIGJpbmFyeS4gVGhlcmVmb3JlLCBpdCBjYW4gYmUgc2lnbmVkCit3aXRoIGEgdG9vbCBzdWNo
IGFzIEBjb21tYW5ke3Blc2lnbn0gb3IgQGNvbW1hbmR7c2JzaWdufS4gUmVmZXIgdG8gdGhlCitz
dWdnZXN0aW9ucyBpbiBAcHhyZWZ7VUVGSSBzZWN1cmUgYm9vdCBhbmQgc2hpbX0gdG8gZW5zdXJl
IHRoYXQgdGhlIGZpbmFsCitpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBj
YW4gbWFpbnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAord2lsbCBhbHNvIGJlIG5lY2Vz
c2FyeSB0byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdh
cmUKK2tleSBkYXRhYmFzZS4KKwogQG5vZGUgUGxhdGZvcm0gbGltaXRhdGlvbnMKIEBjaGFwdGVy
IFBsYXRmb3JtIGxpbWl0YXRpb25zCiAKLS0gCjIuMzkuNSAoQXBwbGUgR2l0LTE1NCkKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
