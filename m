Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 634F2C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 15:59:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1NY-0003qH-U4; Tue, 10 Jun 2025 11:59:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Gc-0006lq-5H
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:03 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Ga-0007WN-CE
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:01 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ABtD78032610;
 Tue, 10 Jun 2025 15:51:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=k5fmjFdDRhw+Ka2a9
 m6PR12LbivtKBw+d1GYxWcqvus=; b=GoohBibzOL+1Tm/CN1TM5cvr+U3ZKNV/p
 3i7s761kDv3BY/ujHmU0nmI9yQkK0Uzh0/meyHf7iCvVh6Y0YtVlK9DNRCgPy4Vk
 F2agAOH2ZP+9l10ZBA+5MBCTX9hiDh+0FJ9Mo+CDFU57Bu2emp2M/aQNGXtt65rE
 OiF2wa+6UDDnZF9nlJ44ImfltXcWw8o2TYTKHag2x5JKQqee+ICknQjoRUvsEfvY
 22ZT6zakLWBKZ/QzNWB+QAFAeFfxURsUE8zTyBUjByUt0P/H8sMGEaunlcsUrmB+
 d36kqXRvzfw3u9Uxq+g7zfkBSZTdvsK3jIUg61q2PCBPmnu9eYi1g==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4769wykyp3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:51:56 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEpnbl019594;
 Tue, 10 Jun 2025 15:51:55 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4752f2atnr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:51:55 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFppZ459703620
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:51:51 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AF07120043;
 Tue, 10 Jun 2025 15:51:51 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9119D20040;
 Tue, 10 Jun 2025 15:51:47 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:51:47 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v3 03/25] docs/grub: Document signing GRUB with an appended
 signature
Date: Tue, 10 Jun 2025 21:20:37 +0530
Message-ID: <20250610155100.440044-4-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 2ZN-cFHNxNIrhiFVMC08OfCZjp9bUKAN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyNyBTYWx0ZWRfX3GlIyjAB+xy6
 ZoQRzvOxpXKUQtxTOCiPz4USythXcDm/wnMOuagoY7KIWI6TP5H31UI0Rfwa/p+pffj/rsVkWtG
 EYUHOmCTmTfiiOUtx9squoDeqWBrjtUYHJ8WY8CCcn/QD4hCGy+9qV/VT5SFF8Nr+i30G55jn9x
 GcOfhq8uOLWxreZYh5kGWYsKdiHb8IPwgzeDt7HpPf2F00y52V4AzHzd9ubClPgv2OUfFTePNGo
 968lN/3EGnrCofkrFCRSVBo6mxszSTJmdvounGyImEXWQj52gByXnNnfBqAQzsgldZap8XI5ZvY
 IswC1qTX+fli1GZco81OVq4Yk1Y0IyTaC8+UC6X2eGvMxg17UceZIqY7xp1hrVItf71NJgWwwo/
 8zSReuVm6tWylrkZdzgBcvSFj0KuKZpQQAX8N32cUg/pZIQ8vJeJraTYGG2pTuKhRHINA/Il
X-Authority-Analysis: v=2.4 cv=YKGfyQGx c=1 sm=1 tr=0 ts=6848549c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=6IFa9wvqVegA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=hag4-4xlV5akHrubKOcA:9
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: 2ZN-cFHNxNIrhiFVMC08OfCZjp9bUKAN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 priorityscore=1501 phishscore=0 mlxscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 mlxlogscore=999
 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100127
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpTaWduaW5nIEdSVUIgZm9yIGZp
cm13YXJlIHRoYXQgdmVyaWZpZXMgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIGlzIGEKYml0IGZpZGRs
eS4gSSBkb24ndCB3YW50IHBlb3BsZSB0byBoYXZlIHRvIGZpZ3VyZSBpdCBvdXQgZnJvbSBzY3Jh
dGNoCnNvIGRvY3VtZW50IGl0IGhlcmUuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxk
amFAYXh0ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWth
ckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51
eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0u
Y29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgNDggKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNDggaW5zZXJ0aW9ucygrKQoK
ZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggMzIwZmEy
MTI0Li5jZDczYWM2YmYgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1
Yi50ZXhpCkBAIC05Mzc5LDYgKzkzNzksNTQgQEAgaW1hZ2Ugd29ya3MgdW5kZXIgVUVGSSBzZWN1
cmUgYm9vdCBhbmQgY2FuIG1haW50YWluIHRoZSBzZWN1cmUtYm9vdCBjaGFpbi4gSXQKIHdpbGwg
YWxzbyBiZSBuZWNlc3NhcnkgdG8gZW5yb2xsIHRoZSBwdWJsaWMga2V5IHVzZWQgaW50byBhIHJl
bGV2YW50IGZpcm13YXJlCiBrZXkgZGF0YWJhc2UuCiAKK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiB3
aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZQorVGhlIEBmaWxle2NvcmUuaW1nfSBpdHNlbGYgY2Fu
IGJlIHNpZ25lZCB3aXRoIGEgTGludXgga2VybmVsIG1vZHVsZS1zdHlsZQorYXBwZW5kZWQgc2ln
bmF0dXJlLgorVG8gc3VwcG9ydCBJRUVFMTI3NSBwbGF0Zm9ybXMgd2hlcmUgdGhlIGJvb3QgaW1h
Z2UgaXMgb2Z0ZW4gbG9hZGVkIGRpcmVjdGx5Citmcm9tIGEgZGlzayBwYXJ0aXRpb24gcmF0aGVy
IHRoYW4gZnJvbSBhIGZpbGUgc3lzdGVtLCB0aGUgQGZpbGV7Y29yZS5pbWd9CitjYW4gc3BlY2lm
eSB0aGUgc2l6ZSBhbmQgbG9jYXRpb24gb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZSB3aXRoIGFu
IEVMRgorbm90ZSBhZGRlZCBieSBAY29tbWFuZHtncnViLWluc3RhbGx9LgorQW4gaW1hZ2UgY2Fu
IGJlIHNpZ25lZCB0aGlzIHdheSB1c2luZyB0aGUgQGNvbW1hbmR7c2lnbi1maWxlfSBjb21tYW5k
IGZyb20KK3RoZSBMaW51eCBrZXJuZWw6CitAZXhhbXBsZQorQGdyb3VwCisjIGdydWIua2V5IGlz
IHlvdXIgcHJpdmF0ZSBrZXkgYW5kIGNlcnRpZmljYXRlLmRlciBpcyB5b3VyIHB1YmxpYyBrZXkK
KyMga2VybmVsLmRlciBpcyB5b3VyIGtlcm5lbCBzaWduaW5nIHB1YmxpYyBrZXkKKyMgRm9yIHNp
bmdsZSBzaWduYXR1cmU6CisjIERldGVybWluZSB0aGUgc2l6ZSBvZiB0aGUgYXBwZW5kZWQgc2ln
bmF0dXJlLiBJdCBkZXBlbmRzIG9uIHRoZSBzaWduaW5nCisjIGNlcnRpZmljYXRlIGFuZCB0aGUg
aGFzaCBhbGdvcml0aG0KK3NpZ24tZmlsZSBTSEEyNTYgZ3J1Yi5rZXkgY2VydGlmaWNhdGUuZGVy
IC9kZXYvbnVsbCAvZGV2L251bGwuc2lnCitTSUdfU0laRT1gc3RhdCAtYyAnJXMnIC9kZXYvbnVs
bC5zaWdgCisjIEJ1aWxkIGEgR1JVQiBpbWFnZSB3aXRoICRTSUdfU0laRSByZXNlcnZlZCBmb3Ig
dGhlIHNpZ25hdHVyZQorZ3J1Yi1pbnN0YWxsIC0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUgJFNJ
R19TSVpFIC0tbW9kdWxlcz0iLi4uIiAuLi4KKyAgICAgICAgICAgICAgICAgICAgICBvcgorZ3J1
Yi1ta2ltYWdlIC1PIHBvd2VycGMtaWVlZTEyNzUgLW8gY29yZS5lbGYudW5zaWduZWQgLXgga2Vy
bmVsLmRlciAtcCAvZ3J1YjIKKy0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUgJFNJR19TSVpFIC0t
bW9kdWxlcz0iLi4uIiAuLi4KKyMgc2lnbiB0aGUgR1JVQiBpbWFnZSB3aXRoIGFuIGFwcGVuZGVk
IHNpZ25hdHVyZQorc2lnbi1maWxlIFNIQTI1NiBncnViLmtleSBjZXJ0aWZpY2F0ZS5kZXIgY29y
ZS5lbGYudW5zaWduZWQgY29yZS5lbGYuc2lnbmVkCisjIEZvciBNdWx0aXBsZSBzaWduYXR1cmU6
CisjIERldGVybWluZSB0aGUgc2l6ZSBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlCitvcGVuc3Ns
IGNtcyAtc2lnbiAtYmluYXJ5IC1ub2NlcnRzIC1pbiAvZGV2L251bGwgLXNpZ25lciBjZXJ0aWZp
Y2F0ZS5wZW0gLWlua2V5IGdydWIua2V5Cistc2lnbmVyIGNlcnRpZmljYXRlMS5wZW0gLWlua2V5
IGdydWIxLmtleSAtb3V0IC9kZXYvbnVsbC5wN3MgLW91dGZvcm0gREVSIC1ub2F0dHIgLW1kIHNo
YTI1Ngorc2lnbi1maWxlIC1zIC9kZXYvbnVsbC5wN3Mgc2hhMjU2IC9kZXYvbnVsbCAvZGV2L251
bGwgL2Rldi9udWxsLnNpZ25lZAorU0lHX1NJWkU9YHN0YXQgLWMgJyVzJyAvZGV2L251bGwuc2ln
bmVkYAorIyBCdWlsZCBhIEdSVUIgaW1hZ2Ugd2l0aCAkU0lHX1NJWkUgcmVzZXJ2ZWQgZm9yIHRo
ZSBzaWduYXR1cmUKK2dydWItaW5zdGFsbCAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRTSUdf
U0laRSAtLW1vZHVsZXM9Ii4uLiIgLi4uCisgICAgICAgICAgICAgICAgICAgICAgICAgb3IKK2dy
dWItbWtpbWFnZSAtTyBwb3dlcnBjLWllZWUxMjc1IC1vIGNvcmUuZWxmLnVuc2lnbmVkIC14IGtl
cm5lbC5kZXIgLXAgL2dydWIyIC0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUgJFNJR19TSVpFCist
LW1vZHVsZXM9Ii4uLiIgLi4uCisjIGdlbmVyYXRlIHJhdyBzaWduYXR1cmUKK29wZW5zc2wgY21z
IC1zaWduIC1iaW5hcnkgLW5vY2VydHMgLWluIGNvcmUuZWxmLnVuc2lnbmVkIC1zaWduZXIgY2Vy
dGlmaWNhdGUucGVtCistaW5rZXkgZ3J1Yi5rZXkgLXNpZ25lciBjZXJ0aWZpY2F0ZTEucGVtIC1p
bmtleSBncnViMS5rZXkgLW91dCBjb3JlLnA3cyAtb3V0Zm9ybSBERVIgLW5vYXR0ciAtbWQgc2hh
MjU2CisjIHNpZ24gdGhlIEdSVUIgaW1hZ2Ugd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUKK3Np
Z24tZmlsZSAtcyBjb3JlLnA3cyBzaGEyNTYgL2Rldi9udWxsIGNvcmUuZWxmLnVuc2lnbmVkIGNv
cmUuZWxmLnNpZ25lZAorIyBEb24ndCBmb3JnZXQgdG8gaW5zdGFsbCB0aGUgc2lnbmVkIGltYWdl
IGFzIHJlcXVpcmVkCisjIChlLmcuIG9uIHBvd2VycGMtaWVlZTEyNzUsIHRvIHRoZSBQUmVQIHBh
cnRpdGlvbikKK0BlbmQgZ3JvdXAKK0BlbmQgZXhhbXBsZQorQXMgd2l0aCBVRUZJIHNlY3VyZSBi
b290LCBpdCBpcyBuZWNlc3NhcnkgdG8gYnVpbGQtaW4gdGhlIHJlcXVpcmVkIG1vZHVsZXMsCitv
ciBzaWduIHRoZW0gc2VwYXJhdGVseS4KKwogQG5vZGUgUGxhdGZvcm0gbGltaXRhdGlvbnMKIEBj
aGFwdGVyIFBsYXRmb3JtIGxpbWl0YXRpb25zCiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
