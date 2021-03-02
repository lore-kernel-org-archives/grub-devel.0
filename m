Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Of-0006D2-JD
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34272)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oa-00064a-BY
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:20 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57118)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000Em-1w
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:20 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxaKM180630
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=R+nXAfeaJ0Dh0G+YalBP96D1lXgM1sqXZled3bM/rtw=;
 b=ECvCzA9iFI9N1wfMUDKDhv5ImWGWg+fX0SzJQNArLlp1vF1nPJGObJJRlCLJi1/NrLsP
 4nHmy2QUySS5FiYGgAit5BiNGN0VOLYqB/x4OsJlhbEhRvCOMMvI47X7XZ9dwj8BRHiU
 amQQEnIiBFT5U3JJvc97yfjp1qQxPU5x/+i2L3+z3j0JqoK1h+Mr1gJavoaqS03oWW/D
 SeZF24RGM81nM//ubSUVmsrslbubGKN8DAPXU7lAvaPX3S2YRdVvi8Cz4YxCSHr2VQfs
 6YEKJiKCNb9+ITuUIAd0U/BWYOfx2Iuq6/Ropdjjq6+Z+RRXYTkSnuZywdg04pK4zCay Kw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21sb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:04 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRg067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:04 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Ph9Q0nkIgxbrRMtB6IMXqUyV9OWNfLx6nwRyQgIk3vCAxGkVlnlEzSiqfyQso3fLT6XwDfQxIusoNLJchxK3rXfYNSw49XmReVq8BizPwLpabqN/QJDBtdP5YZjlZKw37JXitM4+pWWKujyYKN2td31q1gtK/9wQAGQKm2DAFPGsNPUHk5rxcsxCZlHP1ALRO2VxG9IEtXFRSiRVaxPoUlsWubwdT3gu6lt3DbdPNMCLOCo35mPWQbHwTMzaogQz7+4hXFzrn0fZWAJpdS6woh13xviZrUX9fqKibuFWkRALNk1K9Vt13p02zMHDst4FLRF3wxgjvn4pyvbZzail7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+nXAfeaJ0Dh0G+YalBP96D1lXgM1sqXZled3bM/rtw=;
 b=Nn0JtmGYKJzI0bgFs1BXwuCj9g5cvBe2bf8B9OoAFZDoASHL9CaCWAGr9D/oEph0sGfcg0giCtUc2//6DOB7ngv94SxsCgl7YuOjE3d4DCOvUYVgjq7e+fSxSzVMJETb255uD5BT5blFNgFtGzbml679gK832MH8sbPma2BxDg1ZmKnHwFBTCy+wXJapauj8N2UG6KhhLa6u76JL9GcPv8aw4+/jibDrZMi19GATVKyME3t5iD5c3nS89DwNMITkQWTHGvC4vk8JPaOBUpcjblE8RuHw4F5/hNAm53C6hJzx/TXChUcu6hrX07HbN7z91yl3Izje/rRPw4kpTMN2dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+nXAfeaJ0Dh0G+YalBP96D1lXgM1sqXZled3bM/rtw=;
 b=WXx9TtQmdEKcp/btNKzoI/1SOQGZwXjlvrp87d+lO+8QKrqO0v3I6pOATnoHhDQ52dfbLVctyQEh3nPgxViJWnCOysYF1vQs5NmoXGkwWnpPW8xb5chGT1ddizJ46Y2Ll8WE05P7Ci1eoV5v165abYmQ66cSUjAmcU/BJaHLvdg=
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
Subject: [SECURITY PATCH 086/117] disk/lvm: Don't go beyond the end of the
 data we read from disk
Date: Tue,  2 Mar 2021 19:01:33 +0100
Message-Id: <20210302180204.23887-86-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:53 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f0206099-ab9e-4928-96d2-08d8dda58aed
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB50945C7238B245C1A5D8EC29E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5236;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: cAgtSM0u1dMM3niKGdGV0CyL/UE0qd8ScdEgIS1b6I0ZlDCJV2ylHoe89YdrcLXMzZ2djfvoc0Z1K+RwjzIILVBMSF292/+eLMP6Z/iP+8Gk5WKZRMQks5xvYutsJKHGUd70TgB1TsAODHPGRbdUBnns+dxflK+TzXYWU+rzuuXOwvaKIWHTsB/TrdMiCs6MP9waHohmtMlFQaiwUST8YTIQ3RAYgvBU3YJPjJh9LI+43/BAVHTq9moobsmEf9Xs+qJ1vc4a95ADRY7tjSW8gsjggOcgbXgdc48le7J7so4bFwgyG8XJeDV0XgKeZ3AhWxjola7P+SVMNwsNB/1m7sDb2lnE2sHEUqHUaLKrT1aHJjfWRxtRPDY1wE+rBadIfUhbK3CG/eflz1b1BmHwuQFEiwualjQeBYV4aIAme/q/ivv6fZUrWvG5Ro/mVUMYnndj0TyrXNzs2NMgVf7wrvdCbujU9rCrb79oitEXuwrHPrQPjW1asVjrJoT3NrebDxmzefBxrO3DAXf8ClkLMg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Tz/NO+QSU4aI9xAdC9yheZYj0NB2U/gh9qBSI4c4E/iqn109o20JMeTkUWec?=
 =?us-ascii?Q?R91J6IrUVZ0JCCFFN+sC3lWDQacdui9N5uch/TtwzyGZpFn8WqcQYKA01wi/?=
 =?us-ascii?Q?5wPUMDutlGRsaGj1O6gIZdmdnU5ZId7+CnfGhxu8Br/EuoOJQyHNcd3OBWLb?=
 =?us-ascii?Q?3Xcdpmi/uVkcKKqU+nXjFn//QS47WfBNZzYruBrkvMLyZqQXy2etzkBJ7N4M?=
 =?us-ascii?Q?m4/xwlvonzA2E/aGPkAkXnxwWB6JH0IbRX5y8oVSgsREApuApftFXIZSNdBd?=
 =?us-ascii?Q?BZvLIeiJA0j24IkKqk23Khv8c6v6011SYy55m46XvVlWpNF/hxZ8cLDeanNa?=
 =?us-ascii?Q?5MiSgSTciCRNO+NodPxKtlK/FDOdUsI9knrwZ6mx1npAh7MIgS0nR+qZ0yhz?=
 =?us-ascii?Q?YTSYHzevY7xGnqPfnQPe3NzN4RaAp30kzUTvqnqwdX53avecYdcqzLiebRYE?=
 =?us-ascii?Q?FuCTx7hv3W8qJxAyHUgBIuyBW8Vq1JvUk7FiOaXyr2q5qhOF5FZlsiPEoZtn?=
 =?us-ascii?Q?oqkSQIIrVwMFrQkS8wDm+AtBinZ8IVifvmlgwHE0y6UT6EW497rYpT+OaPLt?=
 =?us-ascii?Q?kg53plKGUCR0NxxFT2BrAv6o6IbTvxQoWGaVQuHIHMXyg20b4XrvQsWo7K1c?=
 =?us-ascii?Q?n1UR0OBazSzJRFeNa1mGs3X81LiG/mMQOvlvoDQ76o/hzor5HQkICvk0bMkm?=
 =?us-ascii?Q?TsJHePdPDbrAKXiuwtOEtnyqiNsyuwpfvWUXBJBbGC0147aRLvoipC0vXa4x?=
 =?us-ascii?Q?aPnpYEjeBtu0JEdfRLX5Xu8rogomWVDTkrnaYIb2Mg3v/iUBu99UPsziM+S3?=
 =?us-ascii?Q?AN9K4V7lLhzK28MxFJBqX1c3IThjbZw2LKMYzx4AU7m335zP+iU5QWD7q4r6?=
 =?us-ascii?Q?36UEWP0yVrBwusmv2OaeBnA1laXiA9ZcUGaR+QnCIzD2MvEWVNcueiJxJ+sV?=
 =?us-ascii?Q?1RqBjqPqL/6R5mzketq2a2BBvRN4vCHadksmEAjOzB1kXHC5wa528cBw8mlS?=
 =?us-ascii?Q?ylOgZ0k9WyBGPJW+w83qVlJz5iDF2z3Y5/VgEu1s4f760nRKsR2FEoz0ETLD?=
 =?us-ascii?Q?y4h60zOy7z0PassaHwMaAk2wdgKoPRZxY7NVRmh80VJzpCRAdQCoiFkhErPD?=
 =?us-ascii?Q?FbSGFfaEXE07LbcUjqHWJSK3tFokQlIR0Q3YD5VTFzyOeb4b9dxecZBp4CqE?=
 =?us-ascii?Q?zcnaeOpmevGIjjujRBnx9hcTMbY4QQqKl6j/uMW1LgWoYFbTJ8OFeRY6c2CL?=
 =?us-ascii?Q?DLQ/qzT6mBje4ENUSMAj18SEzHpGVSYOctFATIwC1+YDIQ7uY90X+DCIk5GQ?=
 =?us-ascii?Q?+wpR+aEP0FlDaW++30IG95Ws?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0206099-ab9e-4928-96d2-08d8dda58aed
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:54.5412 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wAvn+Sp7rzU4tUHQ7EO3spqwCjkiL9gwap9x/2i0OqM9gMnZz+CKf4xPEmOcA7bFIHw2uAGDnQNsGmfgEBFFNw==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:21 -0000

From: Daniel Axtens <dja@axtens.net>

We unconditionally trusted offset_xl from the LVM label header, even if
it told us that the PV header/disk locations were way off past the end
of the data we read from disk.

Require that the offset be sane, fixing an OOB read and crash.

Fixes: CID 314367, CID 314371

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 753545146..6988fe492 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -178,6 +178,20 @@ grub_lvm_detect (grub_disk_t disk,
       goto fail;
     }
 
+  /*
+   * We read a grub_lvm_pv_header and then 2 grub_lvm_disk_locns that
+   * immediately follow the PV header. Make sure we have space for both.
+   */
+  if (grub_le_to_cpu32 (lh->offset_xl) >=
+      GRUB_LVM_LABEL_SIZE - sizeof (struct grub_lvm_pv_header) -
+      2 * sizeof (struct grub_lvm_disk_locn))
+    {
+#ifdef GRUB_UTIL
+      grub_util_info ("LVM PV header/disk locations are beyond the end of the block");
+#endif
+      goto fail;
+    }
+
   pvh = (struct grub_lvm_pv_header *) (buf + grub_le_to_cpu32(lh->offset_xl));
 
   for (i = 0, j = 0; i < GRUB_LVM_ID_LEN; i++)
-- 
2.11.0


