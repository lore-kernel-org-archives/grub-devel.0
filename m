Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3AC99C47422
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jan 2024 06:15:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSWXZ-0006ef-Fm; Wed, 24 Jan 2024 01:15:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rSWXX-0006eQ-Rj
 for grub-devel@gnu.org; Wed, 24 Jan 2024 01:15:11 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rSWXV-0005B6-9O
 for grub-devel@gnu.org; Wed, 24 Jan 2024 01:15:11 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40O4Un93001863
 for <grub-devel@gnu.org>; Wed, 24 Jan 2024 06:15:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=yb07rrGSJzpkN73MFilkfoemb6OPePCqkMa767G0/MM=;
 b=H/nOys0H0n4XhOiGrD1JT2eevsE305a3ZFTwB6CaPH+yn/LkCJXsIhWQchdpzdXOA0kh
 9blTbddYhn2cGMauRBEhQMhxgXRpSJRb570OkmhGMqsCqodYIz71h2FKEFTeaUMoS/O3
 BlNb/lW/QHbKopDAxfNjbuAx7bSP2pcxJQA9PAf8W3FhEvJmuKJkBDCtbZjXKwac2diq
 GRNlBLzzcySDWmxQs5/AiQzO+ELWdDoiU+VXvzoEWQZascomNlU7SUs7R5SVzzERWC7q
 Ibrmllrd5tIy7FiB1a9Gyq6gLZCmnhtmcGV/CL2mMwICoRuEdfdln/VNA3K9YM+8wVar cg== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3vtukahx82-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 24 Jan 2024 06:15:04 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 40O3g8bL025653
 for <grub-devel@gnu.org>; Wed, 24 Jan 2024 06:15:04 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3vrsgp42kv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 24 Jan 2024 06:15:02 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 40O6Ewu023331466
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 24 Jan 2024 06:14:58 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 543C02004B;
 Wed, 24 Jan 2024 06:14:58 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D5C5920049;
 Wed, 24 Jan 2024 06:14:56 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.195.44.91]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 24 Jan 2024 06:14:56 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>,
 Diego Domingos <diegodo@linux.vnet.ibm.com>
Subject: [PATCH V5] ieee1275/ofdisk: retry on open and read failure
Date: Wed, 24 Jan 2024 11:42:30 +0530
Message-ID: <20240124061229.116151-2-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: RTbSFkR4OGPCPyGBs_8PYtkmfHKsdddL
X-Proofpoint-GUID: RTbSFkR4OGPCPyGBs_8PYtkmfHKsdddL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-24_02,2024-01-23_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 mlxscore=0 adultscore=0 bulkscore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 mlxlogscore=962 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2401240044
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=mchauras@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

U29tZXRpbWVzLCB3aGVuIGJvb3RpbmcgZnJvbSBhIHZlcnkgYnVzeSBTQU4sIHRoZSBhY2Nlc3Mg
dG8gdGhlCmRpc2sgY2FuIGZhaWwgYW5kIHRoZW4gR1JVQiB3aWxsIGV2ZW50dWFsbHkgZHJvcCB0
byBHUlVCIHByb21wdC4KVGhpcyBzY2VuYXJpbyBpcyBtb3JlIGZyZXF1ZW50IHdoZW4gZGVwbG95
aW5nIG1hbnkgbWFjaGluZXMgYXQKdGhlIHNhbWUgdGltZSB1c2luZyB0aGUgc2FtZSBTQU4uClRo
aXMgcGF0Y2ggYWltcyB0byBmb3JjZSB0aGUgb2ZkaXNrIG1vZHVsZSB0byByZXRyeSB0aGUgb3Bl
biBvcgpyZWFkIGZ1bmN0aW9uIGZvciBuZXR3b3JrIGRpc2tzIGV4Y2x1ZGluZyBhZnRlciBpdCBm
YWlscy4gV2UgdXNlCkRFRkFVTFRfUkVUUllfVElNRU9VVCwgd2hpY2ggaXMgMTUgc2Vjb25kcyB0
byBzcGVjaWZ5IHRoZSB0aW1lIGl0J2xsCnJldHJ5IHRvIGFjY2VzcyB0aGUgZGlzayBiZWZvcmUg
aXQgZGVmaW5pdGVseSBmYWlscy4gVGhlIHRpbWVvdXQgY2FuIGJlCmNoYW5nZWQgYnkgc2V0dGlu
ZyB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgb2ZkaXNrX3JldHJ5X3RpbWVvdXQuCklmIHRoZSBl
bnZpcm9ubWVudCB2YXJpYWJsZSBmYWlscyB0byByZWFkLCBHUlVCIHdpbGwgY29uc2lkZXIgdGhl
CmRlZmF1bHQgdmFsdWUgb2YgMTUgc2Vjb25kcy4KClNpZ25lZC1vZmYtYnk6IERpZWdvIERvbWlu
Z29zIDxkaWVnb2RvQGxpbnV4LnZuZXQuaWJtLmNvbT4KU2lnbmVkLW9mZi1ieTogTXVrZXNoIEt1
bWFyIENoYXVyYXNpeWEgPG1jaGF1cmFzQGxpbnV4LmlibS5jb20+Ci0tLQogZG9jcy9ncnViLnRl
eGkgICAgICAgICAgICAgICAgICAgfCAgOCArKysKIGdydWItY29yZS9kaXNrL2llZWUxMjc1L29m
ZGlzay5jIHwgOTEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KIDIgZmlsZXMgY2hh
bmdlZCwgOTYgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2Nz
L2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDk3NWU1MjFkMS4uZGIwYWNiODY5IDEw
MDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMzMwNiw2
ICszMzA2LDcgQEAgVGhlc2UgdmFyaWFibGVzIGhhdmUgc3BlY2lhbCBtZWFuaW5nIHRvIEdSVUIu
CiAqIG5ldF9kZWZhdWx0X2lwOjoKICogbmV0X2RlZmF1bHRfbWFjOjoKICogbmV0X2RlZmF1bHRf
c2VydmVyOjoKKyogb2ZkaXNrX3JldHJ5X3RpbWVvdXQ6OgogKiBwYWdlcjo6CiAqIHByZWZpeDo6
CiAqIHB4ZV9ibGtzaXplOjoKQEAgLTM3MjgsNiArMzcyOSwxMyBAQCBUaGUgZGVmYXVsdCBpcyB0
aGUgdmFsdWUgb2YgQHNhbXB7Y29sb3Jfbm9ybWFsfSAoQHB4cmVme2NvbG9yX25vcm1hbH0pLgog
QHhyZWZ7TmV0d29ya30uCiAKIAorQG5vZGUgb2ZkaXNrX3JldHJ5X3RpbWVvdXQKK0BzdWJzZWN0
aW9uIG9mZGlza19yZXRyeV90aW1lb3V0CisKK1RoZSB0aW1lIGluIHNlY29uZHMgdGlsbCB3aGlj
aCB0aGUgR1JVQiB3aWxsIHJldHJ5IHRvIG9wZW4gb3IgcmVhZCBhIGRpc2sgaW4KK2Nhc2Ugb2Yg
ZmFpbHVyZSB0byBkbyBzby4gVGhpcyB2YWx1ZSBkZWZhdWx0cyB0byAxNSBzZWNvbmRzLgorCisK
IEBub2RlIHBhZ2VyCiBAc3Vic2VjdGlvbiBwYWdlcgogCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
ZGlzay9pZWVlMTI3NS9vZmRpc2suYyBiL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5j
CmluZGV4IGM2Y2JhMGM4YS4uZDkwYjliNzBiIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9p
ZWVlMTI3NS9vZmRpc2suYworKysgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwpA
QCAtMjQsNiArMjQsOSBAQAogI2luY2x1ZGUgPGdydWIvaWVlZTEyNzUvb2ZkaXNrLmg+CiAjaW5j
bHVkZSA8Z3J1Yi9pMThuLmg+CiAjaW5jbHVkZSA8Z3J1Yi90aW1lLmg+CisjaW5jbHVkZSA8Z3J1
Yi9lbnYuaD4KKworI2RlZmluZSBSRVRSWV9ERUZBVUxUX1RJTUVPVVQgMTUKIAogc3RhdGljIGNo
YXIgKmxhc3RfZGV2cGF0aDsKIHN0YXRpYyBncnViX2llZWUxMjc1X2loYW5kbGVfdCBsYXN0X2lo
YW5kbGU7CkBAIC00NTIsNyArNDU1LDcgQEAgY29tcHV0ZV9kZXZfcGF0aCAoY29uc3QgY2hhciAq
bmFtZSkKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLWdydWJfb2ZkaXNrX29wZW4gKGNvbnN0IGNo
YXIgKm5hbWUsIGdydWJfZGlza190IGRpc2spCitncnViX29mZGlza19vcGVuX3JlYWwgKGNvbnN0
IGNoYXIgKm5hbWUsIGdydWJfZGlza190IGRpc2spCiB7CiAgIGdydWJfaWVlZTEyNzVfcGhhbmRs
ZV90IGRldjsKICAgY2hhciAqZGV2cGF0aDsKQEAgLTUyNSw2ICs1MjgsNjEgQEAgZ3J1Yl9vZmRp
c2tfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9kaXNrX3QgZGlzaykKICAgcmV0dXJuIDA7
CiB9CiAKK3N0YXRpYyBncnViX3VpbnQ2NF90CitncnViX29mZGlza19kaXNrX3RpbWVvdXQgKGdy
dWJfZGlza190IGRpc2spCit7CisgIGdydWJfdWludDY0X3QgcmV0cnkgPSBSRVRSWV9ERUZBVUxU
X1RJTUVPVVQ7CisgIGNvbnN0IGNoYXIgKnRpbWVvdXQgPSBncnViX2Vudl9nZXQgKCJvZmRpc2tf
cmV0cnlfdGltZW91dCIpOworICBjb25zdCBjaGFyICp0aW1lb3V0X2VuZDsKKworICBpZiAoZ3J1
Yl9zdHJzdHIgKGRpc2stPm5hbWUsICJmaWJyZS1jaGFubmVsIikgIT0gTlVMTCB8fAorICAgICAg
Z3J1Yl9zdHJzdHIgKGRpc2stPm5hbWUsICJ2ZmMtY2xpZW50IikgIT0gTlVMTCkKKyAgICB7Cisg
ICAgICBpZiAodGltZW91dCA9PSBOVUxMKQorICAgICAgICB7CisgICAgICAgICAgcmV0dXJuIHJl
dHJ5OworICAgICAgICB9CisgICAgICByZXRyeSA9IGdydWJfc3RydG91bCAodGltZW91dCwgJnRp
bWVvdXRfZW5kLCAxMCk7CisgICAgICAvKiBJZ25vcmUgYWxsIGVycm9ycyBhbmQgcmV0dXJuIGRl
ZmF1bHQgdGltZW91dCAqLworICAgICAgaWYgKGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9ORSB8
fAorICAgICAgICAgICp0aW1lb3V0ID09ICdcMCcgfHwKKyAgICAgICAgICAqdGltZW91dF9lbmQg
IT0gJ1wwJykKKyAgICAgICAgeworICAgICAgICAgIHJldHVybiBSRVRSWV9ERUZBVUxUX1RJTUVP
VVQ7CisgICAgICAgIH0KKyAgICB9CisgIGVsc2UKKyAgICByZXR1cm4gMDsKKworICByZXR1cm4g
cmV0cnk7Cit9CisKK3N0YXRpYyBncnViX2Vycl90CitncnViX29mZGlza19vcGVuIChjb25zdCBj
aGFyICpuYW1lLCBncnViX2Rpc2tfdCBkaXNrKQoreworICBncnViX2Vycl90IGVycjsKKyAgZ3J1
Yl91aW50NjRfdCB0aW1lb3V0ID0gZ3J1Yl9nZXRfdGltZV9tcyAoKSArIChncnViX29mZGlza19k
aXNrX3RpbWVvdXQgKGRpc2spICogMTAwMCk7CisgIGdydWJfdWludDE2X3QgaW5jID0gMDsKKwor
ICBkbworICAgIHsKKyAgICAgIGVyciA9IGdydWJfb2ZkaXNrX29wZW5fcmVhbCAobmFtZSwgZGlz
ayk7CisgICAgICBpZiAoZXJyID09IEdSVUJfRVJSX1VOS05PV05fREVWSUNFKQorICAgICAgICB7
CisgICAgICAgICAgZ3J1Yl9kcHJpbnRmICgib2ZkaXNrIiwgIkZhaWxlZCB0byBvcGVuIGRpc2sg
JXMuXG4iLCBuYW1lKTsKKyAgICAgICAgfQorICAgICAgaWYgKGdydWJfZ2V0X3RpbWVfbXMgKCkg
Pj0gdGltZW91dCkKKyAgICAgICAgYnJlYWs7CisgICAgICBncnViX2RwcmludGYgKCJvZmRpc2si
LCAiUmV0cnkgdG8gb3BlbiBkaXNrICVzLlxuIiwgbmFtZSk7CisgICAgICAvKgorICAgICAgICog
SW5jcmVhc2UgaW4gd2FpdCB0aW1lIGZvciBzdWJzZXF1ZW50IHJlcXVlc3RzCisgICAgICAgKiBD
dXIgdGltZSBpcyB1c2VkIGFzIGEgcmFuZG9tIG51bWJlciBoZXJlCisgICAgICAgKi8KKyAgICAg
IGdydWJfbWlsbGlzbGVlcCAoKDMyIDw8ICsraW5jKSAqIChncnViX2dldF90aW1lX21zICgpICUg
MzIpKTsKKyAgICB9IHdoaWxlICgxKTsKKyAgcmV0dXJuIGVycjsKK30KKwogc3RhdGljIHZvaWQK
IGdydWJfb2ZkaXNrX2Nsb3NlIChncnViX2Rpc2tfdCBkaXNrKQogewpAQCAtNTY4LDggKzYyNiw4
IEBAIGdydWJfb2ZkaXNrX3ByZXBhcmUgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRy
X3Qgc2VjdG9yKQogfQogCiBzdGF0aWMgZ3J1Yl9lcnJfdAotZ3J1Yl9vZmRpc2tfcmVhZCAoZ3J1
Yl9kaXNrX3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0b3IsCi0JCSAgZ3J1Yl9zaXplX3Qg
c2l6ZSwgY2hhciAqYnVmKQorZ3J1Yl9vZmRpc2tfcmVhZF9yZWFsIChncnViX2Rpc2tfdCBkaXNr
LCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKKyAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9z
aXplX3Qgc2l6ZSwgY2hhciAqYnVmKQogewogICBncnViX2Vycl90IGVycjsKICAgZ3J1Yl9zc2l6
ZV90IGFjdHVhbDsKQEAgLTU4Nyw2ICs2NDUsMzMgQEAgZ3J1Yl9vZmRpc2tfcmVhZCAoZ3J1Yl9k
aXNrX3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0b3IsCiAgIHJldHVybiAwOwogfQogCitz
dGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9vZmRpc2tfcmVhZCAoZ3J1Yl9kaXNrX3QgZGlzaywgZ3J1
Yl9kaXNrX2FkZHJfdCBzZWN0b3IsCisgICAgICAgICAgICAgICAgICBncnViX3NpemVfdCBzaXpl
LCBjaGFyICpidWYpCit7CisgIGdydWJfZXJyX3QgZXJyOworICBncnViX3VpbnQ2NF90IHRpbWVv
dXQgPSBncnViX2dldF90aW1lX21zICgpICsgKGdydWJfb2ZkaXNrX2Rpc2tfdGltZW91dCAoZGlz
aykgKiAxMDAwKTsKKyAgZ3J1Yl91aW50MTZfdCBpbmMgPSAwOworCisgIGRvCisgICAgeworICAg
ICAgZXJyID0gZ3J1Yl9vZmRpc2tfcmVhZF9yZWFsIChkaXNrLCBzZWN0b3IsIHNpemUsIGJ1Zik7
CisgICAgICBpZiAoZXJyID09IEdSVUJfRVJSX1VOS05PV05fREVWSUNFKQorICAgICAgICB7Cisg
ICAgICAgICAgZ3J1Yl9kcHJpbnRmICgib2ZkaXNrIiwgIkZhaWxlZCB0byByZWFkIGRpc2sgJXMu
XG4iLCAoY2hhciopZGlzay0+ZGF0YSk7CisgICAgICAgIH0KKyAgICAgIGlmIChncnViX2dldF90
aW1lX21zICgpID49IHRpbWVvdXQpCisgICAgICAgIGJyZWFrOworICAgICAgZ3J1Yl9kcHJpbnRm
ICgib2ZkaXNrIiwgIlJldHJ5IHRvIHJlYWQgZGlzayAlcy5cbiIsIChjaGFyKilkaXNrLT5kYXRh
KTsKKyAgICAgIC8qCisgICAgICAgKiBJbmNyZWFzZSBpbiB3YWl0IHRpbWUgZm9yIHN1YnNlcXVl
bnQgcmVxdWVzdHMKKyAgICAgICAqIEN1ciB0aW1lIGlzIHVzZWQgYXMgYSByYW5kb20gbnVtYmVy
IGhlcmUKKyAgICAgICAqLworICAgICAgZ3J1Yl9taWxsaXNsZWVwICgoMzIgPDwgKytpbmMpICog
KGdydWJfZ2V0X3RpbWVfbXMgKCkgJSAzMikpOworICAgIH0gd2hpbGUgKDEpOworICByZXR1cm4g
ZXJyOworfQorCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9vZmRpc2tfd3JpdGUgKGdydWJfZGlz
a190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAogCQkgICBncnViX3NpemVfdCBzaXpl
LCBjb25zdCBjaGFyICpidWYpCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
