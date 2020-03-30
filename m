Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jIqA8-0004g8-Iv
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2020 04:52:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34995)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1jIqA6-0004fT-9J
 for grub-devel@gnu.org; Mon, 30 Mar 2020 04:52:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1jIqA3-0006Zk-W3
 for grub-devel@gnu.org; Mon, 30 Mar 2020 04:52:49 -0400
Received: from m9a0014g.houston.softwaregrp.com ([15.124.64.90]:37874)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <MChang@suse.com>) id 1jIqA3-0006A9-Ot
 for grub-devel@gnu.org; Mon, 30 Mar 2020 04:52:47 -0400
Received: FROM m9a0014g.houston.softwaregrp.com (15.121.0.191) BY
 m9a0014g.houston.softwaregrp.com WITH ESMTP; 
 Mon, 30 Mar 2020 08:51:21 +0000
Received: from M9W0068.microfocus.com (2002:f79:bf::f79:bf) by
 M9W0068.microfocus.com (2002:f79:bf::f79:bf) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Mon, 30 Mar 2020 08:50:27 +0000
Received: from NAM12-DM6-obe.outbound.protection.outlook.com (15.124.72.14) by
 M9W0068.microfocus.com (15.121.0.191) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Mon, 30 Mar 2020 08:50:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Isz6TSZxksve/POgVWBvzXIDb4ONLI3CEJ7wjTwmwX5ayytxJZ4XhJ5LXSHQWsrYbF4YIE3RuPJAIxEwrlFKHqLG0ONNZZ2qJoBNlNylml7imz3evO4o7IFNnM/vpOgoVTIM//R3i4118BRzylsvHqdcP2AALF4y/sQmjmYHRIZYnabGTo4dI9Y9KGZA1zi65D6Y+ybB6oZBEHtB7MMdZuNPvIZ2kODvS89M4mV7jOrGV/Vqhy+bqOvqfMU7GPRYt4cqTY3Mxiv02g0SLrmsHdkKX9tcaQBn+GguJdthnx7kUTDA/VAOkl90AftTy8mw/V3kdpWbg3q9dxd2w2HkEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sxuw7hhPwz1ErD7pLEgobUcQQ5kv7Pb/RKh7eeD50Eg=;
 b=XRoVkQs91iktM92lcTtA3s0q/LbRKQ0JTaYRRwYuz/qHAIqrQGRkg+eQS1kTF2uOxkD0QmVmFNaVFdzyUBAEdT6MEvrpXSinm1MW/kabackxA0dNxBwgE17n/ZuqGEl9Ujybt5j9qLz9V0avirYpQgxBSGg/7vuLqnspBQDRy4lnS8MxWCxQrIqpz4rJRpDSTOWsp8egaPflrv4cvsHUAQCFNewygA9afCCmQnH9Zllc/g81vUN5gMfG8prldq0r4CXx4/x7M9G1Xvl7NkR80la+gKNeAahvoibuqMiBfxMQd3CDgi5rUbhQQk8Uj5dQ1wIpHLDqg8IRNYrN/PU/Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
Received: from BY5PR18MB3140.namprd18.prod.outlook.com (2603:10b6:a03:1a1::17)
 by BY5PR18MB3281.namprd18.prod.outlook.com (2603:10b6:a03:1a7::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2856.20; Mon, 30 Mar
 2020 08:50:24 +0000
Received: from BY5PR18MB3140.namprd18.prod.outlook.com
 ([fe80::a404:f256:fbe8:c2d]) by BY5PR18MB3140.namprd18.prod.outlook.com
 ([fe80::a404:f256:fbe8:c2d%4]) with mapi id 15.20.2856.019; Mon, 30 Mar 2020
 08:50:24 +0000
Date: Mon, 30 Mar 2020 16:50:15 +0800
From: Michael Chang <mchang@suse.com>
To: PGNet Dev <pgnet.dev@gmail.com>
CC: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
 <grub-devel@gnu.org>, <pmenzel@molgen.mpg.de>
Subject: Re: fs/ntfscomp.c:82:11: =?utf-8?Q?error?=
 =?utf-8?B?OiDigJhmbGfigJkgbWF5IGJlIHVzZQ==?= =?utf-8?Q?d?= uninitialized in
 this function [-Werror=maybe-uninitialized]
Message-ID: <20200330085015.GB6065@mercury>
References: <bb19a213-63ee-3eb8-463c-3721f01f981d@gmail.com>
 <67da1ace-cfc0-ac9d-5f65-5aac2ba38ca2@molgen.mpg.de>
 <20200326103901.GA31860@mercury>
 <7c3d6f54-acd2-46a4-7f16-8a79a8309b47@gmail.com>
 <20200327144519.cjmiftxrlaa47r4x@tomti.i.net-space.pl>
 <88fbedc2-3262-50c4-601c-5a3ef6047dff@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <88fbedc2-3262-50c4-601c-5a3ef6047dff@gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2PR0401CA0006.apcprd04.prod.outlook.com
 (2603:1096:202:2::16) To BY5PR18MB3140.namprd18.prod.outlook.com
 (2603:10b6:a03:1a1::17)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (36.226.140.151) by
 HK2PR0401CA0006.apcprd04.prod.outlook.com (2603:1096:202:2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2856.18 via Frontend
 Transport; Mon, 30 Mar 2020 08:50:22 +0000
X-Originating-IP: [36.226.140.151]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2ed2ad16-bbf3-4ee2-7e45-08d7d48762b3
X-MS-TrafficTypeDiagnostic: BY5PR18MB3281:
X-Microsoft-Antispam-PRVS: <BY5PR18MB32818861A6F563647ADA3BD6ABCB0@BY5PR18MB3281.namprd18.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-Forefront-PRVS: 0358535363
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR18MB3140.namprd18.prod.outlook.com; PTR:; CAT:NONE;
 SFTY:;
 SFS:(10019020)(4636009)(39860400002)(396003)(346002)(376002)(136003)(366004)(956004)(1076003)(316002)(66556008)(8936002)(66476007)(9576002)(6916009)(6666004)(66946007)(81166006)(81156014)(86362001)(2906002)(5660300002)(33716001)(52116002)(53546011)(16526019)(186003)(9686003)(6496006)(4326008)(26005)(55016002)(33656002)(478600001)(54906003);
 DIR:OUT; SFP:1102; 
Received-SPF: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EXszDZN+gyQgB/vMMvyFzLWRPPCO2Hmpf00LnLL/0cI5VrnG8IK5ozgvEatjQkD6kuz6uBxbYKQXXJBayiOS5F2W4mdiyUd/hqFhDpyJI+kiYmWgk8zXjpiMOozI0sGaEEmDzrCVsPO5o/MLAmHYBZZcXOxZrT/MjeLhzeaVU3o0t5DFuvzX8rG/wssJHt+YL65iab6962VXPoShtErqyFKMrVtaj+okuVVU+dwlypCNpaG1JE0qrJI/+qo7pXeyg0XC89vae5JlTDZTIcA/4k2DWbczxZcxTm84lin52EYFtVDsFz0OJBNZu2DKXoewVxkhBWpEi1HIzhYyQnZ1kW3fKWSRhTA2ASHCUedEJ1Zx0tAHOo2QAkNCK9SY8lhCxLznoZqhAJ9cZjgFDedlSMhcfVIfpgevhLjtKQj3XA95YVBhjHq1siyuZac+YjQ6
X-MS-Exchange-AntiSpam-MessageData: cefGzuILzx9NByCslrh6XRMWccu+ABIzzTkvl/0+XPLjDJBSXtraAXy6SA5DlEeCKWxtWubET10mNyE5UIb8Cy29J1lpdy3vvDEezpCJs2ELPUt386wAeZMP6YJLFGcivJCStz4o/n/SUGXoVvfXDg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ed2ad16-bbf3-4ee2-7e45-08d7d48762b3
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Mar 2020 08:50:24.0327 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +ppbmvIOknRsmM96tzdST8I7ChKYzlRPQ+Rl3KFb5B6qPpuITK4auwdBySyfZL2f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3281
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.64.90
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
X-List-Received-Date: Mon, 30 Mar 2020 08:52:51 -0000

On Fri, Mar 27, 2020 at 08:38:04AM -0700, PGNet Dev wrote:
> On 3/27/20 7:45 AM, Daniel Kiper wrote:
> >> _is_ a 'clear' env expected/recommended/required for a grub2 build?
> > 
> > You control your own build environment. So, if you add options which are
> > not supported by the GRUB then there is pretty good chance that the
> > build or generated output will fall apart at some point. However, if you
> > think a given compiler option should be supported by the GRUB or even
> > used by default please provide a patch with good explanation why we
> > should take it.
> 
> sure.
> 
> builds using opensuse buildservice online are currently failing using 'default' build env.

I'm using openSUSE build serive too and (with the package maintainer's
hats on) I am sure we didn't use those build options/flags you were
testing here `as default`. Neither I could tell where your build options
came from.

> atm, that appears to be just to due to the patches, discussed here, not yet landing in release used.

No. I don't think so. Simply you should go check your build options, not
the patch here.

Regards,
Michael

> i can't yet say what, if anything, of the default _flags_ in use cause a problem -- need to check again if optimization, as causing a problem here, is among them.

> 
> >> if so, does this need to be handled at config time?
> > 
> > I am not sure what do you mean by that.
> 
> just a simple check at 'configure' ... e.g. if optimization is set, raise an error.
> 
> thx
> 

