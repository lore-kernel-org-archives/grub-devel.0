Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C560C77B7C
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 18:58:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTmME-0001JZ-Rz; Mon, 23 Jun 2025 14:57:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uTmM9-0001IP-J3
 for grub-devel@gnu.org; Mon, 23 Jun 2025 14:57:25 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uTmM7-0003Ra-FF
 for grub-devel@gnu.org; Mon, 23 Jun 2025 14:57:25 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGG10q018218;
 Mon, 23 Jun 2025 18:57:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=/h23zx
 Dw7SjK9dURueiUmoe1yy80+6y4jBDTG7aOE/c=; b=Pnq4BnvUvFuNXTjaBJpNOA
 fQCTeSIEjWodZl5WHSeUDT7wDrpktE+dkMAVTH3OC0ZsGu9AZSCIE4xphicq9bF7
 Y3Iyzzk3X4gGJyw/d7FKTbUytiH5UHk+WQQEHpIEqg+tHCxf7WZRZAwDaS7uOKd1
 dk6fUILlVnvIDm2P79ft81Lm4KVMADBQxxGi2Xnc4ZLC0ylQMxMpDxJKaqfZmyum
 YGNymxicbX+WigYEr+oRLAOiYfL3q7Gsgf84RkyKPQ9nCcRUemAiCcvwn894piVn
 zgcs/8asq5fqSoSWURvOwddhfBqF7rqojfFx761bpC1niI3nt9Rmmkn/aUHTj5nA
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47dk63m1wh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Jun 2025 18:57:19 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55NHrj2d002512;
 Mon, 23 Jun 2025 18:57:19 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47e8jm0589-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Jun 2025 18:57:19 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55NIvImJ16253646
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Jun 2025 18:57:18 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4BBC758059;
 Mon, 23 Jun 2025 18:57:18 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EA7A05805D;
 Mon, 23 Jun 2025 18:57:17 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 23 Jun 2025 18:57:17 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 24 Jun 2025 00:27:17 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] loader/i386/pc/linux: Fix resource leak
In-Reply-To: <20250623174601.1082626-1-lidong.chen@oracle.com>
References: <20250623174601.1082626-1-lidong.chen@oracle.com>
Message-ID: <05fe6a2060f841fdc1ace2ca6f58ff1d@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDExOSBTYWx0ZWRfX/DD6pkYDKa9P
 e2+QVbzsqrKlXuS7WDgoguFLgb31tgPDlQ3NNvD/VfDnJOcGAqjTqRNTH1tIwarlCpdPCP61WET
 XxdY/K4umN8e9L8t7elNP4GHMSwqx2ug6+VXhrSV3a/LHj7dbbppG740Qm3jGMcPlvTyphe3eWT
 1m7dJgUscfHIQScuIgj338bzXJEyRCnMbGazaOvX+Kelg+1MUJ9HoPR3KODiwXncKimm+QlpBll
 8XWZU1Py2/anvxoeMHUn5swwjb9Mo9DfTjvpwiqMLj4pcAV6d4sOLHK1jdrWJOcoJY5343o3EQL
 hPYnWS2WNaE0AAFplOpACMixd5D5Zqc4U7DXvbptEQPB92rC2MJJGtsndnQIUoJcH26siOdSULy
 qbv/w2+UVeFlPmgiZexghqbmW7oFzge8wSO/uLzvLu057vIlUZiqIzn/wVZP0dO1KHUNqZNn
X-Proofpoint-ORIG-GUID: 8cdtljR9kKEspofk5QeLCRFjXlm1F9JJ
X-Proofpoint-GUID: 8cdtljR9kKEspofk5QeLCRFjXlm1F9JJ
X-Authority-Analysis: v=2.4 cv=BfvY0qt2 c=1 sm=1 tr=0 ts=6859a38f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8
 a=fZ-xwSxHM3Rlru113QIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_05,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 priorityscore=1501
 lowpriorityscore=0 clxscore=1015 suspectscore=0 adultscore=0 spamscore=0
 impostorscore=0 mlxlogscore=999 malwarescore=0 phishscore=0 bulkscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506230119
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0wNi0yMyAyMzoxNiwgTGlkb25nIENoZW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4g
SW4gZ3J1Yl9jbWRfaW5pdHJkKCksIG1lbW9yeSBpcyBhbGxvY2F0ZWQgZm9yIHZhcmlhYmxlIGlu
aXRyZF9jdHgKPiBiZWZvcmUgY2FsbGluZyBncnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hbGln
bl9zYWZlKCkuIFdoZW4gdGhlCj4gZnVuY3Rpb24gY2FsbCBmYWlscywgaW5pdHJkX2N0eCBzaG91
bGQgYmUgZnJlZWQgYmVmb3JlIGV4aXRpbmcKPiBncnViX2NtZF9pbml0cmQoKS4KPiAKPiBGaXhl
czogQ0lEIDQ3Mzg1Mgo+IAo+IFNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hl
bkBvcmFjbGUuY29tPgoKaXQgbG9va3MgZ29vZC4uCgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3Vw
cHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgoKPiAtLS0KPiAgZ3J1Yi1jb3JlL2xvYWRl
ci9pMzg2L3BjL2xpbnV4LmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigr
KSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYv
cGMvbGludXguYyAKPiBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9saW51eC5jCj4gaW5kZXgg
NGFkZWVlOWFlLi4wYzJhNGFlNTEgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2
L3BjL2xpbnV4LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvbGludXguYwo+IEBA
IC00NTcsNyArNDU3LDcgQEAgZ3J1Yl9jbWRfaW5pdHJkIChncnViX2NvbW1hbmRfdCBjbWQgX19h
dHRyaWJ1dGVfXwo+ICgodW51c2VkKSksCj4gICAgICBlcnIgPSBncnViX3JlbG9jYXRvcl9hbGxv
Y19jaHVua19hbGlnbl9zYWZlIChyZWxvY2F0b3IsICZjaCwKPiBhZGRyX21pbiwgYWRkcl9tYXgs
IHNpemUsCj4gIAkJCQkJCSAweDEwMDAsIEdSVUJfUkVMT0NBVE9SX1BSRUZFUkVOQ0VfSElHSCwg
MCk7Cj4gICAgICBpZiAoZXJyKQo+IC0gICAgICByZXR1cm4gZXJyOwo+ICsgICAgICBnb3RvIGZh
aWw7Cj4gICAgICBpbml0cmRfY2h1bmsgPSBnZXRfdmlydHVhbF9jdXJyZW50X2FkZHJlc3MgKGNo
KTsKPiAgICAgIGluaXRyZF9hZGRyID0gZ2V0X3BoeXNpY2FsX3RhcmdldF9hZGRyZXNzIChjaCk7
Cj4gICAgfQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
