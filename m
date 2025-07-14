Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8FE0C83F17
	for <grub-devel@archiver.kernel.org>; Mon, 14 Jul 2025 18:48:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubODk-0001E4-06; Mon, 14 Jul 2025 14:48:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN6I-0003UE-Q2
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:36:35 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN6E-0006Ya-4G
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:36:25 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56E7oqkc027529;
 Mon, 14 Jul 2025 17:36:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=WrvFVar7bmgFVXpjf
 /eJDzrWNzM1xe59xWJsBJ9YSS0=; b=nx5h62Lq+PGuVYBwGdUaq4OkCwG8eYmf/
 ktKzH2asQqTy40aKR2gCFQybHvP2Xu27GnEyoNIaglifXhTzPqx4hCVKrPT0XViu
 NOQ1t0vFKhIRd2qgoqSpubyTBMmLsmK53xNQbiRHh12PdubRcZy0boEee5sNXYfv
 4Spb0kC7hJI1urJ4b4IsdxuwSwDh7NWpt961BHbRAc9yh/C8C1nMpbpBRIRgJEna
 WhHS8L7z5YpGX9tH9z33U9ABpRfpcbe6pkxd/KvgfRDXDY6cijzaJDI8HAv066CW
 Eo6HgNroeJYihsiE2YUPdxtQcCG3l6wxZwYlVXgh+Zg15pnWVRFDg==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47vdfmduq8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:36:12 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56EHKLeg008164;
 Mon, 14 Jul 2025 17:36:11 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47v2e0f1md-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:36:11 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56EHa7xw37224752
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Jul 2025 17:36:07 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 65E3F20043;
 Mon, 14 Jul 2025 17:36:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BABDD20040;
 Mon, 14 Jul 2025 17:36:04 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.31.22])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Jul 2025 17:36:04 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 "Alastair D'Silva" <alastair@d-silva.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v5 05/21] pgp: Rename OBJ_TYPE_PUBKEY to OBJ_TYPE_GPG_PUBKEY
Date: Mon, 14 Jul 2025 23:04:57 +0530
Message-Id: <20250714173513.68324-6-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250714173513.68324-1-sudhakar@linux.ibm.com>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: GnSvEOaG1sqr9D52tqC5S132EDmsXHPE
X-Authority-Analysis: v=2.4 cv=JOI7s9Kb c=1 sm=1 tr=0 ts=6875400c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=Wb1JkmetP80A:10 a=kA6JbDqgAAAA:8 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=VYuFyf3KABIQQANqjAEA:9
 a=bBOWYmWi5BjVhS_kLNXU:22 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-ORIG-GUID: GnSvEOaG1sqr9D52tqC5S132EDmsXHPE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzE0MDEwNCBTYWx0ZWRfX1Louuq5D7kRB
 ZmqOoiAeKCAMX6x+r3YQHBgkKk7BLjTyA446XkBws0xrwmyHivbivMOG7OpmMlrj3TGLVixaDaq
 AOUuEM3Fw+czlSSgSf+KkE7qTkXCYFlc1JshiGpO1l//qkuXigfa960cD0rGYpucGyGRqiBjcBa
 F1TIW8P4HXSgLJ3HsvpqkoFJFSOx9ZftAgkU9chnS9/+KB5i6nkr2WMlLK9TMZCAL8sSUiVD4VV
 1tS1U67/9p/IBL+rNelZ+2m6eBgZ38eBNAqiGsVp41xbYXcxp8hXkE48R6Tvv+DeKlfS0GN6MI6
 27eW0C+QJwci0Qo6kcv8oI0cbh/IHvBjfJTvVUtjiXzxj+hK+QX8PJXvPTRqZhG7W2NPcA7y3Gs
 VqQo3jZYQP8vzrN2IBZbT0T6J/sK+X+4I3hTZzXDni9AaeMn0bRoOjCbfmVoUATlPgUI3xXT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-14_01,2025-07-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 mlxlogscore=999 malwarescore=0 clxscore=1015 bulkscore=0
 priorityscore=1501 mlxscore=0 spamscore=0 adultscore=0 impostorscore=0
 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507140104
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
cGdwLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvcGdwLmMKaW5kZXggMjUxZWQxYjA2Li5hMjU0OWY5
ZmQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYworKysgYi9ncnViLWNvcmUv
Y29tbWFuZHMvcGdwLmMKQEAgLTkyMCw3ICs5MjAsNyBAQCBHUlVCX01PRF9JTklUKHBncCkKICAg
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
Yi1ta2ltYWdlLmMKaW5kZXggMjc1YWQ0OWJiLi4wMjdjMzE2YTUgMTAwNjQ0Ci0tLSBhL3V0aWwv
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
