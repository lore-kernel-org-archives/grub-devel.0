Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C9068E75435
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 08:41:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnay9-0004gF-50; Tue, 03 Oct 2023 04:41:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnay7-0004ZY-6u
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:27 -0400
Received: from mail-am6eur05on2043.outbound.protection.outlook.com
 ([40.107.22.43] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnay5-00034g-3o
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:26 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GDf+rlCn1HuNoJPDYH0txRpxKNtw//uKqL6Ht3/cuh38JCWJzJYcl44zukrRA6r7tvZKFP2fGMAq0J9JFKWBElS1VTceZ/fzUqbGOQav6qE/oeajP9CkXQzaI7KcZmks3GZyGTbj2wzLKzj1YyaaxmbTGl1oFAXUjYF3Eu6+9P+0SivtQUNufYW9JxICCCK63CL+waSoi7qU138EkhbelJa25gNCDZbuGBgw8VNbhIAke00BaUa2V8BRnh1ZRlfa9iExO44Hh+knvUsxLnVRMnLW5surXfEobLn2mkw0MRkRPpiXeK2K/WDuHQwKuQssIEyS7AQ6JOTB6TV+nCHA9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zq+91x01gxrngsgo55nv4GnrcWgttKJiXQvDAjQGjxU=;
 b=hKMo0L7eFxgH9H1AdEXlDc1M4y7J4eZjVuFofxZtcAZ6Hek/JRdOnhTtR9YFqwzdw5rvFiNbL4mZTwj19pI51FyTlfj0vHwWysUhc/roKzvsp9kdWgiWaMest74h2MB2A0+qcN+C2DvnqC3W59+Jyy+0nmSrG4D/WHsanSzTtjZ3spJM3mtjc8WRMkfH+iUHu+MTTPg3C02oKnSLlJ61uEjrm+COFIjSowEvJw1wdeLPN1KoBV3G7SWIGa40bH3S5p+L4UMY7y2FgIaeAY/SKY+YCpFwLYFNYigAi2DMAM7w910zYHgqCZcsbpq5NUFCllQyGWOb1ch4d0m/MPR2Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zq+91x01gxrngsgo55nv4GnrcWgttKJiXQvDAjQGjxU=;
 b=Qho0GXeFU9Eb2iqmJLVCUIqfYxYobKisS619iGcXX0CbK5sD8kwQxhpUh+yZv3fCwNzsuwNQ6UAI8hIgfsyjpN82L31YgO40yokE2zwu4/i+ea0LfnmBeTYM4ricdY2bO3Z/fOZc3T7MgSucmD+xJadJMcTTQvjRXznVKCeDgp2TiEi0TZelFj5VL/R/W9TxMqjLG/+zywro4Al5SEnWSrjz+0SujIQZ5i3xzG8DWIDaovVr5fn++daaGMaHu/Ft3kuC06KHYl2mlzz+HOgwqpA1jIsPoRIj3Zxg71PgoZ2nDC4qnplP1c2YyOqWzaHXaQrIHZ2UNq5yYPTvgQJF2w==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB8476.eurprd04.prod.outlook.com (2603:10a6:102:1df::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 08:41:20 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6838.016; Tue, 3 Oct 2023
 08:41:20 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 16/20] tpm2: Support authorized policy
Date: Tue,  3 Oct 2023 16:38:47 +0800
Message-Id: <20231003083851.30111-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231003083851.30111-1-glin@suse.com>
References: <20231003083851.30111-1-glin@suse.com>
X-ClientProxiedBy: PUZP153CA0008.APCP153.PROD.OUTLOOK.COM
 (2603:1096:301:c2::23) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB8476:EE_
X-MS-Office365-Filtering-Correlation-Id: 284d68ef-f58f-4e60-1314-08dbc3ec8419
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 43eUbDHMOLF1XMvFubU7isvyhqMAezjp6ooBM29w/8wiygknFp4D/pxIsfDF97Ti495FUANVK2piFats5IEiAXghjRt6luN1qwHkhpW+xHi/Vz94CaX+ivKuk69ugOhcRF5hve7hOcze8EB7Z7FMOB5jLucianVa8eIfFwKSAgFPsADnmuU9muJ9fVLaZOgx6mI6FWjRTfYrvgKsZ8CYszjtxVFRfGD9f/lJXggSqilINhW5CduJT6DNCoRNofFuTfcZCb3eTyPnZEfSjqh7q6w07cM03Fb9LSIEHTY6LzzWKJ5j+AYbMgqdHDTh0vUklHP+IdYmoQpdq9GtMLehEalPKu8XfirTWhh9Hu5q0uhpkRE27DvVM2BG/F7H/lygHkoH41BBaXG5B1zbDzw0fLsj4PBph+PjHQgPGO2ef5dn+5LLD/ZrcURHTTDBj/AwF4JC0SxIEV71Gq1SnMA/TlNelqfpGWaiQDBCzygac4GV4Qvjv9oMCcL5lJ4ssmifMzKP65pzK0EHwmCI7H955k3ofczOom79oecu+7oq9Gw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(396003)(366004)(39860400002)(376002)(230922051799003)(451199024)(64100799003)(1800799009)(186009)(41300700001)(1076003)(107886003)(6512007)(6486002)(966005)(2616005)(6506007)(19627235002)(316002)(66946007)(66556008)(66476007)(54906003)(6916009)(4326008)(8676002)(8936002)(26005)(5660300002)(6666004)(478600001)(7416002)(2906002)(83380400001)(36756003)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Euwzq+koC5X6ZnNg5jsWiOPIqQWxqEOjHOjhOSSzDm15Goh8WFQ98Ny6E9NJ?=
 =?us-ascii?Q?tNRHMyUC4Iqz99uoN/3KOM0tAx5lRtPu6a7+6pZF4HNNdWObpm83cdXVBTqL?=
 =?us-ascii?Q?3f+w2IDDUxz+miWo+rP7VdvcBsI8gz0cOeENDZgkJ/kXwrpoikZSZqGGTM0G?=
 =?us-ascii?Q?KzULvsO07PDKcxRpk2Av6aP04N+UQk1LR0yUlUmH7f9H9wrjmDlpcFE0cH5b?=
 =?us-ascii?Q?HITEPfUg7F2i4PzBkusITyLxdVtbA6AvNHU/RsGhdy0Wb+z7tNGb14NKfNAA?=
 =?us-ascii?Q?0vx6vwY1gK9a+5dno2/9aA+QqEVKOgPKWAN6WEltjZ9C4bwEwm+ifPNjPcX2?=
 =?us-ascii?Q?H79YJ58I5Qno7qQGsUP2B+/kRg9m/lrWls4UECeMeQPrP4iyHZ0BGOxbI3KK?=
 =?us-ascii?Q?0LZ9Vjryy00/w8A1kKRjBAyenDA24O5uQEzkgrLyeJPc2lMVenBKCfrDqqct?=
 =?us-ascii?Q?xY4Mqrp39jHh18hc/xkZzoUOjWAP3srxercC+eOGBNdCqkOFV1EbirsAszOC?=
 =?us-ascii?Q?N58aOVFRSQLYvByXEdhMjP8mHxYW9AsmlhO9Ng/jg9seSSHL+g9HEPTNjQ3I?=
 =?us-ascii?Q?nnG+GaZFDOZ/P5odFgt7wDbF6MRQuPb6xqrVDdRYa/TWWvq9GLz91aRJe0mT?=
 =?us-ascii?Q?YqqRAuWGbjZQbD4FsJV2Hv/bOpuWjUEZRgv14L/F/i/UOQVyuia91AZZOtOp?=
 =?us-ascii?Q?yFxY0d0O1UwvEVwzQaV+xc4oknHa7k0wWWiUIHR6U1fQotLeuyXK8p4Hnf5j?=
 =?us-ascii?Q?NOc7LwTrzY8+vXaiMJwVTEnoe7iT3tD4QwQjGmVv4+AaXE4Y01OYQOViytSW?=
 =?us-ascii?Q?/WYPuhTcF/dMp8j64Z8v4DEUZaOv3mHrerSNAAQ6zoOEw0vFKyLb+B+JZkYo?=
 =?us-ascii?Q?Fh9fY0PnbO5kCcbBlOWeLXx04xFp75ZVHC576CXUzuify14gOJLlQJBcJ4v5?=
 =?us-ascii?Q?2cqxd5ecROsFIQSVkGehdeKn8S42X5xCdthYOiv2UPzn/0DBKtLnxMf7EPk2?=
 =?us-ascii?Q?RAGLYQGidipaM1uNJUzgP0amca38VvbvPEViTb5/U4+054lHDcMZByzDVX5o?=
 =?us-ascii?Q?ZAhGhRP/Azd/8B3clqPPN4JKb4dkYLE+RacyZLgqqkh2ByjoAWp50LeGVpBG?=
 =?us-ascii?Q?JgCkwYCilhYHnO0rkoNVYGKbGC8psGWv1dYh50VHxAG9IIEqqDJEeD/c5ZW8?=
 =?us-ascii?Q?/okfKm8aiNNWRhwwk2f5SP4NbrW43D0eqreJPCg6KdHxeYKQOjrObnYU8Eqi?=
 =?us-ascii?Q?Uhf/ek+ts1ILfosOajMWcxPf/VShu2/kSnDCIkqaivaE3kbsD+n9xPLK6gQ6?=
 =?us-ascii?Q?nA2qLTHbrZMyAF2G66KyPah9rNu0wh4F718suqnSpNRCnx9Ba3N3wTWYRaoE?=
 =?us-ascii?Q?/KNO4DTtGyWeubSttc3QsHEKbgDi/GWPytHHwj7eDvAA4QiJ0VnzffP076T+?=
 =?us-ascii?Q?K5Q7AKBeSgysJ8NR3CVAB1OgSZFIgJiuIx+gkKkJZE+jDf6pJS7zvSXPuBJH?=
 =?us-ascii?Q?UXQJwpFjqSjwfAJM6/gLJ6u07DlX3FYTJaq/U0aTG4DHhqOonJXPaUgQLJMY?=
 =?us-ascii?Q?ZPnIeK89l70yRFM6Rrw=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 284d68ef-f58f-4e60-1314-08dbc3ec8419
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 08:41:20.0239 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MFdlollDDcx/Tzdk4YDm/O8q3Dbh8yPrGmnUEVP3CzB0hEyM1dM11RLxNMWb4QF5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8476
Received-SPF: pass client-ip=40.107.22.43; envelope-from=GLin@suse.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.587, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, 'Daniel Kiper ' <dkiper@net-space.pl>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, rharwood@redhat.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaGFuZGxlcyB0aGUgVFBNMl9Qb2xpY3lBdXRob3JpemUgY29tbWFuZCBmcm9t
IHRoZSBrZXkgZmlsZQppbiBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdC4KClRQTTJfUG9saWN5QXV0
aG9yaXplIGlzIHRoZSBlc3NlbnRpYWwgY29tbWFuZCB0byBzdXBwb3J0IGF1dGhvcml6ZWQKcG9s
aWN5IHdoaWNoIGFsbG93cyB0aGUgdXNlcnMgdG8gc2lnbiBUUE0gcG9saWNpZXMgd2l0aCB0aGVp
ciBvd24ga2V5cy4KUGVyIFRQTSAyLjAgS2V5IEZpbGUoKjEpLCBDb21tYW5kUG9saWN5IGZvciBU
UE0yX1BvbGljeUF1dGhvcml6ZQpjb21wcmlzZXMgJ1RQTTJCX1BVQkxJQyBwdWJrZXknLCAnVFBN
MkJfRElHRVNUIHBvbGljeV9yZWYnLCBhbmQKJ1RQTVRfU0lHTkFUVVJFIHNpZ25hdHVyZScuIFRv
IHZlcmlmeSB0aGUgc2lnbmF0dXJlLCB0aGUgY3VycmVudCBwb2xpY3kKZGlnZXN0IGlzIGhhc2hl
ZCB3aXRoIHRoZSBoYXNoIGFsZ29yaXRobSB3cml0dGVuIGluICdzaWduYXR1cmUnLCBhbmQgdGhl
bgonc2lnbmF0dXJlJyBpcyB2ZXJpZmllZCB3aXRoIHRoZSBoYXNoZWQgcG9saWN5IGRpZ2VzdCBh
bmQgJ3B1YmtleScuIE9uY2UKVFBNIGFjY2VwdHMgJ3NpZ25hdHVyZScsIFRQTTJfUG9saWN5QXV0
aG9yaXplIGlzIGludm9rZWQgdG8gYXV0aG9yaXplIHRoZQpzaWduZWQgcG9saWN5LgoKVG8gY3Jl
YXRlIHRoZSBrZXkgZmlsZSB3aXRoIGF1dGhvcml6ZWQgcG9saWN5LCBoZXJlIGFyZSB0aGUgcGNy
LW9yYWNsZSgqMikKY29tbWFuZHM6CgogICMgR2VuZXJhdGUgdGhlIFJTQSBrZXkgYW5kIGNyZWF0
ZSB0aGUgYXV0aG9yaXplZCBwb2xpY3kgZmlsZQogICQgcGNyLW9yYWNsZSBcCgktLXJzYS1nZW5l
cmF0ZS1rZXkgXAoJLS1wcml2YXRlLWtleSBwb2xpY3kta2V5LnBlbSBcCgktLWF1dGggYXV0aG9y
aXplZC5wb2xpY3kgXAoJY3JlYXRlLWF1dGhvcml6ZWQtcG9saWN5IDAsMiw0LDcsOQoKICAjIFNl
YWwgdGhlIHNlY3JldCB3aXRoIHRoZSBhdXRob3JpemVkIHBvbGljeQogICQgcGNyLW9yYWNsZSBc
CgktLWtleS1mb3JtYXQgdHBtMi4wIFwKCS0tYXV0aCBhdXRob3JpemVkLnBvbGljeSBcCgktLWlu
cHV0IGRpc2stc2VjcmV0LnR4dCBcCgktLW91dHB1dCBzZWFsZWQua2V5IFwKCXNlYWwtc2VjcmV0
CgogICMgU2lnbiB0aGUgcHJlZGljdGVkIFBDUiBwb2xpY3kKICAkIHBjci1vcmFjbGUgXAoJLS1r
ZXktZm9ybWF0IHRwbTIuMCBcCgktLXByaXZhdGUta2V5IHBvbGljeS1rZXkucGVtIFwKCS0tZnJv
bSBldmVudGxvZyBcCgktLXN0b3AtZXZlbnQgImdydWItZmlsZT1ncnViLmNmZyIgXAoJLS1hZnRl
ciBcCgktLWlucHV0IHNlYWxlZC5rZXkgXAoJLS1vdXRwdXQgc2VhbGVkLnRwbSBcCglzaWduIDAs
Miw0LDcuOQoKVGhlbiBzcGVjaWZ5IHRoZSBrZXkgZmlsZSBhbmQgdGhlIGtleSBwcm90ZWN0b3Ig
dG8gZ3J1Yi5jZmcgaW4gdGhlIEVGSQpzeXN0ZW0gcGFydGl0aW9uOgoKdHBtMl9rZXlfcHJvdGVj
dG9yX2luaXQgLS10cG0ya2V5PShoZDAsZ3B0MSkvYm9vdC9ncnViMi9zZWFsZWQudHBtCmNyeXB0
b21vdW50IC11IDxQQVJUX1VVSUQ+IC1QIHRwbTIKCkZvciBhbnkgY2hhbmdlIGluIHRoZSBib290
IGNvbXBvbmVudHMsIGp1c3QgcnVuIHRoZSAnc2lnbicgY29tbWFuZCBhZ2Fpbgp0byB1cGRhdGUg
dGhlIHNpZ25hdHVyZSBpbiBzZWFsZWQudHBtLCBhbmQgVFBNIGNhbiB1bnNlYWwgdGhlIGtleSBm
aWxlCndpdGggdGhlIHVwZGF0ZWQgUENSIHBvbGljeS4KCigqMSkgaHR0cHM6Ly93d3cuaGFuc2Vu
cGFydG5lcnNoaXAuY29tL2RyYWZ0LWJvdHRvbWxleS10cG0yLWtleXMuaHRtbAooKjIpIGh0dHBz
Oi8vZ2l0aHViLmNvbS9va2lyY2gvcGNyLW9yYWNsZQoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMgfCA5OCArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDk4IGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCmluZGV4IDk2MDVkZGJjNy4uMWQ1ZmQ2ZWRhIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYworKysgYi9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYwpA
QCAtNDU5LDYgKzQ1OSwxMDEgQEAgZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wb2xpY3lwY3IgKFRQTUlf
U0hfQVVUSF9TRVNTSU9OIHNlc3Npb24sCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQogCitz
dGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wb2xpY3lhdXRob3JpemUgKFRQ
TUlfU0hfQVVUSF9TRVNTSU9OIHNlc3Npb24sCisJCQkJICAgICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1
ZmZlciAqY21kX2J1ZikKK3sKKyAgVFBNMkJfUFVCTElDIHB1YmtleTsKKyAgVFBNMkJfRElHRVNU
IHBvbGljeV9yZWY7CisgIFRQTVRfU0lHTkFUVVJFIHNpZ25hdHVyZTsKKyAgVFBNMkJfRElHRVNU
IHBjcl9wb2xpY3k7CisgIFRQTTJCX0RJR0VTVCBwY3JfcG9saWN5X2hhc2g7CisgIFRQTUlfQUxH
X0hBU0ggc2lnX2hhc2g7CisgIFRQTVRfVEtfVkVSSUZJRUQgdmVyaWZpY2F0aW9uX3RpY2tldDsK
KyAgVFBNX0hBTkRMRSBwdWJrZXlfaGFuZGxlID0gMDsKKyAgVFBNMkJfTkFNRSBwdWJuYW1lOwor
ICBUUE1fUkMgcmM7CisgIGdydWJfZXJyX3QgZXJyOworCisgIGdydWJfdHBtMl9tdV9UUE0yQl9Q
VUJMSUNfVW5tYXJzaGFsIChjbWRfYnVmLCAmcHVia2V5KTsKKyAgZ3J1Yl90cG0yX211X1RQTTJC
X0RJR0VTVF9Vbm1hcnNoYWwgKGNtZF9idWYsICZwb2xpY3lfcmVmKTsKKyAgZ3J1Yl90cG0yX211
X1RQTVRfU0lHTkFUVVJFX1VubWFyc2hhbCAoY21kX2J1ZiwgJnNpZ25hdHVyZSk7CisgIGlmIChj
bWRfYnVmLT5lcnJvciAhPSAwKQorICAgIHsKKyAgICAgIGVyciA9IEdSVUJfRVJSX0JBRF9BUkdV
TUVOVDsKKyAgICAgIHJldHVybiBncnViX2Vycm9yIChlcnIsIE5fKCJGYWlsZWQgdG8gdW5tYXJz
aGFsIHRoZSBidWZmZXIgZm9yICIKKwkJCQkgIlRQTTJfUG9saWN5QXV0aG9yaXplIikpOworICAg
IH0KKworICAvKiBSZXRyaWV2ZSBQb2xpY3kgRGlnZXN0ICovCisgIHJjID0gVFBNMl9Qb2xpY3lH
ZXREaWdlc3QgKHNlc3Npb24sIE5VTEwsICZwY3JfcG9saWN5LCBOVUxMKTsKKyAgaWYgKHJjICE9
IFRQTV9SQ19TVUNDRVNTKQorICAgIHsKKyAgICAgIGVyciA9IEdSVUJfRVJSX0JBRF9ERVZJQ0U7
CisgICAgICBncnViX2Vycm9yIChlcnIsIE5fKCJGYWlsZWQgdG8gZ2V0IHBvbGljeSBkaWdlc3Qg
KFRQTSBlcnJvcjogMHgleCkuIiksCisJCSAgcmMpOworICAgICAgcmV0dXJuIGVycjsKKyAgICB9
CisKKyAgLyogQ2FsY3VsYXRlIHRoZSBkaWdlc3Qgb2YgdGhlIHBvbGN5IGZvciBWZXJpZnlTaWdu
YXR1cmUgKi8KKyAgc2lnX2hhc2ggPSBUUE1UX1NJR05BVFVSRV9nZXRfaGFzaF9hbGcgKCZzaWdu
YXR1cmUpOworICBpZiAoc2lnX2hhc2ggPT0gVFBNX0FMR19OVUxMKQorICAgIHsKKyAgICAgIGVy
ciA9IEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKKyAgICAgIGdydWJfZXJyb3IgKGVyciwgTl8oIkZh
aWxlZCB0byBnZXQgdGhlIGhhc2ggYWxnb3JpdGhtIG9mIHRoZSBzaWduYXR1cmUiKSk7CisgICAg
ICByZXR1cm4gZXJyOworICAgIH0KKyAgcmMgPSBUUE0yX0hhc2ggKE5VTEwsIChUUE0yQl9NQVhf
QlVGRkVSICopJnBjcl9wb2xpY3ksIHNpZ19oYXNoLAorCQkgIFRQTV9SSF9OVUxMLCAmcGNyX3Bv
bGljeV9oYXNoLCBOVUxMLCBOVUxMKTsKKyAgaWYgKHJjICE9IFRQTV9SQ19TVUNDRVNTKQorICAg
IHsKKyAgICAgIGVyciA9IEdSVUJfRVJSX0JBRF9ERVZJQ0U7CisgICAgICBncnViX2Vycm9yIChl
cnIsIE5fKCJGYWlsZWQgdG8gY3JlYXRlIFBDUiBwb2xpY3kgaGFzaCAoVFBNMl9IYXNoIGZhaWxl
ZCAiCisJCQkgICJ3aXRoIFRTUy9UUE0gZXJyb3IgJXUpIiksIHJjKTsKKyAgICAgIHJldHVybiBl
cnI7CisgICAgfQorCisgIC8qIExvYWQgdGhlIHB1YmxpYyBrZXkgKi8KKyAgcmMgPSBUUE0yX0xv
YWRFeHRlcm5hbCAoTlVMTCwgTlVMTCwgJnB1YmtleSwgVFBNX1JIX09XTkVSLAorCQkJICAmcHVi
a2V5X2hhbmRsZSwgJnB1Ym5hbWUsIE5VTEwpOworICBpZiAocmMgIT0gVFBNX1JDX1NVQ0NFU1Mp
CisgICAgeworICAgICAgZXJyID0gR1JVQl9FUlJfQkFEX0RFVklDRTsKKyAgICAgIGdydWJfZXJy
b3IgKGVyciwgTl8oIkZhaWxlZCB0byBsb2FkIHB1YmxpYyBrZXkgKFRQTTJfTG9hZEV4dGVybmFs
IGZhaWxlZCAiCisJCQkgICJ3aXRoIFRTUy9UUE0gZXJyb3IgJXUpIiksIHJjKTsKKyAgICAgIHJl
dHVybiBlcnI7CisgICAgfQorCisgIC8qIFZlcmlmeSB0aGUgc2lnbmF0dXJlIGFnYWluc3QgdGhl
IHB1YmxpYyBrZXkgYW5kIHRoZSBwb2xpY3kgZGlnZXN0ICovCisgIHJjID0gVFBNMl9WZXJpZnlT
aWduYXR1cmUgKHB1YmtleV9oYW5kbGUsIE5VTEwsICZwY3JfcG9saWN5X2hhc2gsICZzaWduYXR1
cmUsCisJCQkgICAgICZ2ZXJpZmljYXRpb25fdGlja2V0LCBOVUxMKTsKKyAgaWYgKHJjICE9IFRQ
TV9SQ19TVUNDRVNTKQorICAgIHsKKyAgICAgIGVyciA9IEdSVUJfRVJSX0JBRF9ERVZJQ0U7Cisg
ICAgICBncnViX2Vycm9yIChlcnIsIE5fKCJGYWlsZWQgdG8gdmVyaWZ5IHNpZ25hdHVyZSAoVFBN
Ml9WZXJpZnlTaWduYXR1cmUgIgorCQkJICAiZmFpbGVkIHdpdGggVFNTL1RQTSBlcnJvciAldSki
KSwgcmMpOworICAgICAgZ290byBlcnJvcjsKKyAgICB9CisKKyAgLyogQXV0aG9yaXplIHRoZSBz
aWduZWQgcG9saWN5IHdpdGggdGhlIHB1YmxpYyBrZXkgYW5kIHRoZSB2ZXJpZmljYXRpb24gdGlj
a2V0ICovCisgIHJjID0gVFBNMl9Qb2xpY3lBdXRob3JpemUgKHNlc3Npb24sIE5VTEwsICZwY3Jf
cG9saWN5LCAmcG9saWN5X3JlZiwgJnB1Ym5hbWUsCisJCQkgICAgICZ2ZXJpZmljYXRpb25fdGlj
a2V0LCBOVUxMKTsKKyAgaWYgKHJjICE9IFRQTV9SQ19TVUNDRVNTKQorICAgIHsKKyAgICAgIGVy
ciA9IEdSVUJfRVJSX0JBRF9ERVZJQ0U7CisgICAgICBncnViX2Vycm9yIChlcnIsIE5fKCJGYWls
ZWQgdG8gYXV0aG9yaXplIFBDUiBwb2xpY3kgKFRQTTJfUG9saWN5QXV0aG9yaXplICIKKwkJCSAg
ImZhaWxlZCB3aXRoIFRTUy9UUE0gZXJyb3I6IDB4JXUpLlxuIiksIHJjKTsKKyAgICAgIGdvdG8g
ZXJyb3I7CisgICAgfQorCisgIGVyciA9IEdSVUJfRVJSX05PTkU7CisKK2Vycm9yOgorICBUUE0y
X0ZsdXNoQ29udGV4dCAocHVia2V5X2hhbmRsZSk7CisKKyAgcmV0dXJuIGVycjsKK30KKwogc3Rh
dGljIGdydWJfZXJyX3QKIGdydWJfdHBtMl9wcm90ZWN0b3JfZW5mb3JjZV9wb2xpY3kgKHRwbTJr
ZXlfcG9saWN5X3QgcG9saWN5LCBUUE1JX1NIX0FVVEhfU0VTU0lPTiBzZXNzaW9uKQogewpAQCAt
NDc4LDYgKzU3Myw5IEBAIGdydWJfdHBtMl9wcm90ZWN0b3JfZW5mb3JjZV9wb2xpY3kgKHRwbTJr
ZXlfcG9saWN5X3QgcG9saWN5LCBUUE1JX1NIX0FVVEhfU0VTU0lPCiAgICAgY2FzZSBUUE1fQ0Nf
UG9saWN5UENSOgogICAgICAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wb2xpY3lwY3IgKHNl
c3Npb24sICZidWYpOwogICAgICAgYnJlYWs7CisgICAgY2FzZSBUUE1fQ0NfUG9saWN5QXV0aG9y
aXplOgorICAgICAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wb2xpY3lhdXRob3JpemUgKHNl
c3Npb24sICZidWYpOworICAgICAgYnJlYWs7CiAgICAgZGVmYXVsdDoKICAgICAgIHJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsCiAJCQkgTl8oIlVua25vd24gVFBNIENv
bW1hbmQ6IDB4JXgiKSwgcG9saWN5LT5jbWRfY29kZSk7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
