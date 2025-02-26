Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4107C021A4
	for <grub-devel@archiver.kernel.org>; Wed, 26 Feb 2025 04:45:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tn9I2-00059t-LM; Tue, 25 Feb 2025 23:44:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tn9I1-00059a-2Z
 for grub-devel@gnu.org; Tue, 25 Feb 2025 23:44:57 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tn9Hy-0007lY-72
 for grub-devel@gnu.org; Tue, 25 Feb 2025 23:44:56 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51Q21QXZ009747;
 Wed, 26 Feb 2025 04:44:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=6KxnKh
 MxBNUTXEbGJKzVUbpgTSjKiCuouVI/zu03wnk=; b=Uw+xVvCAN2XeS8zgZcIYdJ
 sS3QXBtkpY8sZ94gfOc6Z6gCaMhMu/eM1eZ1vGpr+VfaVA4u6FPtxdZp59OxyhKe
 caNXvangWkMatjwJIOYLOdvpS32j9IAMgyZC9iXVaF+rF6HzMVL10dyf//2OHvWY
 uGxbPFkyF2fbep4N1D+Uudq3UvvxesXyZIwzm+NCmaCi9/64kQBjZBztDIHnJ7+B
 IwrXip/jZlLebOQhNFKFcfz2o0ovnhG1BxH42uNX8/G9gEDWEHvZW7JPFOZoUaAE
 fstGTwDkj3dRdKL70iV1v93yTws+XxzMQlCtwazdYNZNp1py9WY6zKMVl7vhVqdg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 451ssyghbn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Feb 2025 04:44:51 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 51Q4h4KG027396;
 Wed, 26 Feb 2025 04:44:51 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 44ytdkgpky-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Feb 2025 04:44:51 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 51Q4inDH26083872
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Feb 2025 04:44:49 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 82D3E58060;
 Wed, 26 Feb 2025 04:44:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 283CD5803F;
 Wed, 26 Feb 2025 04:44:49 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Feb 2025 04:44:49 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 26 Feb 2025 10:14:48 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v1 15/21] ieee1275: Read the DB and DBX secure boot
 variables
In-Reply-To: <b286b796-692d-4193-a44e-96be92682678@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-16-sudhakar@linux.ibm.com>
 <b286b796-692d-4193-a44e-96be92682678@linux.ibm.com>
Message-ID: <e725c4b44fbc0c37479d5e3441d3f605@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: BbXF4HvAxpc6V9NYYF6NS0ACcLSlHtbI
X-Proofpoint-GUID: BbXF4HvAxpc6V9NYYF6NS0ACcLSlHtbI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-25_08,2025-02-25_03,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 mlxlogscore=943
 suspectscore=0 adultscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 spamscore=0 mlxscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502100000 definitions=main-2502260033
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNC0xMi0zMSAwNDozNCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiBPbiAxMi8xOC8yNCA5
OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4+IElmIHNlY3VyZSBib290IGlzIGVu
YWJsZWQgd2l0aCBQS1MsIGl0IHdpbGwgcmVhZCBzZWN1cmUgYm9vdCB2YXJpYWJsZXMKPj4gc3Vj
aCBhcyBkYiBhbmQgZGJ4IGZyb20gUEtTIGFuZCBleHRyYWN0IGNlcnRpZmljYXRlcyBmcm9tIEVT
TC4KPj4gSXQgd291bGQgYmUgc2F2ZWQgaW4gdGhlIHBsYXRmb3JtIGtleXN0b3JlIGJ1ZmZlciwg
YW5kCj4gCj4gV2hhdCBpcyAnaXQnLiBUaGUgY2VydGlmaWNhdGVzIHdvdWxkIGJlIHNhdmVkIC4u
LiA/Cj4gCj4+IHRoZSBhcHBlbmRlZHNpZyAobW9kdWxlKSB3b3VsZCByZWFkIGl0IGxhdGVyIHRv
IGV4dHJhY3QKPj4gdGhlIGNlcnRpZmljYXRlJ3MgZGV0YWlscy4KPiAKPiBjZXJ0aWZjYXRlcycg
Pwo+IAo+PiAKPj4gSW4gdGhlIGZvbGxvd2luZyBzY2VuYXJpb3MsIHN0YXRpYyBrZXkgbW9kZSB3
aWxsIGJlIGFjdGl2YXRlZDoKPj4gICAxLiBXaGVuIHNlY3VyZSBib290IGlzIGVuYWJsZWQgd2l0
aCBzdGF0aWMKPiAKPiBzdGF0aWMga2V5cyA/Cj4gCj4+ICAgMi4gV2hlbiBTQiBWZXJzaW9uIGlz
IHVuYXZhaWxhYmxlIGJ1dCBTZWN1cmUgQm9vdCBpcyBlbmFibGVkCj4+ICAgMy4gV2hlbiBQS1Mg
c3VwcG9ydCBpcyB1bmF2YWlsYWJsZSBidXQgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZAo+IAo+IFNl
Y3VyZSBCb290Cj4gCj4+IAo+PiBOb3RlOi0KPj4gCj4+IFNCIFZlcnNpb24gLSBzZWN1cmUgYm9v
dCBtb2RlCj4gCj4gU2VjdXJlIEJvb3QKPiAKPj4gMSAtIFBLUwo+PiAwIC0gc3RhdGljIGtleSAo
ZW1iZWRlZCBrZXkpCgpUaGFuayB5b3UgU3RlZmFuLiBGaXhlZCBpdC4KClRoYW5rcywKU3VkaGFr
YXIgS3VwcHVzYW15CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
