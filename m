Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3456E7718B
	for <grub-devel@archiver.kernel.org>; Fri, 27 Dec 2024 15:07:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tRBvM-0007Vj-43; Fri, 27 Dec 2024 10:06:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRBvK-0007V6-Rm
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:06:46 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRBvJ-0000HS-GS
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:06:46 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BR864iH004704;
 Fri, 27 Dec 2024 15:06:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=MckAcP
 s3Kv+PnookjHW4O4VMb6h3ru0qDD+ZctYre8w=; b=C5Ei/C62EbfxLGLaWgju3a
 gYplPGbCi5ZjhiEO8Mo8fefJ4/0LZRVaz0hSA0/hpIAyh4XJak1QkV5OJlHsejol
 LVfUiHhZpScrlkcXXq9iaW6tmhE/hqV86VWgTBRlqEkAsfB0gvflLryufDX6JlS8
 GXYF7QQCt1V2KWMd98QI2bTfbLzcum/4txtJ2GYS/snp+qarYTjkHcbVulhqdsZD
 IyPsu/qHxt3j7WXbN/+vmWRJzaquf6/CI4PwEiuS6qZ8QIHi6eJhWlvgEleZyNgQ
 jjPYvmCDBa5+T/wHBJHxxil6cb8yLHCXU0BL7dwUw8AOqXVvGnYaUFciFGgXIQWA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43sre2h8uh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:06:42 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BRD1Bp9020581;
 Fri, 27 Dec 2024 15:06:42 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43p8cypck3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:06:42 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BRF6fJY27263736
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Dec 2024 15:06:41 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1DF635805C;
 Fri, 27 Dec 2024 15:06:41 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8317258051;
 Fri, 27 Dec 2024 15:06:40 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 27 Dec 2024 15:06:40 +0000 (GMT)
Message-ID: <54d12f70-688a-4397-aa4d-1a0d560c40d4@linux.ibm.com>
Date: Fri, 27 Dec 2024 10:06:40 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 04/21] dl: provide a fake grub_dl_set_persistent for
 the emu target
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-5-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-5-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: TC8VvO4FF3Dw1AEZJayQkDeJWHxhOpc2
X-Proofpoint-GUID: TC8VvO4FF3Dw1AEZJayQkDeJWHxhOpc2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 lowpriorityscore=0 malwarescore=0 mlxlogscore=906 adultscore=0 spamscore=0
 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1011 priorityscore=1501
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
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gVHJ5aW5nIHRvIHN0YXJ0IGdydWIt
ZW11IHdpdGggYSBtb2R1bGUgdGhhdCBjYWxscyBncnViX2RsX3NldF9wZXJzaXN0ZW50Cj4gd2ls
bCBjcmFzaCBiZWNhdXNlIGdydWItZW11IGZha2VzIG1vZHVsZXMgYW5kIHBhc3NlcyBOVUxMIHRv
IHRoZSBtb2R1bGUKPiBpbml0IGZ1bmN0aW9uLgo+IAo+IFByb3ZpZGUgYW4gZW1wdHkgZnVuY3Rp
b24gZm9yIHRoZSBlbXUgY2FzZS4KPiAKPiBGaXhlczogZWU3ODA4ZTIxOTdjIChkbDogQWRkIHN1
cHBvcnQgZm9yIHBlcnNpc3RlbnQgbW9kdWxlcykKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0
ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkg
PHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgoKUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KCj4gLS0tCj4gICBpbmNsdWRlL2dydWIvZGwuaCB8IDExICsr
KysrKysrKysrCj4gICAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvZGwuaCBiL2luY2x1ZGUvZ3J1Yi9kbC5oCj4gaW5kZXggNzUw
ZmM4ZDNkLi5mYjQ0NzY3OTcgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2RsLmgKPiArKysg
Yi9pbmNsdWRlL2dydWIvZGwuaAo+IEBAIC0yNDIsMTEgKzI0MiwyMiBAQCBncnViX2RsX2dldCAo
Y29uc3QgY2hhciAqbmFtZSkKPiAgICAgcmV0dXJuIDA7Cj4gICB9Cj4gICAKPiArI2lmZGVmIEdS
VUJfTUFDSElORV9FTVUKPiArLyoKPiArICogVW5kZXIgZ3J1Yi1lbXUsIG1vZHVsZXMgYXJlIGZh
a2VkIGFuZCBOVUxMIGlzIHBhc3NlZCB0byBHUlVCX01PRF9JTklULgo+ICsgKiBTbyB3ZSBmYWtl
IHRoaXMgb3V0IHRvIGF2b2lkIGEgTlVMTCBkZXJlZi4KPiArICovCj4gK3N0YXRpYyBpbmxpbmUg
dm9pZAo+ICtncnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2RsX3QgbW9kIF9fYXR0cmlidXRl
X18oKHVudXNlZCkpKQo+ICt7Cj4gK30KPiArI2Vsc2UKPiAgIHN0YXRpYyBpbmxpbmUgdm9pZAo+
ICAgZ3J1Yl9kbF9zZXRfcGVyc2lzdGVudCAoZ3J1Yl9kbF90IG1vZCkKPiAgIHsKPiAgICAgbW9k
LT5wZXJzaXN0ZW50ID0gMTsKPiAgIH0KPiArI2VuZGlmCj4gICAKPiAgIHN0YXRpYyBpbmxpbmUg
aW50Cj4gICBncnViX2RsX2lzX3BlcnNpc3RlbnQgKGdydWJfZGxfdCBtb2QpCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
