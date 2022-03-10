Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSSLA-0005I6-QD
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36594)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nSSL8-0005BM-Q3
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:02 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:43580)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nSSL4-0006je-0M
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:02 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22AMxNbd005961; 
 Thu, 10 Mar 2022 23:36:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2021-07-09; bh=dCHn7nYGPj2QA4i0ITZBrozY0vl7Ny4It3Sqb6gpb2w=;
 b=FYl0O7ucSEygF9GTlRDiPRjqnFN8QxEMPLeEW9ONJUPggSu/hl4NSS658iz12BNY2+EP
 jg5q0rMiXMoWg8VpFqQs4CqB8HzmGLmFeM3o4MqYjQW33hqCRQJ9SlKAuiEHTQrNgUGi
 tBn4pMNlyWTupSReftzRApEByCnqFAb8/Va0yET5ediTyT8qCe/1QqD14nmYtqZAmCKa
 UdJAy/7MdmXRiQuSVdA9RDPHoenMF2CC2HaPMuvkfC9V4y+QvvieFjmJaI2kE6hZxb7v
 FM46zwJxAHIOxKjnkUboz4rxe0SKWVS4kxPCCsgRgEjHdTKObXddiz9k+Qv9u+EVJqrh YQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ekyrax6d6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Mar 2022 23:36:53 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22ANQhp3123368;
 Thu, 10 Mar 2022 23:36:52 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2108.outbound.protection.outlook.com [104.47.55.108])
 by userp3030.oracle.com with ESMTP id 3ekvyx4f19-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Mar 2022 23:36:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Qk3i7wK14c3Cn6CPYeMrUXghQO7d/ZIjXhMUykDO9BQdEnWdq6p8h3zxIDiQgC3x2nvotttDJJssTNP2pu4bz+8hYWo43ZRG5ICyi993jfBYQf47klhVX1uwum3O2gRgDUQSlsmuiJsWJNJFd6owEDdF1NnRx87E07tMAiRTW79AyaZGt7KvDRNa5wCrUzjMJBMlPxooSk6gXL99hirzQeox5ELp0Eiz9G79TRnOkkNMNDFOAU6q444pTdx+mtKmaJZwHnsfpuI5ZscrgdcyEX1s9aRM1qsXEYJcyZ0MzBHpLn7EWzZYM0jmrZMSWY3UmDOfBWYH9redhWH6yeDWMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dCHn7nYGPj2QA4i0ITZBrozY0vl7Ny4It3Sqb6gpb2w=;
 b=b1xKwKkbPMgq+DJmzdrxAxdJsg5WMWzgZCdR4LbWlxedvwjT/fZvhoA6kGdq3qbmOmIpzWtPSpnsXgzIibXBJ9KIQqxhq8QsYgeFITDae3s7zsQPO90XfLvw4UYwXlAQuN7cfrN2C0U4GEv/9hy+7cmrJOL41TaKKVCRT6iqgXgpvrg/d7UARjdGkRIqJdUXQ+eL2tWSvnju6XMh7eDNHxNDpj5ddAjmTFF+Fc2DYA5L2NaK8oxHiLAXxG7dXw+5MXwosqiwIkaeEp3CGc8ZFbv96lmvmTv+tYxuH+y3KTpS3m1Trx/ejzy3ibmDPfkWvDv1Hk0gIfXme6VSnOwXfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dCHn7nYGPj2QA4i0ITZBrozY0vl7Ny4It3Sqb6gpb2w=;
 b=IkFJnJ+zkJ33v3fAM4NfyoxhKxg0vmGb6lObyF0iRYNbiCHmVJrTHK2kxNw9kZFK0NTCBqA8D7xyi0c2ZHmJustkd/epSjJSbRYRwTdHYl7lu02Fp5h9BqotA/c3kWKtXiTUYBvKUjyvgDOy9z4uknBwvMydciHTcwqqL0AZZhU=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN7PR10MB2691.namprd10.prod.outlook.com (2603:10b6:406:cd::29)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5038.15; Thu, 10 Mar
 2022 23:36:48 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152%9]) with mapi id 15.20.5038.029; Thu, 10 Mar 2022
 23:36:48 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com, rharwood@redhat.com
Subject: [PATCH 0/6] Various fixes and cleanups
Date: Fri, 11 Mar 2022 00:35:54 +0100
Message-Id: <20220310233600.25910-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0002.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 49c0c421-ddd8-4a8d-709a-08da02eed842
X-MS-TrafficTypeDiagnostic: BN7PR10MB2691:EE_
X-Microsoft-Antispam-PRVS: <BN7PR10MB269125FFE1E4E14B13D9F59AE30B9@BN7PR10MB2691.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qdnMUBfhxMzkdDape8/cj+DC4Z3UxuHX2f9CZWy/LxUBmDK1nUwsKv5l0fNkZyKhcfnR2UM333fJc8JCuHd/0X1M5IoXnEVZR1raTh5h25aVjASMQYKM5T8jApfoGJ78IeiTWlgYgKZxJ6bGfZnG3/q9FyeL/B/hO/nxX3uIHrgFiCQ14Wn67ZofntkdrAs5xjTYReDqh0uSRvV218/E0cXMftpP4a6e221SuIj6EtvolgbH2rcoGMAlT/oc0v4slAofXV1CTTMx2TsEUsvs3HdAqYagiptcyN+gooK46JMlkZivQ1VSExfwrl6jyFVy3qXVqU+KnFrzltkpUR0ZCV+myhmqsp4L55Roas1iSknXuVkhK8R/CW6OEWSxtesYMb+pVFwSRnZoVdmZpjPMuJx25JZdhoBd9uYWL5SY7883JM5NH0x+jwA5ff1bhJGnOV7up9jfMvmT38KRYcF14ixj+gPX4TVlyVkH+bhk/3sWD1WIUHWsFAgLHZe+/nyd2jIHw4AnKwLronDExIEUIiAt7xmRNkw7X5v3xXcnlY5/58xrzeDSNz1PGMt4Hkardja50jlt1UF8d3FB9zXvRNKhcAnWtuxPsMH2EW00pt05mkf+GsT0yg3ENw9cepJn9BPGsPvqWfBxZcG9jYSc/oZcW37Q9L90GU2Oa5TGkFiTndZQHAl5UPkW4Ida61Cc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(66476007)(86362001)(66556008)(66946007)(4326008)(1076003)(8676002)(83380400001)(186003)(4744005)(2906002)(38350700002)(38100700002)(6666004)(26005)(44832011)(5660300002)(8936002)(6486002)(6916009)(36756003)(508600001)(6506007)(2616005)(6512007)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GKzgfwfl7OxMB1A1wIIy3TB4YNS/01rfJlTJW1hDo6mVscVEgKITIUAIq+ZZ?=
 =?us-ascii?Q?Xr2d2gQaadERz8cV92ftnaQpSIpujwqTuWaOidO8yZt3VBGqdfM42jvoP970?=
 =?us-ascii?Q?GWGN7YLanWHklNsYIBEqAaMTIHJ/9S8oXgKsHiZw2+AjdaqqCUsNfkoNh8ml?=
 =?us-ascii?Q?8Q0Bw+Lf356jtaNFVyB76UEmXMzbVeeng6l10601wvy8+nc+JpyhC6Y5883T?=
 =?us-ascii?Q?Ke9HuCWHBYh8u+6c+NQuocJAUz0G+Yf+ky7aAAMaCc6kMdXLUpVYPNIijPov?=
 =?us-ascii?Q?2yZVHbJucpiJ+huju+Qx6hph8K+G8OOUcCmTaOmWP+W0yUrE1r/6QViLsf5K?=
 =?us-ascii?Q?pVlcO4276qB8QRr5KM1RiJcaTNW7aAtITZISChmldTNOpjUnBzThw0UaGi/w?=
 =?us-ascii?Q?/QEDcQq8GtArtY+FlkXwW+J9yOiuiW8RohW1BHfUrDW8hdf/CJjguLA0HL4C?=
 =?us-ascii?Q?j8mONtMN+gbkMzNRpqKjJH+to1fTJxqf5+qVsJkS6KDGcW6peQqzinDQsSYX?=
 =?us-ascii?Q?tro+fv2UygztZlBgrUVSHCw1p6pKOt0m+gnv4lE1yDisoJYNVxZG6G8Qa2Ux?=
 =?us-ascii?Q?+lqZSYk8o8A79ZpH/sA1GwlsaWZxcTRl53hbt7q7cEnoOuYUtwNiqHgbjTNd?=
 =?us-ascii?Q?p4ArP53ikGjLK6DqEC2ebBxv+di4parrOzjvW/hjcxouXnObkFPU6QMLGtBL?=
 =?us-ascii?Q?v5uIFiVCuez9LUJmhh/1KEaDVrWX+zCnvjq0k2jTwCqKNzd8cOw1kcf9f4ur?=
 =?us-ascii?Q?V3XQ1iEAGYgsd0I4zvwuWwfnSWV1YZbAbwSdP3KfS6KeFDHcW1dNnIGswZ6l?=
 =?us-ascii?Q?GR8948by5AgXp98C7xHm8gSXDvlpub6rzG1QXdoa8L/pb5aFXb99uXnE2Fml?=
 =?us-ascii?Q?4cHH6e1lgD5u6ltDJo0LzmpwS19mRZu92swV5BJn0r6CEJYsjIH8acpe2Gp2?=
 =?us-ascii?Q?4Dpg0dP7pwsnlFm0OF+eoarKStGMZ86QYx6170Zr5MfjKshW9F6jeXYCOifg?=
 =?us-ascii?Q?S0vPL7JEI/LTgD+LT2zMRMyB7iByx6RVVb2cQhZJ08xJVSBt8gctfC4sZ+c6?=
 =?us-ascii?Q?xKMkWbRXHeGxn6l6Htfq7nbY/Xxiw7KdfWCqnQOQNkvnt6g6eXoYob7afKOw?=
 =?us-ascii?Q?sYnVUHJnpxV0v1NQEKGTqa9Uf11PWnDKpMH2C1x76sMpFQaveUaUtmxsnvOe?=
 =?us-ascii?Q?Ya3re56wfFUPRxE4XTCGmvIFnql8ZjtyWR2ihgaLVAeWpBDiDqdJ8CQouaJd?=
 =?us-ascii?Q?pK4DqiGmUM+SXlMOpqMHkuMpYoSby5KRXuH8yG/ODy4pvBz6ZZ/XUo5mZxCz?=
 =?us-ascii?Q?LysStnUA2LO1E040UMdLHOiklLVWYZdRG6qi+e7mhAUUsOzf5GY4XaZh7lYW?=
 =?us-ascii?Q?AGGFVnuyrq/52nSQSz0m6RalgoJgPyDlYQhUv9sdCQ+CgX8eTBaWzLclIgZp?=
 =?us-ascii?Q?wZbfFFGHV4rh7iWH8ITH/yznR704pkrRPqCLya+Aaz6L/nIRy+UI6u4FAqNd?=
 =?us-ascii?Q?bR99UCrk3MT4oTT1aNs/ESU/+OT5zM3EeQZX+EBgTMOKY+DbkTEOZaPZdV1f?=
 =?us-ascii?Q?lFTHkcyqu0xvnET1wKiaHiRVIPLfYai5AhtAqYY8yIvC+uYhX2II7Ad8FhVJ?=
 =?us-ascii?Q?6mc/yVzwKwNXTwtO77vLcWY=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49c0c421-ddd8-4a8d-709a-08da02eed842
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Mar 2022 23:36:48.2550 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5/Hw4v+xzjic5oPzqptQDsTum1UBOmogZpLrWtwzsyVnBFgSbzBnBYvAZQvHcahZXl4ZHksg8qJvYvIBhugfRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2691
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10282
 signatures=692556
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0
 suspectscore=0 bulkscore=0 mlxlogscore=999 adultscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2202240000 definitions=main-2203100117
X-Proofpoint-GUID: I9NWl-zVOlNNxyNgqygW5hJurW27Va7U
X-Proofpoint-ORIG-GUID: I9NWl-zVOlNNxyNgqygW5hJurW27Va7U
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 10 Mar 2022 23:37:03 -0000

Hey,

Mostly build fixes plus one cleanup and INSTALL file update.

Daniel

 INSTALL                              |  3 ++-
 conf/i386-cygwin-img-ld.sc           |  4 ++++
 configure.ac                         |  4 ++--
 grub-core/commands/i386/pc/sendkey.c |  8 ++++----
 grub-core/loader/i386/bsd.c          |  2 +-
 grub-core/osdep/windows/platform.c   | 10 ++++++++++
 6 files changed, 23 insertions(+), 8 deletions(-)

Daniel Kiper (6):
      osdep/windows/platform: Disable gcc9 -Waddress-of-packed-member
      loader/i386/bsd: Initialize ptr variable in grub_bsd_add_meta()
      commands/i386/pc/sendkey: Fix "writing 1 byte into a region of size 0" build error
      conf/i386-cygwin-img-ld: Do not discard .data and .edata sections
      configure: Drop ${grub_coredir} unneeded references
      INSTALL: Add more cross-compiling Debian packages


