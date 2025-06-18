Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17C79C71157
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 04:41:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRkbr-00035K-DV; Wed, 18 Jun 2025 00:41:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uRkbo-000353-Sb
 for grub-devel@gnu.org; Wed, 18 Jun 2025 00:41:13 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uRkbm-0004yw-Me
 for grub-devel@gnu.org; Wed, 18 Jun 2025 00:41:12 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55HJLOvS000966;
 Wed, 18 Jun 2025 04:40:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=eSiitv
 HugtELtAX3LW71cQDtwNsvmQNFBdqVlUIfVec=; b=mi2feDDSB7MWEuVeadRfpw
 SUtD+UNDYxDottHE8qxpW3F6Yn2me677mKL/cMoTtB91gDvN4+DmtpGYzPXDmV4s
 gRFBPZ6uvLdk8UVBBtOBTXu0QKEZBrhs2tvgBK3Dn+zxQCA/HxR7Ss5jYI7Nr9s2
 P/eWGClDTpc96QoTLM3y6RhbVtiKcucvgaocKfG2ZNpNTd3dExSaGamZwyI7G3/+
 gw96Dbhf/G4lQrAM3bBKw2uhcVVM/POU5fj7kq3nmlYRqwcmOJ1a7xGZrmmt6tqe
 RXrTn8X45SxbJdFMyZLwaXWV6z3anOir5L3Rz3Q8BcuD4tSjjgebF2vdQulLmS3Q
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47beest2d1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Jun 2025 04:40:47 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 55I4ap42010596;
 Wed, 18 Jun 2025 04:40:47 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47beest2d0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Jun 2025 04:40:47 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55I4Z2Pw005492;
 Wed, 18 Jun 2025 04:40:46 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 479mwm72ye-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Jun 2025 04:40:46 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55I4ejuD15991404
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Jun 2025 04:40:45 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5AC4A58056;
 Wed, 18 Jun 2025 04:40:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0F2885803F;
 Wed, 18 Jun 2025 04:40:45 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Jun 2025 04:40:44 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 18 Jun 2025 10:10:44 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, rudi@heitbaum.com, phcoder@gmail.com, Andrew
 Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 2/2] util/grub-protect: Correct uninit 'err' Variable
In-Reply-To: <20250618015826.270234-3-adhamilt@gmail.com>
References: <20250618015826.270234-1-adhamilt@gmail.com>
 <20250618015826.270234-3-adhamilt@gmail.com>
Message-ID: <d5cbc18e51640afd6d48702bb61154a2@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: dNW7SoyaKScFfUmBacmkm9-2B_vmZb8z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjE4MDAzMyBTYWx0ZWRfXyUc9darMhn88
 jlbG/vaM8HsUV6eqfnMWpt5iuvufQ4X5fn3FnGKeRwpggAM2CxWOrik/CpVkKdLRmbSvFn+9+lX
 lKSoeRxfPkg2chdCIgT0yTXqsRz3IK3fJgN5VJ7pbZECdAjArRBlS/tlFjbCBIauYc0/VGl1WMb
 rlQzutDKbC+y7NW3pgQuJPfuI4Ki66UE7saA4ZZjWCCyKwoP6phgGWTZ1jMlZB+uz5NLV5IVG9t
 EOzrrF+3ngnUsk11EdCWnj4cRcXlGIYoFYcYK6ItAR1U4KAY1QN0eovwbnBMq1sS40Cyqc8sTNC
 K3rDte8FUcA2YUzp4cP4gmXsInsP5dp6HtzspRJb2dc/moptYQLgh2ayDVFAT1MvyyMRRSMvIMv
 YiOufmvChX0DzgJSOCHg3qlzS/ywdtFy5OrVQM4FxMJv4NNsBPXSOP/o75YtaL5A7oNiO1XP
X-Authority-Analysis: v=2.4 cv=PrSTbxM3 c=1 sm=1 tr=0 ts=6852434f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=iZuSOKpRqvZR4wce5egA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: ehQ3sijOJ_fp-Pra8VbfZteZ24NyHw3f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-18_01,2025-06-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 mlxlogscore=990
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 malwarescore=0 mlxscore=0 lowpriorityscore=0 impostorscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506180033
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gMjAyNS0wNi0xOCAwNzoyOCwgQW5kcmV3IEhhbWlsdG9uIHdyb3RlOgo+IEluIGZ1bmN0aW9u
IHByb3RlY3RfdHBtMl9leHBvcnRfdHBtMmtleSwgdGhlICdlcnInIHZhcmlhYmxlCj4gaXMgdW5p
bml0aWFsaXplZCBpbiB0aGUgbm9ybWFsIChlcnJvciBmcmVlKSBwYXRoLCBzbyBlbnN1cmUgdGhp
cwo+IGRlZmF1bHRzIHRvIEdSVUJfRVJSX05PTkUuCj4gCj4gVGhpcyBjYXVzZXMgdGhlIEdSVUIg
YnVpbGQgdG8gZmFpbCB3aXRoIGNsYW5nIChvYnNlcnZlZCB3aXRoCj4gY2xhbmctMTQpLgo+IAo+
IEZpeGVzOiA1OTM0YmY1MWMgKHV0aWwvZ3J1Yi1wcm90ZWN0OiBTdXBwb3J0IE5WIGluZGV4IG1v
ZGUpCj4gCj4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5j
b20+CgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgoKPiAtLS0KPiAgdXRpbC9ncnViLXByb3RlY3QuYyB8IDIgKy0KPiAgMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL3V0aWwv
Z3J1Yi1wcm90ZWN0LmMgYi91dGlsL2dydWItcHJvdGVjdC5jCj4gaW5kZXggZDUzYzI1NzJkLi44
NjhlYjc2YjkgMTAwNjQ0Cj4gLS0tIGEvdXRpbC9ncnViLXByb3RlY3QuYwo+ICsrKyBiL3V0aWwv
Z3J1Yi1wcm90ZWN0LmMKPiBAQCAtNzAzLDcgKzcwMyw3IEBAIHByb3RlY3RfdHBtMl9leHBvcnRf
dHBtMmtleSAoY29uc3QgcHJvdGVjdF9hcmdzX3QKPiAqYXJncywgdHBtMl9zZWFsZWRfa2V5X3Qg
KnNlYWwKPiAgICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlciBwcml2X2J1ZjsKPiAgICBpbnQgaTsK
PiAgICBpbnQgcmV0Owo+IC0gIGdydWJfZXJyX3QgZXJyOwo+ICsgIGdydWJfZXJyX3QgZXJyID0g
R1JVQl9FUlJfTk9ORTsKPiAKPiAgICBpZiAoZGVyX2J1ZiA9PSBOVUxMKQo+ICAgICAgcmV0dXJu
IEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
