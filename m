Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NF-00046x-Sn
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33458)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9ND-00040C-Vm
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:56 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46656)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N7-0008UM-21
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:55 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Pxp102000
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=O/3UwsaiVTqRQoFUxsuuwbshEIAyBZfELKOSbnJfKOM=;
 b=DLIpBAtrKdrkQz1hF+Potd99YWQsAVtoz2frFMM/G1SSufJ37BMkLBl7ONhyD1bFJ6Lg
 SeEhlE3cYhjdQ5KKLq8lyAokhIdVbgMgxddiI6KulxBYQLASotMjEtNf8HNXYfuH6svU
 8O3erEpSvi3LuVpQwqyjEbA+5urmaP6QhYeGMadmbdOuIqDi6CUKw6CcGH7Z8ep2EnGw
 0LAzwgG9PtypltgIGFfeT89NqCQZ0E32RQ8cMAMSGVi+QJqHw9mbNDuj1DD08ndbB56B
 jJsDPidtDKwQhDk4GLw+a3+BTaRrIE7bJxKgUQvsJrlY41fHpH/oWfNN+ZZJpseT/wN/ rA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kju-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:47 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u7177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:47 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-7
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gmZZsGsSQiQn1jPA3Tg8rgiKM01fKel7iCBGC5g9Ku0L8r1QMreAhgzHidfZyli4PniEfmSBBSUUCZuI7Y8fwK6m02/4NJB6ApRdWD5tV7fO3X0vDoKHDzyCaDVN3QqzV0KTVCdkoLdI5G15CPsH+m+sVA1qd8Siug0PGxO7GxhFKAwyr49yyWkYfWxrqrTGXbWAsqjsq15GbtxVBzsuQm1Gca++bJyHtyIE+baSOTluTx2dRDjQSbVk5LUP07GHUnfEszKa3klQqfXMFTs9XaM21hU6s50xus/6hH9DSfmOXIJ8LM1itlVN8DGsX8ciyM3qEt6/Kc+XF8qqmJdISg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O/3UwsaiVTqRQoFUxsuuwbshEIAyBZfELKOSbnJfKOM=;
 b=YU/+A+UJ6PXZMSjZs0Nge+Ct8a3pqxJXzHhshNoeQ8llFcHDKR6r0I1sC6ycyc8cvN6T7JFsw26toN3M48A9oVT9sGBg3AEhlu/45e3B6zFBnGC0nLEKOtlFMKZILNnmCoPOUkVHVJekfDUeliUJC18vIZgSHGce4UDbg0B0BHiqtkUfgI00a7dTF7QzJJfozDRHVeiw+8Xhbv25DZjK1OVYoc6DHkIgM/rHBU8/KL9ow0lHD9Up3M5kJVScQh5uX6aQOUY4fEiEUjE1og5tYUUi0qOx9HjgzFy4XTWK3D7SYg+KN2EFsPKCeDrxnY8aG9eYq1KuNCBITHnagaZkxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O/3UwsaiVTqRQoFUxsuuwbshEIAyBZfELKOSbnJfKOM=;
 b=uerCb+fakNGaRjRRN98hnjwZ68xqKsMQbcUCay52yig8UY3eoD5X0Q2fZZgRkW9nfA4VfpTCurEXvfAg4MkG4WfQCsqDedBf1dqfLEiz4Un/P26cj+hE4PiqlnC8Vz/ZCfihov2oH9vAyC16xodorm4iTE+FNsImFa+NK6JhPVI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:46 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:45 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 047/117] video/efi_gop: Remove unnecessary return
 value of grub_video_gop_fill_mode_info()
Date: Tue,  2 Mar 2021 19:00:54 +0100
Message-Id: <20210302180204.23887-47-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:03:18 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e008156b-6f73-4421-1be8-08d8dda575d0
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51924936D83CA8B1B7784DADE3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4941;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2ShihntIbFp/6SLJkxz8sZaTpTj+YhilLb/0aXxOophvo+Gp7Yi7aYeu11OL3fRQBbnmcu185BdzF21WI5sKlkt/wZwY6cBuNdiCmUWcNaePVFMaE1CuatD2fP3szl42a0R6yEs1wWmUFg6alJyaJ/V8AreNQeZ6S2gowCSP4t1alo8gQiky3pTn4aPHNc5COYqyLUJXGh+hlc5g2dpjqkMdfp1iGNIlJnexM7ha59MTuETyqR/f6maQR0b5dMir7jnkFoz54kcoW4tLYs/H+urpX7i1te8N0CFhhSasmjo/zGKXAnc0c2fp/KALWmNjIXuPh9H09Hnfao3jEvCzJiHTscxIo4CLr1yu+oc3j+ksoRhK4Q15wFKM49a+gM1sQ3OdrTOe6p8+7VtFFNRwVfywQSXFQLOxdmrwYdCo5bm+2unWIOSxeubijAyFlJ1jI0v8A2kXlhyAql3PC0q0pC/xKmcEkgByg0MzW0AvsQX2Ej45apKoyF8pH6AgDLDo9yUfGYbm7GkKUMdHHXRmiw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?O8iKKg+UpHd9K11BmFHgFI8djmCh22AKLDL0t2RI7fpDNxGTSiQb6swQNDgF?=
 =?us-ascii?Q?pJ1+Zw789n/yV3tKLTMatVc0J/VlKPH8y3KpX635xaMzAG9BLNR0wLZwF4q8?=
 =?us-ascii?Q?2i3GTWm//9hjFuSzW/Wrgxyra+HL0NXmCk92zV71cQ/loo2HpNA+oAtTfYn6?=
 =?us-ascii?Q?S43zWUNoCdhOCQ559/yW7ehtadioWjK8U/HtQzJGGDCGKYF/mObqvObpeSIV?=
 =?us-ascii?Q?VcroTzlW4DmB/YZcHZ79gRJU3c0IYqx1/KMlptLdMPYlejGglAcsT9pVpnT6?=
 =?us-ascii?Q?lKPD5yZmj4Uz+yS5uFk3jc0OrV76Oozj0Dvv9crBpnpw6zn49lzsxRwKISFp?=
 =?us-ascii?Q?bcVwzWsRQkGQ8sKlTb4dYp+Bq97QNrLOzQThbfRComa/MAgpWQRpWT4zF70L?=
 =?us-ascii?Q?ZdUnOF6Jj04V8UqzqSEAe0I4olyYb35TJ1rEuzJmy9CPIOniK38BHslzYcX0?=
 =?us-ascii?Q?m04hyDPZ5h8X6wEIpIg9pO14XfAHZoSdNlHzpUoT42BJIUKqHebfgLB4TOW1?=
 =?us-ascii?Q?BjrmQ897nqPW55+eKHwXLfaNKoYBmUdd+msY+EZ9tFIDj75rp010Ghzw2IqF?=
 =?us-ascii?Q?d/ZBH7VDHSqTtlD7sc4Stpje8g1qzB/fuo9exn8tZb6yTpZ7lEAgTOPBkBCU?=
 =?us-ascii?Q?XUgDvet7V19FGR4CvLzGXxUH4yOx2/MBxagk2iyAZPWWB9C5bjtVzUIOvOJ2?=
 =?us-ascii?Q?m6v/CHeTv5IrL8B5Qqbq9tTbErbZUNHZSJYBi4x/TdRGPKz+8ZnVAMtK7tn1?=
 =?us-ascii?Q?i/sGR6I0MepQdP+UzKsnTbfMAm2EbHJyz5ttVSqE1m9hSQ1rQaB9SyhregqJ?=
 =?us-ascii?Q?Me/DZI9z2RgujUxhPhgtKmtyt3C7Ipf5GWtahUUFvqhfkkuWfi6oa6sro/64?=
 =?us-ascii?Q?KqFrPffiZVZo1AvwX3ECjo616CIiE0gQqxxDjUYDCVIeV55aAky6sNnwUfmX?=
 =?us-ascii?Q?0GYbBWZngTQym2wxYjy7C8m/Yp4kNoJ3KdmLmTiPWS98B+lyh2EyJP+Ff/c8?=
 =?us-ascii?Q?S2D2o1RppBEPB7lWJHhwPc39sbQqPY2YBx5xBIdhmu+iBfNQQ5zTWwf7dgi+?=
 =?us-ascii?Q?YLzDpBwduSUZmayq4nLy6Vm/hUKPzQvf+7JEmxzAxsEekCsGb/D9Qv8hD6u+?=
 =?us-ascii?Q?zqAc0ioz81r/woHJPE+4wRQT/WlJrzWamgQVgi8RbIyHd0pcI8nBcTXSsvH8?=
 =?us-ascii?Q?nkoZr4nOjQr5Bh4iBXFJmNMuKRzF37RlfV0xaqbrfVA133w5lU6B5YGxS2iS?=
 =?us-ascii?Q?kmbTFomKAGUQUmq9SN3hq7+1yrDyF6FW/qp5ewlHjPVFjRsn0gc2aYwnmEPX?=
 =?us-ascii?Q?18fM4+VZ/pF97ozUv1ReGh9I?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e008156b-6f73-4421-1be8-08d8dda575d0
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:18.9869 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GpFOOBg/SrQXVd4WgPLDJWFpzJdwm/JmIikIUjEkNb7kZX7zKO+Y2sW0eCZw0ooo7fGvblOSquly8dZje3acdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 suspectscore=0 adultscore=0 malwarescore=0
 mlxscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Mar 2021 18:03:56 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The return value of grub_video_gop_fill_mode_info() is never able to be
anything other than GRUB_ERR_NONE. So, rather than continue to return
a value and checking it each time, it is more correct to redefine the
function to not return anything and remove checks of its return value
altogether.

Fixes: CID 96701

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/efi_gop.c | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/grub-core/video/efi_gop.c b/grub-core/video/efi_gop.c
index 7fe0cdabf..b7590dc6c 100644
--- a/grub-core/video/efi_gop.c
+++ b/grub-core/video/efi_gop.c
@@ -235,7 +235,7 @@ grub_video_gop_fill_real_mode_info (unsigned mode,
   return GRUB_ERR_NONE;
 }
 
-static grub_err_t
+static void
 grub_video_gop_fill_mode_info (unsigned mode,
 			       struct grub_efi_gop_mode_info *in,
 			       struct grub_video_mode_info *out)
@@ -260,8 +260,6 @@ grub_video_gop_fill_mode_info (unsigned mode,
   out->blit_format = GRUB_VIDEO_BLIT_FORMAT_BGRA_8888;
   out->mode_type |= (GRUB_VIDEO_MODE_TYPE_DOUBLE_BUFFERED
 		     | GRUB_VIDEO_MODE_TYPE_UPDATING_SWAP);
-
-  return GRUB_ERR_NONE;
 }
 
 static int
@@ -274,7 +272,6 @@ grub_video_gop_iterate (int (*hook) (const struct grub_video_mode_info *info, vo
       grub_efi_uintn_t size;
       grub_efi_status_t status;
       struct grub_efi_gop_mode_info *info = NULL;
-      grub_err_t err;
       struct grub_video_mode_info mode_info;
 	 
       status = efi_call_4 (gop->query_mode, gop, mode, &size, &info);
@@ -285,12 +282,7 @@ grub_video_gop_iterate (int (*hook) (const struct grub_video_mode_info *info, vo
 	  continue;
 	}
 
-      err = grub_video_gop_fill_mode_info (mode, info, &mode_info);
-      if (err)
-	{
-	  grub_errno = GRUB_ERR_NONE;
-	  continue;
-	}
+      grub_video_gop_fill_mode_info (mode, info, &mode_info);
       if (hook (&mode_info, hook_arg))
 	return 1;
     }
@@ -474,13 +466,8 @@ grub_video_gop_setup (unsigned int width, unsigned int height,
 
   info = gop->mode->info;
 
-  err = grub_video_gop_fill_mode_info (gop->mode->mode, info,
-				       &framebuffer.mode_info);
-  if (err)
-    {
-      grub_dprintf ("video", "GOP: couldn't fill mode info\n");
-      return err;
-    }
+  grub_video_gop_fill_mode_info (gop->mode->mode, info,
+				 &framebuffer.mode_info);
 
   framebuffer.ptr = (void *) (grub_addr_t) gop->mode->fb_base;
   framebuffer.offscreen
@@ -494,8 +481,8 @@ grub_video_gop_setup (unsigned int width, unsigned int height,
     {
       grub_dprintf ("video", "GOP: couldn't allocate shadow\n");
       grub_errno = 0;
-      err = grub_video_gop_fill_mode_info (gop->mode->mode, info,
-					   &framebuffer.mode_info);
+      grub_video_gop_fill_mode_info (gop->mode->mode, info,
+				     &framebuffer.mode_info);
       buffer = framebuffer.ptr;
     }
     
-- 
2.11.0


