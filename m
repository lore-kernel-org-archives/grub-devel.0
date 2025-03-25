Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D9E2C36008
	for <grub-devel@archiver.kernel.org>; Tue, 25 Mar 2025 07:16:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1twyVs-0005uR-Qv; Tue, 25 Mar 2025 03:15:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1twyVn-0005te-Ql
 for grub-devel@gnu.org; Tue, 25 Mar 2025 03:15:48 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1twyVl-00053b-CD
 for grub-devel@gnu.org; Tue, 25 Mar 2025 03:15:47 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52P2txa4032157;
 Tue, 25 Mar 2025 07:15:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2023-11-20; bh=axbRnsE/2D0bbBxh+4WIMwZDs+xlN
 jEDEsc1Wz3H214=; b=HFMbCbrOWWcb68cDg6OiCndKBpKmF4jZgM37uJCT4uh4/
 6DL2XSA87aYekVP1R8M0rEemWWt1yTZU+sJQiE9cHlhpsGcuaIxI+I5XOuUA3edu
 6aLeDon5SvwiGtdX5BuU5tFMZywSobs0KvZOsLhpvG/ndbYuy+hTlYCWa7daweS5
 07Hqll+F/uixcRO1eSchIMX51vO0rM4ZvVQqqP82+EhCiWwQnuU7fiSq2CmMxJI5
 FhIhg6V+NVuWoyat6qzAQNX0wr/nxTtJy+5bR58x2X4bCLF/KhMQZ9SWxXVxE41v
 gw8+debI2Bl2xxu5/lf2kOp2h/82J8hawOIN4+p9Q==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hncrp8nn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Mar 2025 07:15:30 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52P5htdD015168; Tue, 25 Mar 2025 07:15:28 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj91es23-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Mar 2025 07:15:28 +0000
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 52P7FSkg002407;
 Tue, 25 Mar 2025 07:15:28 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 45jj91es1u-1; Tue, 25 Mar 2025 07:15:28 +0000
To: grub-devel@gnu.org
Subject: [PATCH v2 0/3] Add commands to load BLS and UKI files
Date: Tue, 25 Mar 2025 07:15:13 +0000
Message-Id: <20250325071516.1239583-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-25_03,2025-03-21_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 adultscore=0
 mlxlogscore=999 mlxscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503250049
X-Proofpoint-GUID: cfl8FdNEUiMQdnLtvUeqlETQTq-d6w1d
X-Proofpoint-ORIG-GUID: cfl8FdNEUiMQdnLtvUeqlETQTq-d6w1d
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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

djI6IAogLSBJbXByb3ZlZCBmdW5jdGlvbiBwcmVmaXhlcyB0byBpbmRpY2F0ZSBpbnRlcm5hbCBi
bHN1a2kgZnVuY3Rpb25zLgogLSBBZGRlZCBlbnVtcyB0byBpbmRpY2F0ZSBvdXRwdXQgZnJvbSB2
ZXJjbXAgZnVuY3Rpb25zLgogLSBTZXBhcmF0ZWQgYmxzIGFuZCB1a2kgY3JlYXRlX2VudHJ5IGZ1
bmN0aW9ucyB0byBpbXByb3ZlIHJlYWRhYmlsaXR5LgogLSBVcGRhdGVkIHVraSBjb2RlIHRvIG9u
bHkgc3RvcmUga2V5dmFscyBvZiBuZWNlc3NhcnkgUEUgc2VjdGlvbnMuCiAtIEZpeGVkIGEgYnVn
IHdoZXJlIGFuIGV4dHJhICcvJyB3YXMgYWRkZWQgdG8gdGhlIHN0YXJ0IG9mIGtlcm5lbCBhbmQg
aW5pdHJkCiAgIHBhdGhzLgogLSBSZW1vdmVkIGV4dHJhIGNvbW1hbmRzIGFkZGVkIHRvIGdydWIg
bWVudSBvdXRwdXQgZm9yIGJscyBhbmQgdWtpLgoKVGhpcyBwYXRjaCBzZXQgaXMgaW50cm9kdWNp
bmcgQm9vdExvYWRlclNwZWMgc3VwcG9ydCB0byB1cHN0cmVhbSBHUlVCIGZyb20KRmVkb3JhIEdS
VUIuIEkndmUgYWxzbyBhZGRlZCBhIHVraSBjb21tYW5kIHRvIGxvYWQgVW5pZmllZCBLZXJuZWwg
SW1hZ2VzIHNpbmNlCml0IHNoYXJlcyBzaW1pbGFyIGNvZGUgdG8gbG9hZGluZyBCTFMgY29uZmln
IGZpbGVzLgoKQWxlYyBCcm93bgoKQWxlYyBCcm93biAoMSk6CiAgICAgIGJsc3VraTogQWRkIHVr
aSBjb21tYW5kIHRvIGxvYWQgVW5pZmllZCBLZXJuZWwgSW1hZ2UgZW50cmllcwoKUGV0ZXIgSm9u
ZXMgKDEpOgogICAgICBibHN1a2k6IEFkZCBibHNjZmcgY29tbWFuZCB0byBwYXJzZSBCb290IExv
YWRlciBTcGVjaWZpY2F0aW9uIHNuaXBwZXRzCgpSb2JiaWUgSGFyd29vZCAoMSk6CiAgICAgIGJs
c3VraTogQ2hlY2sgZm9yIG1vdW50ZWQgL2Jvb3QgaW4gZW11CgogTWFrZWZpbGUudXRpbC5kZWYg
ICAgICAgICAgICAgICB8ICAgMTYgKysrCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgICAg
IHwgICA1MyArKysrKysrKwogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICB8ICAgMTQg
KysKIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyAgICAgfCAxNDUzICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwog
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xlZ2FjeWNmZy5jICB8ICAgIDQgKy0KIGdydWItY29yZS9jb21t
YW5kcy9tZW51ZW50cnkuYyAgfCAgICA4ICstCiBncnViLWNvcmUvbGliL3ZlcmNtcC5jICAgICAg
ICAgIHwgIDMxNyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBn
cnViLWNvcmUvbm9ybWFsL21haW4uYyAgICAgICAgIHwgICAgNiArCiBncnViLWNvcmUvb3NkZXAv
bGludXgvZ2V0cm9vdC5jIHwgICAgOCArKwogZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5j
ICB8ICAgMTAgKysKIGluY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oICAgICAgICAgfCAgICAyICstCiBp
bmNsdWRlL2dydWIvbGliL3ZlcmNtcC5oICAgICAgIHwgICAzNSArKysrKwogaW5jbHVkZS9ncnVi
L21lbnUuaCAgICAgICAgICAgICB8ICAgMTcgKysrCiBpbmNsdWRlL2dydWIvbm9ybWFsLmggICAg
ICAgICAgIHwgICAgMiArLQogdGVzdHMvdmVyY21wX3VuaXRfdGVzdC5jICAgICAgICB8ICAgNjUg
KysrKysrKysrCiAxNSBmaWxlcyBjaGFuZ2VkLCAyMDAzIGluc2VydGlvbnMoKyksIDcgZGVsZXRp
b25zKC0pCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
