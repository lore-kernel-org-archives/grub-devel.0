Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F1DCE77188
	for <grub-devel@archiver.kernel.org>; Mon, 30 Dec 2024 22:03:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tSNqV-0001B5-Ql; Mon, 30 Dec 2024 17:02:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tSNqU-0001Ax-3P
 for grub-devel@gnu.org; Mon, 30 Dec 2024 17:02:42 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tSNqS-0001ua-EH
 for grub-devel@gnu.org; Mon, 30 Dec 2024 17:02:41 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BUEv7Kh017313;
 Mon, 30 Dec 2024 22:02:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=uWaCS9
 0WB321jZqZ+ez0fiqfZ6suP8SlxWmbt5NkRlo=; b=DUDQ3EQmBuwIOh9GhsGO19
 c4FXlfYibttQYm04YxU5KQZzDIDILfccRGe+RkVNzLhwTcYIbfH+O3nWmmdRTDF0
 Ne8hJTfjBkaokwX4pC00lNrg51SKusMpPoFmZULFDV6hFVuGCAj+uwWt75ler++C
 KmkW55s1VZeTdZbqnOWeWfpXhHC8WT8w7uTJFO0xEnsdB/GINKIVHG70NikoAdms
 UXt0tBZZFB8AzDIpXaodWl1MYKNnQ0vWnBK6fD9IBqtAwb3bvLojqGei71lJxhh9
 lq5uhNZp/deskzEtAR9hgrBrT1gbIUwP9hvOXSVShrDu6D6EdTQpzoygpglYnBLw
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43ug8a487r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Dec 2024 22:02:36 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BUIfofb016703;
 Mon, 30 Dec 2024 22:02:36 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43tw5k7m3t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Dec 2024 22:02:36 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BUM2Z5M17302084
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Dec 2024 22:02:35 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 23ADD5805D;
 Mon, 30 Dec 2024 22:02:35 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4377358054;
 Mon, 30 Dec 2024 22:02:34 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Dec 2024 22:02:34 +0000 (GMT)
Message-ID: <87a13584-2a8d-4ae8-b7c7-aa0631815370@linux.ibm.com>
Date: Mon, 30 Dec 2024 17:02:33 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 13/21] ieee1275: enter lockdown based on
 /ibm,secure-boot
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-14-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-14-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: XgmE-2yhnkdDk1VtwicVqLH_u3ReFVo3
X-Proofpoint-ORIG-GUID: XgmE-2yhnkdDk1VtwicVqLH_u3ReFVo3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 mlxlogscore=999 bulkscore=0 mlxscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412300189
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
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gSWYgdGhlICdpYm0sc2VjdXJlLWJv
b3QnIHByb3BlcnR5IG9mIHRoZSByb290IG5vZGUgaXMgMiBvciBncmVhdGVyLAo+IGVudGVyIGxv
Y2tkb3duLgo+IAo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0
Pgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJt
LmNvbT4KCgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29t
PgoKPiAtLS0KPiAgIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICAgICB8ICA0ICsrLS0KPiAg
IGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICB8ICAxICsKPiAgIGdydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYyB8IDI4ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgIGlu
Y2x1ZGUvZ3J1Yi9sb2NrZG93bi5oICAgICAgICB8ICAzICsrLQo+ICAgNCBmaWxlcyBjaGFuZ2Vk
LCAzMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9kb2Nz
L2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gaW5kZXggZjcxY2U5ZmZjLi42YjYzNGYxMTEg
MTAwNjQ0Cj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPiArKysgYi9kb2NzL2dydWIudGV4aQo+IEBA
IC04OTU5LDggKzg5NTksOCBAQCBwbGF0Zm9ybXMuCj4gICBAc2VjdGlvbiBMb2NrZG93biB3aGVu
IGJvb3Rpbmcgb24gYSBzZWN1cmUgc2V0dXAKPiAgIAo+ICAgVGhlIEdSVUIgY2FuIGJlIGxvY2tl
ZCBkb3duIHdoZW4gYm9vdGVkIG9uIGEgc2VjdXJlIGJvb3QgZW52aXJvbm1lbnQsIGZvciBleGFt
cGxlCj4gLWlmIHRoZSBVRUZJIHNlY3VyZSBib290IGlzIGVuYWJsZWQuIE9uIGEgbG9ja2VkIGRv
d24gY29uZmlndXJhdGlvbiwgdGhlIEdSVUIgd2lsbAo+IC1iZSByZXN0cmljdGVkIGFuZCBzb21l
IG9wZXJhdGlvbnMvY29tbWFuZHMgY2Fubm90IGJlIGV4ZWN1dGVkLgo+ICtpZiBVRUZJIG9yIFBv
d2VyIHNlY3VyZSBib290IGlzIGVuYWJsZWQuIE9uIGEgbG9ja2VkIGRvd24gY29uZmlndXJhdGlv
biwgdGhlCj4gK0dSVUIgd2lsbCBiZSByZXN0cmljdGVkIGFuZCBzb21lIG9wZXJhdGlvbnMvY29t
bWFuZHMgY2Fubm90IGJlIGV4ZWN1dGVkLgo+ICAgCj4gICBUaGUgQHNhbXB7bG9ja2Rvd259IHZh
cmlhYmxlIGlzIHNldCB0byBAc2FtcHt5fSB3aGVuIHRoZSBHUlVCIGlzIGxvY2tlZCBkb3duLgo+
ICAgT3RoZXJ3aXNlIGl0IGRvZXMgbm90IGV4aXQuCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9N
YWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+IGluZGV4IDlj
ZjRhNjAwOS4uMWVkNTViMGUzIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgo+ICsrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+IEBAIC0zMzEsNiArMzMx
LDcgQEAga2VybmVsID0gewo+ICAgICBwb3dlcnBjX2llZWUxMjc1ID0ga2Vybi9wb3dlcnBjL2Nh
Y2hlLlM7Cj4gICAgIHBvd2VycGNfaWVlZTEyNzUgPSBrZXJuL3Bvd2VycGMvZGwuYzsKPiAgICAg
cG93ZXJwY19pZWVlMTI3NSA9IGtlcm4vcG93ZXJwYy9jb21waWxlci1ydC5TOwo+ICsgIHBvd2Vy
cGNfaWVlZTEyNzUgPSBrZXJuL2xvY2tkb3duLmM7Cj4gICAKPiAgICAgc3BhcmM2NF9pZWVlMTI3
NSA9IGtlcm4vc3BhcmM2NC9jYWNoZS5TOwo+ICAgICBzcGFyYzY0X2llZWUxMjc1ID0ga2Vybi9z
cGFyYzY0L2RsLmM7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
YyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IGluZGV4IGRmYmQwYjg5OS4uNTk5
ODRiNjA1IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+ICsr
KyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IEBAIC00OSw2ICs0OSw3IEBACj4g
ICAjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykgfHwgZGVmaW5lZChfX2kzODZfXykKPiAgICNpbmNs
dWRlIDxncnViL2llZWUxMjc1L2FsbG9jLmg+Cj4gICAjZW5kaWYKPiArI2luY2x1ZGUgPGdydWIv
bG9ja2Rvd24uaD4KPiAgIAo+ICAgLyogVGhlIG1heGltdW0gaGVhcCBzaXplIHdlJ3JlIGdvaW5n
IHRvIGNsYWltIGF0IGJvb3QuIE5vdCB1c2VkIGJ5IHNwYXJjLiAqLwo+ICAgI2lmZGVmIF9faTM4
Nl9fCj4gQEAgLTk1Myw2ICs5NTQsMzEgQEAgZ3J1Yl9wYXJzZV9jbWRsaW5lICh2b2lkKQo+ICAg
ICAgIH0KPiAgIH0KPiAgIAo+ICtzdGF0aWMgdm9pZAo+ICtncnViX2dldF9pZWVlMTI3NV9zZWN1
cmVfYm9vdCAodm9pZCkKPiArewo+ICsgIGdydWJfaWVlZTEyNzVfcGhhbmRsZV90IHJvb3Q7Cj4g
KyAgaW50IHJjOwo+ICsgIGdydWJfdWludDMyX3QgaXNfc2I7Cj4gKwo+ICsgIGdydWJfaWVlZTEy
NzVfZmluZGRldmljZSAoIi8iLCAmcm9vdCk7Cj4gKwo+ICsgIHJjID0gZ3J1Yl9pZWVlMTI3NV9n
ZXRfaW50ZWdlcl9wcm9wZXJ0eSAocm9vdCwgImlibSxzZWN1cmUtYm9vdCIsICZpc19zYiwKPiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVvZiAoaXNfc2Ip
LCAwKTsKPiArCj4gKyAgLyoKPiArICAgKiBpYm0sc2VjdXJlLWJvb3Q6Cj4gKyAgICogMCAtIGRp
c2FibGVkCj4gKyAgICogMSAtIGF1ZGl0Cj4gKyAgICogMiAtIGVuZm9yY2UKPiArICAgKiAzIC0g
ZW5mb3JjZSArIE9TLXNwZWNpZmljIGJlaGF2aW91cgo+ICsgICAqCj4gKyAgICogV2Ugb25seSBz
dXBwb3J0IGVuZm9yY2UuCj4gKyAgICovCj4gKyAgaWYgKHJjID49IDAgJiYgaXNfc2IgPj0gMikK
PiArICAgIGdydWJfbG9ja2Rvd24gKCk7Cj4gK30KPiArCj4gICBncnViX2FkZHJfdCBncnViX21v
ZGJhc2U7Cj4gICAKPiAgIHZvaWQKUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJA
bGludXguaWJtLmNvbT4KPiBAQCAtOTc4LDYgKzEwMDQsOCBAQCBncnViX21hY2hpbmVfaW5pdCAo
dm9pZCkKPiAgICNlbHNlCj4gICAgIGdydWJfaW5zdGFsbF9nZXRfdGltZV9tcyAoZ3J1Yl9ydGNf
Z2V0X3RpbWVfbXMpOwo+ICAgI2VuZGlmCj4gKwo+ICsgIGdydWJfZ2V0X2llZWUxMjc1X3NlY3Vy
ZV9ib290ICgpOwo+ICAgfQo+ICAgCj4gICB2b2lkCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9sb2NrZG93bi5oIGIvaW5jbHVkZS9ncnViL2xvY2tkb3duLmgKPiBpbmRleCA0MDUzMWZhODIu
LmViZmVlNGJmMCAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvbG9ja2Rvd24uaAo+ICsrKyBi
L2luY2x1ZGUvZ3J1Yi9sb2NrZG93bi5oCj4gQEAgLTI0LDcgKzI0LDggQEAKPiAgICNkZWZpbmUg
R1JVQl9MT0NLRE9XTl9ESVNBQkxFRCAgICAgICAwCj4gICAjZGVmaW5lIEdSVUJfTE9DS0RPV05f
RU5BQkxFRCAgICAgICAgMQo+ICAgCj4gLSNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCj4gKyNpZiBk
ZWZpbmVkKEdSVUJfTUFDSElORV9FRkkpIHx8IFwKPiArICAgIChkZWZpbmVkKF9fcG93ZXJwY19f
KSAmJiBkZWZpbmVkKEdSVUJfTUFDSElORV9JRUVFMTI3NSkpCj4gICBleHRlcm4gdm9pZAo+ICAg
RVhQT1JUX0ZVTkMgKGdydWJfbG9ja2Rvd24pICh2b2lkKTsKPiAgIGV4dGVybiBpbnQKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
