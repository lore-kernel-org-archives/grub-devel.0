Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72E68C369A1
	for <grub-devel@archiver.kernel.org>; Sat, 12 Apr 2025 03:54:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u3RwU-00019w-Os; Fri, 11 Apr 2025 23:54:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1u3RwS-00019d-0Y
 for grub-devel@gnu.org; Fri, 11 Apr 2025 23:54:04 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1u3RwQ-0006WX-9E
 for grub-devel@gnu.org; Fri, 11 Apr 2025 23:54:03 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 53C3kSgd023461;
 Sat, 12 Apr 2025 03:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2023-11-20; bh=taB5BOgrgK/ka00WSLOiG8urPbSRO
 KqHJXIEJT+oK4Y=; b=lot6RBkUjRwU9XSdwLpX9Wg89NXm1JuCOdQGEBd1LmvJX
 f/5KHQzRGgQAWQAY2lxv2cL+vCQiYmY9ZHFg+r5kb34a5e8bmPH3l6izeAZNIiZV
 5wRnoxDzLXnQnb4wX4qo+oNBb7c8Jik+3kMICcvWACMjYkYsBvs82AcPeKGLJUAh
 CFreCbVirr7TnUgVy8Occv7muGTG6E/lyTABDjNsJ/HJtD4kWQc39hzDUUTELyCf
 ZaBqmLNgcUXxi8nKJ1lK7utXnkFhlAVvRTKD2pKa7UzblAqW9jCHIjQcG0y05RA9
 /WSHvUnkZayBiCLi9o43KBZhKV39+PZ6RgqiYwcRQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45yg6y80cb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 12 Apr 2025 03:53:48 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 53C3rlJ1032186; Sat, 12 Apr 2025 03:53:47 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45yem621yf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 12 Apr 2025 03:53:47 +0000
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 53C3rlbv032151;
 Sat, 12 Apr 2025 03:53:47 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 45yem621xe-1; Sat, 12 Apr 2025 03:53:47 +0000
To: grub-devel@gnu.org
Subject: [PATCH v3 0/3] Add commands to load BLS and UKI files
Date: Sat, 12 Apr 2025 03:53:08 +0000
Message-Id: <20250412035311.3067657-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-12_01,2025-04-10_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0
 mlxlogscore=999 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502280000 definitions=main-2504120026
X-Proofpoint-GUID: WrbNyp4YSI2isoZwGvUE0_263WuyCw2C
X-Proofpoint-ORIG-GUID: WrbNyp4YSI2isoZwGvUE0_263WuyCw2C
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
 pjones@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

djM6CiAtIEFkZGVkIC0tZW5hYmxlLWZhbGxiYWNrIG9wdGlvbiB0byBjaGVjayB0aGUgZGVmYXVs
dCBkaXJlY3RvcnkgaWYgdGhlIC0tcGF0aAogICBvcHRpb24gaXNuJ3QgYWJsZSB0byBmaW5kIGVu
dHJpZXMuCiAtIEFkZGVkIHRoZSBmdW5jdGlvbiBibHN1a2lfc2V0X2ZpbmRfZW50cnlfaW5mbygp
IHRvIGhlbHAgc2V0IHRoZSBwYXRoIGFuZAogICBkZXZpY2Ugb2YgQkxTIGFuZCBVS0kgZW50cmll
cy4KIC0gUmVtb3ZlZCBncnViX3N0cmNociB1c2VzIGluIHVraV9yZWFkX29zcmVsKCkuCiAtIENv
bnZlcnRlZCB0aGUgc3RhdGljIHZhcmlhYmxlICJjbWRfdHlwZSIgaW50byBhIHBhcmFtZXRlciBh
bmQgYWRkZWQgZW51bXMuCiAtIEZpeGVkIGltcHJvcGVyIGhhbmRsaW5nIG9mIHRoZSBvdXRwdXQg
b2YKICAgZ3J1Yl9tYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19yb290KCkuCgpUaGlz
IHBhdGNoIHNldCBpcyBpbnRyb2R1Y2luZyBCb290TG9hZGVyU3BlYyBzdXBwb3J0IHRvIHVwc3Ry
ZWFtIEdSVUIgZnJvbQpGZWRvcmEgR1JVQi4gSSd2ZSBhbHNvIGFkZGVkIGEgdWtpIGNvbW1hbmQg
dG8gbG9hZCBVbmlmaWVkIEtlcm5lbCBJbWFnZXMgc2luY2UKaXQgc2hhcmVzIHNpbWlsYXIgY29k
ZSB0byBsb2FkaW5nIEJMUyBjb25maWcgZmlsZXMuCgpBbGVjIEJyb3duCgpBbGVjIEJyb3duICgx
KToKICAgICAgYmxzdWtpOiBBZGQgdWtpIGNvbW1hbmQgdG8gbG9hZCBVbmlmaWVkIEtlcm5lbCBJ
bWFnZSBlbnRyaWVzCgpQZXRlciBKb25lcyAoMSk6CiAgICAgIGJsc3VraTogQWRkIGJsc2NmZyBj
b21tYW5kIHRvIHBhcnNlIEJvb3QgTG9hZGVyIFNwZWNpZmljYXRpb24gc25pcHBldHMKClJvYmJp
ZSBIYXJ3b29kICgxKToKICAgICAgYmxzdWtpOiBDaGVjayBmb3IgbW91bnRlZCAvYm9vdCBpbiBl
bXUKCiBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAgICAgIHwgICAxNiArKysKIGRvY3MvZ3J1
Yi50ZXhpICAgICAgICAgICAgICAgICAgfCAgIDU1ICsrKysrKysrCiBncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYgICAgIHwgICAxNCArKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jICAg
ICB8IDE1MTkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xlZ2FjeWNmZy5jICB8ICAgIDQgKy0KIGdydWIt
Y29yZS9jb21tYW5kcy9tZW51ZW50cnkuYyAgfCAgICA4ICstCiBncnViLWNvcmUvbGliL3ZlcmNt
cC5jICAgICAgICAgIHwgIDMxNyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKwogZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMgICAgICAgICB8ICAgIDYgKwogZ3J1Yi1jb3Jl
L29zZGVwL2xpbnV4L2dldHJvb3QuYyB8ICAgIDggKysKIGdydWItY29yZS9vc2RlcC91bml4L2dl
dHJvb3QuYyAgfCAgIDEwICsrCiBpbmNsdWRlL2dydWIvZW11L21pc2MuaCAgICAgICAgIHwgICAg
MiArLQogaW5jbHVkZS9ncnViL2xpYi92ZXJjbXAuaCAgICAgICB8ICAgMzUgKysrKysKIGluY2x1
ZGUvZ3J1Yi9tZW51LmggICAgICAgICAgICAgfCAgIDE3ICsrKwogaW5jbHVkZS9ncnViL25vcm1h
bC5oICAgICAgICAgICB8ICAgIDIgKy0KIHRlc3RzL3ZlcmNtcF91bml0X3Rlc3QuYyAgICAgICAg
fCAgIDY1ICsrKysrKysrKwogMTUgZmlsZXMgY2hhbmdlZCwgMjA3MSBpbnNlcnRpb25zKCspLCA3
IGRlbGV0aW9ucygtKQoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
