Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18D48C2FC04
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 03:14:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWTSD-0007TM-DY; Wed, 16 Aug 2023 23:13:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTSC-0007Nx-Lg
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:44 -0400
Received: from mail-he1eur01on2077.outbound.protection.outlook.com
 ([40.107.13.77] helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTSA-0006tP-Ap
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:44 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=WlPQSuIWu9icF55NsbNKpQ3xLF0S3hkOlCELvOekqiE9lzMuY8EeJ95ElJMT3PmxZoNYjgIHh9bASW2NcgLZ0KHGas4Iwg/bmCvR1ID7AJpiknD5HT+2nFzyho4WIlEoCGw+wJ+hr5OvAylBEvPHjTJ3Yzss30nmVrRc216BRMewZUgQLviSHcAW2CdNI1UC39XuEoPs7cgZXu6bIF4oWS5i/U+HW8xC4ibCzf43zKIF4ai9Hg4lvECimqqS0fh/t7N2/pdt1GsoNT9TRB2CJ59x/Xzh9eObSAqeFY09sp/2FrrzDgywMG5j0rNjTracY8hT2eBCuojhqwa9o60dIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BtDHb7pJJDEUnQkAf1O9/m/wSTZaf4fr3/WPfzFqq/A=;
 b=FFg2AblKYDWcEi6bPrF08Osxey8bI9d0YJkoecia9gGWuqWFUl4ukHi5Gxaqd/+MmPc/AOCPttXF9r4F+dZFat15zsv7sGAI4OtMmeN7M1WIxYx3St80K4zzReYIjCjC2DRTK1RtoLWMyeKfwnQSFOVSNjlImgvrysxCwTnj9BtriUm09Y0VfmHU7IHgsi5e0wqJtEUmqQ3gutSvYIIkms6BJlDDuZ74h/2uALg2vau4QvPkJxs85lDAD1flo7W5owurpA4hs5PIzoBoF/O31DPa6Oa2UYnv2/OeTaYVaemqZKZZDaS8yWS6ce/Ph6sxA2Q6GMiDLklgmQUg8XD4yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BtDHb7pJJDEUnQkAf1O9/m/wSTZaf4fr3/WPfzFqq/A=;
 b=mGDMnh6mhn5MgOYH/1KMD6nLnob1P7iOwMDrQaofShUwpHwR2rpmEAs2xuNUuHqAFiYc3HgHjXifKUlM3uzeY3E+AhyELXwUuIt1mf/V6Skwn+HjvdA9s8nFEKj1WNZ5CUQ7SPRycM2nT6VukyCoYvl/OwlulJJvUwywdQqT4tslTPQYFBRlzHwOR37fdSH8H/p350gD6GJqH1yuAkzkcl7As/SnHwqqRGeGFj7WBqUXywANajmkS2wMF2Vuf7aSbusKfm63pSb88i+4xptvn0beNBW+WguLA/tiMs3Vrd6I6dM4zOQvLxo/YkEoiD3rw+iWQmRcyUL5ncMOhYoj2w==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB9074.eurprd04.prod.outlook.com (2603:10a6:102:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.31; Thu, 17 Aug
 2023 03:13:08 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6678.031; Thu, 17 Aug 2023
 03:13:08 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 17/20] protectors: Implement NV index
Date: Thu, 17 Aug 2023 11:10:07 +0800
Message-Id: <20230817031010.5299-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
References: <20230817031010.5299-1-glin@suse.com>
X-ClientProxiedBy: TYAPR01CA0137.jpnprd01.prod.outlook.com
 (2603:1096:404:2d::29) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB9074:EE_
X-MS-Office365-Filtering-Correlation-Id: 076cf8b7-6743-41b2-a7a0-08db9ecfe183
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: sXXqdNWe0Fon8g6WfqwbOi66f6G8pp9HX7qK37CiVNvXJ2zjj0Gyq/n92Il+IPYs6QiNW6a9V2anwAJH9J5zlDNoKlgTDpHSqqOOGyt36J9JLPkTlpeZGdKiXnlUb7oQX56E0EHcalpAXdcUVo/8rWK6uFSmER2xicp95/sI6fiU/xFqQdmmwDtb4i2adSOKBheaSUuS+MfCYUFjC6rGYzjp8MZ76fKzVTntHjLA+oistDoh4ebb7kJO2hSb22zOavKpED3yTU2kI5khNFFp2Eg0S8xly76jvj6UqPdr7ovBuxjWByBz7GqmCNCR6uYJ3W7B7LsvoOMbKDubQ4HacCI3bEo9Jk8zotCwo1UjJo8LM3YtdKG4r8Ef4m1MuhQUE+SY8jkqaxns9672sgzlvCQmfsTmaBcg5cOwnFtvkdF/OeLDwGOnQcD8OhfxRx7Fph6Q21+xM9XQmXhwuTMVicKU8ZCqr2ywaEY45uHSCTS3VBD7gukFn6a3f27ny9Dx6vD0J56zugMp/e1YQVsC5mLmPz9ydDXZ/G2Wkhw5f7KkIO2PSwJL0A0BeNxzfQCk
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(136003)(366004)(346002)(396003)(376002)(186009)(451199024)(1800799009)(54906003)(66476007)(66946007)(66556008)(5660300002)(2616005)(1076003)(41300700001)(478600001)(6916009)(2906002)(316002)(7416002)(8936002)(8676002)(4326008)(6512007)(6486002)(6506007)(36756003)(83380400001)(38100700002)(86362001)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zTD9hmmvW/6XLUYJHdmG1nF7MXnbzeo6H8DUnyr9yQWEzJJqS2dqrfQnpZdh?=
 =?us-ascii?Q?86YweQ9yYIAnNyfcnUwBeaPkGqYUL1/nZ8pBy2B2TbAsUjojrtgJ4BZz0pVM?=
 =?us-ascii?Q?phGhjVIfdslzVfSQG5Q2rGfFmypfVeBTAeyiepRXwGRqNQq3Z9osw0vWtLGN?=
 =?us-ascii?Q?/zrtn0mYmIB7icr2fal5a3zFDCBBXS+w1x48vdWofKuxa2NBuzUg4DeFaFwq?=
 =?us-ascii?Q?umGosap2A/WFgF3OwClW6+NzjE1dtUVyRf9epjFmXN7fUvqISAGME13beHl+?=
 =?us-ascii?Q?tfYRrYl01UKY+gcxC5MowfIheq0vkcVDrhKtOj0fuII9XY+/1E3BA47yXRoy?=
 =?us-ascii?Q?jGcl3sx3PHWqCJ1WiR9JQVY1fDrps69Hpj1zJvdu5ZVD48aWPMWkbsrSNCWQ?=
 =?us-ascii?Q?Wx5nBgEse6cJ5/1Qdpt6mo4Zkm9QVKoYxB34A4AClyGLyZnNbDSOYfPb4E02?=
 =?us-ascii?Q?t82wUBCNGr2kPTQ6T4Ujq/rfrPT5hxuFMHV9LmXffpiwg4YUXFz5ByG0+C2U?=
 =?us-ascii?Q?Hw7WOaeaDxvTgPw/sq4nIzFQChetvaFvOGbvvdAppbq9ixBV8KGJIdzV5Xp3?=
 =?us-ascii?Q?flTUAiF3Q+zI7hkW4xVCWRqQrI1S/HPAh1IewYE9RP5FUYKtwfDlK0IYcL0B?=
 =?us-ascii?Q?F60eHB73pWpbBGpL5JmIrzd5v7QnLXpZt9OyJoo4GAqOQ7+vDoWsPDVR6nyf?=
 =?us-ascii?Q?qQwDfQ0XFfJ/IykRYEO7FyLI4JFx4ODYXHScljRNP3s2ppTRhHHbzFeekfSP?=
 =?us-ascii?Q?9zDGVtERT5fRe/qgWgZOr39LeuL6r+fLJ3HLJzlhyJOHjCjv5QaChhh8/cwl?=
 =?us-ascii?Q?M5oOaPRyNfzXU2PlsaBwRJL7oC+X143G5J0JPlWGYQeaDLmZ+suEjVVK5vcH?=
 =?us-ascii?Q?yaMpowS/60aMBO3Two9SJMpZlh6Q2JDrS62dUpKDOYrQYD7TrQiPg8/e7VDx?=
 =?us-ascii?Q?yuXVZl4tu6SXk0ekZfHRqEYEs3+GtsVhGWZeffBmAoGDCKsCqOI687QSrW1O?=
 =?us-ascii?Q?zNfVLa8JpXQq21T6kNbugX2ylogpPlp+qfOmng9KE6Sq+O9MaS62sZryH6u6?=
 =?us-ascii?Q?YdllIZh03g+w6fIUL4IbxPNOiaUZThzPTECC4m5TpsBBgZM3ePE/hsGV1lw8?=
 =?us-ascii?Q?MGjtPsOGD4sbHRxzbFB9LM7xxyLn6IHr0aadHDs5PWvrPUOOJ54e8t8L0dM/?=
 =?us-ascii?Q?r9tJTgmLvFL4ipTjMobx/rGWlwp27ql6dD9bo398vJGRdye2WkYWm0Fcejjw?=
 =?us-ascii?Q?x/eX5v804kGj3V1I2vfe9hZ6EhSzB2DurzH32Fd63jcMqiQmOaU/tDaIYnag?=
 =?us-ascii?Q?V1KFHLdKw2iKIMUJ+aXbWHOvtA80hJMW1zHWA1O9miVe1nMIVBEu8a3+yCku?=
 =?us-ascii?Q?bi+/Zeq1BICn5glMkF8ThvpON7zFIz/tnmxOqRpkFKziKbxYlUe5MmgTGqDY?=
 =?us-ascii?Q?WZGrW708fbkoJf5S9t2bgkj1aimgF1t/exEskM0QIh10x7qMqnk9+41ysKpd?=
 =?us-ascii?Q?dtjuEQKiQHgbCeqdK8+hUOz6gw55vl1ISfV8CLhbw8BKrNShkH6wOhQ3TPXp?=
 =?us-ascii?Q?iT8X+yFjrh5j+eoSF5LpK7ISwXaAgX1rKY8tSiP8?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 076cf8b7-6743-41b2-a7a0-08db9ecfe183
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2023 03:13:08.3114 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uVJvL5joeBcMSgpqhrNBZw4Jwubdh6UptFXY9AR8g8kWtW1w1KfuChdi0AQxb9P7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9074
Received-SPF: pass client-ip=40.107.13.77; envelope-from=GLin@suse.com;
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
 mchang@suse.com, Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIHJzYSAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9t
b2R1bGUuYyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90
cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggZTUyMzVjMmFjLi41
Y2U3MTcwMTYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCkBAIC04NTUsMTIgKzg1NSwyNyBAQCBzdGF0aWMgZ3J1Yl9lcnJf
dAogZ3J1Yl90cG0yX3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9jb250ZXh0ICpjdHgsCiAJCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3Np
emVfdCAqa2V5X3NpemUpCiB7Ci0gICh2b2lkKWN0eDsKLSAgKHZvaWQpa2V5OwotICAodm9pZClr
ZXlfc2l6ZTsKKyAgVFBNX0hBTkRMRSBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKKyAgdHBtMmtl
eV9wb2xpY3lfdCBwb2xpY3lfc2VxID0gTlVMTDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgLyog
Q3JlYXRlIGEgYmFzaWMgcG9saWN5IHNlcXVlbmNlIGJhc2VkIG9uIHRoZSBnaXZlbiBQQ1Igc2Vs
ZWN0aW9uICovCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3Jfc2ltcGxlX3BvbGljeV9zZXEg
KGN0eCwgJnBvbGljeV9zZXEpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgZ290
byBleGl0OworCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3JfdW5zZWFsIChwb2xpY3lfc2Vx
LCBzZWFsZWRfaGFuZGxlLCBrZXksIGtleV9zaXplKTsKKworICAvKiBQb3AgZXJyb3IgbWVzc2Fn
ZXMgb24gc3VjY2VzcyAqLworICBpZiAoZXJyID09IEdSVUJfRVJSX05PTkUpCisgICAgd2hpbGUg
KGdydWJfZXJyb3JfcG9wICgpKTsKKworZXhpdDoKKyAgVFBNMl9GbHVzaENvbnRleHQgKHNlYWxl
ZF9oYW5kbGUpOwogCi0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9OT1RfSU1QTEVNRU5U
RURfWUVULAotCQkgICAgIE5fKCJOViBJbmRleCBtb2RlIGlzIG5vdCBpbXBsZW1lbnRlZCB5ZXQi
KSk7CisgIGdydWJfdHBtMmtleV9mcmVlX3BvbGljeV9zZXEgKHBvbGljeV9zZXEpOworCisgIHJl
dHVybiBlcnI7CiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
