Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97401CCF9E3
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 14:14:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCIYG-0006dH-KI; Fri, 24 Oct 2025 10:13:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vCIYD-0006d3-IJ
 for grub-devel@gnu.org; Fri, 24 Oct 2025 10:13:53 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vCIYB-0004yf-4J
 for grub-devel@gnu.org; Fri, 24 Oct 2025 10:13:53 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59O9M85v022673;
 Fri, 24 Oct 2025 14:13:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=RHsJQw
 sd6RyTv8cJjM3NacZoTO9+qPUd+/hT1QRHmV8=; b=AgfHi8vq6YRJeIWDbjGt3W
 6fFqWVl5RaHOwrg65a3XK+6lzhrVYf+git/TBn24ghT8JehsGyT5y7iVO+j6yA42
 CfAAMJ6vb0NwINYcu9sNSurY0pBdVng3TbUBjYGLdjGC/lEKgXvdN7FCT49gWi4p
 qiLbguccG2wBCeMwS+YAIASKr6AHxJLk4V5ZHYid2KVoP+LjSQYAEL5FHX+aBSnV
 3LMOW4ZnPFQPQtvZ8P7MUbcK/zhtml6Lz2zhfrwEaFit5ny+dQ4+7ZClgRJvxFAE
 eUL6D4T5zeiB0GoZEdEuhg9H0sWfQ9Xw/0G1UBtcXxzq2fYgGaL+haeZq1mwwDzA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49v33fqpvj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Oct 2025 14:13:46 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59OCdnSx017117;
 Fri, 24 Oct 2025 14:13:45 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49vnkybjkc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Oct 2025 14:13:45 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59OEDgDE28574178
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 14:13:42 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B93FE2004D;
 Fri, 24 Oct 2025 14:13:42 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1CDC920043;
 Fri, 24 Oct 2025 14:13:42 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.24.186])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 24 Oct 2025 14:13:41 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH] net/tftp: Fix NULL pointer dereference in
 grub_net_udp_close()
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251017183559.3165194-1-lidong.chen@oracle.com>
Date: Fri, 24 Oct 2025 19:43:30 +0530
Cc: daniel.kiper@oracle.com, Lidong Chen <lidong.chen@oracle.com>
Message-Id: <48ADE3A5-3605-4FFA-A999-AABE6891432E@linux.ibm.com>
References: <20251017183559.3165194-1-lidong.chen@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=FMYWBuos c=1 sm=1 tr=0 ts=68fb899b cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=YlGvoOLrcAbkr81Iif4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Gw61_NQ4kbIXSRcYAnCOqgVKYZ8Frcne
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDE4MDAyMiBTYWx0ZWRfX22gwYd4RoXPf
 s1IV864NNpFskNORnkTRs9Vhvv2HtmrK8+wXmVdZt7qAAs6QFSmpUBnc+l5ptT6Rzr6wwi/jM36
 RCXPegtfe3n/U9JqyL5iejFVnyQqKgcwH/kgx8++hPh9/rJwRX9Lu3/uIRlXPa+bGAdA5QK+BhQ
 Z9vAorKyoO8Iw5jY5eSZ0rss+T4SUF/ARJapnzFAa0FHTu5DGlt497zM3NRR3oPzTCPlcwHYuBU
 7M94vBR7aQBuoumPn0BA/iXMpqJpYRnWmgtzWj6EBbD0/W0CWmiMArk7YYM8kaqYdEnNlmBhYXI
 IlMysOVHYJyZL1sqs5uz1sGPgnrRKfs3LQd7DpazvXwlToL/0M+O+O/0c4UR0ubu8B1J4qD6Kd6
 iiILpPQO/Vd4fOKYQXI/RcNoL2v1Qw==
X-Proofpoint-ORIG-GUID: Gw61_NQ4kbIXSRcYAnCOqgVKYZ8Frcne
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-24_02,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 bulkscore=0
 lowpriorityscore=0 suspectscore=0 phishscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510180022
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDE4IE9jdCAyMDI1LCBhdCAxMjowNeKAr0FNLCBMaWRvbmcgQ2hlbiB2aWEgR3J1Yi1k
ZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPiAKPiBBIE5VTEwgcG9pbnRlciBkZXJl
ZmVyZW5jZSBjYW4gb2NjdXIgaW4gZ3J1Yl9uZXRfdWRwX2Nsb3NlKGRhdGEtPnNvY2spCj4gd2hl
biBoYW5kbGluZyBhIG1hbGZvcm1lZCBURlRQIE9BQ0sgcGFja2V0Lgo+IAo+IFRoaXMgaXNzdWUg
d2FzIGRpc2NvdmVyZWQgdmlhIGZ1enppbmcuIFdoZW4gYSBtYWxmb3JtZWQgT0FDSyBwYWNrZXQK
PiBjb250YWlucyBhbiBpbnZhbGlkIGZpbGUgc2l6ZSAoInRzaXplIikgdmFsdWUsIHRmdHBfcmVj
ZWl2ZSgpIGRldGVjdHMKPiB0aGUgZXJyb3IgYW5kIHNhdmVzIGl0IHZpYSBncnViX2Vycm9yX3Nh
dmUgKCZkYXRhLT5zYXZlX2VycikuIExhdGVyLAo+IHRmdHBfb3BlbigpIHJlc3RvcmVzIHRoaXMg
ZXJyb3IgYW5kIGNhbGxzIGdydWJfbmV0X3VkcF9jbG9zZShkYXRhLT5zb2NrKSwKPiBhc3N1bWlu
ZyB0aGUgc29ja2V0IGlzIHN0aWxsIHZhbGlkLgo+IAo+IEhvd2V2ZXIsIHRoZSBzb2NrZXQgbWF5
IGhhdmUgYWxyZWFkeSBiZWVuIGNsb3NlZCBhbmQgc2V0IHRvIE5VTEwgYWZ0ZXIKPiBwcm9jZXNz
aW5nIHRoZSBmaW5hbCBkYXRhIGJsb2NrIGluIHRmdHBfcmVjZWl2ZSgpLCBsZWFkaW5nIHRvIGEg
TlVMTAo+IHBvaW50ZXIgZGVyZWZlcmVuY2luZyB3aGVuIGF0dGVtcHRpbmcgdG8gY2xvc2UgaXQg
YWdhaW4uCj4gCj4gRml4IGJ5IGNoZWNraW5nIGlmIHRoZSBzb2NrZXQgaXMgbm9uLU5VTEwgYmVm
b3JlIGNsb3NpbmcuCj4gCj4gU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVu
QG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgoKTml0OiBiZWxvdyBvbmUKICAKPiAtLS0KPiBncnViLWNvcmUvbmV0L3Rm
dHAuYyB8IDYgKysrKystCj4gMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbmV0L3RmdHAuYyBiL2dydWItY29y
ZS9uZXQvdGZ0cC5jCj4gaW5kZXggMzM2Yjc4NjkxLi42Mzk1M2JjMTkgMTAwNjQ0Cj4gLS0tIGEv
Z3J1Yi1jb3JlL25ldC90ZnRwLmMKPiArKysgYi9ncnViLWNvcmUvbmV0L3RmdHAuYwo+IEBAIC00
MTIsNyArNDEyLDExIEBAIHRmdHBfb3BlbiAoc3RydWN0IGdydWJfZmlsZSAqZmlsZSwgY29uc3Qg
Y2hhciAqZmlsZW5hbWUpCj4gICAgIGdydWJfZXJyb3JfbG9hZCAoJmRhdGEtPnNhdmVfZXJyKTsK
PiAgIGlmIChncnViX2Vycm5vKQo+ICAgICB7Cj4gLSAgICAgIGdydWJfbmV0X3VkcF9jbG9zZSAo
ZGF0YS0+c29jayk7Cj4gKyAgICAgIGlmIChkYXRhLT5zb2NrICE9IE5VTEwpCj4gKyAgICAgICB7
Cj4gKyAgICAgICAgIGdydWJfbmV0X3VkcF9jbG9zZSAoZGF0YS0+c29jayk7Cj4gKyAgICAgICAg
IGRhdGEtPnNvY2sgPSBOVUxMOwo+ICsgICAgICAgfQoKQ29ycmVjdCB0aGUgaW5kZW50YXRpb24g
bGlrZSAKCmlmIChkYXRhLT5zb2NrICE9IE5VTEwpCiAgewogICAgZ3J1Yl9uZXRfdWRwX2Nsb3Nl
IChkYXRhLT5zb2NrKTsKICAgIGRhdGEtPnNvY2sgPSBOVUxMOwogIH0KClRoYW5rcwpTdWRoYWth
cgoKPiAgICAgICBncnViX2ZyZWUgKGRhdGEpOwo+ICAgICAgIGZpbGUtPmRhdGEgPSBOVUxMOwo+
ICAgICAgIHJldHVybiBncnViX2Vycm5vOwo+IC0tIAo+IDIuNDMuMAo+IAo+IAo+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
