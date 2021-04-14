Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWhle-00063g-BC
	for mharc-grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlZ-00060a-1s
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:21 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:38924)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlW-0007iJ-0F
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:20 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFXuDG082917;
 Wed, 14 Apr 2021 15:49:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2020-01-29; bh=iuJYWwiuDs62FZFQ3xHT24LNN+8GUorlntYsJM+sLQ4=;
 b=Y9Qwwk5KjutjOgRS0+shrZf00KQOTOiU6WCCAuMeby4hefu1AWuXcwfZGVXNY4QTufij
 Exi8RHBzDXkkaHJSSwMSZZjZC9QjbAlhxzJkqWKj8Yykik5MR+YXpEag+P+WDWjRAWBq
 kcLZ2/I5SY02flOoeGM20qDj7hgFKGEq+nQDmKXWYcvADtfIVfpvR5O1+qVcnc3XwJ6U
 HhT1ZHpm/yeh91e0h7bJEhX4TooqW7a7/i9sW9tz4cWKpMOdxjp/GKLDNZOTYblP3/cn
 6hSngU7OG1kaIPhfgkrB41DMNUlReTYiW+otoY6zGTHqk35P2RMM9/3JfHXToEWvw3J4 IA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 37u3erjxnk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:05 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFaZ26097496;
 Wed, 14 Apr 2021 15:49:04 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2168.outbound.protection.outlook.com [104.47.55.168])
 by aserp3030.oracle.com with ESMTP id 37unkr7xvm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aDvokqC17ERsCxdGMxjcISEOmH60jEbsk714QB2X9OZE8Pe2MGzjR0BXsBQskiC60yObavoP3XcJbA/4No/xJExFPcoTFlHMCZgWJ3vDV1YpVI6bY99IW98GK/ttdfpdrvzsE/D8tV3TABcopc4uV3vqEdzcIshEZVGcrWN4Z2UT9Ciwy57QXYKa2l0EMT81SHSNHVfS4NMa+imLg6/p8/Ie4MEksLYqDOWBJfkKvS4j0xYPbj8shflAwWTakLpDcf2xHzBp0iy32oyYoFB4r96yO6AqYWOuiOOEmbLK6JDK2NPhf5Bm9cAUNVrS/y9TG/0IpEDgHgEPES14oUg1Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iuJYWwiuDs62FZFQ3xHT24LNN+8GUorlntYsJM+sLQ4=;
 b=IHpoC6sNovXgaMN1v1CZ2igo8pvyr8J728n93UsEINSHQHsWHhzseg3W3hB9ZZq73NDLRuAtFvI1TJTLOAmvu7NVLWItSEAc/Oi+Ilr1YQFLu8G69BuqesJaUk+YZRMyNGpcmzGSmmW6LY9Xh33EUuDyQ1s4iTsA0Y8ZQbC2u5OtLcYvGEX17h0VUyyqWhIecozbVi1p4CPpRTR6+x57Kf6RrhvmuWfulKlIkGf9fHtPvqhAzGpZB/lJ1Rh2ALtw4BIUsKLajZshe4poKWwTeDTmwOB5JcvF87EhZ/qWP0u5ZS9+c47IHuE+CrkXQNHdjdChTntp4mtFnN+KlYQudw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iuJYWwiuDs62FZFQ3xHT24LNN+8GUorlntYsJM+sLQ4=;
 b=E2NsL0jn5nzCjAl5tGqiGBUp0+RywGxZGCfJXaI0Zg2nE5G3/4dUI5li5QkpGyvLg2hTSGcilLfrh3B9cqYr8BTx0e3YHSukFYi7+SBkhqIDNDFaeEMftlHrw6gDU286fswulYZaAPw1g3wmGQEXmUNcA6XELJTNBjTiOOvfuAE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5319.namprd10.prod.outlook.com
 (2603:10b6:408:129::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4020.18; Wed, 14 Apr
 2021 15:49:03 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4020.022; Wed, 14 Apr 2021
 15:49:03 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: javierm@redhat.com, phcoder@gmail.com
Subject: [PATCH 2.06 RELEASE 0/3] Various fixes nice to have in the GRUB 2.06
 release
Date: Wed, 14 Apr 2021 17:48:10 +0200
Message-Id: <20210414154813.11103-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0101.eurprd04.prod.outlook.com
 (2603:10a6:20b:31e::16) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0101.eurprd04.prod.outlook.com (2603:10a6:20b:31e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4042.16 via Frontend
 Transport; Wed, 14 Apr 2021 15:49:02 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: bde7c1b1-d1b0-4d93-a4c9-08d8ff5cd3c4
X-MS-TrafficTypeDiagnostic: BN0PR10MB5319:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB53193FAFA1308EE6B11BFE26E34E9@BN0PR10MB5319.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3173;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: TjFmlp0BRJfZEPVdVZxM+EC8rdMtypmLKhbGKwNBCRO9BoLU3Kl/k8jY7Lf6jV9Qx+x906315k9jRZN/9CjD/22gWhiAAiCa0Eyr4uttJxpFc3s2na/ZliyGq7UW0+h7auRkpdtjdRttTlVmGq/EB8Dpvx6b51kFMZmgHyOsOk1epBncMbFm2nGwjRB+HCZ09vVOo1hBJ26B24q6AEWzlwUYZaO9AO8BqjWuPqyUPBSgGUdJHxAhyPDBCAcLYYAMhcVjUvn4oM7OQbh3S4V2ZEyAYICfS7+jBUcyA6YEpXYdt6agBGAGEqoQ0QpRrRKWTeBo1+4tqb5zwW4cQsWqNPKEcVvqnLFlaeKrDge39m2thrYn1n+RvihmUYWnz/yhhf1V+Lvt46Je1pnt+XjLCn4fQz4XrCaDuemcL3nooBySwMffMQIV88hBVnBHVzq3s8uIiZ+83QU9opvNGCMmLqr7W4eWg2NzLfwH7F0uWq4j0glwQ6hdcxR2PBwjDcnf89k7x7RZBY3MPhE0ilJu/hm3hyhHuE60sFJSv27eMOgHINSnvHaM8fAEZ0yqx2TAYgiEspqsnDnJmrAwYxmMiXMei0O3HBt4FSOPh7Wlwe58aOBIAajsKccDNxQ4zXWyPIr72UBnhEqr2QUQERoK0w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(396003)(136003)(366004)(39860400002)(346002)(2906002)(52116002)(5660300002)(44832011)(16526019)(8936002)(1076003)(83380400001)(186003)(86362001)(4326008)(4744005)(6512007)(6486002)(66556008)(6666004)(26005)(36756003)(38350700002)(38100700002)(478600001)(8676002)(6916009)(956004)(66476007)(2616005)(316002)(6506007)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?LV3o67CJc41HmosoG/8M/lhtw59E4WTltM67JvR04zXY2oz8SPUkvjY6qhPt?=
 =?us-ascii?Q?k374a6N7ldk53EeKj8/ZdeXqnHDD3oETE3iPZk3dSTO1z8QOdx7FT4+RfGos?=
 =?us-ascii?Q?1np0XyRxxjDLGff5ONa9S/xxkYaYNocb+2P8iQi99qmnTcKB5kUErOWhj2PN?=
 =?us-ascii?Q?n+i8zLoreg9sKhilPPudk++H/iPdIIGch9HkK4sUgCBdQs2uv7jmhUDEtnqG?=
 =?us-ascii?Q?FkbfxBluScyts7iatS7vTIgo/r2q+bl+1RFk3Rgj/CO0q/gyZDkDTKP4ppq9?=
 =?us-ascii?Q?rjc+WmajPHeNB8QBohUiieTlbFU12Vnbd5CQvVBOue0E678GxS+sMCl0oacg?=
 =?us-ascii?Q?sDkmEgs2c16qS237f0MBrNQvYA6ReIw9gJne6QQ60cD3Ag+VlRXe3Ld1aPux?=
 =?us-ascii?Q?5AKWapBit47C0VP1WC/lg9VdS5xeCb9pyqpWWa3qXr3el0h5+TjcKOeKZ33A?=
 =?us-ascii?Q?wDpx0kdRaxdhi7TBXZWjziGea6p/LqMQ9YtX8rS+eEK1UOSnCW8MRQmckZsk?=
 =?us-ascii?Q?PWfB+7c3N8HTxD11HGkoe0DNmrstJoWb5AhQXlJHR+349pCCn1WGyBvPVWWc?=
 =?us-ascii?Q?/i9Z75SaCDcl3c/EXCftGOytaxuPQaluEBl4vq/LA/5Uw7CL7df6iJHm7cHn?=
 =?us-ascii?Q?u/U0HQUpdrJ3I7LsV12fApF7aiV9gwnGw6FPZton97iAfFW6Rw0Z3JZ3NytG?=
 =?us-ascii?Q?r5cJ6IOUTi0WovZ1GmLgny9bBylp88ixaz2eZk0kxcjgFv0A4zgICbUT3M5Z?=
 =?us-ascii?Q?AwGNS3TW+nkMksssStLAaGrRvbpg5Rd2f1QaCpRSl/VUp1K+K4akkJmfJT1y?=
 =?us-ascii?Q?XRZJ1luqkooqg6zP35UHhej7xdc+vh4rhT/w3IhshmXEf/MvVHd3AHUtlcTJ?=
 =?us-ascii?Q?/tS/UGPp4XLrwXlj/g1bax1YmRliuYguLIMTxFsSQui0snT2IkVAi06YFi/5?=
 =?us-ascii?Q?+ynq0lqRrRO+ETLD1gkvmuByrugm8uuFOdpS/C1aZza/DXmekoRMULFaYWIg?=
 =?us-ascii?Q?SoWM3+vhjAdbifWd9bFQao+ljtBLm/XItohEOGWsK3pKMgio9+UAHGBQJ5Nn?=
 =?us-ascii?Q?7fxj4tJJcxhSpicwac9A6gUjHCW99gBf13RxWpEWRop+AFcsNWyPtORyGoJ5?=
 =?us-ascii?Q?wDm0HzczkKNgOdzSRXiwNGf/qrG1tlpMhyBDJL8gxgK10mhodOtRM2TEkGBF?=
 =?us-ascii?Q?J06Xd+AE39w+gWETHT56PlrpiUgTlwQDltLfwRDBES6fv0mljVpxn/n6JsGX?=
 =?us-ascii?Q?mabEz0JOeB6e5ckl2a7tI6Ml9U2CH9824uinhnSW+qcthNbK4VjN3MS5qP5L?=
 =?us-ascii?Q?f+pX0L6sMIIgh/4+AEZxPWXS?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bde7c1b1-d1b0-4d93-a4c9-08d8ff5cd3c4
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Apr 2021 15:49:03.1047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0wzA2tjRlK1wJO5bA/lW6oPpfOCsOuKcRItPExZWQ9Rt2yY3FuWn0sbK6DV0vXTuHfSM08xfH7FcgRAD3LbfiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5319
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 adultscore=0 phishscore=0 malwarescore=0 mlxscore=0 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104140104
X-Proofpoint-ORIG-GUID: pOak5PGIVdr0Odup4-GrY3YzpO5D313v
X-Proofpoint-GUID: pOak5PGIVdr0Odup4-GrY3YzpO5D313v
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 clxscore=1011
 adultscore=0 mlxlogscore=999 bulkscore=0 malwarescore=0 spamscore=0
 impostorscore=0 suspectscore=0 mlxscore=0 phishscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104060000
 definitions=main-2104140104
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Wed, 14 Apr 2021 15:49:21 -0000

Hey,

As in subject...

Daniel

 docs/grub-dev.texi            |  2 +-
 docs/grub.texi                |  4 +++-
 grub-core/commands/ls.c       |  2 +-
 grub-core/commands/terminal.c | 10 +++++-----
 grub-core/kern/efi/mm.c       | 10 +++++++---
 grub-core/term/terminfo.c     |  4 ++--
 6 files changed, 19 insertions(+), 13 deletions(-)

Daniel Kiper (3):
      i18n: Format large integers before the translation message - take 2
      i18n: Align N_() formatting with the rest of GRUB code
      term/terminfo: Fix the terminfo command help and documentation


