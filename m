Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82022C83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 11:50:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTIJ-0006El-2r; Wed, 09 Jul 2025 07:48:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTHm-00067L-Oc
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:48:28 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTHk-0006rB-Ge
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:48:26 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5695buxR024033;
 Wed, 9 Jul 2025 11:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=gEK9P9vurR4sg7TZS
 VzU5eOjyUP01jXmFV1uaQGa0Hk=; b=thaT+4TQ5yfwYzbrotVTK9WDu7SYsWQtf
 4xRdJzQ0zVcDvOQs5SIa+jR7N2GdShoiunpc1FDTWVg0na7cQ0YIaLIya5KAiIFk
 MeXX1AW3teYLd68kYFZ6IVn6Q7wNsmAStbuZAlJqUreykfFiBVMjVSNVbLsDLw3/
 cndswHBRQ8s7XP0NB9hLzMYFDBsFtind4+t6g8M1LToy0fXW/l7AtG7Txwr/FRwJ
 2jzqAYsw+RxeLPEejQ7lrSmohGSNIQqAKugn3KRPkKB1DczxnR5qMyIrphHNtdrB
 fjf9Spta2WRl3nCBzOduAYjcroivioYOWLMdAiBoZ2cQa4VTm9ZJw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puk462c3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:48:17 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5698S6sd024330;
 Wed, 9 Jul 2025 11:48:16 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qh32fnu4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:48:15 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 569BmCBD30278318
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Jul 2025 11:48:12 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1A2FD20043;
 Wed,  9 Jul 2025 11:48:12 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6379B2004B;
 Wed,  9 Jul 2025 11:48:09 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.9])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Jul 2025 11:48:09 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com,
 ssrish@linux.ibm.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, dja@axtens.net,
 "Alastair D'Silva" <alastair@d-silva.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 06/23] pgp: Rename OBJ_TYPE_PUBKEY to OBJ_TYPE_GPG_PUBKEY
Date: Wed,  9 Jul 2025 17:15:23 +0530
Message-Id: <20250709114540.58608-7-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250709114540.58608-1-sudhakar@linux.ibm.com>
References: <20250709114540.58608-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA5MDEwNiBTYWx0ZWRfX5yEM5DkFtQLp
 Pkc89oDVRAZth9wwKqtj0Zcu19KwJQJanwpU7wbsZrLO14w0uwoK5nX3THntK8FxS+BQJ1x/4rq
 8gxQuHO9MhPwdhMCtiyjqYzm2Y4ocu2yWfLy0l27tW0JxR5Z6Q4LbDla8xR7P46LJxWyqizqr3U
 rkrmhEFdIpR6tn2i5f5TTKWUdPs40y4w4IrB1b5UYir5pu9ADQYB6KbPd+AGKIhGNXVqRDtT1di
 ne/rfJIJ1D6BMYiQ07NQvQy3hjHDwUbwzq+qKXXGRRYasUE5Yr5KfG0lLS3/jrwe5ubArW+6STY
 oHbN4wn4oBV0CjWjJdpaurw6cABMHc2Nq2NczBCBlyTxDuZxcqRh2Byw2MgqZgwUyb2CH1pJdw8
 OATQ0NZpbGOKDEmdJocSASvJLpsbIIw5gvJY76OBX3lxVR1V0anU4saYXos2Evh5pyTemej8
X-Authority-Analysis: v=2.4 cv=XYeJzJ55 c=1 sm=1 tr=0 ts=686e5701 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=Wb1JkmetP80A:10 a=kA6JbDqgAAAA:8 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=VYuFyf3KABIQQANqjAEA:9
 a=bBOWYmWi5BjVhS_kLNXU:22 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-ORIG-GUID: ortjj8U1Aj_nKKMYyBQG_nKW8IbU5_6C
X-Proofpoint-GUID: ortjj8U1Aj_nKKMYyBQG_nKW8IbU5_6C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-09_02,2025-07-08_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 mlxscore=0 impostorscore=0 phishscore=0 bulkscore=0 clxscore=1011
 spamscore=0 mlxlogscore=999 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507090106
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

UHJpb3IgdG8gdGhlIGFkZGl0aW9uIG9mIHRoZSBYLjUwOSBwdWJsaWMga2V5IHN1cHBvcnQgZm9y
IGFwcGVuZGVkCnNpZ25hdHVyZSwgY3VycmVudCBQR1Agc2lnbmF0dXJlIHJlbGllZCBvbiB0aGUg
R1BHIHB1YmxpYyBrZXkuIENoYW5naW5nCnRoZSBlbnVtIG5hbWUgZnJvbSAiT0JKX1RZUEVfUFVC
S0VZIiB0byAiT0JKX1RZUEVfR1BHX1BVQktFWSIgdG8KZGlmZmVyZW50aWF0ZSBiZXR3ZWVuIHg1
MDkgY2VydGlmaWNhdGUgYmFzZWQgYXBwZW5kZWQgc2lnbmF0dXJlIGFuZApHUEcgY2VydGlmaWNh
dGUgYmFzZWQgUEdQIHNpZ25hdHVyZS4KClNpZ25lZC1vZmYtYnk6IEFsYXN0YWlyIEQnU2lsdmEg
PGFsYXN0YWlyQGQtc2lsdmEub3JnPgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFA
YXh0ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvcGdwLmMgfCAyICstCiBpbmNsdWRlL2dy
dWIva2VybmVsLmggICAgfCAyICstCiB1dGlsL2dydWItbWtpbWFnZS5jICAgICAgfCAyICstCiB1
dGlsL21raW1hZ2UuYyAgICAgICAgICAgfCAyICstCiA0IGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0
aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMv
cGdwLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvcGdwLmMKaW5kZXggM2JlMDIyNTkzLi5kNDlmNGNi
ZjQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYworKysgYi9ncnViLWNvcmUv
Y29tbWFuZHMvcGdwLmMKQEAgLTk0NCw3ICs5NDQsNyBAQCBHUlVCX01PRF9JTklUKHBncCkKICAg
ICBncnViX21lbXNldCAoJnBzZXVkb19maWxlLCAwLCBzaXplb2YgKHBzZXVkb19maWxlKSk7CiAK
ICAgICAvKiBOb3QgYW4gRUxGIG1vZHVsZSwgc2tpcC4gICovCi0gICAgaWYgKGhlYWRlci0+dHlw
ZSAhPSBPQkpfVFlQRV9QVUJLRVkpCisgICAgaWYgKGhlYWRlci0+dHlwZSAhPSBPQkpfVFlQRV9H
UEdfUFVCS0VZKQogICAgICAgY29udGludWU7CiAKICAgICBwc2V1ZG9fZmlsZS5mcyA9ICZwc2V1
ZG9fZnM7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIva2VybmVsLmggYi9pbmNsdWRlL2dydWIv
a2VybmVsLmgKaW5kZXggNjEyMWMxZTY2Li44ODUyODlmNWQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUv
Z3J1Yi9rZXJuZWwuaAorKysgYi9pbmNsdWRlL2dydWIva2VybmVsLmgKQEAgLTI4LDcgKzI4LDcg
QEAgZW51bQogICBPQkpfVFlQRV9NRU1ESVNLLAogICBPQkpfVFlQRV9DT05GSUcsCiAgIE9CSl9U
WVBFX1BSRUZJWCwKLSAgT0JKX1RZUEVfUFVCS0VZLAorICBPQkpfVFlQRV9HUEdfUFVCS0VZLAog
ICBPQkpfVFlQRV9EVEIsCiAgIE9CSl9UWVBFX0RJU0FCTEVfU0hJTV9MT0NLLAogICBPQkpfVFlQ
RV9ESVNBQkxFX0NMSQpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1raW1hZ2UuYyBiL3V0aWwvZ3J1
Yi1ta2ltYWdlLmMKaW5kZXggYzk1OWQzNDY5Li4wYjE0YTkzNjAgMTAwNjQ0Ci0tLSBhL3V0aWwv
Z3J1Yi1ta2ltYWdlLmMKKysrIGIvdXRpbC9ncnViLW1raW1hZ2UuYwpAQCAtNzUsNyArNzUsNyBA
QCBzdGF0aWMgc3RydWN0IGFyZ3Bfb3B0aW9uIG9wdGlvbnNbXSA9IHsKICAgIC8qIFRSQU5TTEFU
T1JTOiAiZW1iZWQiIGlzIGEgdmVyYiAoY29tbWFuZCBkZXNjcmlwdGlvbikuICAiKi8KICAgeyJj
b25maWciLCAgICdjJywgTl8oIkZJTEUiKSwgMCwgTl8oImVtYmVkIEZJTEUgYXMgYW4gZWFybHkg
Y29uZmlnIiksIDB9LAogICAgLyogVFJBTlNMQVRPUlM6ICJlbWJlZCIgaXMgYSB2ZXJiIChjb21t
YW5kIGRlc2NyaXB0aW9uKS4gICIqLwotICB7InB1YmtleSIsICAgJ2snLCBOXygiRklMRSIpLCAw
LCBOXygiZW1iZWQgRklMRSBhcyBwdWJsaWMga2V5IGZvciBzaWduYXR1cmUgY2hlY2tpbmciKSwg
MH0sCisgIHsicHVia2V5IiwgICAnaycsIE5fKCJGSUxFIiksIDAsIE5fKCJlbWJlZCBGSUxFIGFz
IHB1YmxpYyBrZXkgZm9yIFBHUCBzaWduYXR1cmUgY2hlY2tpbmciKSwgMH0sCiAgIC8qIFRSQU5T
TEFUT1JTOiBOT1RFIGlzIGEgbmFtZSBvZiBzZWdtZW50LiAgKi8KICAgeyJub3RlIiwgICAnbics
IDAsIDAsIE5fKCJhZGQgTk9URSBzZWdtZW50IGZvciBDSFJQIElFRUUxMjc1IiksIDB9LAogICB7
Im91dHB1dCIsICAnbycsIE5fKCJGSUxFIiksIDAsIE5fKCJvdXRwdXQgYSBnZW5lcmF0ZWQgaW1h
Z2UgdG8gRklMRSBbZGVmYXVsdD1zdGRvdXRdIiksIDB9LApkaWZmIC0tZ2l0IGEvdXRpbC9ta2lt
YWdlLmMgYi91dGlsL21raW1hZ2UuYwppbmRleCA5NjE4YjM3Y2YuLjYxYzRlNzhlMiAxMDA2NDQK
LS0tIGEvdXRpbC9ta2ltYWdlLmMKKysrIGIvdXRpbC9ta2ltYWdlLmMKQEAgLTEwNTYsNyArMTA1
Niw3IEBAIGdydWJfaW5zdGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29uc3QgY2hhciAqZGlyLCBjb25z
dCBjaGFyICpwcmVmaXgsCiAJY3VycyA9IGdydWJfdXRpbF9nZXRfaW1hZ2Vfc2l6ZSAocHVia2V5
X3BhdGhzW2ldKTsKIAogCWhlYWRlciA9IChzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyICopIChr
ZXJuZWxfaW1nICsgb2Zmc2V0KTsKLQloZWFkZXItPnR5cGUgPSBncnViX2hvc3RfdG9fdGFyZ2V0
MzIgKE9CSl9UWVBFX1BVQktFWSk7CisJaGVhZGVyLT50eXBlID0gZ3J1Yl9ob3N0X3RvX3Rhcmdl
dDMyIChPQkpfVFlQRV9HUEdfUFVCS0VZKTsKIAloZWFkZXItPnNpemUgPSBncnViX2hvc3RfdG9f
dGFyZ2V0MzIgKGN1cnMgKyBzaXplb2YgKCpoZWFkZXIpKTsKIAlvZmZzZXQgKz0gc2l6ZW9mICgq
aGVhZGVyKTsKIAotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
