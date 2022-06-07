Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycaI-0007Cb-6V
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:01:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycaD-0007CM-0d
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:01:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:50044)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nyca7-0005IK-Kk
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:01:32 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9du2010428;
 Tue, 7 Jun 2022 17:00:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2021-07-09;
 bh=CR+j1cEHxJ1TIxQhhmHTx9mm0gkDp94xaXqArHCBvgU=;
 b=bAgdn6G2+b+ncmLPr3F7ZiXNqkOFJvJD5wb9pS/1fkL9V0IBLtG/4v28ZqsyzJTSbzFB
 w+AbgCM/55V7VYH1Vmv/Qx9nwoLKvKc3kqSehfzg8iv7Xu6Tunoi7oO6n+2E0fh/OKr7
 m0TMYKfF+ydmKsfjNJGpWY9tOvPdbStzjq8ML4my/JvPmolO2anu9sj2NnrKQRxGkB1r
 +qyYcKegJX64GLdQfHdGOagHhXYs9Kr6Q7c9/vMFdmFwCuHGo0tkJb1o+AYv89qr0SB9
 H69WmOgcRAxnmzNAlqNXPi4ey+sVOVI6Skck7nWNLUQyPHH3T/WvkdpXRMjabwVr2gCy HQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyxsega4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 07 Jun 2022 17:00:45 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257Gpp4D040587; Tue, 7 Jun 2022 17:00:44 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2045.outbound.protection.outlook.com [104.47.73.45])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu8u6nx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 07 Jun 2022 17:00:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BCUkU8Dw72V0pCl+1PRhLJl6g9FNGUKGikKyOcVJIIonUoDEgNsOO130sg+G2+Quq5LiTlMfsasX7UnBAgu0ee7M0sSm6eUO1htUPBsRfplcwouauzJrGe81hKXlTP+8BhtnQXB605XBsF4SvSlZdNOnkc+BZL+lRpbsPVO7Bf/sdw8QabSU++gclDhcTi846r1XgTfeWYvBt0rckg1mt9S/lr7f4vUICxNgr3u3HfYD5WLC4Vmz3xrP5F57dtETBxdpQxwotKzI6wtKK5JOmU4ZlewGfO7LSd4WOHZ/vsh5AivO7p8CM0+9NZbm//yc/7zwRWRB7DCZxfJNyzKpwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CR+j1cEHxJ1TIxQhhmHTx9mm0gkDp94xaXqArHCBvgU=;
 b=jkxt16Rv3AzKQlPP/cLVNrDqnMiZCbnHTq+XO4YzACsTQpB+gGlu+HmmayPlTbqi02Y00VUzmu/22K+q7biC04V03v8clzOtpseDDAo5e714noBkVeQiir73+FUq6/tljDJds8Rq4dDuv5Ll4qm+ZGMkHoXO0DyiyhnpAuzqp4ezZB+WCfhHBm5q307XFbhlfjZ/h8tO3y+Y22DjFTpDMPWHbzuTOMbaJlSCOeq+q53f9IcR0D0Jp7oYfdQkXLduNRdzX9wua33AOZuVa4sarng1/OeJCn8MWD5ZuHwVmMl1HuGYo8WkonizKrSC75QTHmeAGfBi0iHEsjCtvzSyEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CR+j1cEHxJ1TIxQhhmHTx9mm0gkDp94xaXqArHCBvgU=;
 b=XlKAiDOLatLCqNWeqml46kXR6Dk16X1T0FjHF+Se0/8Ls7TQJ23pZOKS2eviNcaXSyXz1vF2Re5hHsYbKzudyv7UVAqPnz6FMH95cpTjQ7+xP1DoM6kdJvCtqC/FrP1wCgYIhDdZocq5330QTyk31aYn9HYHMQIGXbUKcm9sDrE=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB4592.namprd10.prod.outlook.com (2603:10b6:a03:2d8::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.12; Tue, 7 Jun
 2022 17:00:41 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:00:41 +0000
Date: Tue, 7 Jun 2022 19:00:32 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: 93sam@debian.org, alec.r.brown@oracle.com, alexander.burmashev@oracle.com, 
 andrew.cooper3@citrix.com, chris.coulson@canonical.com,
 curiousj@google.com, darren.kenny@oracle.com, dja@axtens.net,
 eric.snowberg@oracle.com, ilya.okomin@oracle.com, jag.raman@oracle.com,
 jan.setjeeilers@oracle.com, jaredz@redhat.com, john.haxby@oracle.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com,
 konrad.wilk@oracle.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, meissner@suse.de, mlewando@redhat.com,
 narayav1@uci.edu, phcoder@gmail.com, pjanda@redhat.com,
 pjones@redhat.com, rharwood@redhat.com, robert.truxal@microsoft.com,
 ross.philipson@oracle.com, sudhakar@linux.ibm.com,
 tamas.lengyel@intel.com, tcullum@redhat.com
Subject: [SECURITY PATCH 00/30] Multiple GRUB2 vulnerabilities - 2022/06/07
 round
Message-ID: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS9PR06CA0760.eurprd06.prod.outlook.com
 (2603:10a6:20b:484::15) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d3c20a15-892c-41cb-79aa-08da48a740cf
X-MS-TrafficTypeDiagnostic: SJ0PR10MB4592:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB4592823A333E0482C23742F7E3A59@SJ0PR10MB4592.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: D4myiX2SLSGRmJ9EoSVMjCQ6lH3m+juNuBsT3G/VMguDohiK5yF85DJBewgu+bWg1+QNLeuSM0waWytsgl+k9AsK/CxGmnd1NJMU8m/3K3NK5oybuTz3r8FSMrRwgTMr0GEr8EM9EKsQhjgl+n22VhHJsmCkI2BbRO78F6HipoyN3khj9uavHFYdmRp7hMZH/KpKMx4VvLSG8tPHIqB4WYFl0grPEEf8iRWJcBbuJEehnYsh+GAQt2ZpbCtVVNPQm6HbRRcoSj1XnFnWASZDSQLGSqSaBRhBnJLZ1zlEElRnVVVqMleqX9Ogq1ch64GGvqduYaQ/mxXkbykgtZa6LuggYLxGPO8ph5rMlks94UTyKp22yG549zluqyV1HrUxYm5USXIYoNTm0HWwoyZdq2Tc6cjGCd3oCe7e+fv1M8jthRZ03sfp4ZBlFg55w/msw8mtUjjb6PTkVYsDtVac2WPL0JWb2r9xK0gpXlt5xRa/5/u2zHS8maGp2Qyoz+gqPnwBc7cXbs02oLS6YE/EcxWK98i48oGUK/X0FkNbOitSnaKFl4ylPzI4HYSzDsjfHW0MYvbn5bca2At28OQkEGYs8IoC5Z6TUhIMaFNAMMhr1U+MW3YXWus5+ECJrtYvPkTn+eJ1zdRm77QY0t67E9v9xzBFihQ4wH+gQm6pxXNtRAQRujFqEbW+8w6pEhNFPOTmF/tPBoT8W+7HAKAQK514eyUucWdrobt4cBZQV/LXUoM3ji8e6O7iv0yQUVLGebO+w2C54v2p3TR+5hjCmNAuCRyFTi6riAaZCtE44DYAPHZzyu9kHM5BiedCpz1M
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(44832011)(6916009)(45080400002)(6666004)(15650500001)(508600001)(966005)(86362001)(316002)(83380400001)(6486002)(1076003)(186003)(52116002)(6506007)(6512007)(26005)(9686003)(2906002)(5660300002)(7416002)(30864003)(8936002)(4326008)(8676002)(66556008)(66946007)(38350700002)(66476007)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7TKVxHkMRA2O8SWqKGJj5FXCK59Irz805wu/OfRUlllqXajkYOjjGaMWu/Go?=
 =?us-ascii?Q?QLKgGA4u3Pc0INjFVg07YGkyr2Tu2YRmWa9teRYQkUwx4Ax1YEXp3wVh+EZ0?=
 =?us-ascii?Q?G5zMz3MK50kH8AhB78tPRKEkGjt6zn+Y2PC36YCQmjUdH9+L9yBrqZhjS5MJ?=
 =?us-ascii?Q?YDf6CBkYXvqJ4q9rJ5WGcqw5eL2c+IgJk99I1a1cIVd7IyDwD/NHact/mxSa?=
 =?us-ascii?Q?qzY7nCGwHZRfOnt4MbMHKx4YKHxMEZQCL8RXAo1vx/bnzvgcSw9X+TuFnzl/?=
 =?us-ascii?Q?ebTdAC+RfYrTEnnDrowo1Visprxf2nPaLNY2ApAfQ14FjJRrd1v91FPNo4mV?=
 =?us-ascii?Q?qUnwOL2ErtYtT26ixRsQzORm//BrCUNMT+vF4NdpACL8mXSMYp1shsITs1+m?=
 =?us-ascii?Q?GckL+kuDeQQXayETt2SanL0e5awO/efs+xUnp+ZK+gcgETPdN4ejgtSxTIl9?=
 =?us-ascii?Q?uGiDGml8xjy9fxWKfzxjQYUCIt0XHPW80xgI3XZJ3SoJwxTFB6sFd2JeEdJj?=
 =?us-ascii?Q?P4hbMt2dUU6YIkiWICYDMZzm9t8HRCiJarIFmfG7mzlqyEuw4xUtSz3BSl1U?=
 =?us-ascii?Q?Ht7R5EHf469UJ+jFLPRSP0+Z6fRUzwKARcxJgYFqB7c32k2i1ra/REI2W+th?=
 =?us-ascii?Q?zgfZ1oMtLB2C+VpJNr1Krg436qXsNxrYw4kFvS6lBdZMqWsgDLlyPQZHwG9c?=
 =?us-ascii?Q?NXRUx1F6GZv84qiS8sHuD0fK+8y5FNAZU234dx0g1+V/Tb0uzB5S0CvrUj7r?=
 =?us-ascii?Q?xsn4PDW0avD3ydMft3zE/O8Sa18BcAI3r0OZk5mlSDkpx5gxJWp1aBQPdQVU?=
 =?us-ascii?Q?YcR1Ua+Rei71BGWQ84Vl+2rOeNuW8NPUtDp4VFq10TGp3SNj9g73PkSbmnZt?=
 =?us-ascii?Q?R5UX0BZJg3GaSlyy12+qJyqXE9MLTHlEOmytCbVQuW8srq5JsviPImXeSs58?=
 =?us-ascii?Q?xorsc17bMkFXMawXgyeZNe/Se4xKqxV+q6vXZ71f7sycLDKltlr+eJUSmJzU?=
 =?us-ascii?Q?xk+mpxK67dn81RQgHdADWHnYXDGF5Ac0vkhteXs8Za+5VF5vNgvG2NJTjTCL?=
 =?us-ascii?Q?sgZQggaTWDa3rMlzGSXdxrdwGOq5FlHVlzReIoJc3eBk+F7J6qjwRRHphjq6?=
 =?us-ascii?Q?lJPgimIeQ+mk6a/crABgZdwIGkl8SesMaM9eO5iijSz/4yETEyynbUDKrMDV?=
 =?us-ascii?Q?dg20l+BY/X3i1ssjC1eZTDgnVwqpn5IFiPuPHmFS1JphJqko/Md8yP2tAEXo?=
 =?us-ascii?Q?1WwGfH9cQ+EjZHdgSmfU7OSSws5+CZPfIT5oOkZa156YC8eiazDAVCQpx4Kd?=
 =?us-ascii?Q?OgiAe0PverqFT7nBbLw161QyyLAnioaygGjv9yv+XByCBQ/pEcLY432itCAT?=
 =?us-ascii?Q?+ZgCi7jajk621Lxafxwq/Pf7dz7lxjJVFAPof7ylOkSo2cZD2MKWD+98/dpO?=
 =?us-ascii?Q?6P0PvyuCcstvgkuRksdcb91FWWd23dlopPdY6CsXnLO7yiCSRwXVBPHT+Ehm?=
 =?us-ascii?Q?mCi4oC7T1Rbd/GuJdFB8T8niMe+sD+o+Mi3ru8L37dzRCam0sa7EkCVLMljR?=
 =?us-ascii?Q?/8SQkII5XkUOzGArR8I8NKI/l9p+SfIw8DfPkZg4oq774yHMuBStWJvo27HB?=
 =?us-ascii?Q?3wbMfWsUWD9Auwr6/vdw2u9udR0LC+S/OSgqhTjx/MToyC9RbyHjEfzi6Xs9?=
 =?us-ascii?Q?ZUkFb+ykQZ4VIgxl9oyoCea69fYcRyMz3vl0BO7gW/jY0MMkHBEAHbmHspbs?=
 =?us-ascii?Q?7LifymQUmw=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3c20a15-892c-41cb-79aa-08da48a740cf
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:00:41.2779 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H1HnBliSzt4PkeqjklntKNsYJONk9ku34xdtcIbzHNc0qzrFvCyhVmDUBsrZ6AjS0HnV11WgJvstvc8ybJTviw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4592
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 adultscore=0 bulkscore=0 mlxscore=0 suspectscore=0 malwarescore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070069
X-Proofpoint-ORIG-GUID: JJMRzKCPgxGC6RUaZfxos6twEAtwPPyl
X-Proofpoint-GUID: JJMRzKCPgxGC6RUaZfxos6twEAtwPPyl
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 17:01:34 -0000

Hi all,

This patch set contains a bundle of fixes for various security flaws discovered
in the GRUB2 during last year. The most severe ones, i.e. potentially exploitable,
have CVEs assigned and are listed at the end of this email. Additionally, the list
of CVEs contains a CVE assigned for the shim vulnerability. It has been added
for completeness.

Details of exactly what needs updating will be provided by the respective
distros and vendors when updates become available. Here [1] we are listing at
least some links to the messaging known at the time of this posting.

Full mitigation against all CVEs will require updated shim with latest SBAT
(Secure Boot Advanced Targeting) [2] data provided by distros and vendors.
This time UEFI revocation list (dbx) will not be used and revocation of broken
artifacts will be done with SBAT only. For information on how to apply the
latest SBAT revocations, please see mokutil(1). Vendor shims may explicitly
permit known older boot artifacts to boot.

Updated GRUB2, shim and other boot artifacts from all the affected vendors will
be made available when the embargo lifts or some time thereafter.

I am posting all the GRUB2 upstream patches which fix all security bugs found
and reported up until now. Major Linux distros carry or will carry soon one
form or another of these patches. Now all the GRUB2 upstream patches are in
the GRUB2 git repository [3] too.

I would like to thank, in alphabetical order, the following people who were working
really hard on the GRUB, shim and other things related to these issues:
  - Alec Brown (Oracle),
  - Alexander Burmashev (Oracle),
  - Andrew Cooper (Citrix),
  - Chris Coulson (Canonical),
  - D. Jared Dominguez (Red Hat),
  - Daniel Axtens,
  - Darren Kenny (Oracle),
  - Eric Snowberg (Oracle),
  - Ilya Okomin (Oracle),
  - Jagannathan Raman (Oracle),
  - Jan Setje-Eilers (Oracle),
  - Jeremiah Cox,
  - John Haxby (Oracle),
  - Julian Andres Klode (Canonical),
  - Lidong Chen (Oracle),
  - Marco A Benatto (Red Hat),
  - Marcus Meissner (SUSE),
  - Marta Lewandowska (Red Hat),
  - Michael Chang (SUSE),
  - Peter Jones (Red Hat),
  - Petr Janda (Red Hat),
  - Robbie Harwood (Red Hat),
  - Robert Truxal (Microsoft),
  - Ross Philipson (Oracle),
  - Steve McIntyre (Debian),
  - Sudhakar Kuppusamy (IBM),
  - Tamas K Lengyel (Intel),
  - Todd Cullum (Red Hat),
  - Vikram Narayanan (University of California Irvine).

We would not be able to succeed without all your hard work.

It was very big pleasure to work with you all.

Thank you!

Daniel

[1] Red Hat: https://access.redhat.com/security/security-updates/#/
    SUSE:    https://www.suse.com/support/kb/doc/?id=000020668

[2] https://github.com/rhboot/shim/blob/main/SBAT.md

[3] https://git.savannah.gnu.org/gitweb/?p=grub.git
    https://git.savannah.gnu.org/git/grub.git

*******************************************************************************

CVE-2021-3695 grub2: Crafted PNG grayscale images may lead to out-of-bounds write in heap
7.5/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:H

A crafted 16-bit grayscale PNG image may lead to a out-of-bounds write in the
heap area. An attacker may take advantage of that to cause heap data corruption
or eventually arbitrary code execution and circumvent secure boot protections.
This issue has a high complexity to be exploited as an attacker needs to
perform some triage over the heap layout to achieve significant results, also
the values written into the memory are repeated three times in a row making
difficult to produce valid payloads.

Reported-by: Daniel Axtens

*******************************************************************************

CVE-2021-3696 grub2: Crafted PNG image may lead to out-of-bound write during huffman table handling
5/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:C/C:L/I:L/A:L

A heap out-of-bounds write may happen during the handling of Huffman tables in
the PNG reader. This may lead to data corruption in the heap space.
Confidentiality, Integrity and Availability impact may be considered Low as it's
very complex to an attacker control the encoding and positioning of corrupted
Huffman entries to achieve results such as arbitrary code execution and/or
secure boot circumvention.

Reported-by: Daniel Axtens

*******************************************************************************

CVE-2021-3697 grub2: Crafted JPEG image can lead to buffer underflow write in the heap
7.5/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:H

A crafted JPEG image may lead the JPEG reader to underflow its data pointer,
allowing user controlled data to be written in heap. To be successfully
performed the attacker needs to do some triage over the heap layout and craft
an image with a malicious format and payload. This vulnerability can lead to
data corruption and eventual code execution or secure boot circumvention.

Reported-by: Daniel Axtens

*******************************************************************************

CVE-2022-28733 grub2: Integer underflow in grub_net_recv_ip4_packets
8.1/CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H

A malicious crafted IP packet can lead to an integer underflow in
grub_net_recv_ip4_packets() function on rsm->total_len value. Under certain
circumstances the total_len value may end up wrapping around to a small integer
number which will be used in memory allocation. If the attack succeeds in such
way, subsequent operations can write past the end of the buffer.

Reported-by: Daniel Axtens

*******************************************************************************

CVE-2022-28734 grub2: Out-of-bounds write when handling split HTTP headers
7/CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:H

When handling split HTTP headers, GRUB2 HTTP code accidentally moves its
internal data buffer point by one position. This can lead to a out-of-bound
write further when parsing the HTTP request, writing a NULL byte past the
buffer. It's conceivable that an attacker controlled set of packets can lead
to corruption of the GRUB2's internal memory metadata.

Reported-by: Daniel Axtens

*******************************************************************************

CVE-2022-28735 grub2: shim_lock verifier allows non-kernel files to be loaded
6.7/CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H

The GRUB2's shim_lock verifier allows non-kernel files to be loaded on shim-powered
secure boot systems. Allowing such files to be loaded may lead to unverified
code and modules to be loaded in GRUB2 breaking the secure boot trust-chain.

Reported-by: Julian Andres Klode

*******************************************************************************

CVE-2022-28736 grub2: use-after-free in grub_cmd_chainloader()
6.4/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H

There's a use-after-free vulnerability in grub_cmd_chainloader() function. The
chainloader command is used to boot up operating systems that doesn't support
multiboot and do not have direct support from GRUB2. When executing chainloader
more than once a use-after-free vulnerability is triggered. If an attacker can
control the GRUB2's memory allocation pattern sensitive data may be exposed and
arbitrary code execution can be achieved.

Reported-by: Chris Coulson

*******************************************************************************

CVE-2022-28737: shim: Buffer overflow when loading crafted EFI images
6.5/CVSS:3.1/AV:L/AC:L/PR:H/UI:R/S:U/C:H/I:H/A:H

There's a possible overflow in handle_image() when shim tries to load and execute
crafted EFI executables. The handle_image() function takes into account the SizeOfRawData
field from each section to be loaded. An attacker can leverage this to perform
out-of-bound writes into memory. Arbitrary code execution is not discarded in
such scenario.

Reported-by: Chris Coulson

*******************************************************************************

 grub-core/commands/boot.c          |  66 +++++++++++++++++++++++++++++++++++++++++++++++-------
 grub-core/fs/btrfs.c               | 105 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 grub-core/fs/f2fs.c                |  58 ++++++++++++++++++++++++++++++++++++-----------
 grub-core/kern/efi/sb.c            |  39 +++++++++++++++++++++++++++++---
 grub-core/kern/file.c              |   2 ++
 grub-core/loader/efi/chainloader.c |  46 ++++++++++++++++++++------------------
 grub-core/net/dns.c                |  25 ++++++++++++++++-----
 grub-core/net/http.c               |  17 +++++++++-----
 grub-core/net/ip.c                 |  10 ++++++++-
 grub-core/net/net.c                |  11 +++++++--
 grub-core/net/netbuff.c            |  13 +++++++++++
 grub-core/net/tftp.c               |   3 ++-
 grub-core/normal/charset.c         |   2 ++
 grub-core/video/readers/jpeg.c     | 106 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++----------------
 grub-core/video/readers/png.c      | 158 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++------------------------------------------------------------------------
 include/grub/loader.h              |   5 +++++
 include/grub/net.h                 |   1 +
 include/grub/verify.h              |   1 +
 18 files changed, 501 insertions(+), 167 deletions(-)

Chris Coulson (3):
      loader/efi/chainloader: Simplify the loader state
      commands/boot: Add API to pass context to loader
      loader/efi/chainloader: Use grub_loader_set_ex()

Daniel Axtens (20):
      kern/file: Do not leak device_name on error in grub_file_open()
      video/readers/png: Abort sooner if a read operation fails
      video/readers/png: Refuse to handle multiple image headers
      video/readers/png: Drop greyscale support to fix heap out-of-bounds write
      video/readers/png: Avoid heap OOB R/W inserting huff table items
      video/readers/png: Sanity check some huffman codes
      video/readers/jpeg: Abort sooner if a read operation fails
      video/readers/jpeg: Do not reallocate a given huff table
      video/readers/jpeg: Refuse to handle multiple start of streams
      video/readers/jpeg: Block int underflow -> wild pointer write
      normal/charset: Fix array out-of-bounds formatting unicode for display
      net/ip: Do IP fragment maths safely
      net/netbuff: Block overly large netbuff allocs
      net/dns: Fix double-free addresses on corrupt DNS response
      net/dns: Don't read past the end of the string we're checking against
      net/tftp: Prevent a UAF and double-free from a failed seek
      net/tftp: Avoid a trivial UAF
      net/http: Do not tear down socket if it's already been torn down
      net/http: Fix OOB write for split http headers
      net/http: Error out on headers with LF without CR

Darren Kenny (3):
      fs/btrfs: Fix several fuzz issues with invalid dir item sizing
      fs/btrfs: Fix more ASAN and SEGV issues found with fuzzing
      fs/btrfs: Fix more fuzz issues related to chunks

Julian Andres Klode (1):
      kern/efi/sb: Reject non-kernel files in the shim_lock verifier

Sudhakar Kuppusamy (3):
      fs/f2fs: Do not read past the end of nat journal entries
      fs/f2fs: Do not read past the end of nat bitmap
      fs/f2fs: Do not copy file names that are too long

