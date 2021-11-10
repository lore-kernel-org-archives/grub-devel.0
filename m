Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mkuXh-0003NV-MC
	for mharc-grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59318)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1mkuXg-0003N2-Jl
 for grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:00 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:8934)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1mkuXe-00082Q-4a
 for grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:00 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 1AAKRP4A014510
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=cn2iUoWuJdr+KM9LJV4wfzNH+0Tggqka40wxp6+zlPc=;
 b=M3qGPsIldoIcFrMlJi0GxWSTaZSbhr9vUiU84esp5HtIdZpWSD5TRPsm7veNSnQeyWcR
 s0VltOMRL5fO+QXF13wOX3UAyOO1ygmbHiVHGGsXD9IXEJI2u0qXygkt14m6OxjP1ZD7
 Ig1uArFGS4LVgtjRDCTMEG/yFUVfoqfStoZRwPydx2VrUOEDK6woLWkP3BDA57GPQEyk
 Z0EUmpRAGZ9xQAuKTWHS9S9tJvDR4ceiqxdfeg4qkJgH26xVuuVNrX/xy5pp+DFqQlJG
 hcSfzWqzK49TmUAGfh4r78lcCndfzXwIiF5Gm+yfhxdwMsBicE/pyF3G5v7LoWf3nxGE uA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3c87vxndu8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:55 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 1AAKe6jC063352
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:54 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam08lp2048.outbound.protection.outlook.com [104.47.74.48])
 by aserp3030.oracle.com with ESMTP id 3c5frg62pj-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HpnoBjU+FSoPS1ExOmiJntg+AjQMwffRuXx8aY0xb7CE0utoF+nxbopYx6mo31qAhKdlAunJXhPmOPZpUyid1MNxAmazWms2+27oBvrk0elye1I5AtVOr1onyheZ1GUTcY46+72a00NoypV3sR6xkkAhbodSBTkvqbDaC+ss4J1ZSJ5BBKM6MZGCW1QnGGflH0xhIA//dTrUriT4F6RKoE9vyBJcx5AJH5LgkuoXRAAHZklG8C15R8lkRr25g9/Jm02+NbwgVtBiSAPvRVik/viq1yRQO3ZfxOTQVAUByYDuUVo5u3ahOZBeyc3VJhckw2U1WWaCDfR/12pBFwwLVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cn2iUoWuJdr+KM9LJV4wfzNH+0Tggqka40wxp6+zlPc=;
 b=aefKuKRSgwy+4Q6piWFjApN0hKWkxuKcrmKlzUNZOA2rURfuilom06yKSTSZ8fgf2l88KmCWwn1jhUCtMucnsT4tedrmASO5M/+5hCWZvb0e1tBKj642pKwGkziVaXVVt/PolJbdlaE75GcsJmIA6rH00kN4pvc8vy9/Exnu4b833ZoBG1Ieyp4wDiwi8zr12H0ARJ3nNQSZWHAJ0hD9vnAH0vTrJdHVZjFOS1aEgTuPfZH0mQ+X9aOLD33JuCNykEDQPZ6yDHR0Ut1mD41hRb0WeHdzji6OOou7tgvUff0AOuN87mzqVnAZtDPxJQGgLWHd0C5YugQKbaMK5Lhx0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cn2iUoWuJdr+KM9LJV4wfzNH+0Tggqka40wxp6+zlPc=;
 b=C/vr/Kc7swZEIU/9yOP531fdgUIu9rbG+FBTTExAF2pbBMsbsUK4fMi11ehM8P39H2dvLZ1qzEEic8b6Y6b7WuSmbQc+RU/2xS/eUFR68WJSQWmP08MDsTvCFYeukweB8tRsGbcdE9dN7YwVPoBRHkd0VkOzRRAv2lMHLhgywfs=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from DM6PR10MB2986.namprd10.prod.outlook.com (2603:10b6:5:6b::26) by
 DM6PR10MB3851.namprd10.prod.outlook.com (2603:10b6:5:1fb::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4669.13; Wed, 10 Nov 2021 20:49:53 +0000
Received: from DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::4962:3775:18b3:ccc8]) by DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::4962:3775:18b3:ccc8%6]) with mapi id 15.20.4690.016; Wed, 10 Nov 2021
 20:49:53 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Subject: [PATCH 1/2] commands/probe: Fix resource leaks
Date: Wed, 10 Nov 2021 15:49:28 -0500
Message-Id: <1636577369-15390-2-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
In-Reply-To: <1636577369-15390-1-git-send-email-alec.r.brown@oracle.com>
References: <1636577369-15390-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: BL1PR13CA0014.namprd13.prod.outlook.com
 (2603:10b6:208:256::19) To DM6PR10MB2986.namprd10.prod.outlook.com
 (2603:10b6:5:6b::26)
MIME-Version: 1.0
Received: from localhost (73.100.89.41) by
 BL1PR13CA0014.namprd13.prod.outlook.com (2603:10b6:208:256::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4690.12 via Frontend
 Transport; Wed, 10 Nov 2021 20:49:53 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e4bfc780-a192-422d-0a6a-08d9a48ba574
X-MS-TrafficTypeDiagnostic: DM6PR10MB3851:
X-Microsoft-Antispam-PRVS: <DM6PR10MB385117C87B5E7F7A81D543CEBC939@DM6PR10MB3851.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:150;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: nFxJKeHOgTgHLx7gGKCkY3dcHKirmDr6YYQF3S+4j8xIAuzrjUIOlETJfv3UOtvSW//vi+Nehq48QBioKaw3eqdi59rL/QbuBjaiwhCGMCWv8j0GGBTYR6WMIeYB++bZWYcNdIcvRjpluMntjiZHrMUu09F7rfjgYsgbG0qniLsDztghLRRpAuJWjDsmoiTPS74thr7HiH+PIJl0P6RBX2pic0pVAMmvvjSFslALK91CbmfZAWXAaOoTu8HdrVRETtTdroz+H0U8mco+hGQQEKIWo5F+8oOLkMP89uFCEZ8cHUYXPMEBLadILt92hIEyvPCNsymawdf5MimSn2jIyxyeIVYzBbKMqrv/sAQUWLimp0QgpJkrc4nX1mAFhbmLwcsLS+ivDUiJIXdaqYCj327b6ptAsb6gSHVhLkUtUDDzPRGRyjoUH8SPvkPxYxajshpezI1xZIL2Ab7xWzRhug4wBeuaXbO6Gm6y0JoARVuw7qKw0bf7y3g0xm1aSjcuAedzEq9hsbsQ4n+HFtewoL6ljcxb5pjirMlzqadAhyloiEcxrqEuvVoEIv4bDN2AoV8DpUTVondcZA31ILaPc4uG6+Xf1luycR9OYXXNMBPKWAigqG7eGWMkkT1BM6yG0OOP1sh94ojgzT8R2A1yDQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2986.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(26005)(8676002)(186003)(2616005)(956004)(2906002)(86362001)(6666004)(508600001)(38100700002)(83380400001)(8936002)(316002)(36756003)(6916009)(66556008)(6496006)(66946007)(6486002)(66476007)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sJafKU5hmtYLlpX4ol9qTv54vP7NINYzT3rhJJWFpnt2H/piet9m7VAoo79C?=
 =?us-ascii?Q?wBa2di82DAcPIDEWNx7pdNufBLRr3eIA3+sbMxIt/gUsAZX674CVFLkWYX7L?=
 =?us-ascii?Q?LarZv6PESebfTSPR7ddMmGb0zmQi/l/fY0YfrKPe+O8Kd9tX35lRPffr9Xjq?=
 =?us-ascii?Q?kai+xqrBxYOHlqlPf803dLg5rRIUSbeO1xD+waqM+IEmujtzLaIbEd122azV?=
 =?us-ascii?Q?ehzf5DduoJHQ6/7xBMSDI42mlskRQRgdMHThV4ZVXy6sfZH21zLEWFPkUqqT?=
 =?us-ascii?Q?HkmA37nRNhHjYkz76XrubjDz8IUMVP7bdioi8chit6swcow8UF1bl4yzkc6E?=
 =?us-ascii?Q?/FKPS/jaUt7EiP551KWSqoXeUxSlv4VbJ5lvA/egD2Nd17Pi9za781LKJfJb?=
 =?us-ascii?Q?MkN5o4O4Ke91gPD6G0WRtmiikrAIAs9QkIs6OV5Cmb30HOL5iUoZjF919H5e?=
 =?us-ascii?Q?fB/4bWxH068bhz7/hIkvI+Cyxwylp7/tYFZEUMYPPc7nP6hV3Bg7LwUMZaAW?=
 =?us-ascii?Q?8HUu3jxyCz4NW744J6WPkeqUDCMpb2eJVivvr6JSQ23SyxDmgiNR0XqM2b/+?=
 =?us-ascii?Q?alBzjVXO1T51nG6SlBCHM2K3yY+T4KViQpshw8/2l49jbsM2JgqF8Ust4e+Q?=
 =?us-ascii?Q?xtava5s9hF9fTanMUDJ9HRD8rWBzcRftApr9GOZpryufb6AJ8wBVvv00CnJv?=
 =?us-ascii?Q?RCmPcBp54mm8ndYbBPIWnTXdHjZIS262y6MmmFwsJJt94YKNToJ3AqIUZokd?=
 =?us-ascii?Q?mRvY06h1n4b4nKIKU4TFWeqbBKXqW7POfToPZxcoX9Mf9MsOP7Q0DkL9fBBS?=
 =?us-ascii?Q?QvOzdYUJxGD3ewuTOV1zzo4jJNHS38K7ywzNOO1BeXhPiUC859TGRGjFjdgd?=
 =?us-ascii?Q?pmvmBWx/76YB4TQU8U59/Xsq8ptGUuPcxVPGwd7hRckP54IOXZkXZ1F+sbvt?=
 =?us-ascii?Q?oxHOm23FAA5Ot65R0PLTT22wbhWpr/JKrBzKQOVis6WveIXqFaN5RouhOG3t?=
 =?us-ascii?Q?J/4/EkEPfHsdzwZf24U5Ud1XKnjGF4/HeqgkwGoIt8kLu+g/vm0bZWFECQp2?=
 =?us-ascii?Q?E4IGrWk39UN42t4Uv/xbqnuC5Q1p6IxHOYdUCwRyztYgE615ys48/qrFWkmC?=
 =?us-ascii?Q?aTgDVX7qebIZTaBjPbzQki3pwtlIc2F2tQ+CWiEiFiY/REPUpaV+LeU2A+Si?=
 =?us-ascii?Q?y8YIYnhdFZaCtL8kde91dEm6+TBu/LXM000axW6ci9ARHobjjLmL4/WytVce?=
 =?us-ascii?Q?28Ck4lRaICMOJy7SMvyW83COJHSvfGMkwGIq4O2wuLMiJVNgEnbB9divzy+v?=
 =?us-ascii?Q?imuOmH+sB87kiC440a02EzPzFPDju46C6lyw81FJ+ynhqQlLItm+sypWIQSc?=
 =?us-ascii?Q?A3+DlEHRBMUPyBjeaQ7VbWFJBHmI+qBcuBDVjLDWLaIq/GS2cdeLPFHaFgBY?=
 =?us-ascii?Q?657rbTm3rfAN/BpDMwbGgmLOLRd707pqAum5kxTRUvwFq8jTSWS0BJyJoVSY?=
 =?us-ascii?Q?FaEduHtI7SDYMGeZfQdd3KCna687RoPsUHFjXBqMVvJEhxqB3ECsoY6nJRq/?=
 =?us-ascii?Q?SrZ+pA1UK6LnXrHiFb9YA8jgXcoZ1eXu+qeDRSh0l2ht/ZYR13eRlVkeCXDW?=
 =?us-ascii?Q?6I/BA9LXihy/xO+BP5ddjOk=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4bfc780-a192-422d-0a6a-08d9a48ba574
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2986.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Nov 2021 20:49:53.4060 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XSrbimOj5rXCCvcqO7zcx3sCJwlXkeMwa32LFdxrhFBSZG5NUJaII9jzQ5U+W0e/ohvGzo1pFB87US/A2ZVOaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB3851
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10164
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0
 suspectscore=0 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2110150000 definitions=main-2111100099
X-Proofpoint-ORIG-GUID: Pw6GIeCnIL8vw-RilUK8H6nb3_y0Sleh
X-Proofpoint-GUID: Pw6GIeCnIL8vw-RilUK8H6nb3_y0Sleh
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 10 Nov 2021 20:50:00 -0000

Commit 1fc860bb76bb (commands/probe: Fix a resource leak when probing disks),
missed other cases where grub_device_close() should be called before a return
statement is called. Also found that grub_disk_close() wasn't being called when
an error is being returned. To avoid conflict with grub_errno, grub_error_push()
should be called before either grub_device_close() or grub_disk_close() is
called and grub_error_pop() should be called before grub_errno is returned.

Fixes: 1fc860bb76bb (commands/probe: Fix a resource leak when probing disks)
Fixes: CID 292443

Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
---
 grub-core/commands/probe.c | 57 ++++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 14 deletions(-)

diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
index e53b61178..9a80ea54f 100644
--- a/grub-core/commands/probe.c
+++ b/grub-core/commands/probe.c
@@ -122,7 +122,13 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
 	      grub_gpt_part_guid_t *guid;
 
 	      if (grub_disk_read(disk, p->offset, p->index, sizeof(entry), &entry))
-		return grub_errno;
+		{
+		  grub_error_push ();
+		  grub_disk_close (disk);
+		  grub_device_close (dev);
+		  grub_error_pop ();
+		  return grub_errno;
+		}
 	      guid = &entry.guid;
 	      grub_snprintf (val, sizeof(val),
 			     "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
@@ -153,7 +159,12 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
     }
   fs = grub_fs_probe (dev);
   if (! fs)
-    return grub_errno;
+    {
+      grub_error_push ();
+      grub_device_close (dev);
+      grub_error_pop ();
+      return grub_errno;
+    }
   if (state[3].set)
     {
       if (state[0].set)
@@ -167,14 +178,23 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
     {
       char *uuid;
       if (! fs->fs_uuid)
-	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
-			   N_("%s does not support UUIDs"), fs->name);
+	{
+	  grub_device_close (dev);
+	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+			     N_("%s does not support UUIDs"), fs->name);
+	}
       err = fs->fs_uuid (dev, &uuid);
       if (err)
-	return err;
+	{
+	  grub_device_close (dev);
+	  return err;
+	}
       if (! uuid)
-	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
-			   N_("%s does not support UUIDs"), fs->name);
+	{
+	  grub_device_close (dev);
+	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+			     N_("%s does not support UUIDs"), fs->name);
+	}
 
       if (state[0].set)
 	grub_env_set (state[0].arg, uuid);
@@ -188,16 +208,25 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
     {
       char *label;
       if (! fs->fs_label)
-	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
-			   N_("filesystem `%s' does not support labels"),
-			   fs->name);
+	{
+	  grub_device_close (dev);
+	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+			     N_("filesystem `%s' does not support labels"),
+			     fs->name);
+	}
       err = fs->fs_label (dev, &label);
       if (err)
-	return err;
+	{
+	  grub_device_close (dev);
+	  return err;
+	}
       if (! label)
-	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
-			   N_("filesystem `%s' does not support labels"),
-			   fs->name);
+	{
+	  grub_device_close (dev);
+	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+			     N_("filesystem `%s' does not support labels"),
+			     fs->name);
+	}
 
       if (state[0].set)
 	grub_env_set (state[0].arg, label);
-- 
2.27.0


