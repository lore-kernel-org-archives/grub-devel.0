Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4FB04D42BBA
	for <grub-devel@archiver.kernel.org>; Tue, 12 Nov 2024 18:06:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAvHN-0004Du-Di; Tue, 12 Nov 2024 13:06:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tAvHE-0004CQ-Qm
 for grub-devel@gnu.org; Tue, 12 Nov 2024 13:06:09 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tAvH9-0001KH-OD
 for grub-devel@gnu.org; Tue, 12 Nov 2024 13:06:06 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4ACHlaOQ016643;
 Tue, 12 Nov 2024 18:05:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=ssvgcEO+OrR439/ic
 SB9Cf5BwIDhQkGXo7HA+a5wLGE=; b=UZfKURy9iHeAX92eDvBcDK+PcIbgp69+6
 IFo3kO+YNsbyBGR9p5QFEBNoG/YJQdYdXiJ1zxQuIpWY96OJRMTJ73MCmUeMC5gz
 zn48Xm8Gbzdc7fMh3S4H+Ql2XtSZfmjGoqRsB/H2EgMXbsQIqOSj0iCgzSm6gGOT
 tC0erVywwwFd7wKqhKqj5mQx426052L02Qks3P/wU2kzuF6OE0QquL8R7M6q9atE
 /j+BNGBbSGjf9cz/fkCqseP66c02YiytCu0/qke7CvdXXNm5abGzlFMJv2idW5ne
 9b3FQkDI2iXQczL59vCv44QFxf5gqeNiOBfZScxd/LcRT8xsb3k+Q==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42v9uy8mjt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Nov 2024 18:05:55 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4ACHK423002777;
 Tue, 12 Nov 2024 18:04:52 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 42tms14k3c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Nov 2024 18:04:52 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4ACI4pKc56557912
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Nov 2024 18:04:51 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B0ECA5805A;
 Tue, 12 Nov 2024 18:04:51 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 660E15805E;
 Tue, 12 Nov 2024 18:04:51 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 12 Nov 2024 18:04:51 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH 1/2] tss2: Adjust bit fields for big endian targets
Date: Tue, 12 Nov 2024 13:04:38 -0500
Message-ID: <20241112180439.758418-2-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241112180439.758418-1-stefanb@linux.ibm.com>
References: <20241112180439.758418-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: OX4LlgiZXOouLgd6NKJN7ceXk9J7cdUr
X-Proofpoint-GUID: OX4LlgiZXOouLgd6NKJN7ceXk9J7cdUr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 mlxscore=0
 suspectscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411120145
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhlIFRQTSBiaXQgZmllbGRzIG5lZWQgdG8gYmUgaW4gcmV2ZXJzZSBvcmRlciBmb3IgYmlnIGVu
ZGlhbiB0YXJnZXRzLApzdWNoIGFzIGllZWUxMjc1IFBvd2VyUEMgcGxhdGZvcm1zIHRoYXQgcnVu
IGdydWIgaW4gYmlnIGVuZGlhbiBtb2RlLgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8
c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVj
dHMuaCB8IDM4ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCAzOCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJf
c3RydWN0cy5oIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfc3RydWN0cy5oCmluZGV4IDc5OGNk
NDVkZi4uMDU3MmYyYjc2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1
Y3RzLmgKKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfc3RydWN0cy5oCkBAIC0xNDcsNiAr
MTQ3LDE1IEBAIHR5cGVkZWYgVFBNMkJfRElHRVNUX3QgVFBNMkJfTk9OQ0VfdDsKIC8qIFRQTUFf
U0VTU0lPTiBTdHJ1Y3R1cmUgKi8KIHN0cnVjdCBUUE1BX1NFU1NJT04KIHsKKyNpZmRlZiBHUlVC
X1RBUkdFVF9XT1JEU19CSUdFTkRJQU4KKyAgZ3J1Yl91aW50OF90IGF1ZGl0OjE7CisgIGdydWJf
dWludDhfdCBlbmNyeXB0OjE7CisgIGdydWJfdWludDhfdCBkZWNyeXB0OjE7CisgIGdydWJfdWlu
dDhfdCByZXNlcnZlZDoyOworICBncnViX3VpbnQ4X3QgYXVkaXRSZXNldDoxOworICBncnViX3Vp
bnQ4X3QgYXVkaXRFeGNsdXNpdmU6MTsKKyAgZ3J1Yl91aW50OF90IGNvbnRpbnVlU2Vzc2lvbjox
OworI2Vsc2UKICAgZ3J1Yl91aW50OF90IGNvbnRpbnVlU2Vzc2lvbjoxOwogICBncnViX3VpbnQ4
X3QgYXVkaXRFeGNsdXNpdmU6MTsKICAgZ3J1Yl91aW50OF90IGF1ZGl0UmVzZXQ6MTsKQEAgLTE1
NCw2ICsxNjMsNyBAQCBzdHJ1Y3QgVFBNQV9TRVNTSU9OCiAgIGdydWJfdWludDhfdCBkZWNyeXB0
OjE7CiAgIGdydWJfdWludDhfdCBlbmNyeXB0OjE7CiAgIGdydWJfdWludDhfdCBhdWRpdDoxOwor
I2VuZGlmCiB9OwogdHlwZWRlZiBzdHJ1Y3QgVFBNQV9TRVNTSU9OIFRQTUFfU0VTU0lPTl90Owog
CkBAIC0yMDYsNiArMjE2LDI0IEBAIHR5cGVkZWYgc3RydWN0IFRQTTJCX1NFTlNJVElWRV9DUkVB
VEUgVFBNMkJfU0VOU0lUSVZFX0NSRUFURV90OwogLyogVFBNQV9PQkpFQ1QgU3RydWN0dXJlICov
CiBzdHJ1Y3QgVFBNQV9PQkpFQ1QKIHsKKyNpZmRlZiBHUlVCX1RBUkdFVF9XT1JEU19CSUdFTkRJ
QU4KKyAgZ3J1Yl91aW50MzJfdCByZXNlcnZlZDU6MTM7CisgIGdydWJfdWludDMyX3Qgc2lnbjox
OworICBncnViX3VpbnQzMl90IGRlY3J5cHQ6MTsKKyAgZ3J1Yl91aW50MzJfdCByZXN0cmljdGVk
OjE7CisgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQ0OjQ7CisgIGdydWJfdWludDMyX3QgZW5jcnlw
dGVkRHVwbGljYXRpb246MTsKKyAgZ3J1Yl91aW50MzJfdCBub0RBOjE7CisgIGdydWJfdWludDMy
X3QgcmVzZXJ2ZWQzOjI7CisgIGdydWJfdWludDMyX3QgYWRtaW5XaXRoUG9saWN5OjE7CisgIGdy
dWJfdWludDMyX3QgdXNlcldpdGhBdXRoOjE7CisgIGdydWJfdWludDMyX3Qgc2Vuc2l0aXZlRGF0
YU9yaWdpbjoxOworICBncnViX3VpbnQzMl90IGZpeGVkUGFyZW50OjE7CisgIGdydWJfdWludDMy
X3QgcmVzZXJ2ZWQyOjE7CisgIGdydWJfdWludDMyX3Qgc3RDbGVhcjoxOworICBncnViX3VpbnQz
Ml90IGZpeGVkVFBNOjE7CisgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQxOjE7CisjZWxzZQogICBn
cnViX3VpbnQzMl90IHJlc2VydmVkMToxOwogICBncnViX3VpbnQzMl90IGZpeGVkVFBNOjE7CiAg
IGdydWJfdWludDMyX3Qgc3RDbGVhcjoxOwpAQCAtMjIyLDYgKzI1MCw3IEBAIHN0cnVjdCBUUE1B
X09CSkVDVAogICBncnViX3VpbnQzMl90IGRlY3J5cHQ6MTsKICAgZ3J1Yl91aW50MzJfdCBzaWdu
OjE7CiAgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQ1OjEzOworI2VuZGlmCiB9OwogdHlwZWRlZiBz
dHJ1Y3QgVFBNQV9PQkpFQ1QgVFBNQV9PQkpFQ1RfdDsKIApAQCAtNTE2LDEyICs1NDUsMjEgQEAg
dHlwZWRlZiBzdHJ1Y3QgVFBNMkJfREFUQSBUUE0yQl9EQVRBX3Q7CiAvKiBUUE1BX0xPQ0FMSVRZ
IFN0cnVjdHVyZSAqLwogc3RydWN0IFRQTUFfTE9DQUxJVFkKIHsKKyNpZmRlZiBHUlVCX1RBUkdF
VF9XT1JEU19CSUdFTkRJQU4KKyAgZ3J1Yl91aW50OF90IEV4dGVuZGVkOjM7CisgIGdydWJfdWlu
dDhfdCBUUE1fTE9DX0ZPVVI6MTsKKyAgZ3J1Yl91aW50OF90IFRQTV9MT0NfVEhSRUU6MTsKKyAg
Z3J1Yl91aW50OF90IFRQTV9MT0NfVFdPOjE7CisgIGdydWJfdWludDhfdCBUUE1fTE9DX09ORTox
OworICBncnViX3VpbnQ4X3QgVFBNX0xPQ19aRVJPOjE7CisjZWxzZQogICBncnViX3VpbnQ4X3Qg
VFBNX0xPQ19aRVJPOjE7CiAgIGdydWJfdWludDhfdCBUUE1fTE9DX09ORToxOwogICBncnViX3Vp
bnQ4X3QgVFBNX0xPQ19UV086MTsKICAgZ3J1Yl91aW50OF90IFRQTV9MT0NfVEhSRUU6MTsKICAg
Z3J1Yl91aW50OF90IFRQTV9MT0NfRk9VUjoxOwogICBncnViX3VpbnQ4X3QgRXh0ZW5kZWQ6MzsK
KyNlbmRpZgogfTsKIHR5cGVkZWYgc3RydWN0IFRQTUFfTE9DQUxJVFkgVFBNQV9MT0NBTElUWV90
OwogCi0tIAoyLjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
