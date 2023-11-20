Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71A4BC197A0
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 14:51:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r55bj-00011m-0s; Mon, 20 Nov 2023 09:50:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bZ-0000rf-M4
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:32 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bX-0008LC-Ev
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:29 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKEiS4W015535; Mon, 20 Nov 2023 14:50:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=eqsaIb2j9gdLf/OZ7cYI64kUMC7reCm+9QZjc4tx8yI=;
 b=olgHoAtQkwkYIE1zPhhebrUxabyM7Fhlo7xqmC/pvrLbX55RaiHwZvm7FM8jlHQ0qiOi
 kLqSPZFx6xcQ7RGOeHwtakJXTZTx+q5YlWuSzoOckwgMMEFI+SfXq3RciRvRL3CBpJxF
 JSbsfaGK7ctPgcXrnEFYMhMZ/NhT+VHUZQBEUKzso5v360LaHk3KvffkTBknA/maKICr
 KRhEU69M6a3l659L5+Aa54vrY5AWS7NA1T0v0HqWggjXV7fm4DHaK/O37CFh0DugspHG
 wuv0yjo7oPN+euQclOgMI1BdjGTYvqv7qMcWm6bsdI9qQRwBWMJtDTtE5mQaq7yKDU/K ZQ== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ug9fxg4gv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:19 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKDS2NV028315; Mon, 20 Nov 2023 14:50:18 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3uf7kst2ty-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:18 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AKEoFNh48562460
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 14:50:15 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7A4EB58055;
 Mon, 20 Nov 2023 14:50:15 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D5DB758043;
 Mon, 20 Nov 2023 14:50:14 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 20 Nov 2023 14:50:14 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 06/10] kern/ieee1275/cmain: ppc64: Introduce flags to
 identify KVM and Power VM
Date: Mon, 20 Nov 2023 09:50:03 -0500
Message-ID: <20231120145007.2428394-7-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231120145007.2428394-1-stefanb@linux.ibm.com>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: fMlC2Q_oMwzBzHxPP5cIGc8oc50AfDD5
X-Proofpoint-GUID: fMlC2Q_oMwzBzHxPP5cIGc8oc50AfDD5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_14,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 mlxscore=0 bulkscore=0 lowpriorityscore=0
 mlxlogscore=999 suspectscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311200103
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SW50cm9kdWNlIGZsYWdzIHRvIGlkZW50aWZ5IFBvd2VyVk0gYW5kIEtWTSBvbiBQb3dlciBhbmQg
c2V0IHRoZW0gd2hlcmUKZWFjaCB0eXBlIG9mIGhvc3QgaGFzIGJlZW4gZGV0ZWN0ZWQuCgpTaWdu
ZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpDYzogSGFyaSBCYXRo
aW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2FzaCA8cGF2cmFt
cHVAaW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4K
Q2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBNYWhlc2ggU2Fs
Z2FvbmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhq
YWluQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYyAg
fCA2ICsrKysrLQogaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggfCA0ICsrKysKIDIg
ZmlsZXMgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYyBiL2dydWItY29yZS9rZXJuL2llZWUx
Mjc1L2NtYWluLmMKaW5kZXggNDAwZDg1ZDI4Li5jYzdjMzI4NzMgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
Y21haW4uYwpAQCAtMTI2LDcgKzEyNiwxMCBAQCBncnViX2llZWUxMjc1X2ZpbmRfb3B0aW9ucyAo
dm9pZCkKIAogI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCiAgICAgICBpZiAoZ3J1Yl9zdHJuY21w
ICh0bXAsICJJQk0sIiwgNCkgPT0gMCkKLQlncnViX2llZWUxMjc1X3NldF9mbGFnIChHUlVCX0lF
RUUxMjc1X0ZMQUdfQ0FOX1RSWV9DQVNfRk9SX01PUkVfTUVNT1JZKTsKKwl7CisJICBncnViX2ll
ZWUxMjc1X3NldF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfQ0FOX1RSWV9DQVNfRk9SX01PUkVf
TUVNT1JZKTsKKwkgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19Q
T1dFUl9WTSk7CisJfQogI2VuZGlmCiAgICAgfQogCkBAIC0xOTMsNiArMTk2LDcgQEAgZ3J1Yl9p
ZWVlMTI3NV9maW5kX29wdGlvbnMgKHZvaWQpCiAgICAgICBncnViX2llZWUxMjc1X3NldF9mbGFn
IChHUlVCX0lFRUUxMjc1X0ZMQUdfTk9fUFJFMV81TV9DTEFJTSk7CiAKICAgICAgIGdydWJfaWVl
ZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19IQVNfQ1VSU09ST05PRkYpOworICAg
ICAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSk7
CiAgICAgfQogfQogCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUu
aCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCmluZGV4IDlmNjY5ZmJlZS4uNWI3
YTM2YWQ4IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAorKysg
Yi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaApAQCAtMTQwLDYgKzE0MCwxMCBAQCBl
bnVtIGdydWJfaWVlZTEyNzVfZmxhZwogICAgKiBvbmx5IDI1Nk1CIGluIHNpemUsIHRyeSBhc2tp
bmcgZm9yIG1vcmUgd2l0aCBDQVMuCiAgICAqLwogICBHUlVCX0lFRUUxMjc1X0ZMQUdfQ0FOX1RS
WV9DQVNfRk9SX01PUkVfTUVNT1JZLAorCisgIEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9WTSwK
KworICBHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNLAogI2VuZGlmCiB9OwogCi0tIAoyLjI1
LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
