Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5611FC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:51:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxst9-0005B8-EH; Tue, 31 Oct 2023 13:50:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst7-0005AZ-Og
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:49 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst6-00027g-58
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:49 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHegqp015318; Tue, 31 Oct 2023 17:50:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=VomuEhzcWhMzMAVC17yw8BB6URVfqWTTRn3zmanvbMM=;
 b=B/f02RE0eCpcXrmf34H226yebusd8o1kq+acaiTg/LcXVgI40mJVRi91B3v/Or19XjCu
 UIRz9imAG7/vXUOupBmqwSWBTuv5BiDEKdVHTk/H6YEXzN9hJUJH5eboEzlZtTRaUItn
 tnK10MgJvcjbWRokaB+gNXIC10rVsY4J3b/KeZMcODAbRjsrbeiBmwXw1FUmqIMtRE/O
 saI38yeS+E3ViBDJsLL1joW/4LZ+UOKjLRoVe9jCt8LG8/Ze6WX54v+XV+AgE0T/WvU7
 ZXa9yZqoY0bsQUJ3X/UgQziPRrik0cKKCHDZTQiC7uUupYMSENtxuxogmyfZgg7lKYCM 4A== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u366j8cyj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:44 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VGVvYr011307; Tue, 31 Oct 2023 17:50:43 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u1euk201v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:43 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHodHj54067636
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:39 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F24435805E;
 Tue, 31 Oct 2023 17:50:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 78DFF58052;
 Tue, 31 Oct 2023 17:50:38 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:38 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>,
 Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH 6/9] kern/ieee1275/init: ppc64: Implement alloc_mem_restricted
Date: Tue, 31 Oct 2023 13:50:28 -0400
Message-ID: <20231031175031.370824-7-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: KSittByx0slHHQvqxTb9eZ6Y08Jwl0AS
X-Proofpoint-GUID: KSittByx0slHHQvqxTb9eZ6Y08Jwl0AS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 spamscore=0
 mlxlogscore=999 impostorscore=0 mlxscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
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

SW1wbGVtZW50IGFsbG9jX21lbV9yZXN0cmljdGVkIHRoYXQgdXNlcyByZWdpb25zX2NsYWltKCkg
Zm9yIG1lbW9yeQphbGxvY2F0aW9uLiBUaGUgaWVlZTEyNzUgbG9hZGVyIHdpbGwgdXNlIHRoaXMg
ZnVuY3Rpb24gb24gUG93ZXJWTQphbmQgUG93ZXJLVk0gYW5kIHRodXMgYXZvaWQgdXNhZ2Ugb2Yg
bWVtb3J5IHRoYXQgaXQgaXMgbm90IGFsbG93ZWQKdG8gdXNlLgoKU2lnbmVkLW9mZi1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpDYzogSGFyaSBCYXRoaW5pIDxoYmF0
aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2FzaCA8cGF2cmFtcHVAaW4uaWJt
LmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KQ2M6IENhcm9s
eW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBNYWhlc2ggU2FsZ2FvbmthciA8
bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhqYWluQGxpbnV4
LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jICAgICAgICB8IDcg
KysrKysrKwogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCB8IDMgKysrCiAy
IGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKaW5k
ZXggNTQyYTRjNTk1Li42YTM1MzJhYTcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUx
Mjc1L2luaXQuYworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKQEAgLTU4NSw2
ICs1ODUsMTMgQEAgcmVnaW9uX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0
X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAgcmV0dXJuIHJldDsKIH0KIAoraW50
CithbGxvY19tZW1fcmVzdHJpY3RlZCAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90
IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCisgICAgICAgICAgICAgICAgICAgICAgdm9p
ZCAqY3R4KQoreworICByZXR1cm4gcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBjdHgp
OworfQorCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9pZWVlMTI3NV9tbV9hZGRfcmVnaW9uIChn
cnViX3NpemVfdCBzaXplLCB1bnNpZ25lZCBpbnQgZmxhZ3MpCiB7CmRpZmYgLS1naXQgYS9pbmNs
dWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMv
aWVlZTEyNzUvYWxsb2MuaAppbmRleCA2YmZkM2Q5ODYuLjE0ZTM3OTA4ZSAxMDA2NDQKLS0tIGEv
aW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAorKysgYi9pbmNsdWRlL2dydWIv
cG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCkBAIC0xNCw0ICsxNCw3IEBAIHN0cnVjdCByZWdpb25z
X2NsYWltX3JlcXVlc3QgewogICBncnViX3NpemVfdCBhbGlnbjsgICAgICAvKiBhbGlnbm1lbnQg
cmVzdHJpY3Rpb25zICovCiB9OwogCitpbnQgRVhQT1JUX0ZVTkMoYWxsb2NfbWVtX3Jlc3RyaWN0
ZWQpIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLAorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsIHZvaWQg
KmN0eCk7CisKICNlbmRpZiAvKiBHUlVCX1BPV0VSUENfSUVFRTEyNzVfQUxMT0NfSEVBREVSICov
Ci0tIAoyLjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
