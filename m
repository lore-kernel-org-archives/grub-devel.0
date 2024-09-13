Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57D12FA3746
	for <grub-devel@archiver.kernel.org>; Fri, 13 Sep 2024 11:19:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sp4K8-0007v6-S6; Fri, 13 Sep 2024 07:18:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sp4K6-0007uP-56
 for grub-devel@gnu.org; Fri, 13 Sep 2024 07:18:46 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sp4K3-0001f7-Ru
 for grub-devel@gnu.org; Fri, 13 Sep 2024 07:18:45 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48D95IAB023704;
 Fri, 13 Sep 2024 11:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:content-transfer-encoding
 :mime-version; s=pp1; bh=5Epi1kAmTv4LISQ/I4uCKT6tYIEE1MRMHyAc0Oj
 wdcQ=; b=G2jQKgR1L6+kFYMmsx4kDsjHfpjhwGdptgUCE4pzghOuFaLHB0G3TGR
 BRxKQRFGX+ANfxBOrDbiEKcxvr7SkMzPi/e0e1TGNHOZ7PBBAn71ijL/8Fu9BCpf
 D7DlgVgqrXBGgCZ+gZ3XTYFcIHO8xBpuUYsKb/xxeMbFe8LtGLmOtBp3uYqoT2g0
 2GRNMAOd/2tCP2bmQKEdEQ7gXuBP6UwmgYeNuXTbQG5r4udkPzuk9V2ZkGObf4v/
 fvcJmjr6Su/gRJqgCdbkKQyeBElcYymCeOwMzhiPbnJaj6lisRxNnAa5odGuHnsf
 neHEIBz3Xis6oXiSpiUdP3Zak0VqTqg==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gebashfm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:37 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48DBIaE4002470;
 Fri, 13 Sep 2024 11:18:36 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gebashfd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:36 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48D9KEbN010757;
 Fri, 13 Sep 2024 11:18:35 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 41kmb71cfb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:35 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48DBIThY14680492
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Sep 2024 11:18:29 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 98F5220043;
 Fri, 13 Sep 2024 11:18:29 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C205420040;
 Fri, 13 Sep 2024 11:18:26 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.67.105])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 13 Sep 2024 11:18:26 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org, maroon@lists.linux.ibm.com
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, ltcgcw@linux.vnet.ibm.com,
 stefanb@linux.ibm.com, rnsastry@linux.ibm.com
Subject: [PATCH V3 INTERNAL 0/2] Secure Boot Advanced Targeting (SBAT) support
 on powerpc
Date: Fri, 13 Sep 2024 16:48:21 +0530
Message-ID: <20240913111823.3053587-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 5kjUERUq63Ka4n30gpzd18AeGVik-G-i
X-Proofpoint-GUID: FEbjR6oJPYt6xG-dVBFlvzIGawEvmE5k
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-13_09,2024-09-13_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 mlxscore=0 mlxlogscore=999 impostorscore=0 clxscore=1011 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2408220000
 definitions=main-2409130076
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
cmVkIGluIHRoZSBuYW1lIGZpZWxkLgogICAgVGhlIHN0cmluZyAic2JhdCIncyBBU0NJSSB2YWx1
ZXMsIDB4NDE1MzY5NjcsIHNob3VsZCBiZSBlbnRlcmVkIGluIHRoZSB0eXBlIGZpZWxkLgoKIDIp
IFBhdGNoIDI6IGFkZGluZyBzYmF0IG1ldGFkYXRhIGludG8gc2JhdCBFTEYgTm90ZQogICAgCiAg
ICBUaGUgU0JBVCBtZXRhZGF0YSwgd2hpY2ggaXMgcmVhZCBmcm9tIC5jc3YgZmlsZSBhbmQgdHJh
bnNmb3JtZWQgaW50byBhbiBFTEYgCiAgICBub3RlLGlzIG1hZGUgaW50byBhbiBpbWFnZSB1c2lu
ZyB0aGUgLXMgb3B0aW9uLgoKCihUaGUgcmVzdCBvZiB0aGlzIGNvdmVyIGxldHRlciBjb25jZXJu
cyB0ZXN0aW5nIHRoZSBlbnRpcmUgZW5kLXRvLWVuZCBzZXR1cCAtIFNCQVQuKQoKWW91IGNhbiBl
eHBlcmllbWVudCB3aXRoIHRoaXMgdXNpbmcgZW50aXJlbHkgZnJlZSBzb2Z0d2FyZS4KCllvdSBu
ZWVkIHRoZSBmb2xsb3dpbmcgdHJlZXM6CgpodHRwczovL2dpdGh1Yi5jb20vU3VkaGFrYXJLdXBw
dXNhbXkxL3FlbXUgYnJhbmNoIHNiYXQKaHR0cHM6Ly9naXRodWIuY29tL1N1ZGhha2FyS3VwcHVz
YW15MS9TTE9GIGJyYW5jaCBzYmF0Cmh0dHBzOi8vZ2l0aHViLmNvbS9TdWRoYWthckt1cHB1c2Ft
eTEvZ3J1YiBicmFuY2ggc2JhdAoKWW91IGFsc28gbmVlZDoKIC0gdGhlIFNCQVQgbWV0YWRhdGEg
KC5jc3YgZmlsZSkKIC0gdGhlIFNCQVQgVmFyaWFibGUgKC5jc3YgZmlsZSkKQm90aCBzaG91bGQg
Zm9sbG93ZWQgdGhlIFNCQVQgc3BlY2lmaWNhdGlvbiAKKGh0dHBzOi8vZ2l0aHViLmNvbS9yaGJv
b3Qvc2hpbS9ibG9iL21haW4vU0JBVC5tZCkKCkV4YW1wbGU6IGh0dHBzOi8vZ2l0aHViLmNvbS9T
dWRoYWthckt1cHB1c2FteTEvdGVzdGluZy9zYmF0CiAgIAogICBzYmF0X21ldGFkYXRhLmNzdgog
ICBzYmF0X3Zhci5jc3YgCgpMYXN0bHkgeW91IHdpbGwgbmVlZCBhIHdvcmtpbmcgYSBwcGM2NChs
ZSkgdm0uCgpzYW1wbGUgdm06IGh0dHBzOi8vZ2l0aHViLmNvbS9TdWRoYWthckt1cHB1c2FteTEv
dGVzdGluZy92bQoKICAgcHNlcmllcy11YnVudHUtMjAuMDQuNi5xY293MgoKVGhlbjoKCiAtIGJ1
aWxkIHFlbXUgKC4vY29uZmlndXJlIC0tdGFyZ2V0LWxpc3Q9cHBjNjQtc29mdG1tdSAmJiBtYWtl
KS4KICAgWW91IG5lZWQgcWVtdS1zeXN0ZW0tcHBjNjQuCgogLSB1c2UgeHhkIChleDogeHhkIC1p
IHNiYXRfdmFyLmNzdiBzYmF0X3Zhci5oKSB0byBjb252ZXJ0IHRoZSBTQkFUIFZhcmlhYmxlCiAg
IGZvciB2ZXJpZnlpbmcgZ3J1YiBpbnRvIGEgaGVhZGVyIGZpbGUsIGFuZCBjb3B5IGl0IGluIHRv
IFNMT0YvbGliL2xpYmNyeXB0by9zYmF0X3Zhci5oLgogICBJdCBtdXN0IGNyZWF0ZSB2YXJpYWJs
ZXMgc2JhdF92YXJfY3N2IGFuZCBzYmF0X3Zhcl9jc3ZfbGVuLgoKIC0gYnVpbGQgU0xPRiBmb3Ig
cWVtdSAobWFrZSBxZW11KQoKIC0gdmVyaWZ5IHRoYXQgeW91IGNhbiBib290IHlvdXIgVk0gd2l0
aCBuZXcgU0xPRiBhbmQgc3RvY2sgZ3J1Yi4KCiAgIFRvIGJvb3Qgd2l0aCBuZXcgU0xPRiwgcGFz
cyAtYmlvcyAuL1NMT0YvYm9vdF9yb20uYmluIC4gSXQgc2hvdWxkCiAgIGJvb3Qgd2l0aCBuZXcg
c2xvZiBpbiBzZWN1cmUgYm9vdCBtb2RlLgoKICAgc3VkbyAuL2J1aWxkL3FlbXUtc3lzdGVtLXBw
YzY0IC1tIDgxOTIgLU0gcHNlcmllcy0yLjEyLGFjY2VsPWt2bSxjYXAtYWlsLW1vZGUtMz1vZmYs
c2VjdXJlLWJvb3Q9b24gLW5vZ3JhcGhpYyAtdmdhIG5vbmUgCiAgIC1zbXAgNCAtaGRkIHBzZXJp
ZXMtdWJ1bnR1LTIwLjA0LjYucWNvdzIgLWJpb3MgLi9ib290X3JvbS5iaW4KCiAtIEJ1aWxkIGdy
dWIgaW4geW91ciBWTS4KCiAtIEJ1aWxkIHRoZSBTQkFUIG1ldGFkYXRhIGludG8gZ3J1Yi5UaGUg
Zm9sbG93aW5nIGluY2FudGF0aW9uIHNob3VsZCBnaXZlIHlvdSAKICAgYSB3b3JraW5nIGJ1dCBu
b24tcG9ydGFibGUgZ3J1YiwgYXNzdW1pbmcgeW91IGhhdmUgZ3J1YiBpbnN0YWxsZWQgb24gL2Rl
di9zZGEyOgoKICAgR1JVQl9NT0RVTEVTPSJhbGxfdmlkZW8gYm9vdCBidHJmcyBjYXQgY29uZmln
ZmlsZSBlY2hvIGV4dDIgZmF0IGZvbnQgZ2Z4bWVudSAKICAgZ2Z4dGVybSBnemlvIGhhbHQgaGZz
cGx1cyBodHRwIGlzbzk2NjAganBlZyBsb2FkZW52IGxvb3BiYWNrIGxpbnV4IGx2bSBtZHJhaWQw
OSAKICAgbWRyYWlkMXggbWluaWNtZCBuZXQgbm9ybWFsIHBhcnRfYXBwbGUgcGFydF9tc2RvcyBw
YXJ0X2dwdCBwYXNzd29yZF9wYmtkZjIgcG5nIAogICByZWJvb3QgcmVnZXhwIHNlYXJjaCBzZWFy
Y2hfZnNfdXVpZCBzZWFyY2hfZnNfZmlsZSBzZWFyY2hfbGFiZWwgc2VyaWFsIHNsZWVwIAogICBz
eXNsaW51eGNmZyB0ZXN0IHRmdHAgdmlkZW8geGZzIgoKICAgc3VkbyAuL2dydWItaW5zdGFsbCAt
LW1vZHVsZXMgIiRHUlVCX01PRFVMRVMiIC1kIC4vZ3J1Yi1jb3JlLyAtdiAiL2Rldi9zZGEyIiAK
ICAgLS1zYmF0PS4vc2JhdF9tZXRhZGF0YS5jc3YKCiAgIGRkIGlmPS9ib290L2dydWIvcG93ZXJw
Yy1pZWVlMTI3NS9jb3JlLmVsZiBvZj0vZGV2L3NkYTIKClN1ZGhha2FyIEt1cHB1c2FteSAoMik6
CiAgbWtpbWFnZTogY3JlYXRlIG5ldyBFTEYgTm90ZSBmb3IgU0JBVAogIG1raW1hZ2U6IGFkZGlu
ZyBzYmF0IG1ldGFkYXRhIGludG8gc2JhdCBFTEYgTm90ZSBvbiBwb3dlcnBjCgogaW5jbHVkZS9n
cnViL3V0aWwvbWtpbWFnZS5oIHwgIDQgKy0tCiB1dGlsL2dydWItbWtpbWFnZXh4LmMgICAgICAg
fCA1MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tCiB1dGlsL21raW1hZ2Uu
YyAgICAgICAgICAgICAgfCAxNyArKysrKysrKysrLS0tCiAzIGZpbGVzIGNoYW5nZWQsIDY0IGlu
c2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgotLSAKMi40My41CgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
