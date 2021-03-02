Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MY-00025h-GF
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32816)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MM-0001i7-AO
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:02 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46164)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MF-0008KT-SC
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:01 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0I7H101943
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Qh5rPUc9CQ6yGXsLkttwvuCY/M08BmYi82jQrEjYG8w=;
 b=hP70izbAKjOjsqxPvV1O2q41RBqnU2NahG41gYcLx1GjX6uM1RjLtDTP8Yuw/FLIAnnd
 ZKmKyTAixSFnU8lGuxMNszgWJsEMNiXG8jsxzriOpBqC0sQMZgvd8tXexzhr6hDbwQXT
 cg1BzqJySHapfmb/FGYwuk8gCW4GqdAIQG7yGqBUbJpkM1frAWzSHFkRMHCpWhMgMKdl
 rhEEvtR0Bi7GfvtuqY5M4QgvsZgaQL1S2VWoAIKmfrNdJE7et02avyIDfAmumvJcJh15
 iVa+0kNGt24uVIenlwatqLgbUhxYz/bk9RxW0cP5hv7otnWbRCLmPZHlE5ZB/SnLDwlr Xg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kg0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:52 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I140N135404
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:52 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2169.outbound.protection.outlook.com [104.47.57.169])
 by aserp3030.oracle.com with ESMTP id 36yynpgmxa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aES3DDLDg8kVCYiAK1hRu3Mj03419MuafRm7BEhc4HyN1G2UC5OtzUmXnXqEAnwpYY7uheeVJabUIwKSNtFEUJhrqPdhfKG7tiV3kGWrBC86RaI4MZygXy9WhghAyKmgNfHgUceyJ5Ja+NRCSxWJ699sZKbLBFrEfE+wPHSTngC3pB2wb/5Im70g62o2FpmtMm71thM7mm5/5oUOEfb/zf7IjN2OtTkPH6Oey4Wa9G+be08al4rgabDnu4roinXrqccDmU46RxiqBCP6i0iHftObFHCkJcrq0RSNh+OeTi1qLXmS9hgyqXu4YA/LTpNp4QuFKe+IRTpgW9Ihb4PRsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qh5rPUc9CQ6yGXsLkttwvuCY/M08BmYi82jQrEjYG8w=;
 b=jbk1GU8tswCsyOwoOlWYDfhHTKHvFZqANUwt3T1wYecOPB1ZZx2OZV5DRXuPaQDl+2UGg3jDsEk0vUyXzjYUvQGGo+DBHBj5o3Y5E/HHkC/RrW6So3j0k2YuCRKxxxiF2Pdq8Lc7ShSvPeff/MeiZzSy0u03t+b8EhEgHmlj1z32odeYyAVvTiyBD2DjNzxBczEXohqNSPgiTD1ECy6yHJeX9wbvjV/5WUbFBBBqdblRlAiYSk+YoN4Zy01dO52DMFbOt6qX8cKJMJdfnV0tDijqPbri1fZE5ONcEjaHWrBBqzh8feqmstNTqr9KeIGN6BP9iGgpd6B+693RNew5dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qh5rPUc9CQ6yGXsLkttwvuCY/M08BmYi82jQrEjYG8w=;
 b=XPe4yCjoQf/+BRCPuH4saKC0kQIxxnGSt/2ckRhV5vBigQEByoN4wJQ/0bTEltBBicIfyC0XuOzcReg0LQ8hon5BcX75B/86Qa2FjQqCupiRyGy+LuLc4ZulaOup8/aLBrMGjxI5ZoTWDJ1i4PltGLpiQJZxToHEaa5jlSkRCR4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:50 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:48 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 017/117] mmap: Fix memory leak when iterating over
 mapped memory
Date: Tue,  2 Mar 2021 19:00:24 +0100
Message-Id: <20210302180204.23887-17-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:43 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 58872a47-c217-4d78-b8a0-08d8dda560d3
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB32829D9A24A5920658E2E9D0E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1417;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NPPEpm65U1AHpBXba0aEvPA9dcUSKmRcnsEEGcwn1Pxu9Fg72cbuDwVQtEgAwywgOIjtlJi/1JFM8xSsvV7Qy3IIypWoPrja18woFr7gnUO8oi6LpwTq3lZR7YA1UGy7PljM4xW9bh/rRsTOt7bj9fvQIhj9TTLDaqTCnXhhl1GVhRK9AgiUVmBArElo7RAdXv8v78K7/gjC/Mper8TVDkcqcyHu5YuI7Zu6Jdak4leF5kVOZBN2DT/PDActbJOvbq9TYAnnTrBbkVMCm+q79aOJLaPmazBILn68Hl856NdKJOO1WWldFnqOcuY+S4ta8Snt098fht3gQEvEXF9g7MAdytlhj5gb/hy7feODgyijXRJEnF94Al23dSr7qFmvzKgKjm9kMqx7pvsB8Mm1P5fQfpkXOaTqswLy2/XS8gzqjN5SknX7JfReS0oUkklQm2glSa8XmJNbNEv2VmKul4LxDzu6DdWC3HnauxnAuEuckKtfnRqAEpqMoqGtxo6H2Zsn1GW11mVops/L9QvbAw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(6486002)(8676002)(66946007)(6666004)(66476007)(4744005)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Wi+bH1mtMMHhONfDDOu4QwhEY7Q4ltJo5ZFZtO0RXhA3ZYmfYCAt7Q9XW9aS?=
 =?us-ascii?Q?R2j7DfpuEYCGIPRbS/4fpvBzSRX80c0b5mpvRbmgLw1jtiBfdSYmk1I0uPVI?=
 =?us-ascii?Q?Ro8msmawl8nDuy6wkQ+ypm0+ttbA3ZtWxwOw5DaOjgHvMS/qkvNxpDfVwte9?=
 =?us-ascii?Q?+7w6wV46Up4qJgmtWfJVun6HjqKzVqN9kBPLYKAeegrR16UaBf0uqFD0N9cW?=
 =?us-ascii?Q?o6UjNUX+X+5MjN0qcGaIwSzXaYNMsIkk+n+mfnCvOvei0t+wUSKC5U389yiB?=
 =?us-ascii?Q?jt+/T+veMMX2idfZ+4Uc3GARVTqlnTK0eiSovsKz5Gwt652QLY2wBoJSTU6j?=
 =?us-ascii?Q?3jR6OduJGPgbR476GcBU5UEwk/qzH8OGMMm1bLR9BztI6mYCTrI+f4iKk1Ho?=
 =?us-ascii?Q?o4XcOUSuM5RtzeMBKsW6w74dT8HFwTyba9xN+N1uLoYRz3edgMavhnkdiG3r?=
 =?us-ascii?Q?Ys2CNcF3D3+rs8Nb0h25FOYfkpcEv5csh70OwJddmUnL6GqCEJCRSYdNnc+U?=
 =?us-ascii?Q?PukZFl3hqVtbzodfMREYlr9zvJfPs6wsJ2LUFoYZWdN98tSbMGCzinSun45A?=
 =?us-ascii?Q?y13VmWiTQ0ZBMG8QTMFcakcj7TSa9jtw/d4SIMvCluecpcOxBvWTYJYX7ly1?=
 =?us-ascii?Q?7dKEt48oHNlEB6PfqQT2/8jHstQlLorkHCYQa/KZePVubPgoKYM2RoM1JucZ?=
 =?us-ascii?Q?k0LKMs1nMNNeUrTddfuGchavRH1JiC/zCV101f+VRdFzuxfcopq+eTsSqk03?=
 =?us-ascii?Q?kKPUOQz5S/697FkHlgsCW+LFqR0k4Rqubu+SftX4I2KUczoLa1hzRmrcItO6?=
 =?us-ascii?Q?wzS0bluBoYh1ZujklCPJvGTOHypsQOCw5UxQK/q4h5zNcVlRpuugH6gloYyZ?=
 =?us-ascii?Q?Ay1pGNZCy1jLRSJECJnXltuqG1K6AEG7cLpG81j/teR4+WF/w6G1LE2rNifG?=
 =?us-ascii?Q?CrToTd4iDTb/JeaZL6AoZytNNWsNU72sW5UaGwOfW3CbIj0Zyescag5+KNIE?=
 =?us-ascii?Q?8jtQ7rmdWFvOdhcioT8/kZZUFxmERo/kYrkSv7GrWn7E0MOxzf2X9a4ziHpV?=
 =?us-ascii?Q?xB5KvzwNvnR4pBCIR6oCngp5ZEFYW6YTfoz/4FIvlvuY0JdnC4KDYcg10ADl?=
 =?us-ascii?Q?aEvGb0rVuGTtzstCZQDDzQztR2uXPzLmYzccYWM+RIVidMU1oa9NRvJsrMJX?=
 =?us-ascii?Q?I2OltYjAufGk7P7FE3nNMZDM3UNymCUgkwepUo3iukHT0SP5grXiXSu4wdYn?=
 =?us-ascii?Q?P6XoWDu2BQKiI+UclHxeA1u0U3Ka8kDFFpHJjJwAR4Fx3a/QhTSXlTZuGP2n?=
 =?us-ascii?Q?05eF1ZVnd4uANbCT8OOxuYJp?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58872a47-c217-4d78-b8a0-08d8dda560d3
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:47.7751 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U9s6c6CFf3MfoDFqbmx55/byhAOvFcotYkkQxyrgXW6Fs4R632Jptlm2x+WuavjhscflDAuzGeoTySuQ1BkLRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:02 -0000

From: Darren Kenny <darren.kenny@oracle.com>

When returning from grub_mmap_iterate() the memory allocated to present
is not being released causing it to leak.

Fixes: CID 96655

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/mmap/mmap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/mmap/mmap.c b/grub-core/mmap/mmap.c
index 3cae68364..c8c8312c5 100644
--- a/grub-core/mmap/mmap.c
+++ b/grub-core/mmap/mmap.c
@@ -270,6 +270,7 @@ grub_mmap_iterate (grub_memory_hook_t hook, void *hook_data)
 		   hook_data))
 	{
 	  grub_free (ctx.scanline_events);
+	  grub_free (present);
 	  return GRUB_ERR_NONE;
 	}
 
@@ -282,6 +283,7 @@ grub_mmap_iterate (grub_memory_hook_t hook, void *hook_data)
     }
 
   grub_free (ctx.scanline_events);
+  grub_free (present);
   return GRUB_ERR_NONE;
 }
 
-- 
2.11.0


