Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E165CCFA13
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 14:59:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vITLx-0003gg-Ri; Mon, 10 Nov 2025 09:58:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITLt-0003ct-5o
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:58:41 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITLp-0001Fo-MZ
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:58:39 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AADdduc015016;
 Mon, 10 Nov 2025 14:58:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=ZerwCrb4chJEeWGdp
 IQprE7C6RD60rq3oCQq6wBEjqg=; b=coFmB0InV5lVksWbD82qLRjUprK2uzNzr
 hCowRdkWz8oGh/fVLk0Wcp87EnErqp7qjJkWmkFOT9GAdXx2IIYwGgWS6mvliK5O
 1cfFRjAFRGy7VYCUhP/fKbECLpQqfpzwOSfG4BNUh1qybMzpFVcrdPN/qqzG4Ft1
 lqNPVhux+JbFVXK2vcd960Pf/VoOAC+Z+vwbDdf0k7kmZiuO1pqyrRv0s0jNmY3C
 a6x9YGtZkGf0mTKYQWkzoHsUqjYcLhBgTJkA56vOJ/8An5GxuTIS8Q3w0AbATiOs
 fXfEo5RmZWndIwbUbBRyoiK6C5CwAKvYXqeAH4BsmrENgIgRsbSMA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aa5tjpnaw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:58:34 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAD16kj004735;
 Mon, 10 Nov 2025 14:58:34 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4aagjxp864-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:58:33 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AAEwUX755247168
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 14:58:30 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1AA3520043;
 Mon, 10 Nov 2025 14:58:30 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2DC9220040;
 Mon, 10 Nov 2025 14:58:29 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.108.22])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 10 Nov 2025 14:58:28 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 1/4] ieee1275/openfw: add missing grub_strdup failure checks
Date: Mon, 10 Nov 2025 20:27:19 +0530
Message-ID: <20251110145722.55123-2-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251110145722.55123-1-avnish@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: xRoQv6woNsmWiJtTf8Zk1D91RV-MHPg7
X-Proofpoint-ORIG-GUID: xRoQv6woNsmWiJtTf8Zk1D91RV-MHPg7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDA5OSBTYWx0ZWRfXzuvlzNyKQJa3
 iamYN6FTX6llKwZWrPUcW4xAqxe1W0JWRVJ8kBf7Xq3eDPZVTUmqf1GSh3oNb9bh9+AqvhIM7AD
 Pl/R5vP8rlIppLgkPZWaV3m4QJqK9HnKn4Hdxw9dLk7W+lPgV+wxzeZx4lwSgr2bWOXwRhN0lUB
 VDMJVrGJr2WGV0rFUZkrQ1CpQO4LaQtkT8JrT9g9QIapaewY/TjINq9oMyAiwpPqsAuFq8GN3U0
 JSrMGbFXTMAFUmWgqHwaZoHB2ny2wrR0I9yzyqrg25CPbT9os7BLco9ynzLN7EPXKyyGK2Fgcpw
 lED++19VyqpP5uHcGb8CRUPFjt/IWuC9AoyL0QRVmz+t2jrDCe283Ae8VOm5lZXx5pgQryuPY4b
 WOPTPsR6LOOTqOlRCKjw9Mla5/9w+g==
X-Authority-Analysis: v=2.4 cv=V6xwEOni c=1 sm=1 tr=0 ts=6911fd9a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=XcsVaAbZg8Pwy0mXG7YA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0
 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080099
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnViX3N0cmR1cC4gSWYgZ3J1Yl9zdHJkdXAoKSBm
YWlscywKaXQgcmV0dXJucyBOVUxMIGFuZCBwYXNzaW5nIE5VTEwgdG8gYSBncnViX2llZWUxMjc1
X25leHRfcHJvcGVydHkoKQpjYW4gbGVhZCB0byBzZWdtZW50YXRpb24gZmF1bHRzIG9yIHVuZGVm
aW5lZCBiZWhhdmlvci4KClNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGlu
dXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYyB8IDE3ICsr
KysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgMyBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYyBi
L2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCmluZGV4IDExYjJiZWIuLmJhMzMwN2Qg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCisrKyBiL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCkBAIC0yMDEsNiArMjAxLDExIEBAIGdydWJfaWVl
ZTEyNzVfZGV2YWxpYXNfbmV4dCAoc3RydWN0IGdydWJfaWVlZTEyNzVfZGV2YWxpYXMgKmFsaWFz
KQogCSAgYWxpYXMtPnBhdGggPSAwOwogCX0KICAgICAgIHRtcCA9IGdydWJfc3RyZHVwIChhbGlh
cy0+bmFtZSk7CisgICAgICBpZiAodG1wID09IE5VTEwpCisgICAgICAgIHsKKyAgICAgICAgICBn
cnViX2llZWUxMjc1X2RldmFsaWFzX2ZyZWUgKGFsaWFzKTsKKyAgICAgICAgICByZXR1cm4gMDsK
KyAgICAgICAgfQogICAgICAgaWYgKGdydWJfaWVlZTEyNzVfbmV4dF9wcm9wZXJ0eSAoYWxpYXMt
PnBhcmVudF9kZXYsIHRtcCwKIAkJCQkgICAgICAgYWxpYXMtPm5hbWUpIDw9IDApCiAJewpAQCAt
NDMyLDkgKzQzNywxNSBAQCBncnViX2llZWUxMjc1X3BhcnNlX2FyZ3MgKGNvbnN0IGNoYXIgKnBh
dGgsIGVudW0gZ3J1Yl9pZWVlMTI3NV9wYXJzZV90eXBlIHB0eXBlKQogCSAgcmV0ID0gZ3J1Yl9z
dHJkdXAgKGFyZ3MpOwogCWVsc2UKIAkgIHJldCA9IGdydWJfc3RybmR1cCAoYXJncywgKGdydWJf
c2l6ZV90KShjb21tYSAtIGFyZ3MpKTsKLQkvKiBDb25zaXN0ZW50bHkgcHJvdmlkZSBudW1iZXJl
ZCBwYXJ0aXRpb25zIHRvIEdSVUIuCi0JICAgT3BlbkJPT1QgdHJhZGl0aW9uYWxseSB1c2VzIGFs
cGhhYmV0aWNhbCBwYXJ0aXRpb24KLQkgICBzcGVjaWZpZXJzLiAgKi8KKworICAgICAgICBpZiAo
cmV0ID09IE5VTEwpCisgICAgICAgICAgcmV0dXJuIDA7CisKKyAgICAgICAgLyoKKyAgICAgICAg
ICogQ29uc2lzdGVudGx5IHByb3ZpZGUgbnVtYmVyZWQgcGFydGl0aW9ucyB0byBHUlVCLgorICAg
ICAgICAgKiBPcGVuQk9PVCB0cmFkaXRpb25hbGx5IHVzZXMgYWxwaGFiZXRpY2FsIHBhcnRpdGlv
bgorICAgICAgICAgKiBzcGVjaWZpZXJzLgorICAgICAgICAgKi8KIAlpZiAocmV0WzBdID49ICdh
JyAmJiByZXRbMF0gPD0gJ3onKQogCSAgICByZXRbMF0gPSAnMScgKyAocmV0WzBdIC0gJ2EnKTsK
IAlncnViX2ZyZWUgKGFyZ3MpOwotLSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
