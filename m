Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34828ECE57E
	for <grub-devel@archiver.kernel.org>; Mon,  9 Sep 2024 08:27:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1snZjy-0003UE-Fx; Mon, 09 Sep 2024 04:27:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1snZjx-0003U6-Ij
 for grub-devel@gnu.org; Mon, 09 Sep 2024 04:27:17 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1snZjv-0007xA-Oj
 for grub-devel@gnu.org; Mon, 09 Sep 2024 04:27:17 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 488MQfFN022933
 for <grub-devel@gnu.org>; Mon, 9 Sep 2024 08:27:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding; s=pp1; bh=Ana20UKzUBXPQGIyiPZFYYNXY6
 SjUlIQXKiXkDl1Fus=; b=NmUucZXlOFhREPH3zPBjXX3nJ9hIR9zX6xV53wsK1m
 x4f4Yv3AdidMS4iCZSkdYCswmwNeieIbYKzRznSQWpJhx+d+V2RFyUDN1eAI4TU3
 ilVURhh5cr3SggkbLqjzZehM9zLfaMATvUebRDILlCEuyimi+C8KV4JXwo1/2HWe
 9N2WQ06uDZSMApTLMft7ZiDpZGwRXHygjQBLVD2kytlRk9pj0Yrv4+EL1fPDLw5j
 1ihMncHSiDNwCL8nD2aN7dewwze98G2/N0vtnaW3zjCNsF4xyiqzxW/Q3vjgWUUx
 fbC4Qo35Aiil1ubSZXXMJ//6SqdJAvI4207pfdr0ibjg==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41geja8p5f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 09 Sep 2024 08:27:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4897Amfg019899
 for <grub-devel@gnu.org>; Mon, 9 Sep 2024 08:27:13 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 41h25pnj4j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 09 Sep 2024 08:27:13 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4898R9sF34407110
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 9 Sep 2024 08:27:09 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3F6702004E;
 Mon,  9 Sep 2024 08:27:09 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 52EE620040;
 Mon,  9 Sep 2024 08:27:07 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.in.ibm.com (unknown
 [9.109.206.223])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  9 Sep 2024 08:27:07 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>,
 Diego Domingos <diegodo@linux.vnet.ibm.com>
Subject: [RESEND V6] ieee1275/ofdisk: retry on open and read failure
Date: Mon,  9 Sep 2024 13:56:17 +0530
Message-ID: <20240909082616.391758-2-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: M7M-rg_sJeuZsrrQCMbzxv_xc8SrjVuR
X-Proofpoint-GUID: M7M-rg_sJeuZsrrQCMbzxv_xc8SrjVuR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-09_02,2024-09-06_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 mlxscore=0
 phishscore=0 mlxlogscore=941 spamscore=0 impostorscore=0 adultscore=0
 bulkscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2408220000
 definitions=main-2409090062
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mchauras@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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

U29tZXRpbWVzLCB3aGVuIGJvb3RpbmcgZnJvbSBhIHZlcnkgYnVzeSBTQU4sIHRoZSBhY2Nlc3Mg
dG8gdGhlCmRpc2sgY2FuIGZhaWwgYW5kIHRoZW4gR1JVQiB3aWxsIGV2ZW50dWFsbHkgZHJvcCB0
byBHUlVCIHByb21wdC4KVGhpcyBzY2VuYXJpbyBpcyBtb3JlIGZyZXF1ZW50IHdoZW4gZGVwbG95
aW5nIG1hbnkgbWFjaGluZXMgYXQKdGhlIHNhbWUgdGltZSB1c2luZyB0aGUgc2FtZSBTQU4uClRo
aXMgcGF0Y2ggYWltcyB0byBmb3JjZSB0aGUgb2ZkaXNrIG1vZHVsZSB0byByZXRyeSB0aGUgb3Bl
biBvcgpyZWFkIGZ1bmN0aW9uIGZvciBuZXR3b3JrIGRpc2tzIGFmdGVyIGl0IGZhaWxzLiBXZSB1
c2UKREVGQVVMVF9SRVRSWV9USU1FT1VULCB3aGljaCBpcyAxNSBzZWNvbmRzIHRvIHNwZWNpZnkg
dGhlIHRpbWUgaXQnbGwKcmV0cnkgdG8gYWNjZXNzIHRoZSBkaXNrIGJlZm9yZSBpdCBkZWZpbml0
ZWx5IGZhaWxzLiBUaGUgdGltZW91dCBjYW4gYmUKY2hhbmdlZCBieSBzZXR0aW5nIHRoZSBlbnZp
cm9ubWVudCB2YXJpYWJsZSBvZmRpc2tfcmV0cnlfdGltZW91dC4KSWYgdGhlIGVudmlyb25tZW50
IHZhcmlhYmxlIGZhaWxzIHRvIHJlYWQsIEdSVUIgd2lsbCBjb25zaWRlciB0aGUKZGVmYXVsdCB2
YWx1ZSBvZiAxNSBzZWNvbmRzLgoKU2lnbmVkLW9mZi1ieTogRGllZ28gRG9taW5nb3MgPGRpZWdv
ZG9AbGludXgudm5ldC5pYm0uY29tPgpTaWduZWQtb2ZmLWJ5OiBNdWtlc2ggS3VtYXIgQ2hhdXJh
c2l5YSA8bWNoYXVyYXNAbGludXguaWJtLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSAgICAgICAg
ICAgICAgICAgICB8ICA4ICsrKysKIGdydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIHwg
ODIgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KIDIgZmlsZXMgY2hhbmdlZCwgODcg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4
aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IGYzYmRjMjU2NC4uOTUxNDI3MWZjIDEwMDY0NAotLS0g
YS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMzMwOCw2ICszMzA4LDcg
QEAgVGhlc2UgdmFyaWFibGVzIGhhdmUgc3BlY2lhbCBtZWFuaW5nIHRvIEdSVUIuCiAqIG5ldF9k
ZWZhdWx0X2lwOjoKICogbmV0X2RlZmF1bHRfbWFjOjoKICogbmV0X2RlZmF1bHRfc2VydmVyOjoK
Kyogb2ZkaXNrX3JldHJ5X3RpbWVvdXQ6OgogKiBwYWdlcjo6CiAqIHByZWZpeDo6CiAqIHB4ZV9i
bGtzaXplOjoKQEAgLTM3MzgsNiArMzczOSwxMyBAQCBUaGUgZGVmYXVsdCBpcyB0aGUgdmFsdWUg
b2YgQHNhbXB7Y29sb3Jfbm9ybWFsfSAoQHB4cmVme2NvbG9yX25vcm1hbH0pLgogQHhyZWZ7TmV0
d29ya30uCiAKIAorQG5vZGUgb2ZkaXNrX3JldHJ5X3RpbWVvdXQKK0BzdWJzZWN0aW9uIG9mZGlz
a19yZXRyeV90aW1lb3V0CisKK1RoZSB0aW1lIGluIHNlY29uZHMgdGlsbCB3aGljaCB0aGUgR1JV
QiB3aWxsIHJldHJ5IHRvIG9wZW4gb3IgcmVhZCBhIGRpc2sgaW4KK2Nhc2Ugb2YgZmFpbHVyZSB0
byBkbyBzby4gVGhpcyB2YWx1ZSBkZWZhdWx0cyB0byAxNSBzZWNvbmRzLgorCisKIEBub2RlIHBh
Z2VyCiBAc3Vic2VjdGlvbiBwYWdlcgogCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9pZWVl
MTI3NS9vZmRpc2suYyBiL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCmluZGV4IGM2
Y2JhMGM4YS4uNjc1ZTAzOWM1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9v
ZmRpc2suYworKysgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwpAQCAtMjQsNiAr
MjQsOSBAQAogI2luY2x1ZGUgPGdydWIvaWVlZTEyNzUvb2ZkaXNrLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9pMThuLmg+CiAjaW5jbHVkZSA8Z3J1Yi90aW1lLmg+CisjaW5jbHVkZSA8Z3J1Yi9lbnYuaD4K
KworI2RlZmluZSBSRVRSWV9ERUZBVUxUX1RJTUVPVVQgMTUKIAogc3RhdGljIGNoYXIgKmxhc3Rf
ZGV2cGF0aDsKIHN0YXRpYyBncnViX2llZWUxMjc1X2loYW5kbGVfdCBsYXN0X2loYW5kbGU7CkBA
IC00NTIsNyArNDU1LDcgQEAgY29tcHV0ZV9kZXZfcGF0aCAoY29uc3QgY2hhciAqbmFtZSkKIH0K
IAogc3RhdGljIGdydWJfZXJyX3QKLWdydWJfb2ZkaXNrX29wZW4gKGNvbnN0IGNoYXIgKm5hbWUs
IGdydWJfZGlza190IGRpc2spCitncnViX29mZGlza19vcGVuX3JlYWwgKGNvbnN0IGNoYXIgKm5h
bWUsIGdydWJfZGlza190IGRpc2spCiB7CiAgIGdydWJfaWVlZTEyNzVfcGhhbmRsZV90IGRldjsK
ICAgY2hhciAqZGV2cGF0aDsKQEAgLTUyNSw2ICs1MjgsNTQgQEAgZ3J1Yl9vZmRpc2tfb3BlbiAo
Y29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9kaXNrX3QgZGlzaykKICAgcmV0dXJuIDA7CiB9CiAKK3N0
YXRpYyBncnViX3VpbnQ2NF90CitncnViX29mZGlza19kaXNrX3RpbWVvdXQgKGdydWJfZGlza190
IGRpc2spCit7CisgIGdydWJfdWludDY0X3QgcmV0cnkgPSBSRVRSWV9ERUZBVUxUX1RJTUVPVVQ7
CisgIGNvbnN0IGNoYXIgKnRpbWVvdXQgPSBncnViX2Vudl9nZXQgKCJvZmRpc2tfcmV0cnlfdGlt
ZW91dCIpOworICBjb25zdCBjaGFyICp0aW1lb3V0X2VuZDsKKworICBpZiAoZ3J1Yl9zdHJzdHIg
KGRpc2stPm5hbWUsICJmaWJyZS1jaGFubmVsIikgIT0gTlVMTCB8fAorICAgICAgZ3J1Yl9zdHJz
dHIgKGRpc2stPm5hbWUsICJ2ZmMtY2xpZW50IikgIT0gTlVMTCkKKyAgICB7CisgICAgICBpZiAo
dGltZW91dCA9PSBOVUxMKQorICAgICAgICAgIHJldHVybiByZXRyeTsKKyAgICAgIHJldHJ5ID0g
Z3J1Yl9zdHJ0b3VsICh0aW1lb3V0LCAmdGltZW91dF9lbmQsIDEwKTsKKyAgICAgIC8qIElnbm9y
ZSBhbGwgZXJyb3JzIGFuZCByZXR1cm4gZGVmYXVsdCB0aW1lb3V0ICovCisgICAgICBpZiAoKnRp
bWVvdXQgPT0gJ1wwJyB8fAorICAgICAgICAgICp0aW1lb3V0X2VuZCAhPSAnXDAnKQorICAgICAg
ICAgIHJldHVybiBSRVRSWV9ERUZBVUxUX1RJTUVPVVQ7CisgICAgfQorICBlbHNlCisgICAgcmV0
dXJuIDA7CisKKyAgcmV0dXJuIHJldHJ5OworfQorCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9v
ZmRpc2tfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9kaXNrX3QgZGlzaykKK3sKKyAgZ3J1
Yl9lcnJfdCBlcnI7CisgIGdydWJfdWludDY0X3QgdGltZW91dCA9IGdydWJfZ2V0X3RpbWVfbXMg
KCkgKyAoZ3J1Yl9vZmRpc2tfZGlza190aW1lb3V0IChkaXNrKSAqIDEwMDApOworICBncnViX3Vp
bnQxNl90IGluYyA9IDA7CisKKyAgZG8KKyAgICB7CisgICAgICBlcnIgPSBncnViX29mZGlza19v
cGVuX3JlYWwgKG5hbWUsIGRpc2spOworICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9VTktOT1dO
X0RFVklDRSkKKyAgICAgICAgICBncnViX2RwcmludGYgKCJvZmRpc2siLCAiRmFpbGVkIHRvIG9w
ZW4gZGlzayAlcy5cbiIsIG5hbWUpOworICAgICAgaWYgKGdydWJfZ2V0X3RpbWVfbXMgKCkgPj0g
dGltZW91dCkKKyAgICAgICAgYnJlYWs7CisgICAgICBncnViX2RwcmludGYgKCJvZmRpc2siLCAi
UmV0cnkgdG8gb3BlbiBkaXNrICVzLlxuIiwgbmFtZSk7CisgICAgICAvKgorICAgICAgICogSW5j
cmVhc2Ugd2FpdCB0aW1lIGZvciBzdWJzZXF1ZW50IHJlcXVlc3RzCisgICAgICAgKiBDdXIgdGlt
ZSBpcyB1c2VkIGFzIGEgc291cmNlIG9mIHJhbmRvbW5lc3MKKyAgICAgICAqLworICAgICAgZ3J1
Yl9taWxsaXNsZWVwICgoMzIgPDwgKytpbmMpICogKGdydWJfZ2V0X3RpbWVfbXMgKCkgJSAzMikp
OworICAgIH0gd2hpbGUgKDEpOworICByZXR1cm4gZXJyOworfQorCiBzdGF0aWMgdm9pZAogZ3J1
Yl9vZmRpc2tfY2xvc2UgKGdydWJfZGlza190IGRpc2spCiB7CkBAIC01NjgsOCArNjE5LDggQEAg
Z3J1Yl9vZmRpc2tfcHJlcGFyZSAoZ3J1Yl9kaXNrX3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJfdCBz
ZWN0b3IpCiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci1ncnViX29mZGlza19yZWFkIChncnViX2Rp
c2tfdCBkaXNrLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKLQkJICBncnViX3NpemVfdCBzaXpl
LCBjaGFyICpidWYpCitncnViX29mZGlza19yZWFkX3JlYWwgKGdydWJfZGlza190IGRpc2ssIGdy
dWJfZGlza19hZGRyX3Qgc2VjdG9yLAorICAgICAgICAgICAgICAgICAgICAgICBncnViX3NpemVf
dCBzaXplLCBjaGFyICpidWYpCiB7CiAgIGdydWJfZXJyX3QgZXJyOwogICBncnViX3NzaXplX3Qg
YWN0dWFsOwpAQCAtNTg3LDYgKzYzOCwzMSBAQCBncnViX29mZGlza19yZWFkIChncnViX2Rpc2tf
dCBkaXNrLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKICAgcmV0dXJuIDA7CiB9CiAKK3N0YXRp
YyBncnViX2Vycl90CitncnViX29mZGlza19yZWFkIChncnViX2Rpc2tfdCBkaXNrLCBncnViX2Rp
c2tfYWRkcl90IHNlY3RvciwKKyAgICAgICAgICAgICAgICAgIGdydWJfc2l6ZV90IHNpemUsIGNo
YXIgKmJ1ZikKK3sKKyAgZ3J1Yl9lcnJfdCBlcnI7CisgIGdydWJfdWludDY0X3QgdGltZW91dCA9
IGdydWJfZ2V0X3RpbWVfbXMgKCkgKyAoZ3J1Yl9vZmRpc2tfZGlza190aW1lb3V0IChkaXNrKSAq
IDEwMDApOworICBncnViX3VpbnQxNl90IGluYyA9IDA7CisKKyAgZG8KKyAgICB7CisgICAgICBl
cnIgPSBncnViX29mZGlza19yZWFkX3JlYWwgKGRpc2ssIHNlY3Rvciwgc2l6ZSwgYnVmKTsKKyAg
ICAgIGlmIChlcnIgPT0gR1JVQl9FUlJfVU5LTk9XTl9ERVZJQ0UpCisgICAgICAgICAgZ3J1Yl9k
cHJpbnRmICgib2ZkaXNrIiwgIkZhaWxlZCB0byByZWFkIGRpc2sgJXMuXG4iLCAoY2hhciopZGlz
ay0+ZGF0YSk7CisgICAgICBpZiAoZ3J1Yl9nZXRfdGltZV9tcyAoKSA+PSB0aW1lb3V0KQorICAg
ICAgICBicmVhazsKKyAgICAgIGdydWJfZHByaW50ZiAoIm9mZGlzayIsICJSZXRyeSB0byByZWFk
IGRpc2sgJXMuXG4iLCAoY2hhciopZGlzay0+ZGF0YSk7CisgICAgICAvKgorICAgICAgICogSW5j
cmVhc2Ugd2FpdCB0aW1lIGZvciBzdWJzZXF1ZW50IHJlcXVlc3RzCisgICAgICAgKiBDdXIgdGlt
ZSBpcyB1c2VkIGFzIGEgc291cmNlIG9mIHJhbmRvbW5lc3MKKyAgICAgICAqLworICAgICAgZ3J1
Yl9taWxsaXNsZWVwICgoMzIgPDwgKytpbmMpICogKGdydWJfZ2V0X3RpbWVfbXMgKCkgJSAzMikp
OworICAgIH0gd2hpbGUgKDEpOworICByZXR1cm4gZXJyOworfQorCiBzdGF0aWMgZ3J1Yl9lcnJf
dAogZ3J1Yl9vZmRpc2tfd3JpdGUgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qg
c2VjdG9yLAogCQkgICBncnViX3NpemVfdCBzaXplLCBjb25zdCBjaGFyICpidWYpCi0tIAoyLjQ2
LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
