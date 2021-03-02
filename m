Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHByZ-0003WZ-G8
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 15:50:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46422)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHByX-0003S2-TQ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 15:50:38 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:59664)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHByV-0008Oa-3c
 for grub-devel@gnu.org; Tue, 02 Mar 2021 15:50:37 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Knfuf055329;
 Tue, 2 Mar 2021 20:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=IICw5lyVoxLs5hJZeMGAQh8Gon0GYIHv18C3EfG4K2Y=;
 b=PYCNaBEhQOz+7Q5+RYO1z7EzjvPjriLO8pGaG8hOO5KvpJszo4QpZt8qdoliDd5c61oa
 ZfDU3P6qq2gpw0N9g3nMSwilaA9cC6iv8MAjPCYOzuhqbaWKNc3yQf8vH+eTIdeCBFPA
 HasecJfQa6pL2vT1wvuh6wZGqYgC5sahwfjugfRHkCH5rg7AaeijbMfZ5kdPCktPSlbI
 xNWPOBCzPvaeRZN67bs+gc51OB0keviy+SNtCEpn3eb99B7/snMXyLImXUxirIb1JFBZ
 F9yBa2yrdIwyCVl7IyDkrp5CEb1Qa7QeBEDkAeMtWR9gximU1cA1t3kchVHuUM/JP7WG rg== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2130.oracle.com with ESMTP id 371hhc2hme-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 02 Mar 2021 20:50:06 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Kj3qx141767;
 Tue, 2 Mar 2021 20:50:05 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2102.outbound.protection.outlook.com [104.47.58.102])
 by aserp3020.oracle.com with ESMTP id 370000dm3v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 02 Mar 2021 20:50:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KFKOlBuunb9jRaU1KM3ny7+Y1iUsVdmdZpIZi3B0FP7gchlJTLMoulb+MHaS76fQ10NxVbnnp2h4BSz+vsrmPpgiOsDsQgFq2/yrt3PjwmICqaF8q/YUkM6fUwdjCgn1X0CMvLv0pkWEU2e7riDhxjNeNODQGhG+oi5V60g38W5WSurRqZbebB0S1ZUJpTNvdf7qEjWerkD6akOOM6ZNgwPUeySIuyE65Pmbd3+qM2Rvi7VnMQHUmSzkpvALdSOz8Ngkyq4gBvAhp5Lzfdx6SUzhtnZaYX5aiLuuQnVahuH0hQ7PXmexn8kxbIU12QA/jHiyTSRshjVcudOsx8fvdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IICw5lyVoxLs5hJZeMGAQh8Gon0GYIHv18C3EfG4K2Y=;
 b=C6mPjqNW+GNRyuelP3jIFGsG6dHr2Lp2zBCJGYVmLUae5AMPLRERhjInjNm2dJ5QD1O7AzVoOMKJ3YQSwOmPDAX92/+awLfrhyDe0zf89KsAxCLLKuNvOWdWHf5JttXledYf+1BuApu4ex3avzGDCn2pj4KS41JcBakYfKXGty71Rd1UQsA3ZhPoXuagDlrnz/K9xDRDRKTc/Mx2vo2bFE4SpAvpXTiJKAQ48DdlHo9iHkp4vAyrKoAy5TOAiOxSlZDbOxbf5C8moNBr8PXwL1gws9XZosQ+DYa7b8sOw+tMuGIJ4gEBIg/wE1ZSMKPJoIA5E17eTdehFrcYGTALdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IICw5lyVoxLs5hJZeMGAQh8Gon0GYIHv18C3EfG4K2Y=;
 b=J2v+tZ7nqtu7gfxx4Vdcr5OwFN3wgzgfsNSrAQQz50jGZrYYBIP77CxxYZrWplSVHB6fyK5HFkHt3JgS4KoLuRuBqNLBYGoEss9uzFk3A0ZV+DQaZJmx7Xu5L2GN2PgkvIJhQyt31Lg1gNmwdJfKz/cRMZ6nQ3A/PxkI0cKG3KU=
Authentication-Results: physik.fu-berlin.de; dkim=none (message not signed)
 header.d=none;physik.fu-berlin.de; dmarc=none action=none
 header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3122.namprd10.prod.outlook.com
 (2603:10b6:408:c3::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 20:50:02 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 20:50:02 +0000
Date: Tue, 2 Mar 2021 21:49:50 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, 93sam@debian.org,
 alexander.burmashev@oracle.com, chrco@microsoft.com,
 chris.coulson@canonical.com, cjwatson@debian.org, corsac@debian.org,
 cperry@redhat.com, darren.kenny@oracle.com, dja@axtens.net,
 eric.snowberg@oracle.com, ilya.okomin@oracle.com,
 ivansprundel@ioactive.com, jan.setjeeilers@oracle.com,
 jaredz@redhat.com, javierm@redhat.com, jerecox@microsoft.com,
 john.haxby@oracle.com, joseph.tartaro@ioactive.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com, km@mkukri.xyz,
 konrad.wilk@oracle.com, mario.limonciello@dell.com,
 mbenatto@redhat.com, mjg59@google.com, noamr@ssd-disclosure.com,
 nyanko@10x.moe, pfsmorigo@canonical.com, phcoder@gmail.com,
 pjones@redhat.com, rhughes@redhat.com, sajacobu@microsoft.com,
 teddy.reed@gmail.com, tf@miray.de, u.bauer@miray.de, xnox@ubuntu.com
Subject: Re: [SECURITY PATCH 000/117] Multiple GRUB2 vulnerabilities -
 2021/03/02 round
Message-ID: <20210302204950.fbppqrmkm5bmhnvz@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <438b7657-f167-63fe-1989-90b5eac8ec31@physik.fu-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <438b7657-f167-63fe-1989-90b5eac8ec31@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P191CA0025.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:8b::38) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P191CA0025.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:8b::38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3890.19 via Frontend Transport; Tue, 2 Mar 2021 20:49:57 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 248fb0d1-7b80-47ee-260c-08d8ddbcc022
X-MS-TrafficTypeDiagnostic: BN8PR10MB3122:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB31228DFBA6727EA408540833E3999@BN8PR10MB3122.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: OXx51VDO1xkN7f8a4Dq6QZxSnYKFSv3DlbPppPpP3k4Q9bI82TqsyDo2MlV9izMKXtsNfiNu4n6koWpo02YIUit0tG4fnEPa2yRTmU7kYR1Sk2cQj5NPf1CLxxuyRLv4SrOB+1gjk/LMVANObBcPWXWs2erOJEkSLgQ9woATsHdbcYPmmgcLVs5KG7nfirMISX7yDAfTHcMChnfSD+Hy5CQAwpS+G65ZHG8zhWndlZnzRAa8M6PsBoz59AtAJT9smTVVpdw61BaE3r2Y/FuVp7tQZDdChgLBXc+usyZs7TZgRBPAhs0TXgYgBJHOXfMVe7zK3asF5/U5tm9nCOH6ysiEPYaS1NXc9NwC9fX4SOxK8BfcqBLJ+xYKOoHntQZmlZ+ojjXDQDbXZu91vyVil6K9xJXrl9O1nt8L7pjoxcfxuftzmrVIRmVxUvR4kBtR1Ch+JDv7PL+wPFN+WGIk3ECr+9adHzkg+iqGt7uy6zVS6VWOGWEKTQso/HhG5XbwdLt5HKwLrsLPRuTJduA05g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(366004)(136003)(376002)(39860400002)(346002)(4326008)(7416002)(6666004)(66946007)(52116002)(15650500001)(66556008)(8936002)(478600001)(86362001)(316002)(7406005)(66476007)(6916009)(6506007)(53546011)(2906002)(7696005)(55016002)(9686003)(1076003)(16526019)(186003)(8676002)(83380400001)(5660300002)(956004)(26005)(44832011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?UUd5fNP60oal0Dfmc/ON/+8qc8b+4kIZeYWncBEQE3BsI9+QjFGMIwfLu13B?=
 =?us-ascii?Q?sYWfeSp4bkIYB2tbVbLvhvlkoKR41a7rdjhZVfaXoWd9QJ9WZYg35Ptj4F87?=
 =?us-ascii?Q?bNxDA4OWPsd6RqLq9NNtJBuq/ndTu+hpbJ6FvbxGaf1UiYIy+xrREs3OxJs4?=
 =?us-ascii?Q?vIQpfr5+JWJ5ycRqO3xEIsYIL0jFmlAyzj1B84nKz7T2oMK7pBm525z/495T?=
 =?us-ascii?Q?ySyfysyMvJfdckPZ5xp/fxqGfRVOG1EHtDr61u24qNu2OJW3HLDOTAh6UVB7?=
 =?us-ascii?Q?0A5vufZCPeqSNlJnZmDfSfF7+8P/jLy3TFX6E8VIRZBZyQpcBj6B/VuX9D32?=
 =?us-ascii?Q?O7exiOcLLt6fHzwmUEvAXyAB3DGTAS9fJaNKPDn2Q+Il4F1Ks7Ft3lzPwRPB?=
 =?us-ascii?Q?tgaVuF435hmbKQp8xbBHC2x/tCZ8FhiEvxnksoXidbFzk6BLST8B4sJX6HVJ?=
 =?us-ascii?Q?Y4FA3+wSzwQJgcj+NSDli4oA4GH/fSjElZlNZdIA0LpbFHYtb1YAhu1nVYSR?=
 =?us-ascii?Q?Nt3lwCEVcFZ6cj37+MA2L6lOesM6ea6Uw5NMWBKjQCsdlXROD7+YVi3jH5eE?=
 =?us-ascii?Q?T/FmSGDp/+XW3CSoC3uBooPybLO/2pGR/Mi0fKatfe+kqaCFSy/kXhK8qiYD?=
 =?us-ascii?Q?0h2imbfooDVXhgS/LAyHrj+cTzPHl1W+NrUPcUdTx8ZnzFg+xSz0s/Yq/wxL?=
 =?us-ascii?Q?nBvKEWKnEgY4lI5nu18iTHuIOKHxakJULoHbfDHPgXUxOyq7kDLgH6QwZUtH?=
 =?us-ascii?Q?19gOhj3BWTc6akJ9Qo2TTkaQsWrk11l5rqiL4WJ6KG8fJbidMIhX0/9YpH1N?=
 =?us-ascii?Q?3NDHlcWLMOhmdXzys4zO0NM83u9zYftlzIkHSD81zUF6TxzHlBueE53VppTw?=
 =?us-ascii?Q?iRWWSUXaVci0c1MYRIsEXB3yXVi3imh0ElTOobbStTyoJxgvfWcBZRdV9dQb?=
 =?us-ascii?Q?NuYrONnSkZtFXIr2ak7y2k1an47DlPcyWgCpOUp1ivBVNRolPthQGsxqhR8F?=
 =?us-ascii?Q?cfnVQz9r+TAwteWHUzgioR8oUWy5p4PDzSfUzdy1Adt8DQCU8DXn3ODJShNJ?=
 =?us-ascii?Q?RrJ8ami4of8joGAclsg4p6XrTqIq9IKZ4AGFXe3fDApJg9inEBXRwrm4Hy/Q?=
 =?us-ascii?Q?J6kxtLBek1tdwH/ZBuvFRxnl3zMFg1cGtSn8A0WAre61/o3x6Z8QOpwZo1mY?=
 =?us-ascii?Q?6st1gtHILNywrSRjKyAkYvYA1fdNzkDrCqK8kHYE7dQV+zW5WoTApXFzT6q9?=
 =?us-ascii?Q?MY2KCiTNlt6L49JKqKfmaeZPLch6A3fDiIAbSddhKpYuL+XDlUx0Qi5TICcA?=
 =?us-ascii?Q?mxPCHOM1/d4mOBRHDDistJbm?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 248fb0d1-7b80-47ee-260c-08d8ddbcc022
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 20:50:02.3246 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1dpoZD4yC8VfgdldGHW7vc5PpGVfQa6c3oEF+3ocsOvZAIah8brTDhvqMr25uEPTk/7ZT8ySm7GIeDljvaSUhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3122
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=987
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020158
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1011
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020158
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
X-List-Received-Date: Tue, 02 Mar 2021 20:50:38 -0000

Hi Adrian,

On Tue, Mar 02, 2021 at 08:37:14PM +0100, John Paul Adrian Glaubitz wrote:
> Hi Daniel!
>
> On 3/2/21 7:00 PM, Daniel Kiper wrote:
> > The BootHole vulnerability [1][2] announced last year encouraged many people to
> > take a closer look at the security of boot process in general and the GRUB
> > bootloader in particular. Due to that, during past few months we were getting
> > reports of, and also discovering various security flaws in the GRUB ourselves.
> > You can find the list of most severe ones which got CVEs assigned at the end of
> > this message. The patch bundle fixing all these issues in the upstream GRUB
> > contains 117 patches.
>
> Huge thanks and kudos to everyone involved fixing all these vulnerabilities!
>
> Given the amount of patches, wouldn't it make sense to push an RC candidate
> for 2.06 in the near future so that distributions can start shipping the pre-
> release and avoiding to carry this large amount of patches?

I am planning to cut 2.06-rc1 in matter of days...

Daniel

