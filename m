Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9CFC0CAC589
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 06:56:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvsH0-0008AJ-Ch; Tue, 09 Sep 2025 02:56:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uvsGy-00080K-CA
 for grub-devel@gnu.org; Tue, 09 Sep 2025 02:56:12 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uvsGs-0007Lv-2s
 for grub-devel@gnu.org; Tue, 09 Sep 2025 02:56:12 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5896QO2g010165;
 Tue, 9 Sep 2025 06:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=6EqHKxVg52Y8/+FrfZdg5LA3RRffojCVkDNUY42pS
 mM=; b=mDcz9gG+RKxkrP6CJvuuO47pSXazRlMaHGdoEemsOnNSsBp0mxxXf0Aut
 aSkY/8ihYtGrb0WFkgZ9trxGkPVdgZgmTO7KPoMKWSTJAs/qaHQCw4OMqkp8bq6m
 PaWg0evfQ7JAVwxG2oiy3w1CH+7LCUaab8fAwFySLMP/IZdjFLl5oVzknPK8lPIX
 m6ZwEo1pvYDs52lNDFLg27BMRhZ849y8YyGmZ9daSAhkBXQsJKxikLkm3xe9unTq
 vEsHREYo/FPO8kFTKpk09QyOReaMyyECctDysyMV5vc7JwDruSzmKU0PykaD/nxs
 E5eA6lFbN4/EtKSZ2UUvbo0/qT6YA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490ukeb7dq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 06:56:03 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5896onnZ005339;
 Tue, 9 Sep 2025 06:56:03 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490ukeb7dm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 06:56:03 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5896bOQ1008428;
 Tue, 9 Sep 2025 06:56:02 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49109pht5v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 06:56:02 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5896twCk19792360
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 06:55:58 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8AF4020040;
 Tue,  9 Sep 2025 06:55:58 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5646820043;
 Tue,  9 Sep 2025 06:55:56 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.in.ibm.com (unknown
 [9.98.107.249]) by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Sep 2025 06:55:56 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: [PATCH v2] kern: perform NULL check in unregister paths
 (command/extcmd)
Date: Tue,  9 Sep 2025 12:25:55 +0530
Message-ID: <20250909065555.227847-1-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDE5NSBTYWx0ZWRfXzdugg4OhTMLB
 YKURaqtDizYsZqRxNQETryrv9UTUiRkUSSFz34FvN500qKr5ogw9mrfO+9DGWb52sVlTuxMlaYc
 L1G0pQkRENTRTqc/zjDLI6LMDLIq/jPMYeDdRSY7+68R36spmHGFvbiqe9ZbCBqYcoTvqeR6JVM
 85cnOVmxH3+kmaumiqXu6y8UMdnQl8jDriEkuNOUPbODjyZF663mbnqjY2CEiWOviH+JCwq1crw
 kOyPUMhEymZCgzVpqUIm6vPNJgVUKY5/RVHernI49i9mGDQtsccN0hfmMOqaCFD5lAYPw7Whn1E
 Z1k4TUxsoCAa9APxufVikP2kk1OJvfJ5IbgCkFU+pGMiW8X7DGXctno/0i8DtXL8JuA9Cevs4Bk
 T3tvVxCE
X-Proofpoint-ORIG-GUID: 7lUhwexl5442DHLiJl5w1JXvYSnFO-ZA
X-Proofpoint-GUID: 3FeBgB69_saS2yjl7FrKM4ziqPieOgqb
X-Authority-Analysis: v=2.4 cv=StCQ6OO0 c=1 sm=1 tr=0 ts=68bfcf83 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=0NSx62LHbO91XzKWE4MA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-08_06,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060195
Received-SPF: pass client-ip=148.163.158.5; envelope-from=ssrish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

TWFueSBtb2R1bGVzIGNhbGwgZ3J1Yl91bnJlZ2lzdGVyX3tjb21tYW5kKCksIGV4dGNtZCgpfSBm
cm9tCkdSVUJfTU9EX0ZJTkkoKSB3aXRob3V0IGNoZWNraW5nIGZvciBhIGZhaWx1cmUgaW4gcmVn
aXN0cmF0aW9uLgpUaGlzIGNvdWxkIGxlYWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2Ug
aW4gdW5yZWdpc3RyYXRpb24uCgpQZXJmb3JtIGV4cGxpY2l0IE5VTEwgY2hlY2sgaW4gYm90aCB0
aGUgdW5yZWdpc3RlciBoZWxwZXJzLgoKU2lnbmVkLW9mZi1ieTogU3Jpc2ggU3Jpbml2YXNhbiA8
c3NyaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2V4dGNtZC5jIHwg
MyArKysKIGdydWItY29yZS9rZXJuL2NvbW1hbmQuYyAgICB8IDMgKysrCiAyIGZpbGVzIGNoYW5n
ZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9leHRj
bWQuYyBiL2dydWItY29yZS9jb21tYW5kcy9leHRjbWQuYwppbmRleCBjMjM2YmUxM2EuLjdmOGNi
M2Y2NyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2V4dGNtZC5jCisrKyBiL2dydWIt
Y29yZS9jb21tYW5kcy9leHRjbWQuYwpAQCAtMTM5LDYgKzEzOSw5IEBAIGdydWJfcmVnaXN0ZXJf
ZXh0Y21kX2xvY2tkb3duIChjb25zdCBjaGFyICpuYW1lLCBncnViX2V4dGNtZF9mdW5jX3QgZnVu
YywKIHZvaWQKIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQgKGdydWJfZXh0Y21kX3QgZXh0KQogewor
ICBpZiAoZXh0ID09IE5VTEwpCisgICAgcmV0dXJuOworCiAgIGdydWJfdW5yZWdpc3Rlcl9jb21t
YW5kIChleHQtPmNtZCk7CiAgIGdydWJfZnJlZSAoZXh0KTsKIH0KZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL2NvbW1hbmQuYyBiL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYwppbmRleCA1ODEy
ZTEzMWMuLmExYjRjODFhOSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vY29tbWFuZC5jCisr
KyBiL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYwpAQCAtMTA0LDYgKzEwNCw5IEBAIGdydWJfcmVn
aXN0ZXJfY29tbWFuZF9sb2NrZG93biAoY29uc3QgY2hhciAqbmFtZSwKIHZvaWQKIGdydWJfdW5y
ZWdpc3Rlcl9jb21tYW5kIChncnViX2NvbW1hbmRfdCBjbWQpCiB7CisgIGlmIChjbWQgPT0gTlVM
TCkKKyAgICByZXR1cm47CisKICAgaWYgKChjbWQtPnByaW8gJiBHUlVCX0NPTU1BTkRfRkxBR19B
Q1RJVkUpICYmIChjbWQtPm5leHQpKQogICAgIGNtZC0+bmV4dC0+cHJpbyB8PSBHUlVCX0NPTU1B
TkRfRkxBR19BQ1RJVkU7CiAgIGdydWJfbGlzdF9yZW1vdmUgKEdSVUJfQVNfTElTVCAoY21kKSk7
Ci0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
