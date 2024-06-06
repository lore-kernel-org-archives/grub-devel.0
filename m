Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2A62C27C54
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 12:38:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFCNi-0007Iv-38; Thu, 06 Jun 2024 08:38:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sFCNg-0007H0-1T
 for grub-devel@gnu.org; Thu, 06 Jun 2024 08:38:12 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sFCNd-0001va-U1
 for grub-devel@gnu.org; Thu, 06 Jun 2024 08:38:11 -0400
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 456CCAWg024543; Thu, 6 Jun 2024 12:38:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc :
 content-transfer-encoding : date : from : message-id : mime-version :
 subject : to; s=pp1; bh=ccX/2u8vhC6pyUy5QJGOTxJsmWn28tfN8obRMWXzCxo=;
 b=c2QOm/57nic3hVa8PJfS9tbDBmJFXI4jBWHpCYe0fAsYH09EZO7DhoZAinWGZv1kau3j
 GwSVS9PvLB0a4TqAJ+13xNDwxjcR7VNPozouTeE9z7Mgl1bAnRzqU1FyEcDu85QxTTBQ
 IbsO7iXKx1oEJVLyH0FEIsAjbao62qe3VE80ZyyjXKIZjQW7VDaYixof6fwN5q7XF3MM
 Ar9gLJ8s+RhTxjboFwIpo4v7abA/2Oc/V8qNO1A6aIXJeH86ocOmzdXEp7u5tyNRVu8N
 0Iao1fOsfvM56ruqoe+bBbnkEanX/ytoMxckxx8HLyApGFUhCOERpZJqUfo2q3x5aBJP HA== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykcwj02ud-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 12:38:05 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 456Ae51N026509; Thu, 6 Jun 2024 12:38:04 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3yggp3a1nu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 12:38:04 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 456CbsaV30868118
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 6 Jun 2024 12:37:57 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DC8F920040;
 Thu,  6 Jun 2024 12:37:54 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 52E6420043;
 Thu,  6 Jun 2024 12:37:53 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.125.5]) by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  6 Jun 2024 12:37:53 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v3 0/6] NVMeoFC support on Grub 
Date: Thu,  6 Jun 2024 18:07:21 +0530
Message-Id: <20240606123727.38614-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: IS_rFGBm5TYrMy35G-HzVaMCf9GPfkqj
X-Proofpoint-ORIG-GUID: IS_rFGBm5TYrMy35G-HzVaMCf9GPfkqj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-06_01,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015
 priorityscore=1501 mlxscore=0 impostorscore=0 mlxlogscore=654 spamscore=0
 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406060092
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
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

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IG9mIE5WTWVvRkMgb24gZ3J1Yi4gSXQgY29u
c2lzdHMgb2Ygc2l4CnBhdGNoZXMuCgpQYXRjaCAxLzYgKDAwMDEtaWVlZTEyNzUtcG93ZXJwYy1p
bXBsZW1lbnRzLWZpYnJlLWNoYW5uZWwtZGlzY292ZXJ5LS5wYXRjaCk6CmdydWItb2ZwYXRobmFt
ZSBkb2Vzbid0IHdvcmsgd2l0aCBmaWJyZSBjaGFubmVsIGJlY2F1c2UgdGhlcmUgaXMgbm8KZnVu
Y3Rpb24gY3VycmVudGx5IGltcGxlbWVudGVkIGZvciBpdC4KVGhpcyBwYXRjaCBlbmFibGVzIGl0
IGJ5IHByaXZpZGluZyBhIGZ1bmN0aW9uIHRoYXQgbG9va3MgZm9yIHRoZSBwb3J0Cm5hbWUsIGJ1
aWxkaW5nIHRoZSBlbnRpcmUgcGF0aCBmb3IgT0YgZGV2aWNlcy4KClBhdGNoIDIvNigwMDAyLWll
ZWUxMjc1LXBvd2VycGMtZW5hYmxlcy1kZXZpY2UtbWFwcGVyLWRpc2NvdmVyeS5wYXRjaCk6ClRo
aXMgcGF0Y2ggZW5hYmxlcyB0aGUgZGV2aWNlIG1hcHBlciBkaXNjb3Zlcnkgb24gb2ZwYXRoLmMu
IEN1cnJlbnRseSwKd2hlbiB3ZSBhcmUgZGVhbGluZyB3aXRoIGEgZGV2aWNlIGxpa2UgL2Rldi9k
bS0qIHRoZSBvZnBhdGggcmV0dXJucyBudWxsCnNpbmNlIHRoZXJlIGlzIG5vIGZ1bmN0aW9uIGlt
cGxlbWVudGVkIHRvIGhhbmRsZSB0aGlzIGNhc2UuClRoaXMgcGF0Y2ggaW1wbGVtZW50cyBhIGZ1
bmN0aW9uIHRoYXQgd2lsbCBsb29rIGludG8gL3N5cy9ibG9jay9kbS0qCmRldmljZXMgYW5kIHNl
YXJjaCByZWN1cnNpdmVseSBpbnNpZGUgc2xhdmVzIGRpcmVjdG9yeSB0byBmaW5kIHRoZSByb290
CmRpc2suCgpQYXRjaCAzLzYoMDAwMy1pZWVlMTI3NS1pbXBsZW1lbnQtRkNQLW1ldGhvZHMtZm9y
LVdXUE4tYW5kLUxVTnMucGF0Y2gpOgpUaGlzIHBhdGNoIGVuYWJsZXMgdGhlIGZjcC10YXJnZXRz
IGFuZCBmY3AtbHVucyBtZXRob2RzIHdoaWNoIGFyZQpyZXNwb25zaWJsZSB0byBnZXQgV1dQTnMg
YW5kIExVTnMgZm9yIGZpYnJlIGNoYW5uZWwgZGV2aWNlcy4KVGhvc2UgbWV0aG9kcyBhcmUgc3Bl
Y2lhbGx5IG5lY2Vzc2FyeSBpZiB0aGUgYm9vdCBkaXJlY3RvcnkgYW5kIGdydWIKaW5zdGFsbGF0
aW9uIGFyZSBpbiBkaWZmZXJlbnQgRkNQIGRpc2tzLCBhbGxvd2luZyB0aGUgZGV2X2l0ZXJhdGUo
KQp0byBmaW5kIHRoZSBXV1BOcyBhbmQgTFVOcyB3aGVuIGNhbGxlZCBieSBzZWFyY2hmcy51dWlk
IHRvb2wuCgpQYXRjaCA0LzYoMDAwNC1jaGFuZ2UtcGFydGl0aW9uLXBhcnNlci5wYXRjaCk6ClVz
dWFsbHkgZ3J1YiB3aWxsIHBhcnNlIHRoZSBQRlcgYXJndW1lbnRzIGJ5IHNlYXJjaGluZyBmb3Ig
dGhlIGZpcnN0IG9jY3VyZW5jZSBvZiB0aGUgY2hhcmFjdGVyICc6Jy4KSG93ZXZlciwgd2UgY2Fu
IGhhdmUgdGhpcyBjaGFyIG1vcmUgdGhhbiBvbmNlIG9uIE5RTi4KVGhpcyBwYXRjaCBjaGFuZ2Vz
IHRoZSBsb2dpYyB0byBmaW5kIHRoZSBsYXN0IG9jY3VyZW5jZSBvZiB0aGlzIGNoYXIgc28gd2Ug
Y2FuIGdldCB0aGUgcHJvcGVyIHZhbHVlcwpmb3IgTlZNZW9GQwoKUGF0Y2ggNS82KDAwMDUtaWVl
ZTEyNzUtYWRkLXN1cHBvcnQtZm9yLU5WTWVvRkMucGF0Y2gpOgpUaGlzIHBhdGNoIGltcGxlbWVu
dHMgdGhlIGZ1bmN0aW9ucyB0byBzY2FuIGFuZCBkaXNjb3Zlcnkgb2YgTlZNZW9GQy4KClBhdGNo
IDYvNigwMDA2LWllZWUxMjc1LW9mcGF0aC1lbmFibGUtTlZNZW9GLWxvZ2ljYWwtZGV2aWNlLXRy
YW5zbGEucGF0Y2gpOgpUaGlzIHBhdGNoIGFkZCBjb2RlIHRvIGVuYWJsZSB0aGUgdHJhbnNsYXRp
b24gb2YgbG9naWNhbCBkZXZpY2VzIHRvIHRoZSBvZiBOVk1lb0ZDIHBhdGhzLgoKQXZuaXNoIENo
b3VoYW4gKDQpOgogIGllZWUxMjc1OiBpbXBsZW1lbnQgRkNQIG1ldGhvZHMgZm9yIFdXUE4gYW5k
IExVTnMKICBpZWVlMTI3NTogY2hhbmdlIHRoZSBsb2dpYyBvZiBpZWVlMTI3NV9nZXRfZGV2YXJn
cygpCiAgaWVlZTEyNzU6IGFkZCBzdXBwb3J0IGZvciBOVk1lb0ZDCiAgaWVlZTEyNzU6IG9mcGF0
aCBlbmFibGUgTlZNZW9GIGxvZ2ljYWwgZGV2aWNlIHRyYW5zbGF0ZQoKRGllZ28gRG9taW5nb3Mg
KDIpOgogIGllZWUxMjc1L3Bvd2VycGM6IGltcGxlbWVudHMgZmlicmUgY2hhbm5lbCBkaXNjb3Zl
cnkgZm9yIG9mcGF0aG5hbWUKICBpZWVlMTI3NS9wb3dlcnBjOiBlbmFibGVzIGRldmljZSBtYXBw
ZXIgZGlzY292ZXJ5CgogZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgCiBncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYyAKIGdydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGgu
YyAgIAogaW5jbHVkZS9ncnViL3V0aWwvb2ZwYXRoLmggICAgICAgCiA0IGZpbGVzIGNoYW5nZWQK
Ci0tIAoyLjMxLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
