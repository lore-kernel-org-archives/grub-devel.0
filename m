Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ol-0006Kk-9D
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34396)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oi-0006F4-8S
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:29 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41654)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OR-0000Fq-PN
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:27 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hwr93176880
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=IssktGCg5vEDiO1uGDqoQ7BZba9zBDvlVMGsVu0nH7Y=;
 b=i6MNwvR6Zbl2tmMkueR1Lmu9U/qdCMQEQI/yQt2fyunlmr2rGyovSmz2sOBr1/rc4m3N
 wweM31FXbveQES/wpe32Wogz0Bn/AtXbmMbeScgcLTI5B5vsXYHeP42GtY7qeJV/o/4E
 xggE18wtntwtJ7KTR6tdVrIIy/YMaYjV4elQadvlSUpWar/Wkw3oylWvZxYIhXaxbhuo
 +R3OZSD4ZWfjaU3Zqjcwla4VPn7mJRegwaSTov7ZhsOGgl0EGbEilYE0LImFOubm2Vsi
 E/fnYOpnstkKgd/eZjZqzGW9iDi1FLgo4nl8O/v+BPh9z854aR07Va4nF9sSmklfQldX wQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqn0k03-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54To151176
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:09 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by aserp3030.oracle.com with ESMTP id 36yynpgqhh-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KnHVoGBW33CrhiPfPVekgwHDDC86wCP5AT7J4wUXXj+fPOZrNSFIEY/xEEK5OsXD8ZIyE6yHPmL2PQ1AVQMMt0Lkk/nyKcVJH6x0AbR0y2dl2l/7WSMMNdLO0uaMDs2g6I9ECFbu3Kp7VvQMRk8kETeDtpIFodHvH5V1+1M6ByjmEbDocmjGlhA6aIR4VjMdcyGWxuQYUGu3Bb/z3WqzF+IJikvd13hvBf0+2g86Sg5lnh4fOsMJMqt0hLRLFBtK1q07IyToBt4kN96Li+UUIK1HdsvQv1jlM7e9zhzHAq60V7n8SiWaJyWLtj1B2h7n7HwWC6HznXhD4eHH8XZkAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IssktGCg5vEDiO1uGDqoQ7BZba9zBDvlVMGsVu0nH7Y=;
 b=g521ts2JqnKUqAReYZ7YpceTNEXQaNlNT2jy9YHH/Z3i9BTovK1qAJsd7GHohNa4mE/rb3pXvNWRFFjMshffs5Idq99YRRfmLmH2i3AkbtjjneIETzlE7P5GIk8H/T/3SBzcjckneOVi0BxInalJe/9c6bNucCKavpKXFSusF61dtx6V03uhMNEFMcRamUK/8yLMmsWKlvCWHKqfb6dzqaOWQDllITfZkPNcHLMOJKWBwylKU3j7mJivQJxWHdhfZt8d/fLj/un+gmHwZLwTbzfsB79Wjd2/HGSDHfJdvvhvDHSPvJWyzpf2JRzlbB8BgJXPy+iR2pPlOmDp9lvdig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IssktGCg5vEDiO1uGDqoQ7BZba9zBDvlVMGsVu0nH7Y=;
 b=EQ3xktNHt9DKAVACNyYskALlRESHoRj/jyKpe2DeS6sU7RUISNOteMhY5qoIpgb7TJ4/8aegH6ZAQvBegpTC1offGJjRlBpVZePyihgfSvrFIEcVZvGYZKvi9C6Pm9L699NpfVmsdA5yHC/2ZvwxGzrUbf2QqSWxQfdhofEazvA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5256.namprd10.prod.outlook.com
 (2603:10b6:408:12f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:04 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:04 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 096/117] kern/parser: Introduce process_char() helper
Date: Tue,  2 Mar 2021 19:01:43 +0100
Message-Id: <20210302180204.23887-96-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:02 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: fe03bc76-eaa0-4027-63fc-08d8dda59038
X-MS-TrafficTypeDiagnostic: BN0PR10MB5256:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5256CFC77FE9068E8E650F6DE3999@BN0PR10MB5256.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6430;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: vQgAex9Nk7GxikovB75fbbMfJyf5ksmK32H55Tmh/lDsisWpG4bAYSk8Gmt/XOMcCsT0W0mIn5lWljdMDvlckIcYivFigMMuSiebDDRNtO6hrzwJrAII50dMTncgHvfzq+4nti5obd8gSdvrBSh2Dzm9QdlVCC/C1z2dXSAw1LELxPmj6hrNIB8BZl2czkK9aedyKwssAHPdzvPL1SlFAJMKJNk7o4B4lO2/G44KzBO+mCbu6IXQRAAUTNeLIHsJCBNIZicgtlprv8tx7H30NbmdnPxo9jF8BD7PRa1cpUV7Raaoe46gOAeIMpx8maw1KhEzoJOZIWrcti3TtUTRwGN7kXLeoNKUdPmclb3zj0AFdlgXiBR29/SMzBFUIR4F6ovDXa7bQFz9NCyOBzWUuwVyJnPAgzHD0QdklDlk/Whfy1NRoDF/Oa67qAiM/+80WMFp2GHh69Ro1H/lsZF7kML2sZE3EEw0wYjpVeJxdeAw8ZRhMT3K41ospvW9k6bveIZD7fFDuOOu9fJO0bzLe+OXd07ZHJf5Xvu0g0lsjP6bN2yxPGUEvEbRA82sySr3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(346002)(396003)(39860400002)(136003)(5660300002)(6666004)(2906002)(52116002)(83380400001)(36756003)(6916009)(316002)(6506007)(1076003)(86362001)(6486002)(8936002)(66556008)(26005)(8676002)(6512007)(2616005)(956004)(186003)(478600001)(66476007)(44832011)(66946007)(16526019)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ko1TpYXwBUIHxLjTzSMGso7bPYggc8J6/aidI+AoQ0itf4Q9itg0VBQsJo4n?=
 =?us-ascii?Q?RCnt3cLfOobYEvHkCE3STv/aKalrnKTlVtuSHsQoCu6Kbjc1Q+AIfKvTZSuy?=
 =?us-ascii?Q?SOVyFBuglX936KkIdhDvIa3T1y3IGnjkI5yLf2ji/fHK4umL9ZmhDqBHEest?=
 =?us-ascii?Q?28CAB2sfI4aVkcHyhtlPMFklKnvFyM7zYDCSq1ZHZ7Mq0mBjfG1IAmc5VGHG?=
 =?us-ascii?Q?lZb/v/c6g4GD5mMvbawWDUzwPGHtrNbkLiSBldu9/y71Cr23A6utn3Gy4SVf?=
 =?us-ascii?Q?3h+wNsMsTno6jMRbGcAHrXHkW8/PyXXiNlOeNJ7Wh+E/O6PGc/KRiZRq1mE1?=
 =?us-ascii?Q?HXRrlf0IOFsFYLyFHxh7Mi6AVFyolB1rPY2+zVvkCAVK2feFOTma1uyUXcO+?=
 =?us-ascii?Q?/W60d/8H5g1yS191KvHtl+SvOcNFmtQgO6qVS0WNeQaePy+IgfHJKBfFx26L?=
 =?us-ascii?Q?HTnCZFlDtJalClkimbBDX/J+aYikR/pdCq3TL6LwVg3OsKCt3QJQrH47gb/y?=
 =?us-ascii?Q?b96z3Hg1kpYuWdrNNm3ZHNPt3GzbgDnNTHCNiIiPOwwAX56HpWLGXX6jE/2n?=
 =?us-ascii?Q?02a37FGrZg/1IO15yioW/I4I/fqT8NWSZdDRlm3gavWAs+nPjLvZsIL3Aa7o?=
 =?us-ascii?Q?aX+ZtkCjtYcdqGjKIAOA23uti2oyR55bUWuP3TPK+0+z0rKotz+cbCZY/BJ8?=
 =?us-ascii?Q?kafEP5CcpPGPTIFId0YXO6SfqZkeLUyoHqZs5qb+l+vZ7EY0iXhvlCKLkCui?=
 =?us-ascii?Q?C42aVTivpn6v0DdQiws4v3bresLg7hi3XvjYXRHCPynp2TKgB2/VxdfwsOon?=
 =?us-ascii?Q?8BWiTjbGVZyC0x84XdP3qjZchWe/bx7ZmeXsKxGOVE4fPkQvqo2hj/16NRJV?=
 =?us-ascii?Q?L7B4BKU80Zuv977EA0kfenNyJkGnlPqIj/6t27rBhMWKHaTMZ+RHUAmLs7oE?=
 =?us-ascii?Q?sIXIpyIDhqbwSTluTSCShR0jUCzE8RTl7SfWj2wfeddPqlTxcFUUe6NT8VE/?=
 =?us-ascii?Q?rukkBl5yFLM2WWymfIzFtUuXenme0n68+ylCp9uiu4DDPvAPmuroOFPU5eSS?=
 =?us-ascii?Q?6vLGLIUjK8OwYfomu2XqBqJbgGY8Q1fUj09OM3kQLXjA+/8J7eB3vl9oAPrG?=
 =?us-ascii?Q?CFg4bJIo5kjGva0v/L0tE1RMHlnsjOAQu4Yu2f4dOaStlxtSXnzbcRAkPzQa?=
 =?us-ascii?Q?WPsEjYMjywkU3W4BpdJ+1XIyBCDDA9brCd2J1grmThzJHkt87lGxnIe6yxby?=
 =?us-ascii?Q?vXsY1cDrXRqL2lfn1ztXJienJEwFL364276RTfJ/pFIcE6AMb6snMjBsZ3ar?=
 =?us-ascii?Q?MUEaQk2voo8QsQrpYkttuWqY?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe03bc76-eaa0-4027-63fc-08d8dda59038
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:03.3471 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NuHAnG00EgA5LKwTCRna8+9BLvFpTzob9DY2BacOd6GD2e3mhH7cj/tsmb99MmMOYy8rBPk9Ehxj4Q+CcYdSeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5256
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:29 -0000

From: Chris Coulson <chris.coulson@canonical.com>

grub_parser_split_cmdline() iterates over each command line character.
In order to add error checking and to simplify the subsequent error
handling, split the character processing in to a separate function.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/parser.c | 74 ++++++++++++++++++++++++++++++-------------------
 1 file changed, 46 insertions(+), 28 deletions(-)

diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
index 39e4df65b..0d3582bd8 100644
--- a/grub-core/kern/parser.c
+++ b/grub-core/kern/parser.c
@@ -1,7 +1,7 @@
 /* parser.c - the part of the parser that can return partial tokens */
 /*
  *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2005,2007,2009  Free Software Foundation, Inc.
+ *  Copyright (C) 2005,2007,2009,2021  Free Software Foundation, Inc.
  *
  *  GRUB is free software: you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License as published by
@@ -129,6 +129,46 @@ add_var (char *varname, char **bp, char **vp,
     *((*bp)++) = *val;
 }
 
+static grub_err_t
+process_char (char c, char *buffer, char **bp, char *varname, char **vp,
+	      grub_parser_state_t state, int *argc,
+	      grub_parser_state_t *newstate)
+{
+  char use;
+
+  *newstate = grub_parser_cmdline_state (state, c, &use);
+
+  /*
+   * If a variable was being processed and this character does
+   * not describe the variable anymore, write the variable to
+   * the buffer.
+   */
+  add_var (varname, bp, vp, state, *newstate);
+
+  if (check_varstate (*newstate))
+    {
+      if (use)
+	*((*vp)++) = use;
+    }
+  else if (*newstate == GRUB_PARSER_STATE_TEXT &&
+	   state != GRUB_PARSER_STATE_ESC && grub_isspace (use))
+    {
+      /*
+       * Don't add more than one argument if multiple
+       * spaces are used.
+       */
+      if (*bp != buffer && *((*bp) - 1) != '\0')
+	{
+	  *((*bp)++) = '\0';
+	  (*argc)++;
+	}
+    }
+  else if (use)
+    *((*bp)++) = use;
+
+  return GRUB_ERR_NONE;
+}
+
 grub_err_t
 grub_parser_split_cmdline (const char *cmdline,
 			   grub_reader_getline_t getline, void *getline_data,
@@ -172,35 +212,13 @@ grub_parser_split_cmdline (const char *cmdline,
       for (; *rp != '\0'; rp++)
 	{
 	  grub_parser_state_t newstate;
-	  char use;
 
-	  newstate = grub_parser_cmdline_state (state, *rp, &use);
-
-	  /* If a variable was being processed and this character does
-	     not describe the variable anymore, write the variable to
-	     the buffer.  */
-	  add_var (varname, &bp, &vp, state, newstate);
-
-	  if (check_varstate (newstate))
-	    {
-	      if (use)
-		*(vp++) = use;
-	    }
-	  else
+	  if (process_char (*rp, buffer, &bp, varname, &vp, state, argc,
+			    &newstate) != GRUB_ERR_NONE)
 	    {
-	      if (newstate == GRUB_PARSER_STATE_TEXT
-		  && state != GRUB_PARSER_STATE_ESC && grub_isspace (use))
-		{
-		  /* Don't add more than one argument if multiple
-		     spaces are used.  */
-		  if (bp != buffer && *(bp - 1))
-		    {
-		      *(bp++) = '\0';
-		      (*argc)++;
-		    }
-		}
-	      else if (use)
-		*(bp++) = use;
+	      if (rd != cmdline)
+		grub_free (rd);
+	      return grub_errno;
 	    }
 	  state = newstate;
 	}
-- 
2.11.0


