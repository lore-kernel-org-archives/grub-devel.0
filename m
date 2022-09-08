Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oWCN9-0006OC-S1
	for mharc-grub-devel@gnu.org; Thu, 08 Sep 2022 03:54:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55728)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oWCN8-0006Mz-3M
 for grub-devel@gnu.org; Thu, 08 Sep 2022 03:54:50 -0400
Received: from mail-vi1eur05on20605.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::605]:37855
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oWCN4-0004Al-33
 for grub-devel@gnu.org; Thu, 08 Sep 2022 03:54:49 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EYdWHpXUZrmXk0ROtHKLICI42+wWFchO3wHSuME6tb1Rtc7Wu2J7wBdSvBteZ3btvgZqje5WLmxjAg0NBZxG1npfTXAyaPGRwBCiZtygYKYjcaIknjW1nHvc7TimH669ko7wDmjy+WGdzNZ28gwOOF8oLRoNjV+uAQ3Hazq+fsy3xhJ3kQOvntUFgb6kDkAQUa3b5jAyKOJjgOfPfPdEFeuDrud9KbLuj1SYiLQIKbPQZTkAHj2aRR2Vv6kgkEFKwOMDSpSOEzIkCJtMVL46HoIEyAuM3l8oD9jkJUYTRbGQ0dq3JHkUd6Hp2spfqmqGncTDWEFQVeaFQZKH84/nzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=crmqcy2xjY9L5xKNxjL8nK2Eb0ymM/zshYQMRvr8JuY=;
 b=mNt/qFzXTIosu+jRX9P3H+I6OrCtiTCzoaw0rxc2VqmBHB+XRhHFCiuH639Bu0B4tKLG3xD6pgUOFXfUnD+MuBFHtC99NYt+IryVLOGWHzEeC7ygrAqZilbrcJiZYdsEYkDDQ4RQo1D/PqJF+WIggR/bbo7BXwJ6DA15fVuvF7TgqiOoAm75zU7McnthK4dhbUat06lIng4jnOzunzlbHlgbFen3K/tLO2vRnpK/Oim5gblQ8ah+gl2EUEnFsbBlYMVD+275RmDVfM67qqJju/7Py6hACCXZ+HGM41QU8umg8sc/F6Hod7p+4X9dm+WxRJV9pr7AJNslrGjaKolkOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=crmqcy2xjY9L5xKNxjL8nK2Eb0ymM/zshYQMRvr8JuY=;
 b=z63EaM0y4DUT42K+u+d6TPOV7fIo4bED/siCvTwXeiqOVwDVlOzquWMED1GdjoD2adp8BAECDErzhPSSDpFBUk+6rYXKPwUm5QYwl9QWIeMM6YVmmtHfVRPa+/fw2p3bQkJD0InQ56XhnZYDJrhnXW8ga2K6SHuuYnf7xXAUVzAuDGb3thPiz3ZgZEwBu7YPDTR18ZSZw+lG/ibrEUdrdKXZtFAJYjp4we3OemfgN5cXdA2WDP1STDNyIViRXoXd7E/GrjXX0S3ib/Q82p2PYPZ1CPFLEt5oQhd/gfe+AoKpRi/SxPUvqhk5fzGq7Q8KBB9SbjVKSDjUppWBaep4vw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by VI1PR04MB3167.eurprd04.prod.outlook.com (2603:10a6:802:8::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5588.10; Thu, 8 Sep
 2022 07:49:10 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5612.014; Thu, 8 Sep 2022
 07:49:10 +0000
Date: Thu, 8 Sep 2022 15:49:03 +0800
From: Gary Lin <glin@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>,
 Luna Jernberg <droidbittin@gmail.com>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Marcel Langner <langner.marcel@myiq.de>,
 Hector Martin <marcan@marcan.st>, Patrick Steinhardt <ps@pks.im>
Subject: Re: Slow(er) loading of Grub starting after commit 887f98f0d
Message-ID: <20220908074903.2pyzdjdi3uyxiim5@GaryLaptop>
References: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
 <20220902054528.uzdd4ite7ohncgtx@GaryLaptop>
 <20220907162107.zov2yixqtaswnxju@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220907162107.zov2yixqtaswnxju@tomti.i.net-space.pl>
X-ClientProxiedBy: FR3P281CA0086.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::13) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|VI1PR04MB3167:EE_
X-MS-Office365-Filtering-Correlation-Id: 602a5b83-ff3d-4236-2828-08da916e9d35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: jHCLDns+wNjU/JOyUOu4WjjlDx0UVwfdETai4z7Vlsj7+ZrEBPLH9+2arEatdQrZ2SL7kkvB2aQqkcxoXHDlQHbe9NCQ72o84kyRv+j1geFqOfS3ov1IeiHleDXjg6Tgcwe+LW1/t3lFBu2iHI32RcPPiee1GEmWiLV0akaw0xOGbIx03bL/zs3GpNPzv80Ozv2xiSGQ7dHU65+wySVaqHdh37ansoAgzdrkKEoLfaLwqHhCfCmD6Zyhe9ipcOxi17++u9nk9y9E4jOK7ybMvoP+klPTzpmVXPJWuTBtl+xYdQ2FPvFOAi9IMVCmQNXOej2n9SgCWtk4Em+CIwUaqUPUw8Xk8rX8oD08doQ+sKLpMi1BE60gKRbsnnbM+ZlsCFVDxpAB6iSLtFJEzS0DwKUt0MmCzQP9FW5BAC0VkUxGyJ5fNm4EHyTGmR/DNBkDKT9HfkpfycmQP0l9LAfyMXHpftTZOfjFWxLq/lhlacQz+4o2nedKnVXHR7/SXYKDGD/LafNY7pn0h94oQHUkgAgG2wp87nRxLqqMq3bUnDTQhb2d+nZhCFOqrT7O64jEXY6zEJ2x4FrTnLFfzMAdfNEV8w63BrhYdexjd+BMWQbmIElTIw1XpcDvM7nMOe4PZDLYY+ryLnIolyIiUIn+1znhNjceIZD3+Kk3PpM+lt1WJnMMUVmcMgewjhaDxWGfHhiBp0QAyAHONkuZIY3mfkTarQarcsa+8p+aZDju6arO0Sc5uEN03E+/5ESARnS/HNfGClI3kJG/mZmKy3dITQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(7916004)(136003)(376002)(396003)(366004)(39860400002)(346002)(6512007)(26005)(9686003)(6506007)(41300700001)(478600001)(6666004)(6486002)(86362001)(966005)(38100700002)(186003)(1076003)(83380400001)(316002)(66476007)(66946007)(5660300002)(33716001)(66556008)(8936002)(16799955002)(8676002)(4326008)(2906002)(6916009)(54906003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jQd/fRxe+eBH2aFWtUDqisbJc1DOn0H9a3YwmARmyc3Wey96LMywkx+9ijxr?=
 =?us-ascii?Q?YqODp0t9kk8ThszY8JPXWXsniE+Rf5DMNxDnkS1wd5bHJ1nM6WAzNJAeR4Lb?=
 =?us-ascii?Q?ptXLkWC3afc8+UYLOW31UJNoYyepeKrVrRuq+onjSCDpZXmC5DPRy6QrbCbI?=
 =?us-ascii?Q?1e8XJVTxG7/zgvCaUV1IMZQIz1UUocXLDZV7qC5VsmPjNYtO8yOHZcF2MOLh?=
 =?us-ascii?Q?2tZjCgWelZPMTC3EZ4KhiI5DlmsOFyRFTbcvecBLrRsObQe2vOSYaGrugD8H?=
 =?us-ascii?Q?worXTj9WzErKJ0g/nZMrnz8gheOAQHn/hgRO+BmemQGDNJr/p9/JHzBqCbhg?=
 =?us-ascii?Q?t3/4cCjrU2+wAPGprO3bOlBKXxoTiskMq/E0TZV8oCkXF6KvC0EN6md+oTnE?=
 =?us-ascii?Q?O7oFBVFv1CMWXr3GSCRxnNPLED6WBRvOrLqKuJEqhy+M/iX399TWMi/HB3go?=
 =?us-ascii?Q?GTN/fnZqaW8ZfwIkBdfbp4g+FiidQTJZc2WHoBEZ+Goiim1G+VdVdpdKgfow?=
 =?us-ascii?Q?P3t1QeWOiPLCfV1R9kt4BDuEMVU7rg/gYVDRze/T/5G5z5c/8CFpJi/oPckM?=
 =?us-ascii?Q?F3+XfHkngvARf2FLsNexQh0rjSwdm1fDfn+gSBO71ycaD0awWPXG3dVRb3FJ?=
 =?us-ascii?Q?MsNv13IGgoIQhV8dJpU2KAWlFcc6/jX2vAv4xIjnVwUccYONWNMgA8/KOFjE?=
 =?us-ascii?Q?YJPdudnqTYPAoh9TOaGOHv8Jmcar5+6BfopJluJkToaeHavJ5y3TFQw9jCHz?=
 =?us-ascii?Q?+TH29ZgE8tLwPR2PiQJVJa8Y2Fa2DkjNK+Jnrlo+zS/c2H7JRJRc/yPc7viI?=
 =?us-ascii?Q?yq+JDrhG6KqNiJvcE2TfDfsnzJuiflKfbChm5nqQ1FY0Wg6Msx5E05n7ykPY?=
 =?us-ascii?Q?TmtllZfvX0X8auYmBYVL+6+xci6s9tEO3X+K9eTLGBwdKUe6NNt04j+D12fc?=
 =?us-ascii?Q?5P2pJbMONsFJpnM2pkmLnel77XgV2e7gU3+kWGSTPxzA0tnun69gGHsmbBTZ?=
 =?us-ascii?Q?LOgrpaPaI+OUWBCzYFTqGuzIiUN/Emc0Tx38PLWArGDb2Q1ARyXB06WmlSdO?=
 =?us-ascii?Q?Rz05R1ST825X4SRpSrO7itk2sFipY4C+FPZaBHa6L9eEtAaBATPuwb70bGNl?=
 =?us-ascii?Q?nDcN6Q2ePtr5AFg3IMVSbNUqxbkYkizYtFJd40hk3fvejJMrss7D3cylp/A5?=
 =?us-ascii?Q?Wl2M+JWz1NckxLnLf/jSfzhMm5lhClDNWnLrJYVqvYig8HOnlfSnMR3pvfYz?=
 =?us-ascii?Q?/KT9eOQFJpPXft0EoxRJ7g0ACsMdPmZYsa3Hh+mD+YEAgHdQvSLqpAfZfH5s?=
 =?us-ascii?Q?oGUXBhR+EE9XnwpPiRlLB4nWevrpH4+t5Nz2WvLbNIRddub1S7+3R0KoLPvw?=
 =?us-ascii?Q?UikSZ0cPiBE37uiUPFMjq8Ove7AE7po7QbB63OvYeuM0CR3W0XLlFX3Pf9CC?=
 =?us-ascii?Q?ATexr6GgW9UlkqUiFin7qPGEeXl1OSqXFoK/ZsFh7GexjDmB1ecq/gHqw22O?=
 =?us-ascii?Q?UMDuxqscJJQ0QLfZ6XyRe9griM9nBd+NEKdSckpv0Hcg0Vm8jhbR783ZmM90?=
 =?us-ascii?Q?R7wcx/ASZbWX84aBPkc=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 602a5b83-ff3d-4236-2828-08da916e9d35
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Sep 2022 07:49:09.9251 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KShiPXmeAhWO0uUWKcLuLCKuc/Mf9lgho49i65fcIrvQnsJ6RTLWzmYeKW+7AZAH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB3167
Received-SPF: pass client-ip=2a01:111:f400:7d00::605;
 envelope-from=GLin@suse.com;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 08 Sep 2022 07:54:50 -0000

On Wed, Sep 07, 2022 at 06:21:07PM +0200, Daniel Kiper wrote:
> Adding folks who may be interested in this...
> 
> Sorry for delay but I was on vacation...
> 
> Somehow related issue was reported here [1]...
> 
> On Fri, Sep 02, 2022 at 01:45:28PM +0800, Gary Lin via Grub-devel wrote:
> > On Thu, Sep 01, 2022 at 06:44:24PM +0200, Marcel Langner via Grub-devel wrote:
> > > Hi,
> > > just subscribed coming from arch forum
> > > (https://bbs.archlinux.org/viewtopic.php?id=279006) to report slower loading
> > > of grub after commit 887f98f0d.
> > > The additional delay is around 20s and happens right after I get the message
> > > Slot 0 opened (as I have a luks encrypted partition) and after selecting a
> > > menu entry.
> > I also encountered a similar delay when backporting
> > 887f98f0db4..1df2934822df to openSUSE grub2. The loading of the grub2
> > menu with openSUSE theme was delayed around 2~3 seconds after applying
> > the patch set. Without the patch set, the menu showed right after the
> > "Welcome to Grub" message.
> >
> > > From what I have figured out already a new way of allocating memory more
> > > dynamically was introduced.
> > > So I played a bit with the code and figured out, that increasing the newly
> > > introduced DEFAULT_HEAP_SIZE speeds up the boot process again, until it has
> > > reached no noticeable change from before. At 2MB it was already faster
> > > loading, at 4MB I could not see any difference from before the change
> > > anymore.
> > >
> > For my case, I have to increase the default heap size to 8MB to eliminate
> > the delay totally.
> >
> > > My guess is that the now additional calls to get the needed memory slows
> > > down the process. Not all users that reported in the arch forum seem to be
> > > impacted. I guess it depends on what modules they use and how much memory
> > > internally is used depending on what is individually configured and how
> > > (e.g. encryption, type of root fs...).
> > >
> > > I understood the former logic of allocation in a way that (if needed) either
> > > a maximum 1.6GB of memory is allocated or 1/4 of the installed memory. For
> > > my system the new code now starts at 1MB (instead of over 1GB) and needs to
> > > work its way up.
> > > This new way of allocating seems to try to not simply cancel if a hard coded
> > > allocation value fails but starts at a very low minimum and tries until the
> > > available system memory is really exhausted. So basically tries to also
> > > support lower memory situations better but assuming a minimum of 1MB.
> > > So far my understanding.
> > >
> > > Assuming my findings can be supported by you, maybe an adjusted allocation
> > > scheme where 1/4 of the available memory can be used as the default and if
> > > this is not 1MB one could still cancel and throw errors?
> > >
> > It sounds feasible to bring back the old heap size setting since the setting
> > already works for years, and the extra memory demands can be covered by the
> > new dynamic allocation patches.
> 
> IMO it is an overkill. I think we should increase DEFAULT_HEAP_SIZE to
> 32 MiB first as it was suggested by Daniel A. in the [1] thread. Or more
> if needed. I would revert old behavior if increasing DEFAULT_HEAP_SIZE
> does not work well.
> 
32 MiB sounds a good start. Besides the default heap size, I'm thinking
about setting a minimal size, say 1 MiB, for dynamic allocation. For
example, when the default heap is used up and the verifier is loading
several small files, allocating a large enough chunk beforehand may
reduce the frequency to go through the memory allocation path.

Cheers,

Gary Lin

> Daniel A., could you also fix the issue which you mentioned here [2]?
> 
> Daniel
> 
> [1] https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00263.html
> [2] https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00272.html

