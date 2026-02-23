Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5290AEA4FBB
	for <grub-devel@archiver.kernel.org>; Mon, 23 Feb 2026 13:45:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vuWEr-0005ta-4H; Mon, 23 Feb 2026 08:44:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vuWEo-0005tG-M8
 for grub-devel@gnu.org; Mon, 23 Feb 2026 08:44:38 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vuWEn-0006Wd-2p
 for grub-devel@gnu.org; Mon, 23 Feb 2026 08:44:38 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61MNLrLA2731058; Mon, 23 Feb 2026 13:44:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=B0eWUxbVDaa6j7GtdPvZzZ/vtCrlek07FBY2b4SW8
 NQ=; b=CPyn9qVH7ahlXimd5P4Rr0DwafpgfODx8uPydqy0vFMNqcVODpuhb/Wzd
 77yHcKDdpV9OzyVlj8xNExE+EtaKVi4F94+1oQXU/XwwBTQAVlS/44ddQgqFRZGi
 VyUEcGpudS4ZkF0esHE8oeWD1+3HjkP5q8aRGoDzwy/Hr7nJvp4tvLffP6GCXM9o
 T4gHOLmi36ZhWJuWl0SqkMQsdE+QOOLWBwD770z/HY/Q8aHDvAJNg3OjvekcJNoR
 Z4qCxUSl7jvO2+0SfOHm8BBxX7jzdlkA/NxRJaYoal+8hoiljOtzUAf0l+ivzRMS
 FFwKRuMVFQ6GpseR4bmHcYj30BvFQ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cf4e37a86-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Feb 2026 13:44:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61NBAp28030335;
 Mon, 23 Feb 2026 13:44:33 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4cfrhk4ueq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Feb 2026 13:44:33 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61NDiSbc50004226
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Feb 2026 13:44:29 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E34D220043;
 Mon, 23 Feb 2026 13:44:28 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D3D2120040;
 Mon, 23 Feb 2026 13:44:27 +0000 (GMT)
Received: from 192.168.225.11 (unknown [9.43.66.165])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 23 Feb 2026 13:44:27 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: brking@linux.ibm.com, mlewando@redhat.com,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v8 0/6] NVMeoFC support on Grub 
Date: Mon, 23 Feb 2026 19:14:05 +0530
Message-ID: <20260223134411.90884-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=XMs9iAhE c=1 sm=1 tr=0 ts=699c59c2 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22 a=Mpw57Om8IfrbqaoTuvik:22
 a=GgsMoib0sEa3-_RKJdDe:22 a=mxUI6YlNyeLoB5m3x48A:9
X-Proofpoint-GUID: h47MWWWXHGq3hhu4WC9erNKDfir8DuNi
X-Proofpoint-ORIG-GUID: h47MWWWXHGq3hhu4WC9erNKDfir8DuNi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjIzMDExNyBTYWx0ZWRfX0x/duWqvm8mx
 Cin0mKE9JbyfRZ6P+kCUCM2ZpsFXvfC19ObgKL66bBiZQMTb1PxUNMEnjH2y0TjrQzlspA3xCiv
 3g2s6IkY1f4aF9W5VyMYZxmZLeXnzpIfMsCBeedOMrF1o3CnIa063Ifgprh8kdSMNhTg7YYfHIL
 Xnse0OwpmEmecIAKpSZdWvDIimEv5/AGX/fh+Jzl0per24wsGmwWkqZno9p8a5N/C8EtvJH6hT/
 K1DYDuuiEmEqRE5o5GTTDNfcXvSLUMQZFYs3GBP1xQ+V1tZ1GgLvqcQNzpaf14VnanrJhIAPWRC
 qNQO6DiCNTCJePnAvCqE58WVqg022bVxV+hqpzFccAVtO5PC72AgsLcKJ/8tzcZuU0R4qq5iokr
 rC/U/Z8R6DGJFKyUB3hGFcyrUjhBbbG3lLpizaZJ43BxtGSnjwF764nfN5dkvL9YnFnuIQvd1xq
 WdczwdRVKKN7XxucZBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-23_03,2026-02-23_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 clxscore=1015 adultscore=0 spamscore=0 priorityscore=1501 bulkscore=0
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
