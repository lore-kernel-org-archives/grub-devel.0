Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25627C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 16:11:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1U5M-000133-Ds; Fri, 10 Nov 2023 11:10:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U5C-000121-Ga
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:12 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U5A-0003Fe-Qv
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:10 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAFs4R7019376; Fri, 10 Nov 2023 16:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=bHshddM3Zlxs4nwT0HrQrAbltKx2MCngkmR5XJBeIys=;
 b=Mh+Il/4iRv2n6ZWdmvIm8MD64p+m77dqoinAnsh/t+1/sG9kGxS478lfh030yMAjs/f9
 Qwhmi8Bjo1Jzv6SfStPaWTt9vKR6gVlCapYfsANNcnTeiRcaK4JL/gw9s38g5RAu+K8J
 kzKH7Z+W8/BzoTU4cmT/Vu/CPM7nWq1mvEpONaCW4z5MQxcpnCG9TjgDsJZqURVKMAQ2
 UC6oRKin0h3XVVLLjohTFuWdGTk77GxMJyah6/tHoyE3HKYMYruh0rFkamQTbF7fehwZ
 RGawXFUjBY/o15z7RU9YHNLwqYBNXpT6+5jYzpY3qSS5TVGEqPV/QieUOEwLjroWfct8 xQ== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9p9jjtw6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:04 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADq3jM000652; Fri, 10 Nov 2023 16:10:01 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w23bxpj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:01 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAG9tUs23855784
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 16:09:55 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E4E9958055;
 Fri, 10 Nov 2023 16:09:54 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 589015805D;
 Fri, 10 Nov 2023 16:09:54 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 16:09:54 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v4 00/10] ppc64: Restrict memory allocations for kernel and
 initrd
Date: Fri, 10 Nov 2023 11:09:43 -0500
Message-ID: <20231110160953.3918186-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 1h5IwCNCjGDuKq2kFHlEcpbR5pAdo7SK
X-Proofpoint-ORIG-GUID: 1h5IwCNCjGDuKq2kFHlEcpbR5pAdo7SK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_13,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 suspectscore=0 adultscore=0 mlxscore=0
 phishscore=0 bulkscore=0 clxscore=1015 mlxlogscore=999 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311100134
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
dWNoIGFzIG9sZCBQb3dlck1BQ3MuCgpSZWdhcmRzLAogICBTdGVmYW4KCnY0OgogIC0gRml4ZWQg
dHlwb3MgaW4gY29tbWl0IG1lc3NhZ2VzIGZvdW5kIGJ5IEhhcmkKICAtIEV4cG9ydGluZyBncnVi
X3JlZ2lvbnNfY2xhaW0oKSBhcyBzdWdnZXN0ZWQgYnkgSGFyaQoKdjM6CiAgLSBBZGRyZXNzZWQg
aXNzdWVzIHJhaXNlZCBieSBEYW5pZWwgYW5kIGFkZGVkIGhpcyBSLUIgdGFncwogIC0gQWRkZWQg
b25lIGNvbW1lbnQgZml4IHBhdGNoIGFuZCBvbmUgZm9yIGRlYnVnZ2luZyBvdXRwdXQKICAtIFJl
bW92ZWQgbGVuIHJldHVybiBwYXJhbWV0ZXIgZnJvbSByZXF1ZXN0IHN0cnVjdCBzaW5jZSB1bnVz
ZWQKClN0ZWZhbiBCZXJnZXIgKDEwKToKICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBJbnRy
b2R1Y2UgYSByZXF1ZXN0IGZvciByZWdpb25zX2NsYWltCiAga2Vybi9pZWVlMTI3NS9pbml0OiBw
cGM2NDogRGVjaWRlIGJ5IHJlcXVlc3Qgd2hldGhlciB0byBpbml0aWFsaXplCiAgICByZWdpb24K
ICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBSZXR1cm4gYWxsb2NhdGVkIGFkZHJlc3MgdXNp
bmcgY29udGV4dAogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IEFkZCBzdXBwb3J0IGZvciBh
bGlnbm1lbnQgcmVxdWlyZW1lbnRzCiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogUmVuYW1l
IHJlZ2lvbnNfY2xhaW0gdG8gZ3J1Yl9yZWdpb25zX2NsYWltCiAga2Vybi9pZWVlMTI3NS9jbWFp
bjogcHBjNjQ6IEludHJvZHVjZSBmbGFncyB0byBpZGVudGlmeSBQb3dlciBWTSBhbmQKICAgIEtW
TQogIGxvYWRlci9wb3dlcnBjL2llZWUxMjc1OiBVc2UgbmV3IGFsbG9jYXRpb24gZnVuY3Rpb24g
Zm9yIGtlcm5lbCBhbmQKICAgIGluaXRyZAogIGtlcm4vaWVlZTEyNzUvaWVlZTEyNzU6IGRlYnVn
OiBEaXNwbGF5IHN1Y2Nlc3NmdWwgbWVtb3J5IGNsYWltcwogIGtlcm4vaWVlZTEyNzUvaW5pdDog
cHBjNjQ6IEZpeCBhIGNvbW1lbnQKICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBEaXNwbGF5
IHVwcGVyX21lbV9saW1pdCBmb3IgZGVidWdnaW5nCgogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtICAg
ICAgICAgICAgICAgICAgICAgfCAgMSArCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5j
ICAgICAgICAgICB8ICA2ICstCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jICAg
ICAgICB8ICAyICsKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAgICAgICAgIHwg
NzMgKysrKysrKysrKysrKysrKysrLS0tLS0KIGdydWItY29yZS9sb2FkZXIvcG93ZXJwYy9pZWVl
MTI3NS9saW51eC5jIHwgNTAgKysrKysrKysrKysrKy0tLQogaW5jbHVkZS9ncnViL2llZWUxMjc1
L2llZWUxMjc1LmggICAgICAgICAgfCAgNCArKwogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEy
NzUvYWxsb2MuaCAgICAgfCAzOCArKysrKysrKysrKysKIDcgZmlsZXMgY2hhbmdlZCwgMTUxIGlu
c2VydGlvbnMoKyksIDIzIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUv
Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKCi0tIAoyLjI1LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
