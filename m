Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1okQkI-0004DW-16
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2022 10:05:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46424)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1okQjq-00041f-0F
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:05:23 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:33678)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1okQjn-0000eV-Ky
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:05:05 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29HE1fcs004983
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:05:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version; s=corp-2022-7-12;
 bh=5tF+KAXE0nyTT9wT8VWDvOXq1lONiFGo7WmQcZuIapM=;
 b=hu8dtW5KYEsam1/zd4+S1azFnDDhRZxtHDksorGgzhoAw8myn28eI4cZMohTHi75EVDh
 NwaX5aH4A/dKRaVTBGeTRKDSRizrU4XmXfN0b6ZsTjWDFSv1mPCC7j9FDsbwupK/FnDq
 W5yHGHLQ2KHe464HA2pZTrkvXnzou+56o0L1TjURhkaaJBTYiawKziWt4tFqk7E005O6
 G+mgeo6BGAJtp+RN3s5fIKxFexe3iB25vxZwy8qBaPHhdWMqEdY7nHOY+eCVXoPdMCK0
 nx9Z6a4UXJS5fQGXTOwNvTYd248LwHCtI1tyldK3BEeSdWsEgAOC5uWQYREgIm9XuBIk qw== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3k7mw3bjkx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:05:00 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29HCXQfF029845
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:04:58 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2169.outbound.protection.outlook.com [104.47.58.169])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3k8hu4wdre-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:04:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mrg6VsCFYyP9iNZM4ME51hMI8kjTZEC/hNdocHCnec6+LTGLAe97aJBJJDKjKSc0JtY7IS0aSv16n608uARc3gPyxjTpOvSOVy0avGTdHjjEiqG25bW1mnS1S6QbHJIfQrylzKQYvI08F7QfQr/Cgg/QlURq0AxOgzUrRuJo0vd1VGcb4O0sbgDeFS/iDQuZvEBzJv0MUTViym1JeYsUuT2l0z7+EAR+gptY5+jU5b9QfGWPwIlbJCLSbUn6mlkQuHwQHd/R329XXdH1nSI3AZPCzdnoPWgktymVVKHdAYAcHUvRvEjJAIQauwd9qjZNZiLfZ0CwV2XtyR9f3cJOdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5tF+KAXE0nyTT9wT8VWDvOXq1lONiFGo7WmQcZuIapM=;
 b=L5oCQ/CHTzVXxXBhhDcIsQKFzrOsKX7K6GmecUDE5emG1dmzJ443AZF1g/utSWJDqp0WCiQ4UZ8stVCKTUs+fcpkj3lFZsN9VbKVYdQGNEJZHmHDIcoqTARtPd/UfSHiL8lcX3LxyhHPe/zx7Z931JhjFJYI80ZP/5NleL0Jaa2d85hphT5zAtWEZ9zrb3Xe2gqy+tuE+87yCj/Li4AqwTy/56lw+mOP3VT/AlJh+LNIvw2JktHEvGb4UR5flLJX62jzODdDYxj883u/IIDNZz3W4DkhyMn2nZswzNYox37mxIOSWg1WlZpfDm2b+xlwp8DYtbvNVTNO86yBcZr8MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5tF+KAXE0nyTT9wT8VWDvOXq1lONiFGo7WmQcZuIapM=;
 b=qq08/3BRGawNrQjRIUfDBDrHbZEdiyLbdV6NVNoOPKqZnXleazEILwogPKlgBEmI3nti4pBE1AZi9RD66YBcfwyV+ohzBk833ufjzaBO7z/RlRiqavZJ9VdVTn4GNhfUYimoK9LLviT+Xf0JkQVI/J2oLNTjzcf1vKEU3wKfKJs=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by BLAPR10MB4834.namprd10.prod.outlook.com (2603:10b6:208:307::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5723.30; Mon, 17 Oct
 2022 14:04:56 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::fb75:60fd:c5d3:899c]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::fb75:60fd:c5d3:899c%5]) with mapi id 15.20.5723.033; Mon, 17 Oct 2022
 14:04:56 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com,
 ross.philipson@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 1/2] zfs: dnode_get_path(): update dangling dn_new pointer
Date: Mon, 17 Oct 2022 14:04:38 +0000
Message-Id: <54fe0c0b3437b6cd7829e800515eb1bcf65be993.1666015159.git.jag.raman@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1666015159.git.jag.raman@oracle.com>
References: <cover.1666015159.git.jag.raman@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0043.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::18) To MN2PR10MB4013.namprd10.prod.outlook.com
 (2603:10b6:208:185::25)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR10MB4013:EE_|BLAPR10MB4834:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e42c24c-d2ce-4d53-6af9-08dab0489237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 0xFHBr9DWt/9xKJ1UM6rtCBt9PljFP8WG2VPRkwYu2Wffn1sXTFHC507X8BlXEJYYdiy+4mtIwmR/9cPjun+cXOeqoqi/C66CreFS9CvA+H45TMwUE2xP4dv8J+dfrxSiVsx/pIUhIRFSJcxzknJSpA7Fozpvnu96HvK6Svz+IynJsWbbNssgPxq4aI1zmgEuunU5MQK0ASSDz0clxQdxA0Ews7OBChdDgrT14BgmEGGjkHLYH1gmiQwJWPXAtgSsLIQ567B/hY8tvvN9sC91pfnr8S0YgmaxOjh4mMBSnHHTiAerfTkh/5wH8x0EtdXcSxkicSyukPkrzOVkF7Avb3qQm/SPsMQFoIm8//Ziff+zcGDTR6uuZGrRDy6bZjy33qZhN8SyPfG1RI1ApafeMqhKvNtBFA88FbSCgVfBrAKuDjEogla2mbk9Io2g5sAXh8AvtatU7S7UFnns8YKnNh5UBMBSE7659aYp9IpMO7JQurbXhfLjYxwQLS88YcgXE/L+IKQSYvQ8hRfrfKVp9ERiYJ+PSSNrWnSNWQ69pUJijw7vF/nnTWGOlb9NrE7ZL02E5qiFMkNQV171/vFsZnf6PUJSjNDldl/l2X1VQ0/p1pjUrf2vX9v9EnTODZy+HRGYcI93OkkyuMSslEv9OzlMTNSyC51/+NWbz0/UGeqIuV68SbCqGp/4fMiZzpzwS2QKpFSO+yDH1T7nQritw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(376002)(366004)(396003)(39860400002)(136003)(451199015)(316002)(6916009)(186003)(36756003)(2616005)(6506007)(4326008)(2906002)(8936002)(26005)(41300700001)(86362001)(6512007)(107886003)(66556008)(66946007)(6666004)(66476007)(8676002)(5660300002)(38100700002)(6486002)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MzVvA7FJBm9/Rgv4rlg9QNiAtZNKJoyim2O6dpkDwiNNPLzzJlMDFY60drZ6?=
 =?us-ascii?Q?rACeD2HDVmRv9h+8kT7NKEFXKz8aQkpBPd/rDdy0/jDxHLKIiIQEmTPaSBYv?=
 =?us-ascii?Q?+Nk5m/w3P2+OdTIE05TLwh4OOkelsKtgazdXLVwbt/TBdCxnTqWQXmOtPiRX?=
 =?us-ascii?Q?ioqT0imTEyJa7/TdJ6rT7KRJpidypq36KDgpS3X8Qm9xS6Jz92wqM/5WdGP8?=
 =?us-ascii?Q?saP/uTu6NvOw09V0fSOUKH3GIRjcTySLds8tDM+cX4onrFuQs+s0OI4DPUex?=
 =?us-ascii?Q?mlvvHlpgbR2HpJBWcRop8vjz/44Op8e/bT84EaZqTV7H8ekhhbmPFzWH0CqW?=
 =?us-ascii?Q?7Z26l3l7Un6IigYUjB4NvHGEyxsKx5+SoyUmuQAlpMNACQsmtD5J1qHCDqI3?=
 =?us-ascii?Q?vbV0pYZDTzRFdnzcpDrScJME/MXtpUkHmrrpD+QZCIgcboJApEzlOKH3ELk4?=
 =?us-ascii?Q?bCkOZW1j8R1ROql6xI6GiLQl/yb3RZ3tNadkf8K+Hins1B70Hy9j3MiDsS9B?=
 =?us-ascii?Q?DiMwPbtcyIpVBhpO1UBbI3otF7rxR5z95iSqGoLje9aMcaq4qZ8sWqaaPv3D?=
 =?us-ascii?Q?HXBGyqYwgim9WrgU/Uys9HfB0OGv3DK/cUlUG0Y758hlDGS9rMV1Vc+Zi78I?=
 =?us-ascii?Q?mqGoq2wUP+OeyBt+MBf02nc7pGlu3C9tvg14BLNr2hx9g0NgFHEji/TDzn+x?=
 =?us-ascii?Q?DoKApTVlU7ZhdpQdOIgVoatSsIBKWgQKi45+efpvof/eOhnRR5eB6TlLrnu6?=
 =?us-ascii?Q?U0xE1q6X/cSLoW5CHflIfV0xzwqshY7YMY9/mMP19/WZFCj0dhbLer6Ow7Bd?=
 =?us-ascii?Q?/p8GghrdeRYg5Im5RFv5VVMfEewKdVk/JXDQFB+jaF/3GkDQ6hwGaxRt7zY4?=
 =?us-ascii?Q?Y9HYHUdL2kM8NJWMIGps12Xyr5M41gOAbFbHf8Y/1XZSG8PhMSkTRYWsDhhc?=
 =?us-ascii?Q?RH30g0uKB/NYLlND/6gHpCEZACCWj0VEaPeUyMXuYFv+GFP6bpXzqpRLpWpk?=
 =?us-ascii?Q?hjgRxm1ZAakhiLwQAeuHMFIGIb2GorWcMCIlnT0BsiJQMFsGTAZkw7pfJ2xZ?=
 =?us-ascii?Q?mMZLe2m9p1XU//8LaV/xdYP9kw7bTFf5ZqtFDCzfD66/K2YQiRxAeg9//yig?=
 =?us-ascii?Q?r8+leqg/bO2jQK4fGlSQbcA0MutVPLtkzm3uRAi1OZWJchEoyZ/zlJH4aRvV?=
 =?us-ascii?Q?SVcMN4uXLnPIiSamHogRJ0WnXuBjKj5cid6f6t877H1bMK88ZdXxZGsiFaqL?=
 =?us-ascii?Q?YBYwMII3AyLs/ljIXpEcTRQOxp3ohy4uVutI8txVXDrYR9FJBoIuyNUGDzmN?=
 =?us-ascii?Q?0xg2yWDKC0I9yLd5dgHpFIEObT8uOcueFFzkEDA4MmKUsAxod5kJSIq+Xy6E?=
 =?us-ascii?Q?Qd0bslY9Jjvp+kJGNYED7aKarWQttCIf5Ezk9cGz91jP6r3BheMOLmgja7aF?=
 =?us-ascii?Q?Thi+IB1PMB9auobku4CPI2dt3bGFrudOJHGxY3pYDXYyR/FwudpLAgDEcHnI?=
 =?us-ascii?Q?MiCZMtaltezLbmP3kkmxZWsaeKGrTvQKH2Dp3raA2TdE+bhBixIawyhDZY4H?=
 =?us-ascii?Q?lRaSZk5I86ouOMAzGyKLsrUbFplJIuIIt2ciBubj?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e42c24c-d2ce-4d53-6af9-08dab0489237
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Oct 2022 14:04:56.6085 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ibILOeBbvx5OVUakxl5F0rJLY6Y8T3Uoqc+Aoi8rigINLyZu0IsVsNyqscwgnEZu679ae1HClfbcFAzd+nzY9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4834
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-17_11,2022-10-17_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999
 malwarescore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2209130000 definitions=main-2210170081
X-Proofpoint-ORIG-GUID: 6QvKgXRu0U2tGEmWosPLLCcdi1O3gBKz
X-Proofpoint-GUID: 6QvKgXRu0U2tGEmWosPLLCcdi1O3gBKz
Received-SPF: pass client-ip=205.220.177.32; envelope-from=jag.raman@oracle.com;
 helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 17 Oct 2022 14:05:29 -0000

dnode_get_path() traverses dnode structures to locate the dnode leaf of
a given path. When the leaf is a symlink to another path, it restarts
the traversal either from root or from a different path. In such cases,
dn_new must be re-initialized

Passes 'make check'

Fixes: CID 86750

Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 24b6533dd..90156d98b 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -2936,6 +2936,8 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 		       grub_strlen (oldpath) + 1);
 
 	  grub_free (oldpathbuf);
+
+	  /* Restart dnode walk using path of symlink */
 	  if (path[0] != '/')
 	    {
 	      dn_new = dnode_path;
@@ -2948,6 +2950,7 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 		   dnode_path = dn_new->next;
 		   grub_free (dn_new);
 		 }
+	  dn_new = dnode_path;
 	}
       if (dnode_path->dn.dn.dn_bonustype == DMU_OT_SA)
 	{
@@ -2999,6 +3002,8 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 			   grub_strlen (oldpath) + 1);
 
 	      grub_free (oldpathbuf);
+
+	      /* Restart dnode walk using path of symlink */
 	      if (path[0] != '/')
 		{
 		  dn_new = dnode_path;
@@ -3011,6 +3016,7 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 		       dnode_path = dn_new->next;
 		       grub_free (dn_new);
 		     }
+	      dn_new = dnode_path;
 	    }
 	}
     }
-- 
2.20.1


