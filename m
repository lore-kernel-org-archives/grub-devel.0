Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D256BC36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 19:35:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txWVf-00019K-Ac; Wed, 26 Mar 2025 15:33:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVL-00015h-A5
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:39 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVE-0004S9-KG
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:33 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QE3PG1008517;
 Wed, 26 Mar 2025 19:33:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=BZERe48iejAe948ae
 /n97o1BmeOy+C1fdD8kb6ekggg=; b=sCAc1uAR21lURALJ9cHwUUFhIXHkEO0uw
 y23U19n/rYe0+1wlPHX9KIGCylqs8GXrr+INPz+jh23uOJm/57gHOqlumdXtJ1xv
 a91ED6wp0AOWNidRvx4Nj4XluQCylniWFhmDjAjo2IszwEwGN+ehy5kve+uOTHOU
 KM2SgubNF34HhRoX0RhPMtznf2HGkQM+UgYlXLh2fPEvSwv0oW6kXX6mWkZ3lI4V
 +YBbo0zyVazdUZVt7UUQf4uyARiQmeX4J9IL9BLN1xuSBqTIP+QqI9dRs7jVN/n4
 5HxYKeajDyU1hh1RtcxpGe5huPOTQwUhbaA3n038doaXJVMuo3+qg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45mk0q9ve2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:23 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52QHa9S2030308;
 Wed, 26 Mar 2025 19:33:22 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 45j7htj6e6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:22 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52QJXILb14549494
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 19:33:18 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9970A20043;
 Wed, 26 Mar 2025 19:33:18 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 41E9A20040;
 Wed, 26 Mar 2025 19:33:16 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.40.42])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Mar 2025 19:33:16 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 02/21] docs/grub: Document signing grub under UEFI
Date: Thu, 27 Mar 2025 01:02:23 +0530
Message-ID: <20250326193242.703506-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: zVi5nAAr8zGEFdd8ODjff4AmVhB7i26L
X-Proofpoint-ORIG-GUID: zVi5nAAr8zGEFdd8ODjff4AmVhB7i26L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_09,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 priorityscore=1501 phishscore=0 mlxscore=0 mlxlogscore=999 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 clxscore=1011 spamscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503260119
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDE4ICsrKysrKysrKysr
KysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDE3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkK
CmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IGQ5YjI2
ZmEzNi4uMGU4NzdlMDI2IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dy
dWIudGV4aQpAQCAtODYzMiw2ICs4NjMyLDcgQEAgZW52aXJvbm1lbnQgdmFyaWFibGVzIGFuZCBj
b21tYW5kcyBhcmUgbGlzdGVkIGluIHRoZSBzYW1lIG9yZGVyLgogKiBNZWFzdXJlZCBCb290Ojog
ICAgICAgICAgICAgICAgICAgIE1lYXN1cmluZyBib290IGNvbXBvbmVudHMKICogTG9ja2Rvd246
OiAgICAgICAgICAgICAgICAgICAgICAgICBMb2NrZG93biB3aGVuIGJvb3Rpbmcgb24gYSBzZWN1
cmUgc2V0dXAKICogVFBNMiBrZXkgcHJvdGVjdG9yOjogICAgICAgICAgICAgICBNYW5hZ2luZyBk
aXNrIGtleSB3aXRoIFRQTTIga2V5IHByb3RlY3RvcgorKiBTaWduaW5nIEdSVUIgaXRzZWxmOjog
ICAgICAgICAgICAgIEVuc3VyaW5nIHRoZSBpbnRlZ3JpdHkgb2YgdGhlIEdSVUIgY29yZSBpbWFn
ZQogQGVuZCBtZW51CiAKIEBub2RlIEF1dGhlbnRpY2F0aW9uIGFuZCBhdXRob3Jpc2F0aW9uCkBA
IC04NzEyLDcgKzg3MTMsNyBAQCBjb21tYW5kcy4KIAogR1JVQidzIEBmaWxle2NvcmUuaW1nfSBj
YW4gb3B0aW9uYWxseSBwcm92aWRlIGVuZm9yY2VtZW50IHRoYXQgYWxsIGZpbGVzCiBzdWJzZXF1
ZW50bHkgcmVhZCBmcm9tIGRpc2sgYXJlIGNvdmVyZWQgYnkgYSB2YWxpZCBkaWdpdGFsIHNpZ25h
dHVyZS4KLVRoaXMgZG9jdW1lbnQgZG9lcyBAc3Ryb25ne25vdH0gY292ZXIgaG93IHRvIGVuc3Vy
ZSB0aGF0IHlvdXIKK1RoaXMgc2VjdGlvbiBkb2VzIEBzdHJvbmd7bm90fSBjb3ZlciBob3cgdG8g
ZW5zdXJlIHRoYXQgeW91cgogcGxhdGZvcm0ncyBmaXJtd2FyZSAoZS5nLiwgQ29yZWJvb3QpIHZh
bGlkYXRlcyBAZmlsZXtjb3JlLmltZ30uCiAKIElmIGVudmlyb25tZW50IHZhcmlhYmxlIEBjb2Rl
e2NoZWNrX3NpZ25hdHVyZXN9CkBAIC05MjQ2LDYgKzkyNDcsMjEgQEAgd2hpY2ggaW5jcmVhc2Vz
IHRoZSByaXNrIG9mIHBhc3N3b3JkIGxlYWthZ2UgZHVyaW5nIHRoZSBwcm9jZXNzLiBNb3Jlb3Zl
ciwgdGhlCiBzdXBlcnVzZXIgbGlzdCBtdXN0IGJlIHdlbGwgbWFpbnRhaW5lZCwgYW5kIHRoZSBw
YXNzd29yZCB1c2VkIGNhbm5vdCBiZQogc3luY2hyb25pemVkIHdpdGggTFVLUyBrZXkgcm90YXRp
b24uCiAKK0Bub2RlIFNpZ25pbmcgR1JVQiBpdHNlbGYKK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiBp
dHNlbGYKK1RvIGVuc3VyZSBhIGNvbXBsZXRlIHNlY3VyZS1ib290IGNoYWluLCB0aGVyZSBtdXN0
IGJlIGEgd2F5IGZvciB0aGUgY29kZSB0aGF0Citsb2FkcyBHUlVCIHRvIHZlcmlmeSB0aGUgaW50
ZWdyaXR5IG9mIHRoZSBjb3JlIGltYWdlLgorVGhpcyBpcyB1bHRpbWF0ZWx5IHBsYXRmb3JtLXNw
ZWNpZmljIGFuZCBpbmRpdmlkdWFsIHBsYXRmb3JtcyBjYW4gZGVmaW5lIHRoZWlyCitvd24gbWVj
aGFuaXNtcy4gSG93ZXZlciwgdGhlcmUgYXJlIGdlbmVyYWwtcHVycG9zZSBtZWNoYW5pc21zIHRo
YXQgY2FuIGJlIHVzZWQKK3dpdGggR1JVQi4KK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiBmb3IgVUVG
SSBzZWN1cmUgYm9vdAorT24gVUVGSSBwbGF0Zm9ybXMsIEBmaWxle2NvcmUuaW1nfSBpcyBhIFBF
IGJpbmFyeS4gVGhlcmVmb3JlLCBpdCBjYW4gYmUgc2lnbmVkCit3aXRoIGEgdG9vbCBzdWNoIGFz
IEBjb21tYW5ke3Blc2lnbn0gb3IgQGNvbW1hbmR7c2JzaWdufS4gUmVmZXIgdG8gdGhlCitzdWdn
ZXN0aW9ucyBpbiBAcHhyZWZ7VUVGSSBzZWN1cmUgYm9vdCBhbmQgc2hpbX0gdG8gZW5zdXJlIHRo
YXQgdGhlIGZpbmFsCitpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4g
bWFpbnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAord2lsbCBhbHNvIGJlIG5lY2Vzc2Fy
eSB0byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUK
K2tleSBkYXRhYmFzZS4KKwogQG5vZGUgUGxhdGZvcm0gbGltaXRhdGlvbnMKIEBjaGFwdGVyIFBs
YXRmb3JtIGxpbWl0YXRpb25zCiAKLS0gCjIuNDMuNQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
