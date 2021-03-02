Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Oh-0006Et-Qj
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34338)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oe-0006Aj-2m
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:24 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57142)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000F3-2a
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:23 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxbf5180647
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=iXIbuw0J7xyn0U6RZjVlyFVrOU37CDWZSKFEHd0Cy3Q=;
 b=c0grpIpT/YTDughhcwkkMMqvEgPD4IQtlwGpniknx3igxFLhZRQX5nTa3OwybwsHqzJZ
 JYW8vEHJKI+nBAB44QYMGPq+kr9uash3jw6C7Mk0wN+jUWMuD7ISCRx1ndY/ENbOjnxH
 fXUpTf1pCU8gI9kJ7yJsO/stMmBfH9sbca7HmOSuOY+UVTF0peUgjoyJEc7ySpT50B54
 iZ/TtC056myNPzhY6vkuZ1amMAavU+krcLmO6B/Sp3eQ6vjhuvJagrH7CGhHeGEutNxY
 dhetjOB+15AR1oNzJbYDxXf1L6sh4104Ke7EMNJttV0PcZGEj+3jAwkBzOWk9LADGKwX Bg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21sk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:06 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRj067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:06 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hnHsJNJaEemglcFlBo2QAlctfTKb0EDRpvBS/pKnN1qy4OGWovhmwFGrf69DuPI3nWmINeb0W6nC5HoNKxDzZW1qcERKWRUJOvHp0JxYALqM4WhCUyO4KbWN4Z1S/XbEjQlhvUNjjXly5PhHH5vhuEIWkEZMxH/RaTGwuQe37VbCg/FPBPRuYGIVNcsfNz/09aJik+eNJ/gUZKPsZ2+OuAirP3q9HSo+l2+sZNA4VPTPO1AdKZSnHEfoguLFmqd6psnZDQmPS9ZPPhX7OwI/7e7LcqeWX3bqC/TYROEUsA+ijSyy+pV3aRaN9B9+IvdbSqOzGwHU/Unav0u86u61pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iXIbuw0J7xyn0U6RZjVlyFVrOU37CDWZSKFEHd0Cy3Q=;
 b=Qu/uAykDhLV3IDECRsyagogImaC7qphJwgwGc5RYx+YgflWvczAqMX8e+SYKq83pJErjNpqL3vdmg2wqSfidhMLu4cnSCeXFaA3dhLZvdR7SwUj2ocORSSIuzD587UwSi2zZxeKx6fIRlZzy06arA5Rta5ZUhqymrnR91hVhNUuFKPlZ1/yuNZAqrvTX2ODllWY+s6ncXRcwCeUWc1C3yq+0cs1vlsbghbTMO2GhcbPgQYpOwmGLXezcEGgCc1keWYtBiJ+FSgGXmfxKXwj2q6FJRI6+RJMEGGESKW2gRJ1NNr36qbwZ0YZHXSQjOS7eRiGyaqCR3T9M6ZxvwS668A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iXIbuw0J7xyn0U6RZjVlyFVrOU37CDWZSKFEHd0Cy3Q=;
 b=LFw5+GXwnO6Xr0sFzJcnjtjI3uUtPNbJHsC0+NA+swFKS8Rol4DJHysn23s8sIQ0eaDR/hJrFroS8wik1Ar8+QX/BCppjRvmkbW96/Xo5gvRjrtfkxSIZV0oLfYCVOef9jNW7jbn4jmOSjtDr281UJ04FdQl6kwnGTfHHUM4op4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:00 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:00 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 087/117] disk/lvm: Don't blast past the end of the
 circular metadata buffer
Date: Tue,  2 Mar 2021 19:01:34 +0100
Message-Id: <20210302180204.23887-87-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:54 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2ecc5cb0-d33c-4284-840a-08d8dda58b78
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB50941E5A29021F86959A9796E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2512;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ISkUyGwyY0C+uKiad7SYV0vdJ+QHgsR62o/mAPuQDI+sfHDj1z0u1vJTmMdSeEt4F+jB9gZ5F33LH2gYcdTmtRaYpYG+E02ueWTbmUNrtfPsfKBc/D0AnLybzTFcc/Iz8MGjH/h7rztqdoAodeV+zrw85xxUWj4fxB1XLkDONw30C7agUrFrClO/n87jnhkJmJMq+EYRpF8KuWcO5e1n0AS6k81vH+D9wXhxwdkNw+P/zkyTylhGEmgcbtF2HqLUcfti1VclrXj/ZuWlCqNY+KH99PIIi5jouYXfMTmvRCa7dw0ZDdYRW0Y5adk6J09PE73vPDc44Cf/MXe607AK3tsln/YnL06qAa/ehcWEUhWRPMlLXyF6pgWTNgARaWm2nui/q3lYzcHoU0Ik3TdHF9KQBu6pXbFM0+m0YbctmGZAc9KFEy4FsjdtZecxdho7SDQdIfU2cVOWCXZZQ6yIOrq7OSX2DSLg/8pf2LHnVNpeuUZhhyn+STITOKiRc2PaGo46h8HXVsjRJn5lpWQu6A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Y2RgNWUjjAPj4QnOD2kh7TwdV3e0Ho0YDtggprM2sEEq+fLpD6gkqm/wSy+o?=
 =?us-ascii?Q?fs8YtfzK0QldVJLm+Yc8P/JxB0jb7SqJRJZRVIKgbR7Ykd16SAGRzWXxmQO1?=
 =?us-ascii?Q?OjJMHmnX99jUpJdRK598P98j02v/t8Fbyzb9CTebhlEN+W+UC9E7twVypAjM?=
 =?us-ascii?Q?hN6OBx9yt+GEGXoLL66UXYbj2yts12Kj6zIvCtDZGtj5SiAFmwFUbWzI3Dwf?=
 =?us-ascii?Q?mTO+kQotpbGT5EzA78pwBzvX1aF+n8tMe20Z8ouslrhIDDp5Mw+YwY3Ne36T?=
 =?us-ascii?Q?8tRp4yn1y0JHgmGg4063jiT2ZfYUjGuOOx2CP31HBJs5oL7rZ4DoPECQkhbO?=
 =?us-ascii?Q?5kd7eAAQyf6uuQBjjE22XXKt/NHr0/wY+90VzY0MkgKeAZg71XKxYp2a+Wvb?=
 =?us-ascii?Q?frI1NtEMWa4mrMEiAeiGH2MUMMvglzDkDnuuEQv+Hq4RJCa2hYoUYLuY6st5?=
 =?us-ascii?Q?ZX2qOm5rEHy+M7HUhv19uRPZNNv6F3/zGY/NfGvfqZnuOs9XM5rakl1XN761?=
 =?us-ascii?Q?I2m+omwDHlVfLw3+u6WxfRiKuNGQg2kGs9aCXsJR2zeEMO6w75wNuyL7oNqE?=
 =?us-ascii?Q?dKV3F1IrF79a0RsRLlmMUvsi014WoYt+5heAxBYSVD54ZwxNfFakX3+kvCSV?=
 =?us-ascii?Q?MFgBxLhn6AL0KTIaofFXwN9aKrAjedhYYnn3pYuMYY6VbhETW/Pwozvwr0r7?=
 =?us-ascii?Q?z7WzgVObhpEVUS5tXFKZ9qmn//KIofSupBFBy5IsYwmqIJJ42qY+NZaHPs2U?=
 =?us-ascii?Q?IfHGGVhaNu6u5BQqWIPQFtrDL3YWhJvxVdCv/z0twsbZFBmmVEgIM1/GEaFe?=
 =?us-ascii?Q?3TK/LSr5AgF3jEHyO1m7DvfDqP6LKWGR0rRWoCAGFT1iHGMbbmWbvu2Nlyxj?=
 =?us-ascii?Q?eu8USVQvt68unau2svOTBmkGVMGpqP6ablf9jKIpH+S5ULXeDyrVXS4vnLLt?=
 =?us-ascii?Q?4kSMdDNh3RBmnpdHrviI9ghFTe1KcLcjpdYEVOW9DPhNCabS2OBrpiPbBty7?=
 =?us-ascii?Q?O77Tdop2rOAjqvAtxgqkpTdpnprS7NIDC3JU71Q7IIhPajxgiBGIEBrU4jnY?=
 =?us-ascii?Q?XEV16sbY6Zww4hHK4iYXhzB0Ag1Onr2bUTICrPwFvar86M88aXZr1ITD3usG?=
 =?us-ascii?Q?05iLsv9ekFUfmpq2iXl0FErOj1xnsVJMUtCJUHna7obUukCSw/S5s+/9/SEp?=
 =?us-ascii?Q?4ad78b/dDXIBIitEUKnghO6940y/EQG8EVHBOeWp2x9+inU6Imq5lwPHzzlq?=
 =?us-ascii?Q?wmPnBodByRKNyUEcM8iwvFbM0q5JWTbp64WOlnoCsAFubMQ48fNQdpXG9xj7?=
 =?us-ascii?Q?9ZadMqlwQvZAQJgkgE2dqVmS?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ecc5cb0-d33c-4284-840a-08d8dda58b78
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:55.4487 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ClfOfLUZ1whC76uiIBUgaIswu0YuwKOCPUMRN8zobcRxrh0AA3HMK5tzsqmHQDslb2ULDbxwyjraJVOow8fFxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5094
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:24 -0000

From: Daniel Axtens <dja@axtens.net>

This catches at least some OOB reads, and it's possible I suppose that
if 2 * mda_size is less than GRUB_LVM_MDA_HEADER_SIZE it might catch some
OOB writes too (although that hasn't showed up as a crash in fuzzing yet).

It's a bit ugly and I'd appreciate better suggestions.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 6988fe492..b70d7d79f 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -251,6 +251,16 @@ grub_lvm_detect (grub_disk_t disk,
   if (grub_le_to_cpu64 (rlocn->offset) + grub_le_to_cpu64 (rlocn->size) >
       grub_le_to_cpu64 (mdah->size))
     {
+      if (2 * mda_size < GRUB_LVM_MDA_HEADER_SIZE ||
+          (grub_le_to_cpu64 (rlocn->offset) + grub_le_to_cpu64 (rlocn->size) -
+	   grub_le_to_cpu64 (mdah->size) > mda_size - GRUB_LVM_MDA_HEADER_SIZE))
+	{
+#ifdef GRUB_UTIL
+	  grub_util_info ("cannot copy metadata wrap in circular buffer");
+#endif
+	  goto fail2;
+	}
+
       /* Metadata is circular. Copy the wrap in place. */
       grub_memcpy (metadatabuf + mda_size,
 		   metadatabuf + GRUB_LVM_MDA_HEADER_SIZE,
-- 
2.11.0


