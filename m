Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20855C87FC9
	for <grub-devel@archiver.kernel.org>; Wed, 30 Jul 2025 05:35:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ugzSV-0000s5-Ek; Wed, 30 Jul 2025 01:34:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1ugzSS-0000oy-6Q
 for grub-devel@gnu.org; Wed, 30 Jul 2025 01:34:32 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1ugzSQ-0002if-Cp
 for grub-devel@gnu.org; Wed, 30 Jul 2025 01:34:31 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56TLB6NJ017151;
 Wed, 30 Jul 2025 05:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=aN2ibX1vscslHlYLGMLXsXYIpK2f9KgZJCPWkhRwj
 N0=; b=ZvyS6Z/sARWHtNzf9E5zmNTyxR+UxSrq2Ojy/X1iQHTjHg6oObtRnMmWt
 tpuuh1Uho45ssa+VOoBbv8zXU6aHdwT+imoSQMuS7HIY34z8dgigsxur7eXAymeZ
 SIIc9568bd7T+IWerK5rYmMH7X6Rc1KRO+mNGXLH9c4iBL8R0j2xQSQh4V9JsH+u
 XVbOoP7560Fy2Nf/z3sobw6fkNAmZ7vKyrDhCUaXyhd8/7vItp9y8lv6P7RFRkyC
 vZ36In4+IKgvkXsxVxbsgiL1brsQHDPPnZ9ysuh1lvqZnKPkAAjEEXq80oL1xUku
 /szETcsNNZ0gFM7vHSwx3eu5Bv9zA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4864k7uafb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Jul 2025 05:34:27 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56U1IxxT018301;
 Wed, 30 Jul 2025 05:34:26 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 485abp60dj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Jul 2025 05:34:26 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56U5YKdH57410000
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Jul 2025 05:34:20 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ED5CC2004B;
 Wed, 30 Jul 2025 05:34:19 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 92DB020040;
 Wed, 30 Jul 2025 05:34:18 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.109.249.65])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 30 Jul 2025 05:34:18 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchang@suse.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v6 0/6] NVMeoFC support on Grub 
Date: Wed, 30 Jul 2025 11:03:59 +0530
Message-ID: <20250730053405.41417-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: CtDEvxXsnq2PydBltmPpbORlo5Kb4RPL
X-Proofpoint-GUID: CtDEvxXsnq2PydBltmPpbORlo5Kb4RPL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzMwMDAzNSBTYWx0ZWRfX+4T0YB4ivwLv
 24fHZcKJFWlfFcC3GpiasPJHgP9G4471VdoQjSAET+QX/GuLPc9Hvr/LwPUsb4nNrC2JYrmPn+k
 XFyPcRkXg6nPjo9gMi5C9Fuoq7cvMevJTgVfJD0oiolIPT+Ojmsc2hlyJdITtkmpTa0Of3EGvlI
 7USfQ/rnMxhyYDHdP5QwD9dednORldYGZBlyEX/p+HdKgByJqTWKER3ZcRCJbJka/zsSABMwwtV
 aUgEZSkeAQPqjjE8lvVvZg89gHbq08qQle2aGO3HDtFOmLcL5wZ/2o1AR3hAgdDQgNnHSdJm9RQ
 V/tvneTO6iFe2pq+BS21snYaGifHT5ed7NMbOIvh96WF7uBPZ5J1twPTJxLvAcHe7V0recs7oFt
 oqM9wy8p27TiRABzoagJvYsMQltwZaxn5L61PQF5H8WDxtvwPHYt467KCtUsnz2jgr5ZUyUE
X-Authority-Analysis: v=2.4 cv=ZoDtK87G c=1 sm=1 tr=0 ts=6889aee3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=Wb1JkmetP80A:10 a=mxUI6YlNyeLoB5m3x48A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-30_02,2025-07-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 mlxscore=0 clxscore=1011
 adultscore=0 impostorscore=0 mlxlogscore=750 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507300035
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IG9mIE5WTWVvRkMgYW5kIE5WTWUgTXVsdGlw
YXRoIHNwbGl0dGVyIG9uIGdydWIuIEl0IGNvbnNpc3RzIG9mIHNpeApwYXRjaGVzLgoKUGF0Y2gg
MS82ICgwMDAxLWllZWUxMjc1LXBvd2VycGMtaW1wbGVtZW50cy1maWJyZS1jaGFubmVsLWRpc2Nv
dmVyeS0ucGF0Y2gpOgpncnViLW9mcGF0aG5hbWUgZG9lc24ndCB3b3JrIHdpdGggZmlicmUgY2hh
bm5lbCBiZWNhdXNlIHRoZXJlIGlzIG5vCmZ1bmN0aW9uIGN1cnJlbnRseSBpbXBsZW1lbnRlZCBm
b3IgaXQuClRoaXMgcGF0Y2ggZW5hYmxlcyBpdCBieSBwcml2aWRpbmcgYSBmdW5jdGlvbiB0aGF0
IGxvb2tzIGZvciB0aGUgcG9ydApuYW1lLCBidWlsZGluZyB0aGUgZW50aXJlIHBhdGggZm9yIE9G
IGRldmljZXMuCgpQYXRjaCAyLzYoMDAwMi1pZWVlMTI3NS1pbXBsZW1lbnQtRkNQLW1ldGhvZHMt
Zm9yLVdXUE4tYW5kLUxVTnMucGF0Y2gpOgpUaGlzIHBhdGNoIGVuYWJsZXMgdGhlIGZjcC10YXJn
ZXRzIGFuZCBmY3AtbHVucyBtZXRob2RzIHdoaWNoIGFyZQpyZXNwb25zaWJsZSB0byBnZXQgV1dQ
TnMgYW5kIExVTnMgZm9yIGZpYnJlIGNoYW5uZWwgZGV2aWNlcy4KVGhvc2UgbWV0aG9kcyBhcmUg
c3BlY2lhbGx5IG5lY2Vzc2FyeSBpZiB0aGUgYm9vdCBkaXJlY3RvcnkgYW5kIGdydWIKaW5zdGFs
bGF0aW9uIGFyZSBpbiBkaWZmZXJlbnQgRkNQIGRpc2tzLCBhbGxvd2luZyB0aGUgZGV2X2l0ZXJh
dGUoKQp0byBmaW5kIHRoZSBXV1BOcyBhbmQgTFVOcyB3aGVuIGNhbGxlZCBieSBzZWFyY2hmcy51
dWlkIHRvb2wuCgpQYXRjaCAzLzYoMDAwMy1jaGFuZ2UtcGFydGl0aW9uLXBhcnNlci5wYXRjaCk6
ClVzdWFsbHkgZ3J1YiB3aWxsIHBhcnNlIHRoZSBQRlcgYXJndW1lbnRzIGJ5IHNlYXJjaGluZyBm
b3IgdGhlIGZpcnN0IG9jY3VyZW5jZSBvZiB0aGUgY2hhcmFjdGVyICc6Jy4KSG93ZXZlciwgd2Ug
Y2FuIGhhdmUgdGhpcyBjaGFyIG1vcmUgdGhhbiBvbmNlIG9uIE5RTi4KVGhpcyBwYXRjaCBjaGFu
Z2VzIHRoZSBsb2dpYyB0byBmaW5kIHRoZSBsYXN0IG9jY3VyZW5jZSBvZiB0aGlzIGNoYXIgc28g
d2UgY2FuIGdldCB0aGUgcHJvcGVyIHZhbHVlcwpmb3IgTlZNZW9GQwoKUGF0Y2ggNC82KDAwMDQt
aWVlZTEyNzUtYWRkLXN1cHBvcnQtZm9yLU5WTWVvRkMucGF0Y2gpOgpUaGlzIHBhdGNoIGltcGxl
bWVudHMgdGhlIGZ1bmN0aW9ucyB0byBzY2FuIGFuZCBkaXNjb3Zlcnkgb2YgTlZNZW9GQy4KClBh
dGNoIDUvNigwMDA1LWllZWUxMjc1LW9mcGF0aC1lbmFibGUtTlZNZW9GLWxvZ2ljYWwtZGV2aWNl
LXRyYW5zbGEucGF0Y2gpOgpUaGlzIHBhdGNoIGFkZCBjb2RlIHRvIGVuYWJsZSB0aGUgdHJhbnNs
YXRpb24gb2YgbG9naWNhbCBkZXZpY2VzIHRvIHRoZSBvZiBOVk1lb0ZDIHBhdGhzLgoKUGF0Y2gg
Ni82KDAwMDYtaWVlZTEyNzUtc3VwcG9ydC1hZGRlZC1mb3ItbXVsdGlwbGUtbnZtZS1ib290cGF0
aHMucGF0Y2gpClRoaXMgcGF0Y2ggc2V0cyBtdXBsdGlwbGUgTlZNZSBib290LWRldmljZXMgZm9y
IG1vcmUgcm9idXN0IGJvb3QuClNjZW5hcmlvIHdoZXJlIE5WTWUgbXVsdGlwYXRocyBhcmUgYXZh
aWxhYmxlLCBhbGwgdGhlIGF2YWlsYWJsZSBib290cGF0aHMgKE1heCA1KQp3aWxsIGJlIGFkZGVk
IGFzIHRoZSBib290LWRldmljZS4KCkF2bmlzaCBDaG91aGFuICg1KToKICBpZWVlMTI3NTogaW1w
bGVtZW50IEZDUCBtZXRob2RzIGZvciBXV1BOIGFuZCBMVU5zCiAgaWVlZTEyNzU6IGNoYW5nZSB0
aGUgbG9naWMgb2YgaWVlZTEyNzVfZ2V0X2RldmFyZ3MoKQogIGllZWUxMjc1OiBhZGQgc3VwcG9y
dCBmb3IgTlZNZW9GQwogIGllZWUxMjc1OiBvZnBhdGggZW5hYmxlIE5WTWVvRiBsb2dpY2FsIGRl
dmljZSB0cmFuc2xhdGUKICBpZWVlMTI3NTogc3VwcG9ydCBhZGRlZCBmb3IgbXVsdGlwbGUgbnZt
ZSBib290cGF0aHMKCkRpZWdvIERvbWluZ29zICgxKToKICBpZWVlMTI3NS9wb3dlcnBjOiBpbXBs
ZW1lbnRzIGZpYnJlIGNoYW5uZWwgZGlzY292ZXJ5IGZvciBvZnBhdGhuYW1lCgogZ3J1Yi1jb3Jl
L2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncu
YyAKIGdydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwogZ3J1Yi1jb3JlL29zZGVwL3VuaXgv
cGxhdGZvcm0uYyAgIAogaW5jbHVkZS9ncnViL3V0aWwvb2ZwYXRoLmgKIGluY2x1ZGUvZ3J1Yi91
dGlsL2luc3RhbGwuaCAgICAgICAKIDYgZmlsZXMgY2hhbmdlZAoKLS0gCjIuMzEuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
