Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mbXe2-0000Ao-Vw
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2021 20:33:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39474)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mbXe1-0000AY-SZ
 for grub-devel@gnu.org; Fri, 15 Oct 2021 20:33:49 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:20654)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mbXdz-0008EY-0P
 for grub-devel@gnu.org; Fri, 15 Oct 2021 20:33:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1634344422;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mMzge3J0KhrUubRTiJsbhOs4Z7EJ6Hujv2LgLGGYhCM=;
 b=Gq/Srsw+A3BMHzMq7Fuad0/xKrYHzZx9W+R6S9AMRh0kqi56A5zGBORhnhJagEGvclvHD2
 YhyDPOFX7fTlTps6ySXlcDyvDy+fRIK+C6CJPQu6m5I5SW98iwuJ1h3VNltdvHJxUb6fNC
 YJbbD36+xwzGv7L7Ud8omW9Z1GnD81k=
Received: from EUR05-AM6-obe.outbound.protection.outlook.com
 (mail-am6eur05lp2113.outbound.protection.outlook.com [104.47.18.113])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-35-Cw_YjJlmMO-9GN6Ljg8r1g-1; Sat, 16 Oct 2021 02:33:41 +0200
X-MC-Unique: Cw_YjJlmMO-9GN6Ljg8r1g-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Gqoy2yDpQ9Jpj4BWK4EGpP5SgPIyQhzdYFDDFyEXq110/q0Pq2DMhDzLkkgzCPY7cxpX0IRJbq9yFMcNxPNpNRSUTbZiGiOh+4moa+LwBDDAdIbUTQkUovg3Rp9utuZ9/9YyTClKbYmVokRdublqBhIdhy8tJAbXiXVCc5SCtU3e7oIMJ1yQKTcjfimqQb3yz+JrYDR7xP6ufyFP4OMK3VtcElLPfhasdBGde56kOYqMd+Pm0uBcZy+nHdYdJmZ4/KI1w4Wm/4uqJ1tl1wYlTK9w244Xkkt4rXCIjTrJb7hcpVAwQsIVtMpo64w9kNs4NDUj7jNuAJwcs8J/5pwtZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1wguHKQxwcP7BVabI3SmPW7Pg2KUZGCTUY+0+1q6tAw=;
 b=LBp80dwrUst397lZ3dYx7SlyX1H6XxZ7fouqg5yMo4hEnpXGB7R7MV2/q5p6ifpw6lXrlsmi9yLNXFtX8PTtDmOzxBxB1GYRNj7c6Qlhkjluf4qYuxdUZE542IwnU9+BSPK8wbShxJ0xafYKazMsXzWvHZGsRqeNKZBu1TBmptvZ/xzJ7+FIXON2ANouIvyZ4yLP0ltMMh1NT1Fj8pLkj2QrhOK8L5/x7Rn/9sKvYXrtH/e0KqUj8w0eCe6bl39ipRwCUeCytck1U1E86O0mZCq+r1fuw7fDMMzdKjAkD618k8Lo3Psc8GY+2XQO+a9HrgL11u0R0fn8XxcKjAP64Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com (10.141.172.86) by
 AM7PR04MB7080.eurprd04.prod.outlook.com (52.135.58.7) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4608.17; Sat, 16 Oct 2021 00:33:39 +0000
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::2d84:325b:5918:7a19]) by AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::2d84:325b:5918:7a19%5]) with mapi id 15.20.4608.017; Sat, 16 Oct 2021
 00:33:39 +0000
Message-ID: <96f0b946-2862-36b2-56ae-028e341f424f@suse.com>
Date: Sat, 16 Oct 2021 08:33:29 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.1
Subject: Re: About the code style requirement
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
CC: dja@axtens.net, lsorense@csclub.uwaterloo.ca, hch@infradead.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
 <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
 <20210929153823.GQ6676@csclub.uwaterloo.ca>
 <9b9583b0-4bf3-f1e7-3f05-6cd1eb23c4a7@suse.com>
 <CAEaD8JNeNV-8frJeA5qCig=SMsT3WOtBySZ1aBL0Vnm+Qa2YYw@mail.gmail.com>
 <be1bdb41-6541-3810-b36b-26231317ddef@suse.com>
 <ef50b770-442c-3f96-73b0-730c6ac5bd04@suse.com>
 <CAEaD8JMhWpVs2LS2PYO5isgsTh3BokGhRNuEK1L15=USNQa-Cw@mail.gmail.com>
 <62ca7c49-7c33-13e8-ddb2-f44248a42a8b@suse.com>
 <20211007135153.oswizoynjygobzjn@tomti.i.net-space.pl>
 <60045d08-02eb-6522-3f46-31a45bc2c2e8@suse.com>
From: Qu Wenruo <wqu@suse.com>
In-Reply-To: <60045d08-02eb-6522-3f46-31a45bc2c2e8@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SJ0PR03CA0040.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::15) To AM7PR04MB6821.eurprd04.prod.outlook.com
 (2603:10a6:20b:105::22)
MIME-Version: 1.0
Received: from [0.0.0.0] (149.28.201.231) by
 SJ0PR03CA0040.namprd03.prod.outlook.com (2603:10b6:a03:33e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4608.16 via Frontend
 Transport; Sat, 16 Oct 2021 00:33:35 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 90dc0192-5421-4dd7-aceb-08d9903c98a8
X-MS-TrafficTypeDiagnostic: AM7PR04MB7080:
X-Microsoft-Antispam-PRVS: <AM7PR04MB70803C816ADA71DDB42C3480D6BA9@AM7PR04MB7080.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 8YjznLHlKj/tNMx953wxW/q5ygR4vunoM3Ie6jy/Ab0oX2dm5/sbYzYBgtIRfSDhJrhU/YKReNq7DncjDJwPhz5btfy6DPRH+f7vFrPHPP27iW9xIKfP6kbG9RDQ3GFaO5BVXNYjOYhvTdhefcWAtPNoZ/Bmf7QmI0ruZ+LQJ6J03ndmlLeXhvg5jxPC7zN+s7k3K21XGnuJtCz2BZ+rIpm4BAgkltcLs3Lsrfgqn8jocxJC4oJYfxs7zTbI6lcBQYZS9mGmqfupMXbOt0TvYEnzC7RXQ6pVUXSnehvM35PRm0L5ENIHc9/6FLfsPsEL0Ytt4LPJ9IQT6fPUq702rA6jg5tlkH8rcu1jUV3eGfWZWcbLJASfrdn08kasYXpF9VH3AovhJgAJ03dU90yMDun3qH+hVbr7OJ54AvdoUmIOPaMIKbhWd+SX8iUszGm1PHJifIHeEzVZvu4SKSD6fHqE+AWDCAdIq/sj+T4+lPnsiCHhKLE9UM9Osuk1MiN0n8ntCW5mImdDgMhi4FRN/xBSYXZYU259uYAHhpbyvkdkbHWLIQ0FPPsAWHUweIhfJeVLviq1nMRbUCHveTmxHS+dAzF9uR5ngzrFC/pP8XKPRurstCRqt9Wn7c0omKyoyYkKS++xvg+cg3+fXakW9HMMN5BeBKr5bK5uy67C7DU3lLz6gwEzCQ0WfQhpFn6RInXmutYWJ8WH3XwYlxdFG/0pMwLYS8qi4HDE9b13De/GA5lw7nA48IZpOzKpU933xO7EDKdsoUNV0N/TAZSdq9tOLOi1s2fBLJ35VX326j7utbbXa/mh4copfU4FW5tmVm1IHOVZU9bDC4jwsdxk8yDP3XpF3RsAS5bmFOOJU/JKV8yPphe/GYdsK2A397eS
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM7PR04MB6821.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(966005)(36756003)(53546011)(6706004)(16576012)(186003)(316002)(508600001)(38100700002)(956004)(6666004)(2616005)(110136005)(26005)(6486002)(2906002)(8936002)(66556008)(31686004)(66476007)(4326008)(31696002)(5660300002)(66946007)(83380400001)(8676002)(86362001)(78286007)(45980500001)(43740500002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mvykNVy7mfUhDtMLRexlLQD4xh5rMkQBPFE3oVR7/GXbIfvTCSsKrRYwfFyj?=
 =?us-ascii?Q?3fa7RxulppaaPhI4/6uTHZnlgN2mHaQatyx0daxI56eDava2umfDB8NJFXqO?=
 =?us-ascii?Q?WiGCiz6yo0i9mMiEqps8rMNO0bVJtzM3OlC4QJkA13+Zl6qjo1MmGxJOLsAu?=
 =?us-ascii?Q?2moZolD+D0EbA9Pt0kgdqCZGjWOYbFiJs6z4Il5po6rL28x70fgUT2kjRaLx?=
 =?us-ascii?Q?94nGjuSLyIPnHf+p0tWJHD7bmgmwzbX6w0xGiyf2GY31uKS8wSioEWrZD2hy?=
 =?us-ascii?Q?DS3xVNBljDt7qpc9Am76Ff46cr0+YgfzHVs2qmrb0RmL90zC1JC2U8r0Bf79?=
 =?us-ascii?Q?ewm5ER3dQCnnxEXkL22KcxYsxSnGDkPq6YEaaTuIj8msrMDXm2II733mmhwn?=
 =?us-ascii?Q?0QWN+pI98KFOSYmMSpfdIG0cuKGYgjEiS/dxjlvQimxU9Zu3iCY/H8c9xFjp?=
 =?us-ascii?Q?//JlZat0YO6gEfl3+M6yHxw8fLikHVkhGeB24ogoqZCfb11Dtp15ZndEDbPa?=
 =?us-ascii?Q?cIwUYQYKB6pf55K3DrEkGFVHuO9l744Wy1qORkXxlfTMx7ZS7kqmcNCpdwO9?=
 =?us-ascii?Q?Ea7ImSQD5ctkIx2bkdrzN/o6KOBWk20RTofWUYJVJolnpYhaU1+aqHiTurmX?=
 =?us-ascii?Q?bD0HjNiQalh4C6oA/vxQKQ3bg0lsDo6Way2BllkgHpCQY9Na6amSkl3yzHBt?=
 =?us-ascii?Q?LaJo6UbbuO3XxTb/ogql7MWAF/mnSqu6oCGo8dUByEYWJEejks1Q7+ObvTWt?=
 =?us-ascii?Q?EUZvJoLu0Cuj75qkzjko1Oz3dwN9SeWAjywIq0m5hYGbcMLM6569NrMe6L85?=
 =?us-ascii?Q?wKnjer2eRIL30lx04ium2//EsZW1aVd4vxs4k7EV0tnu05cXTUuRItgPc7R7?=
 =?us-ascii?Q?GryFO+ZsJxKyjrIep4k6ElqLesgPWB3VH8fVw88uhODt8+1y3CEViJdEChjc?=
 =?us-ascii?Q?i1nYIOsmJhvx+/zutUayLlYezQQq0bhNlehSYk7M3jNNjGxIi6U46FCsw99L?=
 =?us-ascii?Q?5UrtiXlxj7TlRD2IbNKooODg2YvdYLMoh9M295mQ0B8KvY9jueOoW/avG/SU?=
 =?us-ascii?Q?NCub5SgCyvbwuNy9VEnGVwmxN58HZLPnqpS72UhsO9WYRYpaTlrpLPqT5qJG?=
 =?us-ascii?Q?Jusia0yzR1smG7ML1eW7wkTdXjAQ1Lf5n5caxyf/Yn4klVT60MByc2b3r88b?=
 =?us-ascii?Q?uIBUO/hiFF16QgOrewSKEG0Jxv9uztgYFEHHLD0bbsryiVqjx83ndLrtGjBj?=
 =?us-ascii?Q?FmrPDdjeU9hHIckgUs8x6qzKox5qqyNQnI16E0jIfnsZ8L7d07i4IClIFbPA?=
 =?us-ascii?Q?81oNSapo948yFf8lEjIfhdGf?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90dc0192-5421-4dd7-aceb-08d9903c98a8
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6821.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Oct 2021 00:33:39.1826 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: erQmIa3Gty8eS5j08I6XBJWgq7JQn7/OXO8vtWueo5gezIwV87wdebKSx/4iBgNg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7080
Received-SPF: pass client-ip=194.104.109.102; envelope-from=wqu@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 16 Oct 2021 00:33:50 -0000



On 2021/10/8 08:22, Qu Wenruo via Grub-devel wrote:
>=20
>=20
> On 2021/10/7 21:51, Daniel Kiper wrote:
>> On Fri, Oct 01, 2021 at 03:14:02PM +0800, Qu Wenruo via Grub-devel wrote=
:
>>> On 2021/10/1 14:08, Vladimir 'phcoder' Serbinenko wrote:
>>
>> [...]
>>
>>>> GRUB already has a btrfs implementation. Writing new one from scratch
>>>> instead of existing one is unwelcome. From scratch means new bugs.
>>>> Do you have problems with existing implementation?
>>>
>>> In fact, quite some:
>>>
>>> - Can't read shared data extents of reflinked files
>>> =C2=A0=C2=A0 This can be fixed without a big refactor.
>>>
>>> - No csum verification
>>> - No support for extra checksums (xxhash/sha256/blake2)
>>> - No very basic tree block sanity check
>>> =C2=A0=C2=A0 The only sanity check is bytenr and fsid, which is far fro=
m ideal.
>>> =C2=A0=C2=A0 The most deadly case like parent-child tree block level mi=
smatch is
>>> =C2=A0=C2=A0 not handled at all.
>>> =C2=A0=C2=A0 (which can easily cause a dead loop,
>>> =C2=A0=C2=A0=C2=A0 e.g. tree_block1 -> tree_block2 -> tree_block 1)
>>>
>>>> If so I prefer you
>>>> to fix the exact bugs rather than attempt to rewrite the entire thing
>>>> from scratch
>>>
>>> If only for the read failure of the reflinked files, I'd be pretty happ=
y
>>> just to fix that bug.
>>>
>>> But for the long run, I really prefer to have a more-or-less common bas=
e
>>> which every btrfs developer can easily start their work easily.
>>>
>>> Your work on the existing grub btrfs code is very appreciated, but=20
>>> I'm not
>>> sure if it is the best solution in the long run.
>>>
>>> Thus please let us btrfs developers to contribute our experience to=20
>>> make a
>>> better and more unified implementation.
>>> (Although still less unified due to license conflicts)
>>
>> I think it would be nice to have a kind of library which could be
>> imported into the GRUB source code in the similar way how it is done
>> e.g. for gnulib or JSON. Please take a look at grub-core/lib directory
>> and e.g. commit 528938d50 (json: Import upstream jsmn-1.1.0). Of course
>> it has to have compatible license with the GRUB. You can find more info
>> about licensing here [1].
>=20
> Yep, it would be the best practice to import a good btrfs implementation=
=20
> directly to GRUB.
>=20
> But as you know, currently we don't have such lib which is license=20
> compatible yet.
>=20
>>
>> WRT coding style, it is described here [2]. As Daniel A. said it is GNU
>> coding style with some (minor) exceptions. However, we do not enforce
>> this coding style for the code which is imported into the GRUB as=20
>> libraries. >
>> Anyway, we want to have support for latest Btrfs features in the GRUB.
>> So, I think your proposal is interesting. However, we have to get more
>> details how to solve various problems. So, if you could consider various
>> options and present their pros and cons then I think we can continue
>> discussion how to make Btrfs development for GRUB easier.
>=20
> Currently there seems to be 3 different plans:
>=20
> 1. Continue with current GRUB btrfs code base
>=20
>  =C2=A0=C2=A0 Pros: No need for a new project/code base
>=20
>  =C2=A0=C2=A0 Cons: Very few (if any) btrfs developers is interested in h=
andling a
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 completely different co=
de base.
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Thus the code can easil=
y (and is already) get out-of-sync with
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 latest btrfs features.

I pinned down the bug why GRUB fails to read some extents.

It turns out to be a much bigger problem, that GRUB can't even handle=20
the soon-to-be-default features like NO_HOLES.
(And mixed inline with regular extents)

Sure, I will send out patches for that bug, but it really takes me too=20
long time just to pin down the bug inside a completely different code base.

Thanks,
Qu

>=20
> 2. Import code from U-boot
>=20
>  =C2=A0=C2=A0 Pros: The most unified code base (directly from btrfs-progs=
/kernel).
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 More or less tested (on=
ly two bugs found after the cross-port
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 to U-boot).
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Mostly feature rich (mu=
lti-device not implemented due to U-boot
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 limit, lacking only bla=
ke2 hash support)
>=20
>  =C2=A0=C2=A0 Cons: License incompatible. The btrfs-progs code may be re-=
licensed,
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 but there are still thi=
ngs like rbtree and list are copied from
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kernel, thus a full re-=
license seems unfeasible.
>=20
> 3. New btrfs FUSE based project <<< Trying to do in the long run
>=20
>  =C2=A0=C2=A0 Pros: More btrfs community members can get involved.
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Easier to test thanks t=
o FUSE.
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 License compatible (MIT=
 planned).
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Extra educational purpo=
se for new developers.
>=20
>  =C2=A0=C2=A0 Cons: A new project means new bugs.
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Still a very different =
code base, thus not that unified to
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs-progs/kernel.
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Need extra infrastructu=
re/interface to be cross-ported to GRUB.
>=20
>>
>> Daniel
>>
>> [1] https://www.gnu.org/licenses/licenses.html.en
>> [2] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html
>>
> Thanks for all the info, it would definitely help when I start coding=20
> inside GRUB.
>=20
> Thanks,
> Qu
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


