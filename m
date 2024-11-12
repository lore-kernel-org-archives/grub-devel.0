Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C447DD42BBA
	for <grub-devel@archiver.kernel.org>; Tue, 12 Nov 2024 18:05:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAvGC-0003WY-RX; Tue, 12 Nov 2024 13:05:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tAvG8-0003Se-Ma
 for grub-devel@gnu.org; Tue, 12 Nov 2024 13:05:01 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tAvG7-00014c-5q
 for grub-devel@gnu.org; Tue, 12 Nov 2024 13:05:00 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4ACHnKLP007922;
 Tue, 12 Nov 2024 18:04:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=SkL/N8wXMqXVrVubSPXNjY4X5+VWB8cfGKq7ua3ib
 os=; b=pT3sPib8pz4v2qMRk3VIVcaBbG4TJ6ZTK6P6wxIONWkH3JITalwa6zL3T
 cjz7P1wk/Auq7NfjC9c8Ak8TO2dRckzqyOf3RftPdIaM2BIX0pIbZc2hZTfwYy0a
 vMy9hIFdX7rzvP4tnHnWHQG8OYrFlWZENTbfDu7I11YUjAE2uZN1z6uhVRplM958
 ap6bD5KbfCVUt1EV9GisjHl/Ucdb54IgtllhU8s4SkWY7kjzdYdSBJ+V6jJwqRdD
 6BzsUU6+RkpXw89+gGyjAuA1wGMcgKoKumW/KxDaFUiDZBPs3O5g0XRBRY6WZwuX
 iKwRNkJKt8HYP+tYYaxs+sAPC672g==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42vb6b87bs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Nov 2024 18:04:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4ACI1026004065;
 Tue, 12 Nov 2024 18:04:51 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 42tms14k3a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Nov 2024 18:04:51 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4ACI4ptU58589452
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Nov 2024 18:04:51 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4F8CA5805A;
 Tue, 12 Nov 2024 18:04:51 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EFBC458056;
 Tue, 12 Nov 2024 18:04:50 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 12 Nov 2024 18:04:50 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH 0/2] Enable Automatic Disk Unlock with TPM2 on ieee1275
Date: Tue, 12 Nov 2024 13:04:37 -0500
Message-ID: <20241112180439.758418-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: mDgTZOfGM_-KWfGuhGATZ4SzF5VTtM5h
X-Proofpoint-GUID: mDgTZOfGM_-KWfGuhGATZ4SzF5VTtM5h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0
 clxscore=1011 adultscore=0 priorityscore=1501 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 mlxscore=0 mlxlogscore=741
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411120141
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBlbmFibGVzIHRoZSAnQXV0b21hdGljIERpc2sgVW5sb2Nr
IHdpdGggVFBNMicKc3VwcG9ydCBmb3IgaWVlZTEyNzUgUG93ZXJQQyBwbGF0Zm9ybXMuIEl0IGFk
ZHMgYSBUQ0cyIGRyaXZlciBmb3IgdGhpcwpwbGF0Zm9ybSwgd2hpY2ggaGFzIHRoZSBzYW1lIEFQ
SSBhcyB0aGUgb25lIGZvciBFRkkuIEZ1cnRoZXIsIGl0IGFkanVzdHMKdGhlIGRlZmluaXRpb24g
b2YgVFBNIDIgcmVsYXRlZCBiaXQgZmllbGRzIGZvciBiaWcgZW5kaWFuIHRhcmdldHMuCgpSZWdh
cmRzLAogICBTdGVmYW4KClN0ZWZhbiBCZXJnZXIgKDIpOgogIHRzczI6IEFkanVzdCBiaXQgZmll
bGRzIGZvciBiaWcgZW5kaWFuIHRhcmdldHMKICBpZWVlMTI3NTogQWRkIFRDRzIgZHJpdmVyIGZv
ciBpZWVlMTI3NSBQb3dlclBDIGZpcm13YXJlCgogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVm
ICAgICAgICAgICB8ICAgMyArCiBncnViLWNvcmUvY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5j
IHwgIDQ2ICstLS0tLS0KIGdydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jICAgICAgICAgfCAx
NjcgKysrKysrKysrKysrKysrKysrKysrKysrKysKIGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0
cnVjdHMuaCAgICAgfCAgMzggKysrKysrCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvdHBtLmggICAg
ICAgICAgIHwgIDMxICsrKysrCiA1IGZpbGVzIGNoYW5nZWQsIDI0MyBpbnNlcnRpb25zKCspLCA0
MiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2llZWUxMjc1
L3RjZzIuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0uaAoK
LS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
