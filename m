Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DBCDCCFA13
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 14:58:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vITLe-0003TS-Dh; Mon, 10 Nov 2025 09:58:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITLZ-0003KV-Ue
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:58:22 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITLY-0001E8-Eu
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:58:21 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AA9j5Fr016918;
 Mon, 10 Nov 2025 14:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=jVS5CaB3+51K1ESeZ2q6JU0KzYO7DkbBVilLm7zxK
 0U=; b=iUWPdXpHbDiYUh850EDh5H8ey0qx5E+Pf2JYhOPndmiG7AP5Hx625nRj+
 n0nb/ZNKJV0/LxQDsBukudUMb5YmTVRbHlVF2aYgiVl+bqfoXLPK00twxpsKkYv2
 dUx8tDp7Og9TnGV9/z83XBCUyvhyUkWcotI5K5LnbD0O+ZDTaw9S9d2QWFgSzu51
 vR/xwKHJ2sQTITtEti/ZPdlBZ43lrUGvJJp4NhLelyvT311Cp3tN+88S8CmR3w4x
 7vguGw0jkPmiM6YuaIoJU5VVjUeUCUSkynDpPMVjOQUPOTADS8bv2pOWCgsRwhkX
 17Yo5THA1LoDXQIGsWgZIki+ndJXA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wk80qee-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:58:17 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAD1gZu011738;
 Mon, 10 Nov 2025 14:58:16 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4aajw15tyv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:58:16 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AAEwC7F42926442
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 14:58:12 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 832F920043;
 Mon, 10 Nov 2025 14:58:12 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7477220040;
 Mon, 10 Nov 2025 14:58:11 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.108.22])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 10 Nov 2025 14:58:11 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 0/4] Adding missing grub_strdup()/strdup() failure checks 
Date: Mon, 10 Nov 2025 20:27:18 +0530
Message-ID: <20251110145722.55123-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDAyMiBTYWx0ZWRfX/b/7jSDC05yV
 7ekva/bLVgpDvDlOoYutIZAHGgUWDHhS+qmWY2g9N1pd+fwH0RTWdgtjJuSOh//aYApHtYEJ7zy
 AeYIrb+L7GRjkI1QyYWcErlWZHo7hwV1Puqcq8untcgKS3uOolTeY4DaHHwVFLCb6qBMP3Ib64y
 SDAOZiWoUIYejXL5fsgX9lQj9Ko/OstzTn2nwk2LFfzASETVZUDn6hFUlr/arBf0EDMMlC/ko/B
 3QLk8zf2Kp3I5ApvaEHuKWOYpD2qlinHBhyd45NfpRRbxoUzKu/A551zFzBN3G+Ww+4sxRifHIS
 5j3brcUAPaT3L73MO1cBZxEFRYKIztHAxEBfvNS8L9cZ4MhXLsbB6yfv8buc8xo59PdYZPqZvo2
 RwUwXiuPQJMxzXCDvAA8xWcGAwBZqw==
X-Authority-Analysis: v=2.4 cv=ZK3aWH7b c=1 sm=1 tr=0 ts=6911fd89 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=oCTrQ92uaFEqJqce8ScA:9
X-Proofpoint-ORIG-GUID: 20IiaWWwW18iQkIO35XOg73nVekVOHF7
X-Proofpoint-GUID: 20IiaWWwW18iQkIO35XOg73nVekVOHF7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511080022
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBhIGZhaWx1cmUgY2hlY2sgYWZ0ZXIgY2FsbGluZyBncnVi
X3N0cmR1cCgpL3N0cmR1cC4KTWlzc2luZyBhIGZhaWx1cmUgY2hlY2sgYWZ0ZXIgY2FsbGluZyBn
cnViX3N0cmR1cCgpIGNhbiBsZWFkIHRvIHVuZGVmaW5lZApiZWhhdmlvci4gSWYgaXQgZmFpbHMg
YW5kIHJldHVybnMgTlVMTCwgc3Vic2VxdWVudCBkZXJlZmVyZW5jaW5nCm9yIHdyaXRpbmcgdG8g
dGhlIHBvaW50ZXIgd2lsbCBsaWtlbHkgcmVzdWx0IGluIGEgcnVudGltZSBlcnJvciBzdWNoIGFz
CmEgc2VnbWVudGF0aW9uIGZhdWx0LgoKUGF0Y2ggMS80ICgwMDAxLWllZWUxMjc1LW9wZW5mdy1h
ZGQtbWlzc2luZy1ncnViX3N0cmR1cC1mYWlsdXJlLWNoZWMucGF0Y2gpClBhdGNoIDIvNCAoMDAw
Mi1zY3JpcHQtZXhlY3V0ZS1hZGQtbWlzc2luZy1ncnViX3N0cmR1cC1mYWlsdXJlLWNoZWNrLnBh
dGNoKQpQYXRjaCAzLzQgKDAwMDMta2Vybi1taXBzLWFyYy1hZGQtbWlzc2luZy1ncnViX3N0cmR1
cC1mYWlsdXJlLWNoZWNrLnBhdGNoKQpQYXRjaCA0LzQgKDAwMDQtb3NkZXAtbGludXgtZ2V0cm9v
dC1hZGQtbWlzc2luZy1zdHJkdXAtZmFpbHVyZS1jaGVjay5wYXRjaCkgCgpBdm5pc2ggQ2hvdWhh
biAoNCk6CiBpZWVlMTI3NS9vcGVuZnc6IGFkZCBtaXNzaW5nIGdydWJfc3RyZHVwIGZhaWx1cmUg
Y2hlY2tzCiBzY3JpcHQvZXhlY3V0ZTogYWRkIG1pc3NpbmcgZ3J1Yl9zdHJkdXAgZmFpbHVyZSBj
aGVjawoga2Vybi9taXBzL2FyYzogYWRkIG1pc3NpbmcgZ3J1Yl9zdHJkdXAgZmFpbHVyZSBjaGVj
awogb3NkZXAvbGludXgvZ2V0cm9vdDogYWRkIG1pc3Npbmcgc3RyZHVwIGZhaWx1cmUgY2hlY2tz
CiAKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jIHwgMTcgKysrKysrKysrKysrKyst
LS0KIGdydWItY29yZS9zY3JpcHQvZXhlY3V0ZS5jICAgICAgIHwgMyArKysKIGdydWItY29yZS9r
ZXJuL21pcHMvYXJjL2luaXQuYyAgIHwgMyArKysKIGdydWItY29yZS9vc2RlcC9saW51eC9nZXRy
b290LmMgIHwgMTAgKysrKysrKysrKwogNCBmaWxlcyBjaGFuZ2VkCgotLSAKMi40Ny4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
