Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mWCkY-0000cV-7S
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2021 03:14:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mWCkT-0000a6-Fn
 for grub-devel@gnu.org; Fri, 01 Oct 2021 03:14:25 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:38999)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mWCkM-0006cX-Il
 for grub-devel@gnu.org; Fri, 01 Oct 2021 03:14:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1633072455;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Iw9HD3LzfEQGeiTrt3dkrWucTy7BjPPOMpKTnIg0DJc=;
 b=C4dAc4/hOeVQcn4X4vw8NkJxIS+wzQB7qH2ts7qOdK68v8pm3ZrWWFOuEKB9u4VDB4weLm
 5Jf2d16l323g8hYN0eFACU1xVi8picrreqlWwEw70sV2We6uSXUv25VtI2HYagfFhQGHq3
 jpafxMJaJf3X91O38XHBr22Pq4mGc8g=
Received: from EUR05-AM6-obe.outbound.protection.outlook.com
 (mail-am6eur05lp2106.outbound.protection.outlook.com [104.47.18.106])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-23-W0det4EnMaim8keRep30kQ-1; Fri, 01 Oct 2021 09:14:14 +0200
X-MC-Unique: W0det4EnMaim8keRep30kQ-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nyBA0Z4SoeO3UVaOcQ8D4sdMcurL0mFgy+STsTKmb8LY2Ba9YkAjKiZ6t2RfGDQ2gM1izZB36kPZkldOVFL671oB+fpkjWXU8nE6kviY3i5X+4WvSBTnnS6MJ3rB1VT88IRAcAN/QBQxVLFfYTNqqoMZYtplktm4dPso8QwkOHfis+cB3tV9UsiwXlPKKr5mVmzE8Dk2D9d2pfR6ad4GXxVOdnLUFx18CS8wZa9T98dtH0qj15yQQT3VeE2Ny4rTtltcQF8qEKhBMXGpBuIft7KKXL1GSqwWkL+Flr4uPIj7APOtThYzg10Py4dKHRdKX66ZXbHje3/RBCvfavohQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oG4Swrgd6v8nlee1D7fCJdyDV/olQmZFaDY70ohV6W8=;
 b=QLcpcGwY39mrGf9K3mOILO3eZo4vZYW47TyfW23XA0/jJRTIL/0BCAaCuJfpwjfabUfX7TFlH0k03RAW1qbI1GFLGPxkBt2+Tnu5dTfRkSlMWnMq8b1IZX93sIgPaUss7x8MXVBnB4jRlROTs4BuvwOE7Bwv8PZQykk39AYtObi5aMRQtyBnkqsJzf3j3HG+A9Exk10umzW9pjil9NaZKr/p+kP1KVO3rF/ZNCTBqfhKUqag7lj3hCqiM1lx9P/BpXLHTVo361t69az+GEIcCs8SFv/DEUPZ4nFUT0tMXtTUvviX3SFo6svAbcbcO8lQ78vMqbDRCX1CSkbPPLBUvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gmail.com; dkim=none (message not signed)
 header.d=none;gmail.com; dmarc=none action=none header.from=suse.com;
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com (2603:10a6:20b:105::22)
 by AM6PR04MB5957.eurprd04.prod.outlook.com (2603:10a6:20b:9e::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4544.15; Fri, 1 Oct
 2021 07:14:12 +0000
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::78e1:ab2a:f283:d097]) by AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::78e1:ab2a:f283:d097%4]) with mapi id 15.20.4566.017; Fri, 1 Oct 2021
 07:14:12 +0000
Message-ID: <62ca7c49-7c33-13e8-ddb2-f44248a42a8b@suse.com>
Date: Fri, 1 Oct 2021 15:14:02 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.1
Content-Language: en-US
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GRUB 2 <grub-devel@gnu.org>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
 <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
 <20210929153823.GQ6676@csclub.uwaterloo.ca>
 <9b9583b0-4bf3-f1e7-3f05-6cd1eb23c4a7@suse.com>
 <CAEaD8JNeNV-8frJeA5qCig=SMsT3WOtBySZ1aBL0Vnm+Qa2YYw@mail.gmail.com>
 <be1bdb41-6541-3810-b36b-26231317ddef@suse.com>
 <ef50b770-442c-3f96-73b0-730c6ac5bd04@suse.com>
 <CAEaD8JMhWpVs2LS2PYO5isgsTh3BokGhRNuEK1L15=USNQa-Cw@mail.gmail.com>
From: Qu Wenruo <wqu@suse.com>
Subject: Re: About the code style requirement
In-Reply-To: <CAEaD8JMhWpVs2LS2PYO5isgsTh3BokGhRNuEK1L15=USNQa-Cw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SJ0PR03CA0323.namprd03.prod.outlook.com
 (2603:10b6:a03:39d::28) To AM7PR04MB6821.eurprd04.prod.outlook.com
 (2603:10a6:20b:105::22)
MIME-Version: 1.0
Received: from [0.0.0.0] (149.28.201.231) by
 SJ0PR03CA0323.namprd03.prod.outlook.com (2603:10b6:a03:39d::28) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4566.15 via Frontend
 Transport; Fri, 1 Oct 2021 07:14:10 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5721ac1a-7117-412d-4044-08d984ab11e4
X-MS-TrafficTypeDiagnostic: AM6PR04MB5957:
X-Microsoft-Antispam-PRVS: <AM6PR04MB59573CD9BC431CEC781DF8CCD6AB9@AM6PR04MB5957.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /oEwz+eUZTmeURKpTs2LtO2YoJcqre3Q+t6YO5AJHG0I+ULtfwgJOptXLytMXa+CITlBuRMw6GnwNMaeRtKRJBBZBvYid1dkxqdBlaQg20a7U3aoJEAJIL2g6R7FcQLzKRsoYji71q0IqLpg4XCqtcgfkDixJGgVldE8MNIlH+9HBmx2jJzvrtbi5tck1ugTHpUOtsWqZn2npm6lvKvNq4BNkFDllWA6HZFqvWRjbIHj4YgCPm4UCxvVDHowEHnjc01mltfR1WeUTmeVPLaf2UAWW75S55J3haGx1R4AcJVAJFUH1zkVarZn9pb+/TCSDQ18j4s1DLF/tnX2fBchjtbiGCrqBMPP7RlquaDZNIo4/hIb1MPRImpRTikS4CecpZWTOcRqIKNCtnNo5Vek5ENzuQPEEBs2Bjs+ecEcNluwZb4qwCopNSTrDMF9cxuq3rDQ80OOkyXBkhkQYdZiwvxXTc7sI0G1Ho9EhQYtqWbiAZ/fIIKyih0rsBubBXt7b+Rk7Tn9UHiGHI+BC2wqLBysWV43IZJFQGv0BHSnCA4/BMoX+rSD7CGRXZuQ/LoOauKQWo5Y9XihmhIjOvxocyinzJV134Q/iJ+FPgX+60XO9JKxpLV/+PG1Hqz14ZO+JkzRCxgH8GtiWo9cxGFsk1mAFxxeO0UynS93rifBuL9FOybCrTJzpHIZC/XR8FqOXEWGZCDGCD3oN+Ruhl/sBqhLciPeZHTS6Ra9C65q/3P3hJE7+XG4Zs/zYICRSosw
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM7PR04MB6821.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(86362001)(508600001)(53546011)(8936002)(8676002)(36756003)(66556008)(66476007)(31686004)(110136005)(16576012)(316002)(26005)(66946007)(6706004)(2906002)(6486002)(956004)(2616005)(186003)(66574015)(6666004)(31696002)(38100700002)(83380400001)(5660300002)(78286007)(43740500002)(45980500001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AsPp48wLsT9ik0OFzE9jUlU/A5Rhpd+r+W2SFaxf5NfJw4eva/e34JYpLZxu?=
 =?us-ascii?Q?a7BoUEmYu5BSekXccDZDhiyLcC2LwCzDflDRX7w04BpBAXOgJH3ShSStrR7X?=
 =?us-ascii?Q?274a2LeFRnGU2nL3jOOzFRC78y1QBLZ3yuL2N3HHEOMdJ/WTXBkW7+8Nm6su?=
 =?us-ascii?Q?fNO1m1QUbtYx89CvV3s4Ps5Z6RUzi2wwYVhQq/mys7cxha+Jcb8SKPQEuwYP?=
 =?us-ascii?Q?HlSaUJSRn7HDlkVKhB4Tgg5k3Z9df3XkYi/oysigsELeR51cfq1IEPO8CSLJ?=
 =?us-ascii?Q?yCkFpBjFYPNQtkiWJZdgFVXR6NG7J9MApNVGn+NMHIVYWMw+tERaWaOT2xfy?=
 =?us-ascii?Q?1v3WaxN/m1s1QUkG7KZ+H2L1PLcD7PtXnr51nUNjTE2u/8za/Jyk+omAuKIT?=
 =?us-ascii?Q?VoTPLn3nBhlssdekLQkxgQWupKFUH/b09e38+TWcp5TXIPXC78Rdkf3+VA3m?=
 =?us-ascii?Q?E0dRVbrV+QPmEC4WUBNzp/9EiKTkGqK5M1mGESBrHA4EYt04xBiF7mC4EGSH?=
 =?us-ascii?Q?wEwx31NsbhsdkmoNKyqH4fN2SK/8tNICv220k1FBVV+cU1sG2xpUVRBrXHqc?=
 =?us-ascii?Q?RvqDp3uoBv10YbkRliBRjFHdxIbt77ojLr3oR+gwPu6roe10jPwMNUuNG9eD?=
 =?us-ascii?Q?8ZJS7mPtAHwWvQPeyUAfNrNjlnGWGyTMzP1G9/ZY3d6PuKgdx5/PmMLw++0n?=
 =?us-ascii?Q?XvCcGZos+ASeW+OdU1pu8TdjqDl4FkHgKu6pIFxAzHztx62akoX1QYhI9uRq?=
 =?us-ascii?Q?yPVlgG1DE+1IOJo/NeLiS3ZFe/MrqqSspjmjBFEo9LFDgd1ByhkHSu2gm94j?=
 =?us-ascii?Q?eu2bny0k2NIZaeONnAyqL82+9frTdBl0fazb5mIoSv3vTYRGFqqo13ul3E/P?=
 =?us-ascii?Q?PEmYz7NrNcaJLtA5qIYOUfh95Kp+CfyDtOr7MESZyF0+ZWSwudWYV94RFbbn?=
 =?us-ascii?Q?GM8t7oLrOwzM3A8pEASFEnwe9ZGMuCOL3U9n4cdkdO2K/WxYAKbLZyFlJSbu?=
 =?us-ascii?Q?0o4Qb+wBI4vVz/55yMNVPEURFyJ5NaLufpBIqjayG5IWMRkQSdypmLsRB7Ro?=
 =?us-ascii?Q?MJP6Z3Asg+TAl/9xY+eDeUQFFb+nharjRCLrg3DlF0x/R7D+YPtwjlPumH8r?=
 =?us-ascii?Q?R+D7GsArEtlICHEWOvOUz3Nz8b6cAeWE2iU1VZ4VBWr4HLLY131pG3g8GRmv?=
 =?us-ascii?Q?kXckrNF92YyrSrFk/H0ZCJAw9eynJM/E4uijdagL1BL8J7hR+e9pNj8cGEiN?=
 =?us-ascii?Q?Uyvls+dMt/z+hlCDQyYRVLCwXobdojRX3/jkWS1fPSsVsat/KjNTQ5hJElJj?=
 =?us-ascii?Q?0oP9In4TpOuJ0V/BQcyaLkqY?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5721ac1a-7117-412d-4044-08d984ab11e4
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6821.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Oct 2021 07:14:12.5116 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xa3rXxry9vdX7hXE5msf8lQ8XsslPwZ2XfEIBB8jiF1O6bAX7adWLPLMEiTDS3GJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR04MB5957
Received-SPF: pass client-ip=194.104.109.102; envelope-from=wqu@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-1.127, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 01 Oct 2021 07:14:26 -0000



On 2021/10/1 14:08, Vladimir 'phcoder' Serbinenko wrote:
> On Fri, Oct 1, 2021 at 2:13 AM Qu Wenruo <wqu@suse.com> wrote:
>>
>>
>>
>> On 2021/9/30 18:51, Qu Wenruo wrote:
>>>
>>>
>>> On 2021/9/30 18:20, Vladimir 'phcoder' Serbinenko wrote:
>>>>
>>>>
>>>> Le jeu. 30 sept. 2021, 00:24, Qu Wenruo <wqu@suse.com
>>>> <mailto:wqu@suse.com>> a =C3=A9crit :
>>>>
>>>>
>>>>
>>>>      On 2021/9/29 23:38, Lennart Sorensen wrote:
>>>>       > On Wed, Sep 29, 2021 at 03:04:59PM +0800, Qu Wenruo via
>>>>      Grub-devel wrote:
>>>>       >> Oh, didn't know there would be license problem.
>>>>       >
>>>>       > There often is. :)
>>>>       >
>>>>       >> Then it would be complex.
>>>>       >>
>>>>       >> Quite some code is directly copied from kernel without
>>>>      modification, those
>>>>       >> should still be GPL-2.0 only.
>>>>       >>
>>>>       >> For code already cross-ported to U-boot, it's GPL-2.0+, I gue=
ss
>>>>      it would be
>>>>       >> OK there.
>>>>       >>
>>>>       >> But from what I see in btrfs-progs, most of them is still GPL
>>>> 2.0.
>>>>       >>
>>>>       >> I guess during the cross-port to U-boot, I have already broke=
n
>>>>      the GPL 2.0
>>>>       >> requirement...
>>>>       >>
>>>>       >> Any advice on this problem?
>>>>       >
>>>>       > Does libbtrfsutils provide what you need?  It appears to be
>>>>      LGPLv2.1+.
>>>>       >
>>>>
>>>>      Unfortunately no.
>>>>
>>>>      BTW, U-boot is GPL v2.0+, would it be possible to cross port from
>>>>      U-boot?
>>>>
>>>>      For the worst case I can craft a new interface from scratch, as G=
RUB
>>>>      doesn't seem to need any write operation for the fs, thus quite s=
ome
>>>>      code can be truncated and all transaction related functionality
>>>> can be
>>>>      removed.
>>>>
>>>> Sorry but this still doesn't cut it.
>>>
>>> Isn't GPLv2.0+ of U-boot compatible with the GPLv3.0+ of GRUB?
>>>
>>>> If you use the code, even if you adapt it, you need permission from
>>>> original authors, either as a license or as a relicensing permission.
>>>> I sometimes get asked for relicensing of the code I wrote and I often
>>>> grant this request. Asking original authors may be worth it.
>>>
>>> In this U-boot case, the code is cross-ported from btrfs-progs by
>>> myself, I can think of 3 or 4 other authors involved doing small bug
>>> fixes in U-boot realm, thus asking for permission of U-boot code should
>>> be pretty simple.
>>>
>>> But there are still code copied from kernel into U-boot, without
>>> modification.
>>>
>>> Does it still prevent those kernel code from being used in GRUB?
>>>
>>>> Otherwise you're allowed to study the documentation and write code
>>>> based from it. What you're allowed more than this depends on
>>>> jurisdiction.
>>>
>>> Sure, in fact since GRUB doesn't require write support for the fs, I ca=
n
>>> craft a different interface and start from scratch.
>>>
>>> But I still hope to get the license thing more clear, other than
>>> starting a new (and less functional) btrfs code.
>>
>> After some chats with guys in SUSE, it's definitely a no-no to share any
>> code from those projects.
>>
>> So I'll just start from scratch to craft a read-only btrfs
>> implementation inside GRUB.
>=20
> GRUB already has a btrfs implementation. Writing new one from scratch
> instead of existing one is unwelcome. From scratch means new bugs.
> Do you have problems with existing implementation?

In fact, quite some:

- Can't read shared data extents of reflinked files
   This can be fixed without a big refactor.

- No csum verification
- No support for extra checksums (xxhash/sha256/blake2)
- No very basic tree block sanity check
   The only sanity check is bytenr and fsid, which is far from ideal.
   The most deadly case like parent-child tree block level mismatch is
   not handled at all.
   (which can easily cause a dead loop,
    e.g. tree_block1 -> tree_block2 -> tree_block 1)

> If so I prefer you
> to fix the exact bugs rather than attempt to rewrite the entire thing
> from scratch

If only for the read failure of the reflinked files, I'd be pretty happy=20
just to fix that bug.

But for the long run, I really prefer to have a more-or-less common base=20
which every btrfs developer can easily start their work easily.

Your work on the existing grub btrfs code is very appreciated, but I'm=20
not sure if it is the best solution in the long run.

Thus please let us btrfs developers to contribute our experience to make=20
a better and more unified implementation.
(Although still less unified due to license conflicts)

Thanks,
Qu


