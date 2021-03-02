Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Oc-00066z-8E
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34224)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OW-00060B-1z
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:16 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41554)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OK-0000EX-QM
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:14 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxCMt188138
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=OdSjKmL+ErDqhWE6iA5KFfNJT3Hz/8Hgmv0S6utx1Rc=;
 b=jVwi9nApWqQdt/1TO2rvpNbmZHil2VNTcl9HfunSkPdwW/CmFD9W1RTTVcr8M+gmqKBl
 lyOiPSqCLsJ2DRn6Tu5cgkc8nPXu2ChGEe1V+6j9wDBEsJtII2A79fQl82TvO3ZGaxwg
 ckIk70wdQAQ/ZDaTqRaLVnJdA5zBpDfCmeVWnUbCOSGYWQwNgEK8H8uY1a7DX0N39Y0r
 cC/2eMDHqcBT2NsfWExL5bexongAgcqihp+PsVQwEjFC1POiw2NH0u5WJKvAqWSNadP6
 VwYdrlSjdnAaO8q0YYnfqCnELpUX8Ns+KBAm7l8d4iSd+4JkpkdNznwo1N82wwGDtPx5 +g== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn0jxx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:02 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRc067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:02 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NNVXtyzb4b8sk+q1MEFo9kNSlaWQdD8gtogrG1nbzwlhfCxYcA43CaC3TnHbWZ9LwfDvis7O+aRurZKQh0JIsFEMu22SKBE4+oFd9OcbB3LgU1yy8GcsXEsM9a3YyqDsS2QnpIxcDXU6p1+Xp32mpHb5GY0v02DW7tPkUjKF+oi/CDDYg+HxTCkan2RnzIjuJZX/LcdtqE9YDybdl1QPzl8QAxMbRAXBnOrBiP+ePO9b8yeEI9f4vbQkmqSm3JxuzP/Tbp7FRi1uV3TMBu7q3flU2ianW9Fg9txFP369nTvkX1YX36751PH0wwyJn7KQMJLaVPqmCzjo6a3yvD3zMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OdSjKmL+ErDqhWE6iA5KFfNJT3Hz/8Hgmv0S6utx1Rc=;
 b=g8qjWepUlH8gIgETbuc2/EC74jEwqofWpx2oSWc4x1zCSb+VsdXb0r/vpKGyzmawZzoXK2++HmX72vHD07W2mRQtSipC4bYLtlnm80qZHVMITAQfR9thAGXNibXjYn8kYtvIYg3VKmW7HF5B8o9D7mCBZanrAg9qbVynAWpzBqG53Y72cwaHBhnYY3m/AkqA5/eW/548P5BZ1ucSAG+8xE8puoFuvpBxCNyIfVv8cQ3WMfaan6XQjgKVbONv0vAmsge2K8aXpq6BntDzVRkPmpUZ1rAGkP7tP+yf8/LRwDx3qgHqZBt6MQ0sAu3q5h9MVASPyUGdHyZdwhEYA3hQzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OdSjKmL+ErDqhWE6iA5KFfNJT3Hz/8Hgmv0S6utx1Rc=;
 b=LA6AtMX9xLdGa0wNT0DGR7Ct4BbnRzucjet/menvneAQksQEHxl2BtT30M5V5NzPJN0aXTnif4JbZcdoW+ePzYwEe4NT9lJfcQ2ZI0AixP9ZJNMhOMrqkIxT7ixpzL3MjB66Gdf/8Td2kqy/wEqPG3r+VvGxqQxXX/1xXENKT9I=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:04:59 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:59 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 083/117] io/gzio: Add init_dynamic_block() clean up
 if unpacking codes fails
Date: Tue,  2 Mar 2021 19:01:30 +0100
Message-Id: <20210302180204.23887-83-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:51 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 99a76eb8-74da-4453-1bfc-08d8dda5895f
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB50941C834022F820DD5FFC51E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6430;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Q8MWCBVAvj4xpjK1miSqtkYwiE6wVS6iVVFSdfoVCy70g7TMHvzLWmZK1OM89XGAeYh68hnygyM1pDy2+IsRU9sLf9vKZB4wfcWd7JBWyR5VhjWTF3AKbTKmKB6H7vCHFAYbOVOsF1ckPI41Z41uWLX1cgRut7N3YHqE007nGt3o9leLFHaRytxyWrWwo0qsPcbvsQQNvA6Xd6mlRDeVhwQPR85915OH+4FR50lalJWunzQzpZubRHlaZTE58DUVPG8+uxyoecKwQP21Hq+HjVgv7t7UxtgXnZ8bfYEC9DnFdu3NSH2ufNx5oQ1rXjBzzOckQhwGS6+fXltmnMomWjKqW94bNX9xKxOk/XadYOyZgW8I+a4ALHoZo+D8pdOAeTXJzBhreA580MCyDhHqt8tZo5a6G16FA7THdp9tUdDnVaJg50kYMkPzoCswInF+WtLGcWBU7y2SpK2VwJfi9kY0uJLA1aKuSbyuK1I42R7qpYdF/6KfwLCcelfxWd/fOLHUGAUaaEg9Rx0pVc55UQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?kQw+d2UOCzWKvYfWhZlaAQKOp9v8bjJz+foACXLLWaxof3WUyaRjoUxcga+F?=
 =?us-ascii?Q?IehNbc0n6rpfJtM3769Krf48qPZLJsxE4Y/V7/ydhPCT4e1vSxJ0M+r/Ciuw?=
 =?us-ascii?Q?R++Q79VBjGuJLb84giYkbPHxGkLtmT+Fz2XRHd0Bs8NDTEICo4VvIzGhJmHA?=
 =?us-ascii?Q?/ktSc44DU5ZToxatXAVyoFYCRA4wraS8jpnPpBNls8Zvjwo5s/73RKGCrrQw?=
 =?us-ascii?Q?Eeo7UFhTEGzki27cihwTwtEasoG85PkYcTIz635/oXhQUsdN3NJxZLb+LcZF?=
 =?us-ascii?Q?zjmoGQxi0QbL7sy1SYWec1pGsIFfDc1x9CPSc8KkkPEi31lbgzx//hCAyT5K?=
 =?us-ascii?Q?7LxkHv5lfh+WO2cZnNBWGcYRI/vQg3l87cV/vdVU94Z5sJtL9dFeKwvGqm3G?=
 =?us-ascii?Q?fq1vclNzE0e0lPL4pT77JKWEQ4V0sM5yikjOI6W5SYkxZU6rvDzCMz7lAxL/?=
 =?us-ascii?Q?ApOz6FAhDBWcy1enTpQi8oZ+UEvuNvznaFm0eVVr+CvUsXm7ZNPZaADUpCvV?=
 =?us-ascii?Q?FYxOBIadOsH4gudYcdWwg86fSSu5Y12wqvPfGYadxKol3vUD0BDtmKI6AqIa?=
 =?us-ascii?Q?I1lbCWUZFq3M8L5yzScIOjuXMdwnC9XjX6nRL1ltE+nREeCh7kgMc/KpPViX?=
 =?us-ascii?Q?eeNcJ2n+FMSBUtwnISxWI6f4frZvG/uFylZ3UF9X1zwE4oZ73Cm1KEWzoybR?=
 =?us-ascii?Q?makgaazhUDBZR5nZFnLM2XWgar8LXhlm6Qat9QRWnFJ9Mz02y8Ds2E3vWBGV?=
 =?us-ascii?Q?ZG5K5Yg4y0DMpNXAF1EwO9ZRERGCbnoD2zLCgaFYef7tkwg4Lk64rjNgTAXe?=
 =?us-ascii?Q?aBcbtsAafuEQyIHEpNLnbzHn8odbXv3BQXUrtOP/F0MaufIAFqDbzWV4WXD3?=
 =?us-ascii?Q?JMNvSdBmmxZg/BSMmVRm9GiGxA5d6yGmMGTMFbIDnIS5UM0f/g3DYADMvt+Y?=
 =?us-ascii?Q?p4lKNkw7xiNb1++PglENXSa/jfIbEFIj41b5+pSCJ+AqdRMJhsPTP4tmWJDD?=
 =?us-ascii?Q?2HuFL6wKkUaQDLFuhxbis450NT4XgryACmduWhdOUxL016MPgLrcovBTQwFr?=
 =?us-ascii?Q?b1BoHJSnDwURQQW315lnDJzwtru41ncOgSdo5EMNRg0KflL2NawAoTj5aZVo?=
 =?us-ascii?Q?Na4JrcgpXy57kgInBaceZifZP6ji3Kg9QiCiL8LZAcEmivXznMuB4AQCB4X3?=
 =?us-ascii?Q?ASPOHw2XyebXFratZLXSfavjVo9oOQAKStSmJ4QVIKrcSzeyyQdpnomu6ftT?=
 =?us-ascii?Q?pP9MS/WLcTSLgsS/xxFdIUlsuQxe8pEqcLOtTlf+2QgkYYPYMlptJDPcDgvN?=
 =?us-ascii?Q?VkN7RZPv3COH0y0RPyc9E38n?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99a76eb8-74da-4453-1bfc-08d8dda5895f
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:51.8798 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G/hAwPcDXf12ynKUufSgT2lW8OIotGYnVf435G4xLFf5bjQ+StGbNEE9Bab3T52MAwsCl5qmCcMmjMIsHILCDw==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:16 -0000

From: Daniel Axtens <dja@axtens.net>

init_dynamic_block() didn't clean up gzio->tl and td in some error
paths. This left td pointing to part of tl. Then in grub_gzio_close(),
when tl was freed the storage for td would also be freed. The code then
attempts to free td explicitly, performing a UAF and then a double free.

Explicitly clean up tl and td in the error paths.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/io/gzio.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 4a8eaeae2..4236f0fd4 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -953,7 +953,7 @@ init_dynamic_block (grub_gzio_t gzio)
 	  if ((unsigned) i + j > n)
 	    {
 	      grub_error (GRUB_ERR_BAD_COMPRESSED_DATA, "too many codes found");
-	      return;
+	      goto fail;
 	    }
 	  while (j--)
 	    ll[i++] = l;
@@ -966,7 +966,7 @@ init_dynamic_block (grub_gzio_t gzio)
 	  if ((unsigned) i + j > n)
 	    {
 	      grub_error (GRUB_ERR_BAD_COMPRESSED_DATA, "too many codes found");
-	      return;
+	      goto fail;
 	    }
 	  while (j--)
 	    ll[i++] = 0;
@@ -981,7 +981,7 @@ init_dynamic_block (grub_gzio_t gzio)
 	  if ((unsigned) i + j > n)
 	    {
 	      grub_error (GRUB_ERR_BAD_COMPRESSED_DATA, "too many codes found");
-	      return;
+	      goto fail;
 	    }
 	  while (j--)
 	    ll[i++] = 0;
@@ -1019,6 +1019,12 @@ init_dynamic_block (grub_gzio_t gzio)
   /* indicate we're now working on a block */
   gzio->code_state = 0;
   gzio->block_len++;
+  return;
+
+ fail:
+  huft_free (gzio->tl);
+  gzio->td = NULL;
+  gzio->tl = NULL;
 }
 
 
-- 
2.11.0


