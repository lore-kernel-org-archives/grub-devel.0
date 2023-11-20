Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71A8EC5AD4C
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 14:51:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r55bj-00012S-QC; Mon, 20 Nov 2023 09:50:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bZ-0000rg-Ot
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:34 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bX-0008LA-Ey
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:29 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKEiJVe032539; Mon, 20 Nov 2023 14:50:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=FB9OaReECvkimEVmVuf41yiD8+T4M4tI97VRszVa2aM=;
 b=IOBOqVGJWvJsDqNP5pqoHSQReFH/hjhykkE55loBn3rcITAWBjbKJjjy7r5dXZwt6PBj
 PFLazrjaSPoWEpdygh1T4g7plQyZGfBo9w9ZYSjqUs3Y+hEAnFNPnryzdqJYsYJvnTw8
 KpeZnA8OS69oFVsjAvvOLQ/RWDIWb/4xCElxISFBpAFSUJ6/AKkkO98+Pn4IHsZ8MNlM
 5Ylt14vmCIeMB5znx0/4Q0cs7IrwEoiXZL3pqJ0Mi7mFPUc6eCPnymc0PO6BffbHiAzv
 Cwwj6ELP5Fw2lNztWsLYPZEaOUmR0kDKrFtTphFWBO8HuZlC6akV7hRsqmUS/MZm7G74 aw== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ug9fp84w4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:19 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKDSOHF013923; Mon, 20 Nov 2023 14:50:18 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3uf9tk1e16-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:18 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AKEoEig22020798
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 14:50:15 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BD32F58055;
 Mon, 20 Nov 2023 14:50:14 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2CDBB5805D;
 Mon, 20 Nov 2023 14:50:14 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 20 Nov 2023 14:50:14 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 05/10] kern/ieee1275/init: ppc64: Rename regions_claim to
 grub_regions_claim
Date: Mon, 20 Nov 2023 09:50:02 -0500
Message-ID: <20231120145007.2428394-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231120145007.2428394-1-stefanb@linux.ibm.com>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: w84j1ZN21ASUs5m-UdMffVZ2HJv_-9GK
X-Proofpoint-ORIG-GUID: w84j1ZN21ASUs5m-UdMffVZ2HJv_-9GK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_14,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0
 phishscore=0 bulkscore=0 mlxlogscore=999 adultscore=0 clxscore=1015
 priorityscore=1501 impostorscore=0 mlxscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311200103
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

UmVuYW1lIHJlZ2lvbnNfY2xhaW0oKSB0byBncnViX3JlZ2lvbnNfY2xhaW0oKSB0byBtYWtlIGl0
IGF2YWlsYWJsZSBmb3IKbWVtb3J5IGFsbG9jYXRpb24uIFRoZSBpZWVlMTI3NSBsb2FkZXIgd2ls
bCB1c2UgdGhpcyBmdW5jdGlvbiBvbiBQb3dlclZNCmFuZCBLVk0gb24gUG93ZXIgYW5kIHRodXMg
YXZvaWQgdXNhZ2Ugb2YgbWVtb3J5IHRoYXQgaXQgaXMgbm90IGFsbG93ZWQKdG8gdXNlLgoKU2ln
bmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KQ2M6IEhhcmkgQmF0
aGluaSA8aGJhdGhpbmlAbGludXguaWJtLmNvbT4KQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJh
bXB1QGluLmlibS5jb20+CkNjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+
CkNjOiBDYXJvbHluIFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgpDYzogTWFoZXNoIFNh
bGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgpDYzogU291cmFiaCBKYWluIDxzb3VyYWJo
amFpbkBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAg
ICAgICAgfCAxMCArKysrKy0tLS0tCiBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxv
Yy5oIHwgIDMgKysrCiAyIGZpbGVzIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKaW5kZXggZDcxZDRiNjgyLi41ZDlkODZjMTIgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYworKysgYi9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMKQEAgLTMxOCw5ICszMTgsOSBAQCBjb3VudF9mcmVlIChncnVi
X3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlw
ZSwKICAgcmV0dXJuIDA7CiB9CiAKLXN0YXRpYyBpbnQKLXJlZ2lvbnNfY2xhaW0gKGdydWJfdWlu
dDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAot
CSAgICAgICB2b2lkICpkYXRhKQoraW50CitncnViX3JlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0
X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sCisJCSAgICBncnViX21lbW9yeV90eXBlX3QgdHlw
ZSwgdm9pZCAqZGF0YSkKIHsKICAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCAqcmNyID0g
ZGF0YTsKICAgZ3J1Yl91aW50NjRfdCBsaW51eF9ybW9fc2F2ZTsKQEAgLTU1NSw3ICs1NTUsNyBA
QCBoZWFwX2luaXQgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJf
bWVtb3J5X3R5cGVfdCB0eXBlLAogICB9OwogICBpbnQgcmV0OwogCi0gIHJldCA9IHJlZ2lvbnNf
Y2xhaW0gKGFkZHIsIGxlbiwgdHlwZSwgJnJjcik7CisgIHJldCA9IGdydWJfcmVnaW9uc19jbGFp
bSAoYWRkciwgbGVuLCB0eXBlLCAmcmNyKTsKIAogICAqKGdydWJfdWludDMyX3QgKikgZGF0YSA9
IHJjci50b3RhbDsKIApAQCAtNTczLDcgKzU3Myw3IEBAIHJlZ2lvbl9jbGFpbSAoZ3J1Yl91aW50
NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAg
IH07CiAgIGludCByZXQ7CiAKLSAgcmV0ID0gcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBl
LCAmcmNyKTsKKyAgcmV0ID0gZ3J1Yl9yZWdpb25zX2NsYWltIChhZGRyLCBsZW4sIHR5cGUsICZy
Y3IpOwogCiAgICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhID0gcmNyLnRvdGFsOwogCmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oIGIvaW5jbHVkZS9ncnVi
L3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAppbmRleCBmMDQ3MzhjMmMuLmM3ZmVlNTVkZiAxMDA2
NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAorKysgYi9pbmNs
dWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCkBAIC0zMyw0ICszMyw3IEBAIHN0cnVj
dCByZWdpb25zX2NsYWltX3JlcXVlc3QgewogICBncnViX3NpemVfdCBhbGlnbjsgICAgICAvKiBh
bGlnbm1lbnQgcmVzdHJpY3Rpb25zICovCiB9OwogCitpbnQgRVhQT1JUX0ZVTkMoZ3J1Yl9yZWdp
b25zX2NsYWltKSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwKKwkJCQkg
ICAgIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLCB2b2lkICpkYXRhKTsKKwogI2VuZGlmIC8qIEdS
VUJfUE9XRVJQQ19JRUVFMTI3NV9BTExPQ19IRUFERVIgKi8KLS0gCjIuMjUuMQoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
