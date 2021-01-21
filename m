Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l2azD-0004JO-Uq
	for mharc-grub-devel@gnu.org; Thu, 21 Jan 2021 09:31:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37266)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1l2azB-0004HB-V7
 for grub-devel@gnu.org; Thu, 21 Jan 2021 09:30:57 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:54088)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1l2az9-0005r1-8P
 for grub-devel@gnu.org; Thu, 21 Jan 2021 09:30:57 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 10LEUidh024386;
 Thu, 21 Jan 2021 14:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2020-01-29;
 bh=46Uoesiih/5/C8wDmk06Jsr8Hfy4AqJ7Ry9fcsxc12w=;
 b=iyzLTNQ1VEGMkd0g/yr7lts+O7wVP7ut8hczsNCrp4MYOLvkd8wNMY2TjqYEgidRVNXr
 YAiwyaNNhq4CYFZ97HmKw+Q0WQhRsQtidrZQTdfoml0GMRiXTxrLrGbM0WtiJ5IT1C0f
 yMgAExACSuvH2B0EtDFEZmLPXil5/G1u+5q1QSbLj8h3GTVjGULx0Jyw/yEZmjSR7de7
 OmY449N4cJtpdTzK0HnzpehLeqnt5ZD6I5iPOztbyEZu0iBISUTy2et32mPEQYPqQkml
 RKw+f799nXXOPJ8RZoooCtRmZvGsw3W9hQWHh12d0n+1W4ApJaVuR/lkQyC5/crMMKey GQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 3668qmyjqh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Jan 2021 14:30:49 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 10LEUj3Y010378;
 Thu, 21 Jan 2021 14:30:48 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2105.outbound.protection.outlook.com [104.47.58.105])
 by aserp3030.oracle.com with ESMTP id 3668qx33t1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Jan 2021 14:30:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GwVxlCgLgt8EO+v+3eMonQAFiDWpaUzA9A0HcrCZDFz41QhOPYE6OwA2COFUNTPbRlGUfo/suKJ+kHNnKqFR2Ss2epkLVVEJADoJ2uNRInWMBBnuvpU9lJ66mgH762b/JcaAnZzkWWS98RAPZc1FRK3g3EMVWEJcls/1Bi4D9JhAsYmzWaYDN28nsyC4CKH0s7G19N6MZ8VRCEexjI69vq1Jmhy8MWgQVzvIEPsHXKg7BN22GniH5Rqk2C3AAc3i7rX1TNyB4wzxteiuvWoGbacC6zUZ09MnfMg9q1CLpNApbqzZDnZDpoB0TJRbRwttVL74o2g7nrVdAQTJyOyvyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=klRPyPgjIZWxLkUJW+zj4WAXI8JnnlJ1nisGdjD/jzQ=;
 b=nuBzbvZ9Tquf8NDQmE7bHnwqQNsCyddO89w3TtrFL5/AqG53kPUgq0njSDfFTa93dlzxCVX+cr7KdHzo+lueIRRGuOm961CrjA+dKXeBX6exCea39w6uGBIXF3Ut3Q8HIsnBiehW1rf38z3oWr4l4Jso5Tk4PwZ0FO5OytaoGjsXW0/sVKR7Jofo07kxshWppDIDi4R9I+Pst1n8fEhGcmpThprhYFJWgSa1PHwRdWQ/ctc/A0IoC5eaoK7SuLiygbjTAJzDakit6KQ9mU+Y96xVyLNAEbOI33ieLROL+uPtqz8bQWQc89q4ubOBByAtx2R98mL8RNORSu1eAGyvDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=klRPyPgjIZWxLkUJW+zj4WAXI8JnnlJ1nisGdjD/jzQ=;
 b=bVMbKW1Bns8KDpuAC1GFDIrY2eb516D0v3TvSWUnqMkCmd25ar5nsqLMrW1/8ZZg3iDCnkGW2RoZt1Vilah7574GYtjAs2bc1thchx3ecNDJxGjpx+jDAUpEAA2ce+goLqgDfRBf4lDKTur5KU8kEUSXSN9d/HdCPmeuDtH/74Q=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3283.namprd10.prod.outlook.com
 (2603:10b6:408:d1::28) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3784.13; Thu, 21 Jan
 2021 14:30:41 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::cd38:2bd0:a5a8:64f2]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::cd38:2bd0:a5a8:64f2%6]) with mapi id 15.20.3742.012; Thu, 21 Jan 2021
 14:30:41 +0000
Date: Thu, 21 Jan 2021 15:30:34 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>,
 grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] at_keyboard: Fix keyboards that report IBM PC AT scan
 codes
Message-ID: <20210121143034.5tfixkbqvxlbuqub@tomti.i.net-space.pl>
References: <20201106134816.1202249-1-javierm@redhat.com>
 <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
 <CAEaD8JOxYrqF04UCeV+GVP9qsQi4KH5FCMfwQYiYah5vP_4xFQ@mail.gmail.com>
 <d2a7ae89-3508-6aa9-bb39-2f3cd6c4aeba@redhat.com>
 <7c38b67b-800e-5072-3b4a-994dd944b9eb@redhat.com>
 <679c72a7-3bb8-406b-1831-3bac8d7aeb41@redhat.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <679c72a7-3bb8-406b-1831-3bac8d7aeb41@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P195CA0080.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:209:86::21) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P195CA0080.EURP195.PROD.OUTLOOK.COM (2603:10a6:209:86::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3784.11 via Frontend Transport; Thu, 21 Jan 2021 14:30:40 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5ec6079e-3f7d-4ddb-3f4f-08d8be192110
X-MS-TrafficTypeDiagnostic: BN8PR10MB3283:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB32833E343EC023516D72CD9BE3A19@BN8PR10MB3283.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: spmi/4HMLktZsk2hvSHJMgMIDYAmjKgHbcoDElxp/ciQlSUv1XE62enz8U5bYsnqjtzfvSa3WKrlLNIDTeQl1o5WF2q/EE3aeTlP93B00DAIQTivleZK4rUahszH9IVe+sKMn1qzXL0QtBWXK3KDmj071mtLYgB0vlh/tN2X0pYIrpxWtZW0L+LodK41PNRRL4pIAEMq2oTbCv6VGq0yfqnK1Pj3ethjROpeE1d3hQ29iG+F3bDDCYvzwRSQw+y/mipNq89WqcV+fIYvg5UJXZSYBksgbRy+rvmXNXNEj1n0WSBl+G+oaPh1Lety7w5ifQZRzaviKMnWMkfpWfAo8ow52dPm6HiavPwOM2pT3mDkGIjQYOpFBgbqfvrNUek4HO7Plr2U7hdIE7qrpHw6Cw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(346002)(396003)(366004)(136003)(376002)(9686003)(66476007)(66556008)(66946007)(8676002)(66574015)(2906002)(1076003)(316002)(5660300002)(26005)(956004)(52116002)(7696005)(86362001)(16526019)(186003)(8936002)(6916009)(83380400001)(44832011)(6666004)(53546011)(6506007)(55016002)(4326008)(478600001)(54906003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: 2kRXmGYW5lkfW1svSJTRvoOz9qYuTjTdQe7NZOXLmDaIORSGsiIpafrV4IgXEQk4vvog0pfMUCahrx12pfQZrwAXTtdZbcOahw7rKXJ3QHemrMFwIHNeSK02hseeBoj4DV0mZ8dFCAIq/5QnvnSiK4lol+SAYoyBuKyZWi6O/QOIxOaOC1lVlThyrz5IQbLPKUGNrrbtvzUfpl64g+UUrY44hw8PDMPzdLP30FAj0e6Z2xOt81TzOFIsCttj+wxhW3iS47JjgOa4RHWSVQwu/vL3Cx7pbEpDi0KqpON4rKSdwcUzaJ4Ecwzza/N97QeChpSrvRiQ+ZfgbyQq/55AczPX88uiZs2Xebms3idso2ff7jPiNhQVS2dFlZX4WJnTu9P+MjCILKC0jQr/viOms6tpl7Xdn5mc6soKO2423UZrvoy3f9nmxOq/djPQ0R0B155aJ6CFFDmdsAVVyxbcqEL31r5qBPoElaBM46kGC2ocZA23PzR4ESZ5stP00FinuPBLFevIPCU0q/YaqLRWs3ryRoib7fGuRxZ/jtH7FjWaEa+bWeaKkVVKl5aIELqGqfLsIp7Pu9PQJzrRxIXQPR9gpfsVTYsVULw1AwrRXusqWyCbGr4jiSraJ91vxm4I27aLQgseFX+l3y5ydlkBNE07l+5hpf9Zsqi+dO7OEkhl2E3yWetSh3edFl2LrHzO4MdcNboZWLQPTKeI4adQJhEf4nCQOG4aV0R+p4GWJYQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ec6079e-3f7d-4ddb-3f4f-08d8be192110
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Jan 2021 14:30:41.3568 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q8KasyqIDqeLdIZQbiXbHC9j2EM0su0ICheAvAtPeGviitrRCF6vvfM6r4W+RctMcA0j85cxQKeG4BB7tlDKTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3283
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9870
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 bulkscore=0
 mlxlogscore=999 spamscore=0 suspectscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2101210081
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9870
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 priorityscore=1501
 adultscore=0 impostorscore=0 mlxlogscore=999 spamscore=0 suspectscore=0
 phishscore=0 clxscore=1011 bulkscore=0 mlxscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2101210081
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.168,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 21 Jan 2021 14:30:58 -0000

Hi Javier and Renaud,

Sorry for late reply but I am busy with other important stuff.
I will try to take a look at the patch next week.

Daniel

On Tue, Jan 19, 2021 at 09:07:30AM +0100, Javier Martinez Canillas wrote:
> Hello Vladimir and Daniel,
>
> Could you please let us know your thoughts on Renaud's investigation
> and patches? Thanks a lot for your help.
>
> On 1/8/21 3:00 PM, Renaud Métrich wrote:
> > Hello,
> >
> > It appears that the proposal works fine on all systems I could test
> > except one: a HP DL380p Gen 8.
> >
> > On that system, querying the set fails: the ACK bytes in write_mode(0)
> > work perfectly, but then 0xFE ("NACK") is read, as if the keyboard
> > didn't want to send back the set in use.
> >
> > Hence, query_mode() returns 0, causing set1 to be used, but
> > unfortunately the system expects set2 to be used.
> >
> > I tried using the "resend" command, but nothing helps.
> >
> > I'm hence proposing a fallback solution for this kind of hardware where
> > the admin can add a "at_keyboard_fallback_set" environment variable in
> > grub.cfg that would end using a specific set if query_mode() fails.
> >
> > See proposed patch in attachment.
> >
> > Renaud.
> >
> > On 12/14/20 5:47 PM, Renaud Métrich wrote:
> >> Hi Vladimir,
> >>
> >> Thanks for the hint, this was obvious now.
> >>
> >> Please find attached the new patch which definitely fixes the issue.
> >>
> >> It has been tested on various hardware (see git commit details).
> >>
> >> In a nutshell the solution is to stick to set 1 if controller is in
> >> Translate mode, and use set X otherwise, X being the queried mode.
> >>
> >> Additionally, in controller_fini, nothing has to be restored, since
> >> nothing was changed. This fixes an issue when switching between
> >> at_keyboard, console, and at_keyboard again, in case queried set is
> >> not the actual used set.
> >>
> >> Renaud.
> >>
>
> Best regards,
> --
> Javier Martinez Canillas
> Software Engineer - Desktop Hardware Enablement
> Red Hat

