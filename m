Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 448C9CCD184
	for <grub-devel@archiver.kernel.org>; Sat, 18 Oct 2025 07:10:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vA151-0005ey-TA; Sat, 18 Oct 2025 03:10:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1v9pJL-0001t1-63
 for grub-devel@gnu.org; Fri, 17 Oct 2025 14:36:19 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1v9pJH-0001N9-To
 for grub-devel@gnu.org; Fri, 17 Oct 2025 14:36:18 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59HCdhJB030408
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 18:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=o3Dn/aouVgXaaOafaMQtQSIriPZCp
 OINkfwnPYDyGQk=; b=RaWzkVrwSnymFWYORQxhIbH4rz4QNwshQOk8+VX2Fucdu
 W9JbArlrNfO6vmiy1AjJoDqLa2V1N4Yj3GzBOtxNXKhIIrl+Vox2veW2Ff+CAhRL
 qQt0WOchE6v/cguxGzJQ+OnZN+Xh+nPZdZ7oP06zRpfjIb/BAW9S3Jc6UvmaUAJM
 cf4QBj2RcJ7ZbepmynEViT00GNxPs36HKKnyT1xc6nJEVjpfzbFPPLkA2SmCeuE+
 LUEV5/fVqt8sjN0lUrgLRbSBHV1YLR0Ndu0BP4QuPCa/A+RsxWgIJ/vaMWrQ2qe9
 dhlK213lXzn1olHkl5VooIKma3WuTcZDvsw5QYsSA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49qdncbg51-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 18:36:02 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59HIUNTn024760
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 18:36:01 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49qdpdes1t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 18:36:01 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 59HIa0J2009494
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 18:36:00 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 49qdpdes19-1; Fri, 17 Oct 2025 18:36:00 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH] net/tftp: Fix NULL pointer dereference in grub_net_udp_close()
Date: Fri, 17 Oct 2025 18:35:59 +0000
Message-Id: <20251017183559.3165194-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-17_06,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 mlxscore=0
 suspectscore=0 spamscore=0 mlxlogscore=999 malwarescore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510170141
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAwNiBTYWx0ZWRfX+6Dds/iy9gun
 d30DmpQkVG/WXRCvOKGf4/Dg9pE9nvPz/sdzCcPMGBNMJ3B97VRrjAvp6PuyiSwWt9fmsz/WjSQ
 NCrAuuSDMCZNYBFtGOoPNm3FsMfRxXFqCW2oGtuergK4P86zURyE7qYuY6uYqBoQ1TP2n/YHY4W
 hXItrItrsPWIjoD66nXmycoRqV2Vm+ZBlRMmA9aDOJOJ0W94rUFVFDZm3eYaIWdAx8t840Z61BG
 zvzBME1nfsKS87JrD+Bz2VjsF9E71LwXhaQjq+Ab1xtsryYpsUGF+dK60YLUBvVNLAaqlEc5BN5
 EBTgeWRCc5icdWueqgiNXZMkR32fXS5J7D1mfxt7YyeWqAhEDfa74PMFFYZiLwm32G/RHJOsB+t
 JlPZID5j5GQszJF780A7i0ZBsSUSMA==
X-Proofpoint-GUID: UIFw83s9OvAPH22ECZbjCACxW6u10avg
X-Authority-Analysis: v=2.4 cv=ReCdyltv c=1 sm=1 tr=0 ts=68f28c92 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=2SAM0llLij1rNX6mW10A:9
X-Proofpoint-ORIG-GUID: UIFw83s9OvAPH22ECZbjCACxW6u10avg
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 18 Oct 2025 03:10:18 -0400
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgY2FuIG9jY3VyIGluIGdydWJfbmV0X3VkcF9jbG9z
ZShkYXRhLT5zb2NrKQp3aGVuIGhhbmRsaW5nIGEgbWFsZm9ybWVkIFRGVFAgT0FDSyBwYWNrZXQu
CgpUaGlzIGlzc3VlIHdhcyBkaXNjb3ZlcmVkIHZpYSBmdXp6aW5nLiBXaGVuIGEgbWFsZm9ybWVk
IE9BQ0sgcGFja2V0CmNvbnRhaW5zIGFuIGludmFsaWQgZmlsZSBzaXplICgidHNpemUiKSB2YWx1
ZSwgdGZ0cF9yZWNlaXZlKCkgZGV0ZWN0cwp0aGUgZXJyb3IgYW5kIHNhdmVzIGl0IHZpYSBncnVi
X2Vycm9yX3NhdmUgKCZkYXRhLT5zYXZlX2VycikuIExhdGVyLAp0ZnRwX29wZW4oKSByZXN0b3Jl
cyB0aGlzIGVycm9yIGFuZCBjYWxscyBncnViX25ldF91ZHBfY2xvc2UoZGF0YS0+c29jayksCmFz
c3VtaW5nIHRoZSBzb2NrZXQgaXMgc3RpbGwgdmFsaWQuCgpIb3dldmVyLCB0aGUgc29ja2V0IG1h
eSBoYXZlIGFscmVhZHkgYmVlbiBjbG9zZWQgYW5kIHNldCB0byBOVUxMIGFmdGVyCnByb2Nlc3Np
bmcgdGhlIGZpbmFsIGRhdGEgYmxvY2sgaW4gdGZ0cF9yZWNlaXZlKCksIGxlYWRpbmcgdG8gYSBO
VUxMCnBvaW50ZXIgZGVyZWZlcmVuY2luZyB3aGVuIGF0dGVtcHRpbmcgdG8gY2xvc2UgaXQgYWdh
aW4uCgpGaXggYnkgY2hlY2tpbmcgaWYgdGhlIHNvY2tldCBpcyBub24tTlVMTCBiZWZvcmUgY2xv
c2luZy4KClNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29t
PgotLS0KIGdydWItY29yZS9uZXQvdGZ0cC5jIHwgNiArKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbmV0
L3RmdHAuYyBiL2dydWItY29yZS9uZXQvdGZ0cC5jCmluZGV4IDMzNmI3ODY5MS4uNjM5NTNiYzE5
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbmV0L3RmdHAuYworKysgYi9ncnViLWNvcmUvbmV0L3Rm
dHAuYwpAQCAtNDEyLDcgKzQxMiwxMSBAQCB0ZnRwX29wZW4gKHN0cnVjdCBncnViX2ZpbGUgKmZp
bGUsIGNvbnN0IGNoYXIgKmZpbGVuYW1lKQogICAgIGdydWJfZXJyb3JfbG9hZCAoJmRhdGEtPnNh
dmVfZXJyKTsKICAgaWYgKGdydWJfZXJybm8pCiAgICAgewotICAgICAgZ3J1Yl9uZXRfdWRwX2Ns
b3NlIChkYXRhLT5zb2NrKTsKKyAgICAgIGlmIChkYXRhLT5zb2NrICE9IE5VTEwpCisJeworCSAg
Z3J1Yl9uZXRfdWRwX2Nsb3NlIChkYXRhLT5zb2NrKTsKKwkgIGRhdGEtPnNvY2sgPSBOVUxMOwor
CX0KICAgICAgIGdydWJfZnJlZSAoZGF0YSk7CiAgICAgICBmaWxlLT5kYXRhID0gTlVMTDsKICAg
ICAgIHJldHVybiBncnViX2Vycm5vOwotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
