Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PB-0006kG-3u
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34446)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ol-0006L9-Cv
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:31 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47340)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000FW-5E
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:31 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Toh102175
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=UD/x25RqJw6mnsV5CMWMHoztrRqVWsseGXD9US7OKVY=;
 b=hfxsOiy8fKbceDHhkc+UVqFHEs3grJOOSf7FXcwhgFEInPpexwpDYo27g0s3fCP89qac
 V9EVu05BQVYWD1RSUbYRwEm0oiKxNtv+r5T0z6CnGkO9C3k6RllqaES9EwVwdAnlTRnE
 2TreC2lrUF7vZ1vFhoHVl2PSRU9JpnVctQnd6EsAzpvcCLDU/p8LXaB+EaRicc2z4aZP
 PLh1ImS0zGNDEcbLxsSANQwYMSPeErMoIfkFCLDwZgpFMOqjFm4buGn4/ubzDLtlrnu9
 nP1ysEqhMDhC4MFYqXFyKe5cPureoS2Oc1pCx54Vv1YyEbi/7P2AoT3yhy3zD4naMSVB Yw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kpv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:09 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRo067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:08 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-9
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QSIKWvU/J/9CsJ7y+g1f7NRfume4Vy6dL6eDe/hOA9hhmMZxu3qMKwhR+DWALLAndUIcPGuJ7mwHdJHwuuXu3JHZW4ahfpFzk+ZYT3snY2szUwPp3XIEnAn2HeqJni/GyKQ379EY4PwNS39vWfdO9FlUqA8xIcDNhPlcvJGAiD2CCNiB9LHCB/FSrZyUTd3cSCfAWbcWOjzagjDZ2R3xMKuMTq7LIcACKM5YeFZF+0Q+SYcwZP2xNvtu7fRSPiEVV7rDZER7t9k6HyLuYKO/E5RdR+kz0wkIOYqnm14afz0Zpn6svvlOFW/XCUiYuPwMq1vYoqLYJYGRY5nKqlkm5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UD/x25RqJw6mnsV5CMWMHoztrRqVWsseGXD9US7OKVY=;
 b=iUT5boGHuyUPYNxSJMEHYj4nTjjP/G8xjCJ8RmrzU/RMxEoVtsMDZZs7J9EL9fOoR/aOJWAPfFfQMuZhwN+IP94eSnMLSgWUfTXJHGB4AAxNj9b6e+6m6DT3XP61x8JBeICjdA3WzdmikTCuqO4DXqOnRWkWfIrES0z/cOviEHjestk47MHrhLuEyVCvEblVW9EW5C0GNncE0w9RefEDWa15n2xo+VUm4amTgDHB6CZ/+lVUT2O3+eghSQeOhLU+mo4ltLIQRErxXUtJ6+3pXE3paYcFFdzI9IapG5FKbRIAWbHqI7FxToPEzPBVRd/kgYbYkFBNAiav+tNRjbGbIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UD/x25RqJw6mnsV5CMWMHoztrRqVWsseGXD9US7OKVY=;
 b=kuS4RfHFmZWme85yeABU3MxBACnjOv1lof7iSNRvxfEghP1GRjR1spXmXqvuOCmXzWBI6e0xnCNIR1E2xDXQcvAc+tuw9DO/PkFfjwg5FUYb6gNBRMrKdiXDwEGVO8WKK4d2topV/fIHgdbxnCMhDrlN1FAXlCw5zvSt4d+phFw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:02 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:02 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 090/117] disk/lvm: Do not overread metadata
Date: Tue,  2 Mar 2021 19:01:37 +0100
Message-Id: <20210302180204.23887-90-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:57 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d58e221e-18a6-49e3-6742-08d8dda58d04
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB509463EBF60E5E70FEF50D52E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:318;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 6XZAO9/LmpvoculPmzjKIlaeNeOMVSet4eA/4O++4vZdIIEg+EqzCKE0YlVvemcwbJMyCxbElYw54brAl+3zu9vM6ekeSb1xY2U5svfaq6kS0hNUupQKRptcm0iOgqqFEehd7uFGLB/MDVO0S+GQrgGJFojsAVEp1r1Z3uk/i9SEJWrYcTu63Ue/42pzubhl2kSgkPhNetvCLIozdqj1Ih5j/bN2BFeYINLxfj2wz3tggPqYYIzUBZrwlE8RMYoUmZxE7gxwuVoCFxwrNBAuq0ZlXJvu724cjFYTUMyR6i3DiX9yXHd2YGJjtfYds0J1Lmie9/MZqOOpAQHZOc1W375OhWnPaxkECAReJqyDpFCBGhNHT98Opfaioj/Tt7TQ0eY8HFpUb7xlETlyoD+HavJ0XVg/iLjbh5iFVKPKHgYTJioU6W5lcMf9K3OpHpo80yBw13klCa1HBwT448y2GOpf31gP7Evrcfii7eGxNeEmUz4GDpI0D+SP6IohV3NvJZAy0+10baVE8jhUQG4RoQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?HgNBc8jtKrrYLoxzDuOPgj989C80nK4JlJdtgZtPXPReYgmUSVcqEGdfy//R?=
 =?us-ascii?Q?dFPN07MZerRDVxbERLr3WJ353RlQmlJeKbxdDZDKOUZvfJPrB/HJyL1tjQT1?=
 =?us-ascii?Q?JOiLD5hpvFPTntvIJKYgsMI5ypFOaN0SJYxiu7Dx/cBmOWp/vEMlK+mi6idA?=
 =?us-ascii?Q?bdYmItUovKFvdJr7RVO75+Up6RQb0nmwAmoEzV8HpiYekM0+OfvMJ21bOv0p?=
 =?us-ascii?Q?O6c5wbkMdgg5HOf0P6X5dZzJiIlEYrjVr8OPbCg2rofsVkrF+qp6L0G2yGLe?=
 =?us-ascii?Q?vV9hA1EkJba5Ooplq2UXfbXjs9PQPLPr2rnGRQuLCXCjuaxdAHOnJ+dYo4n2?=
 =?us-ascii?Q?GuHUM0B1u+U3mhVhiUWVFtLe3AWFCuJjO2nYpEn09MZXkj/lDUemWIC16Ju2?=
 =?us-ascii?Q?cgqJspxPs+htLaibDc//P+j50IdLnfT/ilHdR2/kLF/g0inxk+MW7UL9mjXC?=
 =?us-ascii?Q?cgIvv9NmZ4mQyx2Y3kiUKfzyUieudnvxyxGbAR6MflBaFjtpxp89RmVvsZ3y?=
 =?us-ascii?Q?XNCxLwYlv7sp9qwXMgz3+eypSWYGwbpd+VuLXWiB6sgYIvyNukPEHTx98m/v?=
 =?us-ascii?Q?Fpkol7DKaMDg8kDfBaSseGCXWYZ3vW2f4XPZhP2oHX1KamSEySaNukIM3lvB?=
 =?us-ascii?Q?aajfaw6IaocxnOU7u7ASE+7urCKH+2D7DWpxJgk9YYBtk1AjbZTxIBJ2OW5b?=
 =?us-ascii?Q?BEZ8BBifYwAu5Fxcd5j1nYt0aBnz05JJzAtEb+zcmQzbRCJd2kK2lW4EQWFx?=
 =?us-ascii?Q?gdx0mJ9yp+Tn78PIeJ0G58wlUfL0uGxXuaDaKR1RaosJSSy5FeRjTaBBCdhg?=
 =?us-ascii?Q?+RqL8I/CXdzrtSv1qVQkU5xUG9eKoi8wMpwCQ/Fp/agFFJIBs5NUdOVCXkQQ?=
 =?us-ascii?Q?izQlnifm9YHA8WJ6bFGiSt0sKllh2HWx8hu526RI8Bt0SJ6aZM3QwT9mJo0c?=
 =?us-ascii?Q?u5F8Wi7kh5vU1SqhC+QafKc5i1flj/x08zg7rQqGAme4Gg/4RYhh5TS4lc3+?=
 =?us-ascii?Q?hAz47ABM8esiBiqCs4Go/ZtFXWBhZhie4JF8SvafHbGcMB94knYQbByQbPIq?=
 =?us-ascii?Q?8GHukB0pV0nrk/SDFWOtw6QlhNOk0CvPn3j8J/2pS5MQ4DWFef/u390mJYf0?=
 =?us-ascii?Q?RED5K6UcVrLF+2Y+dFYNzMWZodPvWM9o1SqTiPh1DMBnpukILFivGIjlu8EA?=
 =?us-ascii?Q?VFDWBEYEJTPdCqi1XjzvDPU6J/f4lEEglrnGK3eRYwlp4VwjfVDNNKZ6DF1D?=
 =?us-ascii?Q?YJyDJY0QorNPI59H3Zx+TlZiw18K0PXUJgA/ayKwJr7+tXF2/NInLG/zyAEW?=
 =?us-ascii?Q?R5pnhvWihwMneReYgAt2wgcx?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d58e221e-18a6-49e3-6742-08d8dda58d04
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:57.9232 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w+xlJgoG5qGug/KZZWWpcZbXjEjN5pFcYql+OKPzDOClTfDjKScIxWxDtvMymXZ1x4qcQGwfiFX89C2tNodokw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5094
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:31 -0000

From: Daniel Axtens <dja@axtens.net>

We could reach the end of valid metadata and not realize, leading to
some buffer overreads. Check if we have reached the end and bail.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 201097fda..7efbaec79 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -352,17 +352,23 @@ grub_lvm_detect (grub_disk_t disk,
 	  while (1)
 	    {
 	      grub_ssize_t s;
-	      while (grub_isspace (*p))
+	      while (grub_isspace (*p) && p < mda_end)
 		p++;
 
+	      if (p == mda_end)
+		goto fail4;
+
 	      if (*p == '}')
 		break;
 
 	      pv = grub_zalloc (sizeof (*pv));
 	      q = p;
-	      while (*q != ' ')
+	      while (*q != ' ' && q < mda_end)
 		q++;
 
+	      if (q == mda_end)
+		goto pvs_fail_noname;
+
 	      s = q - p;
 	      pv->name = grub_malloc (s + 1);
 	      grub_memcpy (pv->name, p, s);
@@ -405,6 +411,7 @@ grub_lvm_detect (grub_disk_t disk,
 	      continue;
 	    pvs_fail:
 	      grub_free (pv->name);
+	    pvs_fail_noname:
 	      grub_free (pv);
 	      goto fail4;
 	    }
@@ -426,18 +433,24 @@ grub_lvm_detect (grub_disk_t disk,
 	      struct grub_diskfilter_segment *seg;
 	      int is_pvmove;
 
-	      while (grub_isspace (*p))
+	      while (grub_isspace (*p) && p < mda_end)
 		p++;
 
+	      if (p == mda_end)
+		goto fail4;
+
 	      if (*p == '}')
 		break;
 
 	      lv = grub_zalloc (sizeof (*lv));
 
 	      q = p;
-	      while (*q != ' ')
+	      while (*q != ' ' && q < mda_end)
 		q++;
 
+	      if (q == mda_end)
+		goto lvs_fail;
+
 	      s = q - p;
 	      lv->name = grub_strndup (p, s);
 	      if (!lv->name)
@@ -609,9 +622,12 @@ grub_lvm_detect (grub_disk_t disk,
 			  if (p == NULL)
 			    goto lvs_segment_fail2;
 			  q = ++p;
-			  while (*q != '"')
+			  while (q < mda_end && *q != '"')
 			    q++;
 
+			  if (q == mda_end)
+			    goto lvs_segment_fail2;
+
 			  s = q - p;
 
 			  stripe->name = grub_malloc (s + 1);
@@ -668,9 +684,12 @@ grub_lvm_detect (grub_disk_t disk,
 			  if (p == NULL)
 			    goto lvs_segment_fail2;
 			  q = ++p;
-			  while (*q != '"')
+			  while (q < mda_end && *q != '"')
 			    q++;
 
+			  if (q == mda_end)
+			    goto lvs_segment_fail2;
+
 			  s = q - p;
 
 			  lvname = grub_malloc (s + 1);
@@ -826,6 +845,8 @@ grub_lvm_detect (grub_disk_t disk,
 			goto cache_lv_fail;
 
 		      p3 = ++p2;
+		      if (p3 == mda_end)
+			goto cache_lv_fail;
 		      p3 = grub_strchr (p3, '"');
 		      if (!p3)
 			goto cache_lv_fail;
@@ -847,6 +868,8 @@ grub_lvm_detect (grub_disk_t disk,
 			goto cache_lv_fail;
 
 		      p3 = ++p2;
+		      if (p3 == mda_end)
+			goto cache_lv_fail;
 		      p3 = grub_strchr (p3, '"');
 		      if (!p3)
 			goto cache_lv_fail;
-- 
2.11.0


