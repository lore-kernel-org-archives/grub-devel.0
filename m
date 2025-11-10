Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA164CCFA1A
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 14:59:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vITMY-0004tz-Sh; Mon, 10 Nov 2025 09:59:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITMV-0004n5-PL
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:59:19 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITMU-0001K4-5m
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:59:19 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A9NiRNV004045;
 Mon, 10 Nov 2025 14:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=uQCg6HI1bdRmmWWKp
 eiZ9lsuOcafTGikYhlNCsMJIz4=; b=r00o/y+RcDSlE7RvaN14owwAa2TZs5l0v
 NsriiTe69TWxwKMe+zPuiKphqoVYrrb0I6dKUWxjPaJA3Fc7IMPSKf6WH4hBfRbH
 FbFauRmM044VohJM6pCAAj1vHLiHu67d231uXVY58lWoXCQgAjaQr1fkDQXAfAhk
 GP0wVDax9/TYfmGGrU/m/zmNf0cSPwodJmKEkc9nADkxLswzbUXZci5n8ZHOFvRU
 7YfzobidCyq4hVzQG1qyYd5hKprjZG0JuqfdwGiZethFU6nxi2+ufqLrdFGA7OTJ
 iZqANHZM0FvG5jcicSQBuvEavdNZ7C8oi3iGoot8iaVb+//gaWQ4w==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aa5chyhhe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:59:16 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAD578W007368;
 Mon, 10 Nov 2025 14:59:15 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4aajdj5wk0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:59:15 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AAExB3616253254
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 14:59:11 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CC61C20043;
 Mon, 10 Nov 2025 14:59:11 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B73AA20040;
 Mon, 10 Nov 2025 14:59:10 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.108.22])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 10 Nov 2025 14:59:10 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 4/4] osdep/linux/getroot: add missing strdup failure checks
Date: Mon, 10 Nov 2025 20:27:22 +0530
Message-ID: <20251110145722.55123-5-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251110145722.55123-1-avnish@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Ss+dKfO0 c=1 sm=1 tr=0 ts=6911fdc4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=vmeNQ_DtSYcF_IGaLZYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDA5NSBTYWx0ZWRfX2a0H6uLD1VMi
 iAVQYQ0KDde3+n1J3oNDUNPUnbLgLtchWPrHk3NVg3LTaTSo2PwBu52f/dkxBAv5cMdXkW2XWbW
 kqESHG6PQCPL9XuQMGR9SIlaaKFdfHahGtkYC9BaCft45ao5aYG4NGUENpL1eny0whobd/M1as1
 QnlejwQsS/h044sGXm4TQphy1kxrOWeAyEIY/AhesKExRmFewNnI/hVJ6sNJwxrzTsIrPjvlA40
 ttfNcwpNZjVVSQFx9OBTMD8pzJgOJP0zyG/wsX3R58HthUZbKqFd8Sej5lF4xQad/6GkF9TOeYN
 fyUKHDyf661z2JuUdM8SaGoFFzOfW+C2tmwod8W5wC03mjcf/gFVZz0/sQ3xUfFNIPbQ3gXJIZ3
 5DTIoLDKncHdI4zMEMUA7uG9ohX2pA==
X-Proofpoint-GUID: tV-j3pZSKi6h_nM6U6KRG59DOKXQWQB1
X-Proofpoint-ORIG-GUID: tV-j3pZSKi6h_nM6U6KRG59DOKXQWQB1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080095
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBzdHJkdXAuIElmIHN0cmR1cCgpIGZhaWxzLAppdCBy
ZXR1cm5zIE5VTEwgYW5kIHBhc3NpbmcgTlVMTCB0byBhIHN0cmNocigpIGNhbgpsZWFkIHRvIHNl
Z21lbnRhdGlvbiBmYXVsdHMgb3IgdW5kZWZpbmVkIGJlaGF2aW9yLgoKU2lnbmVkLW9mZi1ieTog
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9vc2Rl
cC9saW51eC9nZXRyb290LmMgfCAxMCArKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTAgaW5z
ZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9nZXRyb290LmMg
Yi9ncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jCmluZGV4IDM4ZmUxMTAuLmQ3MWMzNzMg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9vc2RlcC9saW51eC9nZXRyb290LmMKKysrIGIvZ3J1Yi1j
b3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYwpAQCAtOTkxLDYgKzk5MSw4IEBAIGdydWJfdXRpbF9n
ZXRfcmFpZF9ncnViX2RldiAoY29uc3QgY2hhciAqb3NfZGV2KQogICAgICAgY2hhciAqcCwgKnE7
CiAKICAgICAgIHAgPSBzdHJkdXAgKG9zX2RldiArIHNpemVvZiAoIi9kZXYvbWRfZCIpIC0gMSk7
CisgICAgICBpZiAocCA9PSBOVUxMKQorICAgICAgICByZXR1cm4gTlVMTDsKIAogICAgICAgcSA9
IHN0cmNociAocCwgJ3AnKTsKICAgICAgIGlmIChxKQpAQCAtMTAwNiw2ICsxMDA4LDggQEAgZ3J1
Yl91dGlsX2dldF9yYWlkX2dydWJfZGV2IChjb25zdCBjaGFyICpvc19kZXYpCiAgICAgICBjaGFy
ICpwLCAqcTsKIAogICAgICAgcCA9IHN0cmR1cCAob3NfZGV2ICsgc2l6ZW9mICgiL2Rldi9tZC9k
IikgLSAxKTsKKyAgICAgIGlmIChwID09IE5VTEwpCisgICAgICAgIHJldHVybiBOVUxMOwogCiAg
ICAgICBxID0gc3RyY2hyIChwLCAncCcpOwogICAgICAgaWYgKHEpCkBAIC0xMDE5LDYgKzEwMjMs
OCBAQCBncnViX3V0aWxfZ2V0X3JhaWRfZ3J1Yl9kZXYgKGNvbnN0IGNoYXIgKm9zX2RldikKICAg
ICAgIGNoYXIgKnAgLCAqcTsKIAogICAgICAgcCA9IHN0cmR1cCAob3NfZGV2ICsgc2l6ZW9mICgi
L2Rldi9tZCIpIC0gMSk7CisgICAgICBpZiAocCA9PSBOVUxMKQorICAgICAgICByZXR1cm4gTlVM
TDsKIAogICAgICAgcSA9IHN0cmNociAocCwgJ3AnKTsKICAgICAgIGlmIChxKQpAQCAtMTAzMiw2
ICsxMDM4LDggQEAgZ3J1Yl91dGlsX2dldF9yYWlkX2dydWJfZGV2IChjb25zdCBjaGFyICpvc19k
ZXYpCiAgICAgICBjaGFyICpwICwgKnE7CiAKICAgICAgIHAgPSBzdHJkdXAgKG9zX2RldiArIHNp
emVvZiAoIi9kZXYvbWQvIikgLSAxKTsKKyAgICAgIGlmIChwID09IE5VTEwpCisgICAgICAgIHJl
dHVybiBOVUxMOwogCiAgICAgICBxID0gc3RyY2hyIChwLCAncCcpOwogICAgICAgaWYgKHEpCkBA
IC0xMDQ2LDYgKzEwNTQsOCBAQCBncnViX3V0aWxfZ2V0X3JhaWRfZ3J1Yl9kZXYgKGNvbnN0IGNo
YXIgKm9zX2RldikKICAgICAgIGNoYXIgKnAgLCAqcTsKIAogICAgICAgcCA9IHN0cmR1cCAob3Nf
ZGV2ICsgc2l6ZW9mICgiL2Rldi9tZC8iKSAtIDEpOworICAgICAgaWYgKHAgPT0gTlVMTCkKKyAg
ICAgICAgcmV0dXJuIE5VTEw7CiAKICAgICAgIHEgPSBzdHJjaHIgKHAsICdwJyk7CiAgICAgICBp
ZiAocSkKLS0gCjIuNDcuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
