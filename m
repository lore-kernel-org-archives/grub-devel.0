Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08E99C4725D
	for <grub-devel@archiver.kernel.org>; Sat, 20 Jan 2024 02:54:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rR1Tm-0004OQ-CM; Fri, 19 Jan 2024 21:53:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Tk-0004Nv-7W
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:04 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Ti-000655-Nr
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:03 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40JN6wx1017867
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:53:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=corp-2023-11-20;
 bh=vvNUbuMA37hsgKdJ9OFdyzP6whHSIwwsNot/SIfyun8=;
 b=gvWv+AcFJtf/iV6GDXdUhmBte0wFcKbqoHN0vewea7a12USYKkxgxQWj0oQNUHDWoh6W
 UQYGoiCUm4ihrIRqMPGEZbmqhtyjVBlDk0Jpd/iPb6NlyQxj+a22ZC/CpZtaEUXAtrnO
 jzzLJLjyyQ4Q//a8ptcQTC26983+Vhyaf5OpzTmqrUYlft6p7mkv7wE7TWCUpdrghHTv
 VosV0UclXn21X9qpN8HGEf8yOx5XxO2/RyCu6XGHMaWKMj1zJQOd/f9z/Ws2GRRxrnYe
 y20s2KggfDq8drBxuK7RsBky8TqbbE3l3CSOuZ4GsZM3Pt0OQlVb/8nu7WiTAQrHKuqS MA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3vkjjer31v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:53:00 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 40K1Y24x018188
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3vr4m9ju9x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 40K2hcIN010350
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:58 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3vr4m9ju9d-1; Sat, 20 Jan 2024 02:52:58 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 1/3] fs/jfs.c: Clean up redundant code
Date: Sat, 20 Jan 2024 02:52:49 +0000
Message-Id: <20240120025251.967183-2-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20240120025251.967183-1-alec.r.brown@oracle.com>
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-19_12,2024-01-19_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 mlxscore=0
 spamscore=0 phishscore=0 suspectscore=0 mlxlogscore=911 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2401200021
X-Proofpoint-ORIG-GUID: -mr_BwPNcmvBdf_MJmd-GakWGiXxrZMl
X-Proofpoint-GUID: -mr_BwPNcmvBdf_MJmd-GakWGiXxrZMl
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SW4gZ3J1Yi1jb3JlL2ZzL2pmcy5jLCBjb3Zlcml0eSBzcG90dGVkIHJlZHVuZGFudCBjb2RlIHdo
ZXJlIHRoZSBwb2ludGVyIGRpcm8Kd2FzIGJlaW5nIHNldCB0byAwIGFuZCB0aGVuIGJlaW5nIG92
ZXJ3cml0dGVuIGxhdGVyIHdpdGhvdXQgYmVpbmcgdXNlZC4gU2luY2UKdGhpcyBpcyB1bm5lY2Vz
c2FyeSwgd2UgY2FuIHJlbW92ZSB0aGUgY29kZSB0aGF0IHNldHMgZGlybyB0byAwLgoKRml4ZXM6
IENJRCA0Mjg4NzYKClNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFj
bGUuY29tPgotLS0KIGdydWItY29yZS9mcy9qZnMuYyB8IDEgLQogMSBmaWxlIGNoYW5nZWQsIDEg
ZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvamZzLmMgYi9ncnViLWNvcmUv
ZnMvamZzLmMKaW5kZXggNmY3YzQzOTA0Li42MmUyMGVmNmYgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9mcy9qZnMuYworKysgYi9ncnViLWNvcmUvZnMvamZzLmMKQEAgLTcxNiw3ICs3MTYsNiBAQCBn
cnViX2pmc19maW5kX2ZpbGUgKHN0cnVjdCBncnViX2pmc19kYXRhICpkYXRhLCBjb25zdCBjaGFy
ICpwYXRoLAogCSAgICAgIGdydWJfdWludDMyX3QgZGlyaW5vID0gZ3J1Yl9sZV90b19jcHUzMiAo
ZGF0YS0+Y3Vycmlub2RlLmlub2RlKTsKIAogCSAgICAgIGdydWJfamZzX2Nsb3NlZGlyIChkaXJv
KTsKLQkgICAgICBkaXJvID0gMDsKIAogCSAgICAgIGlmIChncnViX2pmc19yZWFkX2lub2RlIChk
YXRhLCBpbm8sICZkYXRhLT5jdXJyaW5vZGUpKQogCQlicmVhazsKLS0gCjIuMjcuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
