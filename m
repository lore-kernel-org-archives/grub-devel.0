Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F3FBD59D7F
	for <grub-devel@archiver.kernel.org>; Mon, 25 Nov 2024 22:42:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFhmE-0002vo-R3; Mon, 25 Nov 2024 17:41:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmD-0002vN-0D
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:53 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmB-0004hg-Fw
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:52 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4APKwmoX026549;
 Mon, 25 Nov 2024 22:41:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=3muAJsHQBIO8spNi+XOxa8sz5ApaBW1w3+tQ5u1Zm
 68=; b=nxq589ddyifQp7PTxQsRddP+dITzgteOQj7kUzjIVsXKnh68uBWWg/a6O
 Fs2aWGx36eiLgnkoXS+6lpfrd7nNm4X8bPoNQs4hIj1tYRIIyGkgWn36ZrPkU7h7
 fp8XhLwIQNCDzpMMRJfE6zkoAvunaBQKxoQvs9WRg9QeKOVcJ+ykZTL2i1+86Yby
 x608nsSLdLz1krm/8oBLJ86CFPNCnG3BAefZ5NgyWB83wL2wOOBWV9GzHw1W/8YV
 iJL2pMqNPwPAOjOKM00ClcLtDrp3deP6DBsgxuJot+B5DWamdTexXwIz8kLIc1dh
 njQ/1Sn59kHEZFsoWqMvgECRwvaPA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4350rhgbnk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:49 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4APMX7bS024887;
 Mon, 25 Nov 2024 22:41:49 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 433tvk3hyc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:49 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4APMfl2J56295842
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Nov 2024 22:41:48 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CB0DB5805C;
 Mon, 25 Nov 2024 22:41:47 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 32AD058059;
 Mon, 25 Nov 2024 22:41:47 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Nov 2024 22:41:47 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 0/5] Enable Automatic Disk Unlock with TPM2 on ieee1275
Date: Mon, 25 Nov 2024 17:41:37 -0500
Message-ID: <20241125224142.1531174-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: TnqEMF-doxZXy_Rz8Sq3Rl45XzNcGpwj
X-Proofpoint-ORIG-GUID: TnqEMF-doxZXy_Rz8Sq3Rl45XzNcGpwj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0
 priorityscore=1501 lowpriorityscore=0 mlxlogscore=851 bulkscore=0
 spamscore=0 impostorscore=0 mlxscore=0 suspectscore=0 malwarescore=0
 adultscore=0 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411250187
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.93, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBlbmFibGVzIHRoZSAnQXV0b21hdGljIERpc2sgVW5sb2Nr
IHdpdGggVFBNMicKc3VwcG9ydCBmb3IgaWVlZTEyNzUgUG93ZXJQQyBwbGF0Zm9ybXMuIEl0IGFk
ZHMgYSBUQ0cyIGRyaXZlciBmb3IgdGhpcwpwbGF0Zm9ybSwgd2hpY2ggaGFzIHRoZSBzYW1lIEFQ
SSBhcyB0aGUgb25lIGZvciBFRkkuIEZ1cnRoZXIsIGl0IGFkanVzdHMKdGhlIGRlZmluaXRpb24g
b2YgVFBNIDIgcmVsYXRlZCBiaXQgZmllbGRzIGZvciBiaWcgZW5kaWFuIHRhcmdldHMuCgpSZWdh
cmRzLAogICBTdGVmYW4KCnYyOgogLSBBcHBsaWVkIEdhcnkncyBSLWIgdGFnIHRvIDEvNQogLSBT
cGxpdCB2MSAyLzIgaW50byA0IHBhdGNoZXMKIC0gUmVmYWN0b3Jpbmcgb2YgZ3J1Yl9pZWVlMTI3
NV90cG1faW5pdCAKClN0ZWZhbiBCZXJnZXIgKDUpOgogIHRzczI6IEFkanVzdCBiaXQgZmllbGRz
IGZvciBiaWcgZW5kaWFuIHRhcmdldHMKICBpZWVlMTI3NS9pYm12dHBtOiBNb3ZlIGluaXRpYWxp
emF0b24gZnVuY3Rpb25zIHRvIFRDRzIgZHJpdmVyCiAgaWVlZTEyNzUvdGNnMjogUmVmYWN0b3Ig
Z3J1Yl9pZWVlMTI3NV90cG1faW5pdAogIGllZWUxMjc1L3RjZzI6IEFkZCBUQ0cyIGRyaXZlciBm
b3IgaWVlZTEyNzUgUG93ZXJQQyBmaXJtd2FyZQogIHRwbTJfa2V5X3Byb3RlY3RvcjogRW5hYmxl
IGJ1aWxkIGZvciBwb3dlcnBjX2llZWUxMjc1CgogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVm
ICAgICAgICAgICB8ICAgMyArCiBncnViLWNvcmUvY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5j
IHwgIDQ2ICstLS0tLS0tCiBncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYyAgICAgICAgIHwg
MTU2ICsrKysrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUvbGliL3RzczIvdHNzMl9z
dHJ1Y3RzLmggICAgIHwgIDM4ICsrKysrKysKIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0uaCAg
ICAgICAgICAgfCAgMzIgKysrKysrCiA1IGZpbGVzIGNoYW5nZWQsIDIzMyBpbnNlcnRpb25zKCsp
LCA0MiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2llZWUx
Mjc1L3RjZzIuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0u
aAoKLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
