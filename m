Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7E2FDC25B5F
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 11:07:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5O5A-0004Qa-U6; Fri, 10 May 2024 07:06:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O59-0004QJ-Bc
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:31 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O56-0005qj-0J
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:29 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAhafJ021901; Fri, 10 May 2024 11:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=MVWiQYyK9XGFysyp+81wYdacFPod/+xA03EeU5XaSYo=;
 b=s13Mvvu8AFBWiJCHYoMEMyWenyB02RNXhNx79AfVODxc+ecQRdDke4Jg/cp2PX4qx8GY
 HuRDKDXIyakazHptYQD0VxleQ9saJtPcif5iQxaYOp9QsEh8MUvc+owdUUwfmDNHGOdZ
 K6ZACHfogeqKeEJwd69jYRR4Q105EiSKNE7g0nyH1X8tFUT8EtHrGZNUm55MGgtsbHCi
 k9R1qRvcMMriiHecm/Gogy55zUnwbeiPf//k8Trz8c1vTL+2bLvhyQ0rmqdtdeqT5puh
 K2YsTNFbXlLGtYlOjCzo+7v4QE7GFxYDeOwFaAlPVaa/aiTkqQo6MAxVns2Fw6H1tqD/ Ug== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3y1hyr027b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:26 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAgvog026664; Fri, 10 May 2024 11:06:25 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xysfx0u8s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:25 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44AB6C9534406932
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 May 2024 11:06:14 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8C5A02004D;
 Fri, 10 May 2024 11:06:12 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E6C462004B;
 Fri, 10 May 2024 11:06:10 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.119.86]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 May 2024 11:06:10 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Avnish Chouhan <avnish@linux.ibm.com>, Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v2 2/6] ieee1275/powerpc: enables device mapper discovery
Date: Fri, 10 May 2024 16:34:47 +0530
Message-Id: <20240510110451.47007-3-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240510110451.47007-1-avnish@linux.ibm.com>
References: <20240510110451.47007-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 4V8ArvzLU9W7QKXsjuxAo-qkJFgkoxx3
X-Proofpoint-GUID: 4V8ArvzLU9W7QKXsjuxAo-qkJFgkoxx3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-10_07,2024-05-10_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0
 priorityscore=1501 clxscore=1015 suspectscore=0 mlxlogscore=999
 impostorscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2405010000 definitions=main-2405100079
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
KGNvbnN0IGNoYXIgKiBkZXZpY2UpeworICBjaGFyICpjdXJyX2RldmljZSwgKnRtcDsKKyAgY2hh
ciAqZGlyZWN0b3J5OworICBjaGFyICpyZXQgPSBOVUxMOworCisgIGRpcmVjdG9yeSA9IGdydWJf
c3RyZHVwIChkZXZpY2UpOworICB0bXAgPSBnZXRfYmFzZW5hbWUoZGlyZWN0b3J5KTsKKyAgY3Vy
cl9kZXZpY2UgPSBncnViX3N0cmR1cCAodG1wKTsKKyAgKnRtcCA9ICdcMCc7CisKKyAgLyogUmVj
dXJzaXZlbHkgY2hlY2sgZm9yIHNsYXZlcyBkZXZpY2VzIHNvIHdlIGNhbiBmaW5kIHRoZSByb290
IGRldmljZSAqLworICB3aGlsZSAoKGN1cnJfZGV2aWNlWzBdID09ICdkJykgJiYgKGN1cnJfZGV2
aWNlWzFdID09ICdtJykgJiYgKGN1cnJfZGV2aWNlWzJdID09ICctJykpeworICAgIERJUiAqZHA7
CisgICAgc3RydWN0IGRpcmVudCAqZXA7CisgICAgY2hhciogZGV2aWNlX3BhdGg7CisKKyAgICBk
ZXZpY2VfcGF0aCA9IGdydWJfeGFzcHJpbnRmICgiL3N5cy9ibG9jay8lcy9zbGF2ZXMiLCBjdXJy
X2RldmljZSk7CisgICAgZHAgPSBvcGVuZGlyKGRldmljZV9wYXRoKTsKKworICAgIGlmIChkcCAh
PSBOVUxMKQorICAgICAgeworICAgICAgICBlcCA9IHJlYWRkaXIgKGRwKTsKKworICAgICAgICB3
aGlsZSAoZXAgIT0gTlVMTCkKKyAgICAgICAgICB7CisJICAgICAvKiBhdm9pZCBzb21lIHN5c3Rl
bSBkaXJlY3RvcmllcyAqLworICAgICAgICAgICAgaWYgKCFzdHJjbXAoZXAtPmRfbmFtZSwiLiIp
KQorICAgICAgICAgICAgICBnb3RvIG5leHRfZGlyOworICAgICAgICAgICAgaWYgKCFzdHJjbXAo
ZXAtPmRfbmFtZSwiLi4iKSkKKyAgICAgICAgICAgICAgZ290byBuZXh0X2RpcjsKKworCSAgICAg
ZnJlZSAoY3Vycl9kZXZpY2UpOworCSAgICAgZnJlZSAocmV0KTsKKwkgICAgIGN1cnJfZGV2aWNl
ID0gZ3J1Yl9zdHJkdXAgKGVwLT5kX25hbWUpOworCSAgICAgcmV0ID0gZ3J1Yl94YXNwcmludGYg
KCIlcyVzIiwgZGlyZWN0b3J5LCBjdXJyX2RldmljZSk7CisJICAgICBicmVhazsKKworICAgICAg
ICAgICAgbmV4dF9kaXI6CisgICAgICAgICAgICBlcCA9IHJlYWRkaXIgKGRwKTsKKyAgICAgICAg
ICAgIGNvbnRpbnVlOworICAgICAgICAgIH0KKyAgICAgICAgY2xvc2VkaXIgKGRwKTsKKyAgICAg
IH0KKyAgICBlbHNlCisgICAgICBncnViX3V0aWxfd2FybiAoXygiY2Fubm90IG9wZW4gZGlyZWN0
b3J5IGAlcyciKSwgZGV2aWNlX3BhdGgpOworICAgIGZyZWUoZGV2aWNlX3BhdGgpOworICB9Cisg
IGZyZWUgKGRpcmVjdG9yeSk7CisgIGZyZWUgKGN1cnJfZGV2aWNlKTsKKworICByZXR1cm4gcmV0
OworfQorCiBjaGFyICoKIGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCAoY29uc3QgY2hhciAq
c3lzX2Rldm5hbWUpCiB7Ci0gIGNoYXIgKm5hbWVfYnVmLCAqZGV2aWNlLCAqZGV2bm9kZSwgKmRl
dmljZW5vZGUsICpvZnBhdGg7CisgIGNoYXIgKm5hbWVfYnVmLCAqZGV2aWNlLCAqZGV2bm9kZSwg
KmRldmljZW5vZGUsICpvZnBhdGgsICpyZWFsbmFtZTsKIAogICBuYW1lX2J1ZiA9IHhyZWFscGF0
aCAoc3lzX2Rldm5hbWUpOwogCisgIHJlYWxuYW1lID0gZ2V0X3NsYXZlX2Zyb21fZG0gKG5hbWVf
YnVmKTsKKyAgaWYgKHJlYWxuYW1lKQorICAgIHsKKyAgICAgIGZyZWUgKG5hbWVfYnVmKTsKKyAg
ICAgIG5hbWVfYnVmID0gcmVhbG5hbWU7CisgICAgfQorCiAgIGRldmljZSA9IGdldF9iYXNlbmFt
ZSAobmFtZV9idWYpOwogICBkZXZub2RlID0gc3RyaXBfdHJhaWxpbmdfZGlnaXRzIChuYW1lX2J1
Zik7CiAgIGRldmljZW5vZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKGRldmljZSk7CgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
