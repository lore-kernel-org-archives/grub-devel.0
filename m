Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTzaR-0004PA-Ua
	for mharc-grub-devel@gnu.org; Fri, 02 Sep 2022 01:51:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39762)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oTza4-0004Mj-FS
 for grub-devel@gnu.org; Fri, 02 Sep 2022 01:51:08 -0400
Received: from mail-db8eur05on2061e.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::61e]:3424
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oTzZs-0001zn-4M
 for grub-devel@gnu.org; Fri, 02 Sep 2022 01:50:53 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Beie+cwpHmdljXvZDqaPnDZgk3Em6sp0nPNNHLMzmP3/cQ6GnAS3MATM+cLtYHEaXsf53ibZbdOJORwccUHZgC0Z/cxtQbfcfHhq6hBay1yRS37d9fhAEnu84ivotszHWcpH+zHEVdJlGTWCp5I5YvC9JSMWcKl+DchALMOCEUkuJ/p/3lV6fwwSZb0gaiZIWX4zDriF33pYucko6VxxuchP25KOB4H9Muldp24XXzup2G00amLg4Payu4I0gwwkbzHrvDL7cMHKOXOGfkpz7547ePGC3m+mIzvyKXoSL4TX6aZxjf9WxHI9awHd0nqZ+emd8+JG1kN2y/H9NDmJWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VDd7cFDqVrL9eE0qiU8xBI67p9P7W2WGI4dYohZVd+o=;
 b=iI/y1/+OcjvhzA0HYBE8AUFgvADQL68PMV8qyXJUN5l8OyWJEojcKBhOvkO3FAZg0/ZZXEChLq3FG/o2rZsVKTKds5XHeIahOqH/1qAzIVzpS0tw5iD74TxJXbK5SpsysfIvqfDxhyTsHmBeQvO9YM31m+mP7GSIsoDowBcOdsLbQNu8QJAW3pQWjVaHAvUD2pQ72G9LVtbtGxD34wyPw36LCH35z+gSmyfEGlPth5lH872S/Vs/HYKUMRNqAzWhWsfCAAm37RQ4aIRz9EJGvPfxLA0Cvkjq4NAG3TLW8gMVIkI+jDG9s+O+sSpiSeDWboA4ZQ04RGciUF2XBHmZzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VDd7cFDqVrL9eE0qiU8xBI67p9P7W2WGI4dYohZVd+o=;
 b=FsboqUjXxnW7RihIwQHKlhVS6Juz2wabtlmqsWD4sRxZOKy+JXXv5AxeWZoHs1XAUEWtA16VU7yuUp5FSRewKcaPdDqh8oiziJulBpxLClgm0//ZzM5+YJhUcuGrDq1x2xjNJDTVhx2Tw+SKMFd6nXbWh+jGSH6bWdzkZVhxdMx5GSof/RMTAq92axEI+qyrtgKraGIB70VA42jnkxgVpGlGI5Oss0dES9xm4/D2otz6xm/htRZhA1Wls5+k+5rHhlDJoDtCkyFmgRmVpOgZfLUUcbU+W5I5F/oYmSqtOlnn8E+A8pPhG2caF/pxJCPn43uNrFiOGrTZssEdNAWcHw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by VI1PR04MB6893.eurprd04.prod.outlook.com (2603:10a6:803:133::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5588.12; Fri, 2 Sep
 2022 05:45:34 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5566.021; Fri, 2 Sep 2022
 05:45:34 +0000
Date: Fri, 2 Sep 2022 13:45:28 +0800
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marcel Langner <langner.marcel@myiq.de>
Subject: Re: Slow(er) loading of Grub starting after commit 887f98f0d
Message-ID: <20220902054528.uzdd4ite7ohncgtx@GaryLaptop>
References: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
X-ClientProxiedBy: FR0P281CA0041.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:48::6) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 648abaec-9698-48eb-b911-08da8ca65a89
X-MS-TrafficTypeDiagnostic: VI1PR04MB6893:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Q2msmuKKC9wkE+/6aZxcc3y9ne58kXye3XAz8XH+zk7Wq5yaKAB9/IHEygCh/GfnpJDx7h9H7yGesTGc7kJPJOBUQAgU6lPs3m6nzBrbpdH2Ai+t1Q0Jsk+LJBDhdLNTaNSrDmnV8QeEhipueVzBOCbrGwp6nmHqDjTZC+VeZc6y/+2WeKjUGVwan/TI0pAqEvTalNu46ItDLhy9JkVedV/UPPl+oPZZnqpd/Vo2pLw3Lg0lhUKA6dj3FtrDmfhZ9sw6qcHzXxoRl3OXuusAB8/DI+CSz9AJWH9sdRri8StdvKXO0QpUWVc2kO+/I0IYWdysO36jIrKdKUuiFGtwNgkn7RWKirK+xw6q5zu8Goyo2F85eBuWR60N5HxlWIfjlcsDKEr4aIjah6gvoDhr4Qoj3mV7MCzySBoHyJdQA03t1hmSMC8zcFR8kS/drXSeKWUPTU2ftKFbXXqvacr4/IkZWyX3Dflc92piT3vHTPSHUMo5DViSwdgXsazMGefsO1d8ji2j6rG/2N01ROrzCbNYG5UGwM1BDWkpV5s35seoYPKVDUx8q9z6fzc9uCwwRpUgVDx2vZSm0zb3+K123fW5TYRjsw5sA8ELmqHrB4NPVFc15FV7BdbrTrL9KJaW6Ia07/CY9HOeHRX/dd2t90oYu6hdVz7dzGD1Ev58ee+CFtRjm+ZwMCzNkmAsY3vcisoXFwSfdqv6HwYVMY54mAllt9xeQkffi43HRqBizu4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(7916004)(396003)(346002)(376002)(366004)(39860400002)(136003)(8936002)(83380400001)(186003)(1076003)(2906002)(16799955002)(33716001)(5660300002)(4326008)(66556008)(66946007)(8676002)(66476007)(86362001)(478600001)(966005)(6486002)(316002)(6916009)(6666004)(9686003)(26005)(6512007)(41300700001)(6506007)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?r5wC8dn9pvzvX2WWn0d16BTbpjV0LCt/zvg0tYZDBgDkNFlcdDMc5ngh2JdL?=
 =?us-ascii?Q?RvK7TG806e3R1FVxrwCIFrz/ghM5OJH/QIV3q5Kwjup21vtPr9kjlwm6MW4d?=
 =?us-ascii?Q?DbSb0FX48mJrHoA2Tr/BKAOk/yWIg31IaQTNkd+EilCU6qwx9+h3aGszZ4WX?=
 =?us-ascii?Q?nEA7nItnxeiJUCr60qmVQpUn8B7EL/b4aRrXiOkYO76C/wnlm7Gucm0RcICK?=
 =?us-ascii?Q?S5s5j14KA5NZbTDfTPPyTX5G3L4E/2UdzS1SFnl+u21LsMbEyMjWkLgD71zV?=
 =?us-ascii?Q?mT9dRctnfETiQpZo5ODCzUP031aEugtVc0GDFBUvpcBWo3OvSFaodcnEAcQJ?=
 =?us-ascii?Q?ghpFr5EESdinfBGv7i4qrsw/OmsJgC1fbfFEixTO/1YPCWIYrKTqV9hwqURK?=
 =?us-ascii?Q?E7XoCtyMJfmZzyufTP/r1Ymf6UgN2K4a9Q8CftRH2TnEkNqwC0ZNNccR7kaR?=
 =?us-ascii?Q?vPxoBVIK1XKB2yqmBR1qdUXolzhND1FeukLkQKBdNlC2Nr4Nur8xcYfvYQS9?=
 =?us-ascii?Q?L4Q+lEmhl4JGxGdzQNRPxjvuGGcuH85Rhcsu+ANlFsICKTdnSk5GG4Rnfalq?=
 =?us-ascii?Q?l2/UcF5EFbLhV79OJa/zLClYxPSPu6MKyj7DeOtxyMHiiviiPVKClrIEFIT7?=
 =?us-ascii?Q?CUidOq9P+wocX31brcTyxDzwR+y0qxnphh5dchOzpeMDlMETs1emO3wo1YLW?=
 =?us-ascii?Q?LOdZUiJYF+1WelxzhExxNLJ3jkk3sCeOs9zlzJjAsei6R/B/e5AaP52jUsTC?=
 =?us-ascii?Q?l+S035/uPhF6CAkf6DrDejln1/3MqsuXuPuiot8c26Syb7QW0oRNfGF3lmTm?=
 =?us-ascii?Q?sk2UysYP3QVQEYAqPd33rgIsgwjjW+8M7taF0xWx+YubRyiPalbu4qYBf8cW?=
 =?us-ascii?Q?OHdheIFczL+4vvGQL6ae15UoSr8GCkv/DbVw4H+6J3w0vl7lLeVyJHug1+FN?=
 =?us-ascii?Q?iOk1jKkBOKnXe+COhaJ9k6VyNXLN3cVSWiG6Q2x6QxhGM9Li4lCEDsCAgkKz?=
 =?us-ascii?Q?iEVW9OufzvcZz1QmOIO55sdu9uYR94xdNtPc0mD2aeU8qYVnTOzx0TckUsJC?=
 =?us-ascii?Q?d628UXgFxsGFIcL97Qr1I0mghcvoqHKkusY2rIXOaZMKHIJ+ut3B6kx6R1Ef?=
 =?us-ascii?Q?nhsb3UOQvfAR57NtX7A5aNLNliPzWb096dzZVEd5Yts/oA75qMwczbyFcpYM?=
 =?us-ascii?Q?x+7ms2KnQEl6I3rT7WJTsaMdEYJeIYODGZ1iF2z4RzSYhC7inOv5uOj8mLiP?=
 =?us-ascii?Q?vpcc4p4Rf/+2jZBMulT24NjslhPV/m0PXp6a/EX1qQ7aahhmkWpW7+ERx4GR?=
 =?us-ascii?Q?13CY5egtzhNWgXJsWAIvokO0uQAPo4JEaipaOLPaBL2/6TC/e3QIJ70O5bOJ?=
 =?us-ascii?Q?jea/86MZPAneXDFDCeIMXQ40buCwbA9dojbtp5/vKILHEeqJYm96rtpjREBS?=
 =?us-ascii?Q?lOPkvPsP5g5b/DJrq3eUDl5lgvDYKLhb5h4La4BjI9XX59GiMUvCe4yYhHnm?=
 =?us-ascii?Q?cBmNpPMTt9FUUlCa6dcoRnymBLCkkotvZowx1v1lslPv4hyqXXhHi3l8GXuz?=
 =?us-ascii?Q?194zhuFgM29kSlfpUOBS8MceUQ2ktbQARbLLjkBs?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 648abaec-9698-48eb-b911-08da8ca65a89
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Sep 2022 05:45:33.9812 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gZ9NIqlOIDpZx7ni918MzD1igeoNLmypzEPhdCeD8KMPYSQYtAk9RXcN0YaC6x2y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6893
Received-SPF: pass client-ip=2a01:111:f400:7e1a::61e;
 envelope-from=GLin@suse.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Fri, 02 Sep 2022 05:51:13 -0000

On Thu, Sep 01, 2022 at 06:44:24PM +0200, Marcel Langner via Grub-devel wrote:
> Hi,
> just subscribed coming from arch forum
> (https://bbs.archlinux.org/viewtopic.php?id=279006) to report slower loading
> of grub after commit 887f98f0d.
> The additional delay is around 20s and happens right after I get the message
> Slot 0 opened (as I have a luks encrypted partition) and after selecting a
> menu entry.
I also encountered a similar delay when backporting
887f98f0db4..1df2934822df to openSUSE grub2. The loading of the grub2
menu with openSUSE theme was delayed around 2~3 seconds after applying
the patch set. Without the patch set, the menu showed right after the
"Welcome to Grub" message. 

> From what I have figured out already a new way of allocating memory more
> dynamically was introduced.
> So I played a bit with the code and figured out, that increasing the newly
> introduced DEFAULT_HEAP_SIZE speeds up the boot process again, until it has
> reached no noticeable change from before. At 2MB it was already faster
> loading, at 4MB I could not see any difference from before the change
> anymore.
> 
For my case, I have to increase the default heap size to 8MB to eliminate
the delay totally.

> My guess is that the now additional calls to get the needed memory slows
> down the process. Not all users that reported in the arch forum seem to be
> impacted. I guess it depends on what modules they use and how much memory
> internally is used depending on what is individually configured and how
> (e.g. encryption, type of root fs...).
> 
> I understood the former logic of allocation in a way that (if needed) either
> a maximum 1.6GB of memory is allocated or 1/4 of the installed memory. For
> my system the new code now starts at 1MB (instead of over 1GB) and needs to
> work its way up.
> This new way of allocating seems to try to not simply cancel if a hard coded
> allocation value fails but starts at a very low minimum and tries until the
> available system memory is really exhausted. So basically tries to also
> support lower memory situations better but assuming a minimum of 1MB.
> So far my understanding.
> 
> Assuming my findings can be supported by you, maybe an adjusted allocation
> scheme where 1/4 of the available memory can be used as the default and if
> this is not 1MB one could still cancel and throw errors?
> 
It sounds feasible to bring back the old heap size setting since the setting
already works for years, and the extra memory demands can be covered by the
new dynamic allocation patches.

Gary Lin

> Marcel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


