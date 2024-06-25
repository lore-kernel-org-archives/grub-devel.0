Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D046C2BBCA
	for <grub-devel@archiver.kernel.org>; Tue, 25 Jun 2024 22:40:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMEmX-0007P2-Mf; Tue, 25 Jun 2024 18:37:00 -0400
Received: from eggs.gnu.org ([209.51.188.92])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sMEmJ-0007Lc-CE
 for grub-devel@gnu.org; Tue, 25 Jun 2024 18:36:45 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sMElJ-0001OL-T8
 for grub-devel@gnu.org; Tue, 25 Jun 2024 18:36:24 -0400
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45PKwYoG013559;
 Tue, 25 Jun 2024 21:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:content-transfer-encoding
 :mime-version; s=pp1; bh=c9iQcBhiWY9jL+PN0yRe59v/F2rf1t/8QiYOSfK
 rx+c=; b=i/jcnvbNMjUPSBsCZYCsHJ9AJTxN8Lzp7BgZQbkC4AeGp4kW99rRYgE
 GkvtNzsypZmAOp/qb77On7fNsn4f5hHsiS9scd4wl/VcectcyKCs+qk8HtzbhB4C
 aQ+duSkm3XIFXqtTzn7TG8TD1jhhIp4zrqD6wD8bxsbRn6K30sZfM2SvEkNT1UQy
 ZUOFsSRZkYVKanFL5qmJBMOH+WLHqXpWklqON/8NXjFtL6Y1pYy2Krj8/Et04+aM
 9kC3OloM6TMkQ0EHJGI5l+sgPsrNJ34xTNfLoImUz2IZ0Ol+PI7uDHyneYXWUE+8
 +Ec2ksbk73gEdltgfi8oGbZ0SfrvQ/w==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4005d6g0r7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:52 +0000 (GMT)
Received: from m0353728.ppops.net (m0353728.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 45PL6qhe026025;
 Tue, 25 Jun 2024 21:06:52 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4005d6g0r3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 45PIGZFW019672; Tue, 25 Jun 2024 21:06:50 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3yx9xq0p4c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:50 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 45PL6kUr51708356
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Jun 2024 21:06:48 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C435820043;
 Tue, 25 Jun 2024 21:06:46 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F1BD620040;
 Tue, 25 Jun 2024 21:06:44 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.126.222])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 25 Jun 2024 21:06:44 +0000 (GMT)
To: grub-devel@gnu.org
Subject: [PATCH v2 0/2] Secure Boot Advanced Targeting (SBAT) support on
 powerpc
Date: Wed, 26 Jun 2024 02:36:32 +0530
Message-Id: <20240625210634.563653-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 8Hl8uHspWrGoL2Vg3NuqV476N8KhGepn
X-Proofpoint-ORIG-GUID: TDJpcTfBtkZWUBM_wVKSPdWqwIp0niQg
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-25_15,2024-06-25_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 mlxscore=0 clxscore=1015 malwarescore=0
 phishscore=0 mlxlogscore=999 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2406140001 definitions=main-2406250155
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, T_SPF_HELO_TEMPERROR=0.01,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
 mate.kukri@canonical.com, pjones@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gcG93ZXJwYywgIFBFIGZvcm1hdCBCaW5hcnkgYXJlIG5vdCBzdXBwb3J0ZWQgYW5kIGNhbid0
IHVzZSBzaGltIChodHRwczovL2dpdGh1Yi5jb20vcmhib290L3NoaW0vYmxvYi9tYWluL1NCQVQu
bWQpLgpIb3dldmVyLCBFTEYgYmluYXJ5IGFyZSBzdXBwb3J0ZWQuIFNvLCB3ZSBjcmVhdGVkIG5l
dyBFTEYgbm90ZSBmb3IgU0JBVCBpbiBFTEYgYmluYXJ5IHdoaWNoIHN0b3JlIHRoZSBTQkFUIGRh
dGEgYW5kClNCQVQgdmVyaWZpZXIgd2lsbCBiZSB0aGVyZSBpbiBmaXJtd2FyZSB0byByZWFkIFNC
QVQgZGF0YSBmcm9tIEVMRiBub3RlIGFuZCB2YWxpZGF0ZSBpdC4KCnRoaXMgcGF0Y2ggc2VyaWVz
IGNvbnNpc3RzIG9mIDIgcGFydHM6CgogMSkgUGF0Y2ggMTogY3JlYXRlIG5ldyBFTEYgTm90ZSBm
b3IgU0JBVAogICAgCiAgICBJbiBvcmRlciB0byBzdG9yZSB0aGUgU0JBVCBkYXRhLCB3ZSBjcmVh
dGUgYSBuZXcgRUxGIG5vdGUuIFRoZSBzdHJpbmcgIlNlY3VyZS1Cb290LUFkdmFuY2VkLVRhcmdl
dGluZyIsCiAgICB6ZXJvLXBhZGRlZCB0byA0IGJ5dGUgYWxpZ25tZW50LCBzaGFsbCBiZSBlbnRl
cmVkIGluIHRoZSBuYW1lIGZpZWxkLiBUaGUgc3RyaW5nICJzYmF0IidzIEFTQ0lJIHZhbHVlcywK
ICAgIDB4NDE1MzY5NjcsIHNob3VsZCBiZSBlbnRlcmVkIGluIHRoZSB0eXBlIGZpZWxkLgoKIDIp
IFBhdGNoIDI6IGFkZGluZyBzYmF0IG1ldGFkYXRhIGludG8gc2JhdCBFTEYgTm90ZQogICAgCiAg
ICBUaGUgU0JBVCBtZXRhZGF0YSwgd2hpY2ggaXMgcmVhZCBmcm9tIC5jc3YgZmlsZSBhbmQgdHJh
bnNmb3JtZWQgaW50byBhbiBFTEYgbm90ZSwKICAgIGlzIG1hZGUgaW50byBhbiBpbWFnZSB1c2lu
ZyB0aGUgLXMgb3B0aW9uLgoKCihUaGUgcmVzdCBvZiB0aGlzIGNvdmVyIGxldHRlciBjb25jZXJu
cyB0ZXN0aW5nIHRoZSBlbnRpcmUgZW5kLXRvLWVuZApzZXR1cCAtIFNCQVQuKQoKWW91IGNhbiBl
eHBlcmllbWVudCB3aXRoIHRoaXMgdXNpbmcgZW50aXJlbHkgZnJlZSBzb2Z0d2FyZS4KCllvdSBu
ZWVkIHRoZSBmb2xsb3dpbmcgdHJlZXM6CgpodHRwczovL2dpdGh1Yi5jb20vU3VkaGFrYXJLdXBw
dXNhbXkxL3FlbXUgYnJhbmNoIHNiYXQKaHR0cHM6Ly9naXRodWIuY29tL1N1ZGhha2FyS3VwcHVz
YW15MS9TTE9GIGJyYW5jaCBzYmF0Cmh0dHBzOi8vZ2l0aHViLmNvbS9TdWRoYWthckt1cHB1c2Ft
eTEvZ3J1YiBicmFuY2ggc2JhdAoKWW91IGFsc28gbmVlZDoKIC0gdGhlIFNCQVQgbWV0YWRhdGEg
KC5jc3YgZmlsZSkKIC0gdGhlIFNCQVQgVmFyaWFibGUgKC5jc3YgZmlsZSkKQm90aCBzaG91bGQg
Zm9sbG93ZWQgdGhlIFNCQVQgc3BlY2lmaWNhdGlvbiAoaHR0cHM6Ly9naXRodWIuY29tL3JoYm9v
dC9zaGltL2Jsb2IvbWFpbi9TQkFULm1kKQoKRXhhbXBsZTogaHR0cHM6Ly9naXRodWIuY29tL1N1
ZGhha2FyS3VwcHVzYW15MS90ZXN0aW5nL3NiYXQKICAgCiAgIHNiYXRfbWV0YWRhdGEuY3N2CiAg
IHNiYXRfdmFyLmNzdiAKCkxhc3RseSB5b3Ugd2lsbCBuZWVkIGEgd29ya2luZyBhIHBwYzY0KGxl
KSB2bS4KCnNhbXBsZSB2bTogaHR0cHM6Ly9naXRodWIuY29tL1N1ZGhha2FyS3VwcHVzYW15MS90
ZXN0aW5nL3ZtCgogICBwc2VyaWVzLXVidW50dS0yMC4wNC42LnFjb3cyCgpUaGVuOgoKIC0gYnVp
bGQgcWVtdSAoLi9jb25maWd1cmUgLS10YXJnZXQtbGlzdD1wcGM2NC1zb2Z0bW11ICYmIG1ha2Up
LiBZb3UgbmVlZCBxZW11LXN5c3RlbS1wcGM2NC4KCiAtIHVzZSB4eGQgKGV4OiB4eGQgLWkgc2Jh
dF92YXIuY3N2IHNiYXRfdmFyLmgpIHRvIGNvbnZlcnQgdGhlIFNCQVQgVmFyaWFibGUgZm9yIHZl
cmlmeWluZyBncnViIGludG8gYSBoZWFkZXIKICAgZmlsZSwgYW5kIGNvcHkgaXQgaW4gdG8gU0xP
Ri9saWIvbGliY3J5cHRvL3NiYXRfdmFyLmguIEl0IG11c3QKICAgY3JlYXRlIHZhcmlhYmxlcyBz
YmF0X3Zhcl9jc3YgYW5kIHNiYXRfdmFyX2Nzdl9sZW4uCgogLSBidWlsZCBTTE9GIGZvciBxZW11
IChtYWtlIHFlbXUpCgogLSB2ZXJpZnkgdGhhdCB5b3UgY2FuIGJvb3QgeW91ciBWTSB3aXRoIG5l
dyBTTE9GIGFuZCBzdG9jayBncnViLgoKICAgVG8gYm9vdCB3aXRoIG5ldyBTTE9GLCBwYXNzIC1i
aW9zIC4vU0xPRi9ib290X3JvbS5iaW4gLiBJdCBzaG91bGQKICAgYm9vdCB3aXRoIG5ldyBzbG9m
IGluIHNlY3VyZSBib290IG1vZGUuCgogICBzdWRvIC4vYnVpbGQvcWVtdS1zeXN0ZW0tcHBjNjQg
LW0gODE5MiAtTSBwc2VyaWVzLTIuMTIsYWNjZWw9a3ZtLGNhcC1haWwtbW9kZS0zPW9mZixzZWN1
cmUtYm9vdD1vbiAtbm9ncmFwaGljIC12Z2Egbm9uZSAtc21wIDQgLWhkZCBwc2VyaWVzLXVidW50
dS0yMC4wNC42LnFjb3cyIC1iaW9zIC4vYm9vdF9yb20uYmluCgogLSBCdWlsZCBncnViIGluIHlv
dXIgVk0uCgogLSBCdWlsZCB0aGUgU0JBVCBtZXRhZGF0YSBpbnRvIGdydWIuVGhlIGZvbGxvd2lu
ZyBpbmNhbnRhdGlvbiBzaG91bGQgZ2l2ZSB5b3UgYSB3b3JraW5nIGJ1dAogICBub24tcG9ydGFi
bGUgZ3J1YiwgYXNzdW1pbmcgeW91IGhhdmUgZ3J1YiBpbnN0YWxsZWQgb24gL2Rldi9zZGEyOgoK
ICAgR1JVQl9NT0RVTEVTPSJhbGxfdmlkZW8gYm9vdCBidHJmcyBjYXQgY29uZmlnZmlsZSBlY2hv
IGV4dDIgZmF0IGZvbnQgZ2Z4bWVudSBnZnh0ZXJtIGd6aW8gaGFsdCBoZnNwbHVzIGh0dHAgaXNv
OTY2MCBqcGVnIGxvYWRlbnYgbG9vcGJhY2sgbGludXggbHZtIG1kcmFpZDA5IG1kcmFpZDF4IG1p
bmljbWQgbmV0IG5vcm1hbCBwYXJ0X2FwcGxlIHBhcnRfbXNkb3MgcGFydF9ncHQgcGFzc3dvcmRf
cGJrZGYyIHBuZyByZWJvb3QgcmVnZXhwIHNlYXJjaCBzZWFyY2hfZnNfdXVpZCBzZWFyY2hfZnNf
ZmlsZSBzZWFyY2hfbGFiZWwgc2VyaWFsIHNsZWVwIHN5c2xpbnV4Y2ZnIHRlc3QgdGZ0cCB2aWRl
byB4ZnMiCgogICBzdWRvIC4vZ3J1Yi1pbnN0YWxsIC0tbW9kdWxlcyAiJEdSVUJfTU9EVUxFUyIg
LWQgLi9ncnViLWNvcmUvIC12ICIvZGV2L3NkYTIiIC0tc2JhdD0uL3NiYXRfbWV0YWRhdGEuY3N2
CiAgIGRkIGlmPS9ib290L2dydWIvcG93ZXJwYy1pZWVlMTI3NS9jb3JlLmVsZiBvZj0vZGV2L3Nk
YTIKClN1ZGhha2FyIEt1cHB1c2FteSAoMik6CiAgbWtpbWFnZTogY3JlYXRlIG5ldyBFTEYgTm90
ZSBmb3IgU0JBVAogIG1raW1hZ2U6IGFkZGluZyBzYmF0IG1ldGFkYXRhIGludG8gc2JhdCBFTEYg
Tm90ZSBvbiBwb3dlcnBjCgoKIGluY2x1ZGUvZ3J1Yi91dGlsL21raW1hZ2UuaCB8ICA0ICstLQog
dXRpbC9ncnViLW1raW1hZ2V4eC5jICAgICAgIHwgNTEgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKystLQogdXRpbC9ta2ltYWdlLmMgICAgICAgICAgICAgIHwgMTcgKysrKysrKysr
Ky0tLQogMyBmaWxlcyBjaGFuZ2VkLCA2NCBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoK
LS0gCjIuMzkuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
