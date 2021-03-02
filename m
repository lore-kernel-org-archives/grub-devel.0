Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9O9-0005ou-Ie
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34034)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9O7-0005kH-QD
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:51 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53946)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9O4-0000Cd-5C
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:51 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx5ND040629
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=dcmAy+exF4I4dC7we3NPHcuS88um5Y2bWR5mu9yWocc=;
 b=EoRsp7LP2FEt4JRMzHq03+54bCZ8KJGnnW7HXulot+NgUGgdIpPHJpB5MYCy6H3VwGLx
 GfPzQoJ75q5BsMKwk7od+OYy8mhjj90JaHygQqQiGIsAlg+exUKhPDWjh9RMAVfhqDpw
 wYzqauypN9UBsbs0GL7mPpl6kfxT6AmwCl9lm6w/rpEeC5QTdJ9RbwSrGNyZilNELjYy
 RSzin/p5WnYw4MHLKVgju7vdquJ5WghGII/eNU/LdFTpNEo14rfPipWy7+EjzvtRkol+
 A05xTLlDG+zJxMmryvGCO9BOEa4nuE8JdfhyNOI10f1o97UBUhKHOOyjAIev/eaPcS34 xw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r27-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:46 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13eI135254
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:46 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2102.outbound.protection.outlook.com [104.47.55.102])
 by aserp3030.oracle.com with ESMTP id 36yynpgq44-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YxyKMPrvP9D8EzThOyMYrSTmF3V1Yf9ukFH1Cdduqqy5tTd39LRn9Lg/nyfWDmqhPbc6Pxc0SfH4hIa3Ei+fgApOBLDUDXvhy0SL0ayAkxfge+PfYHdBM8lReAiBw0pXIEc3Y7JzuAq6pTkzdwoCv81CZr9PgOW8MViP2lf7CR/pTSl4tQ5sHH39qn2SvdBkqQYW5iSQ7SUlDcWDsgeyMa8b9P8WzfNYL6YBJZsF0/LJ9KFtSdmKQwzUtlmejj/lgWAXBLKOYZU8TVahbmHTITfKa+aeiGnOQ3k/aO7ncPM9AA/bpEv52GNAs7sj4GyNGZ6BPiua3vMAY4vCwj0WZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dcmAy+exF4I4dC7we3NPHcuS88um5Y2bWR5mu9yWocc=;
 b=G2xfx+D60nGlDdXewGr9hlqijydjBb6PDtEE6Gf+15X6T4Kg2ndLwOFflhxW+F7bSjFGMhz3nR56MM3utst2i0t/wmokdTKwhZyFFURRCyCiY2Ry14zPM56I9fYXK7e9Gql5vvVzuf1qb1F1KOXziMHrRw99e5zu3S0K8JtVx7C29Dv6fRf6UIGr6WvjXwUkVf2/vREutUaiRrX7hO2TmOHd3k5d/gOcu2yDNU0ggp20dUiWE2hDyzwoAcl2EixCayadjoJbXUxOc0FBrpUGMYs8lfq1r3wGKLjZ9EmM18+8RF3TnfxoNSVe5hB0P1x0N+9U16Z/so8ZfdzEhexTSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dcmAy+exF4I4dC7we3NPHcuS88um5Y2bWR5mu9yWocc=;
 b=FrDj/5Q59QKFd8QrMZkvFv+D7H45cM5bQgRLJkW7rc1VM5IeJZ9wVfishwYL+l1MC3s12qgTOmu2XvMwOIOgq48Ewhww2CcTb2hdjFQaDVWsGRjwLfH+mEmrnLC3RXyj+iDWbRi7vypjMTQs1Jmn+zpHzst3tYMf6KmtWvxMx5M=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:04:41 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:41 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 071/117] fs/fshelp: Catch impermissibly large block
 sizes in read helper
Date: Tue,  2 Mar 2021 19:01:18 +0100
Message-Id: <20210302180204.23887-71-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:40 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 05b2ea51-3ac2-48fa-6491-08d8dda582ae
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1314C7C0100E1548B0FD0B01E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NWALAXKIntuJ1FYDvWSaljPnMC1EZrkLtfdNlEIEb7SO5pQGHen9G0doXMILlc5gzy3q5wh/CAdA6j/M/s8H9N/vwpJjpQNKgAURzI0Op8ES9GzcdLpSdgXm+x5S09dFpIjbR+RB80vjYZZYo7cv9Vzju9DISTmW1O/jkI/3MXfvGSy33zIGkiKFYa8p2YMkW3xFfXbNCMpyDhPCPCjhgXg6kIwygkv7K3k/OAbeN8OOl0urGNaWS2myDf3DtrGOqaCdKY/+vn2h5xD8hB3Xq26Z2IosNLEILya2faa9wzZVLPHFoBvQISfO2wMF13JgItkqznlUyZ/rLQRrgbrt1Ga5ko1eEENRpk2A2YB6xftdNFWRUTVQDdcpZWdKEUMKFrFhHG3TFwwiqpS07m2hDEeBMWglmX26V1C13jMgFpEzxVOP2CdMc2sbnf4tBmq8Q84G1gFKA9RiaYgJ9Gz7TwSPpE4Xr5ze4CGT/8R8MV4qRIQuDPgOzma2DZs5PCtIABefJQG8LUNH5784JH7MuA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(366004)(136003)(39860400002)(6916009)(26005)(52116002)(16526019)(316002)(8676002)(44832011)(186003)(8936002)(66476007)(2616005)(956004)(478600001)(66946007)(6512007)(86362001)(6666004)(1076003)(2906002)(6506007)(6486002)(83380400001)(66556008)(5660300002)(36756003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?t7S9RNmfKZ9Cg1c82beRRq2OqpsH/0xJQOC0RFwW6DkRlgW/pl7F0EWsRrJI?=
 =?us-ascii?Q?ayDbRXvMY134kK+yMK/zlTpAzxBt5259mpR2e0Pd7oFLBGonF6YCqur9DzUU?=
 =?us-ascii?Q?eDOVmkpSsMJPAcIoKYL+036igK77PIQqvSNse8DCwSztVdLgH9f5fS02zjSq?=
 =?us-ascii?Q?G/EeW0ffk31Wp50kh0exVSai5OuKwLpGiaC8d4LarV/BIW1DOQdBwNzCuprZ?=
 =?us-ascii?Q?yAOwY6BXCzHj4bE0oN3MzXtAL3aupDzRHfNKJWImM2f3sAALa54hVOf4DaTW?=
 =?us-ascii?Q?5lA9uL4dWUwE2Pj5jf6Gzl0VIa6IVMqfp8ANXFbAbi7O9oq9KTxMIoiuHwYa?=
 =?us-ascii?Q?QwbTY6DPfnirzCQgHvD7xT3ICrBp7JfDtAk9nFgCXLKQCaDupeyKXUA/oxoc?=
 =?us-ascii?Q?eioMnid7UDEFZvZjERMnWevDNpHH/YEsovKBi109ixnG9R/7kvlwuYgN2UgH?=
 =?us-ascii?Q?LJ9+Ny7YEIQRv0mUrx3hTu/yGtSdOndNP58YBH/2+Od/fLvmQ9X7odd/8b4W?=
 =?us-ascii?Q?FIYCi0ONpjg2c1BMyjt0tx39FdUHRCRnr6mKV97QU1xHq5A6awpHqxfjvgoO?=
 =?us-ascii?Q?XL0whQcNRcVChDD6Rr78EHY9UJjy1jw9hSEiNX5Dlet5V5Hduv2MQO4XwLgL?=
 =?us-ascii?Q?/8Cxt3047W6JMKGz3lLKboO5MUkji7arFBWkpds7ceH+9sds4Gogd3sncwB0?=
 =?us-ascii?Q?LyAFgiM7KbSAX1ZILbecvXqHQk/Iq/8KxO4fipz4/Y/GunXSF9dyUpmjbAyU?=
 =?us-ascii?Q?IdJn3f0QQRXIw+jUdoayRSbZb0AJnkdbVjj5k5tSBcEzhCcKZU9jMlRPuG1f?=
 =?us-ascii?Q?UTccPXQIx/B3n6Wm/s4USfQoWBI7zCm4R+dV4OwTyqsy7WmNQfqTHw2nPGnd?=
 =?us-ascii?Q?bFRqneYOdTqTUDBB/bi+ZYw8iAK6IFdl5i/qZDwD+P5+35+obyJ2mUjtRJ/b?=
 =?us-ascii?Q?t4qRWY71ciyK+p27QKLE6yyfEsWHeDISkENakyj4hEriaQ8z9//9pz1Z/PhZ?=
 =?us-ascii?Q?ezp3IlJTIt2cRmXbLRkDlMee/nxS8HhexZDZC9TjpHfGTm3a7xTZeI0X1WSd?=
 =?us-ascii?Q?/KUlJMRPsVmeJZGLgdFD/Kf9UbzitjjeOhMuZTJj3O10J010rGkinid57zE8?=
 =?us-ascii?Q?6M18L+n2cXZbCw46QGdjXsitHy3c2nA+laf2kzAOOW6g+XVpTKE/NHwJN/9j?=
 =?us-ascii?Q?WCzgtw6kA3zKIdhTCQSN7mGw+DDn2ANWmfLrkbHWNbs5dbHJlOdCAStvMVuv?=
 =?us-ascii?Q?1sGWRgGFB1Cmt9chg7ntpQug44BwYYnODDay1luYHGVZcCdHUwrl9iLZLj5v?=
 =?us-ascii?Q?gt/uos4J/N7yoiSc32Ltyprc?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05b2ea51-3ac2-48fa-6491-08d8dda582ae
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:40.5853 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xq4Rxt7uMYHcL7HEKhkTlkh/GEj2ig6gXs8J1ck2D8NoTw3xTbXU8r38Rc+z1n7iw5fHR/zYl9Iy4X80foLSXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:52 -0000

From: Daniel Axtens <dja@axtens.net>

A fuzzed HFS+ filesystem had log2blocksize = 22. This gave
log2blocksize + GRUB_DISK_SECTOR_BITS = 31. 1 << 31 = 0x80000000,
which is -1 as an int. This caused some wacky behavior later on in
the function, leading to out-of-bounds writes on the destination buffer.

Catch log2blocksize + GRUB_DISK_SECTOR_BITS >= 31. We could be stricter,
but this is the minimum that will prevent integer size weirdness.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/fshelp.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/grub-core/fs/fshelp.c b/grub-core/fs/fshelp.c
index 4c902adf3..a2d0d297a 100644
--- a/grub-core/fs/fshelp.c
+++ b/grub-core/fs/fshelp.c
@@ -362,6 +362,18 @@ grub_fshelp_read_file (grub_disk_t disk, grub_fshelp_node_t node,
   grub_disk_addr_t i, blockcnt;
   int blocksize = 1 << (log2blocksize + GRUB_DISK_SECTOR_BITS);
 
+  /*
+   * Catch blatantly invalid log2blocksize. We could be a lot stricter, but
+   * this is the most permissive we can be before we start to see integer
+   * overflow/underflow issues.
+   */
+  if (log2blocksize + GRUB_DISK_SECTOR_BITS >= 31)
+    {
+      grub_error (GRUB_ERR_OUT_OF_RANGE,
+		  N_("blocksize too large"));
+      return -1;
+    }
+
   if (pos > filesize)
     {
       grub_error (GRUB_ERR_OUT_OF_RANGE,
-- 
2.11.0


