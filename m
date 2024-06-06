Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9FAFEC27C5F
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 16:15:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFFlF-0003Lv-AG; Thu, 06 Jun 2024 12:14:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sFFlB-0003LM-FT
 for grub-devel@gnu.org; Thu, 06 Jun 2024 12:14:41 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sFFl9-00052P-Hd
 for grub-devel@gnu.org; Thu, 06 Jun 2024 12:14:41 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 456FPUWO022859; Thu, 6 Jun 2024 16:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc :
 content-transfer-encoding : date : from : message-id : mime-version :
 subject : to; s=pp1; bh=V/P2+tBrhCFyxctw7i/xBKLbNEEsfGRyOYSpzz6VUeY=;
 b=VgdVQYL18cS037LROQCgrv67KdKlXEJ0UXH9nWhkifVNKjkFkJhR3tVnUTCAtigZ9wCY
 pXcOYjyeDBWtI52xd/ShYTQ+fHAfst0YpxUX7vGbyxwqVqr3eD28ho1P0F1J8OGg1Zei
 Y8lJAW5BYxHsEI7j1/zzsOh7JiIvHnrhF88hm8oRcYD1B91nOP2sbnHx12SvzDAjC1JD
 CV4pxX/IYIe0QumrIkHstP8sG3G3HQ7quHxgQ4w+3kyOvoxTlugKbF1Yo+PDOeUq/A2Z
 NknH44L2qJWNgLHAHUkPkjZIah3Yw0dsGQyb+bF6dijBM+q0QaeMKsFU8verBcOW71fI gw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykfm9g5b3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:33 +0000
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 456GB7u7003211;
 Thu, 6 Jun 2024 16:14:32 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykfm9g5at-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:32 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 456EhCti008474; Thu, 6 Jun 2024 16:14:31 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ygec13pg3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:31 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 456GERXM45547902
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 6 Jun 2024 16:14:29 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 448C820043;
 Thu,  6 Jun 2024 16:14:27 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0902120040;
 Thu,  6 Jun 2024 16:14:25 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.17.221])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  6 Jun 2024 16:14:24 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 0/2] Secure Boot Advanced Targeting (SBAT) support on
 powerpc 
Date: Thu,  6 Jun 2024 21:44:08 +0530
Message-Id: <20240606161410.2396187-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: jfTH0ld5qGTBzLV79cYN9u0dfLTOuIq9
X-Proofpoint-ORIG-GUID: fAtUHXPu1QOTtv4vo14i7IBaFVkoUBoK
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-06_01,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 mlxscore=0 mlxlogscore=999
 clxscore=1011 spamscore=0 adultscore=0 priorityscore=1501 phishscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406060117
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

SW4gcG93ZXJwYywgIFBFIGZvcm1hdCBCaW5hcnkgYXJlIG5vdCBzdXBwb3J0ZWQgYW5kIGNhbid0
IHVzZSBzaGltIChodHRwczovL2dpdGh1Yi5jb20vcmhib290L3NoaW0vYmxvYi9tYWluL1NCQVQu
bWQpLgpIb3dldmVyLCBFTEYgYmluYXJ5IGFyZSBzdXBwb3J0ZWQuIFNvLCB3ZSBjcmVhdGVkIG5l
dyBFTEYgbm90ZSBmb3IgU0JBVCBpbiBFTEYgYmluYXJ5IHdoaWNoIHN0b3JlIHRoZSBTQkFUIGRh
dGEgYW5kClNCQVQgdmVyaWZpZXIgd2lsbCBiZSB0aGVyZSBpbiBmaXJtd2FyZSB0byByZWFkIFNC
QVQgZGF0YSBmcm9tIEVMRiBub3RlIGFuZCB2YWxpZGF0ZSBpdC4KCnRoaXMgcGF0Y2ggc2VyaWVz
IGNvbnNpc3RzIG9mIDIgcGFydHM6CgogMSkgUGF0Y2ggMTogY3JlYXRlIG5ldyBFTEYgTm90ZSBm
b3IgU0JBVAogICAgCiAgICB3ZSBhZGQgYSBuZXcgRUxGIG5vdGUgZm9yIFNCQVQgd2hpY2ggc3Rv
cmUgdGhlIFNCQVQgZGF0YS4KICAgIFRoZSBuYW1lIGZpZWxkIG9mIHNoYWxsIGJlIHRoZSBzdHJp
bmcgIlNlY3VyZS1Cb290LUFkdmFuY2VkLVRhcmdldGluZyIsIHplcm8tcGFkZGVkCiAgICB0byA0
IGJ5dGUgYWxpZ25tZW50LiBUaGUgdHlwZSBmaWVsZCBzaGFsbCBiZSAweDQxNTM2OTY3ICh0aGUg
QVNDSUkgdmFsdWVzCiAgICBmb3IgdGhlIHN0cmluZyAic2JhdCIpLgoKIDIpIFBhdGNoIDI6IGFk
ZGluZyBzYmF0IGRhdGEgaW50byBzYmF0IEVMRiBOb3RlCiAgICAKICAgIGl0IHJlYWRzIHRoZSBT
QkFUIGRhdGEgZnJvbSBzYmF0LmNzdiBhbmQgY3JlYXRlIHRoZSBFTEYgTm90ZSBmb3IgaXQgdGhl
bgogICAgc3RvcmUgdGhlIFNCQVQgZGF0YSBvbiBpdCB3aGlsZSBnZW5lcmF0ZSBpbWFnZSB3aXRo
IC1zIG9wdGlvbgoKU3VkaGFrYXIgS3VwcHVzYW15ICgyKToKICBta2ltYWdlOiBjcmVhdGUgbmV3
IEVMRiBOb3RlIGZvciBTQkFUCiAgbWtpbWFnZTogYWRkaW5nIHNiYXQgZGF0YSBpbnRvIHNiYXQg
RUxGIE5vdGUgb24gcG93ZXJwYwoKIGluY2x1ZGUvZ3J1Yi91dGlsL21raW1hZ2UuaCB8ICA0ICst
LQogdXRpbC9ncnViLW1raW1hZ2V4eC5jICAgICAgIHwgNTkgKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKystLS0tLQogdXRpbC9ta2ltYWdlLmMgICAgICAgICAgICAgIHwgMTkgKysrKysr
KysrLS0tCiAzIGZpbGVzIGNoYW5nZWQsIDY4IGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygt
KQoKLS0gCjIuMzkuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
