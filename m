Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l2bHT-0003qE-BR
	for mharc-grub-devel@gnu.org; Thu, 21 Jan 2021 09:49:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42252)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1l2bHS-0003or-D3
 for grub-devel@gnu.org; Thu, 21 Jan 2021 09:49:50 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:51936)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1l2bHL-0006F1-Vj
 for grub-devel@gnu.org; Thu, 21 Jan 2021 09:49:49 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 10LEirnc077786;
 Thu, 21 Jan 2021 14:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=+ZoUnFnab2DRforSV2I7iod1W48QPftPgWkRqB732r4=;
 b=EoX8bjiUQbnVqksZxcD8JqoLmXw9/lxNog3QEvkIG7HCBvJHUHFUbrj9XwRg/YVHbOx/
 gv5og6Ic4w0HXIg33bwVEvVVtNeLA6ihzO71QH6w4NzAm1mDIp7XKur239Kg/bsnnYys
 4MHEV0clavbqlgo3xzJKLvhmAnFbTwoCuAa0pgtwD9YubU6i65toAK3hEsmqP8htpDL8
 9dQEwkMLH7rvwONOKYd+BYo4wpTGR9FHxKKUMZGMePwhSImy0V2/8vLiq3iOf4J107Yx
 twCLwfWe+iId0pbkscJnpdAW3mPIaMVRiZqilkcJ8juxENuXJabf8S2PtHIPEHSfU3J0 ag== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 3668qrfp3j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Jan 2021 14:49:37 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 10LEjkxU071393;
 Thu, 21 Jan 2021 14:49:36 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam08lp2044.outbound.protection.outlook.com [104.47.73.44])
 by userp3030.oracle.com with ESMTP id 3668rf2sdh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Jan 2021 14:49:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=n5wEMCqh1oPfveVu5PnD0EfqdRmDJUsV/w/gOD3rfe2gtH9tvfZPtrIDvkt2bsAmtPanbsFuBBX/uPjUJIBtYffe4/DdhdaQ307ZtXGLiGXQLMmqfupVBMpJQfBE4jD0wSzfEDGIPRZ9RLR8fv86Wsdrj36mZT0r3hQQWtWx7hFQIPJUY1KngmrtLT2c3EbzoyjtR/QwC5pdVg5306/sC4EVkxgbZQZqYELAMc/DlfwL1unpIVV5h/SnTpCJ8gdpUasMVBkQLtixsnESZIT/p6mxBtU3UnVn9vYw7mUl8eIaoYT+Bkf0v40U+jrMk8DiqwMPgfYw1z4foUBM+RfGFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ZoUnFnab2DRforSV2I7iod1W48QPftPgWkRqB732r4=;
 b=GvT07JOsBWasefS9zHzIqc2Jf8pDcqpP7mAxFME0nopF2dFMrMaLNNyj8/OmZklQcsUlVQuKk0iz/NDd5am8hExmucq7W4ksVjO8Lb3kkwCQunqb2RU2EGss5dDZ4fppEK2gVSAkGVi4xKuCexNmKudqV9fMY64Bhnhvm8/gMRfo0xbMKXtV3VobAyQp1dc7RQS994u/gFIEfMbhCWL7UcScgvdrdUY4ApdEMW4t53MuHJ69WAjxj31uSYX72dkyZnoB9QzSXHv6ZGFdCcU+ZLWx9KPEloMxuiJT090UMgr08BxcTXTo3HOx9thLaEUhcVXXBAybRtdP978iL3NoCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ZoUnFnab2DRforSV2I7iod1W48QPftPgWkRqB732r4=;
 b=Bl5Hj5yiCx+SKtlybbgDkxxqqSlEKrbf3mFEdAtrR/Y02fqC8sDbq/ZmGuyJX/P2WS7tgSx9P5mkRnovd8G4kDtMPDiHe8wJK+mPsHOVMMD+ob5w+nfee54Slt4Zamf8o7txW+2v4qAqSlFt56oROBH8bkvCLe2xOz0PlXkumcM=
Authentication-Results: gmail.com; dkim=none (message not signed)
 header.d=none;gmail.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2084.namprd10.prod.outlook.com
 (2603:10b6:405:2d::25) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3763.9; Thu, 21 Jan
 2021 14:49:34 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::cd38:2bd0:a5a8:64f2]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::cd38:2bd0:a5a8:64f2%6]) with mapi id 15.20.3742.012; Thu, 21 Jan 2021
 14:49:34 +0000
Date: Thu, 21 Jan 2021 15:49:27 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <petr.vorel@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>, Dmitry <reagentoo@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: IS: GRUB release cycle: WAS: Re: [PATCH v3 3/5] argon2: Import
 Argon2 from cryptsetup
Message-ID: <20210121144927.4jleinwnstmevcpk@tomti.i.net-space.pl>
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <20210119000758.GA178434@pevik>
 <CABqXoSd6joYErmLK8XPe5pt4Y_CNyFdtBdaLR8UNOfkRsGMPKg@mail.gmail.com>
 <YAbZR7Qvia/MAuVE@pevik> <YActD8jHwAHsCxcI@tanuki>
 <20210119193103.GA44793@pevik>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210119193103.GA44793@pevik>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0201.eurprd04.prod.outlook.com
 (2603:10a6:20b:2f3::26) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0201.eurprd04.prod.outlook.com (2603:10a6:20b:2f3::26) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3784.11 via Frontend
 Transport; Thu, 21 Jan 2021 14:49:33 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 14fb1ce3-9879-424b-cd14-08d8be1bc461
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2084:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB208463D643FB08200A3675B8E3A10@BN6PR1001MB2084.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 35irvf3ZQeSNTtDojoAqgPV1Ikp1iDcxuBg8PI5uE24u09rBjlhbAiAEuz9F5hMiEbtRYxtRF5nFQN1tpNo8eeC/ig/Ula6ppGDTJTiGeS1+3JLW+7DUwWnfLD/Qx6E/6C+meB6ycwuTaI+lP6icYo06OboB2mInNNXYESTfMR8sLQ1W/82LtIqGezUSj7JEIZzA+krVpbjywTHy9WNAsGsLj45/Uq10VBAeqcIxLSyY+t0b5gNjO5mmkInBCTI0YSua6aauRainQgLSmRSA9SZry2xzkbrHmUwkebOLKGB4xktauP/Yga1+o/6UaCW5uJhvROjilbqXwyjd7BPaYpxuQOWybPHi/fOG3W7yDcROoPO2lwZncREh1PP5IA9aIk9tytytw9k8OIy5ao2/X3TU2Ihtsu5CNwOx7sM6S6Mte8gIebDolJ0Hye2V6Qaxy1GESNttOXcXMoHRZNQmlPk03kAV6JRH5FqUE0psewJwjZwIsNv7uHm9oLVRjpFXSAZFWVOgXXFb+sLw18vw1w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(376002)(136003)(39860400002)(346002)(366004)(478600001)(4326008)(55016002)(6666004)(9686003)(5660300002)(86362001)(1076003)(8936002)(6506007)(66556008)(186003)(26005)(316002)(44832011)(66476007)(66946007)(956004)(16526019)(7696005)(6916009)(54906003)(8676002)(52116002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: L0TFKSchcPtawm6ZwGGtgp5/XdsXvIIFMZzlAbM0v3ynaYvBR9owA7pWaMqDzS7nkgIQTPRNdyEDoB5fATcfJnSDNixvxpuU+ZMqklL0q+WnZlGq+d02taFh/FjJsJHQt74EOZ3TLt30Rcg2O6Y2SuE/O5j9xx+Arqlh4t1bWDZekGp8Tr7HB4u1FPJpcitFbjv2J+uoyQ4C/w5t2jGIkMgJcQwxTUE2YvDj+rBkjcIG+A7yIAoKMa2mULEmJbPFjxyX0o+vCYJau8+hGEQbRZMk9NSPLIGa3lpKNfvL90Jgz9i8PnunpHFNsg/aWi2ZttLRNYRdMFDuFmcoFe6NJZngzys1BZvx3HUAyJ42D4q+BfoY2SAV6CoJ7thsLLsSgqQtWBPVjlRqFRcofgRucRvv2utC7N1a8mo8gwwAQg8pzDyBLogc9cCDAYHXbqGe+7bB2NtE3BL/Gx3uMFWfH9R+1IFilBK7Yvdrcbnh+3zeTD2aYo8Bhw2blO5GeQaAZ/kFbfvZIH68A2i54cGKAUcAYoo52Hmg2wcsacKOSRAiHUHxwTza596NDJoWB2Z4QCizbrl1fUH6VZLnIMMS2Yiz+vsFYIEnjysp+7INnuCnhtjGqXrv/LH+KDN+fMzAchl7ZaLB95HEVy5G+r2JGBVRoD1astwk5S3nkjiwbr37Ch4hNfbOBVQhIaiCaW9mHivoCmyMTyzl+1LwgEvZToZo/x7vCgx8gpL0Si39nyw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14fb1ce3-9879-424b-cd14-08d8be1bc461
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Jan 2021 14:49:34.2989 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Is0iT8FrdOVZRrCMfKyyJ4ICYQh2mGjdiHxZjxW1VfWofaCnFLT4qReBETYCgmm7Koja67Cmarar8jCZfjIE3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2084
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9870
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 spamscore=0
 suspectscore=0 phishscore=0 adultscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2101210083
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9870
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0
 suspectscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2101210083
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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
X-List-Received-Date: Thu, 21 Jan 2021 14:49:50 -0000

On Tue, Jan 19, 2021 at 08:31:03PM +0100, Petr Vorel wrote:
> Hi Patrick,
>
> > On Tue, Jan 19, 2021 at 02:06:15PM +0100, Petr Vorel wrote:
> > > Hi,
>
> > > > Please try to build only for the "efi-64" platform. (not "pc")
> > > right, I'll test it, but we need to support also legacy bios.
>
> > I wasn't aware it wouldn't build on the "pc" platform, but I never even
> > tried in the first place. The patch series definitely needs more
> > polishing anyway, but thanks for making me aware.
> Thanks!
> One more note: "Argon2 not supported" is not shown, instead there is
> "Invalid encryption" printed later in luks2_recover_key().
> It was trivial to modify sources to find it, but that will not be user friendly
> for users which will run grub2 from distro package.
>
> > > BTW as Argon2 is the default PBKDF algorithm in current cryptsetup, Debian
> > > installer (and probably other distros' installers) uses it and it has to be
> > > converted after installation with Live CD / connecting HDD on different machine.
>
> > > Therefore postponing Argon2 to another release means users will have it in 2+
> > > years after 2.06 release (unless distros backport it).
>
> > That cannot be helped, unfortunately. The current release has been
> > taking far too long already, and delaying it even further will
> > completely bar anybody from using LUKS2 with GRUB in the first place.
> Sure, understand.
>
> > I don't really know about the release cycle, but personally I wouldn't
> > mind to accelerate it. That's only my two cents though as somebody who
> > hasn't been involved in the project that deeply.
> +1 (that would allow to greatly reduce number of patches in distros, but
> understand the lack of maintainers time).

I hope we will be able to release 2.06 in 2-3 months. Now I am looking
at cutting rc1 shortly. Expect it in the following weeks.

Definitely I do not want to make current release cycle a norm. I am
going to work on improving it after 2.06 release. I think we will be
targeting something between 6-12 months.

Daniel

