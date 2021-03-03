Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHUwe-0007hl-4X
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 12:05:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34372)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHUwb-0007fK-Cz
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:05:53 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:33056)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHUwY-0000D0-8R
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:05:52 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 123GxeVN133702;
 Wed, 3 Mar 2021 17:05:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=kW1imbopteoPMm94WIJqDZR1UoINTXF4NxF7VxCgphY=;
 b=AhrZXyEZc7A10O0ThkpdvydWSFj+OTT2ipuCSxLqSHmnGdH1qetdYOwN/fOoiBmukCSl
 7lhUiqHmIuiM5Mst3BmtU64dX99vG3sDJyX4cMiUDblMBSiTIDA4Xi3l9KkPwE4CP2is
 NLqB0dugfwrfgJmfd+NBbg7wuo+fsLWYHApxahVMTW35vV6jzcxzIiegSJOC87WZ+0ad
 h1YaV6b1v6kOHV2I5U8ORYg76YcAPieNb1mWmFBhiDX+kPQUJOi4IcCzGCOMZXX93XvM
 5EymHn/mj35JZ9jZLlP0iuLjUlDOJIVk2S6+GVx/JNM2XuyuHygaDZMTEXpVjfKuNAo4 hg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 371hhc5kdj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 03 Mar 2021 17:05:41 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 123Gt2I8156526;
 Wed, 3 Mar 2021 17:05:41 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2105.outbound.protection.outlook.com [104.47.70.105])
 by userp3030.oracle.com with ESMTP id 37000ypxkk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 03 Mar 2021 17:05:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OLoot8dUHanwcSCKH3QchFPvEypKAoGhFRhmkW1i+BU6Hmc7eERRXo1S40T8jYjA8B8VeGf8KWJwOKbTLAEypBWNbgEO2GYMk17lhcQfuLwF4etxlRa6Y3cZ3ivjchuPlAZ9Mxg/MO7RAljnkfFJUAnCa0YpYosUxBRCUEdGliQt7tnC3r91bLbrbam0Z0XWk41i9NeMg1HLg8mVSPcBvMXfw/xMWfStnz+T9JPW+gTy70zoR63InQ+gtw2gJFna072T1PaYYURnmUScMmjLzsrSl2pctMvkJbWi+2LzeJa1viWtmicnBakSoLdtCSNTlOd1U9ooNfqgsMs0pFtG0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kW1imbopteoPMm94WIJqDZR1UoINTXF4NxF7VxCgphY=;
 b=PmzviD96u+DAIAgIRQiMyMFJ78r4nQoWkL0Rv7Zm+JWWQKR5Ba4Dnoq6/m5agHFV0g8XoDLbiYHWh2hQQcdxTUs+hVfuFwQyCqrA53oyqPA4F350ZXOXAUm5mRyyqyMq0JZWg1rWpJQEopnpK2kCdSwgtnvXvPy9APZ3JXC9fGzH1g+okfMusMDFGwF+1zVHWddKJgCJEou+cuOo9YviO+59n/MuwfisFWS45vMbHRjtBB+HUHoYan8bx+mYuHi9nzvSC0vB997rCeHRmgJYvdvjNhX2nnm0/QbGMBfJz6s5HJXLwedUPEQ0htcI8ekVOuieDL6/tkiYH4qWWFsrGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kW1imbopteoPMm94WIJqDZR1UoINTXF4NxF7VxCgphY=;
 b=qYqbODhyP51X2qdRpITHhSukmtaHmvZtIvLBRdvbYsQ8vU3KF0JQHusnlILvFNi1e9xU0yohRUv2DUvLu/n69W1TkocsEGB9ZSiuZT2dhIZyT4Ew98AE9AUlYvTbi+GIc9OR9JQm8T/n3zn030WbXNHd9undFqpAt0XQ21e/GTM=
Authentication-Results: molgen.mpg.de; dkim=none (message not signed)
 header.d=none;molgen.mpg.de; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4933.namprd10.prod.outlook.com
 (2603:10b6:408:125::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17; Wed, 3 Mar
 2021 17:05:37 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Wed, 3 Mar 2021
 17:05:37 +0000
Date: Wed, 3 Mar 2021 18:05:29 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Glenn Washburn <development@efficientek.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] disk/pata: Suppress error message "no device connected"
Message-ID: <20210303170529.7axi5jk3qycuvua4@tomti.i.net-space.pl>
References: <20210301193628.295929-1-development@efficientek.com>
 <b46f5a28-027a-b80a-9d71-6bf314a59355@molgen.mpg.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b46f5a28-027a-b80a-9d71-6bf314a59355@molgen.mpg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0184.eurprd04.prod.outlook.com
 (2603:10a6:20b:2f3::9) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0184.eurprd04.prod.outlook.com (2603:10a6:20b:2f3::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3890.20 via Frontend Transport; Wed, 3 Mar 2021 17:05:35 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b730517d-6bdc-48cd-8e91-08d8de6690ce
X-MS-TrafficTypeDiagnostic: BN0PR10MB4933:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4933CD85B0CE014A457A37CBE3989@BN0PR10MB4933.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NiPnJL7ixbenIAzplhSvnqBo2G89aL/9O/NvUoUGd6AM4fVNto97z3voyxbFDnKy9QdfwBETTxxTgUhTRE3mKWjW2QiybmBBmw9qAZpZEOB425VjN6fJ7GFEHSZFuEaZ32bJhHqgQmgIqsofEITAfb/yTmL0GUyUzRVlOiCb26W6zFq8b2NLRaBZx2DPCkYCvDEeI326GxvwJCvCO4dRH5tb8VJf3lW/QYqWlmfcQqGE6FXwPbcSyJxkJbZ2dkwcg0jG79ewypiARSUaatOf3FVTOlUdVp/MR6vfPwZsKD7UNByCc4MpDMlbvl8LDA2IhEmod12uyPwwQotjCtfKOSkLNpB7PjiqSzmY4T2usywU13hAXy9WJvuHMeCY9XIJWsGwL9/tKJxDgX8bbpTraGNl6cDzF3tL+t0Pmq3tp7qSKolpiTBhhI7b+xkovwJmNgQDXJ6w0F/UiNiOQuZ5Lni66wu7IQHlH13e9sSV+K6o95dpWmxHADbZ0LitEGDII1RGDCj9h3rzRfAxybWsng==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(346002)(396003)(366004)(376002)(39860400002)(15650500001)(6666004)(8676002)(6916009)(66476007)(66946007)(66556008)(55016002)(26005)(16526019)(186003)(5660300002)(1076003)(4326008)(54906003)(316002)(478600001)(8936002)(44832011)(83380400001)(7696005)(956004)(52116002)(6506007)(9686003)(2906002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?n8YZXeTLSWAx4MyShWNtUMUgUBW/onboK5qrygRsAyz1U+p17x5IL0w7123U?=
 =?us-ascii?Q?JqTpEjZt3nR1VxULeVnGMom4A6Iijg5Za7VsZu+1ckIFIT2057wl5D5n8Hf1?=
 =?us-ascii?Q?/+HU46JOJTdnYaFEKCFnaErJJOh5mgy0uw2Rc5LXIhm66lv+amn5bRe8bSiA?=
 =?us-ascii?Q?Kz30kigkhHajq9V0eEwTTHmeqG8+XTor2L8DX/31Kjrg8J0Bn0uDSu1Aw1H9?=
 =?us-ascii?Q?FH9lWDRhCrayUmftJd5WNnycU8OXbtJphaAuMLJhcvPm0xUhTttrMPTmRsNw?=
 =?us-ascii?Q?ZAcayYI96CyIaJN6jZ8DrbmII4woS/RTWxDBDSASaL3qr8sju87Fn7LuC381?=
 =?us-ascii?Q?7/fslPrSxGWA7FQlhHjv5BKQFLtboFMMGklMZhjBik1eA/mrmTgUQhXjotE/?=
 =?us-ascii?Q?B4cidUzEWI3YrXO82ihwPeL4d6t+ZLUBSboiQwY1Tk31ojquIj9lHdpC9zo9?=
 =?us-ascii?Q?KA2mjs7n/kh1s9+rdaThtxkXnyXEEmu6F6Rl4BCgOE/MtbARLh/2GP/WbtBD?=
 =?us-ascii?Q?c2ehygO2fKvDr/jQrJAcVok8KH7RYu1m89kj9H8pIfjU8hQqIUfmoBgOM98y?=
 =?us-ascii?Q?p60Qxp6UBaocwwJwQC46yLFHlaFr702PXDW2ZTBTGNtn8cC3wNqwqwcoCjUQ?=
 =?us-ascii?Q?iIreK2kKFG3BHRoKiDToFeuryboCCUt0PpvKU8R56UpAoX2WZr+DN/ig4dS7?=
 =?us-ascii?Q?a8hX6nmAfec2cuN4tNlgbuMA+bAm6xJPN1yEQi98hGa/+Sb7JbFZKiOnolYK?=
 =?us-ascii?Q?lRLh//G557AxFN0QPkRHN6QhWKQR87vO8HJaiY7mwPrUbZXpqm4cBpcOfpc+?=
 =?us-ascii?Q?URq1+lo5ZcMlazP/WrzykX/2sFxwqSWxqI44ePerTmdkYXWdhFWKTSbbItgA?=
 =?us-ascii?Q?bHeyuJo1NNWCn4XYMcp6ODkgAyOFQYZxs6/zyY0BSmatkTRM8UEdJ5LSNDFw?=
 =?us-ascii?Q?jwciWKWOGE91V6sLpKKA53ZqXQv7zXBzYWzEpPCIoaiK+q23BHuAF8MSfuN0?=
 =?us-ascii?Q?15b2aahG1KTnxVpDH6EYosbetSdMVPZ29tZe6u+9f7VGTl8fq2x2XwomKd5Q?=
 =?us-ascii?Q?VilGWKxv4nlF2AgwMia6w3390i2xkmc89gDGbIfFAdecjRlhnypegjV0TwGX?=
 =?us-ascii?Q?Pp3tl5imdV+KNNgnOWv0IZRtWgsfsjLGUFf/z2tg+3K6X3pL8iJphrMhP8O8?=
 =?us-ascii?Q?REEPYW1lzkkBSZlBGtsUnhQhHf2Y6oWf+Ie348okxmsaI7TNR6Q02leYjA1H?=
 =?us-ascii?Q?vrUyXNfVkDaXmvlPIc4iNEduJsZ0Xqj/4JFjXlozcwUJjhBBSAFgtw1OKgHi?=
 =?us-ascii?Q?l5j98lJ3ZzM9j4/0NXcsRJec?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b730517d-6bdc-48cd-8e91-08d8de6690ce
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Mar 2021 17:05:37.5448 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uOoauWxu4E+Mr0ZYvwG71I3jPmeGkWK5r6eZh2SBdRLCRUawlV3r1aNM2e9nz3v96gK9ry2B7TMJ1zYir8zgZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4933
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9912
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103030123
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9912
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1011
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103030123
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
X-List-Received-Date: Wed, 03 Mar 2021 17:05:54 -0000

On Wed, Mar 03, 2021 at 07:23:40AM +0100, Paul Menzel wrote:
> Dear Glenn,
>
> Am 01.03.21 um 20:36 schrieb Glenn Washburn:
> > This error message comes from the grub_print_error in
> > grub_pata_device_initialize, which does not pass on the error, and is
> > raised in check_device. The function check_device needs to return this as
> > an error because check_device is also used in grub_pata_open, which does
> > pass on this error to indicate that the device can not be used.
> >
> > This is actually not an error when displayed by grub_pata_device_initialize
> > because it just indicates that there are no pata devices seen. This may be
> > confusing to end users who do not have pata devices yet are loading the
> > pata module (perhaps implicitly via nativedisk). This also causes unnessary
> > output which may need to be accounted for in functional testing.
> >
> > Instead print to the debug log when check_device raises this "error" and pop
> > the error from the error stack. If there is another error on the stack then
> > print the error stack as those should be real errors.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >   grub-core/disk/pata.c | 6 ++++++
> >   1 file changed, 6 insertions(+)
> >
> > diff --git a/grub-core/disk/pata.c b/grub-core/disk/pata.c
> > index 23eef2be1..b15aeaa13 100644
> > --- a/grub-core/disk/pata.c
> > +++ b/grub-core/disk/pata.c
> > @@ -331,6 +331,12 @@ grub_pata_device_initialize (int port, int device, int addr)
> >     *devp = dev;
> >     err = check_device (dev);
> > +  if (err == GRUB_ERR_UNKNOWN_DEVICE)
> > +    {
> > +      grub_dprintf ("pata", "%s\n", grub_errmsg);
> > +      grub_error_pop();
> > +    }
> > +
>
> (The indentation looks wrong in Mozilla Thunderbird, but applying the patch,
> everything is fine. The non-changed lines are indented by two spaces too
> much.)
>
> >     if (err)
> >       grub_print_error ();
>
>
> Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

