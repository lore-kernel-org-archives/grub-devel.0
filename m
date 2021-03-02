Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PD-0006lv-3Y
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34574)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oy-0006XG-7c
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:44 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54198)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ob-0000Fv-Ur
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:43 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxBEE041344
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Xx2JrNCp3M5dAS3WyaJHvO2QLPHJi0lSfeVbP/LWET4=;
 b=yDjABAUY1zUiH1EX+AxTDLEY19FcB+Swy1QBtQwzsntTBHdJR6DPt5QsEIksbLWE+sCN
 /lEwLMV4J2zqlM9x8MDCm99uu1CIbXZ3/79o3fBKVXui0RgOWezU/yHmZP4h2erSmBXY
 h5UsIV8m1lmKCR730lWeDu9EEK0dqbV6XHkTUJGeR1g/N01yCqJWaddjvil05PiTCulR
 RM8Kgo2HgDPc6CKH4mJsASR68IKF4CDb5IHDoYSkOXtuyRgW3v1AeLEbH4xQW+q1Wpqr
 meTIYpTVkxcZi1wssYZ65DzZsRK8v2wBA0LuZ71qZmzT+irDi6GfXSqahkRNSccS74Be 9A== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r3s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54Tq151176
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by aserp3030.oracle.com with ESMTP id 36yynpgqhh-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ntmFWWy+Jzz1XhQKTRAgmVOeoB69xS9vNUjvJjtHRX0BnaGuc9XkFwMr1KkEuQPbNrN8vyy2wa/IBwUdT3hXekLw5eBcgtzU96tf7a/Dri/sdvTkH/mNxSnHLLpthR4j8Biajb5BCXSQmTCo4YXwUxpMmL5knFiUYpyrisGLYHyZvk7T8tGh9NDFktJd1QX2pB4PXMwji2evuAtBsa+8ndO3o6aTqxdR0/Tkwh3wbrZP+0giIpRGAtxGrWQ4RARGmd3dOTZ09hHNEIxBPsl8i5bQKKbZeDMmMWdM9RhKUPv3w8mhSlGIv5y2K6VhOCR3iN5YWYd4/Acn4Qnd5zP5nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xx2JrNCp3M5dAS3WyaJHvO2QLPHJi0lSfeVbP/LWET4=;
 b=TmDknLym4YocySoLfeiojAN7L+8W8IgdWr2XjR0CTBqLTrgUPnhK04RChoHontfn7Ez9U87HhiXZDe3Vy+xkJ5GqYQ5mCeKgQsDvjfGdMcBVOMFAZMXiVPZtfUl95PGlpvBlsf/iiTgeeZMaTnKtbBzUVFPpTUlX91qnGdfq4zAjZzUyZOWzdFXWA1fbnvdQXG/gr5iFVuLa+W0mERo3x/LpVLzNIXrktc3YEubRSeXtDFveTK6mFduiiMCdJEPqvlB+OyhBh8k4JBB+cNTB81w65Uqee4YCR4hh0bhg2n8l4ahy2hZ6e4bj6mnsSMDcp6h5G5GH31LAz7+TSMSHYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xx2JrNCp3M5dAS3WyaJHvO2QLPHJi0lSfeVbP/LWET4=;
 b=iKTU8Kl32kI1GSkv3mvnEbbpCJ5EmzYsDGBbwWLzDHQD6497MuTqAReUSXJi+nE0r68UbK1yIL85MHTducDsCZJaty6baSzpCbJSpnuRdp3M1VYF+sb2fgB74QKIq6ksWId++yPc4P3UFNC57mvL2/KU/NOPsJdAu0PpPaU5UJo=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5256.namprd10.prod.outlook.com
 (2603:10b6:408:12f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:05 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:05 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 098/117] kern/parser: Refactor
 grub_parser_split_cmdline() cleanup
Date: Tue,  2 Mar 2021 19:01:45 +0100
Message-Id: <20210302180204.23887-98-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:04 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f97ce253-bd06-47fd-3246-08d8dda59142
X-MS-TrafficTypeDiagnostic: BN0PR10MB5256:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB52560BE03D314EE2FA0115A3E3999@BN0PR10MB5256.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1332;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: KDy07HV3oIiDRgXHr8o01XbALDimXRKyJuAMBSOfc3aVfg+O9EYFYgRrEvurakL2WCYAG8FB/z7IA7bzyuQgGcEFSmo1Ickhe6qqwu6Za2Sh+GmL6D/C6fUxdV4/7CJ4Kp9vzwIUzaijXZ/7M4JCDNoqTPqQsiW/JYYq0GR/Ccx5z4rYVMz6UJgMSRHPxfy1V0kT/0xPNWfVD7lN087NBvTAiEYt7obq+oTVlUPHcQquFSPrljfN4N+8Ig8ZhQgWwlaRX2jEr55X9Iu/D2R7KVRRHes4Yw48GrElRtIWOFLQbsqzVb9vy7u+aWFevCBlB3XzeEXC6wkMcIXadtjt9L6GolYk7nHrCzQWXelFcqr3Obn+dSYCiBqqdT1UQXh6IgZEI5hxY1FVxbDQZ9g34Iin7icQfpzp95ISrmxkRSILIoUH8MKncOPG7jKzEybctptfssJq6cpcPPdjzaK7C8aw5eHKIvKYmSuzecL10b1hffyoIi91tUuDHtLieIq4aU/fG8o9B1394wmyl5sqSw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(346002)(396003)(39860400002)(136003)(5660300002)(6666004)(2906002)(52116002)(83380400001)(36756003)(6916009)(316002)(6506007)(1076003)(86362001)(6486002)(8936002)(66556008)(26005)(8676002)(6512007)(2616005)(956004)(186003)(478600001)(66476007)(44832011)(66946007)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?TctOK12YjlIbSO2DLcs3rDtMJtoE/GxQBU05khIdJJNS/jCqy1SukG5WpdOV?=
 =?us-ascii?Q?LN8oLCdjJmLytUhpAi66QyE2XK4ul5JIZACtlwqELR/Zyfb8sglBjOEnMLuh?=
 =?us-ascii?Q?pQhiB4tTvM+3z8UB7CArN6kGc0FuPlywRYNv95bC0uQ/4jVUmFxE8FeSYj6x?=
 =?us-ascii?Q?PL514tlR5V5FsS4HajScXi4z2k1bG0VcqoFhdrIJaQ/y9Qyc9aDLid0EYQJz?=
 =?us-ascii?Q?Y2dhlwDmzUEmHNlQfdL7Ye55pGlDODa3umB8uGUk5+Weto1O5rP5MmVocDc+?=
 =?us-ascii?Q?4rc1wtU/VkjWUnTBWGjsARFqlDNg5Da1HZ025vIMa8edQV54QlQW/qIeyk98?=
 =?us-ascii?Q?RRN9m8DI12ezaYW0vUMjb5ufEVenqcMGx1/7NqP0PfDkVITWRg7fh1qXKXfV?=
 =?us-ascii?Q?J72Hlp4paqqE1SGxIbFN+qOk4ytowdEURbk+6br2v5tDh+WX2UQEQL8HQqlw?=
 =?us-ascii?Q?/eLeZPo8VujOiFbhQ0kKwVkaisS9B9MmpsMYK7Cj58azgbUzLpYofB2erROk?=
 =?us-ascii?Q?EpT5fdKNKdBm0EWWrhgaRmZSGzyWzIQtsw/qlwa+2YImpldb1vBxDfhgg2uf?=
 =?us-ascii?Q?HbLMRtawrAYNerI855oqgBKThK11VRdxji8mctxVnxJgJpMFMEbT10lnM7I8?=
 =?us-ascii?Q?UUB1ehaeiYr9DIuu+5KBNsBRe/+SX1A5OyVBirzzP7w0vUoROTeYLBwBWbJ5?=
 =?us-ascii?Q?sJ55ahGwnlLUsd6ugIFh4Ci49Wv35DdXOldSvWE7PIFqhjii6oai0EZWj+k3?=
 =?us-ascii?Q?Cq4T++TBG7XB/ycmoe6u373iINL3tu6hsxOy1vljbBFIbPtQADDoiuH5iK9q?=
 =?us-ascii?Q?VZSLGomvA41cOMNXi5rVcl+dLWyIuMLDdrBvhCWUuJJVSyCWE4Sn8W9OXVDW?=
 =?us-ascii?Q?+sb8WZe5T8CSlMJtJ5SAqGHkUtSan4G6V43IU+fAyAk/dqbZpuPiqX7bMOcx?=
 =?us-ascii?Q?gDy4/hel0C6o80vKJeSbJls1OH5zxfoowF0ry+xup6S8BSjm9t7/Dw0i8fZR?=
 =?us-ascii?Q?DjDekbGl1pb0r/E/AQvAPf/K2k0gR81Xc8M5XeRPbPNMRojK7lAtKrG5WQEA?=
 =?us-ascii?Q?G7T7r6rK2wulslbd0dSNVSmvg6yPZEcgSMfHFD1OgxBU6yH9wFr3K1SykUAD?=
 =?us-ascii?Q?W8cBlKv214vK/kas1E6veq2TZ2qEnfTcMerTNYxXI1GOqLCs4w8ncDRBazvZ?=
 =?us-ascii?Q?GPzdJGxT/ORuvxuwB2n5yWhfXPHzo+alty6y/KbIrUi4ZMolbMJl4xD88vXr?=
 =?us-ascii?Q?nqbJ/i1WTxSoId+kVRkW1M1CClZoHAmHS0Cnoogd1pmopwW5Z+5zUkDyfeX6?=
 =?us-ascii?Q?PEUXEptlaKHQgVq6DrBymSEw?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f97ce253-bd06-47fd-3246-08d8dda59142
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:05.0411 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oQjyGOMBF4qnKnQAVcjVRyfTT+iQyTgJJGMZJ9RdQmZEIK+NEFLQCTSRvnoT3mpi+NNkBgcqS8nB7yYzYSUpCQ==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:45 -0000

From: Chris Coulson <chris.coulson@canonical.com>

Introduce a common function epilogue used for cleaning up on all
return paths, which will simplify additional error handling to be
introduced in a subsequent commit.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/parser.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
index 572c67089..e010eaa1f 100644
--- a/grub-core/kern/parser.c
+++ b/grub-core/kern/parser.c
@@ -221,19 +221,13 @@ grub_parser_split_cmdline (const char *cmdline,
 
 	  if (process_char (*rp, buffer, &bp, varname, &vp, state, argc,
 			    &newstate) != GRUB_ERR_NONE)
-	    {
-	      if (rd != cmdline)
-		grub_free (rd);
-	      return grub_errno;
-	    }
+	    goto fail;
+
 	  state = newstate;
 	}
     }
   while (state != GRUB_PARSER_STATE_TEXT && !check_varstate (state));
 
-  if (rd != cmdline)
-    grub_free (rd);
-
   /* A special case for when the last character was part of a
      variable.  */
   add_var (varname, &bp, &vp, state, GRUB_PARSER_STATE_TEXT);
@@ -243,20 +237,20 @@ grub_parser_split_cmdline (const char *cmdline,
 
   /* If there are no args, then we're done. */
   if (!*argc)
-    return 0;
+    {
+      grub_errno = GRUB_ERR_NONE;
+      goto out;
+    }
 
   /* Reserve memory for the return values.  */
   args = grub_malloc (bp - buffer);
   if (!args)
-    return grub_errno;
+    goto fail;
   grub_memcpy (args, buffer, bp - buffer);
 
   *argv = grub_calloc (*argc + 1, sizeof (char *));
   if (!*argv)
-    {
-      grub_free (args);
-      return grub_errno;
-    }
+    goto fail;
 
   /* The arguments are separated with 0's, setup argv so it points to
      the right values.  */
@@ -269,7 +263,18 @@ grub_parser_split_cmdline (const char *cmdline,
       bp++;
     }
 
-  return 0;
+  grub_errno = GRUB_ERR_NONE;
+
+ out:
+  if (rd != cmdline)
+    grub_free (rd);
+
+  return grub_errno;
+
+ fail:
+  grub_free (*argv);
+  grub_free (args);
+  goto out;
 }
 
 /* Helper for grub_parser_execute.  */
-- 
2.11.0


