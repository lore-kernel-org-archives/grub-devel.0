Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B5DEC55AB9
	for <grub-devel@archiver.kernel.org>; Fri, 20 Feb 2026 12:59:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vtQ6R-0007wR-DO; Fri, 20 Feb 2026 07:59:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vtQ6I-0007w4-IT
 for grub-devel@gnu.org; Fri, 20 Feb 2026 07:59:19 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vtQ6G-0007Xy-Vn
 for grub-devel@gnu.org; Fri, 20 Feb 2026 07:59:18 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61JL0elR1369639; Fri, 20 Feb 2026 12:59:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=B0eWUxbVDaa6j7GtdPvZzZ/vtCrlek07FBY2b4SW8
 NQ=; b=fh78BSZcb8XSpTF5AAhaEmIbNaz0OMrtpV+aNGvz5Gg7ETtcze79fAtZ8
 Ft1g4DVQCc1HWkNy2V15cGY312G3RGLnDavxBbjgzDBLfX/v6gsaJDXlU/mKIT/T
 gat3G2laQV2W9mbYu3+YF/sg7okjYDIixPMTxjPZPOxlv2zOE3VkTDvLYeAs2cIe
 HcKIHQLRUxcuOeH6thZRbM7Snzh5tHjtYHN93cQgupAODF+6OycNHyyg6AnspVdg
 dCon8oMtYr6Jvejhty49A/39t6AtxMOxyLBaWfK2ppivR5uIAzxgb2Zw39pBx4Vn
 XR5/sOTZF7ALATpCwYNjO7QLNJHmg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cajcjsmfr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 20 Feb 2026 12:59:13 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61K9gEGn024344;
 Fri, 20 Feb 2026 12:59:12 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ccb45gf63-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 20 Feb 2026 12:59:12 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61KCx8xP22151868
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Feb 2026 12:59:08 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CB05F20043;
 Fri, 20 Feb 2026 12:59:08 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 93FBF20040;
 Fri, 20 Feb 2026 12:59:07 +0000 (GMT)
Received: from 192.168.225.10 (unknown [9.43.103.89])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 20 Feb 2026 12:59:07 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, mlewando@redhat.com,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v7 0/6] NVMeoFC support on Grub 
Date: Fri, 20 Feb 2026 18:28:22 +0530
Message-ID: <20260220125828.62283-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: gb5_K57xMs5SLPVKlNB7R5CX_-qECdoX
X-Authority-Analysis: v=2.4 cv=Md9hep/f c=1 sm=1 tr=0 ts=69985aa1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22 a=Mpw57Om8IfrbqaoTuvik:22
 a=GgsMoib0sEa3-_RKJdDe:22 a=mxUI6YlNyeLoB5m3x48A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjIwMDExMCBTYWx0ZWRfX6Xfgq3FxJvpq
 X2116Z2fvQZsPg4yL9MCAtXH4NjZJiFpvYO2T4cNpHHGTDYwDR8LwiJOh/Ga+DibX0Ak5/kSoPn
 j7ZQQ8O6z1OwHHFskShaQae84Gv3OzJbqE5WcljHnM5wyoHSpU+FgsA2six67D9sAZWbIR4eo/D
 xZSg6jFQWJ8I9+ny8qzlNzx+q9Bk5q1TIucaYX3Bk1/u1KIPKDwj4v1dVlPccK9+K6Kv62evi+7
 d/XCa+h3s9G5Yn5KcBs6kIfA9RE563WDK/2h7H2v3IpHL4/0t4q2/zhcHb0i6Wu74DEiBg9ljs1
 9xqDpHvY095rdOXbZQ2zrOT14uvSrrHFagEADPx/62oU14VUPL8LfR+NkI3YBytAMsdKZwN5PQR
 lLUoHMzfil+4mzqkbbfSZt0Ma6Ve14/4h3TggI1ZdnV0rPapBOZ4bljJAeIZpHujdw2W+QSV5jm
 PGNjI73BAtDybZ+iMvA==
X-Proofpoint-GUID: gb5_K57xMs5SLPVKlNB7R5CX_-qECdoX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-20_01,2026-02-20_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2601150000 definitions=main-2602200110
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
dGlsL2luc3RhbGwuaCAgICAgICAKIDYgZmlsZXMgY2hhbmdlZAoKLS0gCjIuNTAuMSAoQXBwbGUg
R2l0LTE1NSkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
