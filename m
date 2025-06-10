Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6FD6FC5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 15:59:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1NI-0003kt-JL; Tue, 10 Jun 2025 11:58:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Hi-00073i-9G
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:53:10 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Hf-0007aj-AL
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:53:09 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ACC0gU032326;
 Tue, 10 Jun 2025 15:53:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=9drgIwgkwfvxa7kPE
 DquNEp451Sqj5okVDeHKUgKrn8=; b=TRv9UT7jJPpoDDI3qobUL6dR9qFaK/r8f
 XDZkFH3zgBqYtzWGUMOEivO7poNde+f7xo2MQS7PTCiFzkRkWTR4Jygs+3WrgkY0
 8FALJHeOWb2DHdCoqZhYgSdA2rpI0IrAd9T5QUZlDbQoowyAUdSBGBnCl0W8ILiK
 MuORKAJGw9K+h2C/zRkDTqQdl4KdxrpsT3UIOwkiHSH4IhY9CqyN/fWDTvSaCM0P
 W0NCiJaxjopm7dWkLpeuHWt4scyL5gfeIrfKgmtSa1996regNqFaBQC3X10BBjOb
 x+uDUDBsXwXd6zJDzsSbsUqGzteMfqNU2Y2wr1mYPO4fp65vYbapA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474dv7f82a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:53:03 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ACBKFC021905;
 Tue, 10 Jun 2025 15:53:01 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47504yu9gm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:53:01 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFqwgk7602492
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:52:58 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EDCAA20043;
 Tue, 10 Jun 2025 15:52:57 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7063920040;
 Tue, 10 Jun 2025 15:52:54 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:52:54 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Javier Martinez Canillas <javierm@redhat.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v3 10/25] appended signatures: parse ASN1 node
Date: Tue, 10 Jun 2025 21:20:44 +0530
Message-ID: <20250610155100.440044-11-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: xCc97MStc3UtjiLds7eUydaUYP1sIu8F
X-Proofpoint-GUID: xCc97MStc3UtjiLds7eUydaUYP1sIu8F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyNyBTYWx0ZWRfXyVaYNIYCNetP
 5aMola/SFgRwRKWANMXWkPEPnI8qqFdJjDrQPXKkOj1vVVnO4Q4h8bG/OGPcWU7TvnKlGx+c6zj
 gux1AqNRtEhlTfYYPUtmCPDWTD/tv6QAT54QPa0m6famr6g8jCcpsVrBEczmnO50QjMW8BHqotx
 tnZhQ7lDNHp8+/upDj4wu9Ws40DVPjnZwZr7wFON3gfQB5rS+7S63/GRZUWolsKvjkN93rhyFrM
 yJrjHpxGkXue14RWhcJ0+1ItDdQjRxWSEeJgQ0WClzUCK4hDxi9hSkgSW8o/8BQMm4m4kOsxzYZ
 qUjWnE/hDwY9UDEkaMmcBkGor971+2m1RwV2BmnnptztstaJEEJxWtEvGvUIgg+kOE8W30+I1rM
 55D2ajK10floYgLWQ7K2pFad7LZdTpwEZTF/Z18ULh/gR0qn2+TcgT60gdzJ5mvn31oRIo8d
X-Authority-Analysis: v=2.4 cv=CfMI5Krl c=1 sm=1 tr=0 ts=684854df cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=6IFa9wvqVegA:10 a=mDV3o1hIAAAA:8 a=JuTF4qcAAAAA:8 a=20KFwNOVAAAA:8
 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=QQTzU-B8HNZ-fe_KibsA:9 a=WlT8qwTXB_Kj6um4hl3b:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 phishscore=0 priorityscore=1501 clxscore=1011 impostorscore=0 mlxscore=0
 suspectscore=0 mlxlogscore=999 adultscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpUaGlzIGNvZGUgYWxsb3dzIHVz
IHRvIHBhcnNlIEFTTjEgbm9kZSBhbmQgYWxsb2NhdGluZyBtZW1vcnkgdG8gc3RvcmUgaXQuCkl0
IHdpbGwgd29yayBmb3IgYW55dGhpbmcgd2hlcmUgdGhlIHNpemUgbGlidGFzbjEgcmV0dXJucyBp
cyByaWdodDoKIC0gSW50ZWdlcnMKIC0gT2N0ZXQgc3RyaW5ncwogLSBERVIgZW5jb2Rpbmcgb2Yg
b3RoZXIgc3RydWN0dXJlcwpJdCB3aWxsIF9ub3RfIHdvcmsgZm9yIHRoaW5ncyB3aGVyZSBsaWJ0
YXNuMSBzaXplIHJlcXVpcmVzIGFkanVzdG1lbnQ6CiAtIFN0cmluZ3MgdGhhdCByZXF1aXJlIGFu
IGV4dHJhIE5VTEwgYnl0ZSBhdCB0aGUgZW5kCiAtIEJpdCBzdHJpbmdzIGJlY2F1c2UgbGlidGFz
bjEgcmV0dXJucyB0aGUgbGVuZ3RoIGluIGJpdHMsIG5vdCBieXRlcy4KSWYgdGhlIGZ1bmN0aW9u
IHJldHVybnMgYSBub24tTlVMTCB2YWx1ZSwgdGhlIGNhbGxlciBtdXN0IGZyZWUgaXQuCgpTaWdu
ZWQtb2ZmLWJ5OiBKYXZpZXIgTWFydGluZXogQ2FuaWxsYXMgPGphdmllcm1AcmVkaGF0LmNvbT4g
IyBFS1Ugc3VwcG9ydApSZXBvcnRlZC1ieTogTWljaGFsIFN1Y2hhbmVrIDxtc3VjaGFuZWtAc3Vz
ZS5jb20+ICMga2V5IHVzYWdlIGlzc3VlClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRq
YUBheHRlbnMubmV0PgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2Fy
QGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5j
b20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmggfCA0
MiArKysrKysrKysKIGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hc24xdXRpbC5jICAg
IHwgOTYgKysrKysrKysrKysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMTM4IGluc2VydGlv
bnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcv
YXBwZW5kZWRzaWcuaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9jb21tYW5kcy9hcHBl
bmRlZHNpZy9hc24xdXRpbC5jCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2FwcGVuZGVkc2lnLmggYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBw
ZW5kZWRzaWcuaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjVlMTMzYmVl
NQotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBl
bmRlZHNpZy5oCkBAIC0wLDAgKzEsNDIgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMCwgMjAyMiBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqICBDb3B5cmlnaHQgKEMpIDIwMjAsIDIwMjIsIDIwMjUgSUJN
IENvcnBvcmF0aW9uCisgKgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRp
c3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisgKiAgdGhlIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IK
KyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorICoKKyAqICBHUlVCIGlz
IGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0
IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkg
b2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBP
U0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0
YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNl
ZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKworI2luY2x1ZGUgPGxpYnRh
c24xLmg+CisKK2V4dGVybiBhc24xX25vZGUgZ3J1Yl9nbnV0bHNfZ251dGxzX2FzbjsKK2V4dGVy
biBhc24xX25vZGUgZ3J1Yl9nbnV0bHNfcGtpeF9hc247CisKKy8qIERvIGxpYnRhc24xIGluaXQg
Ki8KK2V4dGVybiBpbnQKK2FzbjFfaW5pdCAodm9pZCk7CisKKy8qCisgKiBSZWFkIGEgdmFsdWUg
ZnJvbSBhbiBBU04xIG5vZGUsIGFsbG9jYXRpbmcgbWVtb3J5IHRvIHN0b3JlIGl0LgorICogSXQg
d2lsbCB3b3JrIGZvciBhbnl0aGluZyB3aGVyZSB0aGUgc2l6ZSBsaWJ0YXNuMSByZXR1cm5zIGlz
IHJpZ2h0OgorICogIC0gSW50ZWdlcnMKKyAqICAtIE9jdGV0IHN0cmluZ3MKKyAqICAtIERFUiBl
bmNvZGluZyBvZiBvdGhlciBzdHJ1Y3R1cmVzCisgKiBJdCB3aWxsIF9ub3RfIHdvcmsgZm9yIHRo
aW5ncyB3aGVyZSBsaWJ0YXNuMSBzaXplIHJlcXVpcmVzIGFkanVzdG1lbnQ6CisgKiAgLSBTdHJp
bmdzIHRoYXQgcmVxdWlyZSBhbiBleHRyYSBudWxsIGJ5dGUgYXQgdGhlIGVuZAorICogIC0gQml0
IHN0cmluZ3MgYmVjYXVzZSBsaWJ0YXNuMSByZXR1cm5zIHRoZSBsZW5ndGggaW4gYml0cywgbm90
IGJ5dGVzLgorICoKKyAqIElmIHRoZSBmdW5jdGlvbiByZXR1cm5zIGEgbm9uLU5VTEwgdmFsdWUs
IHRoZSBjYWxsZXIgbXVzdCBmcmVlIGl0LgorICovCitleHRlcm4gdm9pZCAqCitncnViX2FzbjFf
YWxsb2NhdGVfYW5kX3JlYWQgKGFzbjFfbm9kZSBub2RlLCBjb25zdCBjaGFyICpuYW1lLCBjb25z
dCBjaGFyICpmcmllbmRseV9uYW1lLCBpbnQgKmNvbnRlbnRfc2l6ZSk7CmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXNuMXV0aWwuYyBiL2dydWItY29yZS9jb21t
YW5kcy9hcHBlbmRlZHNpZy9hc24xdXRpbC5jCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAw
MDAwMDAwMC4uYmRiODBhMWM1Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2FwcGVuZGVkc2lnL2FzbjF1dGlsLmMKQEAgLTAsMCArMSw5NiBAQAorLyoKKyAqICBHUlVCICAt
LSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDIwLCAyMDIy
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICogIENvcHlyaWdodCAoQykgMjAyMCwg
MjAyMiwgMjAyNSBJQk0gQ29ycG9yYXRpb24KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
KyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRo
ZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisg
KgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVz
ZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1w
bGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBB
UlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5z
ZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBj
b3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JV
Qi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisj
aW5jbHVkZSA8bGlidGFzbjEuaD4KKyNpbmNsdWRlIDxncnViL3R5cGVzLmg+CisjaW5jbHVkZSA8
Z3J1Yi9lcnIuaD4KKyNpbmNsdWRlIDxncnViL21tLmg+CisjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8u
aD4KKyNpbmNsdWRlIDxncnViL21pc2MuaD4KKyNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQu
aD4KKworI2luY2x1ZGUgImFwcGVuZGVkc2lnLmgiCisKK2FzbjFfbm9kZSBncnViX2dudXRsc19n
bnV0bHNfYXNuID0gTlVMTDsKK2FzbjFfbm9kZSBncnViX2dudXRsc19wa2l4X2FzbiA9IE5VTEw7
CisKK2V4dGVybiBjb25zdCBhc24xX3N0YXRpY19ub2RlIGdydWJfZ251dGxzX2FzbjFfdGFiW107
CitleHRlcm4gY29uc3QgYXNuMV9zdGF0aWNfbm9kZSBncnViX3BraXhfYXNuMV90YWJbXTsKKwor
LyoKKyAqIFJlYWQgYSB2YWx1ZSBmcm9tIGFuIEFTTjEgbm9kZSwgYWxsb2NhdGluZyBtZW1vcnkg
dG8gc3RvcmUgaXQuCisgKiBJdCB3aWxsIHdvcmsgZm9yIGFueXRoaW5nIHdoZXJlIHRoZSBzaXpl
IGxpYnRhc24xIHJldHVybnMgaXMgcmlnaHQ6CisgKiAgLSBJbnRlZ2VycworICogIC0gT2N0ZXQg
c3RyaW5ncworICogIC0gREVSIGVuY29kaW5nIG9mIG90aGVyIHN0cnVjdHVyZXMKKyAqIEl0IHdp
bGwgX25vdF8gd29yayBmb3IgdGhpbmdzIHdoZXJlIGxpYnRhc24xIHNpemUgcmVxdWlyZXMgYWRq
dXN0bWVudDoKKyAqICAtIFN0cmluZ3MgdGhhdCByZXF1aXJlIGFuIGV4dHJhIE5VTEwgYnl0ZSBh
dCB0aGUgZW5kCisgKiAgLSBCaXQgc3RyaW5ncyBiZWNhdXNlIGxpYnRhc24xIHJldHVybnMgdGhl
IGxlbmd0aCBpbiBiaXRzLCBub3QgYnl0ZXMuCisgKiBJZiB0aGUgZnVuY3Rpb24gcmV0dXJucyBh
IG5vbi1OVUxMIHZhbHVlLCB0aGUgY2FsbGVyIG11c3QgZnJlZSBpdC4KKyAqLwordm9pZCAqCitn
cnViX2FzbjFfYWxsb2NhdGVfYW5kX3JlYWQgKGFzbjFfbm9kZSBub2RlLCBjb25zdCBjaGFyICpu
YW1lLCBjb25zdCBjaGFyICpmcmllbmRseV9uYW1lLCBpbnQgKmNvbnRlbnRfc2l6ZSkKK3sKKyAg
aW50IHJlc3VsdDsKKyAgZ3J1Yl91aW50OF90ICp0bXBzdHIgPSBOVUxMOworICBpbnQgdG1wc3Ry
X3NpemUgPSAwOworCisgIHJlc3VsdCA9IGFzbjFfcmVhZF92YWx1ZSAobm9kZSwgbmFtZSwgTlVM
TCwgJnRtcHN0cl9zaXplKTsKKyAgaWYgKHJlc3VsdCAhPSBBU04xX01FTV9FUlJPUikKKyAgICB7
CisgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRklMRV9UWVBFLCBOXygicmVhZGluZyBz
aXplIG9mICVzIGRpZCBub3QgcmV0dXJuIGV4cGVjdGVkIHN0YXR1czogJXMiKSwKKyAgICAgICAg
ICAgICAgICAgIGZyaWVuZGx5X25hbWUsIGFzbjFfc3RyZXJyb3IgKHJlc3VsdCkpIDsKKyAgICAg
IHJldHVybiBOVUxMOworICAgIH0KKworICB0bXBzdHIgPSBncnViX21hbGxvYyAodG1wc3RyX3Np
emUpOworICBpZiAodG1wc3RyID09IE5VTEwpCisgICAgeworICAgICAgZ3J1Yl9lcnJvciAoR1JV
Ql9FUlJfT1VUX09GX01FTU9SWSwgTl8oImNvdWxkIG5vdCBhbGxvY2F0ZSBtZW1vcnkgdG8gc3Rv
cmUgJXMiKSwKKyAgICAgICAgICAgICAgICAgIGZyaWVuZGx5X25hbWUpIDsKKyAgICAgIHJldHVy
biBOVUxMOworICAgIH0KKworICByZXN1bHQgPSBhc24xX3JlYWRfdmFsdWUgKG5vZGUsIG5hbWUs
IHRtcHN0ciwgJnRtcHN0cl9zaXplKTsKKyAgaWYgKHJlc3VsdCAhPSBBU04xX1NVQ0NFU1MpCisg
ICAgeworICAgICAgZ3J1Yl9mcmVlICh0bXBzdHIpOworICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX0ZJTEVfVFlQRSwgTl8oImVycm9yIHJlYWRpbmcgJXM6ICVzIiksIGZyaWVuZGx5X25h
bWUsCisgICAgICAgICAgICAgICAgICBhc24xX3N0cmVycm9yIChyZXN1bHQpKSA7CisgICAgICBy
ZXR1cm4gTlVMTDsKKyAgICB9CisKKyAgKmNvbnRlbnRfc2l6ZSA9IHRtcHN0cl9zaXplOworCisg
IHJldHVybiB0bXBzdHI7Cit9CisKK2ludAorYXNuMV9pbml0ICh2b2lkKQoreworICBpbnQgcmVz
OworCisgIHJlcyA9IGFzbjFfYXJyYXkydHJlZSAoZ3J1Yl9nbnV0bHNfYXNuMV90YWIsICZncnVi
X2dudXRsc19nbnV0bHNfYXNuLCBOVUxMKTsKKyAgaWYgKHJlcyAhPSBBU04xX1NVQ0NFU1MpCisg
ICAgcmV0dXJuIHJlczsKKworICByZXMgPSBhc24xX2FycmF5MnRyZWUgKGdydWJfcGtpeF9hc24x
X3RhYiwgJmdydWJfZ251dGxzX3BraXhfYXNuLCBOVUxMKTsKKworICByZXR1cm4gcmVzOworfQot
LSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
