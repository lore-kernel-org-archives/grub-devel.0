Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nbnsh-00044e-W0
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2022 14:26:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37740)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nbnse-00041j-Ve
 for grub-devel@gnu.org; Tue, 05 Apr 2022 14:26:16 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:44642)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nbnsb-0005Mj-QC
 for grub-devel@gnu.org; Tue, 05 Apr 2022 14:26:15 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 235H2TNN012558
 for <grub-devel@gnu.org>; Tue, 5 Apr 2022 18:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2021-07-09;
 bh=dWyVhv1ysGknSpGbulUdacnkbNOYHrw94dqVPxy0daM=;
 b=nI8V0spzD9JiamrlOgVjlykv7XElmhDqjGCGHfzeD1HubPnLUr2b4IgxGDGv8dzKlTPL
 n5jKsbNh6JD9X060VvlEQY8jsgSPD0lcsW1lr9N1rJz3bhXUvWMJPDO3wDm0CJ6yIZMl
 K+LHJVdmTS3uFwZNJfzhakYW0VXYir6Pa1CAuP7ZF5mmKM1igCFKbHYKw6VJcJed3uRU
 q0Ykzyy5gVWtcn1RKec3uyPwzUFcQ0J0Rh8hqEoSZ/f3Fiv7Y355HwDkLevrO8ZwkI+1
 JcprlcuTBYqBxCRAEbwaiwyGIhCQCETzL6Z0wJLnwOktSKsVncVlzOt7w4BqhoghV1xl fA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com with ESMTP id 3f6cwceq50-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 05 Apr 2022 18:26:07 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 235IGOfg033160
 for <grub-devel@gnu.org>; Tue, 5 Apr 2022 18:26:06 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3f6cx3r8gq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 05 Apr 2022 18:26:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VIeDhqIJpiHhyPXwiWm4NvPTKoQvdKosMq8xBQe2eEzi2bpgKpO3t22kNBCvSjMc3lIXe6TaBuiGQTDiQS5L8BQ4jcR0YLbTuCeUFNvXWzdydsgwgfV7vIenYf7plxci94xrBAr3cpnbkChb6CK+4ZpwJDWL9UATk0NGJepC1kD3gOmUjr2qLEBrLr8FD+ERrNx9BUdC2Co/suI6T8i1eMyWqS5lJM5C8ypHXMaZFeYWNeF2KdkbfVW/VsVkSsaZRkKBuYvs+7Mvbt2gy/havMPsCRyjjvwjOCPHmWc70siceOeJQrQJPsyhy4LKNnnSDOAz0JNdpWkvMquwSqQ2Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dWyVhv1ysGknSpGbulUdacnkbNOYHrw94dqVPxy0daM=;
 b=H+McwpUrpr2ufi9eOYpQVnLZ+ZHssqod6ll2gsPspCfgXTN7V4LLIRHi3x+TUDXFPXfc3LRK9MHR7f0AbnbFZBFoG+RP5621EGm9bEOoOcFlnDu+iMjMRdBq0twmtf0TyIjuc2uCaoCj/nwkGRkP5ro7YNmDxln0VeKS9DWIt5cXBN6o/LAXVOszQyyh+okxVp4h0AhhE3zQbd7F8xmvI8qYIInbMHxiOgMBpfrc/rW7ead8Yk/pjOXkqoSEqXjwNE+ki82vjzvUGZ4+MdYlLZavr5lpc9Yhs41ht04OmIfwP/v+tweDmJCZFYyK/vJLmqNha27zzqeWdbW6FpJzpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dWyVhv1ysGknSpGbulUdacnkbNOYHrw94dqVPxy0daM=;
 b=xPZVuWvPMyPTTOOjYTs73ZgUGBWpGYLmtRnxKalC+h45BKW4jhwLda8PwHqxFSC2a7B30gKxfR8nyqXCJVq3TTiewbEOcOytj1jMQJFq0TpIrOVXbyVGr3H+KfuVFndztUX9zydF73okSMjhJ8jnIAZnt4RxpiTsPB6WlkR3MkM=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by DM5PR10MB1882.namprd10.prod.outlook.com (2603:10b6:3:10e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5123.31; Tue, 5 Apr
 2022 18:26:03 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::3917:6438:32a5:f7e2]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::3917:6438:32a5:f7e2%4]) with mapi id 15.20.5123.031; Tue, 5 Apr 2022
 18:26:03 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: darren.kenny@oracle.com
Subject: [PATCH 1/1] jpeg: Fix possible invalid loop boundary condition
Date: Tue,  5 Apr 2022 18:25:52 +0000
Message-Id: <75af16bc2e46bba677a55fc1ce225ff5e35c6321.1649183118.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0004.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::17) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5f455cc9-de76-4a5d-db74-08da1731bdf6
X-MS-TrafficTypeDiagnostic: DM5PR10MB1882:EE_
X-Microsoft-Antispam-PRVS: <DM5PR10MB18824F7B2916E83A3291FAF9F4E49@DM5PR10MB1882.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GCsTCFrCX8wnHm66rGxoGA8fhFS96Kd6RwM5kqumt086UUqdJjXD6VnC2iLYSxI52if3JLmkjbLC5k3aeX8vCiyQIeVYXZOISTZy8JjBwn8ny3KkGt5/q96OjFTOwFMMmH8Mp8HjBpU9JGLN2wMgr6+DglLcvWPc339jyCymuJK1gFMTbMrHksgyIZFwXMxc3gUbe0fXBM3StTDoBp1FF9BqSU+7V8vkshWq0PzluZILRuQh47tfk8YdYwzuBe42HczMyAB6wDoWBsgqbYY2c7TwVeFAUpVBasuR+6TwHSkYWXnBQ9yPkw+c7kPlw9CveB+rgW8yXLyfUySug54K+sidZiW5hB7QXZMFSRzYRddl7umXlKuD8yHW5uTIke8zlRfXzlbySOXyGZ/Qa0IHEz3a/FSUaxt3UUR72mhwkY0o65ubW/UjAm5iHtHyUJGfolecq02Bh+N/46Ey5O90JSTv1RvJjPYOPu0HnTeyaAqY9YABoS16mbBeV0uE9JXqyTAU+dgBXErDpUFWjqQ1w3oRxAKhrMALIOUcWbA1T3Chuh2I0UD8NJ0xEu4QLvaKAfSwwOVzNq78eMKW6NXimXBrWLZz9OzFsYDIJOJepjIpqgj5AVVYNY/m2dX9elyC4VGMNHi92oW2xuOLMo9Sj+iIZ5vYN0ag+kaQBV3jgN82Pg6X+hkVnNb7y2WafYVNlxXy4drVRT3F0Xq29QoTCg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(66946007)(66476007)(4326008)(52116002)(508600001)(8676002)(66556008)(4744005)(6486002)(5660300002)(316002)(6506007)(36756003)(107886003)(6916009)(6666004)(2906002)(44832011)(186003)(2616005)(26005)(86362001)(38100700002)(8936002)(38350700002)(83380400001)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?C4U/o9KlYZbikje59Zhqj2DyI/wR9yh79nfFmUD7FAd4LfGqzRBIlu6Fk3/H?=
 =?us-ascii?Q?91k7KTJwYw1sl6MZy6U14Ss98LFbx46wDAaU/UyxxfKZkHtBEQkYMze/UIgr?=
 =?us-ascii?Q?//YegYLgcsbvSxBbvSYU1t9JbGtSkxbOilzEFWNAenBX0Gm3RSK1ovn80r6C?=
 =?us-ascii?Q?O97Cy0z2p30oRC0u39a6TWvLfzZ2PM08MKNo3kWN0sN4IZ9PXfCNAc0z5l2l?=
 =?us-ascii?Q?DYbIag7/ERRaacoVkwx9qBZ+yl7sSmvG5BoBfaj/8idXPt+nkTGyw3NrwKas?=
 =?us-ascii?Q?MawjFyfvTDGi7Xgc/UtLdYlp/Jl9YAZ2jCk55Y/qdrhlnXGQON9wJmRaZSqt?=
 =?us-ascii?Q?g0JAFKrkzk9cFTpwQ4ndxisQd8/5PV/a8T8z9+Jr17I4QwK8I9fYGPP8qOdd?=
 =?us-ascii?Q?r+7Z2XXOqlVheikWO79oKghyDKxDEpdNn+U6UrLbH4YYp7wXX4Hvo17fl8aa?=
 =?us-ascii?Q?84BSAE8aYoWGJUBYyOSDiGUNXVALZ7kuAANVHWcQSwAnXBsrPFwthxQWwDVS?=
 =?us-ascii?Q?wZuxq1ys7mJpcQ2W80ib6e0aBeWvNbNYN8VjijUSg5W3jQz/bpyXLBAGrTDl?=
 =?us-ascii?Q?5fabmCmB11rGM79MsvAPkdSGh8ieb32qGPkj23ngLU+t9fIPgnAxmi7QyUaC?=
 =?us-ascii?Q?kT2aOUM+qWg1mWOFuJt3kb71MZvNJBazvcsEYvNjGdjhqwuQDm07BtHSzL5F?=
 =?us-ascii?Q?ciiEAhe6GRGK9+nsbjSs2TQXikb6qkJ55iNFAiL9/jYNHXrGJrMvqfy3lFvt?=
 =?us-ascii?Q?ExsbqrfeUglFRJ3ZhPa/tCj1QEVeh7KHRqQpmzkpSWiQ5TIE2S8OiRtSbCBh?=
 =?us-ascii?Q?9KngKqqEjsvx70tLahMnaMajtD/xHYi4omrXf7AssNMcJeb5ujwerUy8w8bE?=
 =?us-ascii?Q?g2vjE0QGr2IknkVKNO+D7s/iRDfOne9G1feLXQ5jDYtmjyWyyZTJt28wDzHR?=
 =?us-ascii?Q?jx2jPqMuOVR/V9A0KWRMZKiwe4KZ9xS1JNJY79xrq8WvvzRmgaTPYBXSqEOf?=
 =?us-ascii?Q?vL04eKFw/VjlvCCEKdl5Vp0Csv2qKan6Tu+Kd0qQ0wbSZJdX+Tpq1RehxHB3?=
 =?us-ascii?Q?JYQwv+wt0VMGwp8D45wQJDTC8LqbGpzgFO1b9HpY2pvDsadKMIdP57nRi1a7?=
 =?us-ascii?Q?VgrC/CpTZ3GM8hbPJIc7FitX6mHNBNeqI8xnCo5Lurt4mfsGhxDcfLK3ANAc?=
 =?us-ascii?Q?QzGJoQlDW/376f0bwjgjjoPVS4OgVyejQYZLdcJ5LmOpLIb8jkF8E7kHNdQc?=
 =?us-ascii?Q?UOJspCuu4kWoON4USs9NTnsVhJRCpPbYQXBh/pM4f36xQ4atYThxvvFFLLUD?=
 =?us-ascii?Q?5aLq8hEbTqvCSmwSS+rpWOJM1xQYYxBwVzRhKUN4agifl4BKFDjbvRuwyPqp?=
 =?us-ascii?Q?yafmJTSbZuLtuCCzNBxe4lfxIrWjj2cyexAl07nGwlm5uwVg7zIBMXqlylUZ?=
 =?us-ascii?Q?AAukOir8CgSu08hFvbzQYuDiZ/nEMwsVyWwjO+Lb89MnRDXaWZfujCmmZjgm?=
 =?us-ascii?Q?EKRlptG/iKTM3TkNLZHqJN96NNNGnuJWJgHL1j8YsBsrXielbB0dfywHXCD3?=
 =?us-ascii?Q?z3ak6xy1DetJfv9Qbn+9DCO3BuWXVe2MQZCbXth2SHKUo7UzGVlwtXDwuBc9?=
 =?us-ascii?Q?JWv4gqIfntmBcIw3YOx33D9WV+cMoGxdZpdaUVuFMVqYO7021DM+JYKcyryM?=
 =?us-ascii?Q?bhFbjkjful1/SlJCQL2ymmWoWlM4QEwTM27TCFqmba41mibNr5ydRH06wCTe?=
 =?us-ascii?Q?dnI16MfrDZHubCHHfkUC4a1v9UzwFQQ=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f455cc9-de76-4a5d-db74-08da1731bdf6
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Apr 2022 18:26:03.6503 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jMI5CjrGqhtsFOSCscvs8RG/ayqmWX+kg+3oVT/RVL8xTSKa36L3mnjfU035u+GM74DHZfUMul0Bsi8M3qxVhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM5PR10MB1882
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.425, 18.0.850
 definitions=2022-04-05_05:2022-04-04,
 2022-04-05 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 bulkscore=0
 adultscore=0 mlxscore=0 phishscore=0 suspectscore=0 mlxlogscore=997
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2202240000
 definitions=main-2204050103
X-Proofpoint-ORIG-GUID: F-Kn29SKz1V-OPh5M4xUyiikqtdVf2Qe
X-Proofpoint-GUID: F-Kn29SKz1V-OPh5M4xUyiikqtdVf2Qe
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 05 Apr 2022 18:26:17 -0000

The value of next_marker is adjusted based on the a word sized value
read from data->file.

The updated next_marker value should reference a location in the file
just beyond the huffman table, and as such should not have a value
larger than the size of the file.

Fixes: CID 73657

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 grub-core/video/readers/jpeg.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index e31602f766ae..c47ffd65151e 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -199,6 +199,12 @@ grub_jpeg_decode_huff_table (struct grub_jpeg_data *data)
   next_marker = data->file->offset;
   next_marker += grub_jpeg_get_word (data);
 
+  if (next_marker > data->file->size)
+    {
+      return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+			 "jpeg: invalid huffman table");
+    }
+
   while (data->file->offset + sizeof (count) + 1 <= next_marker)
     {
       id = grub_jpeg_get_byte (data);
-- 
2.27.0


