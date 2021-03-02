Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mf-0002NT-6l
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Mc-0002Gu-M6
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:18 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46406)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ma-0008Pq-6K
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:18 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0OSa101979
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=0OpwXKgcQaTYbb8ZljSN/J9iGZLWjunSKnpS+qgUccI=;
 b=b8K/3CsOu5BZSf+Z/qgdkRd5X388GffCX1Da1YRIR1nX1o4fvPOERtn3yGBi8MH/FrpD
 q6OB4xP2u2ddz3Ce0BXwNGyUBXFbbBPHXwoWrX1HKebtWJBEpWNAlajyA14K5Jilv9/a
 SWy/EIkkSrTvP+a49zcUG+q33zuo1ReYWg9J4Oeq8ZSOySWSpYugK1AO6+TruIcrs9C9
 tS8a1Z9BD9JOMbu7/g5H4odqj/YQWLklgD8dHrZAWMn955UBwJO+hwVZqPblZbHH9feK
 prVuH59b5ZpjG1zsgqZauVzmvBOydebU+Rjh894xw1YbZUFJxsrADGGo3XRgd/MqPzWR 3A== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8khh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:15 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13DU135214
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:14 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgna0-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=a4t8HTHXIQK3gAXgcQK+Y0ujWooYpEcciMx/k7+ZRWxZ8qJ86qFjvlJozc3c31/Iy9yAPPfvrT9zp/1DGD6AB29u5c7ur28L/fOUDbttkPSZWFN14xtQnAIOXoPnIMVrQ/Y4lbU+RteY85g31AG6yXXt+8ZA2CVz3M5PyTB9y2CH5JR0dEtxtSV+X++aClAYmMPGLnbqHQxC22cC9uZx9UDaYJM/V7TIjuhtJAu3M4JVybGLMI8NKd02FZy4QxkHJYB+jV4IPGyCoIOoPjeSzrzt479dBGqHVEqwEGaXLrLokKMSnQ5ZEmzrywv1gsrTevOLKimn1fL7tiAOdO422g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0OpwXKgcQaTYbb8ZljSN/J9iGZLWjunSKnpS+qgUccI=;
 b=VScjCJZ1DmBWPaUE+0vHxbcnpjBnTmKfXKmn7z5jsvZlUxyuhCqLKysD+UDw+eU0nOqfdoffhqxcZky7tqJNpDZaIAvTo+wy3flsFehHJ6tAJszgpMqO1lm+95qze5zA3mpmyEcFMjqGdMmiuELpUKE/LZyOr+eSuGbm15KQ8m/4b8Pg952yP+PtrcBEfwc510I8JJCbmRPIHUq1DnsR/iTOipxWkJyPlz7bMZXlLJWjkNLfRLRGlL6m5Izf3/KqFNQcAcb8VH9P747j9xKqYt8r3EYQRbtLetNdNEeUKcEUbds7Krb7so68yoc7oxUT6A8Vo/6+ew5O/Adn8nHfbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0OpwXKgcQaTYbb8ZljSN/J9iGZLWjunSKnpS+qgUccI=;
 b=Gg5ThIvLwJjNPFoP8qj9y9bNfKjw37+pBBM5i7WFSvOUJE5nddovx348TvSc8OOi/QxLnfo+zTEJSHiXCiB3P4t4yBAsHK53qMxJUqgdGrXzS42i/R06aZeiP0/r1zKZhTaEodXdjn8DCL8g3WrehQJaOS0cIpIeo3eIawIOGRc=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:12 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:12 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 039/117] zfsinfo: Correct a check for error
 allocating memory
Date: Tue,  2 Mar 2021 19:00:46 +0100
Message-Id: <20210302180204.23887-39-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:11 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c3e24b4f-26a5-42fe-de51-08d8dda571aa
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1380A1C14BE8D831DC2AC78AE3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4125;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: +vZHqDqKLpL/w8nnU6guv+q+vjoNd38y646549arPkkLJDlH7WVQxlQHQ6X1LL1QFqqeR5CELGFMWWwe1/oivm78v6YCGoT+7qUrMuXaEIyxFnvvfhNJwocuHRyfDv/IzqCjR+/b9+5U3uRQ/a9dr7EuAEE/oGqwuIPuyRBmoOsXSjNBPRJxXUIbbBC07I2SwAj3d3rU55hWknYnrPOJZ1/ZXbaFsTIlgxqJyfkQWaAnRtZRxEeX6tN2Ow/CBzeZe/swfE+td3TA9ki2LEP5YsqzhCpU0PArZKuN1uDoQGrMonK/Nqqxeh02oAJdn+3nT92h+lqS2i+xC9SqPhTDavpieQLWRLLiBpXcgIu7/v5k5n8n49chx5mou07Sr0lW0tvou6lDCV8IT+zIaU7NVnrvCJmivA5X8oDvl0gj15LyOnLo/RuVMs1IKZW78j4wjo7oGG0HQMn/CpEHbor1aNTVLUI0ZlWFqi75O/pGdmDJ+BHOUAWXX1+stKwXuZw6a07NNNuUtajBqZYR0oouxw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?mCKEt4dkbyxMZI/J0XioqBgFVTe+SPetC2G8G07ktv1jwRlwu/oY0WMTOE3M?=
 =?us-ascii?Q?CPCLjOkcy5TGnyUCACG1YWMYtEDI1D9GauNAAaJ+hOk2h8NOUWqqCHVVgtCl?=
 =?us-ascii?Q?tvH6kvHvAj6nEqCwz2pytF7cS/I0/Gkt8q4iZmG0stiPeZohJcwTOsGtDge+?=
 =?us-ascii?Q?7Nad9Ve6wRNvvy0RHow5Us1v5oP3COy9LpvL7NyaDT2jb6bxZ1h8ehcek8SC?=
 =?us-ascii?Q?V9oaJBn7pAKiivJXUdr40d1b2sRG+qyR0u265zYSZWqgKnWV3RYjXxxTtNWb?=
 =?us-ascii?Q?Z+wH27i0rFEduCtdrSK+yZit6usQh4nDSY3A7Lxu91Ru2n9xP8HOY5E3xbVs?=
 =?us-ascii?Q?CT/GpeDjvM0suyeo01v6T/H/wUWGKcZNTyDFae9Z/mNtwo4bUZn7BsT1lZQ4?=
 =?us-ascii?Q?GNwvCi1513h8258U6ctfUM/OoIl05KMGyZgImMXkNJIbjb9DNBoTo1Hew5ha?=
 =?us-ascii?Q?RGw3JTpt1kOH+bXIFNQiZzl36vhhBuQ+0yvt6lH/LVmHzrtW1Ts7nwVq5mU+?=
 =?us-ascii?Q?FVQgIWMDJqd1GzxfFG5g8Dz266bitxPD4ud9nSBBmiOyPQUubUwDZ6eFejPv?=
 =?us-ascii?Q?RiElCEq400Z96c5Sc64AKDWUxPw8CEHiB9vgnk/MkEJ+jF0QarSDBvNPoKpq?=
 =?us-ascii?Q?uBMqr79a065r7obzxbueIRjEUAWCN4FvqyaKFW9cYi+4gx52W3mPbvthH6Gq?=
 =?us-ascii?Q?ebkgv6Vrngv9FF7FWvxMp/WJlsH6HjhAU8H/weW4zNWg36HgmO8rs7SZEuYV?=
 =?us-ascii?Q?SzkL8J58yO1JFJN2lEzkUabRXUNj+faGDWM1qWq8XTbyZVZf7ywxllcCTIRp?=
 =?us-ascii?Q?/cuCFMANaly9Yfpm1SNBKtlEs1U+AxiffqaSOsaI1QnABkjZ6th6z1K+Tv1A?=
 =?us-ascii?Q?KUx9/VXvWstZ9dHeP3vS0pRiXh9HvQjoD7YewLAO5kthhmLpMnekH5ZSLEks?=
 =?us-ascii?Q?KqcLfzmJpXPiOA/S40vaJDN1OchNQSSL6R9EYSJXqQckiwhm7az7B82ZrGHv?=
 =?us-ascii?Q?CX2G7WHGOSsxa287wjkUjPhl70GG/lpz0c3EUhypL37FwQOtduzt72dR6a5O?=
 =?us-ascii?Q?wzMYQ9FrzJ9JD4I6wpX1TpdVSBy04MA6Z4kVD236ebZIBd2zjpXg5h0+Oryr?=
 =?us-ascii?Q?mF8NmZtl+i1Jmi0pPhQnYii429TTGi1IuRQeXpcqonCcgfwtHV2LyuNQz584?=
 =?us-ascii?Q?ukey6v4k0H2GX01aph4kf2w6YGvWdmUWPjiA3pWuE0LPOE9qYQOJzttbdvuE?=
 =?us-ascii?Q?ACEFmFtQ5BKwYyxu2XG/p9GEnjWKnuPmMpwdfAfQUuHTH5HcLqYdnGFtMD9A?=
 =?us-ascii?Q?CYqt2ZSZARckv3XsOmv05rV3?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3e24b4f-26a5-42fe-de51-08d8dda571aa
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:12.1429 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5A2kYX3HGV47t4elRwiPr26SpYbkkY8ZIP6SCC7h0gCwhyLnfwBgf+zry+7mgjcVOjr1R9QNhLpZ1ff4rgrZig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:19 -0000

From: Darren Kenny <darren.kenny@oracle.com>

While arguably the check for grub_errno is correct, we should really be
checking the return value from the function since it is always possible
that grub_errno was set elsewhere, making this code behave incorrectly.

Fixes: CID 73668

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/zfs/zfsinfo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/fs/zfs/zfsinfo.c b/grub-core/fs/zfs/zfsinfo.c
index c8a28acf5..bf2918018 100644
--- a/grub-core/fs/zfs/zfsinfo.c
+++ b/grub-core/fs/zfs/zfsinfo.c
@@ -358,8 +358,8 @@ grub_cmd_zfs_bootfs (grub_command_t cmd __attribute__ ((unused)), int argc,
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argument expected"));
 
   devname = grub_file_get_device_name (args[0]);
-  if (grub_errno)
-    return grub_errno;
+  if (devname == NULL)
+    return GRUB_ERR_OUT_OF_MEMORY;
 
   dev = grub_device_open (devname);
   grub_free (devname);
-- 
2.11.0


