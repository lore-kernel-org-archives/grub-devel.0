Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mkuXj-0003TN-Re
	for mharc-grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59336)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1mkuXi-0003Ol-8S
 for grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:02 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:64790)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1mkuXg-00082c-E2
 for grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:01 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 1AAKbn10014410
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=UPO/zy/iBhpZkX9f6KtGZORVD0Nk+z85uZMZdrFNh5o=;
 b=vBmflFTSPkfzYlbhN6vwf6QxG5IMqFG+IxS5Ahbx/7BPCwKpagBmOW9y6gnTJboTbI8v
 /Rv6vGk7g5XI452N1svZZdDMKefjdqOHaw31fTmWjUdT7/de4XrcRV+tQHIUVzf81I3N
 xdF96LLDf+24/UTs3THdvIki7nVHfC8DTJyomKwvpXIwAQtSH2vT2E/di1d6vvGBMoie
 BHAZK4oePSouPHp2crFNlcGF1pgmxwMx5Q36BFVns7Jk5hyCwEY0782vxwoMTMyl21QG
 0adtHsQYkZ6TvUPtWLWqtNvvAp8pJZ+tRZtr1+aa5E1XPdxXFl4y21oHFeEcTjccA6Ox nw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3c85nse6ug-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:57 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 1AAKeixq017515
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:56 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam08lp2046.outbound.protection.outlook.com [104.47.74.46])
 by userp3020.oracle.com with ESMTP id 3c63fv8479-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KUpeAkf4eE+a50v+PdwV+OYlbjYH30UNo5MZKK1Op2ALLkvE2xVFsSI13c+DQH/z8/JeUJA9FW+23aMr75MMHPo21JuhzQKfyhupqvxZM2gUZrOAKBM5519w33axxs2CZ5GoFjSuWwm5tPpLfbY8Ri9wu8DYhGy5tkTn/Kke6ivlqTQ9VMDHBNec6LwYGpZXE+38mX3A/A28cyjbwwl+5U/i/KFMRz2Ucu+wesq8Znj7ARGAV5B0L5rDeAPAp7iH2PS4HblXzI/em/6d5Cz5rH2XA5mg1Gi0j7f8K+rsJzzshh/I/9payQKX0iJrsTcd5pot21HoZKiJNAg7SRcHNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UPO/zy/iBhpZkX9f6KtGZORVD0Nk+z85uZMZdrFNh5o=;
 b=aruaBIKf90i0FqrHk6NWJcDOSC/chVA9An7gtdL4WAP507VJhY/bqJD/6dMy05gYPfRiCjDHAed5krtUaxfQnox/yn85HRRXLjbNwtYO4RbIl2V6205cHgc6Ox6qOP3b6VLrwknjEfrgeffJXJ55re7Rus2seJzjdJAZXG5rImgPV3lbpz8ZO9VbshgH4wO42Y/Bn1BWGoAB+NFQow9XVRmaKOHoProCCAmdwn48Dlu7c+eUIdSPrONbgLLC5zJi3hroODyaNAih/EQm1pu0dXo4x6TTYbcAlH5BqrwybUMgNnfnwhAtr5Sd4XpLIyrt477HytibfGTgRXq7fzb0YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UPO/zy/iBhpZkX9f6KtGZORVD0Nk+z85uZMZdrFNh5o=;
 b=Pi6+3PvZu6CbQ2Rq+FBECc+0PUbmCiwQAl8EHWcZgGbnWVrrQk2zh8u8PznlU0RNI7m4yFwkc2rO5eMF3dUzFbs+k7rW7fMVba4/HX9iQ6VRog2VPNJLS4Ft4qI6Hu9tO/bLhcMODJnb1B52EiTS1olWQ3tANoetluVKBUYQd+c=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from DM6PR10MB2986.namprd10.prod.outlook.com (2603:10b6:5:6b::26) by
 DM6PR10MB3851.namprd10.prod.outlook.com (2603:10b6:5:1fb::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4669.13; Wed, 10 Nov 2021 20:49:54 +0000
Received: from DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::4962:3775:18b3:ccc8]) by DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::4962:3775:18b3:ccc8%6]) with mapi id 15.20.4690.016; Wed, 10 Nov 2021
 20:49:54 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Subject: [PATCH 2/2] disk/ldm: Fix resource leak
Date: Wed, 10 Nov 2021 15:49:29 -0500
Message-Id: <1636577369-15390-3-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
In-Reply-To: <1636577369-15390-1-git-send-email-alec.r.brown@oracle.com>
References: <1636577369-15390-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: MN2PR20CA0062.namprd20.prod.outlook.com
 (2603:10b6:208:235::31) To DM6PR10MB2986.namprd10.prod.outlook.com
 (2603:10b6:5:6b::26)
MIME-Version: 1.0
Received: from localhost (73.100.89.41) by
 MN2PR20CA0062.namprd20.prod.outlook.com (2603:10b6:208:235::31) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4669.11 via Frontend
 Transport; Wed, 10 Nov 2021 20:49:54 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0dbb61bf-5f37-4766-db02-08d9a48ba625
X-MS-TrafficTypeDiagnostic: DM6PR10MB3851:
X-Microsoft-Antispam-PRVS: <DM6PR10MB3851CC3519F88E1838B57D30BC939@DM6PR10MB3851.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: TIxr/WKhw/XeeteCjKFiVweDPSbgYTLj+dcR06o9CGhFcI8f1xSXbHZVKlFGGI5fdxIY2Km3u3am4PsFHOfNWGmVF9HZWTk64KPEEBhGuJuZRpps5cOFGAsSi/BXEgesHSz3ogkVz6VgdAr6b5xtqQJYiFdJG4FwDjC36dr3pWTEE5ZkfRT6R7jCOKcz9fJTkGsfdSVPiK2YlFP7IALZtTuJGYqrFLAKGbsnHACEsWg1JfW7e3ECvzVeVn4Zmau3X3jvp7p1ofnw7S6EoQ53dV4gY9BH+RLmBqY1LQASBzFSdBDj4HzAksIcmRuvYR1MlIYjNSpJq4cPIm4G6PAKmfwOPzehpJ3hzyDcKiPN+GdsMLZDG94QXPVEyeYkiHEdZqKt3AWm5NjiuGrUduVHr+Pv/9AUK+z0KvHtvCS/D8Opn3Ol6Wkwh2rnpgYpaIBoknx/8c3kSo64mNkR2DsDkg4x6OI0kzGs+4Dnz6XAGePkAvh3Wf4NNUsMdsjyl2OWV+uADEZj0ucESr9M/Pp2CFFpb2oGjV5CclnDjq/aB7vG0KV+w3goRY53M1l2VQEjKaHZs9r3iWTJb49BAxHp9GfZURwq+Ur4fTUR9qP0XyYzVuyRnT9FIS0djP3RkC0OafV2mjbwYKpkgQG0SEUE6A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2986.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(26005)(8676002)(186003)(2616005)(956004)(2906002)(86362001)(6666004)(508600001)(38100700002)(8936002)(316002)(36756003)(6916009)(66556008)(6496006)(66946007)(6486002)(66476007)(5660300002)(4744005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yuYQXwr3dWCnNllbiJnu7t9TEmcYMsnbewLwws9jSOhsod30HcOCEkVY2n+U?=
 =?us-ascii?Q?CvHjkae5j1yvsfKK2DxVVPw8VSrwukvkGbAHYQzw1ihA8qsy/foGxNScekQJ?=
 =?us-ascii?Q?pmCymUNfmfWX4b5+eOmABlWqP55F1lhFcO7yJwQu81zTHcHv0hKTGAZRMkJZ?=
 =?us-ascii?Q?grXL5zs9pd59vUMwSRjuLSYwIKFL/lG75ZBi14/GlYuX0k5ZnaMxioHC3/kg?=
 =?us-ascii?Q?Y8Ic2JA/O0753KU3VmLEwZObT1xN0VsKEdsFSvvbwCaVsprEVs9o5c7gNDsw?=
 =?us-ascii?Q?ATylO5pC9Ttgloexew42nskqkN0pJfhYAMjZsQQIqvAYNltxZtGOEPtC3o3/?=
 =?us-ascii?Q?bjsHffOp/b9UMG3dLN9Vv7c3ErSyOin6s2v1JapOXXYhBtLp9ykaY9n17j0+?=
 =?us-ascii?Q?4er/+0Vxos4RsiVLY9AnKiAXLZ2QHMbyNumnVIl5x9wQMqUK9IBchWsrbwAO?=
 =?us-ascii?Q?colbRPsjtBOQWzbie4mbQUxekRXyEHAMBL/gV9+pN9+g+AUQpnsCyX61gB4w?=
 =?us-ascii?Q?lCSdKjTDk9mCyAyPeZYgZRv5hj8BA3tJ5IVknCmrlANssCdzG3cm33oEAJOk?=
 =?us-ascii?Q?qei36MgsFd7GQ3MkGfna/ZTHOroGRk6yskZUMl7MfGYREFYvzo9Sf349O/k2?=
 =?us-ascii?Q?Fuqvrbgmo8r+lBZ9pmyActs0IsN329xWMyPB/PAmaWCAwkBBVgKbQ2tcKXEh?=
 =?us-ascii?Q?BzVg1aWZXgzCFwm9vO7XIB/uDCfNOUjVWoVNv9aGQANBa4fqvxiodJYpSp2Z?=
 =?us-ascii?Q?/UC0yZEMpT1yYwhFbs+EjCjicQJGrtaIwPRg5fBDfowh2eFZhocd8ZzitD8Z?=
 =?us-ascii?Q?db0BADUcvl8+LS+i4HxvTU76iy9f1X/a/eokyK3FbYVPaCvD05LHC9S4KHAd?=
 =?us-ascii?Q?JZ2bDqeFLU0FvcVyYWnrzq+zFsKMMXLMkOAp16qdytjCZbjaO8J7BGdqrHZd?=
 =?us-ascii?Q?uSgFv6bHVqFMcrKGptqmTeY9ux2x3xCqIHECrEPkKSHg5DYnAtHz8UDVOZmj?=
 =?us-ascii?Q?RbhLkaVOBJXJsEuMlwgcan/0Cm/5W/jpawQeVhQt0zjw+sDE24bKfeo9P/6p?=
 =?us-ascii?Q?hSx4Yc9wJZcBSbOG/yVezwnHZ95fA6SwW0pwIx7GCB/59dhbqFUBIvI7sx+i?=
 =?us-ascii?Q?2UMCxRR8e64s7k5ma2SBvdnlmy1whBTTsYemZ+EV2o0XaEtHve/Q7ASwoZ4u?=
 =?us-ascii?Q?lNxG/xTqLvyDc6r6rh0nJAvl0WRXYHcyiBJODUcNMaQ90kXwdFyLcFf41CCk?=
 =?us-ascii?Q?8fq2g0tEIajmkJkJ8m9EcmS6DQEhHcUpRvmbppDFz0fGCwfaYotDROdJCNh1?=
 =?us-ascii?Q?Xkh0ScSulJI4DcUhVnChPaD3CX0Q/ruqExBJgKUTw7WubVaMGQSoJeev15qM?=
 =?us-ascii?Q?1KaXU+NFNUXsqzWbYrBL91F91zPUVWfom1Out9WpaLQE/hVOi2yeKXZanx5z?=
 =?us-ascii?Q?ZiPa0oQLCikSBqz7IvnasAYCDxnO+LNsb/CafGVAiqxFvGlsnyXFvGj0X3rm?=
 =?us-ascii?Q?HHQZi4AuxcLe4+OEdnhvSYKUDmir9pHCKUyll/1LgU15xM1xG+2YT73amDce?=
 =?us-ascii?Q?zNykAAcbl29AR4cftBgIGHCTrGxVjXIAdhGrRiP6A2oGzbrRLl4Cu6OSUABN?=
 =?us-ascii?Q?4ue/G8Itd7cowHQcTSr6N3k=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dbb61bf-5f37-4766-db02-08d9a48ba625
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2986.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Nov 2021 20:49:54.5403 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: elbgHxJYdI7cKsUtdVj6YSoCSiOV/UrhR+/4v6ys4s5eqe9DmIc3qzJfTt/y4NB71VD3kYKuNoxQkjM9OrVhzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB3851
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10164
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=934
 spamscore=0 mlxscore=0
 bulkscore=0 phishscore=0 suspectscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2110150000
 definitions=main-2111100099
X-Proofpoint-GUID: N5C2nBM8uLc1DLky2ygRfuGRkXEqF2z7
X-Proofpoint-ORIG-GUID: N5C2nBM8uLc1DLky2ygRfuGRkXEqF2z7
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 10 Nov 2021 20:50:02 -0000

Commit 23e39f50ca7a (disk/ldm: Make sure comp data is freed before exiting from
make_vg()) fixed several spots in make_vg() where comp data was leaking memory
when an error was being handled but missed one. To avoid leaking memory, comp
should be freed when an error is being handled after comp has been successfully
allocated memory in the for loop.

Fixes: 23e39f50ca7a (disk/ldm: Make sure comp data is freed before exiting from make_vg())
Fixes: CID 73804

Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
---
 grub-core/disk/ldm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/disk/ldm.c b/grub-core/disk/ldm.c
index 4577a51dc..337abf704 100644
--- a/grub-core/disk/ldm.c
+++ b/grub-core/disk/ldm.c
@@ -487,6 +487,7 @@ make_vg (grub_disk_t disk,
 	  ptr = vblk[i].dynamic;
 	  if (ptr + *ptr + 1 >= vblk[i].dynamic + sizeof (vblk[i].dynamic))
 	    {
+	      grub_free (comp);
 	      goto fail2;
 	    }
 	  comp->internal_id = grub_malloc ((grub_size_t) ptr[0] + 2);
-- 
2.27.0


