Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Md-0002Hn-2u
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33144)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Mb-0002EZ-SX
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:17 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55472)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MZ-0008PO-4i
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:17 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I03WU181137
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=CBTefAg+lZ+LxCyV/aObuHbnuhZqqfCchX77iXbroCk=;
 b=C1fkL1pBrU3a4KyhOeC4Q+5qxBjUh4axLQTMamlD+b9Wk0HHJu+8PJNKbKQjGjd1nLGM
 Zmlzc+BDNSeuQbkArDyIsM/jtoS3/TKOXBhm0BDz2cCdX9P4ALRY/fqHebkUfldGEVGU
 e8293kVxFYqCXUoa99ejm56vR3BqfQbp7XnlZGZoB4hlLzwFtu/sMbrcHT85mBxwhomr
 +JgyDC9Xhf53QSwmk1SQESjLCUjXcmS5k145l7xZhoSLy8xl7yM+F8CByLZLrpL2/BQh
 85fXllHyvAZ05dHJycojvuyXb94w8mOw+48PTT4Ok4jBkZLrbGul6oDUDHAzhiGukuTI 0w== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21mb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:13 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13DQ135214
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:13 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgna0-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Mba9oQwVC2ojAbSF4bwfo/c5/Cb4VGsycVhwFzXI90XreZhNxmvHdYpubHTkYPvp4i1owOA2+wpFquMuM43fL4Jf6WfSn3Q3Ecf2qSceLNedVVu18mB5OZH9Wi0CZ+zGho2l0Xi73DIczS+q69LsGLPdwpe6Q/nzkU0P1rEb3von6Gdyxd1W/8rh/XUjXzaGFBCDlyJYVRGzSUbY6xInwkF/sv5kUvl8z85bK5GYZrrr+SnvqaExiB1TliSOP7zrrTr5BtsDRQZCckbhZj/ApkXOosumlVr5+bf742gZw9QM8AgPQTwuStXrUsVzJVLYMFU2WN5nQnKsflH5/RP18Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CBTefAg+lZ+LxCyV/aObuHbnuhZqqfCchX77iXbroCk=;
 b=jmEiy7ILhlcYg3umnSEVeJSop/XsetlRu0hEIpwarpWl3tKWw3M7R0dVAizqTLHn3mr6DgKfCUi63ne341YW3D7DSl9jDeHa5Go4Y/rHK52+PAoRxR/9HqjLg3r+wH1IVfoqQx2JJXm5Zg0A9s5dNvlDEQlgvP5orCV3hzxrWBBl0aHdBLAFo3O5aYuZtLnAjUupGRfjlQwE7f5a+4C8MZ1MCem/rbcaUxw4b7r7bfmyXv+CAYfXrkWiIkjEtSRyldqGVovfbBQBB+Sa0HOzogsvBhTMc6IjgqtUG/Nkabz+LaLfqHggQ9vkR0qKGhRsPOvqUdrxC68dY73suiNwEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CBTefAg+lZ+LxCyV/aObuHbnuhZqqfCchX77iXbroCk=;
 b=iFX1ka6pS94YKZkYQgJdsBEw8SPgPVLPKLurIBSRi7SykU3mKlea5JtCvEQM/Hg+d3Elnff5oIEtsRQU1GyMCcPlgxu3ibim8A/KW3gSnkCIxCy09/GTr86c+1NPRA4zBjBXWTLIPz0YRexCFPmgoKhBrUaYqULi6FiRSRbGJA8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:10 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:10 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 035/117] hfsplus: Check that the volume name length
 is valid
Date: Tue,  2 Mar 2021 19:00:42 +0100
Message-Id: <20210302180204.23887-35-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:07 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: dac84bc6-af02-405e-8bff-08d8dda56f90
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1380AB4975C753AEA54ABBB7E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: JCxX1TMet0pMO7LCYaopMBlIyGNgUA7AFyuSgTdIb8vjuv2hoN5vRkzeQ8QMB3xYUCeTfAq5DfFNAQfBtI8M+AYw+nBDHafMZfrKf+Gqs5/bresc2bRhr8f25ZU8FT+0TmweoJFc/cW3ChhyIMtHgzCQpv510FHT+97eKST3WzrRCMhHXofWOH5NbxFwT0D5yCtyQ4v9sRKzqrfAmc3Blv3VpFHh4oqEegUwJY8sKk2EyJmM91451dZuTLheVzCAo+99popfvILouNmVTorWwfPuTUzeS6AA++2HkaDQ8M7g1h+y+i3MPlVD2Z+bW7EPvIZ+U4K2Bw6sXVjoMT1tr+c0F2dc5WY0h6UCKlYSq/9Mz24gMwpKxydXV/icQfuG5pDUoH17FQqiXAXv1yyaCwSI4YjAItFUNgfUfQJiFX50XYb/r5FY1/EAhAOjWx7nbv+3JFQu3unjZsS77WQeAa33KCYbf+M7youclh/FXGy7TKPA1Yrb4CvLyJ2b56iFMA4usmrRFOK/U4GQZ+nvKg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?pJBm5yy/SZQctRGkyzWeznwCjT05cd5qSLXAxPwsR39N2aAd7yHBB5o5Qqnx?=
 =?us-ascii?Q?opmXBfR2ilwlTl4j1SLsmUJqB2lFrPSGq3sX4K4WB7kQATjBBA9YuRx7LNja?=
 =?us-ascii?Q?66MSL5mrka58r1EzPaRerBdFMAYxXPtmvQFIE+8nzn4VuleuQ2Ad+tNAuUdz?=
 =?us-ascii?Q?x0rS9XAl+eQwt7afbPzTQwWOygzsZ3NmoEaTnrJ4pBGB7uO7H1KdykRveBxS?=
 =?us-ascii?Q?6m48p0ssU9X6255jZUt9IcITm62Tmm9uIJTbfYm9mgRSr85yJIG7KV/JhiYF?=
 =?us-ascii?Q?AmJolOsJkIIPDayeZ7Ej2bTfVzLM2cNWQ+eu+ILzcJfNUizl41mdsN4Cffi4?=
 =?us-ascii?Q?SPhbNYyKFHRtiBDJXqWO8BqthV3xK791jbZoNY7YN2OWmPzVJrX2myCU5Hp0?=
 =?us-ascii?Q?ONO6mWhUqwgl1ORJWrRLe/aeDbRNsVeIIlGmmcb7GBK2+ECG5fslPV++oKgK?=
 =?us-ascii?Q?vGTCQwwjEjPR4bXCXCKTXoLddtkbUuDT0RFDQiUTizUwcUs+Mfq17wx0Jzrt?=
 =?us-ascii?Q?vm5XpQQgUe/3bZhSIwawx4VpEuHzG1nKkTNh5M0/BF+M53MI/5bV3KXegsMj?=
 =?us-ascii?Q?fmdO/zsfvhF96ZtMvpxRis00p5JGs2zF9aj6ZwQXvshFlOwgipOG8dCRdkr+?=
 =?us-ascii?Q?AqjZF3+hFZqLuqmXY8Tzvi8etFveL8VMgPpBSD+HzlQYvH0+ok+Cc4sWaxvB?=
 =?us-ascii?Q?ITgAYiGEnLpLyRnthjsQ1L/Gx8gYFoIe79jxA0VkvfycWqyJaJVVpSlhxq2E?=
 =?us-ascii?Q?kFKTFzlsyvhXSqXLhuVVYlPnxpc9ObtgA18qzELZt4OFpFx1UQHWMyrXbpVz?=
 =?us-ascii?Q?OVfd/9UTqblJUz19QQKPouGTG5V2JnrQ3ZkK2cOKbG7W/lynSys8nT8gyY8I?=
 =?us-ascii?Q?TtvfLp2Vo81ON6CzndyCwrEF60uDebdq/x/mkHW7q7ue1ZPnuPmi/bsRifO8?=
 =?us-ascii?Q?gJapdQQ9LqG5dPH24zqEOIQtatrUMV1tiRARs+5go/2jNpdq6rsD1+aBg6Db?=
 =?us-ascii?Q?fZWTT9kkKLrVvPEJa4uGHvunLlDHFwraDspEUto0zYM1ppG7fyc+5/tpw6au?=
 =?us-ascii?Q?u0OnRNy4KyMsR73eNt+7djQepDXpCkHvcgcJoVsg7MsItkGvL7FGTmceubKI?=
 =?us-ascii?Q?pRG9TYk1iZzzSwEvTqIffZGBvJqdce/DkebTDxQjXY4fYi566wTXkeQConyT?=
 =?us-ascii?Q?c3gV/EnwZvONdUOs7jicmyHh4Rb/2jS9NUue8F14iXuTiNjkqX+i/p7vW2YR?=
 =?us-ascii?Q?IyH+efwgTo/51H9wDyfdAZvk+G/RJrJs8qMD9/VSCMSCd2SfKhKL3Nn0rNbC?=
 =?us-ascii?Q?ECa9B3mKbKciwXyNdTVQhjCI?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dac84bc6-af02-405e-8bff-08d8dda56f90
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:08.6060 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LuDGj73CTHMZa/Tc1EK61V56Z2MKJnhrsldtKYcJi6NeySwJIwMkmeyoPEkfd2GFOWWE0wsyth+izIwNHhgv7w==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:18 -0000

From: Darren Kenny <darren.kenny@oracle.com>

HFS+ documentation suggests that the maximum filename and volume name is
255 Unicode characters in length.

So, when converting from big-endian to little-endian, we should ensure
that the name of the volume has a length that is between 0 and 255,
inclusive.

Fixes: CID 73641

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/hfsplus.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index 9c4e4c88c..8fe7c12ed 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -1012,6 +1012,15 @@ grub_hfsplus_label (grub_device_t device, char **label)
     grub_hfsplus_btree_recptr (&data->catalog_tree, node, ptr);
 
   label_len = grub_be_to_cpu16 (catkey->namelen);
+
+  /* Ensure that the length is >= 0. */
+  if (label_len < 0)
+    label_len = 0;
+
+  /* Ensure label length is at most 255 Unicode characters. */
+  if (label_len > 255)
+    label_len = 255;
+
   label_name = grub_calloc (label_len, sizeof (*label_name));
   if (!label_name)
     {
-- 
2.11.0


