Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01691CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 16:54:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4MYh-0007sl-Oi; Thu, 02 Oct 2025 12:53:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MYW-0007jj-4K
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:53:25 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MYJ-0005ZQ-EW
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:53:20 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592CvipT010414;
 Thu, 2 Oct 2025 16:53:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=5HtYSgZBB45AUUADJ
 h8FnHIQXfpaQYJNmSLhdgMJ5rA=; b=arKAKSfNuCxjUMXgEq+NSUWxkHPjABcHi
 bwasv72MZBBRkrlMfqC7oPBfgRkPXm03C+UTkaDfW5pFk6LJcUUBgIbNXpdRXYue
 FQHL9hsDKVjt6uxjO9ThmL60qoS9x70izNtdyPrtIkr/f6FMfis17HsoNUaDckax
 dxCk7MasVZzvf1uESKrdvhqoc5EQW89Qs1kZnDWEyYrzFfIxyF/jXdI4sRAfcu2B
 Q1ZBYzmHPFFuMQcW44fE8MpArUHVgA5CkvmzL0yFSvDGOUpaKwrPd9PVHtjq6ZMQ
 jzK1EUU0IP3QJ3S3389KMzebypU6v5fFubkRr1gjP9X38H+9wKbHw==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7e7prv7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:53:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592DB3uA003314;
 Thu, 2 Oct 2025 16:53:01 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49etmy72s2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:53:00 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592Gqvhe31457768
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 16:52:57 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2140820043;
 Thu,  2 Oct 2025 16:52:57 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8248220040;
 Thu,  2 Oct 2025 16:52:54 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.77])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 16:52:54 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v15 18/20] docs/grub: Document signing GRUB under UEFI
Date: Thu,  2 Oct 2025 22:21:09 +0530
Message-ID: <20251002165112.66590-19-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251002165112.66590-16-sudhakar@linux.ibm.com>
References: <20251002165112.66590-16-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: VulR4JFzzvA250PvjJavK_dbtLuTN0Gx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyMCBTYWx0ZWRfX14KKmq8sA8qi
 KxHE1PwObC/3XzWCG9C0V3cdtQhXsuD202u6E/kipUq0gwXaSAzAv92HqBm8xnjqt75/V5wvVKk
 0Cex8jiUWIsKA2gQOXjEsJo6XT/5JYlaJMVSUIjflhHW/7ASTOyF8k1VPqK1dnU6wGfTtZDhur4
 ptlaI0ml5/5siWiYfFY8DxyU1IDx4QPSqjyaPEXgHKQjn6J8UrJOA4OftiZRuSqF6AUGAb4bZb8
 kYUTZ7RVAeZd9xJhA1hXY9CEFVadJdgDstfn8qujjKg4xcYiF5cWlOsGcFkVxuycs4l2Bw0Rk9L
 D6tW0Fm+ZU+k9uqZ8Zv8ovHUIEQ0//LsSfBtcqAUkzZJagcBpAAPzlOxN5+Ii+WGbEJ1VfJbvGe
 J7iGoNFfojVWQ9ToWAs+LML+QcAeiQ==
X-Proofpoint-GUID: VulR4JFzzvA250PvjJavK_dbtLuTN0Gx
X-Authority-Analysis: v=2.4 cv=Jvj8bc4C c=1 sm=1 tr=0 ts=68deadee cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=bcbO8iTLAfmGqmdM7hEA:9 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_06,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1015 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2509150000
 definitions=main-2509270020
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAxOCArKysrKysrKysrKysrKysrKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAxYzMzYjQ0ZTIuLmI3OTZi
NDc5NiAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAg
LTg5MDcsNiArODkwNyw3IEBAIGVudmlyb25tZW50IHZhcmlhYmxlcyBhbmQgY29tbWFuZHMgYXJl
IGxpc3RlZCBpbiB0aGUgc2FtZSBvcmRlci4KICogTWVhc3VyZWQgQm9vdDo6ICAgICAgICAgICAg
ICAgICAgICAgIE1lYXN1cmluZyBib290IGNvbXBvbmVudHMKICogTG9ja2Rvd246OiAgICAgICAg
ICAgICAgICAgICAgICAgICAgIExvY2tkb3duIHdoZW4gYm9vdGluZyBvbiBhIHNlY3VyZSBzZXR1
cAogKiBUUE0yIGtleSBwcm90ZWN0b3I6OiAgICAgICAgICAgICAgICAgTWFuYWdpbmcgZGlzayBr
ZXkgd2l0aCBUUE0yIGtleSBwcm90ZWN0b3IKKyogU2lnbmluZyBHUlVCIGl0c2VsZjo6ICAgICAg
ICAgICAgICAgIEVuc3VyaW5nIHRoZSBpbnRlZ3JpdHkgb2YgdGhlIEdSVUIgY29yZSBpbWFnZQog
QGVuZCBtZW51CiAKIEBub2RlIEF1dGhlbnRpY2F0aW9uIGFuZCBhdXRob3Jpc2F0aW9uCkBAIC04
OTg3LDcgKzg5ODgsNyBAQCBjb21tYW5kcy4KIAogR1JVQidzIEBmaWxle2NvcmUuaW1nfSBjYW4g
b3B0aW9uYWxseSBwcm92aWRlIGVuZm9yY2VtZW50IHRoYXQgYWxsIGZpbGVzCiBzdWJzZXF1ZW50
bHkgcmVhZCBmcm9tIGRpc2sgYXJlIGNvdmVyZWQgYnkgYSB2YWxpZCBkaWdpdGFsIHNpZ25hdHVy
ZS4KLVRoaXMgZG9jdW1lbnQgZG9lcyBAc3Ryb25ne25vdH0gY292ZXIgaG93IHRvIGVuc3VyZSB0
aGF0IHlvdXIKK1RoaXMgc2VjdGlvbiBkb2VzIEBzdHJvbmd7bm90fSBjb3ZlciBob3cgdG8gZW5z
dXJlIHRoYXQgeW91cgogcGxhdGZvcm0ncyBmaXJtd2FyZSAoZS5nLiwgQ29yZWJvb3QpIHZhbGlk
YXRlcyBAZmlsZXtjb3JlLmltZ30uCiAKIElmIGVudmlyb25tZW50IHZhcmlhYmxlIEBjb2Rle2No
ZWNrX3NpZ25hdHVyZXN9CkBAIC05NTk1LDYgKzk1OTYsMjEgQEAgd2hpY2ggaW5jcmVhc2VzIHRo
ZSByaXNrIG9mIHBhc3N3b3JkIGxlYWthZ2UgZHVyaW5nIHRoZSBwcm9jZXNzLiBNb3Jlb3Zlciwg
dGhlCiBzdXBlcnVzZXIgbGlzdCBtdXN0IGJlIHdlbGwgbWFpbnRhaW5lZCwgYW5kIHRoZSBwYXNz
d29yZCB1c2VkIGNhbm5vdCBiZQogc3luY2hyb25pemVkIHdpdGggTFVLUyBrZXkgcm90YXRpb24u
CiAKK0Bub2RlIFNpZ25pbmcgR1JVQiBpdHNlbGYKK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiBpdHNl
bGYKK1RvIGVuc3VyZSBhIGNvbXBsZXRlIHNlY3VyZS1ib290IGNoYWluLCB0aGVyZSBtdXN0IGJl
IGEgd2F5IGZvciB0aGUgY29kZSB0aGF0Citsb2FkcyBHUlVCIHRvIHZlcmlmeSB0aGUgaW50ZWdy
aXR5IG9mIHRoZSBjb3JlIGltYWdlLgorVGhpcyBpcyB1bHRpbWF0ZWx5IHBsYXRmb3JtLXNwZWNp
ZmljIGFuZCBpbmRpdmlkdWFsIHBsYXRmb3JtcyBjYW4gZGVmaW5lIHRoZWlyCitvd24gbWVjaGFu
aXNtcy4gSG93ZXZlciwgdGhlcmUgYXJlIGdlbmVyYWwtcHVycG9zZSBtZWNoYW5pc21zIHRoYXQg
Y2FuIGJlIHVzZWQKK3dpdGggR1JVQi4KK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiBmb3IgVUVGSSBz
ZWN1cmUgYm9vdAorT24gVUVGSSBwbGF0Zm9ybXMsIEBmaWxle2NvcmUuaW1nfSBpcyBhIFBFIGJp
bmFyeS4gVGhlcmVmb3JlLCBpdCBjYW4gYmUgc2lnbmVkCit3aXRoIGEgdG9vbCBzdWNoIGFzIEBj
b21tYW5ke3Blc2lnbn0gb3IgQGNvbW1hbmR7c2JzaWdufS4gUmVmZXIgdG8gdGhlCitzdWdnZXN0
aW9ucyBpbiBAcHhyZWZ7VUVGSSBzZWN1cmUgYm9vdCBhbmQgc2hpbX0gdG8gZW5zdXJlIHRoYXQg
dGhlIGZpbmFsCitpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4gbWFp
bnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAord2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0
byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKK2tl
eSBkYXRhYmFzZS4KKwogQG5vZGUgUGxhdGZvcm0gbGltaXRhdGlvbnMKIEBjaGFwdGVyIFBsYXRm
b3JtIGxpbWl0YXRpb25zCiAKLS0gCjIuNTAuMSAoQXBwbGUgR2l0LTE1NSkKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
