Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1okQkB-00046Y-IO
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2022 10:05:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37476)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1okQjm-0003xa-P4
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:05:02 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:17052)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1okQjk-0000e0-Fv
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:05:02 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29HE1meB022397
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:04:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2022-7-12;
 bh=35QrWymLJgTDS1iBbA5xDKrbHxZpMURJJpKlol82FKg=;
 b=ANU5v0D7eLKRZ1A7ZYwm0cjLbHFNoqMPYEjN32944d/TWDZwIvT1fUnNEQp0GozfEjLd
 Ie0jzuEZizslXPv2gceE14lZndxbSmBT4yvDQWLhXju0FAUpBDun4vVDM9/qwOv0KsVh
 XCd5ECD+qi0QHL7rOqJH3lT3UeTWw49bxCWkUuWKjyVsew8NVzEWN4HYrYz97jPlofRY
 J5x3Vr9+ChMl32lBdIlqc+FOkTRImk7b4ZoNdD9KL7QNeJg8NF4uBLXfG4IhVyQka5/X
 UO9Vqqkwhf/OEEUXg7EJRJsa9auuyo4ERyFaOygjlZO5icfsZRAuCPAKpTDXjGqtYN2u NA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3k8jt2hve9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:04:55 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29HCXRSf016146
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:04:45 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2175.outbound.protection.outlook.com [104.47.57.175])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3k8hr8wnsk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:04:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PJPrjJVsEOnMI6fiarSXc3SdAhS7ybiADkAVJspApz+5j7GPP9a/HAJcxsIUxQ6f5shlIVf0hETX3g1r7vHWFB+y1CYJ8rZSZzn+qkRDTuztgqhMml8ZONqsL37AYP/ECUCFJEP6DEYFhTpQM+L8lKRxTEIjQBhxBv1GRVmU8+K9kPK5Oobf5xQ3oELV4ziPC6o5h2xv06BQT5ylo880O5TuLrQwkmw6TiRMuUrNUWf9acTigYsqT8EVzLWJ4VQVJVo+o+JtG9SCF2NaexAJ3r19kJXoPBluJL3llyejGwrGIQ8GsU7zHrXe3Phx5wAZXp1HQJQfl6ZPfP8PE7iHGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=35QrWymLJgTDS1iBbA5xDKrbHxZpMURJJpKlol82FKg=;
 b=VuU+7KPXq+/E3F+QIC83m799mAw1weBpCwzt4AK7plCjA1RutOhpZkc07kQUQfaDBvdtQUiNA5mBfrbvk8R6anymx1C//9totingNi/rKLvI+mmVSrOAwqWDkfSJiEPR3VaXqLiQiQpK3ABGM53dBCS1qGfPE1XmXFm1ccuoyHQKOi6pdTom2ozZBUg0xQyMNL68y1jATjA2b0/QmjPEIv5Ohrr+cem46tV0Rry276DKQRoXlSwlWrnH9BRjHa9g13pXVp6nE1WQhusQ0cbQiDU4cXtVA/6E9lCz5veWqp3xoIzQT+7/nXklClXo8rBLa9P/+jV7MjgNxqL34fPFQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=35QrWymLJgTDS1iBbA5xDKrbHxZpMURJJpKlol82FKg=;
 b=INF1Y4IkuHqgVl3y12JnpqdlKBUrOImk3C/CuIXK2UJXG0pMfU5yqnn4rqoXs9i/WlQPvDDDlVJlWjxG6WWVZoat3x/9kFJh2Msb+Q1/noWIdYeagU7DPOIcZHkPIyWIP4SI6+Hp2Gvy4oJ7OH5jj0Zx+Fy0Odm+WBUoTTe5OkU=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by CH0PR10MB5306.namprd10.prod.outlook.com (2603:10b6:610:da::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5723.32; Mon, 17 Oct
 2022 14:04:43 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::fb75:60fd:c5d3:899c]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::fb75:60fd:c5d3:899c%5]) with mapi id 15.20.5723.033; Mon, 17 Oct 2022
 14:04:43 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com,
 ross.philipson@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 0/2] Fixes for CIDs 86750 and 396931
Date: Mon, 17 Oct 2022 14:04:37 +0000
Message-Id: <cover.1666015159.git.jag.raman@oracle.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0082.namprd03.prod.outlook.com
 (2603:10b6:a03:331::27) To MN2PR10MB4013.namprd10.prod.outlook.com
 (2603:10b6:208:185::25)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR10MB4013:EE_|CH0PR10MB5306:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f3bf974-7412-4f98-b1ad-08dab0488a5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: pnQ21cRQe21nmGHncwPh9SIYLVlljcCoVIwDerMcGq4TjeyzBz1PIXFN+OJ45HmAaD4cY6XOlsLAMcIpREqd/l7Dnq73mQv5DSYxY1HxwZOJdplphhufG6KY7BUXSgcmLd2qA5MM9eXnQ47VXUMaYjqLwI8d5E+Dn9EzKWC2B0iO0NKkcTF8q6MlVcxdDhlaK/HXthS2uAe/2RKOG1YAo6wRYFgBN54DFqaz9bbtrmIczgW9TyQSsnDmHR9t5uGoKNVtQbrK+ux4gfmC7YhyqVQ46gbK5l97F1fgYAE3bFEphKGh6TrR1Kyme0cM+VAQ/6ByGSN09qVZoc/585Ng6+eerypt2P9zgtJ8LFbHz+qD/HkCv/lstLNg8FE+pz3mQwcjsxq25wwPufbhADlD2Qk/7f0aiLbAeBf405qio5rtBvEWbUMux9Ql62FwWIPHV8kmZ2yhbJQo8uF9ok9Y1mPgG/js/gGHxlvoL3Vi/Dy6V8ApyNajQc7TV3zYN7WFtcPBYdiG5BE1fVM1gIEK33Z5/AvrgpkLs2QW4CeU5s8CsF1fWTiRNwqMaeBZ80ULyiBqtR2rMyMkHUk0+scG4sNyvOqMR4uToNtIuoFr5KzTUCfSf3iFqeemqsBeIDyB3vhM1ro5OPxZYpt1bs5C3Vr2FZYj/5PB6XaWfBGmbUpXRyWh4Kgof0qvqeMcCLYueMOwBp0PWxvvcOd/5ZugwQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(136003)(376002)(39860400002)(346002)(396003)(366004)(451199015)(6486002)(6916009)(316002)(478600001)(6666004)(107886003)(66556008)(66476007)(6512007)(5660300002)(2906002)(8676002)(66946007)(4326008)(186003)(2616005)(41300700001)(6506007)(26005)(4744005)(8936002)(36756003)(86362001)(83380400001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?44O3mp7t4Ku0QtfL2QmhwQejtKsVJZwrAwDy//xtcyEucWNsG1gDbfDfQrU8?=
 =?us-ascii?Q?VHSqT+qxVwVh6v9DueSuBsWf+OSVHccfaMPTREbnPMZhK+WywSQwi7I0Qpzg?=
 =?us-ascii?Q?QbeNSrZ4YXXxZcY0t13PDrimJB+kzbnZI3+VPldgJnloYlsTBxoym3X+nEnf?=
 =?us-ascii?Q?THAkqdiQw/gbl5eWInbaS0yfweKFeaw4M+ox4mgZJXSruTyP6EpcyDSn5KnG?=
 =?us-ascii?Q?Sqm7qE0zCvrK/F4hLySkHvOKIPX/hfYJOQRcr23jUD+7AJRrwdWxKUyR9Jol?=
 =?us-ascii?Q?ZqohKc62K1b3/F3cLfOykJRpeyz6MxQ4CgVpEsmPCvLdn7lxwgRpLsqClnYv?=
 =?us-ascii?Q?tNg92L43TW7zU+4TQCDRSOkC+e30BDdPRBQXBQ86Yod/6h3JEfaLN8nnHEGl?=
 =?us-ascii?Q?I2JiMv2Wy3fzrsyNICtuwNf37c7Qht2dmoWAOJ70tdfmoXvxDcNrTxL84ifP?=
 =?us-ascii?Q?NupDkOms+6hKLvKEJ7qsxE0TZHJUO/wUXmSr+RIdckWhuGsmIy+w5dwpNb3E?=
 =?us-ascii?Q?0htgnh7Wv6oz8pTvasdpUa/RwggY4np+t0vO2vwHeb/Gur47tDGTrmIGiTGr?=
 =?us-ascii?Q?xSIFUeaaiPMC4aHugyuVFTbuflaxP7LoOktPGSPVeOl5WR1B2SsUojEQFCui?=
 =?us-ascii?Q?B/yZWwrfd9GlxbcThr50j1zHjucipIVJxpl63OzGcfFgX1HLM6ivEhYQVGJN?=
 =?us-ascii?Q?Bg+JPvRpWm8zbvdCm0ziYsOqK/xYY0nT6SKTqTjs549ej1cc+ZMrrZ0OIfFd?=
 =?us-ascii?Q?n7oPU2334rV+2BBBGNLsl2FLdurrpEQyW8bsuO3td+L7Q00w4NU/5OOnD5n5?=
 =?us-ascii?Q?3D+amzo4WxBnN2IgB/nTcSESvHbi5ppArlNn2j9jeGsyUom0Lr8J/yzq6MmH?=
 =?us-ascii?Q?dH0eNLpcBSkNmM50IvWh30p0E8XSamU1HViij0VITL0B4X6OGig0SDvUZWSD?=
 =?us-ascii?Q?kcpmCbz2AUABJoWW/3L4GEnc3rp/DIbKJVmO88s1F5NGGNcfnxOVXJ/M2s2A?=
 =?us-ascii?Q?eyxbJa1eNSugUKqUWWjaFfrsPjtJah5e+W7OfVKIrdojFXeeB/v/GKV/26Y8?=
 =?us-ascii?Q?o5SrvzqjJj0TZKaiyjPUWLoyMXhJVxGAMFW/043HFuvl76O9rKIfUd/ZSaMj?=
 =?us-ascii?Q?59YNVbcm5dppnH1eJQKrBWtUhG25vjeDwtzmkZ1y20NFht37iDBlJCr0SxKO?=
 =?us-ascii?Q?0LIO8sAi4dboHXJ8CVK/2DFV4bgaJIckzPv9gTuwG/mIsilpEy47ggBUM36u?=
 =?us-ascii?Q?AMzNhXdlrVKN+0avmZ1s3WbNOYPeIfV2xxF5FzHh7kLRKkkSAT+35LDXZqSr?=
 =?us-ascii?Q?s7U3KeOTEFmr6f2z7wgoRqcWxEOsZR2WvsGnpW+dPzfvmdNU/j5i7GJRnwjx?=
 =?us-ascii?Q?yEhsUfm4VJ+ZLSyDqIoNQAdDJypE57GPTSXHj81j6QotEnX62IDBcMS0+ko/?=
 =?us-ascii?Q?XWnFBddJ9o311NhkmpHVHPpnSVES7LUjSH5MwaSZ6EbRqrPTvtX7ulZET6b7?=
 =?us-ascii?Q?+LZJRExDr1Y3CuNWUhOOPg50Ylj2+dHtzZM2ek5DQvA7ku+yBz3c2LEAYrIW?=
 =?us-ascii?Q?ia8tUH/D8EE+punhxBZdiduYyoDgyPd7OcX03ef1?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f3bf974-7412-4f98-b1ad-08dab0488a5d
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Oct 2022 14:04:43.3907 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nwU8c6gNIO6yROtdw/8TVH1XGsGObUjC1mqhgKD/UPoVnnbSIRZZ+M7ThoVsiouRB6pKjGSAi3tWl1WBCA0mjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5306
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-17_11,2022-10-17_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 bulkscore=0
 mlxscore=0 phishscore=0 suspectscore=0 adultscore=0 mlxlogscore=545
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2209130000
 definitions=main-2210170081
X-Proofpoint-ORIG-GUID: 4itUYljITDhdauSNqtWLAUwPMwjaZ5gm
X-Proofpoint-GUID: 4itUYljITDhdauSNqtWLAUwPMwjaZ5gm
Received-SPF: pass client-ip=205.220.177.32; envelope-from=jag.raman@oracle.com;
 helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 17 Oct 2022 14:05:03 -0000

Hi,

This series provides fixes for CIDs 86750 and 396931.

Kindly share your feedback.

Thank you very much!
--
Jag

Jagannathan Raman (2):
  zfs: dnode_get_path(): update dangling dn_new pointer
  kern/buffer: grub_buffer_free: handle NULL input pointer

 grub-core/fs/zfs/zfs.c  | 6 ++++++
 grub-core/kern/buffer.c | 7 +++++--
 2 files changed, 11 insertions(+), 2 deletions(-)

-- 
2.20.1


