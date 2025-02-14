Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 735E1C02198
	for <grub-devel@archiver.kernel.org>; Fri, 14 Feb 2025 16:41:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tiyke-0000i3-Lx; Fri, 14 Feb 2025 11:41:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1tiykd-0000hp-ES
 for grub-devel@gnu.org; Fri, 14 Feb 2025 11:41:15 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1tiykb-0003xZ-0Y
 for grub-devel@gnu.org; Fri, 14 Feb 2025 11:41:15 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51EGBXLj020680;
 Fri, 14 Feb 2025 16:40:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2023-11-20; bh=jHBJYdMHgEmcUwd5sVV+LQqL5d1qK
 astfGXpTsgmwqQ=; b=MLeeuDV/OQ1HzhGTCXYmEhG9o/5+czHc+ghPlEGPS1pPE
 iXyMYfnyZcT7OKyQKB39R9ZUwJZUy2wWrGN/7wDXzQMmNToUQ2vQ5Y+9WNE23XKA
 DlBerOjSG0EPKB+XIKOfgBfC5SL67Rb/UoSEDwa9QhwsU3hIwaPF2DvAW7T6lttT
 rYihzyRbIL6WOd5a7xXeE2cEyT624Y/NWp02NVkfxETBoDolSS1eHuXdpdufFD0Y
 JpUa5L0CtspYBMJmcNNoSyIdJ7NlS5Rnx9GtP5RqtDsDerFRwdrQnqSWyAcL9ART
 7nC35t50+NLz16IOdZzVvpy9S2Ny6k+PdRBqj8hEg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44p0tnbyej-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Feb 2025 16:40:58 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51EFpngN014121; Fri, 14 Feb 2025 16:40:58 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44nwqdep8s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Feb 2025 16:40:58 +0000
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 51EGevfC034469;
 Fri, 14 Feb 2025 16:40:57 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 44nwqdep7t-1; Fri, 14 Feb 2025 16:40:57 +0000
To: grub-devel@gnu.org
Subject: [PATCH 0/3] Add commands to load BLS and UKI files
Date: Fri, 14 Feb 2025 16:40:42 +0000
Message-Id: <20250214164045.1238572-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-14_07,2025-02-13_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 mlxlogscore=999
 phishscore=0 bulkscore=0 malwarescore=0 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502140117
X-Proofpoint-GUID: P0duEmg5YLa4toDlrajFrjf1C9mgqiZt
X-Proofpoint-ORIG-GUID: P0duEmg5YLa4toDlrajFrjf1C9mgqiZt
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 pjones@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXQgaXMgaW50cm9kdWNpbmcgQm9vdExvYWRlclNwZWMgc3VwcG9ydCB0byB1
cHN0cmVhbSBHUlVCIGZyb20KRmVkb3JhIEdSVUIuIEkndmUgYWxzbyBhZGRlZCBhIHVraSBjb21t
YW5kIHRvIGxvYWQgVW5pZmllZCBLZXJuZWwgSW1hZ2VzIHNpbmNlCml0IHNoYXJlcyBzaW1pbGFy
IGNvZGUgdG8gbG9hZGluZyBCTFMgY29uZmlnIGZpbGVzLgoKQWxlYyBCcm93bgoKQWxlYyBCcm93
biAoMSk6CiAgICAgIGJsc3VraTogQWRkIHVraSBjb21tYW5kIHRvIGxvYWQgVW5pZmllZCBLZXJu
ZWwgSW1hZ2UgZW50cmllcwoKUGV0ZXIgSm9uZXMgKDEpOgogICAgICBibHN1a2k6IEFkZCBibHNj
ZmcgY29tbWFuZCB0byBwYXJzZSBCb290IExvYWRlciBTcGVjaWZpY2F0aW9uIHNuaXBwZXRzCgpS
b2JiaWUgSGFyd29vZCAoMSk6CiAgICAgIGJsc3VraTogQ2hlY2sgZm9yIG1vdW50ZWQgL2Jvb3Qg
aW4gZW11CgogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICB8ICAgMTYgKysKIGRvY3Mv
Z3J1Yi50ZXhpICAgICAgICAgICAgICAgICAgfCAgIDUzICsrKysrCiBncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYgICAgIHwgICAxNCArKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jICAg
ICB8IDE0MjYgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysKIGdydWItY29yZS9jb21tYW5kcy9sZWdhY3ljZmcuYyAgfCAgICA0ICstCiBn
cnViLWNvcmUvY29tbWFuZHMvbWVudWVudHJ5LmMgIHwgICAgOCArLQogZ3J1Yi1jb3JlL2xpYi92
ZXJjbXAuYyAgICAgICAgICB8ICAzMTIgKysrKysrKysrKysrKysrKysrKysrKysrKysKIGdydWIt
Y29yZS9ub3JtYWwvbWFpbi5jICAgICAgICAgfCAgICA2ICsKIGdydWItY29yZS9vc2RlcC9saW51
eC9nZXRyb290LmMgfCAgICA4ICsKIGdydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYyAgfCAg
IDEwICsKIGluY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oICAgICAgICAgfCAgICAyICstCiBpbmNsdWRl
L2dydWIvbGliL3ZlcmNtcC5oICAgICAgIHwgICAyOCArKysKIGluY2x1ZGUvZ3J1Yi9tZW51Lmgg
ICAgICAgICAgICAgfCAgIDE3ICsrCiBpbmNsdWRlL2dydWIvbm9ybWFsLmggICAgICAgICAgIHwg
ICAgMiArLQogdGVzdHMvdmVyY21wX3VuaXRfdGVzdC5jICAgICAgICB8ICAgNjUgKysrKysrCiAx
NSBmaWxlcyBjaGFuZ2VkLCAxOTY0IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
