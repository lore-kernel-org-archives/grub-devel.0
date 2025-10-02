Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3807FCAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 12:34:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4IUF-0002x5-2M; Thu, 02 Oct 2025 08:32:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4IU3-0002vD-LZ
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:32:31 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4ITs-0007JN-RN
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:32:31 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59220d42022485;
 Thu, 2 Oct 2025 12:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=o7yo2oBC3ZAjp1XU9
 Lu3Pp0UVLU3fyAHG+L32/h955k=; b=dN2HTpAe9uDOM7k0y/5ALEn7dowgM0Qar
 utgIvCS6SvIeBLyQwIVJlNuvT1n6jZK1YXeoz3/EFzf05wx+az+jbvi+OXv1NhFO
 rSeUfMfaz9Oa1REd5Hv+uxPd05nNR4yQYPL0qMKU6dD982RNkI/JqCQrBgl/SIs3
 XCi+RblndDTIJHA3mqytWONuTgsL3hpGlV09jp7YrxMP3L4n7UHb/ZcqAeEFoodq
 hRmHeYDC2Gl7QxoS3SuJRfMzqLjyl/BbIzAcUUF2xheNy7It2imEJHZCdIGaslt0
 C5tJ+OKMexTCY30W2+9EuuX7kguRLZl+QvNbDWg9VG0BhUD/8e7UQ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7n85bfm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 12:32:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5929VhBJ024157;
 Thu, 2 Oct 2025 12:32:07 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evy1dk9f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 12:32:07 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592CW3Oh31785464
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 12:32:03 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C6D1720043;
 Thu,  2 Oct 2025 12:32:03 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0455D20040;
 Thu,  2 Oct 2025 12:32:01 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.77])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 12:32:00 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v14 06/20] appended signatures: Parse ASN1 node
Date: Thu,  2 Oct 2025 18:00:59 +0530
Message-ID: <20251002123118.29276-7-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251002123118.29276-1-sudhakar@linux.ibm.com>
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: QZNZ1ADFKSum3cxXGoQrm7djZtNIBLbb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyNSBTYWx0ZWRfXwCKi8NQ7km6v
 8r/P2nHKkaxBm++5pHPpOuR0QyL7si0BdzhDwyWmPpROmd8M3m9AfukkShMMrU4Xeq9u1+C5LEt
 GPh0/jMRaZ1cnXuc2hsimNGS8PxfyDhkxd9Fc+FW1qMoV0Oa73no+sFE439Z8QQ7X5OnmzNhHec
 n6kJmqcFHD/4Ph2FF9qQkAjpLWbDb8HNjrGMab+jMCDghKpuaiVvSPgH2A8xf9nY6vQB5cKoF2w
 CeYedxCq4kvfFT/DaTrhUXYbDKq5jpCHK0QCLMz/FSp7l8zQL7UjAPRCIpRKGqxN95Lg3sIgHiW
 slv/+FzULqIlrtoaSat+LWa2YO/W3/zHbHkrhVns6ArS/6gnGnDOCkaaAx7VJW0+S4qoXQgQm62
 4WNlnYii1xFgTcztRXa6Qs+jRU419A==
X-Proofpoint-GUID: QZNZ1ADFKSum3cxXGoQrm7djZtNIBLbb
X-Authority-Analysis: v=2.4 cv=T7qBjvKQ c=1 sm=1 tr=0 ts=68de70c8 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=x6icFKpwvdMA:10 a=mDV3o1hIAAAA:8 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=QQTzU-B8HNZ-fe_KibsA:9 a=WlT8qwTXB_Kj6um4hl3b:22
 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_04,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 clxscore=1015 suspectscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270025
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

VGhpcyBjb2RlIGFsbG93cyB1cyB0byBwYXJzZSBBU04xIG5vZGUgYW5kIGFsbG9jYXRpbmcgbWVt
b3J5IHRvIHN0b3JlIGl0LgpJdCB3aWxsIHdvcmsgZm9yIGFueXRoaW5nIHdoZXJlIHRoZSBzaXpl
IGxpYnRhc24xIHJldHVybnMgaXMgcmlnaHQ6CiAtIEludGVnZXJzCiAtIE9jdGV0IHN0cmluZ3MK
IC0gREVSIGVuY29kaW5nIG9mIG90aGVyIHN0cnVjdHVyZXMKCkl0IHdpbGwgX25vdF8gd29yayBm
b3IgdGhpbmdzIHdoZXJlIGxpYnRhc24xIHNpemUgcmVxdWlyZXMgYWRqdXN0bWVudDoKIC0gU3Ry
aW5ncyB0aGF0IHJlcXVpcmUgYW4gZXh0cmEgTlVMTCBieXRlIGF0IHRoZSBlbmQKIC0gQml0IHN0
cmluZ3MgYmVjYXVzZSBsaWJ0YXNuMSByZXR1cm5zIHRoZSBsZW5ndGggaW4gYml0cywgbm90IGJ5
dGVzLgoKSWYgdGhlIGZ1bmN0aW9uIHJldHVybnMgYSBub24tTlVMTCB2YWx1ZSwgdGhlIGNhbGxl
ciBtdXN0IGZyZWUgaXQuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5z
Lm5ldD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5p
Ym0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29t
PgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0t
CiBncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuaCB8IDQ0ICsrKysr
KysrKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FzbjF1dGlsLmMgICAgfCA5OSAr
KysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAxNDMgaW5zZXJ0aW9ucygrKQog
Y3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5oCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FzbjF1dGlsLmMKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcv
YXBwZW5kZWRzaWcuaCBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNp
Zy5oCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uNjAxZDYxNjRmCi0tLSAv
ZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2ln
LmgKQEAgLTAsMCArMSw0NCBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290
bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDIwLCAyMDIyIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAyMCwgMjAyMiwgMjAyNSBJQk0gQ29ycG9y
YXRpb24KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChh
dCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJp
YnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9V
VCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICog
IE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNl
ZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgor
ICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRw
Oi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8bGlidGFzbjEuaD4K
KworZXh0ZXJuIGFzbjFfbm9kZSBncnViX2dudXRsc19nbnV0bHNfYXNuOworZXh0ZXJuIGFzbjFf
bm9kZSBncnViX2dudXRsc19wa2l4X2FzbjsKKworLyogRG8gbGlidGFzbjEgaW5pdC4gKi8KK2V4
dGVybiBpbnQKK2dydWJfYXNuMV9pbml0ICh2b2lkKTsKKworLyoKKyAqIFJlYWQgYSB2YWx1ZSBm
cm9tIGFuIEFTTjEgbm9kZSwgYWxsb2NhdGluZyBtZW1vcnkgdG8gc3RvcmUgaXQuIEl0IHdpbGwg
d29yaworICogZm9yIGFueXRoaW5nIHdoZXJlIHRoZSBzaXplIGxpYnRhc24xIHJldHVybnMgaXMg
cmlnaHQ6CisgKiAgLSBJbnRlZ2VycworICogIC0gT2N0ZXQgc3RyaW5ncworICogIC0gREVSIGVu
Y29kaW5nIG9mIG90aGVyIHN0cnVjdHVyZXMKKyAqCisgKiBJdCB3aWxsIF9ub3RfIHdvcmsgZm9y
IHRoaW5ncyB3aGVyZSBsaWJ0YXNuMSBzaXplIHJlcXVpcmVzIGFkanVzdG1lbnQ6CisgKiAgLSBT
dHJpbmdzIHRoYXQgcmVxdWlyZSBhbiBleHRyYSBudWxsIGJ5dGUgYXQgdGhlIGVuZAorICogIC0g
Qml0IHN0cmluZ3MgYmVjYXVzZSBsaWJ0YXNuMSByZXR1cm5zIHRoZSBsZW5ndGggaW4gYml0cywg
bm90IGJ5dGVzLgorICoKKyAqIElmIHRoZSBmdW5jdGlvbiByZXR1cm5zIGEgbm9uLU5VTEwgdmFs
dWUsIHRoZSBjYWxsZXIgbXVzdCBmcmVlIGl0LgorICovCitleHRlcm4gdm9pZCAqCitncnViX2Fz
bjFfYWxsb2NhdGVfYW5kX3JlYWQgKGFzbjFfbm9kZSBub2RlLCBjb25zdCBjaGFyICpuYW1lLCBj
b25zdCBjaGFyICpmcmllbmRseV9uYW1lLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICBn
cnViX2ludDMyX3QgKmNvbnRlbnRfc2l6ZSk7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFu
ZHMvYXBwZW5kZWRzaWcvYXNuMXV0aWwuYyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNp
Zy9hc24xdXRpbC5jCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uOWRkNzg5
OGVhCi0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2Fz
bjF1dGlsLmMKQEAgLTAsMCArMSw5OSBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDIwLCAyMDIyIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAyMCwgMjAyMiwgMjAyNSBJQk0g
Q29ycG9yYXRpb24KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgor
ICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMg
ZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQg
V0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBv
ZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9T
RS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRh
aWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2Vl
IDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8bGlidGFz
bjEuaD4KKyNpbmNsdWRlIDxncnViL3R5cGVzLmg+CisjaW5jbHVkZSA8Z3J1Yi9lcnIuaD4KKyNp
bmNsdWRlIDxncnViL21tLmg+CisjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD4KKyNpbmNsdWRlIDxn
cnViL21pc2MuaD4KKyNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQuaD4KKworI2luY2x1ZGUg
ImFwcGVuZGVkc2lnLmgiCisKK2FzbjFfbm9kZSBncnViX2dudXRsc19nbnV0bHNfYXNuID0gTlVM
TDsKK2FzbjFfbm9kZSBncnViX2dudXRsc19wa2l4X2FzbiA9IE5VTEw7CisKK2V4dGVybiBjb25z
dCBhc24xX3N0YXRpY19ub2RlIGdydWJfZ251dGxzX2FzbjFfdGFiW107CitleHRlcm4gY29uc3Qg
YXNuMV9zdGF0aWNfbm9kZSBncnViX3BraXhfYXNuMV90YWJbXTsKKworLyoKKyAqIFJlYWQgYSB2
YWx1ZSBmcm9tIGFuIEFTTjEgbm9kZSwgYWxsb2NhdGluZyBtZW1vcnkgdG8gc3RvcmUgaXQuIEl0
IHdpbGwgd29yaworICogZm9yIGFueXRoaW5nIHdoZXJlIHRoZSBzaXplIGxpYnRhc24xIHJldHVy
bnMgaXMgcmlnaHQ6CisgKiAgLSBJbnRlZ2VycworICogIC0gT2N0ZXQgc3RyaW5ncworICogIC0g
REVSIGVuY29kaW5nIG9mIG90aGVyIHN0cnVjdHVyZXMKKyAqCisgKiBJdCB3aWxsIF9ub3RfIHdv
cmsgZm9yIHRoaW5ncyB3aGVyZSBsaWJ0YXNuMSBzaXplIHJlcXVpcmVzIGFkanVzdG1lbnQ6Cisg
KiAgLSBTdHJpbmdzIHRoYXQgcmVxdWlyZSBhbiBleHRyYSBOVUxMIGJ5dGUgYXQgdGhlIGVuZAor
ICogIC0gQml0IHN0cmluZ3MgYmVjYXVzZSBsaWJ0YXNuMSByZXR1cm5zIHRoZSBsZW5ndGggaW4g
Yml0cywgbm90IGJ5dGVzLgorICoKKyAqIElmIHRoZSBmdW5jdGlvbiByZXR1cm5zIGEgbm9uLU5V
TEwgdmFsdWUsIHRoZSBjYWxsZXIgbXVzdCBmcmVlIGl0LgorICovCit2b2lkICoKK2dydWJfYXNu
MV9hbGxvY2F0ZV9hbmRfcmVhZCAoYXNuMV9ub2RlIG5vZGUsIGNvbnN0IGNoYXIgKm5hbWUsIGNv
bnN0IGNoYXIgKmZyaWVuZGx5X25hbWUsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdy
dWJfaW50MzJfdCAqY29udGVudF9zaXplKQoreworICBncnViX2ludDMyX3QgcmVzdWx0OworICBn
cnViX3VpbnQ4X3QgKnRtcHN0ciA9IE5VTEw7CisgIGdydWJfaW50MzJfdCB0bXBzdHJfc2l6ZSA9
IDA7CisKKyAgcmVzdWx0ID0gYXNuMV9yZWFkX3ZhbHVlIChub2RlLCBuYW1lLCBOVUxMLCAmdG1w
c3RyX3NpemUpOworICBpZiAocmVzdWx0ICE9IEFTTjFfTUVNX0VSUk9SKQorICAgIHsKKyAgICAg
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsICJyZWFkaW5nIHNpemUgb2YgJXMg
ZGlkIG5vdCByZXR1cm4gZXhwZWN0ZWQgc3RhdHVzOiAlcyIsCisgICAgICAgICAgICAgICAgICBm
cmllbmRseV9uYW1lLCBhc24xX3N0cmVycm9yIChyZXN1bHQpKSA7CisgICAgICByZXR1cm4gTlVM
TDsKKyAgICB9CisKKyAgdG1wc3RyID0gZ3J1Yl9tYWxsb2MgKHRtcHN0cl9zaXplKTsKKyAgaWYg
KHRtcHN0ciA9PSBOVUxMKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9P
Rl9NRU1PUlksICJjb3VsZCBub3QgYWxsb2NhdGUgbWVtb3J5IHRvIHN0b3JlICVzIiwKKyAgICAg
ICAgICAgICAgICAgIGZyaWVuZGx5X25hbWUpIDsKKyAgICAgIHJldHVybiBOVUxMOworICAgIH0K
KworICByZXN1bHQgPSBhc24xX3JlYWRfdmFsdWUgKG5vZGUsIG5hbWUsIHRtcHN0ciwgJnRtcHN0
cl9zaXplKTsKKyAgaWYgKHJlc3VsdCAhPSBBU04xX1NVQ0NFU1MpCisgICAgeworICAgICAgZ3J1
Yl9mcmVlICh0bXBzdHIpOworICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZJTEVfVFlQ
RSwgImVycm9yIHJlYWRpbmcgJXM6ICVzIiwgZnJpZW5kbHlfbmFtZSwKKyAgICAgICAgICAgICAg
ICAgIGFzbjFfc3RyZXJyb3IgKHJlc3VsdCkpIDsKKyAgICAgIHJldHVybiBOVUxMOworICAgIH0K
KworICAqY29udGVudF9zaXplID0gdG1wc3RyX3NpemU7CisKKyAgcmV0dXJuIHRtcHN0cjsKK30K
KworaW50CitncnViX2FzbjFfaW5pdCAodm9pZCkKK3sKKyAgaW50IHJlczsKKworICByZXMgPSBh
c24xX2FycmF5MnRyZWUgKGdydWJfZ251dGxzX2FzbjFfdGFiLCAmZ3J1Yl9nbnV0bHNfZ251dGxz
X2FzbiwgTlVMTCk7CisgIGlmIChyZXMgIT0gQVNOMV9TVUNDRVNTKQorICAgIHJldHVybiByZXM7
CisKKyAgcmVzID0gYXNuMV9hcnJheTJ0cmVlIChncnViX3BraXhfYXNuMV90YWIsICZncnViX2du
dXRsc19wa2l4X2FzbiwgTlVMTCk7CisKKyAgcmV0dXJuIHJlczsKK30KLS0gCjIuNTAuMSAoQXBw
bGUgR2l0LTE1NSkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
