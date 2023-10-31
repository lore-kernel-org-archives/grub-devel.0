Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F91FC4167D
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:51:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxst2-00059I-97; Tue, 31 Oct 2023 13:50:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst0-00058u-IW
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:42 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxssy-00026N-G4
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:42 -0400
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHjksL028423; Tue, 31 Oct 2023 17:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=RzAQwWbC1SwAcGJ6gmXd5Pf+v55o/zn+KStZULx1LSU=;
 b=mKggWOuxwetnPD1qFhVEXBJ1EGpGiAxvkhehXhITSZE/LNBKYXKOpP1vBvZHENpzFH2z
 mjfj5il+qtlDuDDtZ1P9EdsYBhBupCZ7rr1pBoGeEXWHod7x01RRLiiLWA5JuY9aar8y
 g2TjvW8v5dOxNnA46ZYd9g9sOzpx1gJMwe+5BhsK945ggCGxTJ8yuCEKdrkLd/jX49yi
 1rAASwAJh4dpn3awbPgimy2AcJIUZmbwsFWsAxGuJ2f5bxEO5Ks4NFGM9t8AeYaQNhzw
 CkrPu+ue0dVEhV1EcGMPkCZukU6idykEN0SBbKCNimncoZz4oZNAgO6crgnNb5hAI+2X Og== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u368vr4d2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:37 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHDEn8031499; Tue, 31 Oct 2023 17:50:36 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u1fb21ubg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:36 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHoZNC14025468
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:35 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 63C6358063;
 Tue, 31 Oct 2023 17:50:35 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 26F2858056;
 Tue, 31 Oct 2023 17:50:35 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:35 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH 0/9] ppc64: Restrict memory allocations for kernel and initrd
Date: Tue, 31 Oct 2023 13:50:22 -0400
Message-ID: <20231031175031.370824-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: u0HA2uD23rcis3kjifJ6fPUIK5Hv-Hj3
X-Proofpoint-GUID: u0HA2uD23rcis3kjifJ6fPUIK5Hv-Hj3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0
 impostorscore=0 mlxlogscore=999 spamscore=0 priorityscore=1501 mlxscore=0
 adultscore=0 bulkscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2310240000
 definitions=main-2310310142
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBjb252ZXJ0cyB0aGUgUG93ZXJQQyBpZWVlMTI3NSBtZW1v
cnkgYWxsb2NhdG9yCmZvciBrZXJuZWwgYW5kIGluaXRyZCB0byB1c2UgdGhlIChQb3dlclBDKSBy
ZWdpb25zX2NsYWltIG1lbW9yeSBhbGxvY2F0b3IKdGhhdCB0YWtlcyBpbnRvIGFjY291bnQgbWVt
b3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwKc3VjaCBhcyB0aGUg
Z2FwIGJldHdlZW4gNjQwTUIgYW5kIDc2OE1CIGFzIHdlbGwgYXMgbWVtb3J5IHJlZ2lvbnMgYmV5
b25kCmFuIGFkZHJlc3MgaW4gY2FzZSBhbiBmYWR1bXAgaXMgcHJlc2VudC4gT3RoZXJ3aXNlIHRo
b3NlIHR3byBjb3VsZCBiZQpsb2FkZWQgaW50byByZXN0cmljdGVkIG1lbW9yeSByZWdpb25zIGFu
ZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgpjb3JydXB0aW9uIG9mIHRoZSBmYWR1bXAuCgpJIGFk
anVzdGVkIHRoZSBrZXJuZWwgYW5kIGluaXRyZCBsb2FkIGluIGxvYWRlci9wb3dlcnBjL2llZWUx
Mjc1IHRvIHVzZSB0aGUKbmV3IG1lbW9yeSBhbGxvY2F0b3Igb25seSBvbiBQb3dlclZNIGFuZCBQ
b3dlcktWTSBzaW5jZSB0aGlzIGNvZGUgaXMgc2hhcmVkCndpdGggb3RoZXIgcGxhdGZvcm1zLCBz
dWNoIGFzIG9sZCBQb3dlck1BQ3MuCgpSZWdhcmRzLAogICBTdGVmYW4KCgpTdGVmYW4gQmVyZ2Vy
ICg5KToKICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBJbnRyb2R1Y2UgYSByZXF1ZXN0IGZv
ciByZWdpb25zX2NsYWltCiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogRGVjaWRlIGJ5IHJl
cXVlc3Qgd2hldGhlciB0byBpbml0aWFsaXplCiAgICByZWdpb24KICBrZXJuL2llZWUxMjc1L2lu
aXQ6IHBwYzY0OiBSZXR1cm4gYWxsb2NhdGVkIGFkZHJlc3MgYW5kIGxlbiB1c2luZwogICAgY29u
dGV4dAogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IENoZWNrIGVhcmx5IGZvciBzdWZmaWNp
ZW50bHkgbGFyZ2UgY2h1bmsKICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBBZGQgc3VwcG9y
dCBmb3IgYWxpZ25tZW50IHJlcXVpcmVtZW50cwogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6
IEltcGxlbWVudCBhbGxvY19tZW1fcmVzdHJpY3RlZAogIGtlcm4vaWVlZTEyNzUvY21haW46IHBw
YzY0OiBJbnRyb2R1Y2UgZmxhZ3MgdG8gaWRlbnRpZnkgUG93ZXIgVk0gYW5kCiAgICBLVk0KICBs
b2FkZXIvcG93ZXJwYy9pZWVlMTI3NTogVXNlIG5ldyBhbGxvY2F0aW9uIGZ1bmN0aW9uIGZvciBr
ZXJuZWwgYW5kCiAgICBpbml0cmQKICBrZXJuL2llZWUxMjc1L2llZWUxMjc1LmM6IGRlYnVnOiBE
aXNwbGF5IHN1Y2Nlc3NmdWwgbWVtb3J5IGNsYWltcwoKIGdydWItY29yZS9NYWtlZmlsZS5hbSAg
ICAgICAgICAgICAgICAgICAgIHwgIDEgKwogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4u
YyAgICAgICAgICAgfCAgNiArLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYyAg
ICAgICAgfCAgMiArCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgICAgICAgICAgICB8
IDc2ICsrKysrKysrKysrKysrKysrKystLS0tCiBncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVl
ZTEyNzUvbGludXguYyB8IDUwICsrKysrKysrKysrKy0tLQogaW5jbHVkZS9ncnViL2llZWUxMjc1
L2llZWUxMjc1LmggICAgICAgICAgfCAgNCArKwogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEy
NzUvYWxsb2MuaCAgICAgfCAyMCArKysrKysKIDcgZmlsZXMgY2hhbmdlZCwgMTM5IGluc2VydGlv
bnMoKyksIDIwIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9w
b3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKCi0tIAoyLjI1LjEKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
