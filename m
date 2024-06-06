Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 319C5C25B75
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 12:39:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFCOa-0007qk-Pf; Thu, 06 Jun 2024 08:39:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sFCOY-0007mA-DM
 for grub-devel@gnu.org; Thu, 06 Jun 2024 08:39:06 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sFCOW-00021V-JM
 for grub-devel@gnu.org; Thu, 06 Jun 2024 08:39:06 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 456CQiJB020860; Thu, 6 Jun 2024 12:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc :
 content-transfer-encoding : date : from : in-reply-to : message-id :
 mime-version : references : subject : to; s=pp1;
 bh=ebP5ubkFEwWQBjz45OM9MWxLwgD7dMoI1LWTH0SX3gk=;
 b=VJexGaHcz3k7MRcDfVZebNiuJXhAvvpqXP3phuuAFzB8J448Wl+2Srk/L2IbBjzxA4bz
 dsrHVx3V3v/L1vKEWu0UFjurvRy9iSWAimfi6J8uPHSA+QqxuoGt4sk8hTpVD5hIsSGL
 HHRnYqMyvFe+xhcZW50oYE3ScKMDZFym9vC4vJdV2PxgRV24eEaZsh70CmjIxO8u+EK4
 2HHcDqfJmz36MKMzZL+p+1Xs89umis1pSuSJKkSkfff96Lr5RaKidIrmJkkfzySSR8UU
 D/mecYSo3oESRXRvREjXWp9sJGu+E0e8AvnFLuhZMPHhKfgkfzAqgYbDykgGYWHH2Yh3 ww== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykcdgg5cb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 12:39:03 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 456AwPfR000815; Thu, 6 Jun 2024 12:39:02 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ygdyuasbv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 12:39:02 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 456Ccnuh51970426
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 6 Jun 2024 12:38:51 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 757B220040;
 Thu,  6 Jun 2024 12:38:49 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C37332004B;
 Thu,  6 Jun 2024 12:38:47 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.125.5]) by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  6 Jun 2024 12:38:47 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 Avnish Chouhan <avnish@linux.ibm.com>, Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v3 1/6] ieee1275/powerpc: implements fibre channel discovery
 for ofpathname
Date: Thu,  6 Jun 2024 18:07:22 +0530
Message-Id: <20240606123727.38614-2-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240606123727.38614-1-avnish@linux.ibm.com>
References: <20240606123727.38614-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 30JFVOdOBSJ9pK44Ujnp4UQXnEgiiCEc
X-Proofpoint-GUID: 30JFVOdOBSJ9pK44Ujnp4UQXnEgiiCEc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-06_01,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 mlxlogscore=999
 lowpriorityscore=0 spamscore=0 bulkscore=0 malwarescore=0 mlxscore=0
 phishscore=0 suspectscore=0 impostorscore=0 priorityscore=1501
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406060092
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

Z3J1Yi1vZnBhdGhuYW1lIGRvZXNuJ3Qgd29yayB3aXRoIGZpYnJlIGNoYW5uZWwgYmVjYXVzZSB0
aGVyZSBpcyBubwpmdW5jdGlvbiBjdXJyZW50bHkgaW1wbGVtZW50ZWQgZm9yIGl0LgpUaGlzIHBh
dGNoIGVuYWJsZXMgaXQgYnkgcHJpdmlkaW5nIGEgZnVuY3Rpb24gdGhhdCBsb29rcyBmb3IgdGhl
IHBvcnQKbmFtZSwgYnVpbGRpbmcgdGhlIGVudGlyZSBwYXRoIGZvciBPRiBkZXZpY2VzLgoKU2ln
bmVkLW9mZi1ieTogRGllZ28gRG9taW5nb3MgPGRpZWdvZG9AYnIuaWJtLmNvbT4KU2lnbmVkLW9m
Zi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29y
ZS9vc2RlcC9saW51eC9vZnBhdGguYyB8IDQ5ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDQ5IGluc2VydGlvbnMoKykKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgYi9ncnViLWNvcmUvb3NkZXAvbGlu
dXgvb2ZwYXRoLmMKaW5kZXggYTYxNTNkMzU5NTQuLjBmNWQ1NGU5ZjJkIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4
L29mcGF0aC5jCkBAIC0zNTAsNiArMzUwLDM4IEBAIG9mX3BhdGhfb2ZfaWRlKGNvbnN0IGNoYXIg
KnN5c19kZXZuYW1lIF9fYXR0cmlidXRlX18oKHVudXNlZCkpLCBjb25zdCBjaGFyICpkZXZpCiAg
IHJldHVybiByZXQ7CiB9CiAKKworc3RhdGljIHZvaWQKK29mX2ZjX3BvcnRfbmFtZSAoY29uc3Qg
Y2hhciAqcGF0aCwgY29uc3QgY2hhciAqc3VicGF0aCwgY2hhciAqcG9ydF9uYW1lKQoreworICBj
aGFyICpibmFtZSwgKmJhc2VwYXRoLCAqcDsKKyAgaW50IGZkOworCisgIGJuYW1lID0geG1hbGxv
YyAoc2l6ZW9mIChjaGFyKSAqIDE1MCk7CisgIGJhc2VwYXRoID0geG1hbGxvYyAoc3RybGVuIChw
YXRoKSk7CisKKyAgLyogR2VuZXJhdGUgdGhlIHBhdGggdG8gZ2V0IHBvcnQgbmFtZSBpbmZvcm1h
dGlvbiBmcm9tIHRoZSBkcml2ZSAqLworICBzdHJuY3B5IChiYXNlcGF0aCwgcGF0aCwgc3VicGF0
aC1wYXRoKTsKKyAgYmFzZXBhdGhbc3VicGF0aC1wYXRoIC0gMV0gPSAnXDAnOworICBwID0gZ2V0
X2Jhc2VuYW1lIChiYXNlcGF0aCk7CisgIHNucHJpbnRmIChibmFtZSwgc2l6ZW9mIChjaGFyKSAq
IDE1MCwgIiVzL2ZjX3RyYW5zcG9ydC8lcy9wb3J0X25hbWUiLCBiYXNlcGF0aCwgcCk7CisKKyAg
LyogUmVhZCB0aGUgaW5mb3JtYXRpb24gZnJvbSB0aGUgcG9ydCBuYW1lICovCisgIGZkID0gb3Bl
biAoYm5hbWUsIE9fUkRPTkxZKTsKKyAgaWYgKGZkIDwgMCkKKyAgICBncnViX3V0aWxfZXJyb3Ig
KF8oImNhbm5vdCBvcGVuIGAlcyc6ICVzIiksIGJuYW1lLCBzdHJlcnJvciAoZXJybm8pKTsKKwor
ICBpZiAocmVhZCAoZmQsIHBvcnRfbmFtZSwgc2l6ZW9mIChjaGFyKSAqMTkpIDwgMCkKKyAgICBn
cnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCByZWFkIGAlcyc6ICVzIiksIGJuYW1lLCBzdHJlcnJv
ciAoZXJybm8pKTsKKworICBzc2NhbmYgKHBvcnRfbmFtZSwgIjB4JXMiLCBwb3J0X25hbWUpOwor
CisgIGNsb3NlIChmZCk7CisKKyAgZnJlZSAoYm5hbWUpOworICBmcmVlIChiYXNlcGF0aCk7Cit9
CisKICNpZmRlZiBfX3NwYXJjX18KIHN0YXRpYyBjaGFyICoKIG9mX3BhdGhfb2ZfbnZtZShjb25z
dCBjaGFyICpzeXNfZGV2bmFtZSBfX2F0dHJpYnV0ZV9fKCh1bnVzZWQpKSwKQEAgLTU3Nyw2ICs2
MDksMTYgQEAgb2ZfcGF0aF9vZl9zY3NpKGNvbnN0IGNoYXIgKnN5c19kZXZuYW1lIF9fYXR0cmli
dXRlX18oKHVudXNlZCkpLCBjb25zdCBjaGFyICpkZXYKICAgZGlnaXRfc3RyaW5nID0gdHJhaWxp
bmdfZGlnaXRzIChkZXZpY2UpOwogICBpZiAoc3RybmNtcCAob2ZfcGF0aCwgIi92ZGV2aWNlLyIs
IHNpemVvZiAoIi92ZGV2aWNlLyIpIC0gMSkgPT0gMCkKICAgICB7CisgICAgICBpZiAoc3Ryc3Ry
IChvZl9wYXRoLCAidmZjLWNsaWVudCIpKQorICAgICAgICB7CisJICAgY2hhciAqIHBvcnRfbmFt
ZSA9IHhtYWxsb2MgKHNpemVvZiAoY2hhcikgKiAxNyk7CisJICAgb2ZfZmNfcG9ydF9uYW1lIChz
eXNmc19wYXRoLCBwLCBwb3J0X25hbWUpOworCisgICAgICAgICAgc25wcmludGYgKGRpc2ssIHNp
emVvZiAoZGlzayksICIvJXNAJXMiLCBkaXNrX25hbWUsIHBvcnRfbmFtZSk7CisJICAgZnJlZSAo
cG9ydF9uYW1lKTsKKyAgICAgICAgfQorICAgICAgZWxzZQorICAgICAgICB7CiAgICAgICB1bnNp
Z25lZCBsb25nIGlkID0gMHg4MDAwIHwgKHRndCA8PCA4KSB8IChidXMgPDwgNSkgfCBsdW47CiAg
ICAgICBpZiAoKmRpZ2l0X3N0cmluZyA9PSAnXDAnKQogCXsKQEAgLTU5MCw2ICs2MzIsMTMgQEAg
b2ZfcGF0aF9vZl9zY3NpKGNvbnN0IGNoYXIgKnN5c19kZXZuYW1lIF9fYXR0cmlidXRlX18oKHVu
dXNlZCkpLCBjb25zdCBjaGFyICpkZXYKIAkgIHNucHJpbnRmKGRpc2ssIHNpemVvZiAoZGlzayks
CiAJCSAgICIvJXNAJTA0bHgwMDAwMDAwMDAwMDA6JWMiLCBkaXNrX25hbWUsIGlkLCAnYScgKyAo
cGFydCAtIDEpKTsKIAl9CisJfQorICAgIH0gZWxzZSBpZiAoc3Ryc3RyIChvZl9wYXRoLCAiZmli
cmUtY2hhbm5lbCIpIHx8IChzdHJzdHIgKG9mX3BhdGgsICJ2ZmMtY2xpZW50IikpKXsKKyAgICAg
ICAgY2hhciAqIHBvcnRfbmFtZSA9IHhtYWxsb2MgKHNpemVvZiAoY2hhcikgKiAxNyk7CisgICAg
ICAgIG9mX2ZjX3BvcnRfbmFtZSAoc3lzZnNfcGF0aCwgcCwgcG9ydF9uYW1lKTsKKworCSBzbnBy
aW50ZiAoZGlzaywgc2l6ZW9mIChkaXNrKSwgIi8lc0AlcyIsIGRpc2tfbmFtZSwgcG9ydF9uYW1l
KTsKKwkgZnJlZSAocG9ydF9uYW1lKTsKICAgICB9CiAgIGVsc2UKICAgICB7CgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
