Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1CSl-000451-BN
	for mharc-grub-devel@gnu.org; Mon, 22 May 2023 16:49:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1q1CSj-00044D-Hn
 for grub-devel@gnu.org; Mon, 22 May 2023 16:49:01 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1q1CSh-0000Yx-Fp
 for grub-devel@gnu.org; Mon, 22 May 2023 16:49:01 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 34MKOJZG011983
 for <grub-devel@gnu.org>; Mon, 22 May 2023 20:48:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2023-03-30;
 bh=qJAMdPTRSNBVucoU3MqEnusplsq8UeKV53SfyJqqQMM=;
 b=gw92WkUoLePvVEfHaqBxtuHTCOUVj2O6b5RQcrYgzZ1mOFo21q2TXZV+dxQZzk3sjyZx
 fM5bW7gAo2W6h4eTk/pm0Z0xAre2C4ReB7ncYRYPQJNADNNPPK6eo/t4xjd4VxiZBzxw
 0+SRGxyqlp/Umfk51G5QSFmVNyw3coevqxX6cmxOIJuuCe6BDWSzUwfXWeoxnvfTaKil
 WcnMVrohRKYCu/GU8IUiRKrpJyMRoRAV9ygQ6IZkjM7lpIWv3wDyslK2Td2iqTTVDHsu
 hl8VxXQmPTjN9NpF9lssFxz8/325bxsUpPu5pEUB23JHNpR1457ka0WQ61GwbZClNH8N Mw== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3qpp7yunx6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 22 May 2023 20:48:54 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 34MJYf6s015787
 for <grub-devel@gnu.org>; Mon, 22 May 2023 20:48:51 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3qqk6hfb8k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 22 May 2023 20:48:51 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 34MKmpWc003279
 for <grub-devel@gnu.org>; Mon, 22 May 2023 20:48:51 GMT
Received: from localhost (dhcp-10-152-9-171.usdhcp.oraclecorp.com
 [10.152.9.171])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3qqk6hfb8c-1; Mon, 22 May 2023 20:48:51 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 0/4] Address coverity untrusted loop bound bugs in
 multiboot_elfxx.c
Date: Mon, 22 May 2023 16:52:45 -0400
Message-Id: <1684788769-21297-1-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-05-22_15,2023-05-22_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0 bulkscore=0
 mlxlogscore=231 mlxscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2304280000
 definitions=main-2305220176
X-Proofpoint-ORIG-GUID: DRR9sjQQ3xGCOZGJCUYL5mERFdFhLarT
X-Proofpoint-GUID: DRR9sjQQ3xGCOZGJCUYL5mERFdFhLarT
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 22 May 2023 20:49:01 -0000

Coverity has listed two untrusted loop bound bugs in
grub-core/loader/multiboot_elfxx.c. They are CID 314029 and CID 314038. After
testing the first patch, the CID changed to an untrusted loop bound for line
244: shdr = grub_calloc (shnum, ehdr->e_shentsize);. I added a second patch to
address this, but after making these changes, it reverted to the original bug of
using tainted data in grub_memset(). The third patch addresses Coverity's issue
with phdr() in grub_memset() and reduces the bug to only having an issue with
using phnum as an untrusted loop bound. However, we can ignore this since phnum
is already getting checked earlier in the function.

I've also bundled a use-after-free patch with this patch set at the end.

Alec Brown (4):
      elf: Check program memory isn't larger than allocated memory size
      elf: Check section header region before allocating memory
      elf: check program header offset doesn't exceed constraints
      efi: Fix use-after-free in finish boot services

 grub-core/kern/efi/mm.c            |  3 +++
 grub-core/loader/multiboot_elfxx.c | 22 +++++++++++++++++-----
 2 files changed, 20 insertions(+), 5 deletions(-)



