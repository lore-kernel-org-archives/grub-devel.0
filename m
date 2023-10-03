Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D5DAE75433
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 08:42:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnayI-00050g-Ci; Tue, 03 Oct 2023 04:41:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnayH-0004wr-1Z
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:37 -0400
Received: from mail-vi1eur05on2065.outbound.protection.outlook.com
 ([40.107.21.65] helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnayF-00038K-Ja
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:36 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BwHEZ/bMICGcLeTJsvMz1NAKYpVMlmXmWiI1vZmDmPCGCDSWXIAA29MWK6zotjkdcOBbxT3RN1RD1rDS+rixyuNmk3liBDF05bxT7PcCziIB1BkhF4OOOGl8oky0xOuog54/TrZAFir7v07Y6/SchAbIOa4Mr5hqeVgrBGpvFAy8Ef42cqnGW5Z7Hi2+kwkex5kppp8pO0zZ51eRvnnUsdtV+84ePWgHlZ3uWh2p675Vw+fTVrvMwLbUCuOvso5B4/Cug+31kC9MjFymF1RO3o13K3G3yq4VDWSKUGF4OBZvgSU7u3YAm5H+Yw2ITwkLeQskcMIqaRqbZc5jppEF4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ND1GD4HFzTm0/8L3MTZzlTO00E37RyjEyaDlDMnT0jY=;
 b=OqN2liSqWk5BvxKTOPVIU2YJCudBMdgDE6SM0guuuh6PxSGpLzyNUZNsD+Qtb7d2pHVi/0XPJNGTLCiM6COzsWQiV6xmmGdtCPb5VlTMzMLWQ7Kndg9+ut/LGc3T/ln9vrL1YQI18SLKrfUQNDU5K1tHbLy+PG0uC+FvDqYXfIyYixlZXnWYZ4DLfmgSPgONux3nnxti+DG75Ch9jn7v8cM00LMn7iRGMkyS4aF+Ox1poitkMzr4lhUH7R5Dl/piw8XEH73M5+ZFn3a6tQHiMKrStOTZswzs7vIJZbOfK8Mb064Q1Co9lxnqN5kyCkbFTRtIpJYB8AbURCC2d0nilA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ND1GD4HFzTm0/8L3MTZzlTO00E37RyjEyaDlDMnT0jY=;
 b=w4t3FuGae1C8zpbyY1zNM0Afmt/ueg+J3KTOSqLobNlr9LJHkMr5NiMO2FZvXtWIKojgcPtCrjLCWdVS4Vnwdw/kLX6mdCaUF8s8i2Nallap//l1lDlXHL1fOm/l7yWlzaxMkKFCWwJ5toT4vl2tbZDCW3S47US9mnOPGeZmMD71ehNosEQY+/RCAgKwon/iXEC8J0Ev+097I0u0FV/PlqIVXO34QEiJVHAZyf6v/ezgag//nUTwVzmNyBfApbfCf0qEFW9gV34kobmEl5/NZarnVnVWbmjQYUtg8XgKJYtNx81nTl3yrp7eB1Wy2/15l/2BMDAjQmj9mNSAZi4cFQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM9PR04MB8196.eurprd04.prod.outlook.com (2603:10a6:20b:3e9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.28; Tue, 3 Oct
 2023 08:41:32 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6838.016; Tue, 3 Oct 2023
 08:41:31 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 18/20] cryptodisk: Fallback to passphrase
Date: Tue,  3 Oct 2023 16:38:49 +0800
Message-Id: <20231003083851.30111-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231003083851.30111-1-glin@suse.com>
References: <20231003083851.30111-1-glin@suse.com>
X-ClientProxiedBy: PUZP153CA0004.APCP153.PROD.OUTLOOK.COM
 (2603:1096:301:c2::16) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM9PR04MB8196:EE_
X-MS-Office365-Filtering-Correlation-Id: 09b9c8a8-a257-40e6-3cb8-08dbc3ec8b3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: F6S2S4hlfpSsVz0x5ncYk8/kHNtkHUGt2z1JmmiYbOfUBYI7m+t4Rq3qljp7z9DEYKh/RdzA3XFkcKg/TiUObuyRBvnhPTqh3ITx7cxPgsiSnGnjj65Y8DLM7AP5JeAIuU/oa1cxsJ1AHdBTGgNFWrKcgRaVaDqyzPSUz5U+VWRBCsKWhVo+4/8jSpMOLpl8j3/StQBI4gm66sewN7zBoTVXEEB6NZEAMB4FnFvYj3z+eio/UBD0y3IHwZ+1kfz3GbGUQz7tdhlH7xgcr6VnmUIiu3zq7cYI47EA1otZ/hVDH9Q9r5gpz7UGFjbNlqDbmtB28+M3Z+f1GAmEvu2pMPogacNp5JbUZL6dmRBwiuOhLCSBnAp/f0DLL777/KLQ4PtiL1lkA8feIlummq+38/pEykFHqH3uyjEPGPn4C0EIU6jdwvjqBAzTRzoz9cQj6hMkdEy623IJlpQYPqc/ex4eWGxEQ0jv0IaaY6VSA3dENfUCsYkpq3NyS8x4jmOGQJzaIgVVbgCd7CoAqKMuhxHGXgs4VrmIqjxeSW8Fwcvn+/nUNwqZRmbX4j8fuh8n
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(396003)(136003)(346002)(376002)(39860400002)(230922051799003)(451199024)(186009)(1800799009)(64100799003)(2906002)(38100700002)(5660300002)(4326008)(7416002)(86362001)(36756003)(6486002)(26005)(478600001)(6512007)(83380400001)(6666004)(6506007)(1076003)(2616005)(66476007)(66556008)(54906003)(6916009)(316002)(41300700001)(8936002)(66946007)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dDmiIMsjs8OTgfYp1E/O0edwbi6HD6Yze8/w0nSjd6+iOsSPM6R5CBilGltf?=
 =?us-ascii?Q?GLHffkkhpEslAjs1sMFz+wii8GeL1/jWHB1zd5pOGPFi12yb8F31CN7BdjQq?=
 =?us-ascii?Q?Kr2QRo4rW5QI+fctIyAbnW3Qy3UEkath6NsYRd0wrCg8fSnxS31k2+BmqHX+?=
 =?us-ascii?Q?8KrNLZ63khbXF2tugFuNgXTODBXRiRW9Ahq/Zj3eEGGUgDLykrlx0hV3RACY?=
 =?us-ascii?Q?E4jXKfWvhkytdE8wEBt5sadd4EYzmYwK8O3BaDXuwmYlS44qWENSAur6mYVO?=
 =?us-ascii?Q?c4UMvQUczUj41umr0AemR4NxfcCeedPY8klWPCBibMy+4+OuVWmAo/GgYjhE?=
 =?us-ascii?Q?Odb/fZMK//B8vQC/iejxVtzgnLdFr+g2llaKcn8HoVctXnBarnL+tO1uGMqG?=
 =?us-ascii?Q?OZNTBldlTQn64/FzkQyFGyEC06CSHWmkuS+PHK5oRNH53CPUjWMvNHfzbjlX?=
 =?us-ascii?Q?xUJDmP66EcsZnvqGMLFaLr4NMWAL7qqnXjzqYwzrWzeRHpJXherp9Yv9qeIb?=
 =?us-ascii?Q?5MhDXsTJrs+SjrsoYwFEmnbo8Rmxtv2jIl9ZSWEv3QF4ZLXfGBma17SI8Kdm?=
 =?us-ascii?Q?5ilTHX9OQdk/OvZiNA41LeK1ayaAl/bCb2ufZw0ZBdqKMfnd1WS3DSZl2WEn?=
 =?us-ascii?Q?b9UV4dt/bk/l6HuXLQzti+VusXMIdUD6r+8AFhXgcI3i23ZIuexh+1hTGk+v?=
 =?us-ascii?Q?2zuC1nW2X4+lKcu2il2R7lENJovfgNEvYwXQlKnaFIJJzrNCZj065QwMV5Aq?=
 =?us-ascii?Q?eiYzwHrjS7EPHvl9tZkm+fBvurGOIcNfq0AhjzsZsZJcUS0u+f2voBUt/Fqh?=
 =?us-ascii?Q?gI3BZj2GpacfcFgXr770Ag18cWQIBcxOlxAn0c1UO7UUwo1uXmAR/0Ug99Pk?=
 =?us-ascii?Q?arG7NmCtBZKHRMufpVE0uBgNpk9IGqcXsNqdaubSh/pX+5kCeqKpKXOs9PmV?=
 =?us-ascii?Q?R+gp+RzgJXUOH4kklVcJWMZn7IANJkC3MWXfNF0LRkKKQ5jabnsG6UDSC+nC?=
 =?us-ascii?Q?KLioV5Mx3AD0bmV+PNf0vWMw56I9NcUgjT4qC8JDpsXENVxV4ApKpXlX2da1?=
 =?us-ascii?Q?UFc/IN0rRDp1ERzpNfy2NU+VrNlFlZWar9dszJBvXXxz2heMCKyGhcjgyEpe?=
 =?us-ascii?Q?tYYKtqNo8hAYYnoIp3oPanYDoEVyjkV5e66K2WeKjJzj8mPpnUsYdUf+1sML?=
 =?us-ascii?Q?DGHrLG6EGgq6N5D7wKHhuOctLkHn6puT/VF5IXJ+5KnFgo/RsB+jFMVKPOQH?=
 =?us-ascii?Q?C0r+Ee1PEChsN0xjYO9TanJT9EsKuIoNOU/8tEQvP9gtRWIcEX/ziZFXuiUq?=
 =?us-ascii?Q?iZ3YoYJ34lV4X+8Nk0TZupRWEf5Cu7xegxqVpy7uZbbqzDf1cI77FgAtZKFm?=
 =?us-ascii?Q?5Lu/yZHfEQi3oYiFuV8Lz47ayF+A3mtqlKkJk/eZINioXUIrQ+z4TnRCiW7O?=
 =?us-ascii?Q?2OqYDhcMz1Ow+PSEhY6c7DNmUrp4QQuRkmE3VqZE3TJt1D+XhijhVTAr/96Z?=
 =?us-ascii?Q?6CMVH3zPl8ri3fMN0ixIC/tL7f8Pnz3NbmBmOFSoXVV83WS4Mep0RrQur+ud?=
 =?us-ascii?Q?RR/Ikp+HBWARziO1P/g=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09b9c8a8-a257-40e6-3cb8-08dbc3ec8b3b
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 08:41:31.9598 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KeHPqcLQ4JdBDttobTFYW5WuJOuFftLAyMtYo9IeHpvxS6+UqH25O+EI1GLN3GAv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8196
Received-SPF: pass client-ip=40.107.21.65; envelope-from=GLin@suse.com;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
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
 mchang@suse.com, Patrick Colp <patrick.colp@oracle.com>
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
L2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCA2NGMwMmYw
ZGMuLjY0ZmEwNzg0MiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisr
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
