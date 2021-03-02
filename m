Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MM-0001ie-Cu
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60904)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M8-0001bL-0h
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:48 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:52766)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M1-0008IG-8s
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:46 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxCuC041349
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=T5m+qPliqapG5bT7gERYP6ZCrg7Pr4+/DS1mawlgtic=;
 b=If/j0TZcswhApQUnMYbzA7RXzDJu4Fo+40c3e1VoC2A+00m+2q5M7OzzKoO8/IzuqBKl
 1zLD4FRaxAJkBQ1Q9eGAQbY2yahfwlqQcaRWmpGW90yvIuLblxQd6BIdjDVMNGao/+u1
 aXSkOCB3mO96dGzU7+F7A2WESkE7pGHWcO85x7NImvSf+dZqrfw9/6XmfUj3ZUTPRdXo
 OUiqfMP99y7FKWdLdwuq8Fa7N4TYiGhtPbI0G9DnMZCHIjV+haczJkzhKAH4FLTcPKnX
 zM66aLzCQZQWu9VlRnsiD1mtnFHlplZ7M7aRQBf0CBaoAxQS2IxrdWDFThYsE/MZcAWs pQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2130.oracle.com with ESMTP id 36ybkb8quf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:39 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I1262177226
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:39 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2175.outbound.protection.outlook.com [104.47.57.175])
 by aserp3020.oracle.com with ESMTP id 3700007w7x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YQKdLg/GquGGaaOVrLoNZr5RxBcDD3K/6lOPepHwUYhNEQTF4Q9rCuMcBC2cYAB3Phg24ak/uinxiIPT4/kpjWJPHratzybQLVeNcTe2YHYkgy2ysOKyet/nWolghaYlwonpptguSOfCO0i4jm/gEaXgHXtIT/uOnjHsLn8gZUNxJA0usjOrbIgoOQxhR4rncIR3N7ZzYSmJutZEIcjNm+4GJq6PDwnHg6Qe0cVyciF2019+62lmlFvg3PCNUmioV5csuUMKsZYob7kfZBSnwfyFyMLhr152dWyJGxlrjWMA9An7T2+6ld+NLW5gUVLSId3901So3ysoBpeaQoz2DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T5m+qPliqapG5bT7gERYP6ZCrg7Pr4+/DS1mawlgtic=;
 b=hVsznXD0u4f0xhdUL1YDYKW6qe5px4bROA7XE7SlW/vSRsNxYd3D7cpLHIAhbB9CSSIxZUNBpyX//olMmrvmS7Fbv3OqjUxNkUbtSWNDKDtcOT6VesOdUN2TWDWDMHPBD1B4BkfrGBdiLHZ/0zeQvykR7y9hslYwqe2NDNf9CRrvZA38TVM7GAgtOlPA9RGAnIlhjrlK1sA3YDH4VKkp8FEX7ugliBLh6QPGtmRNd3ZE9J63wgcAEd3ZyJZN0yQmE36fw+3Cow/pzy/c8WJ65Qgz4TBbv7RnhDazoFAM9BrHDHVe8ZBvgWHZTpMTH9HhxZxpK7iIbfSgbGFX50dyQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T5m+qPliqapG5bT7gERYP6ZCrg7Pr4+/DS1mawlgtic=;
 b=WhE5W0C01o9Qvsr2Xx/Q425/xIvMEItPyzfHqXQc7cv7kfWXvjKQRJ2pzaL5CdzeNNYsQnW3mUAyJIFEQbRxY0kTWd6ahin9ErUR6yq/fPdTiXDrQhShYIs3wBkG73stZLysTn1NsTM898VHU28wRR9uE4KmQ3CPV/jDf6xX0nQ=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:37 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:37 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 015/117] dl: Only allow unloading modules that are
 not dependencies
Date: Tue,  2 Mar 2021 19:00:22 +0100
Message-Id: <20210302180204.23887-15-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:36 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 443b355f-873b-466f-15d7-08d8dda55cc1
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB32827816914AE73C49A1E421E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Nwyg346yMb4V/UNj+0EynyhC8JY4nAHA8wYG5T++2U7XuPLV0rutO/fTHgQrYYyW6oU85eiQ8LTJTICTTuGY7NcY1ql+ZTH45gWS3+Gyc3ZyleZ2txMhgBqpagjLBihQ9P3SYeksYuP2WxTRL298CmvpmqzjOJrnJoEx0+MSFUkcHBAtsN+EQ/JpN3vqqaWZhPPF7dvXO1lapdh/DYZnz4BiLBcA4MO5T+uC7HzdXZsfN/vNeiYb3+F1v0Rbo2ReENwt3Yive3550Ca1ENrC3gm4XsdcQZmDaQU0t7N03zC80gL0Wx4kNWNwwnDk7u7X4T6LEteZKPLfC5BU0BhOhfJ0GOE4diUQTPcxJZz/oQWlrEIGxjy9lDq3S2VOb/9twXwxu0BUKmxsKwNI6xBWyVQmhHR1I6XSnNzgt3dgTxIzxTn0vldCNYT6y6DNPLyGEiB2xkZ8GHxApXNjN0GX7rD7x7ncQ2rFNqAvzCW7wbd9SwuhuMhCb0B4IPl9lZuDRTuwqBVZWkiybCKjkpCavA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?BCFzIDsE+MznkjjuWIysKs1XPUQgoHJIPwFlcnyn0H7AAEm5i/l87QcuzOFM?=
 =?us-ascii?Q?SmI58Vu0Mx6qJoI7eqk5f+Dnwz+Er+ScmLX6ho4RIPTcj9U+426WFiD/RWGa?=
 =?us-ascii?Q?l1bSUdJ2bWaO/KkN7TKK9Phr14BKJuSV4Zx3odSmyhMygXOnIvGG0a0JsYr+?=
 =?us-ascii?Q?7qgel+vP4L67Q46TkdCl9gX+UP6kqro+vyVPuVh3kaifvzjG7Xf05Vk35aI8?=
 =?us-ascii?Q?+72a/zw5gfWNdDgXrNhrNzDGN7Qyd4O6lUcFGlamyjv2naFKNet3eEKhpLKQ?=
 =?us-ascii?Q?LD1OkHkXuyQiX4STq+ckQvPid24iX+eQTfB9cMOjyU/KcdGEtxPioctRtiU9?=
 =?us-ascii?Q?cAnlaS0Dx/azrNq9aBfKVC1FRMdV0IJl8yVsi5c6b7t13HxEgAX5WaY+3BP/?=
 =?us-ascii?Q?gASIj24ZJzl4Wr385sA/W75vSIUOssXvmYsmKJgzN9nyJuWy8U3bOI6D+oxj?=
 =?us-ascii?Q?ktXJja9ph9M+mf/CEZiSVjA1o7PbJmCBYohN3WOg7SYTMACdnHC2sWjQQhIl?=
 =?us-ascii?Q?XSZkl2TjSzM2ndL5yv5+a/l0AgD9P0cT5mOgDQoWNCjXpp0DMI1HenQx0OvQ?=
 =?us-ascii?Q?Ih2eVeJvZ52AayBy+lKwsQ/XdHfYQXM5YkFR01wL+aANTNfy7zNhbj/9j7ya?=
 =?us-ascii?Q?zizV145biMX0ygrX/lHoSqt+1wYo8eFMskMRb0ow5ukc6P7Vt5n6H4F6nCu8?=
 =?us-ascii?Q?GtLvExqePWLF5mfbmkcr3J8z5E9nw5qrZOnr3hi0pV5OHQviGZZIQFHonzbb?=
 =?us-ascii?Q?CLqBK0T/SGxgfORbOp6pSHDxPqNIerKpnsxUyKaW6Owvee8/bq9xo63jnr/V?=
 =?us-ascii?Q?wqBdW9S6CCJxC2zUZj/eQnYF6KwauyVtmZUQiAjwQrRItegakrh5P4ug9khP?=
 =?us-ascii?Q?UxpLpzSgeUor4QbvlL0EnhrzPFfdZSBxCmcL22BgToSncJFhWfrhlcpazFZQ?=
 =?us-ascii?Q?o32/AXUe+eM1iyy2yKEqEwueD3RHAOmfrfW/NZznFk2B0GEg199e6jPtML/A?=
 =?us-ascii?Q?4nYfG59rp1QxXBCXaeLBeWATYSII/+7YFPZaDjFP5y8Zcs8PLpTJi+Xnvg/s?=
 =?us-ascii?Q?GJnreQT1SOiH1xFXKV2oTlnQf3GzMizqTjk50gGce/aJWq4VS0Idtjvp3ESO?=
 =?us-ascii?Q?MrOZS4p1BX0bf4TSXK5jrTSzujzGJTSWinxYul6SoohAAx7Odtb/JE2FIGL+?=
 =?us-ascii?Q?Hi1B0dpQQkrNpbooDI17+dAQgevYUSnXq5mnt8vubiQFrIgQS+aBdg42wjJg?=
 =?us-ascii?Q?GzsPqBEN3PC6HggSEBpk/9S2IxpdhOyIns7XupKzk6S/rL9xFjNDaD181+x8?=
 =?us-ascii?Q?Hzfk4f8VhPLNFJCd/zddQEby?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 443b355f-873b-466f-15d7-08d8dda55cc1
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:36.9604 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6cEQBxqKlU0eLKEbwBUAZUZdMDYxqnMpvVLDiW4FcTtfVQ4ePRwGRdoztlJcOkDBoLLNf/lR6KfMFBs9qV5WNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:49 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

When a module is attempted to be removed its reference counter is always
decremented. This means that repeated rmmod invocations will cause the
module to be unloaded even if another module depends on it.

This may lead to a use-after-free scenario allowing an attacker to execute
arbitrary code and by-pass the UEFI Secure Boot protection.

While being there, add the extern keyword to some function declarations in
that header file.

Fixes: CVE-2020-25632

Reported-by: Chris Coulson <chris.coulson@canonical.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/minicmd.c | 7 +++++--
 grub-core/kern/dl.c          | 9 +++++++++
 include/grub/dl.h            | 8 +++++---
 3 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/minicmd.c
index 6bbce3128..fa498931e 100644
--- a/grub-core/commands/minicmd.c
+++ b/grub-core/commands/minicmd.c
@@ -140,8 +140,11 @@ grub_mini_cmd_rmmod (struct grub_command *cmd __attribute__ ((unused)),
   if (grub_dl_is_persistent (mod))
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "cannot unload persistent module");
 
-  if (grub_dl_unref (mod) <= 0)
-    grub_dl_unload (mod);
+  if (grub_dl_ref_count (mod) > 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "cannot unload referenced module");
+
+  grub_dl_unref (mod);
+  grub_dl_unload (mod);
 
   return 0;
 }
diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
index 48eb5e7b6..48f8a7907 100644
--- a/grub-core/kern/dl.c
+++ b/grub-core/kern/dl.c
@@ -549,6 +549,15 @@ grub_dl_unref (grub_dl_t mod)
   return --mod->ref_count;
 }
 
+int
+grub_dl_ref_count (grub_dl_t mod)
+{
+  if (mod == NULL)
+    return 0;
+
+  return mod->ref_count;
+}
+
 static void
 grub_dl_flush_cache (grub_dl_t mod)
 {
diff --git a/include/grub/dl.h b/include/grub/dl.h
index f03c03561..b3753c9ca 100644
--- a/include/grub/dl.h
+++ b/include/grub/dl.h
@@ -203,9 +203,11 @@ grub_dl_t EXPORT_FUNC(grub_dl_load) (const char *name);
 grub_dl_t grub_dl_load_core (void *addr, grub_size_t size);
 grub_dl_t EXPORT_FUNC(grub_dl_load_core_noinit) (void *addr, grub_size_t size);
 int EXPORT_FUNC(grub_dl_unload) (grub_dl_t mod);
-void grub_dl_unload_unneeded (void);
-int EXPORT_FUNC(grub_dl_ref) (grub_dl_t mod);
-int EXPORT_FUNC(grub_dl_unref) (grub_dl_t mod);
+extern void grub_dl_unload_unneeded (void);
+extern int EXPORT_FUNC(grub_dl_ref) (grub_dl_t mod);
+extern int EXPORT_FUNC(grub_dl_unref) (grub_dl_t mod);
+extern int EXPORT_FUNC(grub_dl_ref_count) (grub_dl_t mod);
+
 extern grub_dl_t EXPORT_VAR(grub_dl_head);
 
 #ifndef GRUB_UTIL
-- 
2.11.0


