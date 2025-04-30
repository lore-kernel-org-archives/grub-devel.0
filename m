Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2B8EFC369D9
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 06:04:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uA0Xr-0001XR-4T; Wed, 30 Apr 2025 02:03:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uA0Xm-0001Wy-SD
 for grub-devel@gnu.org; Wed, 30 Apr 2025 02:03:44 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uA0Xl-0001kQ-25
 for grub-devel@gnu.org; Wed, 30 Apr 2025 02:03:42 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 53TLbTO5030645;
 Wed, 30 Apr 2025 06:03:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=eKmcRcwzkEQ8o1mMX4mKJ3Ru/S0pwhX6KLkPn1rBx
 pE=; b=cr+LiKh0V2XrDjDShv1Y9f6xypGyjSqmb+ALSLbUbZWQQcBuexDEaESQl
 k7iiggQE5jzkr7OeWusy0Kpe/PlxDrwg2HlnLmI5CoXC3rlRh2iMCVjxW6s4dH6l
 ItNmujsHOpFElR1rWVSjbeZOyX/jy9C3N5cW/fFzha83ryr2BB7b9zFuP9gtNuvp
 TKNJUuE1fPkHTEX328bfJtkCYtWeRHTnlyUy6uBtDcI46Bid8jF0l0Jwyut5fJYJ
 7tpN6LUIkEyhuEDwhIMQBX7ttL67Nfnu864RtKIV16W7j/mCknyy82lZI6Z1fz7c
 J1WFwFAFhqvo9fLW5BSDjHcZ3l10g==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 46b6un9d6c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Apr 2025 06:03:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 53U261fE000717;
 Wed, 30 Apr 2025 06:03:35 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 469atpemhw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Apr 2025 06:03:35 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 53U63S7x43123096
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Apr 2025 06:03:28 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ABE252008A;
 Wed, 30 Apr 2025 06:03:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7EF1F2006C;
 Wed, 30 Apr 2025 06:03:25 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.61.244.175])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 30 Apr 2025 06:03:25 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mamatha4@linux.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v5 0/5] NVMeoFC support on Grub 
Date: Wed, 30 Apr 2025 11:32:32 +0530
Message-ID: <20250430060237.10984-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNDMwMDAzNyBTYWx0ZWRfX08akKNHxgEc2
 V/fIIqnG8lULYH411Tc5D+pL3M+J1EPOdse8fyo9R03oF+8tVW6OLR7Txree4+ftIUD3OPunRef
 EZHLRRPtGBYx+I8oIQ+TAkDPGwXez30PnZR+/wqp6BSOcvIaVA8N0wMP3hcOE7oZdBAAGql1zY1
 h6ibBCs3eqM2YchuqyL8SjGb+9ydaWnLo6jVWVstkaQ9ODDQsbJXAYZY25HXNwqlKHzSup3R7TK
 QSTkJTlCpVS+Zo9Yr4x9TAfUOZIRqH8YUTGW7YNP7Co8+TYPetT6wBzBAZb48J9trs9BjMKNrrM
 Bg86q9iplXqbw/hP2i6h/DTRTYJ16cc7ulveDWspTxvK0NEaJQDwNyW+/1s7AcRf2EF55EnDiHF
 cXt+vxhJUPIcDQZBINdaYM0DyQvdEUnipQJNdIAz2b/1uKDpkZ1YhX7JaKUzaHr6y7szlxTS
X-Proofpoint-GUID: GPuiiKRUwMqkQ0oNPSX6TWz7exVXuTED
X-Authority-Analysis: v=2.4 cv=Aq3u3P9P c=1 sm=1 tr=0 ts=6811bd38 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=XR8D0OoHHMoA:10 a=s5Bnh4RL8_og2C70Ov0A:9
X-Proofpoint-ORIG-GUID: GPuiiKRUwMqkQ0oNPSX6TWz7exVXuTED
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-04-30_01,2025-04-24_02,2025-02-21_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0
 mlxscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 malwarescore=0 mlxlogscore=615 priorityscore=1501 suspectscore=0
 phishscore=0 classifier=spam authscore=0 authtc=n/a authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2504070000
 definitions=main-2504300037
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IG9mIE5WTWVvRkMgb24gZ3J1Yi4gSXQgY29u
c2lzdHMgb2YgZml2ZQpwYXRjaGVzLgoKUGF0Y2ggMS81ICgwMDAxLWllZWUxMjc1LXBvd2VycGMt
aW1wbGVtZW50cy1maWJyZS1jaGFubmVsLWRpc2NvdmVyeS0ucGF0Y2gpOgpncnViLW9mcGF0aG5h
bWUgZG9lc24ndCB3b3JrIHdpdGggZmlicmUgY2hhbm5lbCBiZWNhdXNlIHRoZXJlIGlzIG5vCmZ1
bmN0aW9uIGN1cnJlbnRseSBpbXBsZW1lbnRlZCBmb3IgaXQuClRoaXMgcGF0Y2ggZW5hYmxlcyBp
dCBieSBwcml2aWRpbmcgYSBmdW5jdGlvbiB0aGF0IGxvb2tzIGZvciB0aGUgcG9ydApuYW1lLCBi
dWlsZGluZyB0aGUgZW50aXJlIHBhdGggZm9yIE9GIGRldmljZXMuCgpQYXRjaCAyLzUoMDAwMi1p
ZWVlMTI3NS1pbXBsZW1lbnQtRkNQLW1ldGhvZHMtZm9yLVdXUE4tYW5kLUxVTnMucGF0Y2gpOgpU
aGlzIHBhdGNoIGVuYWJsZXMgdGhlIGZjcC10YXJnZXRzIGFuZCBmY3AtbHVucyBtZXRob2RzIHdo
aWNoIGFyZQpyZXNwb25zaWJsZSB0byBnZXQgV1dQTnMgYW5kIExVTnMgZm9yIGZpYnJlIGNoYW5u
ZWwgZGV2aWNlcy4KVGhvc2UgbWV0aG9kcyBhcmUgc3BlY2lhbGx5IG5lY2Vzc2FyeSBpZiB0aGUg
Ym9vdCBkaXJlY3RvcnkgYW5kIGdydWIKaW5zdGFsbGF0aW9uIGFyZSBpbiBkaWZmZXJlbnQgRkNQ
IGRpc2tzLCBhbGxvd2luZyB0aGUgZGV2X2l0ZXJhdGUoKQp0byBmaW5kIHRoZSBXV1BOcyBhbmQg
TFVOcyB3aGVuIGNhbGxlZCBieSBzZWFyY2hmcy51dWlkIHRvb2wuCgpQYXRjaCAzLzUoMDAwMy1j
aGFuZ2UtcGFydGl0aW9uLXBhcnNlci5wYXRjaCk6ClVzdWFsbHkgZ3J1YiB3aWxsIHBhcnNlIHRo
ZSBQRlcgYXJndW1lbnRzIGJ5IHNlYXJjaGluZyBmb3IgdGhlIGZpcnN0IG9jY3VyZW5jZSBvZiB0
aGUgY2hhcmFjdGVyICc6Jy4KSG93ZXZlciwgd2UgY2FuIGhhdmUgdGhpcyBjaGFyIG1vcmUgdGhh
biBvbmNlIG9uIE5RTi4KVGhpcyBwYXRjaCBjaGFuZ2VzIHRoZSBsb2dpYyB0byBmaW5kIHRoZSBs
YXN0IG9jY3VyZW5jZSBvZiB0aGlzIGNoYXIgc28gd2UgY2FuIGdldCB0aGUgcHJvcGVyIHZhbHVl
cwpmb3IgTlZNZW9GQwoKUGF0Y2ggNC81KDAwMDQtaWVlZTEyNzUtYWRkLXN1cHBvcnQtZm9yLU5W
TWVvRkMucGF0Y2gpOgpUaGlzIHBhdGNoIGltcGxlbWVudHMgdGhlIGZ1bmN0aW9ucyB0byBzY2Fu
IGFuZCBkaXNjb3Zlcnkgb2YgTlZNZW9GQy4KClBhdGNoIDUvNSgwMDA1LWllZWUxMjc1LW9mcGF0
aC1lbmFibGUtTlZNZW9GLWxvZ2ljYWwtZGV2aWNlLXRyYW5zbGEucGF0Y2gpOgpUaGlzIHBhdGNo
IGFkZCBjb2RlIHRvIGVuYWJsZSB0aGUgdHJhbnNsYXRpb24gb2YgbG9naWNhbCBkZXZpY2VzIHRv
IHRoZSBvZiBOVk1lb0ZDIHBhdGhzLgoKQXZuaXNoIENob3VoYW4gKDQpOgogIGllZWUxMjc1OiBp
bXBsZW1lbnQgRkNQIG1ldGhvZHMgZm9yIFdXUE4gYW5kIExVTnMKICBpZWVlMTI3NTogY2hhbmdl
IHRoZSBsb2dpYyBvZiBpZWVlMTI3NV9nZXRfZGV2YXJncygpCiAgaWVlZTEyNzU6IGFkZCBzdXBw
b3J0IGZvciBOVk1lb0ZDCiAgaWVlZTEyNzU6IG9mcGF0aCBlbmFibGUgTlZNZW9GIGxvZ2ljYWwg
ZGV2aWNlIHRyYW5zbGF0ZQoKRGllZ28gRG9taW5nb3MgKDEpOgogIGllZWUxMjc1L3Bvd2VycGM6
IGltcGxlbWVudHMgZmlicmUgY2hhbm5lbCBkaXNjb3ZlcnkgZm9yIG9mcGF0aG5hbWUKCiBncnVi
LWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyAKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L29w
ZW5mdy5jIAogZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jICAgCiBpbmNsdWRlL2dydWIv
dXRpbC9vZnBhdGguaCAgICAgICAKIDQgZmlsZXMgY2hhbmdlZAoKLS0gCjIuMzEuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
