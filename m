Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8CA78CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 16:54:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4MYy-0008Bs-Vo; Thu, 02 Oct 2025 12:53:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MYZ-0007pR-QK
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:53:28 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MYM-0005Zz-42
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:53:27 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592GlKQ1026566;
 Thu, 2 Oct 2025 16:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=m279V7vFaVhqkDuug
 Vp4UENHMetZA1qBfZU8m1qyPR8=; b=OLy1NaW46Tg7C4ZGVMMa51UowLJmpO3JA
 Dk4km4Ad2EybHWHvZ0Gak46RTCghRKdUqCI0eicoWxJCpXUYbG7Tsr4014qVruSv
 tcxAFZf61O4luCE9+c3y3/Y0Zj4dnJkb/lVDpI9Shs8hL4fylcQerIrB9ocHAyMK
 cjmmCo8ImRox2fndHI2/pI0Rs6WFEEZdmnIMegPlQxnL+lMfjyrfTwLHwmYAxN+X
 SxRGH+9zUD3xKxzY4hjjf1+6jibEs7I5pEeWwsHSXdivG9F5FqY8QarkLbslT2MJ
 Sd6cAtPA6VNE9V7FfJc1LbYLzCojv1kDJN8OZUf311gcXLAEuVGWw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7kuptee-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:53:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592EPo1W001585;
 Thu, 2 Oct 2025 16:53:05 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evfjen14-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:53:04 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592Gr16I37224882
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 16:53:01 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5451E20043;
 Thu,  2 Oct 2025 16:53:01 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3DB1620040;
 Thu,  2 Oct 2025 16:52:58 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.77])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 16:52:58 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v15 19/20] docs/grub: Document signing GRUB with an appended
 signature
Date: Thu,  2 Oct 2025 22:21:10 +0530
Message-ID: <20251002165112.66590-20-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251002165112.66590-16-sudhakar@linux.ibm.com>
References: <20251002165112.66590-16-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=T7WBjvKQ c=1 sm=1 tr=0 ts=68deadf2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=gvWYe_wRZlCt6X57j9QA:9 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-GUID: 66CgWQriGtDEESDv8s9uNm5hWAqcsMkh
X-Proofpoint-ORIG-GUID: 66CgWQriGtDEESDv8s9uNm5hWAqcsMkh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyNSBTYWx0ZWRfXwMn5/zencjTE
 TYhhcDm9ZYiBsTb3jyKmsN1UH/QvK4v5KBywPH3D0gLVKDf+aDqdu+u7zVyr4nSBsiU9PBsiMKw
 rU7O/LpFfxMfQadhF/ACaW8oQNNfTswSErZxsdboY2YwjIVMTUeWsS+GpayplmodmzeFvv4IRIU
 DLvRa44uYkLOnM3PPpI4p7WTBvLVZcM7732ppUt2wJhh5ZDCMtmX2799LgcuW2/MJMI0bS6B6SC
 LDvByiEwckaKf9CxqT9GbGDcVL6KvNn8DcNEd5QikccZSNojmmGOA9sNWFNdOFTjzPRp/Izz3N1
 Aa0fkwh80oFt8/7D8dzzI90YHz+rFJLl42rMotuaL2UUQe6Q0daqa2lXYC7wSFzkcnOKWC/bEIR
 Y9OvyyEgi2zXDfGuJfI6zorBaRaMeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_06,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 spamscore=0 suspectscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270025
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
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

U2lnbmluZyBHUlVCIGZvciBmaXJtd2FyZSB0aGF0IHZlcmlmaWVzIGFuIGFwcGVuZGVkIHNpZ25h
dHVyZSBpcyBhCmJpdCBmaWRkbHkuIEkgZG9uJ3Qgd2FudCBwZW9wbGUgdG8gaGF2ZSB0byBmaWd1
cmUgaXQgb3V0IGZyb20gc2NyYXRjaApzbyBkb2N1bWVudCBpdCBoZXJlLgoKU2lnbmVkLW9mZi1i
eTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2Fy
IEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBD
aG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCA5NSArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDk1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3Mv
Z3J1Yi50ZXhpCmluZGV4IGI3OTZiNDc5Ni4uYzQ2MmM2OGU3IDEwMDY0NAotLS0gYS9kb2NzL2dy
dWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtOTYxMSw2ICs5NjExLDEwMSBAQCBpbWFn
ZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4gbWFpbnRhaW4gdGhlIHNlY3Vy
ZS1ib290IGNoYWluLiBJdAogd2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0byBlbnJvbGwgdGhlIHB1
YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKIGtleSBkYXRhYmFzZS4KIAor
QHNlY3Rpb24gU2lnbmluZyBHUlVCIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlCitUaGUgQGZp
bGV7Y29yZS5lbGZ9IGl0c2VsZiBjYW4gYmUgc2lnbmVkIHdpdGggYSBMaW51eCBrZXJuZWwgbW9k
dWxlLXN0eWxlCithcHBlbmRlZCBzaWduYXR1cmUgKEBweHJlZntVc2luZyBhcHBlbmRlZCBzaWdu
YXR1cmVzfSkuCitUbyBzdXBwb3J0IElFRUUxMjc1IHBsYXRmb3JtcyB3aGVyZSB0aGUgYm9vdCBp
bWFnZSBpcyBvZnRlbiBsb2FkZWQgZGlyZWN0bHkKK2Zyb20gYSBkaXNrIHBhcnRpdGlvbiByYXRo
ZXIgdGhhbiBmcm9tIGEgZmlsZSBzeXN0ZW0sIHRoZSBAZmlsZXtjb3JlLmVsZn0KK2NhbiBzcGVj
aWZ5IHRoZSBzaXplIGFuZCBsb2NhdGlvbiBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIHdpdGgg
YW4gRUxGCitOb3RlIGFkZGVkIGJ5IEBjb21tYW5ke2dydWItaW5zdGFsbH0gb3IgQGNvbW1hbmR7
Z3J1Yi1ta2ltYWdlfS4KK0FuIGltYWdlIGNhbiBiZSBzaWduZWQgdGhpcyB3YXkgdXNpbmcgdGhl
IEBjb21tYW5ke3NpZ24tZmlsZX0gY29tbWFuZCBmcm9tCit0aGUgTGludXgga2VybmVsOgorCitA
aXRlbWl6ZQorQGl0ZW0gU2lnbmluZyBhIEdSVUIgaW1hZ2UgdXNpbmcgYSBzaW5nbGUgc2lnbmVy
IGtleS4gVGhlIGdydWIua2V5IGlzIHlvdXIKK3ByaXZhdGUga2V5IHVzZWQgZm9yIEdSVUIgc2ln
bmluZywgZ3J1Yi5kZXIgaXMgYSBjb3JyZXNwb25kaW5nIHB1YmxpYyBrZXkKKyhjZXJ0aWZpY2F0
ZSkgdXNlZCBmb3IgR1JVQiBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLCBhbmQgdGhlIGtlcm5lbC5k
ZXIgaXMKK3lvdXIgcHVibGljIGtleSAoY2VydGlmaWNhdGUpIHVzZWQgZm9yIGtlcm5lbCBzaWdu
YXR1cmUgdmVyaWZpY2F0aW9uLgorQGV4YW1wbGUKK0Bncm91cAorIyBEZXRlcm1pbmUgdGhlIHNp
emUgb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVwZW5kcyBvbiB0aGUKKyMgc2lnbmlu
ZyBrZXkgYW5kIHRoZSBoYXNoIGFsZ29yaXRobS4KKyMKKyMgU2lnbmluZyAvZGV2L251bGwgd2l0
aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUuCisKK3NpZ24tZmlsZSBTSEEyNTYgZ3J1Yi5rZXkgZ3J1
Yi5kZXIgL2Rldi9udWxsIC4vZW1wdHkuc2lnCisKKyMgQnVpbGQgYSBHUlVCIGltYWdlIGZvciB0
aGUgc2lnbmF0dXJlLgorCitncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1pZWVlMTI3NSAtbyBjb3Jl
LmVsZi51bnNpZ25lZCAteCBrZXJuZWwuZGVyIFwKKyAgLXAgL2dydWIgLS1hcHBlbmRlZC1zaWdu
YXR1cmUtc2l6ZSAkKHN0YXQgLWMgJyVzJyAuL2VtcHR5LnNpZykgXAorICAtLW1vZHVsZXM9ImFw
cGVuZGVkc2lnIC4uLiIgLi4uCisKKyMgUmVtb3ZlIHRoZSBzaWduYXR1cmUgZmlsZS4KKworcm0g
Li9lbXB0eS5zaWcKKworIyBTaWduaW5nIGEgR1JVQiBpbWFnZSB3aXRoIGFuIGFwcGVuZGVkIHNp
Z25hdHVyZS4KKworc2lnbi1maWxlIFNIQTI1NiBncnViLmtleSBncnViLmRlciBjb3JlLmVsZi51
bnNpZ25lZCBjb3JlLmVsZi5zaWduZWQKKworQGVuZCBncm91cAorQGVuZCBleGFtcGxlCitAaXRl
bSBTaWduaW5nIGEgR1JVQiBpbWFnZSB1c2luZyBtb3JlIHRoYW4gb25lIHNpZ25lciBrZXkuIFRo
ZSBncnViMS5rZXkgYW5kCitncnViMi5rZXkgYXJlIHByaXZhdGUga2V5cyB1c2VkIGZvciBHUlVC
IHNpZ25pbmcsIGdydWIxLmRlciBhbmQgZ3J1YjIuZGVyCithcmUgY29ycmVzcG9uZGluZyBwdWJs
aWMga2V5cyAoY2VydGlmaWNhdGVzKSB1c2VkIGZvciBHUlVCIHNpZ25hdHVyZSB2ZXJpZmljYXRp
b24uCitUaGUga2VybmVsMS5kZXIgYW5kIGtlcm5lbDIuZGVyIGFyZSB5b3VyIHB1YmxpYyBrZXlz
IChjZXJ0aWZpY2F0ZXMpIHVzZWQgZm9yCitrZXJuZWwgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbi4K
K0BleGFtcGxlCitAZ3JvdXAKKyMgR2VuZXJhdGUgYSBzaWduYXR1cmUgYnkgc2lnbmluZyAvZGV2
L251bGwuCisKK29wZW5zc2wgY21zIC1zaWduIC1iaW5hcnkgLW5vY2VydHMgLWluIC9kZXYvbnVs
bCAtc2lnbmVyIFwKKyAgZ3J1YjEuZGVyIC1pbmtleSBncnViMS5rZXkgLXNpZ25lciBncnViMi5k
ZXIgLWlua2V5IGdydWIyLmtleSBcCisgIC1vdXQgLi9lbXB0eS5wN3MgLW91dGZvcm0gREVSIC1u
b2F0dHIgLW1kIHNoYTI1NgorCisjIFRvIGJlIGFibGUgdG8gZGV0ZXJtaW5lIHRoZSBzaXplIG9m
IGFuIGFwcGVuZGVkIHNpZ25hdHVyZSwgc2lnbiBhbgorIyBlbXB0eSBmaWxlICgvZGV2L251bGwp
IHRvIHdoaWNoIGEgc2lnbmF0dXJlIHdpbGwgYmUgYXBwZW5kZWQgdG8uCisKK3NpZ24tZmlsZSAt
cyAuL2VtcHR5LnA3cyBzaGEyNTYgL2Rldi9udWxsIC9kZXYvbnVsbCAuL2VtcHR5LnNpZworCisj
IEJ1aWxkIGEgR1JVQiBpbWFnZSBmb3IgdGhlIHNpZ25hdHVyZS4KKworZ3J1Yi1ta2ltYWdlIC1P
IHBvd2VycGMtaWVlZTEyNzUgLW8gY29yZS5lbGYudW5zaWduZWQgLXgga2VybmVsMS5kZXIgXAor
ICBrZXJuZWwyLmRlciAtcCAvZ3J1YiAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICQoc3RhdCAt
YyAnJXMnIC4vZW1wdHkuc2lnKSBcCisgIC0tbW9kdWxlcz0iYXBwZW5kZWRzaWcgLi4uIiAuLi4K
KworIyBSZW1vdmUgdGhlIHNpZ25hdHVyZSBmaWxlcy4KKworcm0gLi9lbXB0eS5zaWcgLi9lbXB0
eS5wN3MKKworIyBHZW5lcmF0ZSBhIHJhdyBzaWduYXR1cmUgZm9yIEdSVUIgaW1hZ2Ugc2lnbmlu
ZyB1c2luZyBPcGVuU1NMLgorCitvcGVuc3NsIGNtcyAtc2lnbiAtYmluYXJ5IC1ub2NlcnRzIC1p
biBjb3JlLmVsZi51bnNpZ25lZCAtc2lnbmVyIFwKKyAgZ3J1YjEuZGVyIC1pbmtleSBncnViMS5r
ZXkgLXNpZ25lciBncnViMi5kZXIgLWlua2V5IGdydWIyLmtleSBcCisgIC1vdXQgY29yZS5wN3Mg
LW91dGZvcm0gREVSIC1ub2F0dHIgLW1kIHNoYTI1NgorCisjIFNpZ24gYSBHUlVCIGltYWdlIHRv
IGdldCBhbiBpbWFnZSBmaWxlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgorCitzaWduLWZp
bGUgLXMgY29yZS5wN3Mgc2hhMjU2IC9kZXYvbnVsbCBjb3JlLmVsZi51bnNpZ25lZCBjb3JlLmVs
Zi5zaWduZWQKKworQGVuZCBncm91cAorQGVuZCBleGFtcGxlCitAaXRlbSBEb24ndCBmb3JnZXQg
dG8gaW5zdGFsbCB0aGUgc2lnbmVkIGltYWdlIGFzIHJlcXVpcmVkCisoZS5nLiBvbiBwb3dlcnBj
LWllZWUxMjc1LCB0byB0aGUgUFJlUCBwYXJ0aXRpb24pLgorQGV4YW1wbGUKK0Bncm91cAorIyBJ
bnN0YWxsIHNpZ25lZCBHUlVCIGltYWdlIHRvIHRoZSBQUmVQIHBhcnRpdGlvbiBvbiBwb3dlcnBj
LWllZWUxMjc1CisKK2RkIGlmPWNvcmUuZWxmLnNpZ25lZCBvZj0vZGV2L3NkYTEKKworQGVuZCBn
cm91cAorQGVuZCBleGFtcGxlCitAZW5kIGl0ZW1pemUKKworQXMgd2l0aCBVRUZJIHNlY3VyZSBi
b290LCBpdCBpcyBuZWNlc3NhcnkgdG8gYnVpbGQtaW4gdGhlIHJlcXVpcmVkIG1vZHVsZXMsCitv
ciBzaWduIHRoZW0gaWYgdGhleSBhcmUgbm90IHBhcnQgb2YgdGhlIEdSVUIgaW1hZ2UuCisKIEBu
b2RlIFBsYXRmb3JtIGxpbWl0YXRpb25zCiBAY2hhcHRlciBQbGF0Zm9ybSBsaW1pdGF0aW9ucwog
Ci0tIAoyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
