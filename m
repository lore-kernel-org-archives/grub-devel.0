Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 873AFD65552
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 20:41:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tG2Ln-0001zX-4P; Tue, 26 Nov 2024 15:39:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lk-0001yB-Py
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:56 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Li-0000ao-UM
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:56 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQEOMA7012701;
 Tue, 26 Nov 2024 20:39:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=bFJTbCTA5j8uejk54
 WG1Adl5/AyRaIc6+px5zg7Ij90=; b=dmJrrUK/Hya0wDnrJdQ1Wpqn8ticy8eRt
 SNm/giOPvo6kijJiebTyxdMVLz0P5XFuqJYK3iS/cvfzPI2yDRjLHz2NUVpC4z4x
 YCO5zAAmdHuAuR/Wd3eWVqMqPGR0NfKHJeuZbBsyzlVRlOJoui8pfE4NboWMsIqr
 L2XuuDc5eYVGm2iCju+w55uRMW1tpvpaDae/fCx6e8UJ42qlI6PHxWe5Om7+g3Vh
 pwOqWWlqOvdesl5yP23TAWfmIRUUGMjSl4zy2oFEYATHrQEm5yseNsWiQfw8k+m9
 yFM9zwjrykEdYwZqktHB0+ayIwNHYwP2UhLcQWVjOvIE9ZQkEzz4w==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43386ng840-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:52 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQDm1lb008775;
 Tue, 26 Nov 2024 20:39:51 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 433scrw70e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:51 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AQKdnLu10945162
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Nov 2024 20:39:49 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9984B58053;
 Tue, 26 Nov 2024 20:39:49 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F240858043;
 Tue, 26 Nov 2024 20:39:48 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 26 Nov 2024 20:39:48 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 1/7] tss2: Adjust bit fields for big endian targets
Date: Tue, 26 Nov 2024 15:39:40 -0500
Message-ID: <20241126203946.1555449-2-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241126203946.1555449-1-stefanb@linux.ibm.com>
References: <20241126203946.1555449-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: fux2sFsL-IT6TqXXXeM7DFjQXP0u9q7L
X-Proofpoint-ORIG-GUID: fux2sFsL-IT6TqXXXeM7DFjQXP0u9q7L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 mlxscore=0
 mlxlogscore=999 suspectscore=0 impostorscore=0 malwarescore=0 spamscore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411260163
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.931, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgot
LS0KIGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaCB8IDM4ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzOCBpbnNlcnRpb25zKCspCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfc3RydWN0cy5oIGIvZ3J1Yi1jb3JlL2xp
Yi90c3MyL3RzczJfc3RydWN0cy5oCmluZGV4IGNhMzNkYjNlYy4uZTUzOTBhYjU2IDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKKysrIGIvZ3J1Yi1jb3JlL2xp
Yi90c3MyL3RzczJfc3RydWN0cy5oCkBAIC0xNDcsNiArMTQ3LDE1IEBAIHR5cGVkZWYgVFBNMkJf
RElHRVNUX3QgVFBNMkJfTk9OQ0VfdDsKIC8qIFRQTUFfU0VTU0lPTiBTdHJ1Y3R1cmUgKi8KIHN0
cnVjdCBUUE1BX1NFU1NJT04KIHsKKyNpZmRlZiBHUlVCX1RBUkdFVF9XT1JEU19CSUdFTkRJQU4K
KyAgZ3J1Yl91aW50OF90IGF1ZGl0OjE7CisgIGdydWJfdWludDhfdCBlbmNyeXB0OjE7CisgIGdy
dWJfdWludDhfdCBkZWNyeXB0OjE7CisgIGdydWJfdWludDhfdCByZXNlcnZlZDoyOworICBncnVi
X3VpbnQ4X3QgYXVkaXRSZXNldDoxOworICBncnViX3VpbnQ4X3QgYXVkaXRFeGNsdXNpdmU6MTsK
KyAgZ3J1Yl91aW50OF90IGNvbnRpbnVlU2Vzc2lvbjoxOworI2Vsc2UKICAgZ3J1Yl91aW50OF90
IGNvbnRpbnVlU2Vzc2lvbjoxOwogICBncnViX3VpbnQ4X3QgYXVkaXRFeGNsdXNpdmU6MTsKICAg
Z3J1Yl91aW50OF90IGF1ZGl0UmVzZXQ6MTsKQEAgLTE1NCw2ICsxNjMsNyBAQCBzdHJ1Y3QgVFBN
QV9TRVNTSU9OCiAgIGdydWJfdWludDhfdCBkZWNyeXB0OjE7CiAgIGdydWJfdWludDhfdCBlbmNy
eXB0OjE7CiAgIGdydWJfdWludDhfdCBhdWRpdDoxOworI2VuZGlmCiB9OwogdHlwZWRlZiBzdHJ1
Y3QgVFBNQV9TRVNTSU9OIFRQTUFfU0VTU0lPTl90OwogCkBAIC0yMDYsNiArMjE2LDI0IEBAIHR5
cGVkZWYgc3RydWN0IFRQTTJCX1NFTlNJVElWRV9DUkVBVEUgVFBNMkJfU0VOU0lUSVZFX0NSRUFU
RV90OwogLyogVFBNQV9PQkpFQ1QgU3RydWN0dXJlICovCiBzdHJ1Y3QgVFBNQV9PQkpFQ1QKIHsK
KyNpZmRlZiBHUlVCX1RBUkdFVF9XT1JEU19CSUdFTkRJQU4KKyAgZ3J1Yl91aW50MzJfdCByZXNl
cnZlZDU6MTM7CisgIGdydWJfdWludDMyX3Qgc2lnbjoxOworICBncnViX3VpbnQzMl90IGRlY3J5
cHQ6MTsKKyAgZ3J1Yl91aW50MzJfdCByZXN0cmljdGVkOjE7CisgIGdydWJfdWludDMyX3QgcmVz
ZXJ2ZWQ0OjQ7CisgIGdydWJfdWludDMyX3QgZW5jcnlwdGVkRHVwbGljYXRpb246MTsKKyAgZ3J1
Yl91aW50MzJfdCBub0RBOjE7CisgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQzOjI7CisgIGdydWJf
dWludDMyX3QgYWRtaW5XaXRoUG9saWN5OjE7CisgIGdydWJfdWludDMyX3QgdXNlcldpdGhBdXRo
OjE7CisgIGdydWJfdWludDMyX3Qgc2Vuc2l0aXZlRGF0YU9yaWdpbjoxOworICBncnViX3VpbnQz
Ml90IGZpeGVkUGFyZW50OjE7CisgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQyOjE7CisgIGdydWJf
dWludDMyX3Qgc3RDbGVhcjoxOworICBncnViX3VpbnQzMl90IGZpeGVkVFBNOjE7CisgIGdydWJf
dWludDMyX3QgcmVzZXJ2ZWQxOjE7CisjZWxzZQogICBncnViX3VpbnQzMl90IHJlc2VydmVkMTox
OwogICBncnViX3VpbnQzMl90IGZpeGVkVFBNOjE7CiAgIGdydWJfdWludDMyX3Qgc3RDbGVhcjox
OwpAQCAtMjIyLDYgKzI1MCw3IEBAIHN0cnVjdCBUUE1BX09CSkVDVAogICBncnViX3VpbnQzMl90
IGRlY3J5cHQ6MTsKICAgZ3J1Yl91aW50MzJfdCBzaWduOjE7CiAgIGdydWJfdWludDMyX3QgcmVz
ZXJ2ZWQ1OjEzOworI2VuZGlmCiB9OwogdHlwZWRlZiBzdHJ1Y3QgVFBNQV9PQkpFQ1QgVFBNQV9P
QkpFQ1RfdDsKIApAQCAtNTE2LDEyICs1NDUsMjEgQEAgdHlwZWRlZiBzdHJ1Y3QgVFBNMkJfREFU
QSBUUE0yQl9EQVRBX3Q7CiAvKiBUUE1BX0xPQ0FMSVRZIFN0cnVjdHVyZSAqLwogc3RydWN0IFRQ
TUFfTE9DQUxJVFkKIHsKKyNpZmRlZiBHUlVCX1RBUkdFVF9XT1JEU19CSUdFTkRJQU4KKyAgZ3J1
Yl91aW50OF90IEV4dGVuZGVkOjM7CisgIGdydWJfdWludDhfdCBUUE1fTE9DX0ZPVVI6MTsKKyAg
Z3J1Yl91aW50OF90IFRQTV9MT0NfVEhSRUU6MTsKKyAgZ3J1Yl91aW50OF90IFRQTV9MT0NfVFdP
OjE7CisgIGdydWJfdWludDhfdCBUUE1fTE9DX09ORToxOworICBncnViX3VpbnQ4X3QgVFBNX0xP
Q19aRVJPOjE7CisjZWxzZQogICBncnViX3VpbnQ4X3QgVFBNX0xPQ19aRVJPOjE7CiAgIGdydWJf
dWludDhfdCBUUE1fTE9DX09ORToxOwogICBncnViX3VpbnQ4X3QgVFBNX0xPQ19UV086MTsKICAg
Z3J1Yl91aW50OF90IFRQTV9MT0NfVEhSRUU6MTsKICAgZ3J1Yl91aW50OF90IFRQTV9MT0NfRk9V
UjoxOwogICBncnViX3VpbnQ4X3QgRXh0ZW5kZWQ6MzsKKyNlbmRpZgogfTsKIHR5cGVkZWYgc3Ry
dWN0IFRQTUFfTE9DQUxJVFkgVFBNQV9MT0NBTElUWV90OwogCi0tIAoyLjI1LjEKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
