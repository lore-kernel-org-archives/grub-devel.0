Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73B1BEA4FBE
	for <grub-devel@archiver.kernel.org>; Mon, 23 Feb 2026 13:45:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vuWEz-0005ut-4s; Mon, 23 Feb 2026 08:44:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vuWEx-0005uf-7N
 for grub-devel@gnu.org; Mon, 23 Feb 2026 08:44:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vuWEv-0006XT-JQ
 for grub-devel@gnu.org; Mon, 23 Feb 2026 08:44:46 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61MGFJj12283044; Mon, 23 Feb 2026 13:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=ebP5ubkFEwWQBjz45
 OM9MWxLwgD7dMoI1LWTH0SX3gk=; b=UveB0lbsneyGwHsVUQObuxJAyFLTHxEIz
 pgOjZgxPtkx7HM4lHECZNVy0ZHjV7fubCvwRIxRRtjxlYiPVuzPn0hTlB2yN35Bn
 K6Oeb4KZeLcGOIoDZM9JPjbzDF/rQ5Smz8T++Xnts+0h+VaHcEI61eAA5XZH5zTV
 yEU5I4/TRLcPwjdUWE71/1kNnNmdr/Rwi0cyL0uArJ/62VXHnfHXUcYXPa01x8jZ
 jnyF0mfVNRhLo1xK1hXDi4kAz+FhX5PSNnC/6P7wgJJFU8AcI+FrsxjGWaN4cVQn
 MS9DCb/TW5l/Q7JBL3DSb1gxRf6oKbVkZlrRld6GrrpQeU1QBOGWg==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cf471qbkh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Feb 2026 13:44:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61NAoD3B002215;
 Mon, 23 Feb 2026 13:44:42 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4cfr1mvw2b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Feb 2026 13:44:42 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61NDiZKu46989594
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Feb 2026 13:44:35 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C5A7020043;
 Mon, 23 Feb 2026 13:44:35 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 966A320040;
 Mon, 23 Feb 2026 13:44:34 +0000 (GMT)
Received: from 192.168.225.11 (unknown [9.43.66.165])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 23 Feb 2026 13:44:34 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: brking@linux.ibm.com, mlewando@redhat.com,
 Avnish Chouhan <avnish@linux.ibm.com>, Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v8 1/6] ieee1275/powerpc: implements fibre channel discovery
 for ofpathname
Date: Mon, 23 Feb 2026 19:14:06 +0530
Message-ID: <20260223134411.90884-2-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260223134411.90884-1-avnish@linux.ibm.com>
References: <20260223134411.90884-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: i4itd7LrPEYce2lddIvZDnxbjUC9A_VZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjIzMDExNyBTYWx0ZWRfX+zEpd9615Gj1
 E8GT3IqfkHvf248r11ZVYrcbCwFroaDCQp7MQnuMKDgoYW691bJ0MQYv+F1itdKxhFqXXkhTv9l
 ONWWeTUGF9mEpZdBwm0m0w+7Wr++/xsLWAb8s+uT4kWODYs24CGrdDrph1DuQ7paS4CCgReVFpn
 /xxdcN3TRtCrvubF7M8X7nq1DOmsQ6bwZ5h+RHQT3hqZDSQ+Wi9HleZl03HI9lKev89vZr7fpFC
 fNYLbKe31honYiE+8WhnSyvdQl87MMjfbAnfWkqgkdE+TWpzuef7mbLVbSCWeFpOfMDdNa+Sya6
 qUHEMDKSelykwfXkeLRVxQ1taKMalgA+teMaHT57uOEyCZ8Q+ntlZJ5pTrRt3p8aNO9fKMbjLyi
 YHyR2IvGPBRFcNqzK3dfSzVwuCTlKCCqstUa7+Qg1XPiAePm4j0PhrdR0ej2J3ejmciKsNyygc3
 wFAz2chm0GJ0+hR5rng==
X-Authority-Analysis: v=2.4 cv=R7wO2NRX c=1 sm=1 tr=0 ts=699c59cb cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22 a=Mpw57Om8IfrbqaoTuvik:22
 a=GgsMoib0sEa3-_RKJdDe:22 a=VnNF1IyMAAAA:8 a=reymYiOU5MvZD4rmr0IA:9
X-Proofpoint-GUID: i4itd7LrPEYce2lddIvZDnxbjUC9A_VZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-23_03,2026-02-23_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2601150000 definitions=main-2602230117
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=1.179, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.717,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
