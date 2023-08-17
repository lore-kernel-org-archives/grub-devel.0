Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0270C2FC0F
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 03:13:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWTS9-0006rS-BX; Wed, 16 Aug 2023 23:13:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTRa-0005iR-00
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:10 -0400
Received: from mail-he1eur01on2087.outbound.protection.outlook.com
 ([40.107.13.87] helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTRV-0006eC-6E
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:03 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lY7SVQnVUXgmqnXuLtaegbJGJqDrBgNa02ilt5ub7+TXT5D9rtCKo5n8McEzdP4sveSI0AOI0+u1JP7RzyvfZwyYBjQGF3Lyf1ketHNFEB6sy8kMJJKbn1DjSbwVz2e+GsTSuwsXjWe1dovNLCUZLYKNJ/TKgRCzlYznubNDI16qkq0FMiEP629QZUavADIb6gnycdxOVxIZzu+pWkNGryssOXm26EUwDG0HtmyZXP8J5g0Hh2dJW/oHEL1wYZXUNxbHaA6egSpdSufEUIAc0Eq6H8pa7TWomu/W0BuQ0gPLHq8GGz7AbEJ9bddFyFjSJ0lBSkEieXzBQtAKYR9XEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wws78TCU5zSwa4NRzRuCOHVZCNvjTTH2jQVFNddUpNU=;
 b=dAM2NbDIIPmBpaQqnKWAu1CvF/v36JZ3unit/v7BgxLq56Fs3c/ErC5siyn3DrcbJ7sdxkBCMysLCqD6ew3Wn1UYnM9rtoXjwNYZmU1Ne6EkZhBgnHHx09gI+C0CXRAjL+LSKOaCIB5/kIO1EW2AdwtiIiH1mSy/S2P1AB7zs047fVQeAQPkOX7uapKgoGDB1/wLqTMHTjVMbuMhT8od9VxEDFKbOUuFffcj2FDZWJ1mYc+7xkGW7Vz45RtbxxdTL+Icrz95fzaZhqbkIxmoYX1Ar2rK1qQqYMECErmBDpydB7kWlP7GRxsGxboiOZq3IEEQG0Ud52slB2a29qQ/Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wws78TCU5zSwa4NRzRuCOHVZCNvjTTH2jQVFNddUpNU=;
 b=VKo57QLRabxQoQds4IWW3cYIyPtN6E+GDNpW1bdjyYBAkHhWg8L5Xcw0JsFGeLnDnnvdsDUzmvv2s+6ZMlcif+QnKI9wcDm7mxVboTXlQXeBShAH46iQwNiQg/5ksfHF0CLySDvMgQSfdhD6rSa2b+nAdsxGm9y77+ElinCu3Z/pf43evq/CXnbnS21koOcXvZqHtRW4dQQFHOzMnzwxOgSZUKgy/kBKaBVa2s800Vi6uWtvztqIDqdr270c6AtkzPf+N5V0Iuxyumundyr82/4RYawMWOB0PSjsGXbpI8co7hCR51tXGuMs1OCjXGlUkciohuFBbERA4pLKJtjKeg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB9074.eurprd04.prod.outlook.com (2603:10a6:102:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.31; Thu, 17 Aug
 2023 03:12:58 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6678.031; Thu, 17 Aug 2023
 03:12:58 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 16/20] tpm2: Support authorized policy
Date: Thu, 17 Aug 2023 11:10:06 +0800
Message-Id: <20230817031010.5299-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
References: <20230817031010.5299-1-glin@suse.com>
X-ClientProxiedBy: TY2PR0101CA0004.apcprd01.prod.exchangelabs.com
 (2603:1096:404:92::16) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB9074:EE_
X-MS-Office365-Filtering-Correlation-Id: 43994752-e1b9-453b-6c4e-08db9ecfdb78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ivJbfuiWgPLNCsF33MKOKdVzMFDaWMYjZrp17NgGS+M5KoTbbDBHNxOgb9L1K7fXb6GyD05GZuBKEyBRR/IjVN22CO3Pizau0gSnoZx2mqCSr3rh8AltQD7jRoePGv77qVPNLQW9/DPL83eindYtu5h5J8K6uSbUkx+OakH0WPwGADlYNlCbwY/pbWv1ZuhxA7xABw6pK5pk4MUsbA3A+dMXGJgTevKosgTInVLvBwqrxDeqctp62YLsQ4S2j5XAc2MFaKoBw/Ide7k49DLtz5dAuEL4oGfGLuRecPALYZp+DyRLp46DzrJhQt+WQh+1P/3zLASaPN2WEXeW4wZ3QGUFix0dx9Xq3rLXFN3JHYCw2ATknRZkx/ZCJhpjXAuCLEQ973GwLmfTGb1DqgPkdnAHjW7RMEhsmALSnVRBA7MNfRIK3UOQHHZ3u1wkVfzoWtFk2pYzB64+D8BcILNpJSjJjJ7jWWotcWsR6KH/CXZoKTrMSi8pz4Udz+zl/KhDcg6SKd5VfsU1AOHwFbo8ggG5khUhzbLgF7LV9dJAGfU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(136003)(366004)(346002)(396003)(376002)(186009)(451199024)(1800799009)(54906003)(66476007)(66946007)(66556008)(5660300002)(2616005)(1076003)(41300700001)(478600001)(6916009)(2906002)(316002)(966005)(7416002)(8936002)(8676002)(4326008)(19627235002)(6512007)(6666004)(6486002)(6506007)(36756003)(107886003)(83380400001)(38100700002)(86362001)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nvD1AhX7F+VFKx7asIzlVMfXx35PRbCfg8UiM42ZgLZ6Y3NeN7zJXs2sWABM?=
 =?us-ascii?Q?CoGY9KRlvuSC7QXm73wbYn8yoUpVrMjf4uO2GsvXVebnrnlFxa5hxalzgZgB?=
 =?us-ascii?Q?KWaUwyZk0zOEq4HArdksDH0N5zE1D9aLgo1R8EN0OuafLRaMCrvCwR2YbOYz?=
 =?us-ascii?Q?wmkKlkBPpwYzOXlYyfYBOaSeo4Js8VdJAnoSWqi+2YT3CgMaQIyZFcKjwFyl?=
 =?us-ascii?Q?fWBr2RFSJTxZUPs1WxPEDBur3q8GOAqxNDhV838QnUmjN7dJ4T2k75VNikjP?=
 =?us-ascii?Q?HcEa7qKIEyvMAKTxnUKtF0jC25PzYPD50ljeC0W+2TIl7TnLdcuuPPliscxb?=
 =?us-ascii?Q?64UFpKcG7KwvD1wZUhTpQ0bcymlMwJl/b21YbfkKKLlaahJFBteITZIh8+MI?=
 =?us-ascii?Q?ewlwYkAMaFcaDsvReLaDx3Y57g/7j+USMWkSyenLuyhkBlM6/6g7P+L4qj8b?=
 =?us-ascii?Q?wDYqtGq22a7w7Qaw7vmbCIgUszmIT+sWnF93MWLy0mfyHZStN+iQzHrAew53?=
 =?us-ascii?Q?zGZ8lYq8rV4+h6qYYLsdWwfWOqJpJfpbc7WRW4RHcqFUK7V/EMEn7jUb5eDo?=
 =?us-ascii?Q?lpbklN6TzJIOdAKFQrkAVzgaEWaptClvxsofzVF6ndv9ef/WoJKixcvP1ZY4?=
 =?us-ascii?Q?fdzzx56ClmcDa/ZG/3vxIOq/2ddD8pSA1hB05I2XE3oD2Zpvr7r4063bM9bn?=
 =?us-ascii?Q?iZgH1FckowOVx7HUfXxHLT3Lqo/dDhWTTfJarCtaXwluz1x6p86AnuOuWyay?=
 =?us-ascii?Q?+fjtcibtZW+rn5f3rcMC2bHo/eawGoNiCiCP8gyallVny33NAZJRxZ2kEYCs?=
 =?us-ascii?Q?9uG7r61WmRITLTd0BBDwYsJF4QyXOw+3MCZjGbWFfPUoXGtcLyXpqYh/FbRu?=
 =?us-ascii?Q?wrJjDrHMkphLv/Q2+lmqmz/c7hxwGUGttPypzY7ywE9FZ8f4jdc/qQuVV5Qv?=
 =?us-ascii?Q?T7WkFAauIcxPLpzL/vSyZEAJfWjcRoHGKtZz3tRLvexv2hlyFsmwFuMLTbLr?=
 =?us-ascii?Q?/NvQOPbqWEaT9Gahzx2q93iaXWj4BWy169yPww/kZ0egLLQBkhJ951MW7ohd?=
 =?us-ascii?Q?8MBsB8gJoO1141xiT4rjEHOLntSJnyaVHecQjd7qXl6KRWKhtgt5gHlNPwdh?=
 =?us-ascii?Q?VuzUkH9+9o4y563rOcTn1YKxtJU2TPKRRc2RNGSOyq7+9z5fe3Tpjvt/rUNN?=
 =?us-ascii?Q?H4h/v9BsFYIt5sG1cp+wwgmGaCX3TRvFiBtZ3Xj+zrgNxvQvjXstNK2/ZN/r?=
 =?us-ascii?Q?lDJFm+VhmpaEeyFn19mwap8Vz9SA6aCAFNwy6/QPb+OS6wnTc6vn25L0DtaO?=
 =?us-ascii?Q?COXkEa58ejhqJrgeC51oO02dgz6XI714/r7+GZY17JBld6V+psetj1DJCWDI?=
 =?us-ascii?Q?4NVtrNTVCGDDY8iic2NcQFrl6KvUyr7/EtxC3EDSXIPTU7KwPhpwkhGKR6od?=
 =?us-ascii?Q?a/FRJWtE0kbDfngg3ZlLo2uO8wLsSSQQImbC5PCL86HpypqjjYa/bUG0OTJU?=
 =?us-ascii?Q?xURKs1bJ94unHb0Lbq1QwLitkK8glCA+Ytxdh3CrGGlxpBVDia8nFhLzhA00?=
 =?us-ascii?Q?2DUbmfC05kKHZsBbCQZYdFVT9Cv8D7bBAx3nf3bo?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43994752-e1b9-453b-6c4e-08db9ecfdb78
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2023 03:12:58.3916 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WRya0Ta8hazkC4fQjvAquh8iINhMJc907jrOmo9dYDPRB/K1sVKokiXP6ljIu0g+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9074
Received-SPF: pass client-ip=40.107.13.87; envelope-from=GLin@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
Y29yZS90cG0yL21vZHVsZS5jCmluZGV4IDUyNzQyOTZiNy4uZTUyMzVjMmFjIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYworKysgYi9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYwpA
QCAtNDU0LDYgKzQ1NCwxMDEgQEAgZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wb2xpY3lwY3IgKFRQTUlf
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
NDczLDYgKzU2OCw5IEBAIGdydWJfdHBtMl9wcm90ZWN0b3JfZW5mb3JjZV9wb2xpY3kgKHRwbTJr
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
