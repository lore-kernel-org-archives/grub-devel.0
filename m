Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 219DCC25B10
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 11:08:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5O6o-0005yu-Pe; Fri, 10 May 2024 07:08:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O6m-0005yR-Ki
 for grub-devel@gnu.org; Fri, 10 May 2024 07:08:12 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O6k-0006QI-UQ
 for grub-devel@gnu.org; Fri, 10 May 2024 07:08:12 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAjSKR012861; Fri, 10 May 2024 11:08:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=El/Da+2w6DgiKkedwCEnbOwa0dIlM/x1Fmg+y7tEDt8=;
 b=MwhAV/qpYUkTSPNaJrkaYsxl92XkMINTkGgVyB+1b3KYYUbg6Slc2f8ua5/lQPtBwr/0
 iclHUFkj+AhqxTYZN/6C4B+Rr4gxXOZwH6yO0o+dBOZKXMYha1x+dLySNdjIPhp0BEUp
 g+3lwsGesVcUT3ynoCjfStsMtFK3bEaWN06mw4v3D3xTL6haCi+bGSmbwH0VZ5Yaf49H
 ZaghzHwVKqvEBKrhHWkkNyrnWLWZjvANl1Z0nBKNI1RsFakT305LzQQFRIHykC/ziJME
 kQDqc3RweMgftrKcDNmZEq7q4HAL8s1Gwkersjug0q0U2Pv7K9iov7nSdlhZCgUa9Jxi UQ== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3y1j2sg1vd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:08:09 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAeKiF003990; Fri, 10 May 2024 11:06:19 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xysgsrtk6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:19 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44AB67Dq47317496
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 May 2024 11:06:10 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D47EC2005A;
 Fri, 10 May 2024 11:06:07 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 738C420049;
 Fri, 10 May 2024 11:06:06 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.119.86]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 May 2024 11:06:06 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v2 1/6] ieee1275/powerpc: implements fibre channel discovery
 for ofpathname
Date: Fri, 10 May 2024 16:34:46 +0530
Message-Id: <20240510110451.47007-2-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240510110451.47007-1-avnish@linux.ibm.com>
References: <20240510110451.47007-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: q98JsSPn-vDvKvG-oGKCnbtuosCqZyGn
X-Proofpoint-GUID: q98JsSPn-vDvKvG-oGKCnbtuosCqZyGn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-10_07,2024-05-10_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015
 priorityscore=1501 bulkscore=0 phishscore=0 adultscore=0 suspectscore=0
 mlxlogscore=999 spamscore=0 impostorscore=0 malwarescore=0 mlxscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405100080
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

RnJvbTogRGllZ28gRG9taW5nb3MgPGRpZWdvZG9AYnIuaWJtLmNvbT4KCmdydWItb2ZwYXRobmFt
ZSBkb2Vzbid0IHdvcmsgd2l0aCBmaWJyZSBjaGFubmVsIGJlY2F1c2UgdGhlcmUgaXMgbm8KZnVu
Y3Rpb24gY3VycmVudGx5IGltcGxlbWVudGVkIGZvciBpdC4KVGhpcyBwYXRjaCBlbmFibGVzIGl0
IGJ5IHByaXZpZGluZyBhIGZ1bmN0aW9uIHRoYXQgbG9va3MgZm9yIHRoZSBwb3J0Cm5hbWUsIGJ1
aWxkaW5nIHRoZSBlbnRpcmUgcGF0aCBmb3IgT0YgZGV2aWNlcy4KClNpZ25lZC1vZmYtYnk6IERp
ZWdvIERvbWluZ29zIDxkaWVnb2RvQGJyLmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL29zZGVwL2xp
bnV4L29mcGF0aC5jIHwgNDkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrCiAxIGZpbGUgY2hhbmdlZCwgNDkgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9vc2RlcC9saW51eC9vZnBhdGguYyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGgu
YwppbmRleCBhNjE1M2QzNTk1NC4uMGY1ZDU0ZTlmMmQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9v
c2RlcC9saW51eC9vZnBhdGguYworKysgYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMK
QEAgLTM1MCw2ICszNTAsMzggQEAgb2ZfcGF0aF9vZl9pZGUoY29uc3QgY2hhciAqc3lzX2Rldm5h
bWUgX19hdHRyaWJ1dGVfXygodW51c2VkKSksIGNvbnN0IGNoYXIgKmRldmkKICAgcmV0dXJuIHJl
dDsKIH0KIAorCitzdGF0aWMgdm9pZAorb2ZfZmNfcG9ydF9uYW1lKGNvbnN0IGNoYXIgKnBhdGgs
IGNvbnN0IGNoYXIgKnN1YnBhdGgsIGNoYXIgKnBvcnRfbmFtZSkKK3sKKyAgY2hhciAqYm5hbWUs
ICpiYXNlcGF0aCwgKnA7CisgIGludCBmZDsKKworICBibmFtZSA9IHhtYWxsb2Moc2l6ZW9mKGNo
YXIpKjE1MCk7CisgIGJhc2VwYXRoID0geG1hbGxvYyhzdHJsZW4ocGF0aCkpOworCisgIC8qIEdl
bmVyYXRlIHRoZSBwYXRoIHRvIGdldCBwb3J0IG5hbWUgaW5mb3JtYXRpb24gZnJvbSB0aGUgZHJp
dmUgKi8KKyAgc3RybmNweShiYXNlcGF0aCxwYXRoLHN1YnBhdGgtcGF0aCk7CisgIGJhc2VwYXRo
W3N1YnBhdGgtcGF0aC0xXSA9ICdcMCc7CisgIHAgPSBnZXRfYmFzZW5hbWUoYmFzZXBhdGgpOwor
ICBzbnByaW50ZihibmFtZSxzaXplb2YoY2hhcikqMTUwLCIlcy9mY190cmFuc3BvcnQvJXMvcG9y
dF9uYW1lIixiYXNlcGF0aCxwKTsKKworICAvKiBSZWFkIHRoZSBpbmZvcm1hdGlvbiBmcm9tIHRo
ZSBwb3J0IG5hbWUgKi8KKyAgZmQgPSBvcGVuIChibmFtZSwgT19SRE9OTFkpOworICBpZiAoZmQg
PCAwKQorICAgIGdydWJfdXRpbF9lcnJvciAoXygiY2Fubm90IG9wZW4gYCVzJzogJXMiKSwgYm5h
bWUsIHN0cmVycm9yIChlcnJubykpOworCisgIGlmIChyZWFkKGZkLHBvcnRfbmFtZSxzaXplb2Yo
Y2hhcikqMTkpIDwgMCkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCByZWFkIGAlcyc6
ICVzIiksIGJuYW1lLCBzdHJlcnJvciAoZXJybm8pKTsKKworICBzc2NhbmYocG9ydF9uYW1lLCIw
eCVzIixwb3J0X25hbWUpOworCisgIGNsb3NlKGZkKTsKKworICBmcmVlKGJuYW1lKTsKKyAgZnJl
ZShiYXNlcGF0aCk7Cit9CisKICNpZmRlZiBfX3NwYXJjX18KIHN0YXRpYyBjaGFyICoKIG9mX3Bh
dGhfb2ZfbnZtZShjb25zdCBjaGFyICpzeXNfZGV2bmFtZSBfX2F0dHJpYnV0ZV9fKCh1bnVzZWQp
KSwKQEAgLTU3Nyw2ICs2MDksMTYgQEAgb2ZfcGF0aF9vZl9zY3NpKGNvbnN0IGNoYXIgKnN5c19k
ZXZuYW1lIF9fYXR0cmlidXRlX18oKHVudXNlZCkpLCBjb25zdCBjaGFyICpkZXYKICAgZGlnaXRf
c3RyaW5nID0gdHJhaWxpbmdfZGlnaXRzIChkZXZpY2UpOwogICBpZiAoc3RybmNtcCAob2ZfcGF0
aCwgIi92ZGV2aWNlLyIsIHNpemVvZiAoIi92ZGV2aWNlLyIpIC0gMSkgPT0gMCkKICAgICB7Cisg
ICAgICBpZihzdHJzdHIob2ZfcGF0aCwidmZjLWNsaWVudCIpKQorICAgICAgICB7CisJICAgY2hh
ciAqIHBvcnRfbmFtZSA9IHhtYWxsb2Moc2l6ZW9mKGNoYXIpKjE3KTsKKwkgICBvZl9mY19wb3J0
X25hbWUoc3lzZnNfcGF0aCwgcCwgcG9ydF9uYW1lKTsKKworICAgICAgICAgIHNucHJpbnRmKGRp
c2ssc2l6ZW9mKGRpc2spLCIvJXNAJXMiLCBkaXNrX25hbWUsIHBvcnRfbmFtZSk7CisJICAgZnJl
ZShwb3J0X25hbWUpOworICAgICAgICB9CisgICAgICBlbHNlCisgICAgICAgIHsKICAgICAgIHVu
c2lnbmVkIGxvbmcgaWQgPSAweDgwMDAgfCAodGd0IDw8IDgpIHwgKGJ1cyA8PCA1KSB8IGx1bjsK
ICAgICAgIGlmICgqZGlnaXRfc3RyaW5nID09ICdcMCcpCiAJewpAQCAtNTkwLDYgKzYzMiwxMyBA
QCBvZl9wYXRoX29mX3Njc2koY29uc3QgY2hhciAqc3lzX2Rldm5hbWUgX19hdHRyaWJ1dGVfXygo
dW51c2VkKSksIGNvbnN0IGNoYXIgKmRldgogCSAgc25wcmludGYoZGlzaywgc2l6ZW9mIChkaXNr
KSwKIAkJICAgIi8lc0AlMDRseDAwMDAwMDAwMDAwMDolYyIsIGRpc2tfbmFtZSwgaWQsICdhJyAr
IChwYXJ0IC0gMSkpOwogCX0KKwl9CisgICAgfSBlbHNlIGlmIChzdHJzdHIob2ZfcGF0aCwiZmli
cmUtY2hhbm5lbCIpfHwoc3Ryc3RyKG9mX3BhdGgsInZmYy1jbGllbnQiKSkpeworICAgICAgICBj
aGFyICogcG9ydF9uYW1lID0geG1hbGxvYyhzaXplb2YoY2hhcikqMTcpOworICAgICAgICBvZl9m
Y19wb3J0X25hbWUoc3lzZnNfcGF0aCwgcCwgcG9ydF9uYW1lKTsKKworCSBzbnByaW50ZihkaXNr
LHNpemVvZihkaXNrKSwiLyVzQCVzIiwgZGlza19uYW1lLCBwb3J0X25hbWUpOworCSBmcmVlKHBv
cnRfbmFtZSk7CiAgICAgfQogICBlbHNlCiAgICAgewoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
