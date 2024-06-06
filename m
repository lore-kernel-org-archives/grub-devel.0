Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09735C25B75
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 12:39:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFCP9-0000OJ-KN; Thu, 06 Jun 2024 08:39:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sFCP6-0000NP-OT
 for grub-devel@gnu.org; Thu, 06 Jun 2024 08:39:41 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sFCP3-00026X-Ge
 for grub-devel@gnu.org; Thu, 06 Jun 2024 08:39:40 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 456Ca9mQ025843; Thu, 6 Jun 2024 12:39:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc :
 content-transfer-encoding : date : from : in-reply-to : message-id :
 mime-version : references : subject : to; s=pp1;
 bh=Hp3QbxO02f0rUhox0abEJ5OH5vuWgXW5b95rbgPzmAc=;
 b=XcogEbgS7E276AjVke4MVvVIQTXHz7EDZEeXC0MOsE77SX4n6j+xVrBE/NUJ/TIb7JPz
 kZ/DlIQzPwY3VhlE3qnSSshuVglk/BCAptHG6dESA3S28MJV9GiHoOn2V7BjISwCostR
 CuOi8a8X9rRGwFQ6Br4VQ3Z6idVgyQY8Vfb433za6oY0QReTPvb5+H/1m+xsaHvEGIKd
 xf2KscTfGtcvr62QYfYnGYUIEJi6BHOJpV3dRPqtQ3gvsIkAKbQp7q5UJLmtGJB5l6Fd
 P7KBMngvZ2VB+PQpCX1sm1FtbyPfPg+fnrPX2ulAThUk89mxyF7Qn5oAOWEkWDtMBRNh Hw== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykb340e4w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 12:39:35 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 456Ae51j026509; Thu, 6 Jun 2024 12:39:35 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3yggp3a1t2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 12:39:34 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 456CdNVk50790888
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 6 Jun 2024 12:39:25 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EC23B20040;
 Thu,  6 Jun 2024 12:39:22 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4F40B20043;
 Thu,  6 Jun 2024 12:39:21 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.125.5]) by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  6 Jun 2024 12:39:21 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 Avnish Chouhan <avnish@linux.ibm.com>, Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v3 2/6] ieee1275/powerpc: enables device mapper discovery
Date: Thu,  6 Jun 2024 18:07:23 +0530
Message-Id: <20240606123727.38614-3-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240606123727.38614-1-avnish@linux.ibm.com>
References: <20240606123727.38614-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: TC43aofN60srO7UIbM76sVdrDgTSTfa6
X-Proofpoint-ORIG-GUID: TC43aofN60srO7UIbM76sVdrDgTSTfa6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-06_01,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015
 suspectscore=0 mlxlogscore=999 bulkscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406060092
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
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

VGhpcyBwYXRjaCBlbmFibGVzIHRoZSBkZXZpY2UgbWFwcGVyIGRpc2NvdmVyeSBvbiBvZnBhdGgu
Yy4gQ3VycmVudGx5LAp3aGVuIHdlIGFyZSBkZWFsaW5nIHdpdGggYSBkZXZpY2UgbGlrZSAvZGV2
L2RtLSogdGhlIG9mcGF0aCByZXR1cm5zIG51bGwKc2luY2UgdGhlcmUgaXMgbm8gZnVuY3Rpb24g
aW1wbGVtZW50ZWQgdG8gaGFuZGxlIHRoaXMgY2FzZS4KClRoaXMgcGF0Y2ggaW1wbGVtZW50cyBh
IGZ1bmN0aW9uIHRoYXQgd2lsbCBsb29rIGludG8gL3N5cy9ibG9jay9kbS0qCmRldmljZXMgYW5k
IHNlYXJjaCByZWN1cnNpdmVseSBpbnNpZGUgc2xhdmVzIGRpcmVjdG9yeSB0byBmaW5kIHRoZSBy
b290CmRpc2suCgpTaWduZWQtb2ZmLWJ5OiBEaWVnbyBEb21pbmdvcyA8ZGllZ29kb0Bici5pYm0u
Y29tPgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+
Ci0tLQogZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jIHwgNjQgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgNjMgaW5zZXJ0aW9u
cygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9v
ZnBhdGguYyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwppbmRleCAwZjVkNTRlOWYy
ZC4uY2M4NDlkOWM5NGMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGgu
YworKysgYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKQEAgLTM3LDYgKzM3LDcgQEAK
ICNpbmNsdWRlIDxmY250bC5oPgogI2luY2x1ZGUgPGVycm5vLmg+CiAjaW5jbHVkZSA8Y3R5cGUu
aD4KKyNpbmNsdWRlIDxkaXJlbnQuaD4KIAogI2lmZGVmIF9fc3BhcmNfXwogdHlwZWRlZiBlbnVt
CkBAIC03NTUsMTMgKzc1Niw3NCBAQCBzdHJpcF90cmFpbGluZ19kaWdpdHMgKGNvbnN0IGNoYXIg
KnApCiAgIHJldHVybiBuZXc7CiB9CiAKK3N0YXRpYyBjaGFyICoKK2dldF9zbGF2ZV9mcm9tX2Rt
IChjb25zdCBjaGFyICogZGV2aWNlKQoreworICBjaGFyICpjdXJyX2RldmljZSwgKnRtcDsKKyAg
Y2hhciAqZGlyZWN0b3J5OworICBjaGFyICpyZXQgPSBOVUxMOworICBkaXJlY3RvcnkgPSBncnVi
X3N0cmR1cCAoZGV2aWNlKTsKKyAgdG1wID0gZ2V0X2Jhc2VuYW1lIChkaXJlY3RvcnkpOworICBj
dXJyX2RldmljZSA9IGdydWJfc3RyZHVwICh0bXApOworICAqdG1wID0gJ1wwJzsKKworICAvKiBS
ZWN1cnNpdmVseSBjaGVjayBmb3Igc2xhdmVzIGRldmljZXMgc28gd2UgY2FuIGZpbmQgdGhlIHJv
b3QgZGV2aWNlICovCisgIHdoaWxlICgoY3Vycl9kZXZpY2VbMF0gPT0gJ2QnKSAmJiAoY3Vycl9k
ZXZpY2VbMV0gPT0gJ20nKSAmJiAoY3Vycl9kZXZpY2VbMl0gPT0gJy0nKSkKKyAgICB7CisgICAg
ICBESVIgKmRwOworICAgICAgc3RydWN0IGRpcmVudCAqZXA7CisgICAgICBjaGFyKiBkZXZpY2Vf
cGF0aDsKKyAgICAgIGRldmljZV9wYXRoID0gZ3J1Yl94YXNwcmludGYgKCIvc3lzL2Jsb2NrLyVz
L3NsYXZlcyIsIGN1cnJfZGV2aWNlKTsKKyAgICAgIGRwID0gb3BlbmRpciAoZGV2aWNlX3BhdGgp
OworCisgICAgICBpZiAoZHAgIT0gTlVMTCkKKyAgICAgICAgeworICAgICAgICAgIGVwID0gcmVh
ZGRpciAoZHApOworCisgICAgICAgICAgd2hpbGUgKGVwICE9IE5VTEwpCisgICAgICAgICAgICB7
CisJICAgICAgIC8qIGF2b2lkIHNvbWUgc3lzdGVtIGRpcmVjdG9yaWVzICovCisgICAgICAgICAg
ICAgIGlmICghc3RyY21wKGVwLT5kX25hbWUsIi4iKSkKKyAgICAgICAgICAgICAgICBnb3RvIG5l
eHRfZGlyOworICAgICAgICAgICAgICBpZiAoIXN0cmNtcChlcC0+ZF9uYW1lLCIuLiIpKQorICAg
ICAgICAgICAgICAgIGdvdG8gbmV4dF9kaXI7CisKKwkgICAgICAgZnJlZSAoY3Vycl9kZXZpY2Up
OworCSAgICAgICBmcmVlIChyZXQpOworCSAgICAgICBjdXJyX2RldmljZSA9IGdydWJfc3RyZHVw
IChlcC0+ZF9uYW1lKTsKKwkgICAgICAgcmV0ID0gZ3J1Yl94YXNwcmludGYgKCIlcyVzIiwgZGly
ZWN0b3J5LCBjdXJyX2RldmljZSk7CisJICAgICAgIGJyZWFrOworCisgICAgICAgICAgICAgIG5l
eHRfZGlyOgorICAgICAgICAgICAgICBlcCA9IHJlYWRkaXIgKGRwKTsKKyAgICAgICAgICAgICAg
Y29udGludWU7CisgICAgICAgICAgICB9CisgICAgICAgICAgY2xvc2VkaXIgKGRwKTsKKyAgICAg
ICAgfQorICAgICAgZWxzZQorICAgICAgICBncnViX3V0aWxfd2FybiAoXygiY2Fubm90IG9wZW4g
ZGlyZWN0b3J5IGAlcyciKSwgZGV2aWNlX3BhdGgpOworICAgICAgZnJlZSAoZGV2aWNlX3BhdGgp
OworICAgIH0KKyAgZnJlZSAoZGlyZWN0b3J5KTsKKyAgZnJlZSAoY3Vycl9kZXZpY2UpOworCisg
IHJldHVybiByZXQ7Cit9CisKIGNoYXIgKgogZ3J1Yl91dGlsX2Rldm5hbWVfdG9fb2ZwYXRoIChj
b25zdCBjaGFyICpzeXNfZGV2bmFtZSkKIHsKLSAgY2hhciAqbmFtZV9idWYsICpkZXZpY2UsICpk
ZXZub2RlLCAqZGV2aWNlbm9kZSwgKm9mcGF0aDsKKyAgY2hhciAqbmFtZV9idWYsICpkZXZpY2Us
ICpkZXZub2RlLCAqZGV2aWNlbm9kZSwgKm9mcGF0aCwgKnJlYWxuYW1lOwogCiAgIG5hbWVfYnVm
ID0geHJlYWxwYXRoIChzeXNfZGV2bmFtZSk7CiAKKyAgcmVhbG5hbWUgPSBnZXRfc2xhdmVfZnJv
bV9kbSAobmFtZV9idWYpOworICBpZiAocmVhbG5hbWUpCisgICAgeworICAgICAgZnJlZSAobmFt
ZV9idWYpOworICAgICAgbmFtZV9idWYgPSByZWFsbmFtZTsKKyAgICB9CisKICAgZGV2aWNlID0g
Z2V0X2Jhc2VuYW1lIChuYW1lX2J1Zik7CiAgIGRldm5vZGUgPSBzdHJpcF90cmFpbGluZ19kaWdp
dHMgKG5hbWVfYnVmKTsKICAgZGV2aWNlbm9kZSA9IHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyAoZGV2
aWNlKTsKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
