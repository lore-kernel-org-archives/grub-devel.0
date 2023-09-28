Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A08D6E743C9
	for <grub-devel@archiver.kernel.org>; Thu, 28 Sep 2023 22:34:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlza0-0006ew-0q; Thu, 28 Sep 2023 18:33:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1qlzZz-0006en-2I
 for grub-devel@gnu.org; Thu, 28 Sep 2023 18:33:55 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1qlzZw-0006Fu-6M
 for grub-devel@gnu.org; Thu, 28 Sep 2023 18:33:54 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 38SK9WHY011907
 for <grub-devel@gnu.org>; Thu, 28 Sep 2023 22:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding;
 s=corp-2023-03-30; bh=CQaEDN8pqBUty2Q+GfDdEsJQ5cszUYZh+wR7iWzlvHA=;
 b=EG6ZFxL23NWE6nlNfpWXFIIQlyH8QSRmV+mFCK/1ycV5wbjoRcrflIfSLPt48QZsLmEC
 hiQrxWIEvXVUzpkx9EmWmefta/NJm/HwtHuEFl9z2DH3qcrphrdDGRjTqtl2i7TNeVzP
 K6larC3GRKOPMkgpxi1vLO12UVWDrarVDkwhlclKf0QlEzNxxDgQJ4ZPulmHrULH3ofj
 1ZoUIT6JrJHv6GHmXpRHeWlZ0iswjFLL2Db04u2++Fm6S0cpn8TM4teA484sT97uzCF9
 w2/YcCKYdvonxTeNHAkA/835a5GNKqlnV47ZlHo1f1RbcTOMcCpIPNeuzoqv1m6IsU52 zw== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3t9pm2drtx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 28 Sep 2023 22:33:47 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 38SKcYMf014115
 for <grub-devel@gnu.org>; Thu, 28 Sep 2023 22:33:47 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3t9pfav7q9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 28 Sep 2023 22:33:47 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 38SMXkNK030866
 for <grub-devel@gnu.org>; Thu, 28 Sep 2023 22:33:46 GMT
Received: from lidochen-ol8-3.osdevelopmeniad.oraclevcn.com
 (lidochen-ol8-3.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.254.127])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 3t9pfav7my-1; Thu, 28 Sep 2023 22:33:46 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lidong.chen@oracle.com
Subject: [PATCH 1/1] fs/xfs: Incorrect short form directory data boundary check
Date: Thu, 28 Sep 2023 22:33:44 +0000
Message-Id: <20230928223344.4027957-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.31.1
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-09-28_22,2023-09-28_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 mlxscore=0
 mlxlogscore=857 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2309280193
X-Proofpoint-ORIG-GUID: kDEj4joTZJByjy4gM44vZDXOHhmtuDkn
X-Proofpoint-GUID: kDEj4joTZJByjy4gM44vZDXOHhmtuDkn
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

QWZ0ZXIgcGFyc2luZyBvZiB0aGUgY3VycmVudCBlbnRyeSwgdGhlIGVudHJ5IHBvaW50ZXIgaXMg
YWR2YW5jZWQKdG8gdGhlIG5leHQgZW50cnkgYXQgdGhlIGVuZCBvZiB0aGUgJ2ZvcicgbG9vcC4g
SW4gY2FzZSB3aGVyZSB0aGUKbGFzdCBlbnRyeSBpcyBhdCB0aGUgZW5kIG9mIHRoZSBkYXRhIGJv
dW5kYXJ5LCB0aGUgYWR2YW5jZWQgZW50cnkKcG9pbnRlciBjYW4gcG9pbnQgb2ZmIHRoZSBkYXRh
IGJvdW5kYXJ5LiBUaGUgc3Vic2VxdWVudCBib3VuZGFyeQpjaGVjayBmb3IgdGhlIGFkdmFuY2Vk
IGVudHJ5IHBvaW50ZXIgY2FuIGNhdXNlIGEgZmFpbHVyZS4KClRoZSBmaXggaXMgdG8gaW5jbHVk
ZSB0aGUgYm91bmRhcnkgY2hlY2sgaW50byB0aGUgJ2ZvcicgbG9vcApjb25kaXRpb24uCgpTaWdu
ZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4KLS0tCiBncnVi
LWNvcmUvZnMveGZzLmMgfCA3ICsrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMo
KyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jIGIvZ3J1
Yi1jb3JlL2ZzL3hmcy5jCmluZGV4IGI5MWNkMzJiNC4uZWJmOTYyNzkzIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvZnMveGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCkBAIC04MTAsNyArODEw
LDggQEAgZ3J1Yl94ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiAJaWYg
KGl0ZXJhdGVfZGlyX2NhbGxfaG9vayAocGFyZW50LCAiLi4iLCAmY3R4KSkKIAkgIHJldHVybiAx
OwogCi0JZm9yIChpID0gMDsgaSA8IGhlYWQtPmNvdW50OyBpKyspCisJZm9yIChpID0gMDsgaSA8
IGhlYWQtPmNvdW50ICYmCisJICAgICAoZ3J1Yl91aW50OF90ICopIGRlIDwgKChncnViX3VpbnQ4
X3QgKikgZGlyICsgZ3J1Yl94ZnNfZnNoZWxwX3NpemUgKGRpci0+ZGF0YSkpOyBpKyspCiAJICB7
CiAJICAgIGdydWJfdWludDY0X3QgaW5vOwogCSAgICBncnViX3VpbnQ4X3QgKmlub3BvcyA9IGdy
dWJfeGZzX2lubGluZV9kZV9pbm9wb3MoZGlyLT5kYXRhLCBkZSk7CkBAIC04NDUsMTAgKzg0Niw2
IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAogCSAgICBk
ZS0+bmFtZVtkZS0+bGVuXSA9IGM7CiAKIAkgICAgZGUgPSBncnViX3hmc19pbmxpbmVfbmV4dF9k
ZShkaXItPmRhdGEsIGhlYWQsIGRlKTsKLQotCSAgICBpZiAoKGdydWJfdWludDhfdCAqKSBkZSA+
PSAoZ3J1Yl91aW50OF90ICopIGRpciArIGdydWJfeGZzX2ZzaGVscF9zaXplIChkaXItPmRhdGEp
KQotCSAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJpbnZhbGlkIFhG
UyBkaXJlY3RvcnkgZW50cnkiKTsKLQogCSAgfQogCWJyZWFrOwogICAgICAgfQotLSAKMi4zMC4y
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
