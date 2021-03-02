Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nl-0004pe-Me
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33838)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ng-0004c3-Or
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:24 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53734)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NV-00007v-Cp
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:24 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxRIP041401
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=PyGKWPCThOdsYkNfr5/vdmNhsrZMswIPdPIMCTqF4A8=;
 b=C5CfUgo4SSsqrDUPg61cL0GaHX2TpNcHJgsFfLZcrAROwKgYTTSmfyf31Rol1kcm3Ju0
 cQ4Gk8uqkHdvdyqD0TA+bs+AuJvyZbd+ZN108+20DdOrxpGqPmRU835B/dcEjqdFT+7R
 o6m0g6ubbkl+NpmN4pYn3KRPhvMA+WHcYnDvrsqk+CS8NQZu27BvkWDT+rochr78BtS+
 RehUYg/98afptoBQ4lg3ePwKN3rvXSXecnTBFGfKJ+fXB9hi0kenL6XETwFRl0PSM9/r
 QxGDev6WjBfG1PswonM3rgy0QYptKhc94YMTqjdE53O9VGsbD6H5XSQhzWdG1ob6ae9o AA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r0w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:11 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I10F4172945
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:10 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2109.outbound.protection.outlook.com [104.47.55.109])
 by userp3030.oracle.com with ESMTP id 37000xc0wh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XkUgrJZvCUES5FTTNdIzOCrFFDo53cLF5UsBtEBDgj+aDFe7GTMcFDo4z30O6lFUtB+nqk+2KiXMYJ5IO8l/Lx2jsBM4by8/yIp7Ar/7suXnnkjrGAgBcsEDowqaANFccoTc8319PdYfwZyEXOtL5ic5JC3qQAiGhp8O81AH0QiunFAqKKkGYQ0P5ANHM3vTEhh6FE7+OeEIKwiadFCuf6Ie1mfre0eoYZVf8PgDHFkJEvhpqsSXXQYfNh81d0usCYHqK5G8zpYdOmhNYle0chwnCedIZDGxiOpicf+Up00Sp8Xo/C1DxRkuCBTamr1Q5RQT1QpagBaevI2CqEFD9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PyGKWPCThOdsYkNfr5/vdmNhsrZMswIPdPIMCTqF4A8=;
 b=GVMD3fp6FwpxaBuP6lXnBMIb9xkD3UO8C8/GMF+dq1AqndxZRXa+mRd83cGUm1/BYKcZoVSY8smYRVf4WBZ6m1G2jSi9c5ZfeCCzdkE++JMKPZ674zeFQ1ZXOqGk4i5BHrvo+QTSWLOH/zkniNo6uWfLTfpkTMez+5TbqjBrQ5zzEzek7AxNajDIZ8B+gUGXJJk2VHo5lBYm5MtG+UIXih/e6HlfXMBW80rgqWT9/ogmCXc7VLZNc4a9CD00UnJN36Igva71yhPRyFx6vRqtftXlloJyga3/VwMg/58wPiqKskFK/FAnX5NY29eK7IqPUDiEA+DaiOzFJirygAQ6ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PyGKWPCThOdsYkNfr5/vdmNhsrZMswIPdPIMCTqF4A8=;
 b=lXZi/uuEOlWZxw29DkSPCh9clZHzVBiWs2FyTwlT+0pasyr/J3GFZN0F9itlILdQdhojsBK6fvTTnOLpWk0/LPWLbKKstZOaTz70sDxAKEmmoLxZztbbbYHbw5X+9emL1NO5kc6uBxOIYEAuJDf6Q0pM/LmQ2C6Hr/WED2mlyWo=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:04:08 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:08 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 065/117] commands/menuentry: Fix quoting in
 setparams_prefix()
Date: Tue,  2 Mar 2021 19:01:12 +0100
Message-Id: <20210302180204.23887-65-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:34 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 65f00980-c865-49fb-f4c9-08d8dda57f21
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1314B427B86022D12FA23F17E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5xx+30heDjDNquFU7TLgqUvz9iYEIvT+UQsSCUBUPOKncgRl3dYVVp3Ddb8lhZIqIjqoLA6au7nFt9RbD3oWQ6h5PbWThWyQL2V/qSZnhLNouIVssh+cogofetLXYIqGSOG1vd6DBtOh8rf7nknxbbbo0sqLECfy4QJNIr0jT1Uc29zAda4H53WQtS45402Ykv0YaiBIu3/7eepR6OswC4tIDIOFlhBUA98BOY7Ans1dMUQDiDcXYRQaavmVYhjDAnGhpxOaMM5UC2+LKJn+8FBAVT/LVBMfGE8TqA20Z6AG98iaJWH0cR69FYuy4mKRm1yY2p5R6u2ncdUXD6YD+2og+qhuCXYCkcsvBz64P8HNLN9H7WtY2m6xcElX2znHJnuHszDCmhoVsGaxkr9Kw0C4VmguCPM6yFd9NTOmoSwAWgLkybhxldBoV9jqf/CNpN7wvPriz2jBKI37H+UH41xOYjVm7fNXs5nzaNn4BHIwEC1pqQv7i4TLffl0uAsPhH7f7E+jYRIZZEQPjnRYzw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(366004)(136003)(39860400002)(6916009)(26005)(52116002)(16526019)(316002)(8676002)(44832011)(186003)(8936002)(66476007)(2616005)(956004)(478600001)(66946007)(6512007)(86362001)(6666004)(1076003)(2906002)(6506007)(6486002)(83380400001)(66556008)(5660300002)(36756003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?RhoUJcVNu+oZeh3URdql5s5gOwb4ndssIqGwtONrrPxzHbZG43fslhW/7IIZ?=
 =?us-ascii?Q?t5TY16Qp4wLkGpvUOCf6foebKt+DrdZnZE/PxccvSVT8JaD6DnyPgF/iBPm3?=
 =?us-ascii?Q?macBvhdJ/1B1X2EiQmSEzWAHSrSJCuzeQQYXveNNqtpyKOgkh3e59aZpJkpL?=
 =?us-ascii?Q?wxYDCM0Stu3tjvWRso+XIKpI5BjGI5pdc3eSizqIoRzZ+c+sBQ2FiYscs0Nb?=
 =?us-ascii?Q?cMK1jeJ6mS7dPXQLVkygpcFWkPAD9jd0yafVGAOSH2xfN5s1uqmjwOitMw+5?=
 =?us-ascii?Q?ZPQ2EDF4QRkUy0tPikPMnBHokKEcBHhDSEghf7Pwd94xEL6C994irVuRbE9h?=
 =?us-ascii?Q?siq/IDpvNZHqjOL7tR3DVpAu8RbRTF0YVkeV2XpBlZAjnBpB5hP3h/r6Vl/2?=
 =?us-ascii?Q?VUwCELQilQ/9VdKMV9JBDqhDCHyNfF1UsQkec6sdOmUklmYR/EcWbpAQZlBE?=
 =?us-ascii?Q?wxbghFpoIuZL7xNON3QplpBs4oWDjx0ApRcVTPRiJ7/M3SI5QLxav9tPUp0o?=
 =?us-ascii?Q?Z7PeoS1VOXO7Y29M0mKsHlJYJgWH61e+a7r36DRa4QgwAZL8S2innCUPd8GW?=
 =?us-ascii?Q?2hXxCAM+dLSLNRByWjQsayimrYIhsyd6qi7mep+Ke6+32zfJ98ZQAcvwir+Y?=
 =?us-ascii?Q?TdkTRoqSveVxssV41xqOLC414H2s4BBJnTgAvV5HLl+Tl8VTB7ORd8odF6MK?=
 =?us-ascii?Q?bcCKlBH1rTDrTm/OehNfAz6UWCJXgd+/pASqLlA8+GfFVNeB6CML5PEX0qBH?=
 =?us-ascii?Q?BOU+8B7+Lp+QGhoIvWEsPeL8NhtZCFZxrE8sMEorWjGG0828OjIgoSAvk1Sm?=
 =?us-ascii?Q?QpKEkP2p6jkXkLiWf4WdBFR++VsBVVz2vPc2mVL9mDhJ98Ags3+rh77W47wx?=
 =?us-ascii?Q?5Z7gonDbn/3oll/ugULcxrTm7bFecB1ZSdCEuD4cPThw8p3pK78HiVfd+YH+?=
 =?us-ascii?Q?omAXNJYXiBrrqPmCSJ/7WwqPWqoXp8F97t5NHqEFCKbHD8FZKqS5urW3n5Ab?=
 =?us-ascii?Q?5cJVkRsHdp+cLz632SVnkfSabCb9kT932W4sE4aKGAcHtFZ45U43Yww1/DJC?=
 =?us-ascii?Q?d9+MR1aHU9s1NZfLvEakK24eSHXGcZ3AMCQX/OszBWV7faDBNilzCg0MuqcW?=
 =?us-ascii?Q?OomgMKSUX75I8hF0bQ+8ejuB2uNVibkHKY3c5/bVLJpEjBmXTJR8hESyVk8S?=
 =?us-ascii?Q?jDSubR4bSBZMcLX3PM51CxmjCDUhODHi/YUHJIev9xXc6HHS+uambGvhDt43?=
 =?us-ascii?Q?yAY4Svu7VbyylzSUDVnLjW1ptPwed89ACiNRvX06nstjKW/IFGP0oKHQOlRj?=
 =?us-ascii?Q?382tk+lFm4MnvxGhamlDIVhj?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65f00980-c865-49fb-f4c9-08d8dda57f21
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:35.0166 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V9brjqpQkxTshOxiKxb4lHAXSxjL5ju23lNajpeG2NgAXGoX3r0VLoNOkhpw57APn+2+Vy0wAPdLGhAnnm4+0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:25 -0000

From: Daniel Axtens <dja@axtens.net>

Commit 9acdcbf32542 (use single quotes in menuentry setparams command)
says that expressing a quoted single quote will require 3 characters. It
actually requires (and always did require!) 4 characters:

  str: a'b => a'\''b
  len:  3  => 6 (2 for the letters + 4 for the quote)

This leads to not allocating enough memory and thus out of bounds writes
that have been observed to cause heap corruption.

Allocate 4 bytes for each single quote.

Commit 22e7dbb2bb81 (Fix quoting in legacy parser.) does the same
quoting, but it adds 3 as extra overhead on top of the single byte that
the quote already needs. So it's correct.

Fixes: 9acdcbf32542 (use single quotes in menuentry setparams command)
Fixes: CVE-2021-20233

Reported-by: Daniel Axtens <dja@axtens.net>
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/menuentry.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/commands/menuentry.c b/grub-core/commands/menuentry.c
index 9164df744..720e6d8ea 100644
--- a/grub-core/commands/menuentry.c
+++ b/grub-core/commands/menuentry.c
@@ -230,7 +230,7 @@ setparams_prefix (int argc, char **args)
       len += 3; /* 3 = 1 space + 2 quotes */
       p = args[i];
       while (*p)
-	len += (*p++ == '\'' ? 3 : 1);
+	len += (*p++ == '\'' ? 4 : 1);
     }
 
   result = grub_malloc (len + 2);
-- 
2.11.0


