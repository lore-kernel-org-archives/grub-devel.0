Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lo72r-0000NO-Fs
	for mharc-grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35954)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lo72p-0000ML-G0
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:07 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:33814)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lo72n-0002OM-5l
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:06 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 151GBPP1058412;
 Tue, 1 Jun 2021 16:14:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2020-01-29; bh=IaW2BJ9/nLjIKcNO2q0rDKkXThADLVyDyE/cTH7XLz8=;
 b=biXUnrFhg3zEgGkiNhynltk4XnXdpUfrAu82QfAcnUs9+Qzcm1gVJQuF8s/b1DZvK+Sq
 vbJ03JYrwmjRtl213DMhHC404T4YNlaOv0x4oCZKufaB5GPuQFfTtR767ajTW/BjD2+J
 nZU09QeLbJ+VKzfBWr6YQ0966QnzYBlnNK9JO4SDKeMwsQSM2CTQPnKwyAjH0JyVGFUm
 BymUNMf0g1WdCZa+rKmDhcQLjOd8diUyXDlF4b6feRTbU/D6MaLj6vQNXoXs1znislCY
 6NTTYPl3+H3sJDQ4/gQ2Jz5a03VM5v/79gPDIvgBLEqEFb61r1EoBWVHIIbuT9Cj+Foi XA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2120.oracle.com with ESMTP id 38ue8pe298-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 01 Jun 2021 16:14:49 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 151GBGEX188448;
 Tue, 1 Jun 2021 16:14:48 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2171.outbound.protection.outlook.com [104.47.59.171])
 by aserp3020.oracle.com with ESMTP id 38ude9cawv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 01 Jun 2021 16:14:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RUbgZAw5l5WkmEqK1AC91UOf/JWuiiNV5jkVongMor7QGIK3sDHKB3HlDTwak60PhtoSEfzM7Kc+hANX5/pFTTAk4kST0QsAVEZF8usuAcpZl7Dn/RLWTppMkmkfK/C5g7n04mWYLJMuOLVZLniNLvVlqKEwZGeMdkNpVga8PJ5Zo7TWRG3HX6+g8h5VdPLK0XgeiPLrJniSbs4wGq7vJ9/5b8YWohg7/uTj0+OTFb5ccklZ6aIc91jdSvHYOPtd+Iwm/+09R9euBaWZHiCrj0BXD6h53ANj9YUa7Zt7G19915NXpff6ks4dVRNffdB/FYZapczg1m71Xov/YRfTfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IaW2BJ9/nLjIKcNO2q0rDKkXThADLVyDyE/cTH7XLz8=;
 b=FmVTn+N/plR7eOvhhU1+ZAa5wlwlxjH3T9MruNquS4RlEayO4iVHW+wwnslm8b25mShyIyeFD/dk+8X33gsmhE8ugclHpoPy+nuNWTsIj8BUp14JgQI0yPrVZLAb04xZEDP2B8OVT8J9hz0+XEB8TIGYNBLVY94D+bNrOWs9lpvOq7e6m8ua2VAs66JxZooZW7kQaqblOLwBYr8mXyZeYakz5bgCmoDnPiaXsndiYdG0UuyMCY5CCQ8l5FOloyg2VaFHSfcxiABNRTINgro1oMlWHzQQFWOkVI3rtK0VTR0TRbTgRNnjJmiTdhpAE66OdBZKbL0LF2Sz+tfqbtMcig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IaW2BJ9/nLjIKcNO2q0rDKkXThADLVyDyE/cTH7XLz8=;
 b=LzF3Jv1dWTsRcKFGxGOVZTSj/aW7u2UGE5eC3qLlh6a6cUat6Qkxh4keWzFRPTYj96Z+2nxyaHF9f+EXCq9c9ZjSt0n71Sp4DGgHtNOb2k18YE1LXUo8pe7H8nHy4N8YMdbHx1ipU73A8CpsOB6gH7dSFQkiDGzDM6jX52nhQy8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3361.namprd10.prod.outlook.com
 (2603:10b6:408:d1::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4173.22; Tue, 1 Jun
 2021 16:14:47 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4173.030; Tue, 1 Jun 2021
 16:14:46 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com,
 steve@einval.com, xnox@ubuntu.com
Subject: [PATCH 0/2] Add MAINTAINERS and SECURITY files
Date: Tue,  1 Jun 2021 18:13:57 +0200
Message-Id: <20210601161359.20991-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P191CA0070.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:7f::47) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P191CA0070.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:7f::47) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4173.20 via Frontend Transport; Tue, 1 Jun 2021 16:14:43 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: bfedfd20-2468-49b5-8f80-08d925185f6a
X-MS-TrafficTypeDiagnostic: BN8PR10MB3361:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB3361F21ED1C41D7D138976DCE33E9@BN8PR10MB3361.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4941;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: I4Zl7KDeha2pLk8SNruBRj9cd31KitpDsmrykbNWCmVSxg+BmIW+ewvbQ2Qiji5NLTShT8cJYv7Ievppg3yO34pmUYyMl+8VBIq4vk1Yjy4Eq79GtKg6DXIQo4LILxZMNCBTlEdYo+yY3AVRimNKR7hM+OouRNf0VJsR0do9aQ40XwOHPsO18uMVKqPidVQmSGPaz89gNJZ/p4GopgmuNDGkWNoBRIxXt5Utd5rNN0AJgY5G2EUiq0Uc63H2W0G0MFOcNvKt5qhvCem8ecqn68oIrtEjfsH3WG9//cl6hSUPdtQFv9h/dsKhlcMBqaRDxKsSbtZK6kHpNy+3d78MLIQPCB8Omz5055vkZGQ6Wwxatj5XPHamMj/ixELs1+PAd/6Mo5FmjC8mX0fbBjuCxZ+VFd3+8Nfp99zCgtQQHI+ofRyYX90IGIF03XRbgsQnEtMLH1ml0izDrbtgtJl7epFNPXeOJ5lxQyfrtaLaVS9TeANfsydvt64tVFNXJAwv/GtdcWyLs4QIMMB7gLfJxp0VCp6qSsGUQknVATRDRnYW7IpAMOfXjmezYHS7fvogbr9q7Xs3+PEa4RGQLaMgIyQIgvDf5runSeQUjOG52lX5cMUJ1OdBSGzvMM1jc1NDEPX1jwty7qZtXo+Qz+Kwbg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(346002)(136003)(366004)(376002)(39860400002)(2906002)(478600001)(38100700002)(38350700002)(52116002)(6506007)(5660300002)(16526019)(6486002)(15650500001)(6512007)(2616005)(44832011)(6666004)(4326008)(4744005)(6916009)(8676002)(36756003)(1076003)(316002)(8936002)(186003)(83380400001)(66556008)(66476007)(26005)(66946007)(956004)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?feMOVAAbynZvN86t3cAcPvCipyiNR6InuYQioJ57ToGMjZ7g2RecmaTfImME?=
 =?us-ascii?Q?UZbBfOlbIA8La1j24l10RbReFetkn8SdM5vpKl8Su5LKU1atPen7H9UEGimn?=
 =?us-ascii?Q?QeKTWwJEmXKF91dAOeRSrd9LNlH/V3LZRpZj5vpFtAlu9/SdYCGW2wUWZUQk?=
 =?us-ascii?Q?EAIFsuCDOhei9wH0JfUSXEEeRTnXxoyhtrmbAd/j4ZhGT95PGZ0+eYaUh1Ti?=
 =?us-ascii?Q?x9NjPNIAlLwCfnFW1Ry7a6Qbm2JEcUAAaZNc1Tt4A9MY04aYMwNPVLenzmhp?=
 =?us-ascii?Q?3ydjdcpHk0oAmzGBUs9eaAR7fInO5Sq5S8fdcBgZRtPLI3bf8zF0+D2/t0q+?=
 =?us-ascii?Q?PqzoN3p1JTqzf8sk31xgHxuuIOalRgXWPYvpTv8JNXLHKUpNdbVAnB+4ixIk?=
 =?us-ascii?Q?6J5HzKD7pOoD6lUXQjRsQxQ54ghT+9sS2m9xuUZRNdEoKaNan5h8QB4leNVZ?=
 =?us-ascii?Q?1NLt4kjke0fwgYX14mPBLOTeF7v9gWQ5Q92scbU8AXAjmZoKgPOA/1RmKFVE?=
 =?us-ascii?Q?DFdp0+RDfvr+aLYCfcEs7aOjVOmZWkXGFdY5GkOyJ+4fEc+KMwHll3rZREd4?=
 =?us-ascii?Q?0u7OZ2qFNa2bmkydWh8vyzVzJ4Tp8/evrB72axNHjAgl2rtwFH1JCZlQ0sTg?=
 =?us-ascii?Q?6wFb27+Ig/lFZry5pEDqmsejXongVp0PMY8O0CnNPv69FmX27oyb4UJMc40P?=
 =?us-ascii?Q?mgR2Fi0PhRL/d6P2PGbXJSxfcLhhNyokOoG7Kaz9+DIIY0HFNHBPAt16XLG3?=
 =?us-ascii?Q?/KSh7tS/JAsJbKHfOzW3kElyomqfhP2QjNqluFB8oPHZo9qtytkk9gdSDOBX?=
 =?us-ascii?Q?LvR3prHkK4N5M5tO21/E4vVEq7lLfduj/1co2Ix03SjLeAdpqjWZyJzwuyKJ?=
 =?us-ascii?Q?qk0Tvu27WABv0407obXnB9jbUqNEQ9IzZVcKvYu6QuwR9THNDQBOa4qbqsyc?=
 =?us-ascii?Q?/3ZxaaomFJZmOKRBLVYcZA+88zho1toFATpiR7q/2q03U0PK1Zx8ol+WBvF0?=
 =?us-ascii?Q?DESOlfUv9bLNgCmuA98RK+0W8j1V0RloI4SKe6k0NmOkENjSDh0RmPH6r7WU?=
 =?us-ascii?Q?4oBCE9jFmS0+GyNwVedQWzrWxhpKPAs25GieGFMebS3gi10OA+rIc30faUz9?=
 =?us-ascii?Q?Uqhwj/qLHDMss+vv6SUAFgjuDx7/TL32wg4dJ+AsdZ5xgqChMJPC3yQs7Fxn?=
 =?us-ascii?Q?aZBgVrxNONrDlnmK7S6tYbWrED10+KfQ5/MH347m6IZ47VYxv+qwK+KFKNoJ?=
 =?us-ascii?Q?QgLOIRZ9B1nYfwsMV54/VxfAfhISKs74+MLYMNFoLWY8sK4JptXMGF2o+PKr?=
 =?us-ascii?Q?1uvcx50/U9HWZrlfgeUcApPj?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfedfd20-2468-49b5-8f80-08d925185f6a
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jun 2021 16:14:46.4025 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p8EALNH4/kSg8aQgTObA/RVmk++pr97q/zcpch7W5JB8z/mK0wd/40rLGS11jCU09wmt5qO71XaGdGXfOPq1jw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3361
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10002
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 phishscore=0
 suspectscore=0 spamscore=0 mlxlogscore=542 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106010110
X-Proofpoint-GUID: YIPRfupIQyc5p2RFD8O2oLxLy67sh2CY
X-Proofpoint-ORIG-GUID: YIPRfupIQyc5p2RFD8O2oLxLy67sh2CY
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10002
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 impostorscore=0
 malwarescore=0 adultscore=0 suspectscore=0 lowpriorityscore=0 spamscore=0
 bulkscore=0 phishscore=0 priorityscore=1501 clxscore=1015 mlxlogscore=795
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106010110
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 01 Jun 2021 16:15:07 -0000

Hey,

I want to add MAINTAINERS and SECURITY files to the GRUB source code before
2.06 release. The former says basic things about the project including who
is who. The latter describes SECURITY process for the GRUB.

Daniel

 MAINTAINERS | 34 ++++++++++++++++++++++++++++++++++
 SECURITY    | 61 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 95 insertions(+)

Daniel Kiper (2):
      MAINTAINERS: Add MAINTAINERS file
      SECURITY: Add SECURITY file


