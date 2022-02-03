Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFPyA-0001AF-Kz
	for mharc-grub-devel@gnu.org; Wed, 02 Feb 2022 19:27:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33402)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nFPy9-0001A0-0P
 for grub-devel@gnu.org; Wed, 02 Feb 2022 19:27:25 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:62026)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nFPy6-0006wv-Ka
 for grub-devel@gnu.org; Wed, 02 Feb 2022 19:27:24 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 212KwoJQ024816
 for <grub-devel@gnu.org>; Thu, 3 Feb 2022 00:27:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2021-07-09; bh=RQp4UENS7zJ+oN4jd4CtQfyZqQ6JXlZiMZ8x5qpurHU=;
 b=N35ShiVctwDVBqjTXlzkFyUFjMuZ3GEFKJ00/luVU2YTa5ctCR26Y+goXXr3snrZ7SAx
 mtrtpwdoYT3vRFSrEsbCbqbjdbz8Qh4Z8ElGIbL/qOWYBF8RlTtgRS5C4pXKz0Az4vbC
 Vd2p9p399DAabhHakfpEwnFEnuZrA9/762jXOD8x8qp7m6VCWO645jDmEcFap/XK5RAe
 ZCYJOpGl7phpurGMvMHUkGTk7JBM+BKu1BWIhRNXl+Ku/KXx4hB2bSwxwb2QjepT1OAJ
 TvFUj2aCXtbGIINGiaR4lsUJZyh4HcJrOEcUfNlzSK/ry0Vv2iO+FbDBKy+O4BAbQdU5 nA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3dxjatyv3a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Feb 2022 00:27:20 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 2130GBhp175737
 for <grub-devel@gnu.org>; Thu, 3 Feb 2022 00:27:18 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam08lp2040.outbound.protection.outlook.com [104.47.73.40])
 by userp3020.oracle.com with ESMTP id 3dvy1tkyyf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Feb 2022 00:27:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KyH4rFB2Z/pNX2L0uoeOaGJmyJ7tytg2x7m824dhK3BhvdqaBoaNoDSd+/zaUNu46o4GSnDKiLVhV+46RJSSQLzoSRXkchlQRkesb4H5ZLm5tiDMBCQrsAyuauPo5Begb5hMDeWmSxzAeoUL8UqcXgvFQchEPc2RRsuFp89msEGvdXI83jza9rJw0ZBCD+pP8jzu5xjsN+7GjXElHwAX5I9Sk9zbpILSDqKP/Bp6+tKklDWM/nYH1rHJSV82aSfWC40QYcr4IaPWWmqdhS7OhepEJgQKJ3cqpADppRGQRYwzinoo42MKGbLvn7Jfcsl2f7l8ROLvIRs4YiNCkIU1+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RQp4UENS7zJ+oN4jd4CtQfyZqQ6JXlZiMZ8x5qpurHU=;
 b=RwIpU1Ljpz6r0rjTe57F5p0LLdxOv8zmNWnxt//nImnhrP+PcxQs6ortFEuMIDGI5Bq1JDR2QVe0BVvtdBz4tc6MOMcOQMgGzgdFIDr8Ji7lvYpd3q4mPwhGJTFa0L4UygcnJxNVSnEZgwJk5jr4zKXqRK6/0O1vrCX4N3rOWEQDm2BG/qAvb41bUWe/GcIjaCUIBYoGPFx4XVUJjMacQO6GYKJ2JVLi4XFFfI1xtRzn/v5rpKIo+ln98fo6y9Nss1BQiHOSVfJR/oI4T8NFBW1ICgC7DoN9PxRMo2Spe2kxBp5jKlwZO04V7Ni+G2uIKFrcL8+GbrSM7tkVpWUkKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RQp4UENS7zJ+oN4jd4CtQfyZqQ6JXlZiMZ8x5qpurHU=;
 b=I3x/cXD+yxtXLWdKgYVKvZCyc4Y0ee7Uz01xvFCVRtbhUghh4Z5ix2c2kcSW5FbDsmmaQkcISy6ZnHipNz/ZzkS1azRfZEJdBbB+/OvvFkaIDUmcQmo+ZScU03IBkspb81AQ29HsYqRyTkNIxCdq9zDpWnsEVWjWT1ItEfTPV6Y=
Received: from DM6PR10MB2986.namprd10.prod.outlook.com (2603:10b6:5:6b::26) by
 MW4PR10MB5884.namprd10.prod.outlook.com (2603:10b6:303:18f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4951.12; Thu, 3 Feb
 2022 00:27:16 +0000
Received: from DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::29f1:b031:153c:c9f9]) by DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::29f1:b031:153c:c9f9%5]) with mapi id 15.20.4951.012; Thu, 3 Feb 2022
 00:27:16 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 0/4] Clean up code and fix coverity bugs in
 util/grub-module-verifierXX.c
Date: Wed,  2 Feb 2022 19:26:56 -0500
Message-Id: <1643848020-8197-1-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
Content-Type: text/plain
X-ClientProxiedBy: BL0PR02CA0088.namprd02.prod.outlook.com
 (2603:10b6:208:51::29) To DM6PR10MB2986.namprd10.prod.outlook.com
 (2603:10b6:5:6b::26)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 942fa986-7808-4fc3-7201-08d9e6abee9c
X-MS-TrafficTypeDiagnostic: MW4PR10MB5884:EE_
X-Microsoft-Antispam-PRVS: <MW4PR10MB58841257D0EEA6DFE6081AC9BC289@MW4PR10MB5884.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5236;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ZpQjvMgqZ7SZPPZfULtOBb9w+uD+B/Tom0eqKnR8oXHs4zVBZBCWlHVEZ3S+Nr9rPdrMMQw0I0lU1RpD+/YYOYKPGA4DVRc7+BS70yHFwwHcRKcWfablo4wVOmxnntb8cOy2Sl7JLgtbQHQhhr6JfPbeF6CFx8xLtfw3+HsyuoT9SCh1lYP6dvXwALvPI6WvUpBaKuWiPeeAlf9gB8QHSaxX9mIvhX5AYx1MXY5UOzneRONMlQjoKCiy1+KZ0C3TakFejDm356yNksS7GLtGOB6SGsuD6DnalFl+p+dCgXeTaaCK8OxYnmhKj9EQ9ZZRpCT1HvDLMYbmZixrGSERNb43eMX+lqM4ulN0EHUDXISdp8B+IAmkjXdZNvU2CJIg8aGXNWWFk0dNeTk4itcZ+vrQOlFJAD14VFIJStQkA5eydrHrguctS+IXplZpdbAkEVb+Rd582a0oTYN2vYegaUh6gLBsLgDiYWjjCJz3SrUipxA3Rityx/M4c5Z4okyE8Kuaq2MfA9tsdo8eteuETRXZhvaxoLqjeGnhSFGg4XafguNQ5ojYu01ZHgaUbBhz23RYhoTnEEnHadISKAqtZj69/+UVSM/q6touubxaBxUXecXlZ4KLsNzWVTC8Re9JmdlX4VGKEZGPsETUoH3qjw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2986.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(36756003)(2616005)(2906002)(508600001)(38100700002)(6486002)(316002)(6916009)(8936002)(8676002)(66476007)(6666004)(6512007)(66556008)(83380400001)(186003)(26005)(4326008)(6506007)(5660300002)(107886003)(66946007)(86362001)(4744005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0boyla4RGFyaYfjVw+OVZsjcDGOtYONO4SWQmhpkHvBu+CXCLRoeLnnMWtLc?=
 =?us-ascii?Q?GXmAblUKf3VR1uqR6L7rYQk+C29f/PIGOu95Kmh+nP29IfUBPtWCkf2wceyX?=
 =?us-ascii?Q?QOHW3Tu6PefXuw53yfzKrWV1eGxl12nW8T369eZHSJaTTc0vDRD/ZBzALdr8?=
 =?us-ascii?Q?/MU28sT3uKLerDEI50YjA746ObBzxPHM50TWKKjqj6CA5qCCfhsDzU8XNpEF?=
 =?us-ascii?Q?mh2wvCBbzgJTmSfYTxxsRDpu0rDpQlUgr2IRfKNXeGpOF9yMXKz0SE8ptO+S?=
 =?us-ascii?Q?UnuQ+FG7EbiNKJvhdrqmj4ND79CAKo84ycwRa09veXpd1bly9tDHzswe5EvB?=
 =?us-ascii?Q?/hPgjYVtCCpbDEBt14wDcRP2g46v8orLHaD3RJybU1mcxFGDrYcFkMj60Ys1?=
 =?us-ascii?Q?Nmu5IBGDssDypOw05ydobSOttknw6IuzaAogVUIx7hwVNk8UVdIfth0ilkZJ?=
 =?us-ascii?Q?F9ORN26urI6hCpdcT6IVNIqZfuD1JbhwcR6F32HTU7Vh9zeKWAivEO9B+NUU?=
 =?us-ascii?Q?e2WcaHHipuFob29qimW4cioaYWkHalxVhmTC2YB86NkiJtietdnse9u/2+q7?=
 =?us-ascii?Q?lL5pVfHd8Fgoa3txQ0k/MZGRFIIa45ZIW4+KE94N/L+LnKwnY5N8JdQ+Zsej?=
 =?us-ascii?Q?b1zhWut7c+4nYB7NZZPOV7A+K9uiShx9F1KvyIpIDkePgdnmsoYeW042/Eh5?=
 =?us-ascii?Q?D1iWtg1m9jFuV7Yqn6IzkWJ6NIPzs9bMGPYkQoc+T/SachePFq8D1F2bYxqi?=
 =?us-ascii?Q?5ou51cqwtSVqcgJ80UdmA6RBT+/+KpVf+fMlvpidNn8txl2mSTcw/AoLl6u9?=
 =?us-ascii?Q?U5t6/br6jSgc68S2e7DFYYbsJBM8RWc7rVEY7JyBuTY5PVQzLcGGySnUQflo?=
 =?us-ascii?Q?1gPFipuo9QqewFy3ev6qCSunj9kEGY0jrzf83/7Ta9OaJenz5dZvarAH/T17?=
 =?us-ascii?Q?ddKpDS1+WdgtL0YuCzJNtj+nDA1g4O+t6ZiE1UK7mIekz4Tr2gJPFGVwXjfM?=
 =?us-ascii?Q?iN4rggUE8bApyMCfOQtukTicTXTHLb0H3Rrxio9drbRhDvIu/phvn7gjxwrc?=
 =?us-ascii?Q?sf4bc0TlQxKS/s1uKGH/3kJNjIpVaT3IOPa5NOoiKkNYQxYlOH1CRjQws73h?=
 =?us-ascii?Q?A6Cla82d4zWLpFAe8xXAApzy/oFmyeGVhJlqK4rnQ5YwQsb6DD3Ev6wBqtcU?=
 =?us-ascii?Q?pMwwUk34zP+KCAHanj0biW6JhuwTzQ/dRIzM9RTRdsLKlb79HvrcJxcGDxqL?=
 =?us-ascii?Q?XYVyOhyoqsTdmYweSJMM8BYaY00FfkyLOw5Bsa3aY0suo1KSv3/UXF/zUGMJ?=
 =?us-ascii?Q?IidZcwuShHlYIyTetFCj2aBfqi0eaGQlxkJ6suOLFIjk0Mknq5MUThML6X5G?=
 =?us-ascii?Q?dWZOu/jeb7CUIbuFfJ35qN7eC24wd/9unX3ok1hq91VIV4RuFMoFG20SGH6X?=
 =?us-ascii?Q?jIxqqCZ9c1yGDaMHH1j+WpkdUVRegPACEkiYETU7LMhTMP/7jyKPvXAGBsJG?=
 =?us-ascii?Q?HBZGUvCo354DjAqdFW+BPcHhYLkixQXUAu49uqoZlqHkxmAHMteCRYsn4Rz7?=
 =?us-ascii?Q?/gSClHD4SHEt275yNtRQ2LBD9HqALYldDNVRH57vo9tr8mfODcnZz/P89fv6?=
 =?us-ascii?Q?vd2tS9VBaWYaexuGBbhSfgw=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 942fa986-7808-4fc3-7201-08d9e6abee9c
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2986.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Feb 2022 00:27:16.7912 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3u6FmCyOGjxx5Zcv/hECn7tTUsce17sjGVQTT+Lf7jiFM/ROJ3HDKkcQh5NwrXWHRFkNrAkO+GjTStB81lonFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB5884
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10246
 signatures=673430
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 adultscore=0 mlxlogscore=461 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2201110000
 definitions=main-2202030000
X-Proofpoint-GUID: 05HkFRHRjA_hL1j0MKnYQzoR5fPvHReP
X-Proofpoint-ORIG-GUID: 05HkFRHRjA_hL1j0MKnYQzoR5fPvHReP
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 03 Feb 2022 00:27:25 -0000

Coverity identified several untrusted loop bounds in
util/grub-module-verifierXX.c. This patch series addresses these bugs, cleans up
lengthy equations, and makes checks to values based on the elf manual page.

The Coverity Bugs being addressed are:
CID 314021
CID 314027
CID 314033

Alec Brown (4):
      util/grub-module-verifierXX.c: Add function to calculate section headers
      util/grub-module-verifierXX.c: Validate number of elf section header table entries
      util/grub-module-verifierXX.c: Validate elf section header table index for section name string table
      util/grub-module-verifierXX.c: Add module_size parameter to functions for sanity checking

 util/grub-module-verifierXX.c | 124 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-------------------------------
 1 file changed, 93 insertions(+), 31 deletions(-)


