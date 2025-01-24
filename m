Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04FDBC0218C
	for <grub-devel@archiver.kernel.org>; Fri, 24 Jan 2025 09:48:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tbGFR-0006Wk-PP; Fri, 24 Jan 2025 04:45:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tbGFN-0006Vd-VH
 for grub-devel@gnu.org; Fri, 24 Jan 2025 04:45:06 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tbGFL-0003f7-UI
 for grub-devel@gnu.org; Fri, 24 Jan 2025 04:45:05 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 50O5NIG2017667;
 Fri, 24 Jan 2025 09:44:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=of9KRW
 N+8b8YRaA4SXPrHtPlV19kAe8M861eGMzu1i8=; b=siXRb12UG+gS/r9Ls7MTgm
 2tXhs3kujIT/oXLYJkyy6x19SD1XlqGDn5YgFV66qQzxtvqENQusKEKNwBIWCvLT
 j6wsX9Q8s9yw2Y8LgTa9MgJEENcy35X+L0lV+qc+Hcma8C97zuxaUAXN0JFX4Le7
 QnKX8Dry8T0XRvO/2XGVTOUY+4si7pHep9NClwYY8l8ai6EC0jK6pXgwpQZ85r+j
 gAvHKnD/Yk++h5rSXN6NREhB/RtD81mZOdtz1VSEprxaSTian8q+/v2r4DTEYDyH
 y7nuMFxYVv8xxk3vRjLin+HZrihocazTfzIDJJzRtiZoFbU+cxFeBQe59W19Naxg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 44c0x92yqu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Jan 2025 09:44:58 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 50O8h5LY022642;
 Fri, 24 Jan 2025 09:44:57 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 448r4kjnqa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Jan 2025 09:44:57 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 50O9iuML26214970
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Jan 2025 09:44:56 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 472F158059;
 Fri, 24 Jan 2025 09:44:56 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6489058055;
 Fri, 24 Jan 2025 09:44:55 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 24 Jan 2025 09:44:55 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 24 Jan 2025 15:14:55 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, daniel.kiper@oracle.com
Subject: Re: [PATCH v1 03/21] docs/grub: Document signing grub with an
 appended signature
In-Reply-To: <20241218145647.1390837-4-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-4-sudhakar@linux.ibm.com>
Message-ID: <3335b95ccf3fd68acc70600fdc0d8c4a@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: dLJol1GKxmRA5jGybz4kDfoRd4gUxNdH
X-Proofpoint-ORIG-GUID: dLJol1GKxmRA5jGybz4kDfoRd4gUxNdH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-01-24_03,2025-01-23_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0
 mlxlogscore=999 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 mlxscore=0 suspectscore=0 spamscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2501240068
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.043, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

ClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpP
biAyMDI0LTEyLTE4IDIwOjI2LCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gRnJvbTogRGFu
aWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gU2lnbmluZyBncnViIGZvciBmaXJtd2Fy
ZSB0aGF0IHZlcmlmaWVzIGFuIGFwcGVuZGVkIHNpZ25hdHVyZSBpcyBhCj4gYml0IGZpZGRseS4g
SSBkb24ndCB3YW50IHBlb3BsZSB0byBoYXZlIHRvIGZpZ3VyZSBpdCBvdXQgZnJvbSBzY3JhdGNo
Cj4gc28gZG9jdW1lbnQgaXQgaGVyZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5z
IDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGRvY3MvZ3J1Yi50ZXhpIHwgNDIgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA0
MiBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9n
cnViLnRleGkKPiBpbmRleCBjMDdkNWQwZGMuLjZlNDgzMjk4ZCAxMDA2NDQKPiAtLS0gYS9kb2Nz
L2dydWIudGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCj4gQEAgLTkxMzUsNiArOTEzNSw0OCBA
QCBpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4KPiBtYWludGFpbiB0
aGUgc2VjdXJlLWJvb3QgY2hhaW4uIEl0Cj4gIHdpbGwgYWxzbyBiZSBuZWNlc3NhcnkgdG8gZW5y
b2wgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgCj4gZmlybXdhcmUKPiAga2V5
IGRhdGFiYXNlLgo+IAo+ICtAc2VjdGlvbiBTaWduaW5nIEdSVUIgd2l0aCBhbiBhcHBlbmRlZCBz
aWduYXR1cmUKPiArCj4gK1RoZSBAZmlsZXtjb3JlLmltZ30gaXRzZWxmIGNhbiBiZSBzaWduZWQg
d2l0aCBhIExpbnV4IGtlcm5lbCAKPiBtb2R1bGUtc3R5bGUKPiArYXBwZW5kZWQgc2lnbmF0dXJl
Lgo+ICsKPiArVG8gc3VwcG9ydCBJRUVFMTI3NSBwbGF0Zm9ybXMgd2hlcmUgdGhlIGJvb3QgaW1h
Z2UgaXMgb2Z0ZW4gbG9hZGVkIAo+IGRpcmVjdGx5Cj4gK2Zyb20gYSBkaXNrIHBhcnRpdGlvbiBy
YXRoZXIgdGhhbiBmcm9tIGEgZmlsZSBzeXN0ZW0sIHRoZSAKPiBAZmlsZXtjb3JlLmltZ30KPiAr
Y2FuIHNwZWNpZnkgdGhlIHNpemUgYW5kIGxvY2F0aW9uIG9mIHRoZSBhcHBlbmRlZCBzaWduYXR1
cmUgd2l0aCBhbiAKPiBFTEYKPiArbm90ZSBhZGRlZCBieSBAY29tbWFuZHtncnViLWluc3RhbGx9
Lgo+ICsKPiArQW4gaW1hZ2UgY2FuIGJlIHNpZ25lZCB0aGlzIHdheSB1c2luZyB0aGUgQGNvbW1h
bmR7c2lnbi1maWxlfSBjb21tYW5kIAo+IGZyb20KPiArdGhlIExpbnV4IGtlcm5lbDoKPiArCj4g
K0BleGFtcGxlCj4gK0Bncm91cAo+ICsjIGdydWIua2V5IGlzIHlvdXIgcHJpdmF0ZSBrZXkgYW5k
IGNlcnRpZmljYXRlLmRlciBpcyB5b3VyIHB1YmxpYyBrZXkKPiArCj4gKyMgRGV0ZXJtaW5lIHRo
ZSBzaXplIG9mIHRoZSBhcHBlbmRlZCBzaWduYXR1cmUuIEl0IGRlcGVuZHMgb24gdGhlIAo+IHNp
Z25pbmcKPiArIyBjZXJ0aWZpY2F0ZSBhbmQgdGhlIGhhc2ggYWxnb3JpdGhtCj4gK3RvdWNoIGVt
cHR5Cj4gK3NpZ24tZmlsZSBTSEEyNTYgZ3J1Yi5rZXkgY2VydGlmaWNhdGUuZGVyIGVtcHR5IGVt
cHR5LnNpZwo+ICtTSUdfU0laRT1gc3RhdCAtYyAnJXMnIGVtcHR5LnNpZ2AKPiArcm0gZW1wdHkg
ZW1wdHkuc2lnCj4gKwo+ICsjIEJ1aWxkIGEgZ3J1YiBpbWFnZSB3aXRoICRTSUdfU0laRSByZXNl
cnZlZCBmb3IgdGhlIHNpZ25hdHVyZQo+ICtncnViLWluc3RhbGwgLS1hcHBlbmRlZC1zaWduYXR1
cmUtc2l6ZSAkU0lHX1NJWkUgLS1tb2R1bGVzPSIuLi4iIC4uLgo+ICsKPiArIyBSZXBsYWNlIHRo
ZSByZXNlcnZlZCBzaXplIHdpdGggYSBzaWduYXR1cmU6Cj4gKyMgY3V0IG9mZiB0aGUgbGFzdCAk
U0lHX1NJWkUgYnl0ZXMgd2l0aCB0cnVuY2F0ZSdzIG1pbnVzIG1vZGlmaWVyCj4gK3RydW5jYXRl
IC1zIC0kU0lHX1NJWkUgL2Jvb3QvZ3J1Yi9wb3dlcnBjLWllZWUxMjc1L2NvcmUuZWxmIAo+IGNv
cmUuZWxmLnVuc2lnbmVkCj4gKyMgc2lnbiB0aGUgdHJpbW1lZCBmaWxlIHdpdGggYW4gYXBwZW5k
ZWQgc2lnbmF0dXJlLCByZXN0b3JpbmcgdGhlIAo+IGNvcnJlY3Qgc2l6ZQo+ICtzaWduLWZpbGUg
U0hBMjU2IGdydWIua2V5IGNlcnRpZmljYXRlLmRlciBjb3JlLmVsZi51bnNpZ25lZCAKPiBjb3Jl
LmVsZi5zaWduZWQKPiArCj4gKyMgRG9uJ3QgZm9yZ2V0IHRvIGluc3RhbGwgdGhlIHNpZ25lZCBp
bWFnZSBhcyByZXF1aXJlZAo+ICsjIChlLmcuIG9uIHBvd2VycGMtaWVlZTEyNzUsIHRvIHRoZSBQ
UmVQIHBhcnRpdGlvbikKPiArQGVuZCBncm91cAo+ICtAZW5kIGV4YW1wbGUKPiArCj4gK0FzIHdp
dGggVUVGSSBzZWN1cmUgYm9vdCwgaXQgaXMgbmVjZXNzYXJ5IHRvIGJ1aWxkIGluIHRoZSByZXF1
aXJlZCAKPiBtb2R1bGVzLAo+ICtvciBzaWduIHRoZW0gc2VwYXJhdGVseS4KPiArCj4gKwo+ICBA
bm9kZSBQbGF0Zm9ybSBsaW1pdGF0aW9ucwo+ICBAY2hhcHRlciBQbGF0Zm9ybSBsaW1pdGF0aW9u
cwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
