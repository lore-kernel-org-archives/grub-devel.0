Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP3RZ-0007xl-Ns
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 10:57:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1oP3RP-0007v8-D3
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:57:47 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:31040)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1oP3RK-0007sm-Lk
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:57:42 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 27JEdp0I031336
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 14:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2022-7-12;
 bh=CsnW1qCR26WMbH7IBlq9u4bh7z65cTBmVL/VGllO8g0=;
 b=S4O4JL7Ola3SxkHynX/Sdu7WXiynv5R9XOc+bUeSbMLCVCAI04AV7ub6KSZosXuk3KZ4
 doZdvYR/99tx79tzUskpLaZhQmlVN1cR1MWeFdtIMoKUu6JEkW1Aq4UrW3NdiUYR3FIl
 diARRXH3HtUWQCZfVP90Bai89I+HOQ+raxoCe7OvErligS2SGNGpdMXh5tYbAlkogF3m
 fvUXZ+aSIGaCAHOt3MZFJZUNRKUw2HTRFczO6D64xeGYnSMRNZ0L86I8mNB2r0rXHO7w
 31PTKePYdu1pbfln3Z0Yql/cgiH5+PUoBD7yRCK2RtONeY8+GXVstczkcTIFljj/jxHK GA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3j2cfrg2dk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 14:57:31 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 27JDpqH3026903
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 14:57:30 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2177.outbound.protection.outlook.com [104.47.57.177])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3j0c6fbyj8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 14:57:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Psw3qX1b9201RF2nxazWkSLMSpMcTKyPyMz8jaaoDa8h4YGo42VMs1qKtkURoI5xxFp0PMWKUej/hkZkZL5RLsq64F5pALoZFqD3q8JT0xdab3X0+bj1FSEgwT+f5lQgg3YgGX4dg39W77Sze3BSXr1wQQYu/2vLgTRAWb+AIdoaH6IulU02e6cR1N/7tSMXKMacsUwv5ipXt68qiPzSLU8RIYBML1nRby0YD3UFC/cFLyTkW6eHQQGSSIMsNEm3JkkiCKagAqc9ypZtwe+6DiI4QXPfiiOwlvza9y8RHMqg5n1qVdY7pm26uqM0sjkyVyDxKE0v+P6R5BHYpNWrow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CsnW1qCR26WMbH7IBlq9u4bh7z65cTBmVL/VGllO8g0=;
 b=d4soRsRYdN1Qh1Lq/LyB9IouGIXW5lhUs+yPfm/RbSCpkYFK38RAxmZagqM5I+IBrNNkeIO2k6iXoC3s+1Jtec8B47jn01Eq7FekDsd1EXarCj2GJDiofg+BRh+63xWTZP1MolzYJtlht7E79xChpQi6sNj+tMBmV0x7GotaFvricUSsPLP/FcLccRmzqi1uRWz0Vw0P8ZJswM00t0Pl1OMm68yMN5u9fS+bqqkBMEH41ZOgXAHB9ozF9sHe6wPMIOgKgEfY3AqvZZcxU3epFlC4YIwuB6NqNgKnLHMkr7JgTrKP9lWRerUt4yV1qVhmNk5PB6EGadfXFI0Hb6Jsdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CsnW1qCR26WMbH7IBlq9u4bh7z65cTBmVL/VGllO8g0=;
 b=urlwG+Tov881Ok343BKP/shv6BTbvtMZsHnx55KBW7khLbUgUc4Be3MgrjY4lixdUwT78XPY52gUxXv56IkbPgWyt4O0q541Z96+4qvsnQqc6hZdyMd2iHtvWAVRaZXRkFKgHzk91gal1ahA4Ygfrk4eUUjCRE9aBF/gxVMBShE=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by SN6PR10MB2926.namprd10.prod.outlook.com (2603:10b6:805:d3::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5546.18; Fri, 19 Aug
 2022 14:57:28 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::9d2b:e337:f68c:71ad]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::9d2b:e337:f68c:71ad%4]) with mapi id 15.20.5525.019; Fri, 19 Aug 2022
 14:57:27 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH] fill_fs_info: pass pointer to dnode_end_t instead of value
Date: Fri, 19 Aug 2022 10:57:22 -0400
Message-Id: <20220819145722.31111-1-jag.raman@oracle.com>
X-Mailer: git-send-email 2.20.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH0PR07CA0037.namprd07.prod.outlook.com
 (2603:10b6:510:e::12) To MN2PR10MB4013.namprd10.prod.outlook.com
 (2603:10b6:208:185::25)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 457179ae-7224-4891-48e8-08da81f32229
X-MS-TrafficTypeDiagnostic: SN6PR10MB2926:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 8ZpkH17PP+VFt+edB7Oo0Eg+C4Ant/AO78kwZntb32Sh7YSYtjjNrgPYVC1xY77yJtjaYf8ClS66huBgyBhKov8e5CPjgsAU1Of3CNIZ2edA2VHKpdDqftpR/PfTYv3UNBJL06A+9VScNGDmGAaojAe46tR1JXkxXzyDYFIw/w9ytkoytTULtXhZWO1WMyvIxzUL/JS5a8ayRHcwfn/zg4MyxGi+pGwR5Q9Tjftjsgv1E0n4rIZka+cyHNNZi64vnb51hUV/Wh75L1gwuuwFMcsqsmYsohen3TutmmAoV2a5n6lnU+d8uJl6jKBC4WG71+i45mTvT4oJ3Hc+w/SjSDRZn9yCB2cVQfpd2c7rFwM5i1E+QSwp02/MoBuhQPedDKgKgmHgylxMAu526ioHp1j08mfhX/Ht9QO5YyQRWoOPh0MCMaTHDWViynxfRQCg2vddq42uU14SnPeHqsnKjnAoe7kBnSEXBsRHlI/Ko3KIRAsUDFSJWsvj0q82hpgDffISA0wezJw0jbdKG5otdgh22c0NvCk4TGXOF7Q2pRS2JYTOqJWcRmeJ8UG2iEBPXgoyFZL1dVPquMUgLus0D7reasHkiQL6MiZzhH3pMsJk5IDq/w1ApGo4ZpBHQXNWELQi/Z/K1x7RNyfrBO6ljcWq1AHxKjSMoz+yB23troXkaBnd2Ssbbtub1mncysSGvfYnzCYD+ZRNqEBV2BB828u3q0bU9IKKmbznhuyyMejf78rZp6wEj+GC1ob31mID
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(396003)(376002)(136003)(366004)(346002)(39860400002)(2616005)(6486002)(5660300002)(66476007)(66556008)(36756003)(66946007)(316002)(4326008)(86362001)(8676002)(6916009)(38350700002)(38100700002)(6666004)(52116002)(41300700001)(26005)(6512007)(1076003)(186003)(83380400001)(478600001)(2906002)(107886003)(6506007)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Xzq0ZVs2wOLIlRdrIVf9vbeNWF5K2uJwB/PYpijmEx8yd9qWB5PCItGA3O3q?=
 =?us-ascii?Q?2zLePCs9EvneLxcRE3BQooYb9Sp4wlDKAvN0OW7LRbAo0iodAl1DCSkC1FtY?=
 =?us-ascii?Q?lYKKtncRRxfRiYZt/S/8U5Ca4i4dKXFZq+isYNhYkrwFJp6ziDjrApUhoPrN?=
 =?us-ascii?Q?v/Bxz9yoyO5NmKG7nToG4a9yFzmU7te1RVxcY2XE2y5Uqrt+Ksyi72LFZ/GE?=
 =?us-ascii?Q?jB+09pEeAqErddFax9KUBH3BeKb0p7ghOndMz7s+cc1Hdh3qTXqb44OYOC/9?=
 =?us-ascii?Q?uc7NzKw5k/pBoh0fDm2iC6tt/tP7i6oDi3KTac8hY3Nfm8p4GVucjWygCPW1?=
 =?us-ascii?Q?G5KAOM+9+BBl7YgCbVPCXlXWilPep0CNLx9PhsAtHtXztU5Z5BozP19or08F?=
 =?us-ascii?Q?NgPVpk3gEsfNM9699m5wGjA3SLA/cnXrd+rhGhmF3y0sa+5q0jMOUFUsMby0?=
 =?us-ascii?Q?YTgT4yiNdcFEnSEblmvOGGNGAgmIaiI13GQiNC0pErHa8a9a9arPqagk11Xp?=
 =?us-ascii?Q?Bpc/79MA5Tkl383HvTslOdLFd7Wrhs34md43eUPL6TuzsQIJw9K6djHPddGw?=
 =?us-ascii?Q?fA+Kf+91mLdEElSk/x12f+G7GSkDDsAlGAaw1H60pJNuKmP9JmZTGf/lgl1R?=
 =?us-ascii?Q?s/cfTNNRa8Rt/V0AqzcFPvlhv5tlMr0zKAX+n8NXTlUUuplTybjgrOLCFRHf?=
 =?us-ascii?Q?1vY7bK/y2KtogfyGpub5bgiJRv3rr0HrVit51xplkvi3BYXAHDFWwdBvGDcy?=
 =?us-ascii?Q?2eZZF149w0Nuu28dMDAkk7aWh/jVpLmiGm5D21p93JND6Cp13hhN7bwH+SWq?=
 =?us-ascii?Q?+TnqQoeZsVw0sxAMVhE6SnvZcxzhQed+S6U7lPlpj6rgX1lpXkiIiZt4DQaT?=
 =?us-ascii?Q?x47jcTDHcR0fy/vLlikGRmTVLY8xPT8EMbSf7+Uyqbq5iuwrkjEIBe9P4nt8?=
 =?us-ascii?Q?B0OsZjEojhKYxDfJG3/OnMFtqw1JOsYwopH0wF0uHUgaMdeIsqafcgFoQKQk?=
 =?us-ascii?Q?A3zBNtK5YW9cU9dpxLtEl4Cr9KD2PsLwxpBM3mee/TXv973SmwxeYAYaNwpB?=
 =?us-ascii?Q?KWnO3C65DG4uUz1ph89yi++I0WGuAUwjUAvRfOwSAf+5pf5RASHy7aMU9+mY?=
 =?us-ascii?Q?+lHG4CXJYNNihfJzP2PFih7fHAQe97YzvEefOat1fCXLThy0gchpLuOYNY/1?=
 =?us-ascii?Q?JPYGQb7wsgrBm3X9VRAwY0aJa9q6oTOBdz++ZbBsA27jmRPCVNp9aOPa2nFc?=
 =?us-ascii?Q?K7JVotJf3F9ySN9ffX4Rhfgvz976ODhlg3EobPGG42Ig0wga6I2OCqYjcg0G?=
 =?us-ascii?Q?sTzdS9Mmc6lOzDGJz2tmrnXi2qN4WpN9CHsInNeG9xXEyh6IwwFwKBzjAR9E?=
 =?us-ascii?Q?FHB1ymEPsV3pgWw2/tzErid1ETIkEmlPlMJqn+Dq4RVyQz/qxQJM+IGMkDV7?=
 =?us-ascii?Q?yJdvgapa7ez088HNHIKgFTYod0IMCIa5iICpchZtApIW8zIO7BUig5Wx+kCZ?=
 =?us-ascii?Q?86oliRRmUk4q6AURyIrlu7l6YerifNuw5rszd6J2TprmAQwhyhLV7mtL5T3t?=
 =?us-ascii?Q?/SzTIQ/6YutthGquXd+EsUaNEsNZ9gHrzkCphIop?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: gxmIEVC/Fd0vKC3ExSVLVd5uksYYXqOOfI56V70IJI/scbU8Yeja3bWwSYo031A7/lA5W8cm1zRO0UHcV18zL2AKgIpK4gN4fhMsrYq6h5+OX6o/5eOf2itAOhezJrP2cjtHJEgVbveWwefMgtt9J50Mt8oUfBEhV4sqMsHLFhaw48DiFTx9YMjftCexN8hKII2mBjyRxN9zDsGbmCUVahJkfqAXT4Endz5uaeQt8OeK2gej1foLLsHGrz4DdukcDWxZIbMVVEU4C925+nFzmpoU2Wtne5K4GL5HR62nAxW7gw81J/EqDym8pVjIZiQjbQ/z78Oh1MpVnYTQ/vsdnXDRutExiH82GOhQIhyDyKS7ap+PWw4HcYXsFUVhbLxBU1M2+KlBhmGZi7uMf6FMRt4SRhER0skZOewWlEhNuQVMFAfa3uoNgXX5zwP9ggz+hOX1QrzUalmshrcNz+5Dl3Uyq7+pm2jXQ5VG8lnkySCcDMbgqEKTCf89Ygb4OfyKDsPNCjZoGhjmJ9BU5LpoCLS/ur/ZeONAB4ZSt2CU4cSOYMsDqLmBnvHQB9cdEI+myvSEKaRkOcdRv3MAOGCHUHSza+PQGz2V/jtzvzc5dQxzDGnKaSe6ZSkXTxh+kaXkBVndYH/jrD+8JesKRQU/lUocjcwCj/gWsUhaOCrKMtvaX+h1BFm4DJJH3VSAQeRT+nO4REvqaT/a+urJg9E+Kw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 457179ae-7224-4891-48e8-08da81f32229
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Aug 2022 14:57:27.8700 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y4Knzk0GJQZBKgwL3kykOkpaEg2tFtl9gZGHhCzX+F8U+lU+HkWeuImE7ovANw5YbU53a0/kgqyEu+VaPzoTKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN6PR10MB2926
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-08-19_08,2022-08-18_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 phishscore=0 mlxscore=0 malwarescore=0 suspectscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2207270000 definitions=main-2208190054
X-Proofpoint-GUID: DHaQjCNwa7uGkwKagm7e-__IJ55j3Hcy
X-Proofpoint-ORIG-GUID: DHaQjCNwa7uGkwKagm7e-__IJ55j3Hcy
Received-SPF: pass client-ip=205.220.165.32; envelope-from=jag.raman@oracle.com;
 helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Fri, 19 Aug 2022 14:57:47 -0000

Coverity reports that dnode_end_t argument of fill_fs_info() is too
large to pass-by-value. Therefore, replace the argument with a pointer.

Fixes: CID 73631

Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index ffa0e5863..975c67242 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -3983,14 +3983,23 @@ grub_zfs_getmdnobj (grub_device_t dev, const char *fsfilename,
   return err;
 }
 
+/*
+ * Note: fill_fs_info() uses functions such as make_mdn() that modify
+ * the input dnode_end_t parameter. However, we should not allow it.
+ * Therefore, we are making mdn_in constant - fill_fs_info() makes a
+ * local copy of it.
+ */
 static grub_err_t
 fill_fs_info (struct grub_dirhook_info *info,
-	      dnode_end_t mdn, struct grub_zfs_data *data)
+	      const dnode_end_t *mdn_in, struct grub_zfs_data *data)
 {
   grub_err_t err;
   dnode_end_t dn;
   grub_uint64_t objnum;
   grub_uint64_t headobj;
+  dnode_end_t mdn;
+
+  grub_memcpy (&mdn, mdn_in, sizeof (*mdn_in));
 
   grub_memset (info, 0, sizeof (*info));
 
@@ -4148,7 +4157,7 @@ iterate_zap_fs (const char *name, grub_uint64_t val,
   if (mdn.dn.dn_type != DMU_OT_DSL_DIR)
     return 0;
 
-  err = fill_fs_info (&info, mdn, ctx->data);
+  err = fill_fs_info (&info, &mdn, ctx->data);
   if (err)
     {
       grub_errno = 0;
@@ -4179,7 +4188,7 @@ iterate_zap_snap (const char *name, grub_uint64_t val,
   if (mdn.dn.dn_type != DMU_OT_DSL_DATASET)
     return 0;
 
-  err = fill_fs_info (&info, mdn, ctx->data);
+  err = fill_fs_info (&info, &mdn, ctx->data);
   if (err)
     {
       grub_errno = 0;
@@ -4224,7 +4233,7 @@ grub_zfs_dir (grub_device_t device, const char *path,
       dnode_end_t dn;
       struct grub_dirhook_info info;
 
-      err = fill_fs_info (&info, data->dnode, data);
+      err = fill_fs_info (&info, &data->dnode, data);
       if (err)
 	{
 	  zfs_unmount (data);
-- 
2.20.1


