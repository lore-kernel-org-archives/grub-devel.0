Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6795CEDA687
	for <grub-devel@archiver.kernel.org>; Tue,  3 Mar 2026 15:20:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxRWn-00075B-3j; Tue, 03 Mar 2026 10:19:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vxRVy-0006Gb-4M
 for grub-devel@gnu.org; Tue, 03 Mar 2026 10:18:32 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vxRVw-0005Ny-5O
 for grub-devel@gnu.org; Tue, 03 Mar 2026 10:18:25 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6237V5OC2189877; Tue, 3 Mar 2026 15:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=IwzxVr
 aNqjPqR5k+oMcpbcGRtiaS9fll7/OXUIGlCeA=; b=KAQft/lbgKwxju8Vr0NI3h
 4KwSifaxQkNQPyG3PuNZhitAgYiAo/AcuYCM1Sc13IOMPaSEjMjgFOiB8vP85Wog
 Kr+4Xqg0SXEFqUt9s2CM5en2cANAz7u0fir4AMISJOYmhmxxyW65zCiA0Qg13kBf
 6FD/rkm9hIEuhd1aCtOZ0RT0GW2bU6WzmdA9zNTSjNEjD87ZLWXdlXeYedqkpI2P
 tFjSKpM4BBDnqsnsM/NpUECG77rk1YaTC0iyZ9qy3mX16xnYqmYO3gXmbvw7V/7n
 EXmBBuhvqkTgtQGyoDvofH3iiqD2GGeMOUebXqrVagDx4gRZbW4x6uAYeg1haYhw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cksk3ua0y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 03 Mar 2026 15:18:20 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 623DRhYB028908;
 Tue, 3 Mar 2026 15:18:20 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4cmaps30n2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 03 Mar 2026 15:18:19 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 623FIGqj8257960
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 3 Mar 2026 15:18:16 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3C19C2004D;
 Tue,  3 Mar 2026 15:18:16 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B5D672004B;
 Tue,  3 Mar 2026 15:18:14 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.210.190])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue,  3 Mar 2026 15:18:14 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.400.21\))
Subject: Re: [PATCH] powerpc_ieee1275: Excluding the PKS for grub-emu on
 32-bit PowerPC
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <76a3fc19cdc5111f4d0113a76265ad77d9d5f662.camel@physik.fu-berlin.de>
Date: Tue, 3 Mar 2026 20:48:03 +0530
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com, 
 sridharm@linux.ibm.com, ssrish@linux.ibm.com, mlewando@redhat.com,
 phcoder@gmail.com, stefanb@linux.ibm.com
Message-Id: <2DDACE6F-8F1E-4885-A7CF-EE7BC3AACA94@linux.ibm.com>
References: <20260227134143.72746-1-sudhakar@linux.ibm.com>
 <65d0850d95d712e9b144f325f5d520db52e49c85.camel@physik.fu-berlin.de>
 <76a3fc19cdc5111f4d0113a76265ad77d9d5f662.camel@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3864.400.21)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: SySzOv5GPxX5vki36TxvDeEHBnX3GOd0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMzAzMDEyMSBTYWx0ZWRfXyc1AITu8+LDj
 3Y27CHhuR3z3iEEhXDqLd+ajSj5boi8IsravAAsWYP4VSqrinyU0V1BAaPqrZFjrKCSjUTZZh1s
 PxrsOA/Dc342avI5OQSKSlUkYWHY/kQsTdDrd0aL57tpsYYOly4nYLY+SYivzl3AzyXTCxj5R7W
 I9hMaCcO5hD034QkDIqZ2bxVoPARnf3JpIXLHLfLizTp0RraiY79hoWPunNHlUJAs6u4Si8d+5i
 aRPTF2mLDyHPof9J407YKezSEQHGDDM0s4o/t7kebN7DM8qJVy3kixzzXc3fbu+EO00plxffe1h
 6PXUnFDsUVw3GP2DeKLCsxUTnz2GBpaHCrg6eVk8y2tybeLcEo46VB80lhjo7VGp8J/+YdEBEOk
 QiBVfyWu6H3bXnZOBjpF7akWScNRYo9ZE0DHPBZXo1eplBV670/HRKh5BNjnnotcOvRK7szptjv
 jOpHrJrV8duB4MYOg7w==
X-Authority-Analysis: v=2.4 cv=csCWUl4i c=1 sm=1 tr=0 ts=69a6fbbd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=Yq5XynenixoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=3LVKJOTov-NW1mYGLaIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 0pXIFFD769w2ne8V4p2i_2k85b9R_MYS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-03-02_05,2026-03-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 clxscore=1015 bulkscore=0 phishscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2602130000 definitions=main-2603030121
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -11
X-Spam_score: -1.2
X-Spam_bar: -
X-Spam_report: (-1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.322, RCVD_IN_VALIDITY_SAFE_BLOCKED=1.141,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Cgo+IE9uIDI4IEZlYiAyMDI2LCBhdCAzOjIy4oCvQU0sIEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJp
dHogPGdsYXViaXR6QHBoeXNpay5mdS1iZXJsaW4uZGU+IHdyb3RlOgo+IAo+IEhpIFN1ZGhha2Fy
LAo+IAo+IE9uIEZyaSwgMjAyNi0wMi0yNyBhdCAyMjoyOSArMDEwMCwgSm9obiBQYXVsIEFkcmlh
biBHbGF1Yml0eiB3cm90ZToKPj4gT24gRnJpLCAyMDI2LTAyLTI3IGF0IDE5OjExICswNTMwLCBT
dWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4+PiBDb25maWd1cmluZyB0aGUgYnVpbGQgd2l0aCAt
LXdpdGgtcGxhdGZvcm09ZW11IGZhaWxzIG9uIDMyLWJpdCBQb3dlclBDIHdpdGg6Cj4+PiAKPj4+
IC91c3IvYmluL2xkOiBhcHBlbmRlZHNpZy5tb2R1bGU6IGluIGZ1bmN0aW9uIGBncnViX21vZF9p
bml0JzoKPj4+IC9ob21lL2dsYXViaXR6L2dydWIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVk
c2lnL2FwcGVuZGVkc2lnLmM6MTYxNTooLnRleHQrMHgyYWI0KTogdW5kZWZpbmVkIHJlZmVyZW5j
ZSB0byBgZ3J1Yl9wa3NfZ2V0X2tleXN0b3JlJwo+Pj4gL3Vzci9iaW4vbGQ6IGFwcGVuZGVkc2ln
Lm1vZHVsZTogaW4gZnVuY3Rpb24gYGNyZWF0ZV9kYnNfZnJvbV9wa3MnOgo+Pj4gL2hvbWUvZ2xh
dWJpdHovZ3J1Yi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYzox
NDAwOigudGV4dCsweDJjM2MpOiB1bmRlZmluZWQgcmVmZXJlbmNlIHRvIGBncnViX3Brc19mcmVl
X2RhdGEnCj4+PiBjb2xsZWN0MjogZXJyb3I6IGxkIHJldHVybmVkIDEgZXhpdCBzdGF0dXMKPj4+
IAo+Pj4gRml4aW5nIHRoaXMgYnkgZXhjbHVkaW5nIHRoZSBQbGF0Zm9ybSBLZXlzdG9yZSAoUEtT
KSBmb3IgZ3J1Yi1lbXUgb24gMzItYml0IFBvd2VyUEMuCj4+PiAKPj4+IFJlcG9ydGVkLWJ5OiBK
b2huIFBhdWwgQWRyaWFuIEdsYXViaXR6IDxnbGF1Yml0ekBwaHlzaWsuZnUtYmVybGluLmRlPgo+
Pj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgo+Pj4gLS0tCj4+PiBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9r
ZXlzdG9yZS5oIHwgMiArLQo+Pj4gMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pCj4+PiAKPj4+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVl
MTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUv
cGxhdGZvcm1fa2V5c3RvcmUuaAo+Pj4gaW5kZXggOTMxYWRhMjI0Li4zYmZiNTk0YTMgMTAwNjQ0
Cj4+PiAtLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9y
ZS5oCj4+PiArKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlz
dG9yZS5oCj4+PiBAQCAtOTYsNyArOTYsNyBAQCBzdHJ1Y3QgZ3J1Yl9wa3MKPj4+IH07Cj4+PiB0
eXBlZGVmIHN0cnVjdCBncnViX3BrcyBncnViX3Brc190Owo+Pj4gCj4+PiAtI2lmIGRlZmluZWQo
X19wb3dlcnBjX18pCj4+PiArI2lmIGRlZmluZWQoX19wb3dlcnBjX18pICYmICEoR1JVQl9NQUNI
SU5FX0VNVSkKPj4+IC8qIEluaXRpYWxpemF0aW9uIG9mIHRoZSBQbGF0Zm9ybSBLZXlzdG9yZS4g
Ki8KPj4+IGV4dGVybiB2b2lkCj4+PiBncnViX3Brc19rZXlzdG9yZV9pbml0ICh2b2lkKTsKPj4g
Cj4+IEkgY2FuIGNvbmZpcm0gdGhhdCB0aGlzIHBhdGNoIGZpeGVzIHRoZSBwcm9ibGVtLCBzbzoK
Pj4gCj4+IFRlc3RlZC1ieTogSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiA8Z2xhdWJpdHpAcGh5
c2lrLmZ1LWJlcmxpbi5kZT4KPj4gCj4+IEhvd2V2ZXIsIEknbSB3b25kZXJpbmcgd2hldGhlciB0
aGUgY29tbWl0IG1lc3NhZ2UgaXMgY29ycmVjdCBhcyBfX3Bvd2VycGNfXwo+PiBpcyBhbHNvIGRl
ZmluZWQgb24gNjQtYml0IFBvd2VyUEM6Cj4+IAo+PiBnbGF1Yml0ekBwZXJvdHRvOn4kIGVjaG8g
fCBnY2MgLUUgLWRNIC0gfGdyZXAgLWkgcG93ZXJwYwo+PiAjZGVmaW5lIF9fcG93ZXJwY19fIDEK
Pj4gI2RlZmluZSBfX3Bvd2VycGM2NF9fIDEKPj4gZ2xhdWJpdHpAcGVyb3R0bzp+JAo+PiAKPj4g
U2hvdWxkbid0IHRoZSBjb3JyZWN0IGNvbW1pdCBtZXNzYWdlIGJlOgo+PiAKPj4gcG93ZXJwY19p
ZWVlMTI3NTogRXhjbHVkZSBQS1Mgc3VwcG9ydCBmb3IgZ3J1Yi1lbXUgb24gUG93ZXJQQwo+PiAK
Pj4gPwo+PiAKPj4gT3IgYW0gSSBtaXNzaW5nIHNvbWV0aGluZyBoZXJlPwo+IAo+IEkganVzdCB0
cmllZCB0byBidWlsZCAtLXdpdGgtcGxhdGZvcm09aWVlZTEyNzUgd2hpY2ggZmFpbHM6Cj4gCj4g
Y2MgLURIQVZFX0NPTkZJR19IIC1JLiAtSS4uLy4uLy4uL2dydWItY29yZSAtSS4uICAtV25vLXVu
dXNlZC1idXQtc2V0LXZhcmlhYmxlIC1XYWxsIC1XICAtREdSVUJfTUFDSElORV9JRUVFMTI3NT0x
IC1ER1JVQl9NQUNISU5FPVBPV0VSUENfSUVFRTEyNzUgLW0zMiAtbWJpZy1lbmRpYW4gLW5vc3Rk
aW5jIC1pc3lzdGVtCj4gL3Vzci9saWIvZ2NjL3Bvd2VycGMtbGludXgtZ251LzE1L2luY2x1ZGUg
LUkuLi8uLi8uLi9pbmNsdWRlIC1JLi4vaW5jbHVkZSAtREdSVUJfRklMRT1cImtlcm4vcmVzY3Vl
X3BhcnNlci5jXCIgLUkuIC1JLi4vLi4vLi4vZ3J1Yi1jb3JlIC1JLi4gLUkuLi8uLi8uLiAtSS4u
Ly4uLy4uL2luY2x1ZGUgLUkuLi9pbmNsdWRlIC1JLi4vLi4vLi4vZ3J1Yi0KPiBjb3JlL2xpYi9s
aWJnY3J5cHQtZ3J1Yi9zcmMvICAgLURHUlVCX0tFUk5FTD0xICAtRF9GSUxFX09GRlNFVF9CSVRT
PTY0IC1zdGQ9Z251OTkgLWZuby1jb21tb24gLU9zIC1tMzIgLVdhbGwgLVcgLVdzaGFkb3cgLVdw
b2ludGVyLWFyaXRoIC1XdW5kZWYgLVdjaGFyLXN1YnNjcmlwdHMgLVdjb21tZW50IC1XZGVwcmVj
YXRlZC1kZWNsYXJhdGlvbnMgLQo+IFdkaXNhYmxlZC1vcHRpbWl6YXRpb24gLVdkaXYtYnktemVy
byAtV2Zsb2F0LWVxdWFsIC1XZm9ybWF0LWV4dHJhLWFyZ3MgLVdmb3JtYXQtc2VjdXJpdHkgLVdm
b3JtYXQteTJrIC1XaW1wbGljaXQgLVdpbXBsaWNpdC1mdW5jdGlvbi1kZWNsYXJhdGlvbiAtV2lt
cGxpY2l0LWludCAtV21haW4gLVdtaXNzaW5nLWJyYWNlcyAtV21pc3NpbmctCj4gZm9ybWF0LWF0
dHJpYnV0ZSAtV211bHRpY2hhciAtV3BhcmVudGhlc2VzIC1XcmV0dXJuLXR5cGUgLVdzZXF1ZW5j
ZS1wb2ludCAtV3NoYWRvdyAtV3NpZ24tY29tcGFyZSAtV3N3aXRjaCAtV3RyaWdyYXBocyAtV3Vu
a25vd24tcHJhZ21hcyAtV3VudXNlZCAtV3VudXNlZC1mdW5jdGlvbiAtV3VudXNlZC1sYWJlbCAt
V3VudXNlZC1wYXJhbWV0ZXIgLQo+IFd1bnVzZWQtdmFsdWUgIC1XdW51c2VkLXZhcmlhYmxlIC1X
d3JpdGUtc3RyaW5ncyAtV25lc3RlZC1leHRlcm5zIC1Xc3RyaWN0LXByb3RvdHlwZXMgLWcgLVdy
ZWR1bmRhbnQtZGVjbHMgLVdtaXNzaW5nLXByb3RvdHlwZXMgLVdtaXNzaW5nLWRlY2xhcmF0aW9u
cyAtV2Nhc3QtYWxpZ24gIC1XZXh0cmEgLVdhdHRyaWJ1dGVzIC1XZW5kaWYtbGFiZWxzCj4gLVdp
bml0LXNlbGYgLVdpbnQtdG8tcG9pbnRlci1jYXN0IC1XaW52YWxpZC1wY2ggLVdtaXNzaW5nLWZp
ZWxkLWluaXRpYWxpemVycyAtV25vbm51bGwgLVdvdmVyZmxvdyAtV3ZsYSAtV3BvaW50ZXItdG8t
aW50LWNhc3QgLVdzdHJpY3QtYWxpYXNpbmcgLVd2YXJpYWRpYy1tYWNyb3MgLVd2b2xhdGlsZS1y
ZWdpc3Rlci12YXIgLVdwb2ludGVyLXNpZ24KPiAtV21pc3NpbmctaW5jbHVkZS1kaXJzIC1XbWlz
c2luZy1wcm90b3R5cGVzIC1XbWlzc2luZy1kZWNsYXJhdGlvbnMgLVdmb3JtYXQ9MiAtbWJpZy1l
bmRpYW4gLWZyZWctc3RydWN0LXJldHVybiAtbXNvZnQtZmxvYXQgLWZuby1vbWl0LWZyYW1lLXBv
aW50ZXIgLWZuby1kd2FyZjItY2ZpLWFzbSAtZm5vLWFzeW5jaHJvbm91cy11bndpbmQtdGFibGVz
Cj4gLWZuby11bndpbmQtdGFibGVzIC1mbm8taWRlbnQgLWZuby1QSUUgLWZuby1waWUgLWZuby1z
dGFjay1wcm90ZWN0b3IgLVd0cmFtcG9saW5lcyAtV2Vycm9yICAtbWNwdT1wb3dlcnBjICAtZmZy
ZWVzdGFuZGluZyAgIC1jIC1vIGtlcm4va2VybmVsX2V4ZWMtcmVzY3VlX3BhcnNlci5vIGB0ZXN0
IC1mICdrZXJuL3Jlc2N1ZV9wYXJzZXIuYycgfHwKPiBlY2hvICcuLi8uLi8uLi9ncnViLWNvcmUv
J2BrZXJuL3Jlc2N1ZV9wYXJzZXIuYwo+IEluIGZpbGUgaW5jbHVkZWQgZnJvbSAuLi8uLi8uLi9n
cnViLWNvcmUva2Vybi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmM6MjY6Cj4g
Li4vLi4vLi4vaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUu
aDo5OTozMTogZXJyb3I6ICdHUlVCX01BQ0hJTkVfRU1VJyBpcyBub3QgZGVmaW5lZCwgZXZhbHVh
dGVzIHRvICcwJyBbLVdlcnJvcj11bmRlZl0KPiAgIDk5IHwgI2lmIGRlZmluZWQoX19wb3dlcnBj
X18pICYmICEoR1JVQl9NQUNISU5FX0VNVSkKPiAgICAgIHwgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgXn5+fn5+fn5+fn5+fn5+fgo+IAo+IFVzaW5nICImJiAhZGVmaW5lZChHUlVCX01B
Q0hJTkVfRU1VKSIgaW5zdGVhZCB3b3Jrcy4KPiAKPiBDYW4geW91IGNoYW5nZSB0aGF0PwoKVGhh
bmsgeW91IEFkcmlhbiBmb3IgdGhlIHRlc3RpbmcgYW5kIHN1Z2dlc3Rpb24uIEknbGwgbWFrZSBj
aGFuZ2VzIGluIHYyLgoKVGhhbmtzLApTdWRoYWthcgo+IAo+IEFkcmlhbgo+IAo+IC0tIAo+IC4n
J2AuICBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6Cj4gOiA6JyA6ICBEZWJpYW4gRGV2ZWxvcGVy
Cj4gYC4gYCcgICBQaHlzaWNpc3QKPiAgYC0gICAgR1BHOiA2MkZGIDhBNzUgODRFMCAyOTU2IDk1
NDYgIDAwMDYgNzQyNiAzQjM3IEY1QjUgRjkxMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
