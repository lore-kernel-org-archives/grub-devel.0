Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D688CA0EFA
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 07:59:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up0BK-00015L-Lo; Thu, 21 Aug 2025 03:57:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0BH-00014w-Qs
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:57:56 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0BF-0001cW-NB
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:57:55 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57KJvW5a008285;
 Thu, 21 Aug 2025 07:57:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=AjM1pDtXJQjOUUdxA
 sjKyyW/ZMu/34CmW5AstDOrizU=; b=qbQZflZWCzOh87f2KZEHWpfjEVb/EcTiX
 KWUuVHybXb5736hbMKVabELfgvWO66JArdUo+cAnLYMrXes1ysiYlIqa4xaG/I6A
 3Ac8GGOriJLuNYso4gSY4Icw/4ImjD6XJTnkQN8f3lOXWG8xjQ1+VK2XtCixhLy8
 cwNVreANrBxAy78TFg0vEytkVLZckmK/NrkYRDywFOvRrB9ID4mfCVq2R8AbpRBp
 PT3eiQI9WOuy4hqs4M4p8bEIsCteB64PJEnyHwNbClI9lp6Csen8qx4HTDGhNLLi
 uIBGhKyF4i/o6aRlVmepHVxN4UKDw670i3MY4khEXmMIml6HSmt2w==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48n38vya2b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:57:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57L6hRpx026652;
 Thu, 21 Aug 2025 07:57:49 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48my4w79ve-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:57:49 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57L7vjTF47644982
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Aug 2025 07:57:46 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E22C420040;
 Thu, 21 Aug 2025 07:57:45 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4C0EA20043;
 Thu, 21 Aug 2025 07:57:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.6])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 21 Aug 2025 07:57:43 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com
Subject: [PATCH v8 15/20] appended signatures: Read default db keys from the
 ELF Note
Date: Thu, 21 Aug 2025 13:25:08 +0530
Message-Id: <20250821075513.82881-16-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250821075513.82881-1-sudhakar@linux.ibm.com>
References: <20250821075513.82881-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: m6ZzdZX5K6mCeLUZr8wBKgLj1bdoIa2r
X-Proofpoint-GUID: m6ZzdZX5K6mCeLUZr8wBKgLj1bdoIa2r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE5MDIyMiBTYWx0ZWRfX6UGlQe83wYOr
 OJVRGo54Rwh4U1jyEL+waE8qRcuLE955ifHGyJyjE9ukfJ+HoeSgQVjXgQJ7AYCjIMmFpnX5lAd
 nVshyCCenM1XWAs3xOpgyxLY9ZCKjBd58znLXf97dL5TbNFQFLJmkn0pGKDIaj80/gfi6j20BsN
 gbAugFOEV6olCo/b1fXLtLt9abat27+/hR3Oj59g/Sw0we8hujwzlyPY4pdqMQEACBL8kG//Igp
 rVn0r0WhY/lmMllwEolynUcTQMyMPzF3/d5MWHmTLCvGpyX6QxTLQG/FjGrSwajVKmMyJa1se7C
 udDOPPf76q7vuKAklwgsexYFisCMQEwrEQvuJ73GtqK0z9EPCCKrMNlZCYItgYP8OhRIbUkYGud
 dvZYSVvr8+I7xnHcco47UOI3EpCN5A==
X-Authority-Analysis: v=2.4 cv=a9dpNUSF c=1 sm=1 tr=0 ts=68a6d17e cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=7o6V48ObxiudQJXl8kEA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-21_01,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 adultscore=0 impostorscore=0
 malwarescore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2508110000 definitions=main-2508190222
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

SWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9k
ZSBhbmQgdGhlCnVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIHNldCwgdGhlbiByZWFkIHRoZSBzdGF0
aWMga2V5cyBhcyBhIGRiIGRlZmF1bHQKa2V5cyBmcm9tIHRoZSBFTEYgTm90ZSBhbmQgYWRkIHRo
ZW0gaW50byB0aGUgZGIuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhh
a2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxp
bnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4Lmli
bS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMg
fCA0MiArKysrKysrKysrKysrKy0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDMwIGluc2VydGlvbnMo
KyksIDEyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9hcHBl
bmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2Fw
cGVuZGVkc2lnLmMKaW5kZXggYjZjZDlhZjMyLi4xNDYwMTc4NjcgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCisrKyBiL2dydWItY29yZS9j
b21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCkBAIC0xMjAwLDcgKzEyMDAsOCBAQCBi
dWlsZF9zdGF0aWNfZGJfbGlzdCAodm9pZCkKICAgZ3J1Yl9lcnJfdCBlcnI7CiAgIHN0cnVjdCBn
cnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcjsKICAgc3RydWN0IGdydWJfZmlsZSBwc2V1ZG9fZmls
ZTsKLSAgc3RydWN0IHg1MDlfY2VydGlmaWNhdGUgKmNlcnQ7CisgIGdydWJfdWludDhfdCAqY2Vy
dF9kYXRhID0gTlVMTDsKKyAgZ3J1Yl9zaXplX3QgY2VydF9kYXRhX3NpemUgPSAwOwogCiAgIEZP
Ul9NT0RVTEVTIChoZWFkZXIpCiAgICAgewpAQCAtMTIxNiwyMiArMTIxNywyNSBAQCBidWlsZF9z
dGF0aWNfZGJfbGlzdCAodm9pZCkKICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwg
ImZvdW5kIGFuIFguNTA5IGNlcnRpZmljYXRlLCBzaXplPSUiIFBSSXVHUlVCX1VJTlQ2NF9UICJc
biIsCiAgICAgICAgICAgICAgICAgICAgIHBzZXVkb19maWxlLnNpemUpOwogCi0gICAgICBlcnIg
PSByZWFkX2NlcnRfZnJvbV9maWxlICgmcHNldWRvX2ZpbGUsICZjZXJ0KTsKKyAgICAgIGVyciA9
IGZpbGVfcmVhZF93aG9sZSAoJnBzZXVkb19maWxlLCAmY2VydF9kYXRhLCAmY2VydF9kYXRhX3Np
emUpOwogICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZKQotICAgICAgICBy
ZXR1cm47CisgICAgICAgIGJyZWFrOwogICAgICAgZWxzZSBpZiAoZXJyICE9IEdSVUJfRVJSX05P
TkUpCisgICAgICAgIGNvbnRpbnVlOworCisgICAgICBpZiAoZ3J1Yl9wa3NfdXNlX2tleXN0b3Jl
ID09IHRydWUpCiAgICAgICAgIHsKLSAgICAgICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNp
ZyIsCi0gICAgICAgICAgICAgICAgICAgICAgICAid2FybmluZzogY2Fubm90IGFkZCBhIGNlcnRp
ZmljYXRlICV1IHRvIHRoZSBkYiBsaXN0XG4iLAotICAgICAgICAgICAgICAgICAgICAgICAgZGIu
Y2VydF9lbnRyaWVzICsgMSk7Ci0gICAgICAgICAgY29udGludWU7CisgICAgICAgICAgaWYgKGlz
X2RieF9jZXJ0X2hhc2ggKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUpID09IHRydWUpCisgICAg
ICAgICAgICB7CisgICAgICAgICAgICAgIGdydWJfZnJlZSAoY2VydF9kYXRhKTsKKyAgICAgICAg
ICAgICAgY29udGludWU7CisgICAgICAgICAgICB9CiAgICAgICAgIH0KIAotICAgICAgZ3J1Yl9k
cHJpbnRmICgiYXBwZW5kZWRzaWciLCAiYWRkIGEgY2VydGlmaWNhdGUgQ049JyVzJyB0byBkYlxu
IiwgY2VydC0+c3ViamVjdCk7Ci0KLSAgICAgIGNlcnQtPm5leHQgPSBkYi5jZXJ0czsKLSAgICAg
IGRiLmNlcnRzID0gY2VydDsKLSAgICAgIGRiLmNlcnRfZW50cmllcysrOworICAgICAgZXJyID0g
YWRkX2NlcnRpZmljYXRlIChjZXJ0X2RhdGEsIGNlcnRfZGF0YV9zaXplLCAmZGIsIHRydWUpOwor
ICAgICAgZ3J1Yl9mcmVlIChjZXJ0X2RhdGEpOworICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9P
VVRfT0ZfTUVNT1JZKQorICAgICAgICBicmVhazsKICAgICB9CiB9CiAKQEAgLTEyNDgsNiArMTI1
MiwyMCBAQCBidWlsZF9wa3Nfa2V5c3RvcmUgKHZvaWQpCiAgIGlmIChlcnIgIT0gR1JVQl9FUlJf
Tk9ORSkKICAgICBncnViX3ByaW50ZiAoIndhcm5pbmc6IGRiIGxpc3QgbWlnaHQgbm90IGJlIGZ1
bGx5IHBvcHVsYXRlZFxuIik7CiAKKyAgaWYgKGdydWJfcGtzX2tleXN0b3JlLnVzZV9zdGF0aWNf
a2V5cyA9PSB0cnVlKQorICAgIHsKKyAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwg
ImRiIHZhcmlhYmxlIGlzIG5vdCBhdmFpbGFibGUgYXQgUEtTIGFuZCAiCisgICAgICAgICAgICAg
ICAgICAgICJ1c2luZyBhIHN0YXRpYyBrZXlzIGFzIGEgZGVmYXVsdCBrZXkgaW4gZGIgbGlzdFxu
Iik7CisgICAgfQorCisgIGJ1aWxkX3N0YXRpY19kYl9saXN0ICgpOworICBpZiAoZ3J1Yl9wa3Nf
a2V5c3RvcmUudXNlX3N0YXRpY19rZXlzID09IGZhbHNlKQorICAgIHsKKyAgICAgIGVyciA9IGNy
ZWF0ZV9kYl9saXN0ICgpOworICAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQorICAgICAg
ICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ3YXJuaW5nOiBkYiBsaXN0IG1pZ2h0IG5v
dCBiZSBmdWxseSBwb3B1bGF0ZWRcbiIpOworICAgIH0KKwogICBlcnIgPSBjcmVhdGVfZGJ4X2xp
c3QgKCk7CiAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKICAgICBncnViX3ByaW50ZiAoIndh
cm5pbmc6IGRieCBsaXN0IG1pZ2h0IG5vdCBiZSBmdWxseSBwb3B1bGF0ZWRcbiIpOwotLSAKMi4z
OS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
