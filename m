Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 076E3C25B10
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 11:06:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5O4q-0004P3-D0; Fri, 10 May 2024 07:06:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O4l-0004Oc-VT
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:08 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O4j-0005oG-45
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:07 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAhRnj010767; Fri, 10 May 2024 11:06:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=JGdjsWSga0Eafi/kVkri50N4Qa+oAJ3jtBx7XyN7zOQ=;
 b=WmzE8FD7/0m3F3gtK8wc9tQx+5NjZEfIJesPrbuE9sBPCKN7ZvKqcy88z+ZFUxfpApNY
 miWa4ZPJCIKtsEvl1J+ZYsvgbyCO7I7ZbW8PUDcTuRCcFrsLP7fFBv/oSlb9nWCz5EhX
 EvZTs4tiiGeqEDhoKBlfrnFsPazYMJvzoo0/AqkDfcFEITqjdZ+c1fZ0idjQAFVQ8vnU
 HdrN5wAvqs1IhpareWJLTSmYwNplWr5DlTb/ZyDjLFUdlsWyVXJu9dNPW4jrwJPh1YRQ
 SXZISdWt01yyaqf+Ejzj1gWEDqWk50esMsURKaUjqxDrmVgUfjsbPG5CIuYGj/68A9q8 jw== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3y1j2sg1tv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:02 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAqQB8009464; Fri, 10 May 2024 11:06:02 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xysfxrt5v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:01 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44AB5q5G51839390
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 May 2024 11:05:54 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7AFE32004F;
 Fri, 10 May 2024 11:05:52 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1D7602004D;
 Fri, 10 May 2024 11:05:51 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.119.86]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 May 2024 11:05:50 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Avnish Chouhan <avnish@linux.vnet.ibm.com>
Subject: [PATCH 0/6] NVMeoFC support on Grub 
Date: Fri, 10 May 2024 16:34:45 +0530
Message-Id: <20240510110451.47007-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: RQhKrC8kLbfdF-fU0fD6KwTkpnnKOzzc
X-Proofpoint-GUID: RQhKrC8kLbfdF-fU0fD6KwTkpnnKOzzc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-10_07,2024-05-10_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011
 priorityscore=1501 bulkscore=0 phishscore=0 adultscore=0 suspectscore=0
 mlxlogscore=699 spamscore=0 impostorscore=0 malwarescore=0 mlxscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405100079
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

RnJvbTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC52bmV0LmlibS5jb20+IAoKVGhpcyBw
YXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IG9mIE5WTWVvRkMgb24gZ3J1Yi4gSXQgY29uc2lzdHMg
b2Ygc2l4CnBhdGNoZXMuCgpQYXRjaCAxLzYgKDAwMDEtaWVlZTEyNzUtcG93ZXJwYy1pbXBsZW1l
bnRzLWZpYnJlLWNoYW5uZWwtZGlzY292ZXJ5LS5wYXRjaCk6CmdydWItb2ZwYXRobmFtZSBkb2Vz
bid0IHdvcmsgd2l0aCBmaWJyZSBjaGFubmVsIGJlY2F1c2UgdGhlcmUgaXMgbm8KZnVuY3Rpb24g
Y3VycmVudGx5IGltcGxlbWVudGVkIGZvciBpdC4KVGhpcyBwYXRjaCBlbmFibGVzIGl0IGJ5IHBy
aXZpZGluZyBhIGZ1bmN0aW9uIHRoYXQgbG9va3MgZm9yIHRoZSBwb3J0Cm5hbWUsIGJ1aWxkaW5n
IHRoZSBlbnRpcmUgcGF0aCBmb3IgT0YgZGV2aWNlcy4KClBhdGNoIDIvNigwMDAyLWllZWUxMjc1
LXBvd2VycGMtZW5hYmxlcy1kZXZpY2UtbWFwcGVyLWRpc2NvdmVyeS5wYXRjaCk6ClRoaXMgcGF0
Y2ggZW5hYmxlcyB0aGUgZGV2aWNlIG1hcHBlciBkaXNjb3Zlcnkgb24gb2ZwYXRoLmMuIEN1cnJl
bnRseSwKd2hlbiB3ZSBhcmUgZGVhbGluZyB3aXRoIGEgZGV2aWNlIGxpa2UgL2Rldi9kbS0qIHRo
ZSBvZnBhdGggcmV0dXJucyBudWxsCnNpbmNlIHRoZXJlIGlzIG5vIGZ1bmN0aW9uIGltcGxlbWVu
dGVkIHRvIGhhbmRsZSB0aGlzIGNhc2UuClRoaXMgcGF0Y2ggaW1wbGVtZW50cyBhIGZ1bmN0aW9u
IHRoYXQgd2lsbCBsb29rIGludG8gL3N5cy9ibG9jay9kbS0qCmRldmljZXMgYW5kIHNlYXJjaCBy
ZWN1cnNpdmVseSBpbnNpZGUgc2xhdmVzIGRpcmVjdG9yeSB0byBmaW5kIHRoZSByb290CmRpc2su
CgpQYXRjaCAzLzYoMDAwMy1pZWVlMTI3NS1pbXBsZW1lbnQtRkNQLW1ldGhvZHMtZm9yLVdXUE4t
YW5kLUxVTnMucGF0Y2gpOgpUaGlzIHBhdGNoIGVuYWJsZXMgdGhlIGZjcC10YXJnZXRzIGFuZCBm
Y3AtbHVucyBtZXRob2RzIHdoaWNoIGFyZQpyZXNwb25zaWJsZSB0byBnZXQgV1dQTnMgYW5kIExV
TnMgZm9yIGZpYnJlIGNoYW5uZWwgZGV2aWNlcy4KVGhvc2UgbWV0aG9kcyBhcmUgc3BlY2lhbGx5
IG5lY2Vzc2FyeSBpZiB0aGUgYm9vdCBkaXJlY3RvcnkgYW5kIGdydWIKaW5zdGFsbGF0aW9uIGFy
ZSBpbiBkaWZmZXJlbnQgRkNQIGRpc2tzLCBhbGxvd2luZyB0aGUgZGV2X2l0ZXJhdGUoKQp0byBm
aW5kIHRoZSBXV1BOcyBhbmQgTFVOcyB3aGVuIGNhbGxlZCBieSBzZWFyY2hmcy51dWlkIHRvb2wu
CgpQYXRjaCA0LzYoMDAwNC1jaGFuZ2UtcGFydGl0aW9uLXBhcnNlci5wYXRjaCk6ClVzdWFsbHkg
Z3J1YiB3aWxsIHBhcnNlIHRoZSBQRlcgYXJndW1lbnRzIGJ5IHNlYXJjaGluZyBmb3IgdGhlIGZp
cnN0IG9jY3VyZW5jZSBvZiB0aGUgY2hhcmFjdGVyICc6Jy4KSG93ZXZlciwgd2UgY2FuIGhhdmUg
dGhpcyBjaGFyIG1vcmUgdGhhbiBvbmNlIG9uIE5RTi4KVGhpcyBwYXRjaCBjaGFuZ2VzIHRoZSBs
b2dpYyB0byBmaW5kIHRoZSBsYXN0IG9jY3VyZW5jZSBvZiB0aGlzIGNoYXIgc28gd2UgY2FuIGdl
dCB0aGUgcHJvcGVyIHZhbHVlcwpmb3IgTlZNZW9GQwoKUGF0Y2ggNS82KDAwMDUtaWVlZTEyNzUt
YWRkLXN1cHBvcnQtZm9yLU5WTWVvRkMucGF0Y2gpOgpUaGlzIHBhdGNoIGltcGxlbWVudHMgdGhl
IGZ1bmN0aW9ucyB0byBzY2FuIGFuZCBkaXNjb3Zlcnkgb2YgTlZNZW9GQy4KClBhdGNoIDYvNigw
MDA2LWllZWUxMjc1LW9mcGF0aC1lbmFibGUtTlZNZW9GLWxvZ2ljYWwtZGV2aWNlLXRyYW5zbGEu
cGF0Y2gpOgpUaGlzIHBhdGNoIGFkZCBjb2RlIHRvIGVuYWJsZSB0aGUgdHJhbnNsYXRpb24gb2Yg
bG9naWNhbCBkZXZpY2VzIHRvIHRoZSBvZiBOVk1lb0ZDIHBhdGhzLgoKQXZuaXNoIENob3VoYW4g
KDQpOgogIGllZWUxMjc1OiBpbXBsZW1lbnQgRkNQIG1ldGhvZHMgZm9yIFdXUE4gYW5kIExVTnMK
ICBpZWVlMTI3NTogY2hhbmdlIHRoZSBsb2dpYyBvZiBpZWVlMTI3NV9nZXRfZGV2YXJncygpCiAg
aWVlZTEyNzU6IGFkZCBzdXBwb3J0IGZvciBOVk1lb0ZDCiAgaWVlZTEyNzU6IG9mcGF0aCBlbmFi
bGUgTlZNZW9GIGxvZ2ljYWwgZGV2aWNlIHRyYW5zbGF0ZQoKRGllZ28gRG9taW5nb3MgKDIpOgog
IGllZWUxMjc1L3Bvd2VycGM6IGltcGxlbWVudHMgZmlicmUgY2hhbm5lbCBkaXNjb3ZlcnkgZm9y
IG9mcGF0aG5hbWUKICBpZWVlMTI3NS9wb3dlcnBjOiBlbmFibGVzIGRldmljZSBtYXBwZXIgZGlz
Y292ZXJ5CgogZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgCiBncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9vcGVuZncuYyAKIGdydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyAgIAog
aW5jbHVkZS9ncnViL3V0aWwvb2ZwYXRoLmggICAgICAgCiA0IGZpbGVzIGNoYW5nZWQKCi0tIAoy
LjMxLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
