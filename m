Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63A55C83F17
	for <grub-devel@archiver.kernel.org>; Sun, 27 Jul 2025 01:56:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufqc4-0006mh-6i; Sat, 26 Jul 2025 21:55:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ufqbL-0006Se-8s
 for grub-devel@gnu.org; Sat, 26 Jul 2025 21:54:59 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ufqbH-0008Mv-B0
 for grub-devel@gnu.org; Sat, 26 Jul 2025 21:54:59 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56QJTQeA013279;
 Sun, 27 Jul 2025 01:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=M6R63Gi7klrzeOE+VNxa50FdzkNTF
 WLOOm61+6RcsmM=; b=ZRf5emfwosG5f8jtvBQPcx0PJ39AEvwVV9lxPav2IRpN1
 rt0dL2D5t0BDfCP9Vr/v9Msm1jNGOIHnmVaVo4cHUO+Dr34Q76M8q+n2Iz/WsUOx
 9q586SjMBVdtVjEbaiNg8gNSXgRMKXeGLV7clDxeAtaMluhRnugkOJKQGpfscITo
 9O0ieehZ+f4npDokERdudQd0EFJxtx8g3nGYeZgMVZv6YBEr7HC1WynbkBBWwje3
 mgaVa/xZ8LYcibMasnF9viLyLVqzxCeCYIc/y9pVR7EdABN9PwumGlx0YKdI6oqp
 9hco4mgdrOwnoRZkhs9stfrmcE+qy4nuyUBasZT4Q==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 484q2ds4ur-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 27 Jul 2025 01:54:41 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 56QLsfEZ038673; Sun, 27 Jul 2025 01:54:40 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 484nf7334a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 27 Jul 2025 01:54:40 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 56R1sddD040470;
 Sun, 27 Jul 2025 01:54:39 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 484nf73343-1; Sun, 27 Jul 2025 01:54:39 +0000
To: grub-devel@gnu.org
Subject: [PATCH v5 0/5] Add commands to load BLS and UKI files
Date: Sun, 27 Jul 2025 01:54:31 +0000
Message-Id: <20250727015436.250101-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-27_01,2025-07-24_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 bulkscore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2507270015
X-Proofpoint-GUID: jnN7XUCCxc7L3bAGHZ6zmIANJ7YDFiHj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzI3MDAxNSBTYWx0ZWRfX6gcwNw2U5Ets
 +MMb/z5ahKKFo+feMyxIW9QCTP039ZntTqXEl6HTA+f3yBxdrNnx2ArxaU/pqPeY4+1muo2gH2W
 v9Y/sMNdYQR8ZCku8bCnR8OBApePq1FH5HxsEazmEmxU/X0uq29e1t/QVuAzUYh2FsA7jj8yMBf
 3cmoT3UrvJXkNeQSyTX8ZoIdLrZ2dumIvdZ/zw6w1C6yd6YWwNgp6pQUktB+xyiiFebh3jzv4Dy
 gE/YCsNArtnBV5O7AwDue/N8fRcK9PUcpUwXv3lETGDPnlSbKcXHBjqjKRpxUSwbQbtFzKmRBTg
 sr6fx4K+owJ7TUG9dwYHRCujQcdekI5RKIAnVYTabChWmzScYERzxtnqySJ5YWGmaOLIkl8LjIc
 SiloxNq6//FOV6f06Tywa2rXATjghdJSoPDhnLMySShFlVRRi9/sapVeRBqZHM0oGTSe+pJX
X-Proofpoint-ORIG-GUID: jnN7XUCCxc7L3bAGHZ6zmIANJ7YDFiHj
X-Authority-Analysis: v=2.4 cv=A+5sP7WG c=1 sm=1 tr=0 ts=688586e1 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=Wb1JkmetP80A:10 a=p17if1oMmMglLZbhsxwA:9
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com,
 pjones@redhat.com, lsandova@redhat.com, mlewando@redhat.com,
 ross.philipson@oracle.com, 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

djU6Ci0gQWRkZWQgZ3J1Yl9zdHJ0b2soKSB0byB0aGUgR1JVQi4KLSBSZW1vdmVkIHZlcmNtcCBw
YXRjaCBhbmQgaW5zdGVhZCB1dGlsaXplIGZpbGV2ZXJjbXAgZnJvbSBnbnVsaWIuCi0gQWRqdXN0
ZWQgZG9jdW1lbnRhdGlvbiB0byBpbmNsdWRlIEdSVUIgc3BlY2lmaWMgZmVhdHVyZXMuCi0gUmVt
b3ZlZCBlbnZpcm9ubWVudGFsIHZhcmlhYmxlcyBzdWNoIGFzIGdydWJfZW52X2dldCAoImRlZmF1
bHRfa2VybmVsb3B0cyIpLAogIGdydWJfZW52X2dldCAoImVhcmx5X2luaXRyZCIpLCBldGMuCi0g
QWRkZWQgYXJ0aWZpY2lhbCBsaW1pdHMuCi0gUmVwbGFjZWQgZ3J1Yl9zdHJsZW4oKSB3aXRoIHNp
emVvZigpIGZvciBjb25zdGFudCBzdHJpbmdzLgotIEZpeGVkIGJ1ZyB3aXRoIGR1cGxpY2F0ZSBC
TFMgZW50cmllcyBpZiB0aGUgYmxzY2ZnIGNvbW1hbmQgd2FzIGNhbGxlZCBtb3JlCiAgdGhhbiBv
bmNlLgotIEZpeGVkIHZhcmlvdXMgbml0cy4KClRoaXMgcGF0Y2ggc2V0IGlzIGludHJvZHVjaW5n
IEJvb3RMb2FkZXJTcGVjIHN1cHBvcnQgdG8gdXBzdHJlYW0gR1JVQiBmcm9tCkZlZG9yYSBHUlVC
LiBJJ3ZlIGFsc28gYWRkZWQgYSB1a2kgY29tbWFuZCB0byBsb2FkIFVuaWZpZWQgS2VybmVsIElt
YWdlcyBzaW5jZQppdCBzaGFyZXMgc2ltaWxhciBjb2RlIHRvIGxvYWRpbmcgQkxTIGNvbmZpZyBm
aWxlcy4KCkFsZWMgQnJvd24KCkFsZWMgQnJvd24gKDMpOgogICAgICBrZXJuL21pc2M6IEltcGxl
bWVudCBncnViX3N0cnRvaygpCiAgICAgIHV0aWwvbWlzYy5jOiBDaGFuZ2Ugb2Zmc2V0IHR5cGUg
Zm9yIGdydWJfdXRpbF93cml0ZV9pbWFnZV9hdCgpCiAgICAgIGJsc3VraTogQWRkIHVraSBjb21t
YW5kIHRvIGxvYWQgVW5pZmllZCBLZXJuZWwgSW1hZ2UgZW50cmllcwoKUGV0ZXIgSm9uZXMgKDEp
OgogICAgICBibHN1a2k6IEFkZCBibHNjZmcgY29tbWFuZCB0byBwYXJzZSBCb290IExvYWRlciBT
cGVjaWZpY2F0aW9uIHNuaXBwZXRzCgpSb2JiaWUgSGFyd29vZCAoMSk6CiAgICAgIGJsc3VraTog
Q2hlY2sgZm9yIG1vdW50ZWQgL2Jvb3QgaW4gZW11CgogYm9vdHN0cmFwLmNvbmYgICAgICAgICAg
ICAgICAgICB8ICAgIDEgKwogZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgICAgICB8ICAxMDAg
KysrKysrKysKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgfCAgIDE1ICsrCiBncnVi
LWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgICAgIHwgMTQ4NCArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUvY29tbWFuZHMvbGVnYWN5Y2ZnLmMgIHwgICAg
NCArLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jICB8ICAgIDggKy0KIGdydWItY29y
ZS9rZXJuL21pc2MuYyAgICAgICAgICAgfCAgIDYyICsrKysrCiBncnViLWNvcmUvbm9ybWFsL21h
aW4uYyAgICAgICAgIHwgICAgNiArCiBncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jIHwg
ICAgOCArCiBncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgIHwgICAgNCArLQogaW5jbHVk
ZS9ncnViL2VtdS9taXNjLmggICAgICAgICB8ICAgIDIgKy0KIGluY2x1ZGUvZ3J1Yi9tZW51Lmgg
ICAgICAgICAgICAgfCAgIDE3ICsrCiBpbmNsdWRlL2dydWIvbWlzYy5oICAgICAgICAgICAgIHwg
ICAgMyArCiBpbmNsdWRlL2dydWIvbm9ybWFsLmggICAgICAgICAgIHwgICAgMiArLQogaW5jbHVk
ZS9ncnViL3V0aWwvbWlzYy5oICAgICAgICB8ICAgIDIgKy0KIHV0aWwvbWlzYy5jICAgICAgICAg
ICAgICAgICAgICAgfCAgICAyICstCiAxNiBmaWxlcyBjaGFuZ2VkLCAxNzEwIGluc2VydGlvbnMo
KyksIDEwIGRlbGV0aW9ucygtKQoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
