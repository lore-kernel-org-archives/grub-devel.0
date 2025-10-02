Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6CC0ACAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 12:38:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4IUy-00039Y-IN; Thu, 02 Oct 2025 08:33:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4IUw-00039G-IH
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:33:26 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4IUm-0007Qk-HB
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:33:25 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592BnVwP000779;
 Thu, 2 Oct 2025 12:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=FmOccq8GDZG1x9TSN
 P7ohpMpzp9DpLIRKLvVv+wRV94=; b=BuoZVfKyZRHSt0QAi+0ZJm39XMErvT3li
 xA6kWmPYftQGiaxYM9s9pn+HvHNITzaouzXdvUBWm1hzrrZXPiK9wXeBG/hD1SLn
 Pd+exEwM1p7+sQyaaa5tTBK4q5BEgh9anxbcPYKXGJBafGbj3TJU+5UI3iH1BA6o
 lDWxlQre6q4SansDKnDI9lDumWfGFqxKU4czUgwEB9ueoAeSKjESUoV8QJnxf9g8
 IcsCqrJ4l9Ub5UzcRQDH26doQR+3Lmc6RkDFpAhzW0zPR2+iezZaRTcn2gnD4Dwo
 IhGoc4JpZ8kncWQ15+GeiFFLktIcVsTNtfdPEf4I1j8Cay0cdhVjw==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7jwv58v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 12:33:09 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592CJxMB003310;
 Thu, 2 Oct 2025 12:33:08 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49etmy62dd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 12:33:08 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592CX5GW40894728
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 12:33:05 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EAE3820040;
 Thu,  2 Oct 2025 12:33:04 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2AE9C20043;
 Thu,  2 Oct 2025 12:33:02 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.77])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 12:33:01 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v14 18/20] docs/grub: Document signing GRUB under UEFI
Date: Thu,  2 Oct 2025 18:01:11 +0530
Message-ID: <20251002123118.29276-19-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251002123118.29276-1-sudhakar@linux.ibm.com>
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyNSBTYWx0ZWRfX3VquGDaDjlKh
 jwtxroqXah9lJw5GFoFCoImrYjJcLEYy7mDOilsEkHXP6z19Fg4K2Sb8C6QoWnoGGjA08LD3Khs
 POmbpRG9y4QgpTPiyae9fNPbrwMwKSo29ps40DOGr5mv5beqa0JwWaEMYsNyjPkeMC6x0nJqC9k
 vGDLNjFvD5EMqZL/4YKlJuMC8XDyR+68W//Qg8FVPmJX/U1HqhocvrP/Af0rf7/yPiJjAkS8ROf
 uKWTMYvBFIAef+FrGGIFUp7cu+BD/sfOcJ19xO/M+9gyZoTPxgn2XfImKzSshKtzQEcWbs6Qtld
 qXcw7E9fVtS95+LaOSx5oHcjtVX6cxf7Vh7Q3ql3a1rLN6LlAoxgU8zjEp6rOnpE0qX00JlUcmv
 qf9myOyM9dKq1Htt/xjAVOoQo6NwFg==
X-Proofpoint-ORIG-GUID: 8aPIRtFCsR7UYyLxur7DTJthDi2irE2c
X-Proofpoint-GUID: 8aPIRtFCsR7UYyLxur7DTJthDi2irE2c
X-Authority-Analysis: v=2.4 cv=GdUaXAXL c=1 sm=1 tr=0 ts=68de7105 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=bcbO8iTLAfmGqmdM7hEA:9 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_04,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 spamscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270025
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
bWF0aW9uIGFib3V0IGhvdyBHUlVCIGlzIHNpZ25lZCB3aXRoIGFuIGFwcGVuZGVkCnNpZ25hdHVy
ZSBzY2hlbWUsIGl0J3Mgd29ydGggYWRkaW5nIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IGl0
CmNhbiBjdXJyZW50bHkgYmUgc2lnbmVkIGZvciBVRUZJLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVs
IEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAxOCArKysrKysrKysrKysrKysrKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCA4YTIzYzI5YTMuLjM1ODk3
NWZjOCAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAg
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
