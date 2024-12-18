Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3332E77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:58:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvV9-0003Wg-6F; Wed, 18 Dec 2024 09:58:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvV7-0003Td-8H
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:13 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvV5-0005rg-Ka
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:12 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIBBfxv019452;
 Wed, 18 Dec 2024 14:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=FMqYVOhy92G7gfhCe
 qMp1QMde/4tr6bed24rNC36I2Q=; b=K2fxQYHuE5Se+aQu4ia4iQNu4/GFt+GtI
 5TReC443pwpehpUlqVWm7LAHFJ3nhTY5DDlpuZeIuUdeN8qz/Ey3sjr0Sc2GKb5M
 OWHIbmKs1H4WRW6zWDYgw8HESfItqo5SAPTT3SdwzptIb6OUEmFj65SjbZaB54Ym
 BxBDcAdFs46wEFnLx/33BTJeqe7KC3eWKiSTlDBweCsFLophuNugqQPRjzbxeYK0
 xSHaOHu1Os33C2zGlCxSt6k1BqcbsKS4zyEo8jlNRGsx88oen+hh2UoC+yamAJ6I
 N6mBs57mNBQId0WhWOLei75KK15FlTmmYnmW90WVHepon5yBQxNHg==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43kk4abjtb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:07 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIE5fWQ014397;
 Wed, 18 Dec 2024 14:58:07 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 43hq21r1h8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:07 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIEw38f54722964
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:58:03 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9627F20049;
 Wed, 18 Dec 2024 14:58:03 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 593E320040;
 Wed, 18 Dec 2024 14:58:01 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:58:01 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 03/21] docs/grub: Document signing grub with an appended
 signature
Date: Wed, 18 Dec 2024 20:26:29 +0530
Message-ID: <20241218145647.1390837-4-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: IAwVx6KuJULcii1PzyNUN8qL47X_zGbk
X-Proofpoint-ORIG-GUID: IAwVx6KuJULcii1PzyNUN8qL47X_zGbk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 bulkscore=0 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 suspectscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412180113
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.116, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpTaWduaW5nIGdydWIgZm9yIGZp
cm13YXJlIHRoYXQgdmVyaWZpZXMgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIGlzIGEKYml0IGZpZGRs
eS4gSSBkb24ndCB3YW50IHBlb3BsZSB0byBoYXZlIHRvIGZpZ3VyZSBpdCBvdXQgZnJvbSBzY3Jh
dGNoCnNvIGRvY3VtZW50IGl0IGhlcmUuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxk
amFAYXh0ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWth
ckBsaW51eC5pYm0uY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgNDIgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNDIgaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXgg
YzA3ZDVkMGRjLi42ZTQ4MzI5OGQgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2Rv
Y3MvZ3J1Yi50ZXhpCkBAIC05MTM1LDYgKzkxMzUsNDggQEAgaW1hZ2Ugd29ya3MgdW5kZXIgVUVG
SSBzZWN1cmUgYm9vdCBhbmQgY2FuIG1haW50YWluIHRoZSBzZWN1cmUtYm9vdCBjaGFpbi4gSXQK
IHdpbGwgYWxzbyBiZSBuZWNlc3NhcnkgdG8gZW5yb2wgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRv
IGEgcmVsZXZhbnQgZmlybXdhcmUKIGtleSBkYXRhYmFzZS4KIAorQHNlY3Rpb24gU2lnbmluZyBH
UlVCIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlCisKK1RoZSBAZmlsZXtjb3JlLmltZ30gaXRz
ZWxmIGNhbiBiZSBzaWduZWQgd2l0aCBhIExpbnV4IGtlcm5lbCBtb2R1bGUtc3R5bGUKK2FwcGVu
ZGVkIHNpZ25hdHVyZS4KKworVG8gc3VwcG9ydCBJRUVFMTI3NSBwbGF0Zm9ybXMgd2hlcmUgdGhl
IGJvb3QgaW1hZ2UgaXMgb2Z0ZW4gbG9hZGVkIGRpcmVjdGx5Citmcm9tIGEgZGlzayBwYXJ0aXRp
b24gcmF0aGVyIHRoYW4gZnJvbSBhIGZpbGUgc3lzdGVtLCB0aGUgQGZpbGV7Y29yZS5pbWd9Citj
YW4gc3BlY2lmeSB0aGUgc2l6ZSBhbmQgbG9jYXRpb24gb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVy
ZSB3aXRoIGFuIEVMRgorbm90ZSBhZGRlZCBieSBAY29tbWFuZHtncnViLWluc3RhbGx9LgorCitB
biBpbWFnZSBjYW4gYmUgc2lnbmVkIHRoaXMgd2F5IHVzaW5nIHRoZSBAY29tbWFuZHtzaWduLWZp
bGV9IGNvbW1hbmQgZnJvbQordGhlIExpbnV4IGtlcm5lbDoKKworQGV4YW1wbGUKK0Bncm91cAor
IyBncnViLmtleSBpcyB5b3VyIHByaXZhdGUga2V5IGFuZCBjZXJ0aWZpY2F0ZS5kZXIgaXMgeW91
ciBwdWJsaWMga2V5CisKKyMgRGV0ZXJtaW5lIHRoZSBzaXplIG9mIHRoZSBhcHBlbmRlZCBzaWdu
YXR1cmUuIEl0IGRlcGVuZHMgb24gdGhlIHNpZ25pbmcKKyMgY2VydGlmaWNhdGUgYW5kIHRoZSBo
YXNoIGFsZ29yaXRobQordG91Y2ggZW1wdHkKK3NpZ24tZmlsZSBTSEEyNTYgZ3J1Yi5rZXkgY2Vy
dGlmaWNhdGUuZGVyIGVtcHR5IGVtcHR5LnNpZworU0lHX1NJWkU9YHN0YXQgLWMgJyVzJyBlbXB0
eS5zaWdgCitybSBlbXB0eSBlbXB0eS5zaWcKKworIyBCdWlsZCBhIGdydWIgaW1hZ2Ugd2l0aCAk
U0lHX1NJWkUgcmVzZXJ2ZWQgZm9yIHRoZSBzaWduYXR1cmUKK2dydWItaW5zdGFsbCAtLWFwcGVu
ZGVkLXNpZ25hdHVyZS1zaXplICRTSUdfU0laRSAtLW1vZHVsZXM9Ii4uLiIgLi4uCisKKyMgUmVw
bGFjZSB0aGUgcmVzZXJ2ZWQgc2l6ZSB3aXRoIGEgc2lnbmF0dXJlOgorIyBjdXQgb2ZmIHRoZSBs
YXN0ICRTSUdfU0laRSBieXRlcyB3aXRoIHRydW5jYXRlJ3MgbWludXMgbW9kaWZpZXIKK3RydW5j
YXRlIC1zIC0kU0lHX1NJWkUgL2Jvb3QvZ3J1Yi9wb3dlcnBjLWllZWUxMjc1L2NvcmUuZWxmIGNv
cmUuZWxmLnVuc2lnbmVkCisjIHNpZ24gdGhlIHRyaW1tZWQgZmlsZSB3aXRoIGFuIGFwcGVuZGVk
IHNpZ25hdHVyZSwgcmVzdG9yaW5nIHRoZSBjb3JyZWN0IHNpemUKK3NpZ24tZmlsZSBTSEEyNTYg
Z3J1Yi5rZXkgY2VydGlmaWNhdGUuZGVyIGNvcmUuZWxmLnVuc2lnbmVkIGNvcmUuZWxmLnNpZ25l
ZAorCisjIERvbid0IGZvcmdldCB0byBpbnN0YWxsIHRoZSBzaWduZWQgaW1hZ2UgYXMgcmVxdWly
ZWQKKyMgKGUuZy4gb24gcG93ZXJwYy1pZWVlMTI3NSwgdG8gdGhlIFBSZVAgcGFydGl0aW9uKQor
QGVuZCBncm91cAorQGVuZCBleGFtcGxlCisKK0FzIHdpdGggVUVGSSBzZWN1cmUgYm9vdCwgaXQg
aXMgbmVjZXNzYXJ5IHRvIGJ1aWxkIGluIHRoZSByZXF1aXJlZCBtb2R1bGVzLAorb3Igc2lnbiB0
aGVtIHNlcGFyYXRlbHkuCisKKwogQG5vZGUgUGxhdGZvcm0gbGltaXRhdGlvbnMKIEBjaGFwdGVy
IFBsYXRmb3JtIGxpbWl0YXRpb25zCiAKLS0gCjIuNDMuNQoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
