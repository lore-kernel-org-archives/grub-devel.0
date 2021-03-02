Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PG-0006qU-Ni
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34744)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P8-0006h9-Et
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:55 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57558)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P2-0000Kr-9z
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:54 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxaa1180629
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=GysyelTVsII5MZXnf6UnMMqExMwfRoFVZiiVUNOqMZE=;
 b=akZYqZhfq8WubE6p82tk8OZDU86ajqLBsOGmUu1grmcIS/7QxymB6T/1JzYRqZ4hsGxH
 BsRUC16KaAIhsp/GLf9Wdd9XojrfngwxHr7j9+v2+/TMvgkEfB81q1ixtGX0DbhbglxW
 e8tsMFkE3WlfxFcOZ1SWfLPtpCTCumhUk80wY8sWWE2GrfzTiRI03ChEiluP370jS8Kf
 QNVboVZ8c4/NmikhZt0yxnfGev/VwH9claMChgqKbbK0cuKHD4w0HowHkQ8wpRAQXye9
 6jkcCZaf3ZeDBVU8asibkpdaDHyGB3j9R26qMOhNEGfFLxkSgmkgt4q+o6LNjymPE6Kw Ew== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21uu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:43 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zii067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:43 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-7
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PZD2+QgB6WWePStkGH8NwPM9PgWea0rhQrsDgwMRgpRNuXQyw7JamykciZ433Szo1EcYlQkeYKIXRyPsBPZWS4iMIjEfKoI0Iovj+7dtTmQsIMxrWYOQCTrhZ1L4YxU9PnOn72S3XmKrRvynPiRTG95URjzyC64dl1pYUhElIOiGE81AF8AKvDGzRNnH0lUu/pd2zMgdeKIeqRbMSDsellck2kpjTiH0PsKyZ0sQ8GflbpuNT/nO4soS6J/Zw5p0YlimMOud2zgMsOaAMMIzLE4YpN1gRWkYarw9BS6S5zblJ+FKoi/S33zYVBoiwhVY1CvcFI5Cb30J6ZGpQT9ygg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GysyelTVsII5MZXnf6UnMMqExMwfRoFVZiiVUNOqMZE=;
 b=f0qHJvwAuAOxWS6DWq1IM6HIR5v7XQXM7xFmGb0SR5E3pJ3ltC3AOmgEjiEsYIqx76j1yDYzvBaknrL5+zjia4IDC4D7fFN4iJqAKcmM/Fub68uZDH6H75dMrIB99fIY6JbzxhF7A8U6jA7Z97pVEdEU+N1alMvQ2BP99U+0NyisR2TujukEdVL/aX9/s4E6uZn90Jumsp8TqXtTEHjc7EW90VLNylKLVUgRLPGv24bdH9atP03nXEmxBYIYi/JitXPrGU3iNkVG4ODH89mSy5KrrfssYnmj+0lFqNuzxRv5c95CK0k3cVRTDvJZGYgB0eKgoOWVgYnz9ygRqjhosg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GysyelTVsII5MZXnf6UnMMqExMwfRoFVZiiVUNOqMZE=;
 b=hKZrsvw3t/EOrUHNH+c/ZILF9jkWrydcTHIXztkYzsWDl6rE79a/BCyTZ0TOs9RCb6O4ql1Eo8L1VtSFv2fhwJCNggN1SYkV6Z90qtE6BMTQGhiq+pKRKNG++F3BlqWC1GwKTg2+OJZXclXTRzHlY2HFHPZqQ1tP0CpLrNBj1UI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:40 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:40 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 107/117] util/mkimage: Improve data_size value
 calculation
Date: Tue,  2 Mar 2021 19:01:54 +0100
Message-Id: <20210302180204.23887-107-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:11 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b738e81a-d1cb-4b38-69f3-08d8dda595b8
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB488734A6B9563645AF488AA0E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2887;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: TPGnWTWCNIu0NTJoX2QzgLu6PsmBEE39ZhmnzgTL50xhNLpizE5Sa8Chzpckoo6Ft813rjezXclavSl+2ap+TvowmpSiTPAK/hr+jtbUdbSyHYqhMdIMpbizQAW51hyldjvYLzTEaZc/qQ5dfPGghXom+KH1Z/XyrPOkCKPRc6uDYyAe4xy8PYtGH+jsoSDuFh9esR4NTSnQfMXD23RlBCSm2j9R/dUr1PFmHFC272gkbyzYqHV3Kq4G0e1svVu37r6iOOwEpAn1cqFe1m+/KrQIUibEQcMwzPAbFOWBYEs7ws05uNceT6U63ant38TcnDQuLHR/kojNgiUQHALW9X73o4Bqdmfp+sM+hfWkhSlPzfnnjZ+W84YX8rS09PknLGgQMuXHZyj6ZadSvQ/zx9tsN/7NAj6DlkmMOvZfXcK05ge7CydSi5136kDsOZ5qC6HN86tPBixbmtojxC6kp2E/VwOEr6ZDgHY9OpKPrq4zLMCaYFwswLNzoCy+TrQulz8M1L6h7APucmU3AAl9Jg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(45080400002)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?e9jBHz4CbreGtfpI99RKTP4e9nP/tiB8Ioas608/y54eqgqOdgIwoptmVYUV?=
 =?us-ascii?Q?pgwZGsfHPHuo47cnjjtrFrjsYGFQG8fptP/UzsqArmldxj7nEFX2/5IiAHJI?=
 =?us-ascii?Q?IkXq38KFDPxXkEkIE3DpPWZtglL4L1BozXnsNK7/i70eq3u9wve9IEEzGgI7?=
 =?us-ascii?Q?X+XZ+w6nPm3PqC77S2W/p2BcWUfDU4hwn9bSF3zwuB3cXhqoyA+uaGmJUuDV?=
 =?us-ascii?Q?gSVk5Pcv6/3PmLdwZKYYxH5EW6hpUZQH0jpl2GulIWHjJ+QSyLT/P8rKbXWx?=
 =?us-ascii?Q?8ejBnXx935MeHQNiDrSFchmDOAt9sIlGCdRWUufg/wLD37pGCW6CM58STYU+?=
 =?us-ascii?Q?RT68RYhvXjEIhqgnEygq9CBl1LuRdKG7LUvo5MSyhkETB6gz7wK625lsCBwe?=
 =?us-ascii?Q?s3EJWRMdV3bN20kIK6x62VCuOGHuS5s/Zly483jJ/lWG60HNmsE4j6+ymh0c?=
 =?us-ascii?Q?lNBMS32gsNRSUVO7dAm29EDG7l10cwW0zS7WikCR5TECOHz65v5nZaMPqWi8?=
 =?us-ascii?Q?oyx9oRWhuBWbKD35YsSBBVttRBeabfuVndQ6I3hZ0E4ZYJfPzOJ/JFO6kIoX?=
 =?us-ascii?Q?WLSHVsdWzDZEbkis7U/o3uhYzDREDEIT4X+GzK/Jnx3usYTsF5TCG2CRnbkG?=
 =?us-ascii?Q?oVRyPjOPgwJZCq6SJG5yC8IA9mqhXZsewr5o0TKWREGEcAlCN27y3Jx6Vi12?=
 =?us-ascii?Q?J8ALlaBuNBvWsIO37KmHQoAwnOO/FUnfKvJF7OVQz5y2u+zjMathQmEot86O?=
 =?us-ascii?Q?Stofn5S0VtuXzq7vRthlsfLckKl0p13y7ZFdGoorx5wS9txQG1MeUlsi38Gn?=
 =?us-ascii?Q?FNt9v2PvfzAGp7908a83vc5/lhIMjEetWvFlRMMgKrUSIzDPC4afvQxtcHZ4?=
 =?us-ascii?Q?C5HFPjoq2iXsiowuQLYodKva745Q6eXMzYmw/jw3ZF1cTabmWCx6jXrDmPqm?=
 =?us-ascii?Q?vn8283WjmeuUQ3F+9nmfYXN6NsFJRhdwQIsf5GqFbUqjIjgg3WsE0/0x+Sdp?=
 =?us-ascii?Q?kEzunuTNL8HwcVtYkM8dq8gcaC5CMUJe78MwLvuFWH83lxGaP+2wKYpA66Go?=
 =?us-ascii?Q?NUM75AnX1OnfUni03tiAlCwrEo27fjtnIoPV8Ds54PKrafNK9UtuzNetzGF9?=
 =?us-ascii?Q?NGMzSIm+cABJGWIbr6LN3BmoPqiq28Pu42qmiBJV2XB7AXbBldXmcrKTFIMV?=
 =?us-ascii?Q?iBTa2h38rq3+4HN7GQoTKjJDq9kVrDCm1d70HMt7IZ0/avngr6sfhfqbPPqE?=
 =?us-ascii?Q?T6aLuD+VrHtOkK+2oJ6sQENtiKytyXZAUEog5f5FPnXIM9fgCfd69W8PvGdr?=
 =?us-ascii?Q?5l599Uu7J9kExcA+jJsJpLni?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b738e81a-d1cb-4b38-69f3-08d8dda595b8
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:12.5337 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U3nFBYotsxJ5orS4O5jFiXJiQDZikMHxzEuGQDJOUAmP17SLfYoecWhTdezRiEVZshNQiuVPEoWa2Q2jVKvkag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:56 -0000

From: Peter Jones <pjones@redhat.com>

According to "Microsoft Portable Executable and Common Object File Format
Specification", the Optional Header SizeOfInitializedData field contains:

  Size of the initialized data section, or the sum of all such sections if
  there are multiple data sections.

Make this explicit by adding the GRUB kernel data size to the sum of all
the modules sizes. The ALIGN_UP() is not required by the PE spec but do
it to avoid alignment issues.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/mkimage.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index deaef5666..853a52179 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -1260,6 +1260,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	void *pe_img;
 	grub_uint8_t *header;
 	void *sections;
+	size_t scn_size;
 	size_t pe_size;
 	struct grub_pe32_coff_header *c;
 	struct grub_pe32_section_table *text_section, *data_section;
@@ -1362,7 +1363,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 						| GRUB_PE32_SCN_MEM_EXECUTE
 						| GRUB_PE32_SCN_MEM_READ);
 
-	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (reloc_addr - layout.exec_size - header_size);
+	scn_size = ALIGN_UP (layout.kernel_size - layout.exec_size, GRUB_PE32_FILE_ALIGNMENT);
+	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (scn_size +
+							       ALIGN_UP (total_module_size,
+									 GRUB_PE32_FILE_ALIGNMENT));
 
 	data_section = text_section + 1;
 	strcpy (data_section->name, ".data");
-- 
2.11.0


