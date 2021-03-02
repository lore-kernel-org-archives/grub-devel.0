Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ob-00065U-At
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OS-0005yh-2u
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:12 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57074)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OK-0000ET-QB
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:11 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxjuc180714
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=c2x9iDZ4tsKElME5iodOAcDRa1zGNbQwSxqqRyNtO5o=;
 b=IjJtI6saAZMD2Gc2iKn90Na12GILOyfbWND/fTx3UEXTJdKfWH7heCP+f2M0eqrd8RFv
 c2T4SrJ29Z3hIesh0a0Ukx0sBbiQp84XymJ6s44k6nGS3EQWLwUdJmuOZomGufrm5XkE
 I3lMy7Ov7POZS90BfSOHlmZLcgl4cTS59hiXUuKB1wcGxpfJwbDxZf3psOXAXtuIT0kO
 fibhvrC/JyDGuzthtYFL57f/3LiE/uAVgD6fc1kTA0A+lcEmhA2ht/lPZoIroYPcGwhK
 dC/4nnZ2qvXMM6ssLcG8SI7bCnmXWN1DboZ1VrWfYBS2FmW2gg9LCQEkuSOYEpzyPIG+ LQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 371hhc21ry-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:02 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I50J4189474
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:01 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2054.outbound.protection.outlook.com [104.47.37.54])
 by userp3030.oracle.com with ESMTP id 37000xc1ka-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bfLgWxMMWI4m4hpYHTKAQBd0x9pXARiB8m8BVVCWRHlHx4U5hRYM99yMpWrJkanXxvwZIJEPQLd/lNCQXNMqz6iN+Ex6BjKmH/ksjJ/s1RtMrzuMOXXnRSlXyU0szwwtlMpOZ3BlOTRciorHEDkSbQVaWUnLCjZ4grRqc6Mnrhw9K5vRt70alwelyyWn9aPm5vrSYIOXV/9cNfs1GjWwSHyPjVzbh3W3j7kKvaVu2NYIj1rb40D/U+XvkF/CRw8Y7dbteXytR5dKGuFPhD6ZgGELqCfghsA3EFeKoBH7cdzXWADY136x0Bs33lxMrF8dvqaO6zk+TGvV09Djl+sd2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c2x9iDZ4tsKElME5iodOAcDRa1zGNbQwSxqqRyNtO5o=;
 b=DlJteteWQL6uZQFGdDJ4Vb2zwJNQ8Zaz/LHhWV4WLJVqhbVCZF2FfPfix/UDqJDZPCPe1zf9OEImi7Uly4c2ULk/xpo2scfVy7PPJlWBZQqGKqTtpO++1nguMhKVrIqiQLCSJt0ZbcZIF1fFHoiHdpFR1+oUBYxFoeQs3IfTPFtPUFBfN5HYsTmzKgnylO6ObuPD0boNpp7C+8JCZdgIGXbGG4MIGSjmUEQv5p7uUQFAO0ErJf7TPK/f9tQ5HZFX01G9u7+NoFhQwk7lG7iQmzbKP74GCkDuF/nym5CoGqQ9RKwTa0ZZpVrcTik+Z+OWhHleNj2wc+9TzEELVd25Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c2x9iDZ4tsKElME5iodOAcDRa1zGNbQwSxqqRyNtO5o=;
 b=VHU4NKxoBEP6PmW86mpBuq/nOMhTvEUredioGpT8Ff9WEr9GReF+nska+vCjP9Djc89+xEouua1+xuwG3nlVxrCntPAO3fg4zwQXp9qY2mlNN4ttilJwlj7vhmPNhOwo5hFf2LusxDko5tqPvmN04XnJjzwdrKyhBtz2Wg/XajM=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:42 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:42 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 073/117] fs/hfsplus: Don't use uninitialized data on
 corrupt filesystems
Date: Tue,  2 Mar 2021 19:01:20 +0100
Message-Id: <20210302180204.23887-73-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:41 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: bf388061-e72f-4440-0c79-08d8dda583af
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB222564205875302A751906BCE3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: vZOEdp4G1ji7VCxbv7LjVJHe8QNHMK8+5orDk++SOZDabNapYjq8zo71sqrCYc6mqstPlb6OarXWJY87pi5LzDkX82QWsGDbsgxFVqtglltj5FGrkU2wDnEq3E0p6Cck0V8OzCxc9oikOfCUldd21vXPmbbxTP6AGwjLxPcZE31MzvjlFShbhEbj4BNRMNAuWMB6woiwzvLE1uEfNwWcamP8i5bUppthDbyxPVMIVeeqSCs/TpoWO3m2YZep0LKrcXJlG63OpS0UBzxc/1LOLri4Twk5/C/agQW4gVDew3SNGTv9KM00O2qO8/KPbgyvJwNw0yzs2cEdT7qYf+y8/eNeNTWX64pseGKbdaA4n1e7xA+TwXcXhISH4NEskuE/FuzLSJPtTAIgy9YTtnN3fWd81Bx1HVCVyyxtvEwj/uEMCpnezsdQk67CUBVkTNKv2tjoukmE4JNEHgZM8k/Jzdo/JAb6W7Qswg2aYGNJxmIsRHyC701+lIWt5tJa/dHofr5b9Z9J9gcPuMB5oSPZ3w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?8sKPq71eeg24de9Ovg6tHNOHSCpDlSiGPxONWz6MmqfB+DpQ0KiIlDL2rDGe?=
 =?us-ascii?Q?fA+RMGxkaVM1ktaXnDKgT41orTP1+tLT/AV8qWv7XHezPwxmq4/CSE5uJgAl?=
 =?us-ascii?Q?EQsb9nDZSbf6Z5zH/X3yXxxNVGoLU0tPLnMScNxxdOceWdhY692XXNUWoI1b?=
 =?us-ascii?Q?as7IWwuqRAzGP3e5T1wyevmRWzxINaAXSmTJXHSi/b3P5wVdw0chLXEtyNth?=
 =?us-ascii?Q?ov3Gwnw8g8w3AeFUZT+GHd/0E9qpDwdq8ec4eg9Sc2GENfT47OcHyw4RfSyM?=
 =?us-ascii?Q?ibnm4Q25ra3F55wtKBBwtkkR+Be1vBu57vtGwqitGkMVe+Id3D3619ek5vHn?=
 =?us-ascii?Q?jMg8WqQ7kIFdhZftcT2k6RNmtRnMEE2mUglTtQYOZFMXZmERb3q7wNc7G2/d?=
 =?us-ascii?Q?SL7Rhr5+rtvQHxfGTqEjCn9RBQQ+4F54KJzgLhoWNSovDZyPOW+P+Evmu4sA?=
 =?us-ascii?Q?Vx1d4Mp7ewAY8fSfKGzChXvuFXCNMO0dx4jmeMZWs4lggNlT5j8fbnoqgwJ8?=
 =?us-ascii?Q?aNB6In9aS59IrDr3P2Zzqt3gKT0XZZClX5TDC8Rz/o5VA3wqt2owrS9yhT1T?=
 =?us-ascii?Q?BAEAQvL/JyA8cFU+jwR2OSQSIgWTQtsV9Svy0sAClObxH+BO57ftAyKd4om8?=
 =?us-ascii?Q?yVqctpC5Xs32Dl2fp6+/fSa20JnrT1jsprjCHPmkF0/AxKfTF/9O/uBW8A1A?=
 =?us-ascii?Q?VABvSr5iVypkOD+w7euEvfWw5Y3ykdls76YnVq8e/xl4vC9yWq8XqVPX663s?=
 =?us-ascii?Q?hfTfn+K7hNBfw2moJykVPw0uw/lt4vhWTflHlY9Xxj/mh/LtNi3Yni6l7fCf?=
 =?us-ascii?Q?tMk9KUe9ny0snNNGk++PLV2Iz6EkoWh0tNcQok0gWPLq6Hu3dqMgl/+b9NiT?=
 =?us-ascii?Q?41ZZMpRvtFWnrGug2vXv0KPa2wr8/etzoZ9d/TU4mF3X4y57hl+/FVW4RC5/?=
 =?us-ascii?Q?JFU/BYSj/xzf5KapVcGsEkze074wtJtZaGz/9rzuxUuvcGTCmqWetEJjr/7e?=
 =?us-ascii?Q?eev8rlG5sS3HlvJuI3QJoF9mMz+62TDYsDreeqt5rsBzhN+wDEvrg4WAPs3i?=
 =?us-ascii?Q?OUbpMFXpKgaZifg4MbYsD9I/0HAIdaH4ufzxuYKEov7kEmVaTKypqdsNiBd5?=
 =?us-ascii?Q?hFEnqWZIk/RIeQPL7UE8Eunlo6rLD1o1tQoKLWvBicDBSLJ5togb/+zj79Rq?=
 =?us-ascii?Q?TopeauwcM7k/fEJLK1cdOUjedzzdkLxcu3OktwmsVELI3ArYyMqJzklbAHh8?=
 =?us-ascii?Q?8auQCpiyOSLctofQLxejW9f7u4xxT/txb34Y3gI7RQZkAwF9C3pPvuwt0ol4?=
 =?us-ascii?Q?QnN9ZUXZfeX8zKoNodcuxzpl?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf388061-e72f-4440-0c79-08d8dda583af
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:42.2854 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jzk1gHLiQVGcxi+93nwxxdaI8Bwppdfncmub6QAFgGe1zYW5TfEbEdpcORggsijaR72XFQGJWSh1/avNn8xTEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:14 -0000

From: Daniel Axtens <dja@axtens.net>

Valgrind identified the following use of uninitialized data:

  ==2782220== Conditional jump or move depends on uninitialised value(s)
  ==2782220==    at 0x42B364: grub_hfsplus_btree_search (hfsplus.c:566)
  ==2782220==    by 0x42B21D: grub_hfsplus_read_block (hfsplus.c:185)
  ==2782220==    by 0x42A693: grub_fshelp_read_file (fshelp.c:386)
  ==2782220==    by 0x42C598: grub_hfsplus_read_file (hfsplus.c:219)
  ==2782220==    by 0x42C598: grub_hfsplus_mount (hfsplus.c:330)
  ==2782220==    by 0x42B8C5: grub_hfsplus_dir (hfsplus.c:958)
  ==2782220==    by 0x4C1AE6: grub_fs_probe (fs.c:73)
  ==2782220==    by 0x407C94: grub_ls_list_files (ls.c:186)
  ==2782220==    by 0x407C94: grub_cmd_ls (ls.c:284)
  ==2782220==    by 0x4D7130: grub_extcmd_dispatcher (extcmd.c:55)
  ==2782220==    by 0x4045A6: execute_command (grub-fstest.c:59)
  ==2782220==    by 0x4045A6: fstest (grub-fstest.c:433)
  ==2782220==    by 0x4045A6: main (grub-fstest.c:772)
  ==2782220==  Uninitialised value was created by a heap allocation
  ==2782220==    at 0x483C7F3: malloc (in /usr/lib/x86_64-linux-gnu/valgrind/vgpreload_memcheck-amd64-linux.so)
  ==2782220==    by 0x4C0305: grub_malloc (mm.c:42)
  ==2782220==    by 0x42C21D: grub_hfsplus_mount (hfsplus.c:239)
  ==2782220==    by 0x42B8C5: grub_hfsplus_dir (hfsplus.c:958)
  ==2782220==    by 0x4C1AE6: grub_fs_probe (fs.c:73)
  ==2782220==    by 0x407C94: grub_ls_list_files (ls.c:186)
  ==2782220==    by 0x407C94: grub_cmd_ls (ls.c:284)
  ==2782220==    by 0x4D7130: grub_extcmd_dispatcher (extcmd.c:55)
  ==2782220==    by 0x4045A6: execute_command (grub-fstest.c:59)
  ==2782220==    by 0x4045A6: fstest (grub-fstest.c:433)
  ==2782220==    by 0x4045A6: main (grub-fstest.c:772)

This happens when the process of reading the catalog file goes sufficiently
wrong that there's an attempt to read the extent overflow file, which has
not yet been loaded. Keep track of when the extent overflow file is
fully loaded and refuse to use it before then.

The load valgrind doesn't like is btree->nodesize, and that's then used
to allocate a data structure. It looks like there are subsequently a lot
of reads based on that pointer so OOB reads are likely, and indeed crashes
(albeit difficult-to-replicate ones) have been observed in fuzzing.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/hfsplus.c | 14 ++++++++++++++
 include/grub/hfsplus.h |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index 1c7791b02..361e5be49 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -177,6 +177,17 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 	  break;
 	}
 
+      /*
+       * If the extent overflow tree isn't ready yet, we can't look
+       * in it. This can happen where the catalog file is corrupted.
+       */
+      if (!node->data->extoverflow_tree_ready)
+	{
+	  grub_error (GRUB_ERR_BAD_FS,
+		      "attempted to read extent overflow tree before loading");
+	  break;
+	}
+
       /* Set up the key to look for in the extent overflow file.  */
       extoverflow.extkey.fileid = node->fileid;
       extoverflow.extkey.type = 0;
@@ -241,6 +252,7 @@ grub_hfsplus_mount (grub_disk_t disk)
     return 0;
 
   data->disk = disk;
+  data->extoverflow_tree_ready = 0;
 
   /* Read the bootblock.  */
   grub_disk_read (disk, GRUB_HFSPLUS_SBLOCK, 0, sizeof (volheader),
@@ -357,6 +369,8 @@ grub_hfsplus_mount (grub_disk_t disk)
   if (data->extoverflow_tree.nodesize < 2)
     goto fail;
 
+  data->extoverflow_tree_ready = 1;
+
   if (grub_hfsplus_read_file (&data->attr_tree.file, 0, 0,
 			      sizeof (struct grub_hfsplus_btnode),
 			      sizeof (header), (char *) &header) <= 0)
diff --git a/include/grub/hfsplus.h b/include/grub/hfsplus.h
index 117740ae2..e14dd31ff 100644
--- a/include/grub/hfsplus.h
+++ b/include/grub/hfsplus.h
@@ -113,6 +113,8 @@ struct grub_hfsplus_data
   struct grub_hfsplus_btree extoverflow_tree;
   struct grub_hfsplus_btree attr_tree;
 
+  int extoverflow_tree_ready;
+
   struct grub_hfsplus_file dirroot;
   struct grub_hfsplus_file opened_file;
 
-- 
2.11.0


