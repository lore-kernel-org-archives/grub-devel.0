Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lb51Z-0001ko-LO
	for mharc-grub-devel@gnu.org; Mon, 26 Apr 2021 13:27:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lb51Y-0001ki-Q4
 for grub-devel@gnu.org; Mon, 26 Apr 2021 13:27:56 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:46620)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lb51W-0007mZ-EO
 for grub-devel@gnu.org; Mon, 26 Apr 2021 13:27:56 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13QHJaLE038745;
 Mon, 26 Apr 2021 17:27:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=ABDh67gqmiV9UTW/lPlvVPG6U1KudhTHmYj3dURXJsI=;
 b=MhQ+bMXjkAo6eDqSadiUb/hpNA3puvOfQAeAVD1jxZHIqeyHZgX00IZ/5cyxK6cpYu+m
 Gwb6YgyOPjRNDM9XKBAtOA3KR4Mgz9yy92WxAxnSoD67d00aZtFvT3VlwaZsg5DHU6/I
 he53stMgNUa9LSBMyzFRZ8NMy+cER6e4WmPQ5RZT5Ruw9zRoEOo5SF3pWn52DV49tWVU
 ZdetejFQjtCccqWMP2ZGioFY8zEzSQYvmHzb67Gfz2Ad3BeufkXhXTozYZiAJXqHgmT8
 behyjAttGfe1ZYEB57dvjN+YFd0hc0BiE8fv88I9jIvK2ZDQ37Z2deRCy8b5k3bh1mWi 0A== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2130.oracle.com with ESMTP id 385afstuaf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 26 Apr 2021 17:27:46 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13QHLjvI190558;
 Mon, 26 Apr 2021 17:27:45 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2170.outbound.protection.outlook.com [104.47.55.170])
 by aserp3020.oracle.com with ESMTP id 384b551aaj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 26 Apr 2021 17:27:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PvjCTx4Ftxt20IELSsrQVP2nN2OCIQbvykuPf7L4DS9LtkLSWVVu8a46VOFtFt+yb9JdD/vk9Ihi6djqhkfbUh/JcieYVwKzGrQmqHVILlBpLhLeR0zb7NrjQ6KHxN0JVbvUsNlQZu8VvWEb6Qf65OVvDuYd+p6EGhbEoFT2SN5NuXD58GRt0WteqnHv6jExnzEvRNIUzKA5ixRCYfcuiBrVmp8gWm37/rMyHsnGQdNna95LeJowD6nrnn+t+M/xXlOR7r15L3SiFE3IWNv9KgwNnyi/47tUux8jdHMiONZW7QAV1zafFQZ/G1PFWBn9kwxmRe7fsy6rb+PBo9nwmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ABDh67gqmiV9UTW/lPlvVPG6U1KudhTHmYj3dURXJsI=;
 b=XH96rueP1cuAeCvzkMRSS5MIv5s91s3fMwTis9gaspuJbvfuIqZdj4sKUiAWu16uR/TPXrJINHmqjVM+5GakneH2K5GWeKwUygCbYUFSO0evsmDUFD7B2OPWaNfDWvk/eDaSuhJQ2/Y79XZ6xPpaXn0JBS2Zb042ADkiit7UnDjbFif0Ldz7ZW+2b2FMihxJ6TeJ5VISwzwBlLTRqJhKxuc9RrcTEbqOeywox6G/y0PPVdWKGcABw88SmaIzOE1Kc54haL9CDGTyfxtvM7zMB/fUl+0Jvw8Q2v6kBC1MAH7xfcDxloAKcgwa8SWF1fkbLYhB03EIl8Q7sLRI6ZtlGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ABDh67gqmiV9UTW/lPlvVPG6U1KudhTHmYj3dURXJsI=;
 b=uq476Thqc44AwAIuv5yGPSfd4PGLn6OffeVD21lb6IlGqh2JVFCWml3GzcZf630bkQMVw+kGbU4tLc0a2ged6V7AVZYdANR7hxbtZU5xTXp3eRJkD0IDLFBNMxaN7ReHA7tY9TJOECAgExQXYHeYYzg20joFnLNvIYOwQ6verxw=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1379.namprd10.prod.outlook.com
 (2603:10b6:404:41::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4065.24; Mon, 26 Apr
 2021 17:27:43 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4042.028; Mon, 26 Apr 2021
 17:27:43 +0000
Date: Mon, 26 Apr 2021 19:27:37 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: [PATCH 2.06 RELEASE 2/3] i18n: Align N_() formatting with the
 rest of GRUB code
Message-ID: <20210426172737.troqzdovnz6qtl7q@tomti.i.net-space.pl>
References: <20210414154813.11103-1-daniel.kiper@oracle.com>
 <20210414154813.11103-3-daniel.kiper@oracle.com>
 <659276a3-183f-e06b-9726-89f70ced1de4@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <659276a3-183f-e06b-9726-89f70ced1de4@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM5PR0601CA0035.eurprd06.prod.outlook.com
 (2603:10a6:203:68::21) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR0601CA0035.eurprd06.prod.outlook.com (2603:10a6:203:68::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4065.20 via Frontend
 Transport; Mon, 26 Apr 2021 17:27:42 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: bf0ab6c7-d5de-4cd1-9e0e-08d908d899c6
X-MS-TrafficTypeDiagnostic: BN6PR10MB1379:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1379AA18DC2255A854964C8CE3429@BN6PR10MB1379.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NsimwrAzDPLR7vsok5FGmCWQq8FYpYSkt3TmI7dlfapW1w7jdaWdMzCqWIwoFSjZf1WoIgmh5twImYgQTy3AVkRizXhDrwJ/azNp4UHpJDcLV1V5+EFjMq5KumpR3quOVEr2rGUMXuNbSI/JG7Db7mHNPs+Ede6QpVhokZRPW8/n3bQWIpNrzU9rT2uh2sDqFnqM+0B2CKJPJL+enAyr8IDn+ZWSUxNKqnOLeJ0iMutgyCtQKjkarZfClm08LsMlbCBpyzoSSeWUMgMKD8GUWW1FX8fU8yeDadKgBFOtopuPjC9kU0E3J+jmirZ8iTlHLHsxOM6+VNAn0MMoHfXK2RqGmh3Kj5Fb8O1pfqfEp1i2x3g28N6T4kH2sx9rURvQ08R4zV1L06AoloBohsX62e1p5Jl4VO42CoFNrkYGbH81Q7O/qIU//c+L4Ir1LrY/sgFiyNBJFgfpp5qehiFsN+Xa68dkJZ09+y7iZjvsOf4MGCwiRBJFoS0I7IxS4NHwtWON7Dy6mJ1WWG8qP4alTKMPZ2NuqxqKdDJHAB1fNWP94CEgfPCqjjKoJCsYhj9G4TryG1+SetXJCHIP3Npi2jekJcCGvhSGsShIfkKvqievA7wjYPr7gc3UZb3CKe5SZPooZEe6bcUKEv5q35vKnA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(136003)(366004)(376002)(39860400002)(8936002)(38100700002)(38350700002)(83380400001)(8676002)(5660300002)(9686003)(52116002)(86362001)(6506007)(1076003)(2906002)(7696005)(6916009)(66946007)(66476007)(66556008)(26005)(16526019)(186003)(6666004)(316002)(55016002)(478600001)(53546011)(44832011)(4326008)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: ALSg9bxqJ6i7pUQabNL6zrWEp9Y5NYpl4szuKOmI593vU+mlBYZ1xG1YDBysWToUEl5uTUoY0udFLO9dWjdEOUHByoLf3SwOrV/UzKDxo+6oQGTD0dD56+piEwcJPy7sFkNyxY7cwLh/AAiQEy1xFrbTY7rDM9ZR5v9FiHywsJiFIKd5PPd/nYFTYma63Ux4eBy4RaYR48CQbKFjAizy8k5hJgEALtnvQBdHTZgxZ+MOFgIBmhqoGPC6zd5h2nQwm+6gG5wEKsUIfnesYcTTlcKgqiqPPQ/y9LKbChRwobibIxJ/jU7HL3efb2OQuxsgr5qkYWFA3V9lPA4w3dwn4E4CfXITSGYYUJNoRYxVxLKJmliOMTYFoQ/byDCF47l4vEuGi92SF2L8gq7DJrjn7jEPnAxBKeGh6xERPaYATYDhsEwV3kHSabTRqp+ya5yhG+YWyWNJORKygwCZhoQ0bdSF10y9u3WuUKL+4kkBUA9uIAaM3SS4N4+u+ILXp9DfqBOfrQC74tzYFZc3fbMx9b02elXS8aPSk1SJ+95VuSBt3tCzQAmeGxDPUNgM/m/aJYUwgt4XIpqojq4rCBwUiiRjhY/gXljjHdjLSuW8YZWNBBpx0qMvIfzsPvMBnhcWmVHfUbEvYOivGIguu1PBevyp3W/WV2h2SxNypxgjDMC03a68bm/SVK3uQRSh5U2BRD1CdT9w54g6jJHiUJm9sfK2ARc34ixiBl1TALDDno4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf0ab6c7-d5de-4cd1-9e0e-08d908d899c6
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Apr 2021 17:27:43.6963 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HPzIEl3uRV5QfoxDXbRli5ArY2B8GbQLQtY+9tZAjGiro31zYfi2PVZmRWcuOrZkFeCVahXPI1CPZOIExFS1yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1379
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9966
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 mlxscore=0
 malwarescore=0 phishscore=0 adultscore=0 mlxlogscore=999 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104060000
 definitions=main-2104260134
X-Proofpoint-GUID: AL0Ls3NC3u_NlUr8jVu-SkKWRAxEN7FC
X-Proofpoint-ORIG-GUID: AL0Ls3NC3u_NlUr8jVu-SkKWRAxEN7FC
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9966
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 lowpriorityscore=0
 mlxlogscore=999 malwarescore=0 phishscore=0 priorityscore=1501
 clxscore=1015 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104260134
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
X-List-Received-Date: Mon, 26 Apr 2021 17:27:57 -0000

On Fri, Apr 23, 2021 at 05:49:49PM +0200, Javier Martinez Canillas wrote:
> On 4/14/21 5:48 PM, Daniel Kiper wrote:
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/commands/ls.c       |  2 +-
> >  grub-core/commands/terminal.c | 10 +++++-----
> >  2 files changed, 6 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
> > index 326d2d6b4..8e98c73cc 100644
> > --- a/grub-core/commands/ls.c
> > +++ b/grub-core/commands/ls.c
> > @@ -70,7 +70,7 @@ grub_ls_list_devices (int longlist)
> >      FOR_NET_APP_LEVEL (proto)
> >      {
> >        if (first)
> > -	grub_puts_ (N_ ("Network protocols:"));
> > +	grub_puts_ (N_("Network protocols:"));
>
> Is part of the coding style that functions calls should have a space between
> the function name and the parenthesis but not when using macros ? I haven't
> found anything about it in the docs/grub-dev.texi file.

As I can see from the code the translation macros are exception from
the "extra space" rule.

> But it's true that this change makes it consistent with the rest of the GRUB
> codebase, so the patch looks good to me.
>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Thanks a lot!

Daniel

