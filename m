Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ADC3AC4345F
	for <grub-devel@archiver.kernel.org>; Tue, 16 Apr 2024 19:56:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwouP-0008Rx-Bt; Tue, 16 Apr 2024 15:56:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1rwou3-0008O9-2F
 for grub-devel@gnu.org; Tue, 16 Apr 2024 15:55:45 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1rwotu-0006Dy-8T
 for grub-devel@gnu.org; Tue, 16 Apr 2024 15:55:32 -0400
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43GJqga3031082; Tue, 16 Apr 2024 19:55:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : content-transfer-encoding : mime-version; s=pp1;
 bh=Mc3tZTI1QE3zowjrupMqJywyY/NPgggIVdZ24kFv98I=;
 b=Jwn/46xP+Y3dxX/vx98CqTj/6Q5Z6813PXSDdW/T9GxEgKC6mIhN+bFyAvxKTqejIqU5
 yuWJkyRdTQaukXuDvxjwQ1mP9UeGA9qn3IilWi+Vw02ZEawZFErPnIzUINXchSaXxmOo
 4kzTFRzIrcczLugDh2vGogOZoFyVkt/3H4eaJAmVMPOcRNDHQylwLcC/BzdNAreJLCZw
 uRmfL84vhahQ9vJeJTp9+UZHR+0Xpn+NMo6j8auYZapQiIXmsr5fCHvUw3ruD7R6juen
 lY9d9lgFi2JR9f+gU4FwqZNAuF2L+EzETygicIOJFls+aNd5mp2WJ5Ww3hy+nX+2etDh mA== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xhyv4r09g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:55:24 +0000
Received: from m0353728.ppops.net (m0353728.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43GJtO3n003635;
 Tue, 16 Apr 2024 19:55:24 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xhyv4r09d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:55:24 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43GH6Gqf011161; Tue, 16 Apr 2024 19:55:22 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xg732frp8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:55:22 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43GJtJUI48562612
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Apr 2024 19:55:21 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 09ACA2004D;
 Tue, 16 Apr 2024 19:55:19 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 215E92006A;
 Tue, 16 Apr 2024 19:55:17 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.106.107])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 16 Apr 2024 19:55:16 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v0 0/2] Secure Boot Advanced Targeting (SBAT) support on
 powerpc
Date: Wed, 17 Apr 2024 01:24:18 +0530
Message-Id: <20240416195420.3963675-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: rKrkBw7zRlhx4K3XyWSDF0lYwkD4BYYm
X-Proofpoint-ORIG-GUID: vThruDHRJ3Pkhras2OgxjoRdFXEda3zy
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-16_17,2024-04-16_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0 mlxlogscore=999
 impostorscore=0 priorityscore=1501 phishscore=0 mlxscore=0 malwarescore=0
 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404160126
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

VGhpcyBwYXRjaCBzZXQgY29udGFpbnMgdGhlIHYwIGZvciBTZWN1cmUgQm9vdCBBZHZhbmNlZCBU
YXJnZXRpbmcgKFNCQVQpIHN1cHBvcnQgb24gcG93ZXJwYyBzZWN1cmUgYm9vdC4gCgpJbiBwb3dl
cnBjLCAgUEUgZm9ybWF0IEJpbmFyeSBhcmUgbm90IHN1cHBvcnRlZCBhbmQgY2FuJ3QgdXNlIHNo
aW0gKGh0dHBzOi8vZ2l0aHViLmNvbS9yaGJvb3Qvc2hpbS9ibG9iL21haW4vU0JBVC5tZCkuCkhv
d2V2ZXIsIEVMRiBiaW5hcnkgYXJlIHN1cHBvcnRlZC4gU28sIHdlIGNyZWF0ZWQgbmV3IEVMRiBu
b3RlIGZvciBTQkFUIGluIEVMRiBiaW5hcnkgd2hpY2ggc3RvcmUgdGhlIFNCQVQgZGF0YSBhbmQK
U0JBVCB2ZXJpZmllciB3aWxsIGJlIHRoZXJlIGluIGZpcm13YXJlIHRvIHJlYWQgU0JBVCBkYXRh
IGZyb20gRUxGIG5vdGUgYW5kIHZhbGlkYXRlIGl0LgoKdGhpcyBwYXRjaCBzZXJpZXMgY29uc2lz
dHMgb2YgMiBwYXJ0czoKCiAxKSBQYXRjaCAxOiBjcmVhdGUgbmV3IEVMRiBOb3RlIGZvciBTQkFU
CiAgICAKICAgIHdlIGFkZCBhIG5ldyBFTEYgbm90ZSBmb3IgU0JBVCB3aGljaCBzdG9yZSB0aGUg
U0JBVCBkYXRhLgogICAgVGhlIG5hbWUgZmllbGQgb2Ygc2hhbGwgYmUgdGhlIHN0cmluZyAiU2Vj
dXJlLUJvb3QtQWR2YW5jZWQtVGFyZ2V0aW5nIiwgemVyby1wYWRkZWQKICAgIHRvIDQgYnl0ZSBh
bGlnbm1lbnQuIFRoZSB0eXBlIGZpZWxkIHNoYWxsIGJlIDB4NDE1MzY5NjcgKHRoZSBBU0NJSSB2
YWx1ZXMKICAgIGZvciB0aGUgc3RyaW5nICJzYmF0IikuCgogMikgUGF0Y2ggMjogYWRkaW5nIHNi
YXQgZGF0YSBpbnRvIHNiYXQgRUxGIE5vdGUKICAgIAogICAgaXQgcmVhZHMgdGhlIFNCQVQgZGF0
YSBmcm9tIHNiYXQuY3N2IGFuZCBjcmVhdGUgdGhlIEVMRiBOb3RlIGZvciBpdCB0aGVuCiAgICBz
dG9yZSB0aGUgU0JBVCBkYXRhIG9uIGl0IHdoaWxlIGdlbmVyYXRlIGltYWdlIHdpdGggLXMgb3B0
aW9uCgpTdWRoYWthciBLdXBwdXNhbXkgYW5kIERhbmllbCBBeHRlbnMgKDIpOgogIG1raW1hZ2U6
IGNyZWF0ZSBuZXcgRUxGIE5vdGUgZm9yIFNCQVQKICBta2ltYWdlOiBhZGRpbmcgc2JhdCBkYXRh
IGludG8gc2JhdCBFTEYgTm90ZSBvbiBwb3dlcnBjCgogaW5jbHVkZS9ncnViL3V0aWwvbWtpbWFn
ZS5oIHwgIDQgKy0tCiB1dGlsL2dydWItbWtpbWFnZXh4LmMgICAgICAgfCA2MSArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrLS0tCiB1dGlsL21raW1hZ2UuYyAgICAgICAgICAgICAg
fCAyMSArKysrKysrKysrLS0tCiAzIGZpbGVzIGNoYW5nZWQsIDc0IGluc2VydGlvbnMoKyksIDEy
IGRlbGV0aW9ucygtKQoKLS0gCjIuMzkuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
