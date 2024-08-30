Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D2D3CA0FE4
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 11:42:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk015-0008AK-CY; Fri, 30 Aug 2024 07:42:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sk011-00089x-HZ
 for grub-devel@gnu.org; Fri, 30 Aug 2024 07:42:07 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sk00z-0001Gr-Ax
 for grub-devel@gnu.org; Fri, 30 Aug 2024 07:42:07 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 47U3hkhl017461;
 Fri, 30 Aug 2024 11:42:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding; s=pp1; bh=eKmcRcwzkEQ8o1mMX4mKJ3Ru/S
 0pwhX6KLkPn1rBxpE=; b=WDdWCGECu1HlAcS2oBhV3DSzeUG5LzdVxh2IoNZbQS
 Q0eEzbcDbqzA/s2QT13FJoX5w7t7EwTn6mffApmlDhTO8MSWeNe5pbc5hRHRxta9
 ltQq3tZ4S/zzhYRShv9bVxvGiQuUbCGQWas7cY4aTdgwN4ibW+/6Mb5JW2EKfrEx
 VMaSefhhgPwrSf5djzJOZZlHNWfbyoYFYolVg/V5Vp+LLhiO2AGAJXWEH70xuhQ/
 FSiAVT7OzZJ0+X9OIQJ3IrQzW9K3iy+eyUrOhHl5YkZU/5C8ufvCIgqG1choBEZ+
 PQp26wyzUVj8ecv+jn8LsRQdJDKNDoPnbWzMGSTQmALQ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 419q8py3y9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Aug 2024 11:42:01 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 47UBg1RC002069;
 Fri, 30 Aug 2024 11:42:01 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 419q8py3y5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Aug 2024 11:42:00 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 47UBBsw0031005;
 Fri, 30 Aug 2024 11:41:59 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 417t81bj1c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Aug 2024 11:41:59 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 47UBfprW9306544
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 30 Aug 2024 11:41:51 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AA08120043;
 Fri, 30 Aug 2024 11:41:51 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DFBBC20040;
 Fri, 30 Aug 2024 11:41:49 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.112.141])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 30 Aug 2024 11:41:49 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchang@suse.com, phcoder@gmail.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v4 0/5] NVMeoFC support on Grub 
Date: Fri, 30 Aug 2024 17:10:59 +0530
Message-ID: <20240830114104.32234-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: KUHU4lBEACFzMAoDtArfwWjQSnvTH1wY
X-Proofpoint-GUID: gGAx9_uq8yl1Wh8Skky4-AAeqlEZw33j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-08-30_06,2024-08-30_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 priorityscore=1501 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1011 mlxlogscore=576 bulkscore=0 spamscore=0 mlxscore=0
 lowpriorityscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.19.0-2407110000 definitions=main-2408300087
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
