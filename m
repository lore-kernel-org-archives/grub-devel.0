Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F26B0C5AD4C
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 07:19:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4yXr-0000eT-BT; Mon, 20 Nov 2023 02:18:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXq-0000Y5-58
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:10 -0500
Received: from mail-am6eur05on2083.outbound.protection.outlook.com
 ([40.107.22.83] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXn-0004bd-Cl
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:09 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=j64K9qujW0Nvk329FHyC1UG52bbn3wihNrPM81Zv/8f1YfxQemj6BJP19YN7tzL6HQFMlMZyv1uAZQ3ZFfKZL4NKbaUPz/TrxBSnhPfwKknv74DDd9Cdex2oAxKAnNUhxvwxhnSisPqcc3OMvksI4L4RVucuL4JmEGXhNPi4QQot8SsgJZHaf18rzFSXhc5CQUBcem47Gz2Li82iXPJ0cicnHvRfDrddXTfzBpbVeYmZo7uG7DbuAKw1J49GIzVlpGUNVvbKpvCkTN8Cz5e/lh2ReHcSMU43ow0EoG6v5V1M0cEIr1tNTcT9el7uk9W9RRCAk6Zz3C1ZgDmFuWk9Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jBJkQKRzGIl/IilMUK57K+p0TyY7dhAmoFS1F3WcLe8=;
 b=eGT2Yl/mxLCUQfu22UkGCLx+EFCBsViJcBJAXipgnUqvMsRle5VETG9eN0FaQj5F6x9KkghyxCM3UrXX+sbLzQeymH27W3olLtPc7VTyKwEn+aRmLR74ZgRASuF5uetuTYPYv692BNFCCqmHdqTrmnlOB1zfvpm46lrruMmVFPNKa20BF+xKN91J0fHShGGHkYn6t7eV+WkUwAWXshgvAk19i337CvUwapxKCfQwxO1grG4dpy5p/sPQ7tMs00kX3gh8Xk0mtS5gnsWWJBIacY/xRKRQU8X/dpiCsSQct3glIzbO8ydFUWGr67Ata0zhl2ciQtRlruF3sIe1QzmlYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jBJkQKRzGIl/IilMUK57K+p0TyY7dhAmoFS1F3WcLe8=;
 b=yExdP7uFHckzCYO9brx0/XpaB1naIBzj/h9a0GX6TtX0M0OEaCiLhAJ8zsQwGc3KCn9Cfdh5DobAhQAMUN387d//5iA41LivxoukgQO3zRreB+jN+RHhE3B5rX1lag3ZWaNrya91w2OXqwg3yVvJGODA8V33of+bcZ9OROXEnRMPOHqscH7nZexA6e4RUGhct/2EqmNHDaxQi0d0amhK8cxhEtyW/nnbzUYIviL5bn05gmmvQCZiPSE8IFq311xAeG04DPc1cp7DGow0qzNu/NqFAphXGI9ZriFsIK/iPUakSPsRv9Cckz2D+X6OeHOwSUoP+ElNjX023TGcO647EA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::10)
 by AS4PR04MB9435.eurprd04.prod.outlook.com (2603:10a6:20b:4eb::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.16; Mon, 20 Nov
 2023 07:18:05 +0000
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c]) by AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c%5]) with mapi id 15.20.7025.015; Mon, 20 Nov 2023
 07:18:05 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v7 18/20] cryptodisk: Fallback to passphrase
Date: Mon, 20 Nov 2023 15:16:42 +0800
Message-Id: <20231120071644.14547-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231120071644.14547-1-glin@suse.com>
References: <20231120071644.14547-1-glin@suse.com>
X-ClientProxiedBy: FR0P281CA0154.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::11) To AS8PR04MB7813.eurprd04.prod.outlook.com
 (2603:10a6:20b:2a4::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8PR04MB7813:EE_|AS4PR04MB9435:EE_
X-MS-Office365-Filtering-Correlation-Id: ba769cd4-482f-40b3-0cb6-08dbe998d6d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Elz/oBtShUEONJpUI6FBafZQvs/BAoHwp+MkVG2kCJs7Pn2OnXfSQsvoxKEtCv/6x+eE+JDyOz91bU1LbPgTe4HdqtToU0MVPhOfP8RWAJliq5/aPEUvMHTxDfTJfWOBQAIi7145Ki3xCM794TeWY5HLDsMlRET6b8G4xfz/WTBNXv8NWpY9pFPX+dA7wpfQGIIX/HzbTvqPYq19A47wEttioQUBvmCBOm9BlKClRBrg3xM8k226iXCqBPMx7YGKdQSUIPQ4y3glWsdx4Rh5WUJ6AZ13+w8glnMYWwERHbU2jUI4WqcnJU5GapST31WC1f9PV4ZHIvsVpcIaBxfPeeAWQcY/vDYUNXgPwcCM1MchfvamBg9ynDtkjMNxOPyncM7S0lnCJ3+KCvm7CjF/5uBf5wogiyQKJGXp0sAS2acxFLoNjxujhx6pKatLvjJSHSvJL1mpSPL2W2naMrpPpIRAgxNcvS6OTgc1EOuAx1o1JO3oNp+XGjKu210Z/uzZMYqdwFZV0LUXojVw0YJQ6jDhpsPMht2ehPG6rGnuMKaPOT4GVw0tPNHhCDML11c2
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS8PR04MB7813.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(376002)(136003)(396003)(39860400002)(366004)(230922051799003)(451199024)(64100799003)(186009)(1800799012)(7416002)(5660300002)(1076003)(2906002)(26005)(2616005)(4326008)(8676002)(8936002)(41300700001)(86362001)(83380400001)(36756003)(66946007)(54906003)(66556008)(66476007)(6506007)(6916009)(316002)(478600001)(6486002)(6512007)(38100700002)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?62NgbtQNCFS7A+Tf7k1n3ibOfvd2g6C40u3NunNOKcr1ee24yKWW2Y6bn2DV?=
 =?us-ascii?Q?QqBVzWA9AOtXxYUk721w30D1b3rAX79H8EdgJaAhT+sydFL8qxv4SpGVDyNv?=
 =?us-ascii?Q?WTT4TYwRFpLWV7lqONIX1/cY8rY3YO8V0/X9JJ21wvPdE7zJdZQxOd2V3S9V?=
 =?us-ascii?Q?TPqnpsZFEH8oO4YB8E1xpLql5jea1tx+961I+Ylg7epi4CEdRsRwyBLqzTP9?=
 =?us-ascii?Q?3tcmHCoGtE+y9WsuBUDCW/6JW39y7/81Q49/wAi8a+hlFKnDQJUrA1H/5TIF?=
 =?us-ascii?Q?JqhDBtGI+zo+5bjY2KY+ory18bSns2tXKzklyoXykDcapoky41M8DCdx6Vgd?=
 =?us-ascii?Q?kI0wB9mOxomxhaS4aOIo+QqV0oFfIlUBz1w+Vi6JkrNKNT4M5JwyJ+OwPtb2?=
 =?us-ascii?Q?QuleEr5bxeHjJYcoNbdY2JdChd33E6dcULjzbK+E+hVlRNRPzfaCZs3lweZs?=
 =?us-ascii?Q?gfyYpW1az4J/9gNjv880k+YdsIH6/VXDRxOTyD1HlvzU9Cekzgk75ryx+Gxx?=
 =?us-ascii?Q?l4h5ataIDRj+uuMDLnqi816Z5rJ6snlTUf2tV1VwtVKZZXIKXgBWpjDeJiUu?=
 =?us-ascii?Q?rGtW5fSCkIKtrWU1dWdsbXvMzb5zVkGkPWC9Y8w5W7b0tWLb3cGOZdz109/x?=
 =?us-ascii?Q?RIGPhU9cuTWq+dDwstHTqcUt4u78NbVOwff/mDd3ZXYlDh2mwgsA/6n3z4Iz?=
 =?us-ascii?Q?w4XzVXGLvJgh7grvcJb5nixnP7FvaU3x40rdGoeT8NQbyXuwTJ7YnBYpOTxn?=
 =?us-ascii?Q?0N8HdWdJO1PuuB98KHpHrX8bA1eoH01TwNY0PjWR2xmbVP+e4NNJAJfuLpPE?=
 =?us-ascii?Q?2wgsL0JfC0naok1nBs9zZ0SPqeaIwe/n1rPE3AKM2V4IJVptY0Vw2hR7+GNn?=
 =?us-ascii?Q?G5AllRfyjabklmz95S7vylVNfbRTIfIRSth8bk+knvv1vjN8fmZs2WPsD2z4?=
 =?us-ascii?Q?zbc2yQ/e2PqeNd401MGlonzA30X9JWKAmXw9n9MGk9X3vr7Th4vepLkUMRSi?=
 =?us-ascii?Q?eAIPHADfvH8XVG8wjbBt+lyu7wjZ7YaJgdxWw/rxHMHiWa0kFfV2/nVswOhk?=
 =?us-ascii?Q?O+kyu81guZwFK6sIzwMGQnBfKeRUkbils21ik6Ws10RCZmwJuKdz7BNSIIi+?=
 =?us-ascii?Q?HoiGFKkBR2Hjnqx96NHK+UNz5ogWyUhgOLOSaCEe9+HVQoJpxjH5CBkbWHGb?=
 =?us-ascii?Q?wy6GAD9aTEliOnl7YSHXAYcU6WFaRj74cL8O8xQzFSEgpSxsbk7zewe0sI8D?=
 =?us-ascii?Q?gB35nwHhxLoDoBLqvuNeygeBGa7sJqm///PZH81KE5BHgza3zlFp3YWfHfX4?=
 =?us-ascii?Q?LOk1RClW68qCnm/D1SxET9imicA6qG6V1axnANbFpoJAJgNpUnbgt7PXNSlI?=
 =?us-ascii?Q?1W+LnY6HunRR/Drp5uf71GKd8pijFbTR5crbWbDQM2Cpo/g29L9OEomQrVgB?=
 =?us-ascii?Q?/jeBn+heLyPHguV+4eW7AWySBAh6lxQTeti9EJes+RnHUgVe34om5+up/4Yr?=
 =?us-ascii?Q?5EkW5SC7h2E6ZvBcHb6nWt3V0y4hsr/wu7/hlct4pn19zedX5xrTKrx5sRXU?=
 =?us-ascii?Q?fc/JggJDMdYPAz3RHPg7mG2YHlMaba+FnyjXl6jA?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba769cd4-482f-40b3-0cb6-08dbe998d6d6
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB7813.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 07:18:05.2567 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YcYGvMXM5xbVx59DMopBzTLXNG20oe3ZVuLoE7zjVrOPvQ7VgDoNm59XcCafr4dP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9435
Received-SPF: pass client-ip=40.107.22.83; envelope-from=GLin@suse.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCklmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCnRvIGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuIEhvd2V2ZXIsIGFuIGVycm9yIHdhcyBz
ZXQgaW5kaWNhdGluZyB0aGF0CnRoZSBwcm90ZWN0b3IocykgZmFpbGVkLiBMYXRlciBjb2RlIChl
LmcuLCBMVUtTIGNvZGUpIGZhaWxzIGFzCmBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQcmludCB0
aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCnByb2NlZWRpbmcgd2l0aCB0aGUg
cGFzc3BocmFzZS4KClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9y
YWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNr
L2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCBkYmE1ZWZh
NjEuLmJiYjlhNTZiNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisr
KyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE5MSwxMSArMTE5MSwxNiBAQCBn
cnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBz
b3VyY2UtPm5hbWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBw
YXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdy
dWJfZnJlZSAocGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoIWNhcmdz
LT5rZXlfbGVuKQogICAgIHsKKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJp
bnRfZXJyb3IgKCk7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAg
IC8qIEdldCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8K
ICAgICAgIGFza3Bhc3MgPSAxOwogICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1l
IChzb3VyY2UtPnBhcnRpdGlvbik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
