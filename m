Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00C40C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:52:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxst8-0005At-LB; Tue, 31 Oct 2023 13:50:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst7-0005AY-Mm
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:49 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst6-00027H-0s
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:49 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VGoQtg006433; Tue, 31 Oct 2023 17:50:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=kG1caho8E9lAsqThDG+DfRV49/tBsYLSQK4f5HERVm4=;
 b=robneYcktSxJdbNIYanwAczCTgp4aV2Ev5RyGH6Bnq5D9v79T40K76ht+fVkoY+qc1A4
 zbWkluQMA0kApxCqGniYHkEuAK3bmVg9KdaG41mNsSWuvcCH7abgFHli0HaAJ1Y+zvCD
 21w8gMma1dUp8bif1RHwD2XhsxRET/CyavubKlFz677ON0qfYVB1rU1Ly2TLFqCd2E3+
 6gUQb1RTr/TbAp5zKCQcDuF0bl8xEBT6ReY9SfTooSBftvQRGmucEnJfUM65HL74NZnp
 P2ZrmMwXWg2/5w/KmgDBv8v8jvu7MQM1sOwi/EP03bUCxZ/deZMfeXnGhelCrt3HySI1 mQ== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u35exa0qm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:44 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VGvb2Z031364; Tue, 31 Oct 2023 17:50:43 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u1fb21ucj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:43 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHocsD31785534
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:38 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 624035805A;
 Tue, 31 Oct 2023 17:50:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DD72758052;
 Tue, 31 Oct 2023 17:50:37 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:37 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>,
 Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH 5/9] kern/ieee1275/init: ppc64: Add support for alignment
 requirements
Date: Tue, 31 Oct 2023 13:50:27 -0400
Message-ID: <20231031175031.370824-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: y9p3Dn57pto5t6RWBfzN5nxHq5_0dZPo
X-Proofpoint-GUID: y9p3Dn57pto5t6RWBfzN5nxHq5_0dZPo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 spamscore=0 phishscore=0 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2310240000 definitions=main-2310310142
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

QWRkIHN1cHBvcnQgZm9yIG1lbW9yeSBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGFuZCBhZGp1c3Qg
YSBjYW5kaWRhdGUKYWRkcmVzcyB0byBpdCBiZWZvcmUgY2hlY2tpbmcgd2hldGhlciB0aGUgYmxv
Y2sgaXMgbGFyZ2UgZW5vdWdoLiBUaGlzCm11c3QgYmUgZG9uZSBpbiB0aGlzIG9yZGVyIHNpbmNl
IHRoZSBhbGlnbm1lbnQgYWRqdXN0bWVudCBjYW4gbWFrZSBhCmJsb2NrIHNtYWxsZXIgdGhhbiB3
aGF0IHdhcyByZXF1ZXN0ZWQuCgpOb25lIG9mIHRoZSBjdXJyZW50IGNhbGxlcnMgaGFzIG1lbW9y
eSBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGJ1dCB0aGUKaWVlZTEyNzUgbG9hZGVyIGZvciBrZXJu
ZWwgYW5kIGluaXRyZCB3aWxsIHVzZSBpdCB0byBjb252ZXkgdGhlbS4KClNpZ25lZC1vZmYtYnk6
IHN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KQ2M6IEhhcmkgQmF0aGluaSA8
aGJhdGhpbmlAbGludXguaWJtLmNvbT4KQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGlu
LmlibS5jb20+CkNjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+CkNjOiBD
YXJvbHluIFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgpDYzogTWFoZXNoIFNhbGdhb25r
YXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgpDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBs
aW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAgICAg
fCAxNCArKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2Mu
aCB8ICAxICsKIDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L2luaXQuYwppbmRleCBhMGNlOWQ1NWUuLjU0MmE0YzU5NSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
YwpAQCAtNTA2LDYgKzUwNiwyMCBAQCByZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIs
IGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAgICAgICAgICAg
IH0KICAgICAgICAgfQogICAgIH0KKworICAvKiBIb25vciBhbGlnbm1lbnQgcmVzdHJpY3Rpb25z
IG9uIGNhbmRpZGF0ZSBhZGRyICovCisgIGlmIChyY3ItPmFsaWduKQorICAgIHsKKyAgICAgIGdy
dWJfdWludDY0X3QgYWxpZ25fYWRkciA9IEFMSUdOX1VQIChhZGRyLCByY3ItPmFsaWduKTsKKyAg
ICAgIGdydWJfdWludDY0X3QgZCA9IGFsaWduX2FkZHIgLSBhZGRyOworCisgICAgICBpZiAoZCA+
IGxlbikKKyAgICAgICAgcmV0dXJuIDA7CisKKyAgICAgIGxlbiAtPSBkOworICAgICAgYWRkciA9
IGFsaWduX2FkZHI7CisgICAgfQorCiAgIGlmIChyY3ItPmZsYWdzICYgR1JVQl9NTV9BRERfUkVH
SU9OX0NPTlNFQ1VUSVZFICYmIGxlbiA8IHJjci0+dG90YWwpCiAgICAgcmV0dXJuIDA7CiAKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggYi9pbmNsdWRl
L2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCmluZGV4IGVkMGM3NmUyZC4uNmJmZDNkOTg2
IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKQEAgLTExLDYgKzExLDcgQEAg
c3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAgIGJvb2wgaW5pdF9yZWdpb247ICAgICAg
IC8qIHdoZXRoZXIgdG8gYWRkIG1lbW9yeSB0byB0aGUgaGVhcCB1c2luZyBncnViX21tX2luaXRf
cmVnaW9uKCkgKi8KICAgZ3J1Yl91aW50NjRfdCBhZGRyOyAgICAgLyogcmVzdWx0IGFkZHJlc3Mg
Ki8KICAgZ3J1Yl91aW50NjRfdCBsZW47ICAgICAgLyogbnVtYmVyIG9mIGJ5dGVzIGFsbG9jYXRl
ZCAqLworICBncnViX3NpemVfdCBhbGlnbjsgICAgICAvKiBhbGlnbm1lbnQgcmVzdHJpY3Rpb25z
ICovCiB9OwogCiAjZW5kaWYgLyogR1JVQl9QT1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAq
LwotLSAKMi4yNS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
