Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C493CF5366
	for <grub-devel@archiver.kernel.org>; Wed, 23 Oct 2024 12:25:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3aQE-0003RZ-D4; Wed, 23 Oct 2024 08:25:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1t3aQ3-0003Qb-1R
 for grub-devel@gnu.org; Wed, 23 Oct 2024 08:24:55 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1t3aPy-0002Jv-7S
 for grub-devel@gnu.org; Wed, 23 Oct 2024 08:24:54 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49N0N360016552;
 Wed, 23 Oct 2024 12:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=60UOPHQ7kwE4eEuyYUhO2YIPTXcKfyGPU2pjxVHLP
 b0=; b=aPbrUm3h+y+LgwC7/ICmhru4s9dhooB+NbYrqlQRbG8T1UjVVieML8ONd
 ecmui6IW/v+dCDs1JzRuZR8rxuLoHSScACZoTifL71k7b7dfqBd7nYY5ICfpHNjC
 yAKP8Ve3UsXPFnaSxXDTXG7Rx1LxMqJPC8aE6I2DyUBXbiogWpB05SFVgR+7mtpW
 ScqOtOdh8UfS0zMMqRiKLhlffdDlHC+b5sjBN7cVmcxkx+Gz0FDrkpL6wPJIuNNS
 fnRNRt7yMmsD6lXZaVrpfR8brE4VFuaDiUiwJ/HfSRXvuSxF4IoBnMQPD8m4gWVv
 BV0KOqJ8zsiSEEItQNAuBX9/CDCrA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42emafu00s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Oct 2024 12:24:43 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 49NBWKAw014565;
 Wed, 23 Oct 2024 12:24:42 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42emk7tspe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Oct 2024 12:24:42 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 49NCOesL56164862
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Oct 2024 12:24:40 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EE27320040;
 Wed, 23 Oct 2024 12:24:39 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4AA6A20043;
 Wed, 23 Oct 2024 12:24:38 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.50.106])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Oct 2024 12:24:38 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v4 0/2] Secure Boot Advanced Targeting (SBAT) support on
 powerpc
Date: Wed, 23 Oct 2024 17:54:31 +0530
Message-ID: <20241023122433.1442948-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: j__GeXv3iy_u9qAHHHzWCU_O75Z8LEcz
X-Proofpoint-ORIG-GUID: j__GeXv3iy_u9qAHHHzWCU_O75Z8LEcz
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 mlxscore=0 malwarescore=0 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 mlxlogscore=999 suspectscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2410230072
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SW4gcG93ZXJwYywgUEUgZm9ybWF0IEJpbmFyeSBhcmUgbm90IHN1cHBvcnRlZCBhbmQgY2FuJ3Qg
dXNlIHNoaW0gKGh0dHBzOi8vZ2l0aHViLmNvbS9yaGJvb3Qvc2hpbS9ibG9iL21haW4vU0JBVC5t
ZCkuCkhvd2V2ZXIsIEVMRiBiaW5hcnkgYXJlIHN1cHBvcnRlZC4gU28sIHdlIGNyZWF0ZWQgbmV3
IEVMRiBub3RlIGZvciBTQkFUIGluIEVMRiBiaW5hcnkgd2hpY2ggc3RvcmUgdGhlIFNCQVQgZGF0
YSBhbmQKU0JBVCB2ZXJpZmllciB3aWxsIGJlIHRoZXJlIGluIGZpcm13YXJlIHRvIHJlYWQgU0JB
VCBkYXRhIGZyb20gRUxGIG5vdGUgYW5kIHZhbGlkYXRlIGl0LgoKdGhpcyBwYXRjaCBzZXJpZXMg
Y29uc2lzdHMgb2YgMiBwYXJ0czoKCiAxKSBQYXRjaCAxOiBjcmVhdGUgbmV3IEVMRiBOb3RlIGZv
ciBTQkFUCiAgICAKICAgIEluIG9yZGVyIHRvIHN0b3JlIHRoZSBTQkFUIGRhdGEsIHdlIGNyZWF0
ZSBhIG5ldyBFTEYgbm90ZS4gVGhlIHN0cmluZyAiLnNiYXQiLAogICAgemVyby1wYWRkZWQgdG8g
NCBieXRlIGFsaWdubWVudCwgc2hhbGwgYmUgZW50ZXJlZCBpbiB0aGUgbmFtZSBmaWVsZC4KICAg
IFRoZSBzdHJpbmcgIlNCQVQiJ3MgQVNDSUkgdmFsdWVzLCAweDUzNDI0MTU0LCBzaG91bGQgYmUg
ZW50ZXJlZCBpbiB0aGUgdHlwZSBmaWVsZC4KCiAyKSBQYXRjaCAyOiBhZGRpbmcgc2JhdCBtZXRh
ZGF0YSBpbnRvIHNiYXQgRUxGIE5vdGUKICAgIAogICAgVGhlIFNCQVQgbWV0YWRhdGEsIHdoaWNo
IGlzIHJlYWQgZnJvbSAuY3N2IGZpbGUgYW5kIHRyYW5zZm9ybWVkIGludG8gYW4gRUxGCiAgICBu
b3RlLGlzIG1hZGUgaW50byBhbiBpbWFnZSB1c2luZyB0aGUgLXMgb3B0aW9uLgoKCihUaGUgcmVz
dCBvZiB0aGlzIGNvdmVyIGxldHRlciBjb25jZXJucyB0ZXN0aW5nIHRoZSBlbnRpcmUgZW5kLXRv
LWVuZCBzZXR1cCAtIFNCQVQuKQoKWW91IGNhbiBleHBlcmllbWVudCB3aXRoIHRoaXMgdXNpbmcg
ZW50aXJlbHkgZnJlZSBzb2Z0d2FyZS4KCllvdSBuZWVkIHRoZSBmb2xsb3dpbmcgdHJlZXM6Cgpo
dHRwczovL2dpdGh1Yi5jb20vU3VkaGFrYXJLdXBwdXNhbXkxL3FlbXUgYnJhbmNoIHNiYXQKaHR0
cHM6Ly9naXRodWIuY29tL1N1ZGhha2FyS3VwcHVzYW15MS9TTE9GIGJyYW5jaCBzYmF0Cmh0dHBz
Oi8vZ2l0aHViLmNvbS9TdWRoYWthckt1cHB1c2FteTEvZ3J1YiBicmFuY2ggc2JhdAoKWW91IGFs
c28gbmVlZDoKIC0gdGhlIFNCQVQgbWV0YWRhdGEgKC5jc3YgZmlsZSkKIC0gdGhlIFNCQVQgVmFy
aWFibGUgKC5jc3YgZmlsZSkKQm90aCBzaG91bGQgZm9sbG93ZWQgdGhlIFNCQVQgc3BlY2lmaWNh
dGlvbgooaHR0cHM6Ly9naXRodWIuY29tL3JoYm9vdC9zaGltL2Jsb2IvbWFpbi9TQkFULm1kKQoK
RXhhbXBsZTogaHR0cHM6Ly9naXRodWIuY29tL1N1ZGhha2FyS3VwcHVzYW15MS90ZXN0aW5nL3Ni
YXQKICAgCiAgIHNiYXRfbWV0YWRhdGEuY3N2CiAgIHNiYXRfdmFyLmNzdgoKTGFzdGx5IHlvdSB3
aWxsIG5lZWQgYSB3b3JraW5nIGEgcHBjNjQobGUpIHZtLgoKc2FtcGxlIHZtOiBodHRwczovL2dp
dGh1Yi5jb20vU3VkaGFrYXJLdXBwdXNhbXkxL3Rlc3Rpbmcvdm0KCiAgIHBzZXJpZXMtdWJ1bnR1
LTIwLjA0LjYucWNvdzIKClRoZW46CgogLSBidWlsZCBxZW11ICguL2NvbmZpZ3VyZSAtLXRhcmdl
dC1saXN0PXBwYzY0LXNvZnRtbXUgJiYgbWFrZSkuCiAgIFlvdSBuZWVkIHFlbXUtc3lzdGVtLXBw
YzY0LgoKIC0gdXNlIHh4ZCAoZXg6IHh4ZCAtaSBzYmF0X3Zhci5jc3Ygc2JhdF92YXIuaCkgdG8g
Y29udmVydCB0aGUgU0JBVCBWYXJpYWJsZQogICBmb3IgdmVyaWZ5aW5nIGdydWIgaW50byBhIGhl
YWRlciBmaWxlLCBhbmQgY29weSBpdCBpbiB0byBTTE9GL2xpYi9saWJjcnlwdG8vc2JhdF92YXIu
aC4KICAgSXQgbXVzdCBjcmVhdGUgdmFyaWFibGVzIHNiYXRfdmFyX2NzdiBhbmQgc2JhdF92YXJf
Y3N2X2xlbi4KCiAtIGJ1aWxkIFNMT0YgZm9yIHFlbXUgKG1ha2UgcWVtdSkKCiAtIHZlcmlmeSB0
aGF0IHlvdSBjYW4gYm9vdCB5b3VyIFZNIHdpdGggbmV3IFNMT0YgYW5kIHN0b2NrIGdydWIuCgog
ICBUbyBib290IHdpdGggbmV3IFNMT0YsIHBhc3MgLWJpb3MgLi9TTE9GL2Jvb3Rfcm9tLmJpbiAu
IEl0IHNob3VsZAogICBib290IHdpdGggbmV3IHNsb2YgaW4gc2VjdXJlIGJvb3QgbW9kZS4KCiAg
IHN1ZG8gLi9idWlsZC9xZW11LXN5c3RlbS1wcGM2NCAtbSA4MTkyIC1NIHBzZXJpZXMtMi4xMixh
Y2NlbD1rdm0sY2FwLWFpbC1tb2RlLTM9b2ZmLHNlY3VyZS1ib290PW9uIC1ub2dyYXBoaWMgLXZn
YSBub25lCiAgIC1zbXAgNCAtaGRkIHBzZXJpZXMtdWJ1bnR1LTIwLjA0LjYucWNvdzIgLWJpb3Mg
Li9ib290X3JvbS5iaW4KCiAtIEJ1aWxkIGdydWIgaW4geW91ciBWTS4KCiAtIEJ1aWxkIHRoZSBT
QkFUIG1ldGFkYXRhIGludG8gZ3J1Yi5UaGUgZm9sbG93aW5nIGluY2FudGF0aW9uIHNob3VsZCBn
aXZlIHlvdQogICBhIHdvcmtpbmcgYnV0IG5vbi1wb3J0YWJsZSBncnViLCBhc3N1bWluZyB5b3Ug
aGF2ZSBncnViIGluc3RhbGxlZCBvbiAvZGV2L3NkYTI6CgogICBHUlVCX01PRFVMRVM9ImFsbF92
aWRlbyBib290IGJ0cmZzIGNhdCBjb25maWdmaWxlIGVjaG8gZXh0MiBmYXQgZm9udCBnZnhtZW51
CiAgIGdmeHRlcm0gZ3ppbyBoYWx0IGhmc3BsdXMgaHR0cCBpc285NjYwIGpwZWcgbG9hZGVudiBs
b29wYmFjayBsaW51eCBsdm0gbWRyYWlkMDkKICAgbWRyYWlkMXggbWluaWNtZCBuZXQgbm9ybWFs
IHBhcnRfYXBwbGUgcGFydF9tc2RvcyBwYXJ0X2dwdCBwYXNzd29yZF9wYmtkZjIgcG5nCiAgIHJl
Ym9vdCByZWdleHAgc2VhcmNoIHNlYXJjaF9mc191dWlkIHNlYXJjaF9mc19maWxlIHNlYXJjaF9s
YWJlbCBzZXJpYWwgc2xlZXAKICAgc3lzbGludXhjZmcgdGVzdCB0ZnRwIHZpZGVvIHhmcyIKCiAg
IHN1ZG8gLi9ncnViLWluc3RhbGwgLS1tb2R1bGVzICIkR1JVQl9NT0RVTEVTIiAtZCAuL2dydWIt
Y29yZS8gLXYgIi9kZXYvc2RhMiIKICAgLS1zYmF0PS4vc2JhdF9tZXRhZGF0YS5jc3YKCiAgIGRk
IGlmPS9ib290L2dydWIvcG93ZXJwYy1pZWVlMTI3NS9jb3JlLmVsZiBvZj0vZGV2L3NkYTIKCkRh
bmllbCBBeHRlbnMgYW5kIFN1ZGhha2FyIEt1cHB1c2FteSAoMik6CiAgbWtpbWFnZTogY3JlYXRl
IG5ldyBFTEYgTm90ZSBmb3IgU0JBVAogIG1raW1hZ2U6IGFkZGluZyBzYmF0IG1ldGFkYXRhIGlu
dG8gc2JhdCBFTEYgTm90ZSBvbiBwb3dlcnBjCgogaW5jbHVkZS9ncnViL3V0aWwvbWtpbWFnZS5o
IHwgIDQgKystLQogdXRpbC9ncnViLW1raW1hZ2V4eC5jICAgICAgIHwgNDggKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKystLQogdXRpbC9ta2ltYWdlLmMgICAgICAgICAgICAgIHwg
MTYgKysrKysrKysrLS0tLQogMyBmaWxlcyBjaGFuZ2VkLCA2MCBpbnNlcnRpb25zKCspLCA4IGRl
bGV0aW9ucygtKQoKLS0gCjIuNDMuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
