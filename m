Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 842ADC5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 16:00:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1NV-0003ps-7Q; Tue, 10 Jun 2025 11:59:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1HM-00072g-VJ
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:49 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1HK-0007ZV-6U
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:48 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ABp7rG031572;
 Tue, 10 Jun 2025 15:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=+mfdbxg6lc+AEwUfY
 v/VJoB2b8V+4mCssID4TSLOBdc=; b=rtMASf/ObQ1H164xDQhPtoj/NoHHNJNpI
 2UCBsSSA0xjngIrTtO5l9FCNeu84Bxa+ICP10h63sQyNISR51rk7AmzNrDHQ/Jka
 MIqd7Io7GcJTdahSQxyoFPqxRGj/RiHhUtkNexbexvwFaBnjjoVmoAybjLwd0RD4
 6vSRyWHA22S5AiMagf7u+brwh0mADuNUpTTIz1nxzlzTtdw7lPm018duWa8aOZhc
 yu8FWH/XVWuBFy7y8ThoQF3yOMmkdYLwRKBs4gU0H6NIm+zq197H1qU33JSybVII
 PwRiOxICpd+H117YA+f7Qg33iXHk72Dz55fbZlhZ4nqXKqOfGbTCA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474hguee8u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:52:37 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ADNxEl014912;
 Tue, 10 Jun 2025 15:52:36 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4750rp356g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:52:36 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFqWeu35651982
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:52:33 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D848B20043;
 Tue, 10 Jun 2025 15:52:32 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A653D20040;
 Tue, 10 Jun 2025 15:52:28 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:52:28 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, Sudhakar <sudhakar@linux.ibm.com>,
 stefanb@linux.ibm.com, avnish@linux.ibm.com,
 "Alastair D'Silva" <alastair@d-silva.org>
Subject: [PATCH v3 07/25] PGP: renames the OBJ_TYPE_PUBKEY
Date: Tue, 10 Jun 2025 21:20:41 +0530
Message-ID: <20250610155100.440044-8-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Pfr/hjhd c=1 sm=1 tr=0 ts=684854c5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=6IFa9wvqVegA:10 a=kA6JbDqgAAAA:8 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=bcbO8iTLAfmGqmdM7hEA:9 a=bBOWYmWi5BjVhS_kLNXU:22
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: Yw5sGTNwubC3NvzmhUDt8l1GSlQCsFj0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyMiBTYWx0ZWRfX+hXs61vdZoop
 7qDUCvGdSh52koN3KScpZdD52ayEZJ1IRYC+Y8DyJhtQ5lhie78XjUMSr53q/XQobJSknhFZKEA
 WomtbLZN7CIs7yiE34MHMRsNjGmE0WqmoEEOKpT6PjwoR49yYFTth5yIBqlvtvOD3yO1mtBbP30
 +Mxn9uWSyhN2FxbT0PeOxiJXBJ8T86UZ0G90fA0Gh3OGqDAw3b2FhNvoOLstfyqGKhUp6dF7HNg
 M0Q3tiRWG70QAsLY2mQyf6cwS0XLxib1VEFRPjEc+mfQ4C3Hnx1FW35tbH0QljFARZ8Dm5hRYlQ
 REfhaJm2I75W6squXI5h9uvUjntnsYS85AstbSgdJNec59K7FqelOdTzpq87sX3bbmQHhz/7nsV
 WeHPCGwHUIMvtmUyTRkSim5SRNI7EY4XThAjc26CGMqBhoEPxtoV1Byl4zXK/2zA7AJAMQj1
X-Proofpoint-ORIG-GUID: Yw5sGTNwubC3NvzmhUDt8l1GSlQCsFj0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0
 priorityscore=1501 impostorscore=0 suspectscore=0 adultscore=0
 clxscore=1015 phishscore=0 bulkscore=0 malwarescore=0 mlxlogscore=999
 mlxscore=0 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2505280000 definitions=main-2506100122
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

cmVuYW1lcyB0aGUgT0JKX1RZUEVfUFVCS0VZIHRvIE9CSl9UWVBFX0dQR19QVUJLRVkKClNpZ25l
ZC1vZmYtYnk6IEFsYXN0YWlyIEQnU2lsdmEgPGFsYXN0YWlyQGQtc2lsdmEub3JnPgpTaWduZWQt
b2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogU3Vk
aGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENo
b3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9wZ3Au
YyB8IDIgKy0KIGluY2x1ZGUvZ3J1Yi9rZXJuZWwuaCAgICB8IDIgKy0KIHV0aWwvZ3J1Yi1ta2lt
YWdlLmMgICAgICB8IDIgKy0KIHV0aWwvbWtpbWFnZS5jICAgICAgICAgICB8IDIgKy0KIDQgZmls
ZXMgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9jb21tYW5kcy9wZ3AuYyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwppbmRl
eCA5NjFhYmY3NzUuLmZhM2VmNWM3NSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3Bn
cC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwpAQCAtOTQ0LDcgKzk0NCw3IEBAIEdS
VUJfTU9EX0lOSVQocGdwKQogICAgIGdydWJfbWVtc2V0ICgmcHNldWRvX2ZpbGUsIDAsIHNpemVv
ZiAocHNldWRvX2ZpbGUpKTsKIAogICAgIC8qIE5vdCBhbiBFTEYgbW9kdWxlLCBza2lwLiAgKi8K
LSAgICBpZiAoaGVhZGVyLT50eXBlICE9IE9CSl9UWVBFX1BVQktFWSkKKyAgICBpZiAoaGVhZGVy
LT50eXBlICE9IE9CSl9UWVBFX0dQR19QVUJLRVkpCiAgICAgICBjb250aW51ZTsKIAogICAgIHBz
ZXVkb19maWxlLmZzID0gJnBzZXVkb19mczsKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9rZXJu
ZWwuaCBiL2luY2x1ZGUvZ3J1Yi9rZXJuZWwuaAppbmRleCA2MTIxYzFlNjYuLjg4NTI4OWY1ZCAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2tlcm5lbC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9rZXJu
ZWwuaApAQCAtMjgsNyArMjgsNyBAQCBlbnVtCiAgIE9CSl9UWVBFX01FTURJU0ssCiAgIE9CSl9U
WVBFX0NPTkZJRywKICAgT0JKX1RZUEVfUFJFRklYLAotICBPQkpfVFlQRV9QVUJLRVksCisgIE9C
Sl9UWVBFX0dQR19QVUJLRVksCiAgIE9CSl9UWVBFX0RUQiwKICAgT0JKX1RZUEVfRElTQUJMRV9T
SElNX0xPQ0ssCiAgIE9CSl9UWVBFX0RJU0FCTEVfQ0xJCmRpZmYgLS1naXQgYS91dGlsL2dydWIt
bWtpbWFnZS5jIGIvdXRpbC9ncnViLW1raW1hZ2UuYwppbmRleCBlMjlhZTlmYzQuLmIzOWQzNWJi
MSAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1raW1hZ2UuYworKysgYi91dGlsL2dydWItbWtpbWFn
ZS5jCkBAIC03NSw3ICs3NSw3IEBAIHN0YXRpYyBzdHJ1Y3QgYXJncF9vcHRpb24gb3B0aW9uc1td
ID0gewogICAgLyogVFJBTlNMQVRPUlM6ICJlbWJlZCIgaXMgYSB2ZXJiIChjb21tYW5kIGRlc2Ny
aXB0aW9uKS4gICIqLwogICB7ImNvbmZpZyIsICAgJ2MnLCBOXygiRklMRSIpLCAwLCBOXygiZW1i
ZWQgRklMRSBhcyBhbiBlYXJseSBjb25maWciKSwgMH0sCiAgICAvKiBUUkFOU0xBVE9SUzogImVt
YmVkIiBpcyBhIHZlcmIgKGNvbW1hbmQgZGVzY3JpcHRpb24pLiAgIiovCi0gIHsicHVia2V5Iiwg
ICAnaycsIE5fKCJGSUxFIiksIDAsIE5fKCJlbWJlZCBGSUxFIGFzIHB1YmxpYyBrZXkgZm9yIHNp
Z25hdHVyZSBjaGVja2luZyIpLCAwfSwKKyAgeyJwdWJrZXkiLCAgICdrJywgTl8oIkZJTEUiKSwg
MCwgTl8oImVtYmVkIEZJTEUgYXMgcHVibGljIGtleSBmb3IgUEdQIHNpZ25hdHVyZSBjaGVja2lu
ZyIpLCAwfSwKICAgLyogVFJBTlNMQVRPUlM6IE5PVEUgaXMgYSBuYW1lIG9mIHNlZ21lbnQuICAq
LwogICB7Im5vdGUiLCAgICduJywgMCwgMCwgTl8oImFkZCBOT1RFIHNlZ21lbnQgZm9yIENIUlAg
SUVFRTEyNzUiKSwgMH0sCiAgIHsib3V0cHV0IiwgICdvJywgTl8oIkZJTEUiKSwgMCwgTl8oIm91
dHB1dCBhIGdlbmVyYXRlZCBpbWFnZSB0byBGSUxFIFtkZWZhdWx0PXN0ZG91dF0iKSwgMH0sCmRp
ZmYgLS1naXQgYS91dGlsL21raW1hZ2UuYyBiL3V0aWwvbWtpbWFnZS5jCmluZGV4IDk2MThiMzdj
Zi4uNjFjNGU3OGUyIDEwMDY0NAotLS0gYS91dGlsL21raW1hZ2UuYworKysgYi91dGlsL21raW1h
Z2UuYwpAQCAtMTA1Niw3ICsxMDU2LDcgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChj
b25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKIAljdXJzID0gZ3J1Yl91dGlsX2dl
dF9pbWFnZV9zaXplIChwdWJrZXlfcGF0aHNbaV0pOwogCiAJaGVhZGVyID0gKHN0cnVjdCBncnVi
X21vZHVsZV9oZWFkZXIgKikgKGtlcm5lbF9pbWcgKyBvZmZzZXQpOwotCWhlYWRlci0+dHlwZSA9
IGdydWJfaG9zdF90b190YXJnZXQzMiAoT0JKX1RZUEVfUFVCS0VZKTsKKwloZWFkZXItPnR5cGUg
PSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKE9CSl9UWVBFX0dQR19QVUJLRVkpOwogCWhlYWRlci0+
c2l6ZSA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoY3VycyArIHNpemVvZiAoKmhlYWRlcikpOwog
CW9mZnNldCArPSBzaXplb2YgKCpoZWFkZXIpOwogCi0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
