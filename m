Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Om-0006Ot-RS
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34324)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oc-00068D-Pv
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:22 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41630)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000FB-2u
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:22 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwpUD176852
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=9q8s3Byjdc0BTd9iRoK2ykDQ+I0bUJj/CTN3BmUlVd0=;
 b=LuQiOq4hB7qZ0+YCTxMARkxPbVNbX+0wLWAKYUBqYpdap0ih7fo4xa7EMpCkbIMWQw61
 sqhdQ5K7j1QG+YX8C4RYZVPsSRQQMSJiLgRaTSJdm56/LkAfhkCHv21c2L9CXUl+qjxB
 FjlvFqkUxPDqKDUNETc8d41y5m3b+7WDha6cRvnHxsOh1BSQ7NK0igRZ6qZ3YmI/Vyj9
 1ZfJ8k86YMiPebKapA37zaAc6d1UEVnog/s58n5dnxisw1iaX9azu+JwP6lMONLIUX/7
 ozWkbq0hgG6Llk5S/vSkDvUwq0kxeYmlHEy4grO6KHKsJncjon6uXWx4lQ56YuFvLqhK +Q== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn0jyu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:07 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRl067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:07 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-7
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BcW9ZO7bvONYbDHxfXRBjtJyN8OFNWqEnw5zyKlY4cJYHePt1W7BU2YMsmhgG8J+3E4GYHGcs/lEpu6Zka03e3oUyHHp7Vt0cxoee+c1P43+CHpMtPyYGiAExKmdTSH5Kuoo/wCYcRE+xtvhKZexRIBUV6tmH3ohfs+HkSKfkPV5sDhgaIpD1ylCfYQEX5hN8mKBIJuoyVEDhf5wTi0pjY/qboCOcdyzM9RDow5pqTwR0lsGjb28ipZugx+yFN8ZdEmfI5QFQOn0qumk0J6QViFWy+ipv+FOgjYOGwt/FI1r9HXkWIfsQda7d9k0TX8iAahBgXNcjaqrsY9lkpto7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9q8s3Byjdc0BTd9iRoK2ykDQ+I0bUJj/CTN3BmUlVd0=;
 b=MZeSSGkbmEWlNW7d/7tF9yNpD5VnryXxdNGeCk8f0K8Lh5c2SQiDirxwFG37+5whQVluwexrA3SeYWCFFaJkPlOMLIyz1DOISbKXOoEpeahkZjYVr2hvrA8EbBqBT9hdwGvJ6XVGVy560bZDzyNjgX1poa1cZ6y5vxzO7R2+cyTcZKUOoNhewMOmkb23K84mRkNQ5o+M7G8nmZExb/t5Xd8x87KI1VO60TFoqYqIsIlUiLfXAzHoOKGVvqaBZBk53SzkKdjhT8kCgScBAn0VjlU5OqYNiSWiBzBck7UuyDa9t9R8qkJfCUaKSySwR3EK2tx1vrVXJyMapykv6e/UPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9q8s3Byjdc0BTd9iRoK2ykDQ+I0bUJj/CTN3BmUlVd0=;
 b=NqVbQahsUitnQ1cKsqas8JuBstQtbIHKKiorG9aba4Ap6hE5ZQDKfs1Sk6Pj4azVUPcuow5vOGVBuSF4RqYLj+W6AVreQF+nPBDCOtySkLd1A3lNNa4w57RS6WVRTMs4lsE6Eot0Mis4PJjFWsYQdShxl01U8n7QzUsiljTrkV0=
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
 18:05:00 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 088/117] disk/lvm: Bail on missing PV list
Date: Tue,  2 Mar 2021 19:01:35 +0100
Message-Id: <20210302180204.23887-88-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:55 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a5d5d74f-2b30-448b-a993-08d8dda58c04
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5094850A57588067AE0FFA01E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3968;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 7E4Eocl15KQEfMd9oM1NugJtJYbpg+WoL9aaZkX00umUjgGmatA3poJw8Y6HKG8/v5sdoXkIbOLwtbFJARpva4JEmZrf8MFc0Pzja1CN6ZZqTuxi1rNz+7EkZEFAdh+n8qXUUy2HBBPh9HECma3/vDd5QNm1H5zRHMwp1ggx3zs7RpTfGOADsZ1L+VEvYZkzK4nNd22Ck52Kzoq1m2dfsfIlyaxqt/tZzJi6H2DDZvGj7wFs3+JjDi+rcsKblyNdwW5PK6PykfT8TwffnG5z2c96fk3w7oKtiiSaIrWv1zIH7LGGqSgb6dow2nJAEEUe/wClQNG5trprMEZPvYhWVfy78caEldBuE2mYnxZbW6qk4U9J2VEL5VIlT9fyxc8ohZgvrfLP0Ro21BgLR+IiUbrvcLw+rlkpuWsCIIN8MRdCqSimuXGUSPvbwGgXbKlYh4w1myV/45epPD6J9/4DjJmkM5q9Qkc5y5xnWrmPSNF9VVOPzN6fncglIjWg0fZ6S74nA9317xWWROg6/zn6RQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(4744005)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?KKOB1q/14barR6MYJPJquRZ3ro9DguSyUf1B9iIC0wMchlwzqXki6e8NbpKK?=
 =?us-ascii?Q?SafhWW0UtSTEBL56MYV1dFwuB7k448udMHYI3E8kRiLN21D3EY6/ROGCItku?=
 =?us-ascii?Q?wZIKqTXUyqDSLbJCf0kd/8WAxQyKEI7kRMwrtrNcTwmAUP78SGeSqMN08Khz?=
 =?us-ascii?Q?DvVwds0mMKOrNha9oktZ/OSOntvK1abqrxMxIQY3B6LCXTiLQ7t2sHVtloiw?=
 =?us-ascii?Q?trUs5nlr1v1dvr3g0b2MS6jpwTg3RgS0rgE9veEHdUJ4dsnRVqwjowZnfqmu?=
 =?us-ascii?Q?NgSK3fu6QHWpzOZuykp5NUu2y31YR9bb9oSMVaeQx2o33J6e7ZrcFShe0aL3?=
 =?us-ascii?Q?P32wnF3rE1cZCNdqdHFI226WM4Rap1hInNU4g5I8e6vHlbxMn21qLspuxDDo?=
 =?us-ascii?Q?G7EL8441sW+wm+EomoSyHP+v6XwAGcd1BuClTsbZBzTh2AQGqhvqwve09FYm?=
 =?us-ascii?Q?JOsvkdjWTz2e45cO6NkNo2kJEdV1b3u+5nrL0ux3XC5TOvHzybBaqmbALxGw?=
 =?us-ascii?Q?ytzbjce8NFBpM1nSPSwrbXIlOO6itoXcZNexz7cGkOsAOcqgyT/dYVD9qoaB?=
 =?us-ascii?Q?cR90NeycJCjbRU10pNzf6350izO4seymW6+ZEaPEdVnw99KB0rj4VgfOmBKU?=
 =?us-ascii?Q?Ik2frM1AVXngGvwRUVaKkSwk+nH/pce9z+ZDzPmShnJwOUgMlbYL4nLRXmeP?=
 =?us-ascii?Q?aH9mWk4HklUAcf2XXNii4i0BjY7WyZ5BNczgeM14OOjc4EyMZ1+ID7SP2EeB?=
 =?us-ascii?Q?/1P6xM+InJ+0vPooyhwUQDsmC+ziJNgn+NJqRjRvcbm/GOzoTYk66GMPisPh?=
 =?us-ascii?Q?00MfWF2t+9u4xrv4bFH510J8/U2S8x+yFJBsB8lUk9Ra7iZLzkya/JjsogER?=
 =?us-ascii?Q?Hv20yDE8VtaUZ8FEuCtjOuRrFNs0jiQPIqSg4VmxmdNV/Ca+qSBU/ZtdNR+n?=
 =?us-ascii?Q?QfCVi9DVdAuigU/YrtktvEI0pndNgcfPs2McDmigRFGfyjaYe0Famwdl7REl?=
 =?us-ascii?Q?aSwEXv5nUgqCtWKJZG/SF19+t1sUOFL+8KTnBU8vvrMirYIR9myETGEtnrV9?=
 =?us-ascii?Q?TLX2B2KtYGaxSjJwX9EMvRpOj96FQTibW2DYTgsDUNiD5m2mgN4qbaVyDoZ3?=
 =?us-ascii?Q?TW9mVekIGQCpwdFmpxP9swJ6bdQE4VE8pVZJYav5N3IlIGvdVSriXdGk1kvt?=
 =?us-ascii?Q?kkrBHHuRGl1GuKpVK1zems8yfhpsxEJrhBvDIS65Wx8Qp6TXgs0KigMsloP1?=
 =?us-ascii?Q?E5/xLFtYAcyrXYLGORJfbKaA+onyEQz+mVCredA/vR3d3xoIWt6dcaTZFQWw?=
 =?us-ascii?Q?GSvVZHYCbALBbnhmGBfU1QZ+?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5d5d74f-2b30-448b-a993-08d8dda58c04
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:56.3622 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5x2b6N9cI9rIMCuj331RtcIPLqSq1egNXfrFUVicyQ2abY/hYnKm25aP7JBwoFZGBb9P6eeE56qyD8uZpyWFZw==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:23 -0000

From: Daniel Axtens <dja@axtens.net>

There's an if block for the presence of "physical_volumes {", but if
that block is absent, then p remains NULL and a NULL-deref will result
when looking for logical volumes.

It doesn't seem like LVM makes sense without physical volumes, so error
out rather than crashing.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index b70d7d79f..31bbc9acc 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -409,6 +409,8 @@ grub_lvm_detect (grub_disk_t disk,
 	      goto fail4;
 	    }
 	}
+      else
+        goto fail4;
 
       p = grub_strstr (p, "logical_volumes {");
       if (p)
-- 
2.11.0


