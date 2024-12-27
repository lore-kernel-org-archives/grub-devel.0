Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CDCFE7718B
	for <grub-devel@archiver.kernel.org>; Fri, 27 Dec 2024 15:13:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tRC1h-0000Ih-5E; Fri, 27 Dec 2024 10:13:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRC1d-0000I1-Bg
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:13:18 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRC1b-00010C-Nt
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:13:17 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BR85poj004482;
 Fri, 27 Dec 2024 15:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=326Nx+
 a6wqyQ2kHqSgEm1YVSJuyGQOYSyhXLhQDP+1E=; b=nMZ7mhXJyzuPK6kBjtHw7U
 8KbCR+gNttQa8BpC465KSFiaeJxtbK6CymmqwmTe+rQjbonMoFc0r0I2DiNifpYr
 qRcpuHz6aBnWqs9CTmr44ThBcSRbnpb5teLz6PqQINoProm6TxOKm6EcF8ExE7JX
 z3VXMOz4YZOgL/Jduf9H4TRR9sQIGBH7lyzIQJShckM4QV5AUH7mPrv2G+7XLU8K
 NJE7dmskve3FgDyA2jgjKPyLlOhJR1SaucouijA3js9I4M+H2RcSx2puDPjaUuA6
 B+AYYLtAGxl1ms/jzsNMj4jGMRcLnvnQjwYnr29gK92P9x+hG1Kp8R/6Ov4Pd9yw
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43sre2h9f0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:13:12 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BRDm2i2029683;
 Fri, 27 Dec 2024 15:13:12 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43p9gkx794-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:13:11 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BRFDA0r18154092
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Dec 2024 15:13:10 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CCECC58051;
 Fri, 27 Dec 2024 15:13:10 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4558E5805A;
 Fri, 27 Dec 2024 15:13:10 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 27 Dec 2024 15:13:10 +0000 (GMT)
Message-ID: <95a90a19-7337-429a-8fb5-efded3d02a75@linux.ibm.com>
Date: Fri, 27 Dec 2024 10:13:09 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 06/21] crypto: move storage for grub_crypto_pk_* to
 crypto.c
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-7-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-7-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: qHv7NzGuhit51kVcAH2DXPZj6gz4blwV
X-Proofpoint-GUID: qHv7NzGuhit51kVcAH2DXPZj6gz4blwV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 lowpriorityscore=0 malwarescore=0 mlxlogscore=999 adultscore=0 spamscore=0
 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015 priorityscore=1501
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412270127
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

CgpPbiAxMi8xOC8yNCA5OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gRnJvbTog
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gVGhlIHdheSBnY3J5X3JzYSBhbmQg
ZnJpZW5kcyAodGhlIGFzeW1tZXRyaWMgY2lwaGVycykgYXJlIGxvYWRlZCBmb3IgdGhlCj4gcGdw
IG1vZHVsZSBpcyBhIGJpdCBxdWlya3kuCj4gCj4gaW5jbHVkZS9ncnViL2NyeXB0by5oIGNvbnRh
aW5zOgo+ICAgIGV4dGVybiBzdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19yc2E7
Cj4gCj4gY29tbWFuZHMvcGdwLmMgY29udGFpbnMgdGhlIGFjdHVhbCBzdG9yYWdlOgo+ICAgIHN0
cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKPiAKPiBBbmQgdGhlIG1vZHVs
ZSBpdHNlbGYgc2F2ZXMgdG8gdGhlIHN0b3JhZ2UgaW4gcGdwLmM6Cj4gICAgR1JVQl9NT0RfSU5J
VChnY3J5X3JzYSkKPiAgICB7Cj4gICAgICBncnViX2NyeXB0b19wa19yc2EgPSAmX2djcnlfcHVi
a2V5X3NwZWNfcnNhOwo+ICAgIH0KPiAKPiBUaGlzIGlzIGFubm95aW5nOiBnY3J5X3JzYSBub3cg
aGFzIGEgZGVwZW5kZW5jeSBvbiBwZ3AhCj4gCj4gV2Ugd2FudCB0byBiZSBhYmxlIHRvIGJyaW5n
IGluIGdjcnlfcnNhIHdpdGhvdXQgYnJpbmdpbmcgaW4gUEdQLAo+IHNvIG1vdmUgdGhlIHN0b3Jh
Z2UgdG8gY3J5cHRvLmMuCj4gCj4gUHJldmlvdXNseSwgZ2NyeV9yc2EgZGVwZW5kZWQgb24gcGdw
IGFuZCBtcGkuIE5vdyBpdCBkZXBlbmRzIG9uCj4gY3J5cHRvIGFuZCBtcGkuIEFzIHBncCBkZXBl
bmRzIG9uIGNyeXB0bywgdGhpcyBkb2Vzbid0IGFkZCBhbnkgbmV3Cj4gbW9kdWxlIGRlcGVuZGVu
Y2llcyB1c2luZyB0aGUgUEdQIHZlcmZpZXIuCj4gCj4gW0ZXSVcsIHRoZSBzdG9yeSBpcyBkaWZm
ZXJlbnQgZm9yIHRoZSBzeW1tZXRyaWMgY2lwaGVycy4gY3J5cHRvZGlzawo+IGFuZCBmcmllbmRz
ICh6ZnMgZW5jcnlwdGlvbiBldGMpIHVzZSBncnViX2NyeXB0b19sb29rdXBfY2lwaGVyX2J5X25h
bWUoKQo+IHRvIGdldCBhIGNpcGhlciBoYW5kbGUuIFRoYXQgZGVwZW5kcyBvbiBncnViX2NpcGhl
cnMgYmVpbmcgcG9wdWxhdGVkCj4gYnkgcGVvcGxlIGNhbGxpbmcgZ3J1Yl9jaXBoZXJfcmVnaXN0
ZXIuIGltcG9ydF9nY3J5LnB5IGVuc3VyZXMgdGhhdCB0aGUKPiBzeW1tZXRyaWMgY2lwaGVycyBj
YWxsIGl0Ll0KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5l
dD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4Lmli
bS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUvY29tbWFuZHMvcGdwLmMgfCA0IC0tLS0KPiAgIGdy
dWItY29yZS9saWIvY3J5cHRvLmMgICB8IDQgKysrKwo+ICAgMiBmaWxlcyBjaGFuZ2VkLCA0IGlu
c2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9j
b21tYW5kcy9wZ3AuYyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwo+IGluZGV4IGIwODRkYzlh
Mi4uYTQ1YzIyMTNjIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwo+ICsr
KyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwo+IEBAIC0xNDcsMTAgKzE0Nyw2IEBAIGNvbnN0
IGNoYXIgKmhhc2hlc1tdID0gewo+ICAgICBbMHgwYl0gPSAic2hhMjI0Igo+ICAgfTsKPiAgIAo+
IC1zdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19kc2E7Cj4gLXN0cnVjdCBnY3J5
X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2VjZHNhOwo+IC1zdHJ1Y3QgZ2NyeV9wa19zcGVjICpn
cnViX2NyeXB0b19wa19yc2E7Cj4gLQo+ICAgc3RhdGljIGludAo+ICAgZHNhX3BhZCAoZ2NyeV9t
cGlfdCAqaG1waSwgZ3J1Yl91aW50OF90ICpodmFsLAo+ICAgCSBjb25zdCBnY3J5X21kX3NwZWNf
dCAqaGFzaCwgc3RydWN0IGdydWJfcHVibGljX3N1YmtleSAqc2spOwo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbGliL2NyeXB0by5jIGIvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYwo+IGluZGV4IDM5
NmY3NjQxMC4uZDUzZGRiZTJjIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIvY3J5cHRvLmMK
PiArKysgYi9ncnViLWNvcmUvbGliL2NyeXB0by5jCj4gQEAgLTEyMSw2ICsxMjEsMTAgQEAgZ3J1
Yl9tZF91bnJlZ2lzdGVyIChnY3J5X21kX3NwZWNfdCAqY2lwaGVyKQo+ICAgICAgICAgfQo+ICAg
fQo+ICAgCj4gK3N0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2RzYTsKPiArc3Ry
dWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZWNkc2E7Cj4gK3N0cnVjdCBnY3J5X3Br
X3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKPiArCj4gICB2b2lkCj4gICBncnViX2NyeXB0b19o
YXNoIChjb25zdCBnY3J5X21kX3NwZWNfdCAqaGFzaCwgdm9pZCAqb3V0LCBjb25zdCB2b2lkICpp
biwKPiAgIAkJICBncnViX3NpemVfdCBpbmxlbikKClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2Vy
IDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
