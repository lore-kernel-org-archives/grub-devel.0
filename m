Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lo72w-0000at-Vt
	for mharc-grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36014)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lo72v-0000VL-2r
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:13 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:36476)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lo72s-0002TN-MT
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:12 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 151GBvCN120462;
 Tue, 1 Jun 2021 16:15:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Nuf0wokyZCJuxry7LHFOIiDvvYFqczU3ZcCiSsX/GXw=;
 b=Nnmepo8pnhjo5LCHveU0Gmx4mAZsHf/qkBkDdE9uEzI4rEkGhQM31+rXLDYt5zlXVJou
 1BX4jCEX34z/x+M95hqOu41rgSDx3WEhx33nyhG7gtkO9d8SAHJtTwciWyugGAxATNNG
 08nU9iVT0bOiUY7i2O8FhOmSI+OLaVshv2GIEqS0TPbDNz6uighmceIxd81W2srFcbL8
 c/DI8aFPuBw++zYtP5udSWgIojTJYaozNMKZ/fIMCWdPwVLvq1m7/MhUae1oC3AJgWTP
 KOtqwSN43N8UeNPaOyRmtPUJdv0WOymFbBcfZqauh4RUWagNQAOOJnV2vd04o6OL8wBm fw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 38ub4cp4vx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 01 Jun 2021 16:15:00 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 151GBska012065;
 Tue, 1 Jun 2021 16:14:59 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2049.outbound.protection.outlook.com [104.47.66.49])
 by userp3030.oracle.com with ESMTP id 38uaqwejs8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 01 Jun 2021 16:14:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AJ+/OTATE4+23uHPikpyjJzXMNuu/yLcfA/JQSJTbVv1P/CE98ZmO5AIBgjIvKeazKRQAFtRphMJE1TpImc3fCfZRcqqxsKS3PI5MA9eae1pSDASuJhs9CaBUIfb6wPtjgMP664rA10xSGlKEVuo5h8Okmf/7S6pgATtDzUmEv59Vsh5+FRzw/lnDFGMSepKySvPgayUQS/1hT7KTPrK1Qkpu5E2eQzdrbNMP+GbOxSH/AfA/ksuDa2SKntx6HR6H7uwEl/90XsWNWWEdmdSQ9qseYvbOv+chLPiRWVh9lgXVS5WJn5HV+csLlmXtc8KAb4HD5BqLtkjpxQ6yScjrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nuf0wokyZCJuxry7LHFOIiDvvYFqczU3ZcCiSsX/GXw=;
 b=UMon0xOsTB/7vj13Hub5nwM+anG2YZc/jT8rMW3MnCMgcoP5T872fHIDrmNl0G5KlfrDeJQsvg/nO5pfSdEIVwwsn6SeaEO2jUg1JOSHpT/kHn9vsnoX/gD1RvR9hPf0S68sTP+KFJy503nt6Qck79X7biXl+w9tfeSdnGDTJvadUiKzfzQ5pEyFUbvujgmhWkxPS/ZUW4hshJAOCd+0xXEbD4pfmcmfzdQ8T2JC2Ei9R5njDJSi/taIacow0UlTRfBYaO+uTxh0bIM74YaoFOnqAg6hvuyXt4lBDqKa2rm5+P5W0hsZ7aOH4V5HZYDOMasgsi541hksBDey67kGyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nuf0wokyZCJuxry7LHFOIiDvvYFqczU3ZcCiSsX/GXw=;
 b=pst37KJaVx0ZYkiYkZ+4olUpwyOT8xfEObA3ZI3BMcQnvbxFPVLHpHKGlRW7UPzGmGvvffmvpOOrNKr7ojJKSOdPuabmqE3r76IzJEoTVhudOY4yzmSrTKyPKS4HZ2HoNzIg2QdaVjkLf6kjobVmLI+DZPj3QoxXWwPJu1/Mzb8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3281.namprd10.prod.outlook.com
 (2603:10b6:408:ca::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4173.24; Tue, 1 Jun
 2021 16:14:55 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4173.030; Tue, 1 Jun 2021
 16:14:55 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com,
 steve@einval.com, xnox@ubuntu.com
Subject: [PATCH 2/2] SECURITY: Add SECURITY file
Date: Tue,  1 Jun 2021 18:13:59 +0200
Message-Id: <20210601161359.20991-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210601161359.20991-1-daniel.kiper@oracle.com>
References: <20210601161359.20991-1-daniel.kiper@oracle.com>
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
 15.20.4173.20 via Frontend Transport; Tue, 1 Jun 2021 16:14:51 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: aa398494-0336-4e02-2482-08d925186406
X-MS-TrafficTypeDiagnostic: BN8PR10MB3281:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB3281202F628D4F199C2FBAE2E33E9@BN8PR10MB3281.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: jXWaf2sVvVPnPNn2m6TdX9xpyD5ZURQ6ac25b6qRgOa/Kq+4sAdbiNOTZBGkr1Jl1IIVdaO8YbVKB6l4w8NB6MnDMCpIvqDWsbL1vXBBJTLAvHc0zNB326bIuTC+Kd2OkpRXwP3XSjPbS7djUgf4llUcaxZ46PL81RatlYo+Qdsm9earqycq/KRtH1u2DvLiILWDgxlhxrS6JN0Ln2/9sflcwFvuOpz1bbClGNheCSGakHv8ZLPtFx6ZvnaG08ZIeQ+8L4kxVOOt4ML/4GYur67YME3hNgrhZTwS7hjUEkSHOZkkoDP/sNYV1lrANsnt8ztCQxBLIjpfgjEyQFciT8ay8l3tr8xE8hX8MCwJG11moAnTPygZqdajtGW5hUq3FrcZtn8Rx6yy0+HarQBGz+CAvHf/lJyjrlp8tAnsJvtrbvJhQQwpkgy8nYiksrf/4XXN0srDyKJjznysACrUmkpwXKN3KH0AcA86tAvSzJu5pVK1yCBEm1NdSckJPTKeGCOXkcFaIP1gxcaArEhf4Eq8eQ0ABA8feg1I4/ndbYUe7MTv7ropvp4JeptBTPpj+ka8ncMWp1/R5i9RWDQlAIR3rjLOA2rucBrk6FZTkWncv0mginSFWxX0REbTvPOM5y/lxSZsLp87SrFsT8mnB/3Qf5G7nk3R6NDST3tvPdlOsI+TNQ/mAeJ/KoqzMPbHTn215MVfymVGyYcjWfpBrjBIrUb7vn+DazmVU7ZvjNqjtRSu96Zk1kDCPhwSrWQRtadqoYzI33qx8DUoJdD57Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(396003)(136003)(346002)(366004)(39860400002)(5660300002)(83380400001)(4326008)(44832011)(16526019)(66556008)(66476007)(86362001)(36756003)(8936002)(186003)(38100700002)(38350700002)(66946007)(15650500001)(2906002)(26005)(478600001)(6512007)(8676002)(6486002)(6506007)(2616005)(966005)(956004)(6916009)(1076003)(52116002)(316002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?XeLw8ZAxpHVKfsjKThtQRMTnHPWvCZXM/fKGq9ZxxtfjYWyvfcswV4eCWTRx?=
 =?us-ascii?Q?PxGqoe4ZV8yNViCbVqJV/QUbLBN6Ra2bSj/vASE9qfaiLwGPNftSk0RX3vHa?=
 =?us-ascii?Q?p8Nbr2/ZGJN9AroOV+VqL/pE9QeOoXQjWi4Dv96UnKXDhaVft9zMNvSJtSqp?=
 =?us-ascii?Q?NGbq0okIy4aIDTC2i4sSpJzJHfs6XEd0DFx2+9ibJF2XiHdqW07y23DF7xZ+?=
 =?us-ascii?Q?ZVvmsdaKehYhfhbTh/L4+5c+UbadpHRbPdVLyyrOIDKufeUcB+kbvadDTCzA?=
 =?us-ascii?Q?SkZn8pmB2h30+bHrxxwd+947zPyrMte3q4iHqgI5Su3affAA+jyygCTUVbI3?=
 =?us-ascii?Q?TECdeoXq3Y/G1M7dJmO1acdMyg38hfMtYSewO5O5rXfOc1v+a04tgawFkQIN?=
 =?us-ascii?Q?nLd31s3iIC43WnjRla5CC33J4yPCjjXa9a5Xvda6qQhFGE5eRjKESnxmPILY?=
 =?us-ascii?Q?jKp5eDuNbfRwV1QKfMJunvoW885fK79h3gIrs3ByUkY9k43YY2QLTGu9qwEY?=
 =?us-ascii?Q?8QlBtSRIwaUOo4lCVaFbRVjjcUlUI++RkH4HTQT+GMe6PF1tkfdj7qbPkz5Y?=
 =?us-ascii?Q?+IBbbBY1xA/N1QOqUqxun3F/ZtLroAA0j7SEg4SGTmAT1tfm/fH1dtlRK7ff?=
 =?us-ascii?Q?ublLFP/f2IXUX2DT5Gpmap8HY0O9I71NFtUtS5eydj6lxuruGPz2V6Qfg+N3?=
 =?us-ascii?Q?vV4nmbt7rJ6EVkyOxeTIr9SFddi79Rbrqb1DH6+y00feKEvk6TinJ3l9bpvV?=
 =?us-ascii?Q?QsUbNq6S+1DfHYLXoOoTT1wYtnNEJx9G84qi8VhbY+tJjhz39MJ8Zl48DZpf?=
 =?us-ascii?Q?3Fzz1nlB971FX4eoc1YQxZHy1oS02zb9rKrks3TewDzP5ud4jidoOQb3sTj0?=
 =?us-ascii?Q?3Z2p/pYAC1a7KF5EOuJO0jbkamUY89eofji6FgSmSiIzT7cT1A5oMpRD4F1k?=
 =?us-ascii?Q?lk5PcMP7uHrKTFXY1XJCRER26ewy6689CglGBlEdZmfs0GbpYYZ6oXZ6eJ5n?=
 =?us-ascii?Q?h+arOQ697oJ5ydj+PdEAHzOGIZuhf0UG/CBQLAFeEsXE7De+HjE80fNpqbQ0?=
 =?us-ascii?Q?bvFPYLK9y/Pgo/g4mbP8NHQekh/tJgmrdrq4vJpBEe4zmaUS4MGRdbtEQm8F?=
 =?us-ascii?Q?l4vcCy6SF1h6bFWBocJeKM2TjVym2TkFQmGQdG/4qHAGXn6xK829lXL4gTm7?=
 =?us-ascii?Q?CjY5k0XZKyUJJ0os8VfSZXTG17mcBQyyQp5SPrgOFH/IcFOOl+oi0NQN2eDD?=
 =?us-ascii?Q?IwlcxJUJURCHO+OMXFbKd5Mm3un3N7rJ63e+HYCurZTA/Okn7S8bi3uJyn1N?=
 =?us-ascii?Q?57P509BKEtS7OTG+8nT+erEB?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa398494-0336-4e02-2482-08d925186406
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jun 2021 16:14:55.4552 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZfHvOVDC+NDxr8pvqXfHkyCnGigj42YYaaZFWL1SfDsARmMvxsjrrpYiU8FTjn+kC8Hae4dzvqdWf+/2V15fhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3281
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10002
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0
 suspectscore=0 spamscore=0 adultscore=0 mlxscore=0 phishscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2106010110
X-Proofpoint-GUID: b6yhzhFRxJkq5e2OTIFlIRKzM97ghnYI
X-Proofpoint-ORIG-GUID: b6yhzhFRxJkq5e2OTIFlIRKzM97ghnYI
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10002
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 mlxscore=0
 mlxlogscore=999 malwarescore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106010110
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 01 Jun 2021 16:15:13 -0000

The SECURITY file describes the GRUB project security policy.

It is based on https://github.com/wireapp/wire/blob/master/SECURITY.md

Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 MAINTAINERS |  3 +++
 SECURITY    | 61 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 SECURITY

diff --git a/MAINTAINERS b/MAINTAINERS
index 41fdf5a04..3d5d1ae97 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8,6 +8,9 @@ Here is the list of current GRUB maintainers:
 
 The maintainers drive and overlook the GRUB development.
 
+If you found a security vulnerability in the GRUB please check the SECURITY file to
+get more information how to properly report this kind of bugs to the maintainers.
+
 The GRUB development happens on the grub-devel mailing list [1]. The latest
 GRUB source code is available at Savannah git repository [2].
 
diff --git a/SECURITY b/SECURITY
new file mode 100644
index 000000000..abe1a2fe4
--- /dev/null
+++ b/SECURITY
@@ -0,0 +1,61 @@
+Security Policy
+===============
+
+To report a vulnerability see "Reporting a Vulnerability" below.
+
+
+Security Incident Policy
+========================
+
+Security bug reports are treated with special attention and are handled
+differently from normal bugs. In particular, security sensitive bugs are not
+handled in public but in private. Information about the bug and access to it
+is restricted to people in the security bug group, the individual engineers
+that work on fixing it, and any other person who needs to be involved for
+organisational reasons. The process is handled by the security team, which
+decides on the people involved in order to fix the issue. It is also
+guaranteed that the person reporting the issue has visibility into the process
+of fixing it. Any security issue gets prioritized according to its security
+rating. The issue is opened up to the public in coordination with the release
+schedule and the reporter.
+
+
+Disclosure Policy
+=================
+
+Everyone involved in the handling of a security issue - including the reporter -
+is required to adhere to the following policy. Any information related to
+a security issue must be treated as confidential and only shared with trusted
+partners if necessary, for example to coordinate a release or manage exposure
+of clients to the issue. No information must be disclosed to the public before
+the embargo ends. The embargo time is agreed upon by all involved parties. It
+should be as short as possible without putting any users at risk.
+
+
+Supported Versions
+==================
+
+Only the most recent version of the GRUB is supported.
+
+While there's currently no bug bounty program we appreciate every report.
+
+
+Reporting a Vulnerability
+=========================
+
+The security report has to be encrypted with the PGP keys and send to ALL email
+addresses listed below. Every vulnerability report will be assessed within
+72 hours of receiving it. If the outcome of the assessment is that the report
+describes a security issue, the report will be transferred into an issue on the
+internal vulnerability project for further processing. The reporter is updated
+on each step of the process.
+
+* Contact: Daniel Kiper <daniel.kiper@oracle.com> and
+           Daniel Kiper <dkiper@net-space.pl>
+* PGP Key Fingerprint: BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
+
+* Contact: Alex Burmashev <alexander.burmashev@oracle.com>
+* PGP Key Fingerprint: 50A4 EC06 EF7E B84D 67E0  3BB6 2AE2 C87E 28EF 2E6E
+
+* Contact: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
+* PGP Key Fingerprint: E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
-- 
2.11.0


