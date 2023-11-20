Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E526C2BB3F
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 14:51:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r55bz-0001JM-AM; Mon, 20 Nov 2023 09:50:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bc-0000yH-I9
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:34 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bY-0008SA-UH
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:31 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKEBM1K032443; Mon, 20 Nov 2023 14:50:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=oDexBIFyvROtiH13jU+JUgWGtssET86vp1c3aq0Woas=;
 b=sqrqQmxtz6xzssqRppQrb3bRhUka4WAyc6MM7VEOXzsCpm/nmhBV9D55Gejq1KQ0CxXt
 xc/6aOJiLL/mGv/FeiRjwr8XgxkrdfnaskfPlPo1a3FTi2W1uqD60wCalIiLJy7928k9
 U2QfRSv+DZhkE0JuKWxMxRq+W5H3/gSCKKA0NDjjXZi8s8L1dlrMIi7z/6manfj/IzAk
 4qdjgrdTk8L93ADpdmyuIzO3fnEaalEWfnT1jJB3Bi9SQ8D0TS6LALWF87oFR+ToZoiU
 xXDyDKeczQLITvyjXBl14ZOtSIKSc70IUzqQMJDnbxIeM8bRuYIwjdj1FrmB80J7OjlW Ow== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ug8752hrb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:21 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKDOPOS008904; Mon, 20 Nov 2023 14:50:20 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uf7yy9y59-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:20 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AKEoHdA63701456
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 14:50:18 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9EA965805E;
 Mon, 20 Nov 2023 14:50:17 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0EF3F58043;
 Mon, 20 Nov 2023 14:50:17 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 20 Nov 2023 14:50:16 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v6 09/10] kern/ieee1275/init: ppc64: Fix a comment
Date: Mon, 20 Nov 2023 09:50:06 -0500
Message-ID: <20231120145007.2428394-10-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231120145007.2428394-1-stefanb@linux.ibm.com>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: EkH3dNSeWeLeOTbeVJQa5EiD_yKCVjAK
X-Proofpoint-ORIG-GUID: EkH3dNSeWeLeOTbeVJQa5EiD_yKCVjAK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_14,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 mlxlogscore=896 adultscore=0
 impostorscore=0 spamscore=0 phishscore=0 malwarescore=0 mlxscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311200103
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
