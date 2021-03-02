Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NE-000424-EI
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33410)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NB-0003tK-Nw
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:53 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46642)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N5-0008U4-1J
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:53 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0I7K101943
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=YGmrGxmnM5NYp3HYPgjvWNWPkWtBS8PvOuf2m3C5RLQ=;
 b=WUby10U+2hYW2EO4Kui+s7K+JY077ckmjZMx2ggtBHoRxg6+1fkbHoRJVmeEPFUN6H2t
 yxQZApBV25eGmX7Xt4OELhnRPv5p2GIeyHGb/0BPkTprqUjRaLLn1hgfcoVcvihjP/YY
 1Vt5ieu2AcX0Ah80jD/hT0mqrNynvNXa/u9C7DbPsCZ6UgODM/3J3FhE2uFOu9srnqJL
 /PA4r4N1shII/hmB7H1nyVkngRY4BSHxpa7qChSLKj+q7RRSpLvr+dHbqlG+f3qlXLOE
 TBaCSWjGAmh34Htx48pVWlgLhEF4fFl93iq9+e+ZigPXuBpuyxe5Vm3i3FXQ01y/qVtL 4w== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kjp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:46 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u2177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:45 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ldyYCYFaUHRuLAaT9pYPS+PX7USOUfBrnrmWCuLjXWa+FXUd4Vjg5SMMPVR2+e47HN/6d3mySpgIuOZbjQ5Uq9MsPsllack/iRQAq9b0hTFwp2xqNjsIctMF+PmbODw8gPcKfffN2RRpbwISRTGlRiB9CuQJTmX2HE+3zuV3VVtd8as+qomyITzKLn4Lkm0vKrxmjbKcNi9TsxxOQCrSuf0zQ1AA1XyvGcpXivhLjIRAzVYjUzMQK82OELoKBeZlWsFkxNSFY8chDLYcRlv0DEr513ivbSQi8knYKEwyJik+OdyTDBEgQHVn+JxSPhtIFbqKwCIEi4SNUoJ8EoQcow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YGmrGxmnM5NYp3HYPgjvWNWPkWtBS8PvOuf2m3C5RLQ=;
 b=LpfSxEyvLlrMQAw0c3aQ8/qcfUXJsAmQ+odKsimsFvGj7vRGZ1RW6aPn9I2GbVrZLhEsvJq4Mcj1nTn4otV0+H5MnVSIHYfRxTBcVeMqvKFyBNEMTaEOKFKi5wSrkOieOUl7E1Kae57NphudTG7vlmxukuOO+1cRvwHv4tLQS6nEezbBokZPnPNYhXSk8sBZWzLQulw6rk6nr4GPP1Pd/Nsj/3pihkOKxdNraeFO5pTRxUiq7xoIHgQjav1RHaYf8DkrDqCooHVA2h4zwwy3QpIsbK8EOZ+GRXKs06mCYlXx8btvIt/aC0OBR/19U/KM/togoFesL0QAiO//1pn3NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YGmrGxmnM5NYp3HYPgjvWNWPkWtBS8PvOuf2m3C5RLQ=;
 b=OvgPN7V8YNFczZX7uyq5SxE+3L38/NbDYEVFKUQqzwle8kUzJXjP7tDBbQta8cvwbPImwtOoEIdQ+SbEASnQMU6EVJCH1iymwWJOXKrSGxhQhtXH1kOiMZN8S6iR+fH8bwZQbJzy0mBb4LMioBa/HuTrYDJLxxdINi4MLDzy5DE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:44 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 042/117] libgcrypt/mpi: Fix possible NULL dereference
Date: Tue,  2 Mar 2021 19:00:49 +0100
Message-Id: <20210302180204.23887-42-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:14 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: acea8d47-5a7d-4d97-b889-08d8dda5733a
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB519200150028945B55A0010DE3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: O2SWil8zE6SkFVNZbUQ59YFVgVezQJeKvH1bk0Zf0IDgEwvNQH6kUZkgyvt3mnDrm29h8GNDRiW8vQg3jx28DSWec6vA0teID1EBtPEeLmmw/kO3yrk+Zky/b0fd8XW+ks3Bu/HlZpI9t/amf9ksuMzpLM47DD4RMaUK54bFNh5nIBrZgnJU0LhCAB+dt+MyobwBFTaTkvZd3Mo3t73EwekoTbUihqn2LByiVnmGlF5Az2kGKPX2WvQTkZVDaiAw44cmyjEDegPumDHGLB1DHr6Jh8OmMNi4pO4DeeY4t0p9c7AfN1TEnHikFpM9YQO0zhKrun0imyCrsPMYIeKpsRlGDjQXufBVIujn9JAb3KPNNWddpYfeU0Nm/6Ph8hZ7F6YY7TaIeOvBuyRQatxtjNeXmAJ96OuJokZ9Jr17F8WgYve0ynd+/U4LbM9ktgOAyYWgZ8CUCxaTERLGGaYlmbfdnW+KPWJEwCPiLzbZoEXu+NIAP/c5MBxnQs2qCEmPZI856JH0EwE4Q3561hoDUw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(4744005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?qANExFE4awyTU9yTy7kFKhbg3IzG6VvBfj48s6LJnMHV2pjc1VuOxrK8jKy0?=
 =?us-ascii?Q?iGZJrr2RDW35IHOoONE/QMJlSZhRQ0e9RyDoTlDrhaf5VGaH2tvE0cv3bXQv?=
 =?us-ascii?Q?gq2OCos8pzFqUUdow97rP1OLRD7KqD8sLUAxqg0UkO1/tnkQe1a6cdONLyiH?=
 =?us-ascii?Q?yju8/nDc9p8RmY0tDeY4YZ/SnXF0iI7JchayDFTbaTglRd0iyzXRS4fjvC6p?=
 =?us-ascii?Q?7bPX+mV7Jv8nlzjBUD2wVE0aVHOyVkOcy969QRPaiF7gTwy9DioUVWKl+h9e?=
 =?us-ascii?Q?T35DIRlFZQLuWxb0eVJfiHWqZu5re+Tn+pvrK4sAnAra+aj6qIrguvAleb1+?=
 =?us-ascii?Q?kdxj7TfK7SrSdM1BpsJ4182ainjj5Iy5LO93eHWVzv1qEJMctwWePQVLa49E?=
 =?us-ascii?Q?r7REw2C6eMIBh6sIzQFu6LyIXxKhF1p78TXmZjCVxeN+ONB028UKO4WUxtzf?=
 =?us-ascii?Q?YbhSd8cnWI3BRl0lOANCVQBAvLzOIMiY2huz2z9aYuEnZ4Th5erCTmq/1WW5?=
 =?us-ascii?Q?zfneUW2J6WZYF+E1iN5A1KFhcJ7We5JGegjrWXogi6kqhrc+DeAPTonvfL9x?=
 =?us-ascii?Q?wYVt5WiPfKDpGOCmln5p3YIa4f8He7Jq43OSpTio3UvWMhdOLJuPNwRzws4i?=
 =?us-ascii?Q?ns33f4QWuFAVRS0LTu5OmmIw15ARaGHnj6y9Oshltx91/9bviFVU4Z6igEQu?=
 =?us-ascii?Q?GF1XB9wdFdmFa3kBHC1li4hq8OxsgyAr+GpPssWq93CpXzZSlbFBCq33mkoy?=
 =?us-ascii?Q?MvFWMeZOPskz+30rvQlbM6Khva/dfwcLWVjvEV/Vf3eFV8OS0LoJDBFgkqin?=
 =?us-ascii?Q?R8X/WyhkItYPKtd/DwXiBNiZM8qZGJ5f0nuziqfx8fijhchnEP9xZxalqsfq?=
 =?us-ascii?Q?KXS8g+qaQG1Df0RxhGHICLaznEaa0Q86kQXVYbSmrwO0rf7HUbjiX151mWrh?=
 =?us-ascii?Q?lbJtGHToqdcd83XcXoq/RLF8B9JDvLZ1ygW19HcUdLp3mhRfRRWkKzvRT6Oq?=
 =?us-ascii?Q?Vq+T1Zi9eKfcuiWwam+cN8iwxp3vwCRtS8KyN7yzF/fjiF3d3XHnrOp8IHP/?=
 =?us-ascii?Q?YAM77S+cxT+TvENHRrjFkyNgnKLkf3e1M365gJooH2BdBBBti+VX3SnjhnXt?=
 =?us-ascii?Q?TVICZ9l5PM9oLC6I8EmZfiMntu1O2v9xKmTxs+V9ga69rb1s9GsyWC0fbGD4?=
 =?us-ascii?Q?oowYt+x0EKF1oWI+GeSRc1+psujoTP5y41FmcXoj+JhcoEXaNtqAEP1SR5+Z?=
 =?us-ascii?Q?u5ysZZYOw2FhPPU86LK7J2TIomVvCOKh+WkUOL4J10ETTs9bZXNWenmg3yIU?=
 =?us-ascii?Q?FZpuumAwLJ/pLI1ynadY61jG?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acea8d47-5a7d-4d97-b889-08d8dda5733a
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:14.7654 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pq536InQTIaGphojQ8w911QCsuNo0suIfpVey1SZ8no0i1Omy85TrpnBCXoOHEWm2XomBsFkLy+LrPejbpPEEA==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:54 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The code in gcry_mpi_scan() assumes that buffer is not NULL, but there
is no explicit check for that, so we add one.

Fixes: CID 73757

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/lib/libgcrypt/mpi/mpicoder.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/lib/libgcrypt/mpi/mpicoder.c b/grub-core/lib/libgcrypt/mpi/mpicoder.c
index 7ecad27b2..6fe389165 100644
--- a/grub-core/lib/libgcrypt/mpi/mpicoder.c
+++ b/grub-core/lib/libgcrypt/mpi/mpicoder.c
@@ -379,6 +379,9 @@ gcry_mpi_scan (struct gcry_mpi **ret_mpi, enum gcry_mpi_format format,
   unsigned int len;
   int secure = (buffer && gcry_is_secure (buffer));
 
+  if (!buffer)
+    return gcry_error (GPG_ERR_INV_ARG);
+
   if (format == GCRYMPI_FMT_SSH)
     len = 0;
   else
-- 
2.11.0


