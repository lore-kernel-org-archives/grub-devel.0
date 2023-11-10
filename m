Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C6B9AC41535
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 16:34:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1USe-0002yY-Hg; Fri, 10 Nov 2023 11:34:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1USc-0002yG-Qw
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:34:22 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1USb-0008OG-2B
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:34:22 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAGG4Ud008025; Fri, 10 Nov 2023 16:34:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=oDexBIFyvROtiH13jU+JUgWGtssET86vp1c3aq0Woas=;
 b=IztNc0QuvGIdFS4khOuD57NJC5lJmAiRLL8sW9Z1gsi+y8gODzqCUSKYXgysxI+kt8dq
 /JCZGYcIl3fKGa5BLZUaC1N+rHL3g/ANyBW9+Y8aYZT1vGaRxHtffo+cvlXYfoQG7pmS
 II4sqtBoktdVYu2OAYQIdz4aSILSnbOSBc0zLVrPaOljZa0kXjILQKn5cvZXx/K6fslx
 3Kj88IC16JoMk4dS23x3b5B9yTpifZ+b9EW0oLxyWoNklQANXCIAByezhrm5uU+NnRqa
 GVBN609RVBzTIm8sni3XrNJjUcKe1R/DrhfudyqT64LqsKqC+2vSxvdACmBlgpA/e0Lb aw== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9qvw8g3r-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:34:17 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADeIPw028310; Fri, 10 Nov 2023 16:10:04 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22uxru-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:04 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAGA1m018023132
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 16:10:01 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 785705805E;
 Fri, 10 Nov 2023 16:10:01 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D6E8F58059;
 Fri, 10 Nov 2023 16:10:00 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 16:10:00 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v4 09/10] kern/ieee1275/init: ppc64: Fix a comment
Date: Fri, 10 Nov 2023 11:09:52 -0500
Message-ID: <20231110160953.3918186-10-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110160953.3918186-1-stefanb@linux.ibm.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: E8Iad8gUsfzFXbmVwSxMe6r2LjlWBpfJ
X-Proofpoint-ORIG-GUID: E8Iad8gUsfzFXbmVwSxMe6r2LjlWBpfJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_13,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015
 mlxscore=0 impostorscore=0 mlxlogscore=812 suspectscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 phishscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100137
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

U2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0K
IGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCA1
ZDlkODZjMTIuLjE2NGNjY2IyYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwpAQCAtNDcyLDcgKzQ3
Miw3IEBAIGdydWJfcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2
NF90IGxlbiwKICAgICAgICAgICAgICAgLyogV2UgbXVzdCBub3QgZXhjZWVkIHRoZSB1cHBlcl9t
ZW1fbGltaXQgKGFzc3VtaW5nIGl0J3MgPj0gUk1PX0FERFJfTUFYKSAqLwogICAgICAgICAgICAg
ICBpZiAoYWRkciArIGxlbiA+IHVwcGVyX21lbV9saW1pdCkKICAgICAgICAgICAgICAgICB7Ci0g
ICAgICAgICAgICAgICAgICAvKiB0YWtlIHRoZSBiaWdnZXIgY2h1bmsgZnJvbSBlaXRoZXIgYmVs
b3cgbGludXhfcm1vX3NhdmUgb3IgYWJvdmUgdXBwZXJfbWVtX2xpbWl0ICovCisgICAgICAgICAg
ICAgICAgICAvKiB0YWtlIHRoZSBiaWdnZXIgY2h1bmsgZnJvbSBlaXRoZXIgYmVsb3cgbGludXhf
cm1vX3NhdmUgb3IgYWJvdmUgUk1PX0FERFJfTUFYICovCiAgICAgICAgICAgICAgICAgICBsZW4g
PSB1cHBlcl9tZW1fbGltaXQgLSBhZGRyOwogICAgICAgICAgICAgICAgICAgaWYgKG9yaWdfYWRk
ciA8IGxpbnV4X3Jtb19zYXZlICYmIGxpbnV4X3Jtb19zYXZlIC0gb3JpZ19hZGRyID4gbGVuKQog
ICAgICAgICAgICAgICAgICAgICB7Ci0tIAoyLjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
