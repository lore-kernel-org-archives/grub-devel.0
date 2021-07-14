Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3eVD-0002tT-FQ
	for mharc-grub-devel@gnu.org; Wed, 14 Jul 2021 09:00:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48700)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m3eUw-0002mE-3Q
 for grub-devel@gnu.org; Wed, 14 Jul 2021 09:00:29 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:52090)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m3eUr-00005d-6V
 for grub-devel@gnu.org; Wed, 14 Jul 2021 09:00:19 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 16ECpKCJ008094; Wed, 14 Jul 2021 13:00:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=AtYSAH4CzUVxxG54tqwQZ2gt177F92oKGe3xoir7ycA=;
 b=eJCK8+JOMWHiXSNeLTz1SpuESBtwIw0tQqe6WZya/ncTnjDfuBbzoC+VLm+/vf7vzunv
 lmxdiqi2dtNx/tPjrJiX/K0WUkjz1eN3wAxbAVYny95Xvuu2OLcJdOpO5Swbdx/jrPBn
 EFYpcgogL7/aXP0cebxflmW4afkPcsJd33s1EXVUxUBapSH9CKx5HcUKmA5ytYCwHcgq
 0whJARSOq+3Xj6v6Nayt1tLd9v4H87NCbPa7J2tZAd9k+U+xT9AxBQodfAYPBstfvHe4
 SQ/Rq1rMmOQmzEDHpzeKbTf9oP+g0QuTsy2Q4s44rA04q3PP/sVw1a+hYt7wGweCnwYM EQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 39rqkb4qap-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jul 2021 13:00:14 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 16ECuWOA180819;
 Wed, 14 Jul 2021 13:00:13 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2176.outbound.protection.outlook.com [104.47.56.176])
 by userp3030.oracle.com with ESMTP id 39q0p8dq69-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jul 2021 13:00:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aG9r+AdCsr9ASRvOcJMgmUx0XiQXYdJ99EZqfdXmvbflM84D466AATKS5VPFP2pAPWz8b/nDhG0XlTkoc5KH9oLAToCITdTnWs+pkZQv2qIKcMt94tKOILTPTBpsPqRLXT90J63QAic7DytQ4hl7axXijAm5utnP7jh2axc5OVZ0cn7iks39qm+zphlYBrnqyrTAye5iSOu29Etw/HCp0NMnuPrJlOOLT/kq4mZKytKSu9fhelR4QqDpgdS39i/TvuxgsLe4CHcIinEvvlIpGliSFlnKfuBlXWzm9y1Egq5hz5DENTUXINcC05H3mZ8ZpnQlyKRYXx98yvbqU20b3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AtYSAH4CzUVxxG54tqwQZ2gt177F92oKGe3xoir7ycA=;
 b=FsSAd+JuO/qu7TTfdJSCSBI3DQt/4ETKPKvuS6qiXFRZqeOpgIiJLEy8npqOKYOVoVNkK67oNHpeUk6fENgF1bOyXwhu/NA8VQ8h01uB3Ft5PYoFJHh62AHjo017P+2VXQ4Hsy8ioYUIqWP1st6gdyU/vdLuHqvGd8M3g9dx0lLvmy3y4VsOLOrAsPps5TOKO6GCZL+EwhkIGoBnUfjigHQV0h89q98n1w++EBFUAp/aifh/37nQcBaKbAci2Ub9bgMP2dSVaLkkIjbs4iDC7xKwkmWtxeLdmwsr6MmBRICIsldQ3vjN0Hwng3zQ9+iVLgwLoCC5s/aeCp/HYSCNGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AtYSAH4CzUVxxG54tqwQZ2gt177F92oKGe3xoir7ycA=;
 b=VxDmICKHZa6w37QBrRVrDUIqu+8hYnaDqMfmihlVvtaV7LJ9re7Q9jOk4y0CUsIrMkJS5fzDJKKnrXjIkqdmy4yvq6pj5akK/LzRUmhW9ypefYfOP/IOMUgea43bVMYb238DJr0UCm64/LpQJBaOTdSJbrhmPwEyVLFr/VxxDfM=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1458.namprd10.prod.outlook.com
 (2603:10b6:404:45::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.23; Wed, 14 Jul
 2021 13:00:07 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4308.027; Wed, 14 Jul 2021
 13:00:07 +0000
Date: Wed, 14 Jul 2021 15:00:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: Jeff Mahoney <jeffm@suse.com>, grub-devel@gnu.org,
 Michael Chang <mchang@suse.com>, Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH 2/2] grub2: use stat instead of udevadm for partition
 lookup
Message-ID: <20210714130001.jofa6fcydkiao2zq@tomti.i.net-space.pl>
References: <20210708155558.26466-1-pvorel@suse.cz>
 <20210708155558.26466-3-pvorel@suse.cz>
 <20210713174825.psrixhsnnoii3ybk@tomti.i.net-space.pl>
 <79ce3257-5267-6ac4-0a8c-a32221fceb91@suse.com>
 <YO3lL+LcCeHD33vQ@pevik>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YO3lL+LcCeHD33vQ@pevik>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM5PR0201CA0017.eurprd02.prod.outlook.com
 (2603:10a6:203:3d::27) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR0201CA0017.eurprd02.prod.outlook.com (2603:10a6:203:3d::27) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4331.21 via Frontend
 Transport; Wed, 14 Jul 2021 13:00:06 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: bf6d2c50-e018-4643-f9eb-08d946c74e43
X-MS-TrafficTypeDiagnostic: BN6PR10MB1458:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1458EAA1F5EFA091DEBCA96EE3139@BN6PR10MB1458.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: I1lf2ytX+9V8djxhFcZ79qSdJURJdxQ9b59WQnuv6JgPZH7M/RHaesxRD8CPIXTouXmhOX9dqfhM6sopUsouPAmaX8pqXNeHdJG3342xSCfR1kJ0XpnbQISA1+Zgv0HrABOe9+lYq5LqdOd0DDrhR1y7nxWI8l6+z+3TB6GGz86UMZBtFbSPrU6pzLuZPLp0WHjaSEIosqcQyrQ/0jWS/3yR4/SNMs+4L2MyLwG0CQR8GwvRPnWxAEXhaYWToCu1QTlBaVeF7TEITXIR7JOEBKTnwDkTGRqL3LEtHKLWSXUP2ZVrccv7+BzcSGfouBVYIH8/bZ3vK4unzEBBsp4yDtQR0e1ntBMUIRVXR9/jlseDNOrtgCBS8/lcO+PplVLwCHqDeTOh+kal+78ZXAvB5+A86iGvAdbQDU2wwAxG148iLlSX+EQ4juf0OJUS4azXNhfNso1hkQSyxBl2fTtGbA1/Bh5K+QUkcObpJDjscMv+2v9yMnp/YBgPutG6EodYiCuf8/k3V2/tpsy025GRR9qf9oRZKxWYd25ZAf+W9Prxacmol2aBbHsB/9rlhmCKamd+Gibc7n8gEB4a+9W9O/K52h9DOoh69+5ftt6D2hd7oJNyplzUo0svowoX1ww6SI644QE69XW3nq2tl7YE0q6iGqjYB8uuE+JJ8go6ReX7ZwzbNRwoTY1o2t90Lj+n6gWiHBIO1nEJNCBBmnGknA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(346002)(136003)(376002)(396003)(39860400002)(5660300002)(86362001)(1076003)(2906002)(956004)(44832011)(8936002)(6506007)(66556008)(478600001)(7696005)(66476007)(8676002)(186003)(26005)(52116002)(66946007)(53546011)(38100700002)(55016002)(6666004)(54906003)(83380400001)(6916009)(38350700002)(316002)(4326008)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wsxT9x0z1Kh3c/amHouS/DvjGYvo7hn2IwKaJ1sT8yiqu95EZBdjONAetF0+?=
 =?us-ascii?Q?DSW78js0fwrxwckGbxGAJabDgpBStwTrrpobxmbO30eJmlJWL6OsLOqOIhRW?=
 =?us-ascii?Q?bbyzhQWZ/oloseNyGeEcE1UXJnZisjW51IPhk/0Ec5Z361CYq056OFwR56Ec?=
 =?us-ascii?Q?loD8h5+PHZA+qVhS3jAjTiXZIcrM3ovq7yi5rbB+dXSggozC8fpsiYodUfoQ?=
 =?us-ascii?Q?ng3dxPotqXfyj8yLO804QnAFlrcGQS1lHEZUtQQk3F3Pq4/D4vCrzpD/1Plw?=
 =?us-ascii?Q?WxW+GuUzVuXQf9g4bYzIMMkEsJ0H/s5qgSANECj6dBAmnAnJyB5XWzgt4BlW?=
 =?us-ascii?Q?b98PpC/zmJE9Dvy75Qyq++USIRzOs5jz9MYlS/hxkTdYtaCvdUWQInYi1dsk?=
 =?us-ascii?Q?Ag6jG0gDbUV/HFSF+l1t2BCx14QSZ5uAelWZ4Wxftkq7eWvLtBFTviEEw/Fk?=
 =?us-ascii?Q?ShVgIA8k76C0oFZL1+jEvOwfuUJ3JdiQFxqM+4yGnUDDcG3GaNQuwKX/7U4f?=
 =?us-ascii?Q?ZtD9dNBZvnjtOmbWZYrWLH+r6WYUua+/lcrP6JxWLlqh6LHSHFBRibfsPazB?=
 =?us-ascii?Q?iyuRsChSmJBlw0rOos8cpQX1GYq/GHxe4uztC5v4gxS9Rq2wzW1tIpgUjQGb?=
 =?us-ascii?Q?1zLsrv667q0Nx27GfcaM1KKb/6OZSYSuKP88xCx52T/qHR9UlFqbUiPtm9h3?=
 =?us-ascii?Q?nMcvt9ynwdGE3VbqsCJDGraxbl8IlbnnNZOyGuiB3M1kKa4GRoZ3grw70VOi?=
 =?us-ascii?Q?wl6vxX9+JTa6Q4mkBSYXQbIzT6De1EO9FvVcD9ZOzaJY/1Dt+exxTrH5sxHM?=
 =?us-ascii?Q?xMitRRD/4MZPnI0ej9g2+LV0f7BUe+ylQOWYCVYgI7vKGmUmZjqeh+j8Mp81?=
 =?us-ascii?Q?ODJKC1Qrb5wuv49G+OwfQbxp2w2dDiLJyEaQrEt2VXIUVayG8YljaU/p6DmT?=
 =?us-ascii?Q?j5XR26mIAQhOImkJUoZYvEs81vfj/wDP0NAdOJK0WhUrUzPlduqhL2Z14jgL?=
 =?us-ascii?Q?ompQGdeXAoSajvOwfZHYEYDx6pgdS5DEi+jFw/6hC8m1HIsWMySfgRxxiuAm?=
 =?us-ascii?Q?d4jtY4ywL5AbKTKZKdA4p9P9ENcbMKkHIPFkw04J8Bu2qQaOyoto4Hs3JTUa?=
 =?us-ascii?Q?6yOGOwkbqn7lUEM1pf+zjF7CuZHEoFWZcPCierY+7F4S4KScSzIGe5HNhWJY?=
 =?us-ascii?Q?nljTkoNBm/2r05oe13rJ+v5zS6mwJ8JhUbowH+fho20a+tWAEdzaeHGmMuNL?=
 =?us-ascii?Q?OteB3M8yxrqCNj/T9j1FcwfMg/bg2GrtQr9ydkt/YAKCjjdPh+4Ox2pGpc6K?=
 =?us-ascii?Q?RkMm/UpHKsEonD15eTngYEnZ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf6d2c50-e018-4643-f9eb-08d946c74e43
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Jul 2021 13:00:07.6489 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0AKApzP8l4DHMbGNQlY9/5PoIFGmtqacMasXNybPi/YnVIYidIs6QTxuLeBVaswjwKdEi9Ei7H7yH7nZMDXj3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1458
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10044
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0
 phishscore=0 spamscore=0 bulkscore=0 mlxlogscore=999 mlxscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2107140080
X-Proofpoint-ORIG-GUID: WK1R6fGkZU4h4L0Y_AIozR90Dy2h0kUH
X-Proofpoint-GUID: WK1R6fGkZU4h4L0Y_AIozR90Dy2h0kUH
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 14 Jul 2021 13:00:35 -0000

On Tue, Jul 13, 2021 at 09:10:39PM +0200, Petr Vorel wrote:
> Hi all,
>
> > On 7/13/21 1:48 PM, Daniel Kiper wrote:
> > > On Thu, Jul 08, 2021 at 05:55:58PM +0200, Petr Vorel wrote:
> > >> From: Jeff Mahoney <jeffm@suse.com>
>
> > >> sysfs_partition_path calls udevadm to resolve the sysfs path for
> > >> a block device. That can be accomplished by stating the device node
> > >> and using the major/minor to follow the symlinks in /sys/dev/block/.
>
> > >> This cuts the execution time of grub2-mkconfig from 10s to 2s on
> > >> my system.
>
> > >> Signed-off-by: Jeff Mahoney <jeffm@suse.com>
> > >> [ pvorel: include grub/osdep/major.h ]
> > >> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> > >> ---
> > >>  grub-core/osdep/linux/hostdisk.c | 8 ++++++++
> > >>  1 file changed, 8 insertions(+)
>
> > >> diff --git a/grub-core/osdep/linux/hostdisk.c b/grub-core/osdep/linux/hostdisk.c
> > >> index da62f924e..43dc4b0ba 100644
> > >> --- a/grub-core/osdep/linux/hostdisk.c
> > >> +++ b/grub-core/osdep/linux/hostdisk.c
> > >> @@ -31,6 +31,7 @@
> > >>  #include <grub/misc.h>
> > >>  #include <grub/i18n.h>
> > >>  #include <grub/list.h>
> > >> +#include <grub/osdep/major.h>
>
> > >>  #include <stdio.h>
> > >>  #include <stdlib.h>
> > >> @@ -105,6 +106,13 @@ sysfs_partition_path (const char *dev, const char *entry)
> > >>    char *buf = NULL;
> > >>    size_t len = 0;
> > >>    char *path = NULL;
> > >> +  struct stat st;
> > >> +  int ret;
> > >> +
> > >> +  ret = stat(dev, &st);
>
> > > Missing space between "stat" and "(".
>
> > >> +  if (ret == 0 && S_ISBLK(st.st_mode))
>
> > > Same for S_ISBLK...
>
> > >> +    return xasprintf ("/sys/dev/block/%u:%u/%s",
> > >> +		      major (st.st_rdev), minor (st.st_rdev), entry);
>
> > >>    argv[0] = "udevadm";
> > >>    argv[1] = "info";
>
> > > Do we really need udevadm fallback mechanism? If something went wrong
> > > here for us I do not expect it will work for udevadm either.
>
> > I suspect not.  'udevadm info --query path --name <dev>' does
> > essentially the same thing but with many more steps and the cost
> > starting an external program for every block device.  I left it in with
> > the assumption that it was probably there for a reason and perhaps
> > udevadm on early udev systems did something more special than just doing
> > stat + sysfs path building.  I didn't spend any time on validating that
> > assumption.
>
> As it'd be wort to remove udevadm fallback, I'll stop being lazy and setup VM to
> test.

Please do. I prefer to remove this fallback because it will be mostly
dead code after your fix.

Daniel

