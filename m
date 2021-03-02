Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ol-0006K8-1z
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34360)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Of-0006DA-K0
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:25 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57184)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000FY-D0
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:25 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxbu7180650
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Sd3MmRqOm/2dHP/ptXc/iCVsBFAnIhAZ13K8NAKe5+4=;
 b=PBa+pNYObi3d0772weH8Mc+Hen7+GWEFk+aGDAqyUWDh5rugG/f7qi0b3n9nzws5fJkW
 LSO42owB0uc39xSpkVl9JmpIBv/UUJWY36EVEYWpls/tGM+40ilPKLMDpAkU3BI+IN03
 GslHDYWknRnahqzqHgEbsX6M58Sqqest/GxdKm52+FDKbcWpunUqu2PqAposXCsZk/+8
 UyZWSuQ0vyPOudlpX29Nj2ue7W9tSn6gAuoHKex//SM4Q0VJ8FVYW5kUOfus1Vjc5x/B
 tkEWMww1Lob9i16pXLlqLz8pdpK1xEsMqioIMwppn8CIfba/sATFkq4hYfBu5JZxyOSH oA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21sx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:09 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRp067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:08 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-10
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Nyc/4j+3GShQjj2IXQw+oIPRpLqZu1U1FPg1+KOqg9PkwzY7NK1gfv+01LYwkwBT50Jsd5LXtHTz61dwZNDwxnJPcrSIbPRLe2tnkBXShOr6FSoncJwRRx/TOCF1tkAcaAn5HsL44dFiChCGgk+6s2eREoDdGvdeI0KXSSN6OkaIxCRaE0ZSUeT1soY/mMyDeQkG8ydx7GithRw153rlL853BObECbJMfzv1fgVbBCry+IpLT8VfJ27DB8Czqvp3H8SPdw/rfIJDu/i9NIQvHB8f+GSqzbBXoWx35Hjy1bWf0L5Zup/sWp1M5OiE5moKRG6uHLFDBzBF1XbPFmLcDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sd3MmRqOm/2dHP/ptXc/iCVsBFAnIhAZ13K8NAKe5+4=;
 b=XMvYXP8UKNZccsV6qXSbI4tcJsZcjpr/vUpQRGv4ox4sGupbuXFNSrhrRxlkn60mLR7/ZBEJaN5gPaTRk7Eo5g+LirET8THl60FAdsWNZxh7oeQLS4nnacEVkbZ6O2skxjsKysZaPiHW+qGQC452iRHdzOK+tRLj1lSHS07qXIsMMhYZTOhYloYhhVWC05piH6MagWnR7P/VKWqIYi2N/pNcJ2BxaVk4XBkxOVQwDW4YpD5bVYJ+6jrOz4C+lQP+un1aN6lSD/LJq78CYWcQe0lBJXuzurcCvG6JFU9W21mM/SpN4zi6GvHWJeqICnSI1WdF/OXb35IdVnXG62yglQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sd3MmRqOm/2dHP/ptXc/iCVsBFAnIhAZ13K8NAKe5+4=;
 b=UK00fv4amSDRws513N3vIaeeTfeuJs2mh8BpHWT8qnSS/OV2gGU8FLWa2mgYOFkRrxCg4DF9tAJ+IGunVCpr9gjhnvjH+FeM64BI5/nOv/p4TLcPhm7VJ+4ql0fEF2cGNa7skWi323gDPE4mGsKOd2+lnzE2pWG7yZhbQ37hSS0=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:03 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:03 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 091/117] disk/lvm: Sanitize rlocn->offset to prevent
 wild read
Date: Tue,  2 Mar 2021 19:01:38 +0100
Message-Id: <20210302180204.23887-91-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:58 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 1499ab75-db98-4415-899f-08d8dda58d80
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB50944DD7BED7D240A8A27024E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4714;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 1cwzgPMHzsHEtsJOlgUDFNgJHTPzik7XVEK2X2FQUrWMltVF9ZQANqf7IPUGzpBnqdrxB41NdZT06YRKubTqsBwhtaZZXg5V/GI84yN9pw+Gjbit2ZF+qTZ1Tg1GyaTEKgHNmTM0Ig3vp2H/h/EgUTTU2MUefus29SZ0XoIp+/qhmu63mOXqKYNvxDsqmUZsoi2WDEWO7zoO34Ozg6Pb0evfe3PhFARVsXFhpNc/xH1/9/YC63p63FMacj5ELQ2eGqleLrnGxzaWl55iCFihx0aITrB70mM7zJknNEXgUDvMwnLnCzAW+FsJd2fr02+U+ahjeBEk6GbsbpM03mlTeTXXGFnc5vEH+KSKnGBIUWS5TeRTnFAu0k1F8fD1GE6WN1ol210r4lB4OxTK9y8wqgmeGxoNVFCOi8bnRhjh1lleRgr5Y/3Y28cdVlVIa7FLGTI52RVnVjEqJ0M7MwUb56ZNCWTDzz1PTJvGcPxi3NJkjqXMQddjl2vZAbhUsETV84ovydWRoII7D6OgZnlbdw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?yrxPQXNnqGFoZvZkeuU8mqb10memkJwEMPIUmHE+eNNhnOJYQvUQ0e/h1oc+?=
 =?us-ascii?Q?hDzWgZN8KBEkPd31N7N/vSdQV9WNad4nZ1F8GEwvy3X4kbLBdTLoiA2ZjxUq?=
 =?us-ascii?Q?ktr3syuxkPrpUDJfSS5N7iNF5vu2t6wGW5m3sU6B6WspAIGQEFd0pxiZbDVN?=
 =?us-ascii?Q?otJiGS/C5RfpjBRRR4CTO4RGSynq5QfGIepDSGUd3GP7V4Z8Hpn94K/e63CW?=
 =?us-ascii?Q?U1l9Z5H2NvESRohoek4MCmQDB+vmSNLafpS7PpYomFr2X7nPEmQNqN06w+2g?=
 =?us-ascii?Q?8l5zWwBLFsgHRnvCa/rCKp2/irvbQX46hFoFWXbG2aSb8z9gBHtixeXQYwnc?=
 =?us-ascii?Q?f5iuIwRHcv0qLRawP/0ZMovJrQlMCnyvvoLcGnMT+j3LMcrBUHFPggxTmviJ?=
 =?us-ascii?Q?UckI9i16MV3+RaP8jmOWv3BWISOnZQBcVwm7d02XfVmEuuhO85ltFLjYfRtA?=
 =?us-ascii?Q?MnB7QJaZmDKr+mWDP7q/KYMYNhMECerTmATq8kUTEMS+tfCTR2Wm48JFZR3z?=
 =?us-ascii?Q?Fcys8QUUw5noxJ8mCt6222L+RB1Q6gVKJV/UI5Qp5oeqW64IeylWBrTyM7Iv?=
 =?us-ascii?Q?ULZRDJxaEcx4gfPdjY94iL9uJVLj+9lf+hn/mtpH3d/4P83VxKt/0Xqq+C8d?=
 =?us-ascii?Q?PNa+4s67qpIhqW2mV2YBg13EOSYT8yDNtM94H8o/ofGh1JLNinDbc46I26TL?=
 =?us-ascii?Q?Mu93UA0EhVja6mVLBTbK5mDUQc6GhRkzg8flMtmKx5RDS/9+qJDEiXm/Fnzo?=
 =?us-ascii?Q?dQL4qv3TkHGnrAT7MvmNbbv5Km05yhMTt+ftnUL0ukzW1xFnwstSZQYD7Jau?=
 =?us-ascii?Q?t1bW2nRIsuFLIEGnZxmPue58JPpD+7pBjJKtfKyESlxotdLv3xOFHuhXtJdt?=
 =?us-ascii?Q?mLAWburnFQTLCJ3/SL9jVAnHRFBF+I6/Ls3U3cCXfTH78KDWuBP8pxvMo6+W?=
 =?us-ascii?Q?L+XM4KDdo+b8YhnTs2+t3ICjVC9FCoXCjDencc4mAn4dnkrGmpBr5MsjZXjA?=
 =?us-ascii?Q?xlQRGRmiUathHFfXCCu3z/9pzygA7lxkIcmwJsgw2MIAWl0dTKHFMih0CrU1?=
 =?us-ascii?Q?w3IyL8MAk+qGtiwasBBniMdwzeUfJg4179/rb2yRnt5rUpaSnu9rBZxK3bO2?=
 =?us-ascii?Q?OTylcgnKN0g+1vXOpJUawZrTdNO/nKwZ15cHHSGdZGXXRHRpjx9/uo3XAgki?=
 =?us-ascii?Q?6zhhj/z3MCuyXISj1i4uUfIf2dLn8Jrsk1eAU63c5H9DbH/rDDF+GoYkn+Y8?=
 =?us-ascii?Q?BmVCcppZlZ9gQvVwgEQbDYlXHLvrQJSUbTDwSwb3dy9yPQZVHfPmuKkhViZn?=
 =?us-ascii?Q?Nj66CGI1SNyncjBPYUqilGiZ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1499ab75-db98-4415-899f-08d8dda58d80
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:58.8457 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ogYBDkVMD9HNWuQr4Guwi6zat3FMUMbXqctgQHcfGYwasP8GoKfBixCh7aNOpyM2YClBbKyHS2unlZkMr1Fmgg==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:25 -0000

From: Daniel Axtens <dja@axtens.net>

rlocn->offset is read directly from disk and added to the metadatabuf
pointer to create a pointer to a block of metadata. It's a 64-bit
quantity so as long as you don't overflow you can set subsequent
pointers to point anywhere in memory.

Require that rlocn->offset fits within the metadata buffer size.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 7efbaec79..4e17b8897 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -248,6 +248,14 @@ grub_lvm_detect (grub_disk_t disk,
     }
 
   rlocn = mdah->raw_locns;
+  if (grub_le_to_cpu64 (rlocn->offset) >= grub_le_to_cpu64 (mda_size))
+    {
+#ifdef GRUB_UTIL
+      grub_util_info ("metadata offset is beyond end of metadata area");
+#endif
+      goto fail2;
+    }
+
   if (grub_le_to_cpu64 (rlocn->offset) + grub_le_to_cpu64 (rlocn->size) >
       grub_le_to_cpu64 (mdah->size))
     {
-- 
2.11.0


