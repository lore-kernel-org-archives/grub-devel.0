Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB8E9D5E15A
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 11:31:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9NCf-0001RS-M8; Fri, 08 Nov 2024 06:31:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t9NCa-0001QC-PG
 for grub-devel@gnu.org; Fri, 08 Nov 2024 06:30:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t9NCX-0003Kg-6j
 for grub-devel@gnu.org; Fri, 08 Nov 2024 06:30:55 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A8BA8Ir025443;
 Fri, 8 Nov 2024 11:30:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=5wEP3q
 LE2vLoxvgjX0jMn+HavUGSLq6E5s6FsD9otks=; b=CqJmXeGwUVBKge5ZtcJzTT
 0RSe61npnQjBv2vTf7ol098uKfThzWRo6v4EKYmrvxLH0TzaNzASp+kEFnEAnR94
 3vvuGJfxLF8cg1HTg/8nQpDYkd8iKMhUJt9V6VV9hHXSv3+jd4B2OYGg5QNzi0qT
 dNoV8lu2Fm9pLwhxboQI/XFHAfNkuSr/afKey1yYGzggh0BRqbdet/KpLfnic842
 Qdl+JqTaisRzvvSXBoW+Ty7m22cjmlZIKOPnl+7wkeH9XQaXYARIwdeiOYqfyuSv
 aLciN6iRmLC2+kSPUVXzRTFzahivHJBfH3JR31qFX6Jq3ZxX1Zxn+Y8OqWVQQZOQ
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42shhar3b5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 08 Nov 2024 11:30:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A89Zh4l031980;
 Fri, 8 Nov 2024 11:30:50 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42nydmt5hw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 08 Nov 2024 11:30:50 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A8BUnTC59441624
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 8 Nov 2024 11:30:49 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B8EDB5805E;
 Fri,  8 Nov 2024 11:30:49 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8C1CA5805F;
 Fri,  8 Nov 2024 11:30:49 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  8 Nov 2024 11:30:49 +0000 (GMT)
Date: Fri, 08 Nov 2024 17:00:49 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Subject: Re: [PATCH v3 03/16] ieee1275: Disable GRUB video support for IBM
 power machines
In-Reply-To: <mailman.5684.1728596634.1206.grub-devel@gnu.org>
References: <mailman.5684.1728596634.1206.grub-devel@gnu.org>
Message-ID: <81e7078cbfd140c512346fa3ab9f935f@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: nYLnDGtrUPcN1R_sHBF89dAjOdZDX9Aa
X-Proofpoint-GUID: nYLnDGtrUPcN1R_sHBF89dAjOdZDX9Aa
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 mlxscore=0
 phishscore=0 bulkscore=0 malwarescore=0 clxscore=1034 suspectscore=0
 impostorscore=0 priorityscore=1501 spamscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411080091
Received-SPF: none client-ip=148.163.156.1;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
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

PiBNZXNzYWdlOiAzCj4gRGF0ZTogVGh1LCAxMCBPY3QgMjAyNCAxNTo0MzoyMSAtMDYwMAo+IEZy
b206IExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KPiBUbzogZ3J1Yi1kZXZlbEBn
bnUub3JnCj4gU3ViamVjdDogW1BBVENIIHYzIDAzLzE2XSBpZWVlMTI3NTogRGlzYWJsZSBHUlVC
IHZpZGVvIHN1cHBvcnQgZm9yIElCTQo+IAlwb3dlciBtYWNoaW5lcwo+IE1lc3NhZ2UtSUQ6IDwy
MDI0MTAxMDIxNDMzNC4xNzQ5MTY3LTQtbHNhbmRvdmFAcmVkaGF0LmNvbT4KPiBDb250ZW50LVR5
cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9IlVTLUFTQ0lJIjsgeC1kZWZhdWx0PXRydWUKPiAKPiBG
cm9tOiBQYXVsbyBGbGFiaWFubyBTbW9yaWdvIDxwZnNtb3JpZ29AYnIuaWJtLmNvbT4KPiAKPiBH
UlVCIGdldHMgdGhlIGRpc3BsYXkgY2FyZCBub2RlIGFkZHJlc3MgZnJvbSBPcGVuRmlybXdhcmUs
IGhvd2V2ZXIgdGhpcyAKPiBhZGRyZXNzCj4gaXMgdHJ1bmNhdGVkIHRvIDMyLWJpdHMgKE9wZW5G
aXJtd2FyZSB3b3JrcyBvbiAzMi1iaXRzLCBzbyBHUlVCKSAKPiBlZmZlY3RpdmVseQo+IGdldHRp
bmcgYW4gaW52YWxpZCBhZGRyZXNzLiBUaGlzIGNoYW5nZSBkaXNhYmxlcyB0aGUgdmlkZW8gc3Vw
cG9ydCBvbiAKPiBJQk0gcG93ZXIKPiBtYWNoaW5lcy4gTW9yZSBkZXRhaWxzIGNhbiBiZSBmb3Vu
ZCBhdCBbMV0uCj4gCj4gWzFdIGh0dHBzOi8vYnVnemlsbGEucmVkaGF0LmNvbS9zaG93X2J1Zy5j
Z2k/aWQ9OTczMjA1Cj4gCj4gU2lnbmVkLW9mZi1ieTogUGF1bG8gRmxhYmlhbm8gU21vcmlnbyA8
cGZzbW9yaWdvQGJyLmlibS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogUm9iYmllIEhhcndvb2QgPHJo
YXJ3b29kQHJlZGhhdC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWlu
LmMgIHwgNSArKysrLQo+ICBncnViLWNvcmUvdmlkZW8vaWVlZTEyNzUuYyAgICAgICB8IDkgKysr
KysrLS0tCj4gIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oIHwgMiArKwo+ICAzIGZp
bGVzIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMgCj4gYi9ncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9jbWFpbi5jCj4gaW5kZXggZTc0ZGUzMjQ4Li44MTBhMDg5YTkgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYwo+ICsrKyBiL2dydWItY29yZS9r
ZXJuL2llZWUxMjc1L2NtYWluLmMKPiBAQCAtODksNyArODksMTAgQEAgZ3J1Yl9pZWVlMTI3NV9m
aW5kX29wdGlvbnMgKHZvaWQpCj4gICAgfQo+IAo+ICAgIGlmIChyYyA+PSAwICYmIGdydWJfc3Ry
bmNtcCAodG1wLCAiSUJNIiwgMykgPT0gMCkKPiAtICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcg
Cj4gKEdSVUJfSUVFRTEyNzVfRkxBR19OT19UUkVFX1NDQU5OSU5HX0ZPUl9ESVNLUyk7Cj4gKyAg
ICB7Cj4gKyAgICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgCj4gKEdSVUJfSUVFRTEyNzVfRkxB
R19OT19UUkVFX1NDQU5OSU5HX0ZPUl9ESVNLUyk7Cj4gKyAgICAgIGdydWJfaWVlZTEyNzVfc2V0
X2ZsYWcgCj4gKEdSVUJfSUVFRTEyNzVfRkxBR19ESVNBQkxFX1ZJREVPX1NVUFBPUlQpOwo+ICsg
ICAgfQo+IAo+ICAgIC8qIE9sZCBNYWNzIGhhdmUgbm8ga2V5IHJlcGVhdCwgbmV3ZXIgb25lcyBo
YXZlIGZ1bGx5IHdvcmtpbmcgb25lLgo+ICAgICAgIFRoZSBvbmVzIGluYmV0d2VlbiB3aGVuIHJl
cGVhdGVkIGtleSBnZW5lcmF0ZXMgYW4gZXNjYW9lIHNlcXVlbmNlCj4gZGlmZiAtLWdpdCBhL2dy
dWItY29yZS92aWRlby9pZWVlMTI3NS5jIGIvZ3J1Yi1jb3JlL3ZpZGVvL2llZWUxMjc1LmMKPiBp
bmRleCBjYTNkM2MzYjIuLjU1OTJlNGJiNyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvdmlkZW8v
aWVlZTEyNzUuYwo+ICsrKyBiL2dydWItY29yZS92aWRlby9pZWVlMTI3NS5jCj4gQEAgLTM1MSw5
ICszNTEsMTIgQEAgc3RhdGljIHN0cnVjdCBncnViX3ZpZGVvX2FkYXB0ZXIKPiBncnViX3ZpZGVv
X2llZWUxMjc1X2FkYXB0ZXIgPQo+IAo+ICBHUlVCX01PRF9JTklUKGllZWUxMjc1X2ZiKQo+ICB7
Cj4gLSAgZmluZF9kaXNwbGF5ICgpOwo+IC0gIGlmIChkaXNwbGF5KQo+IC0gICAgZ3J1Yl92aWRl
b19yZWdpc3RlciAoJmdydWJfdmlkZW9faWVlZTEyNzVfYWRhcHRlcik7Cj4gKyAgaWYgKCEgZ3J1
Yl9pZWVlMTI3NV90ZXN0X2ZsYWcgCj4gKEdSVUJfSUVFRTEyNzVfRkxBR19ESVNBQkxFX1ZJREVP
X1NVUFBPUlQpKQo+ICsgICAgewo+ICsgICAgICBmaW5kX2Rpc3BsYXkgKCk7Cj4gKyAgICAgIGlm
IChkaXNwbGF5KQo+ICsgICAgICAgIGdydWJfdmlkZW9fcmVnaXN0ZXIgKCZncnViX3ZpZGVvX2ll
ZWUxMjc1X2FkYXB0ZXIpOwo+ICsgICAgfQo+ICB9Cj4gCj4gIEdSVUJfTU9EX0ZJTkkoaWVlZTEy
NzVfZmIpCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oIAo+
IGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmgKPiBpbmRleCA0ZjZlNmFhYTAuLmRi
MGVjNWY0YyAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAo+
ICsrKyBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCj4gQEAgLTE0NSw2ICsxNDUs
OCBAQCBlbnVtIGdydWJfaWVlZTEyNzVfZmxhZwo+ICAgIEdSVUJfSUVFRTEyNzVfRkxBR19QT1dF
Ul9WTSwKPiAKPiAgICBHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNLAo+ICsKPiArICBHUlVC
X0lFRUUxMjc1X0ZMQUdfRElTQUJMRV9WSURFT19TVVBQT1JUCj4gIH07Cj4gCj4gIGV4dGVybiBp
bnQgRVhQT1JUX0ZVTkMoZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcpIChlbnVtIAo+IGdydWJfaWVl
ZTEyNzVfZmxhZyBmbGFnKTsKPiAtLQo+IDIuNDYuMgo+IAo+IAo+IAo+IAo+IC0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLQoKClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZu
aXNoQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
