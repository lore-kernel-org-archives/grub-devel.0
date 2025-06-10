Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CDF49C5B543
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 15:55:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1JQ-0007d8-1u; Tue, 10 Jun 2025 11:54:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Gy-0006yw-Op
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:24 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Gt-0007YD-Oo
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:24 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEf7HB007366;
 Tue, 10 Jun 2025 15:52:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=YFvLaQszqa9eYsJta
 o+yElWnf9lRLjWqNe2MA0l2pk0=; b=ZLa8DFsfJEmr4iuo+qG79Rh75TNQ0RTfc
 UaS59ZvGM+HJGpxiVKQQRnooV+C/uRGbKmNF+Zyg7XN0vfdHMCNLEBgtekSdmXOn
 Z/eURmxejT0jg53GeCLmSVrfrYMBQWTy0iJtqB4fS8HjDv2h1uzAAQ1QDl3+aR8m
 qZYbJ6FZUy6ZBEm3t7mxfY6w6NPuFZpKdL/icGh+UTKcWkct1B1nBLiTUjTyOSyn
 h97Q4yc3zK2qfSEsS4xWUbgCv+ljeg00MFLVo6+1QhA7Mke42/0pW9aBjI0Ol8u9
 3+cacJvj/t+zxAj8Ruy4akh3NL5fuBaxnBDEKP0T3iG36YN7lKJvw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474bunybhw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:52:16 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEC3g6003367;
 Tue, 10 Jun 2025 15:52:15 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4751ykjxn1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:52:15 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFqCx457409796
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:52:12 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 36E7A20043;
 Tue, 10 Jun 2025 15:52:12 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B1A7520040;
 Tue, 10 Jun 2025 15:52:08 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:52:08 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 05/25] pgp: factor out rsa_pad
Date: Tue, 10 Jun 2025 21:20:39 +0530
Message-ID: <20250610155100.440044-6-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=H4Hbw/Yi c=1 sm=1 tr=0 ts=684854b0 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=6IFa9wvqVegA:10 a=mDV3o1hIAAAA:8 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=-OJN7PVaO9ptXKvOWUAA:9
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyNyBTYWx0ZWRfX8mUWI4+Q20tI
 LkcDK4GYLpbPZeALsZprw4d5GEGiSNNh1COJkjx366kxg+5kfQnP6dNwlj+Y52DbfnQhwjI2+/T
 rCnhwu+EFX5gr/91ZEsmkdgVa0dskXfPcu2uqu19cU3c+HIoTDkHEiasX6r5Z6fiGuu1gFOz0kL
 485bgRjDFHRa6ztnP4UrEDzcJ+qh3vNZ72uEeY73MvRymyqFz0Aa+dhOfj3/O4l1KdiYh6s7RWX
 DzTY9GyhsCToMRI9zNNZzAr1vZ1sIV9B3VashFyk8Tc6jkDQ+XHRlr5ihPWlYnvtJ3tKn3BnMyj
 jSyR+M4dtDC2RTTlq8cFy101+AIPHjbpsoI12eCr7HWMKEiHxvJIYz6ncwF5jN1tUg6Z6DgSCBs
 6RtGc9ZK70+LKUggMGinIx8JVXHLqeP9OZXLizZOy524OKatqANRq0qaccfv5HKGlsUNeIH/
X-Proofpoint-GUID: ikfJWvRRt7ufYebExtbugzwFrdjhpVOs
X-Proofpoint-ORIG-GUID: ikfJWvRRt7ufYebExtbugzwFrdjhpVOs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 mlxlogscore=999 phishscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0
 clxscore=1015 adultscore=0 priorityscore=1501 malwarescore=0 mlxscore=0
 impostorscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100127
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cgpyc2FfcGFkIGRvZXMgdGhlIFBL
Q1MjMSB2MS41IHBhZGRpbmcgZm9yIHRoZSBSU0Egc2lnbmF0dXJlIHNjaGVtZS4KV2Ugd2FudCB0
byB1c2UgaXQgaW4gb3RoZXIgUlNBIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gYXBwbGljYXRpb25z
LgoKSSBjb25zaWRlcmVkIGFuZCByZWplY3RlZCBwdXR0aW5nIGl0IGluIGxpYi9jcnlwdG8uYy4g
VGhhdCBmaWxlIGRvZXNuJ3QKY3VycmVudGx5IHJlcXVpcmUgYW55IE1QSSBmdW5jdGlvbnMsIGJ1
dCByc2FfcGFkIGRvZXMuIFRoYXQncyBub3Qgc28KbXVjaCBvZiBhIHByb2JsZW0gZm9yIHRoZSBn
cnViIGtlcm5lbCBhbmQgbW9kdWxlcywgYnV0IGNyeXB0by5jIGFsc28KZ2V0cyBidWlsdCBpbnRv
IGFsbCB0aGUgZ3J1YiB1dGlsaXRpZXMuIFNvIC0gZGVzcGl0ZSB0aGUgdXRpbHMgbm90CnVzaW5n
IGFueSBhc3ltbWV0cmljIGNpcGhlcnMgLSAgd2Ugd291bGQgbmVlZCB0byBidWlsdCB0aGUgZW50
aXJlIE1QSQppbmZyYXN0cnVjdHVyZSBpbiB0byB0aGVtLgoKQSBiZXR0ZXIgYW5kIHNpbXBsZXIg
c29sdXRpb24gaXMganVzdCB0byBzcGluIHJzYV9wYWQgb3V0IGludG8gaXRzIG93bgpQS0NTIzEg
djEuNSBtb2R1bGUuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5l
dD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpS
ZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYgfCAgOSArKysrKysKIGdydWItY29yZS9jb21tYW5kcy9wZ3Au
YyAgICB8IDI4ICsrLS0tLS0tLS0tLS0tLS0tCiBncnViLWNvcmUvbGliL3BrY3MxX3YxNS5jICAg
fCA2MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIv
cGtjczFfdjE1LmggICAgfCAyNyArKysrKysrKysrKysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDEw
MSBpbnNlcnRpb25zKCspLCAyNiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnVi
LWNvcmUvbGliL3BrY3MxX3YxNS5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL3Br
Y3MxX3YxNS5oCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1
Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDI0ZThjODQzNy4uZjE5MDcxZTIyIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2Vm
aWxlLmNvcmUuZGVmCkBAIC0yNTQ1LDYgKzI1NDUsMTUgQEAgbW9kdWxlID0gewogICBjcHBmbGFn
cyA9ICckKENQUEZMQUdTX0dDUlkpJzsKIH07CiAKK21vZHVsZSA9IHsKKyAgbmFtZSA9IHBrY3Mx
X3YxNTsKKyAgY29tbW9uID0gbGliL3BrY3MxX3YxNS5jOworCisgIGNmbGFncyA9ICckKENGTEFH
U19HQ1JZKSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXNpZ24tY29tcGFyZSc7CisgIGNwcGZs
YWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOworICBkZXBlbmRzID0gbXBpOworfTsKKwogbW9kdWxl
ID0gewogICBuYW1lID0gYWxsX3ZpZGVvOwogICBjb21tb24gPSBsaWIvZmFrZV9tb2R1bGUuYzsK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYyBiL2dydWItY29yZS9jb21tYW5k
cy9wZ3AuYwppbmRleCA1ZmFkYzMzYzQuLjU1MDNkMjkxYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3BncC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwpAQCAtMjQsNiAr
MjQsNyBAQAogI2luY2x1ZGUgPGdydWIvZmlsZS5oPgogI2luY2x1ZGUgPGdydWIvY29tbWFuZC5o
PgogI2luY2x1ZGUgPGdydWIvY3J5cHRvLmg+CisjaW5jbHVkZSA8Z3J1Yi9wa2NzMV92MTUuaD4K
ICNpbmNsdWRlIDxncnViL2kxOG4uaD4KICNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQuaD4K
ICNpbmNsdWRlIDxncnViL3B1YmtleS5oPgpAQCAtNDExLDMyICs0MTIsNyBAQCBzdGF0aWMgaW50
CiByc2FfcGFkIChnY3J5X21waV90ICpobXBpLCBncnViX3VpbnQ4X3QgKmh2YWwsCiAJIGNvbnN0
IGdjcnlfbWRfc3BlY190ICpoYXNoLCBzdHJ1Y3QgZ3J1Yl9wdWJsaWNfc3Via2V5ICpzaykKIHsK
LSAgZ3J1Yl9zaXplX3QgdGxlbiwgZW1sZW4sIGZmbGVuOwotICBncnViX3VpbnQ4X3QgKmVtLCAq
ZW1wdHI7Ci0gIHVuc2lnbmVkIG5iaXRzID0gZ2NyeV9tcGlfZ2V0X25iaXRzIChzay0+bXBpc1sw
XSk7Ci0gIGludCByZXQ7Ci0gIHRsZW4gPSBoYXNoLT5tZGxlbiArIGhhc2gtPmFzbmxlbjsKLSAg
ZW1sZW4gPSAobmJpdHMgKyA3KSAvIDg7Ci0gIGlmIChlbWxlbiA8IHRsZW4gKyAxMSkKLSAgICBy
ZXR1cm4gMTsKLQotICBlbSA9IGdydWJfbWFsbG9jIChlbWxlbik7Ci0gIGlmICghZW0pCi0gICAg
cmV0dXJuIDE7Ci0KLSAgZW1bMF0gPSAweDAwOwotICBlbVsxXSA9IDB4MDE7Ci0gIGZmbGVuID0g
ZW1sZW4gLSB0bGVuIC0gMzsKLSAgZm9yIChlbXB0ciA9IGVtICsgMjsgZW1wdHIgPCBlbSArIDIg
KyBmZmxlbjsgZW1wdHIrKykKLSAgICAqZW1wdHIgPSAweGZmOwotICAqZW1wdHIrKyA9IDB4MDA7
Ci0gIGdydWJfbWVtY3B5IChlbXB0ciwgaGFzaC0+YXNub2lkLCBoYXNoLT5hc25sZW4pOwotICBl
bXB0ciArPSBoYXNoLT5hc25sZW47Ci0gIGdydWJfbWVtY3B5IChlbXB0ciwgaHZhbCwgaGFzaC0+
bWRsZW4pOwotCi0gIHJldCA9IGdjcnlfbXBpX3NjYW4gKGhtcGksIEdDUllNUElfRk1UX1VTRywg
ZW0sIGVtbGVuLCAwKTsKLSAgZ3J1Yl9mcmVlIChlbSk7Ci0gIHJldHVybiByZXQ7CisgIHJldHVy
biBncnViX2NyeXB0b19yc2FfcGFkKGhtcGksIGh2YWwsIGhhc2gsIHNrLT5tcGlzWzBdKTsKIH0K
IAogc3RydWN0IGdydWJfcHVia2V5X2NvbnRleHQKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
cGtjczFfdjE1LmMgYi9ncnViLWNvcmUvbGliL3BrY3MxX3YxNS5jCm5ldyBmaWxlIG1vZGUgMTAw
NjQ0CmluZGV4IDAwMDAwMDAwMC4uMzg1ZGM0MzY3Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1j
b3JlL2xpYi9wa2NzMV92MTUuYwpAQCAtMCwwICsxLDYzIEBACisvKgorICogIEdSVUIgIC0tICBH
UmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKKyAqICBDb3B5cmlnaHQgKEMpIDIwMTMgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICoKKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlv
dSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICog
IHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExp
Y2Vuc2UsIG9yCisgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisg
KiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVs
LAorICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVk
IHdhcnJhbnR5IG9mCisgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElD
VUxBUiBQVVJQT1NFLiAgU2VlIHRoZQorICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZv
ciBtb3JlIGRldGFpbHMuCisgKgorICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkg
b2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAg
SWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpbmNs
dWRlIDxncnViL2RsLmg+CisjaW5jbHVkZSA8Z3J1Yi9nY3J5cHQvZ2NyeXB0Lmg+CisKK0dSVUJf
TU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKKworLyoKKyAqIEdpdmVuIGEgaGFzaCB2YWx1ZSAnaHZh
bCcsIG9mIGhhc2ggc3BlY2lmaWNhdGlvbiAnaGFzaCcsIHBlcmZvcm0KKyAqIHRoZSBFTVNBLVBL
Q1MxLXYxXzUgcGFkZGluZyBzdWl0YWJsZSBmb3IgYSBrZXkgd2l0aCBtb2R1bHVzICdtb2QnCisg
KiAoc2VlIFJGQyA4MDE3IHMgOS4yKSBhbmQgcGxhY2UgdGhlIHJlc3VsdCBpbiAnaG1waScuCisg
Ki8KK2djcnlfZXJyX2NvZGVfdAorZ3J1Yl9jcnlwdG9fcnNhX3BhZCAoZ2NyeV9tcGlfdCAqIGht
cGksIGdydWJfdWludDhfdCAqIGh2YWwsCisgICAgICAgICAgICAgICAgICAgICBjb25zdCBnY3J5
X21kX3NwZWNfdCAqIGhhc2gsIGdjcnlfbXBpX3QgbW9kKQoreworICBncnViX3NpemVfdCB0bGVu
LCBlbWxlbiwgZmZsZW47CisgIGdydWJfdWludDhfdCAqZW0sICplbXB0cjsKKyAgdW5zaWduZWQg
bmJpdHMgPSBnY3J5X21waV9nZXRfbmJpdHMgKG1vZCk7CisgIGludCByZXQ7CisKKyAgdGxlbiA9
IGhhc2gtPm1kbGVuICsgaGFzaC0+YXNubGVuOworICBlbWxlbiA9IChuYml0cyArIDcpIC8gODsK
KyAgaWYgKGVtbGVuIDwgdGxlbiArIDExKQorICAgIHJldHVybiBHUEdfRVJSX1RPT19TSE9SVDsK
KworICBlbSA9IGdydWJfbWFsbG9jIChlbWxlbik7CisgIGlmICghZW0pCisgICAgcmV0dXJuIDE7
CisKKyAgZW1bMF0gPSAweDAwOworICBlbVsxXSA9IDB4MDE7CisgIGZmbGVuID0gZW1sZW4gLSB0
bGVuIC0gMzsKKworICBmb3IgKGVtcHRyID0gZW0gKyAyOyBlbXB0ciA8IGVtICsgMiArIGZmbGVu
OyBlbXB0cisrKQorICAgICplbXB0ciA9IDB4ZmY7CisKKyAgKmVtcHRyKysgPSAweDAwOworICBn
cnViX21lbWNweSAoZW1wdHIsIGhhc2gtPmFzbm9pZCwgaGFzaC0+YXNubGVuKTsKKyAgZW1wdHIg
Kz0gaGFzaC0+YXNubGVuOworICBncnViX21lbWNweSAoZW1wdHIsIGh2YWwsIGhhc2gtPm1kbGVu
KTsKKworICByZXQgPSBnY3J5X21waV9zY2FuIChobXBpLCBHQ1JZTVBJX0ZNVF9VU0csIGVtLCBl
bWxlbiwgMCk7CisgIGdydWJfZnJlZSAoZW0pOworCisgIHJldHVybiByZXQ7Cit9CmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvcGtjczFfdjE1LmggYi9pbmNsdWRlL2dydWIvcGtjczFfdjE1LmgK
bmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi43Njc3ZTlmOTMKLS0tIC9kZXYv
bnVsbAorKysgYi9pbmNsdWRlL2dydWIvcGtjczFfdjE1LmgKQEAgLTAsMCArMSwyNyBAQAorLyoK
KyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChD
KSAyMDEzICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqCisgKiAgR1JVQiBpcyBm
cmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAg
aXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBw
dWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVy
c2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVy
IHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBp
dCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQg
ZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRO
RVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUg
cmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQorICogIGFs
b25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMv
Pi4KKyAqLworCisvKgorICogR2l2ZW4gYSBoYXNoIHZhbHVlICdodmFsJywgb2YgaGFzaCBzcGVj
aWZpY2F0aW9uICdoYXNoJywgcGVyZm9ybQorICogdGhlIEVNU0EtUEtDUzEtdjFfNSBwYWRkaW5n
IHN1aXRhYmxlIGZvciBhIGtleSB3aXRoIG1vZHVsdXMgJ21vZCcKKyAqIChTZWUgUkZDIDgwMTcg
cyA5LjIpCisgKi8KK2V4dGVybiBnY3J5X2Vycl9jb2RlX3QKK2dydWJfY3J5cHRvX3JzYV9wYWQg
KGdjcnlfbXBpX3QgKiBobXBpLCBncnViX3VpbnQ4X3QgKiBodmFsLAorICAgICAgICAgICAgICAg
ICAgICAgY29uc3QgZ2NyeV9tZF9zcGVjX3QgKiBoYXNoLCBnY3J5X21waV90IG1vZCk7CisKLS0g
CjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
