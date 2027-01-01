Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F95606A31F
	for <grub-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:49:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xjczq-0000qt-5n; Fri, 01 Jan 2027 08:48:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mail@sroka.cc>) id 1xjaiP-0007Jh-BF
 for grub-devel@gnu.org; Fri, 01 Jan 2027 06:22:33 -0500
Received: from relay-p26-hz1.hornetsecurity.com ([94.100.128.37])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mail@sroka.cc>) id 1xjaiM-0001XI-Qa
 for grub-devel@gnu.org; Fri, 01 Jan 2027 06:22:32 -0500
ARC-Authentication-Results: i=2; mx-gate128-hz1.hornetsecurity.com 1;
 spf=pass reason=mailfrom (ip=52.101.171.110, headerfrom=sroka.cc)
 smtp.mailfrom=sroka.cc
 smtp.helo=fr6p281cu001.outbound.protection.outlook.com;
ARC-Message-Signature: a=rsa-sha256;
 bh=a1UxmcDIst8H1GqO+f/VNGHkiRaVAfNIh/bO/lL1WRM=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1798802546;
 b=BHsky6l6G1DJ84ZP7ekU8PV3FGCCy97GMWws7kuNZMSohTg9Ug7VKcZFESVnOe+TwPxZGuBG
 EqfdxeAwfvsD2E6y+Pgamp6ROqRLvmQ+5JT8vL65rVH+Ykhh+jXcEczzoVGFuyOx8ykHblBJmg2
 fyyAE5pboSECvRGbQ/JHTW8q58TD6ckW1o6Fk8WsWxwwwzDnkIFz3p2uYopSziKLxZ5rTZiy3nI
 rMoIgzmK4JmuFJwSEatoVw9UgCT5zPI5mAQNFSRfskm0briSgTQ2xi6M+AFRkPIYjmqTZ2VLULH
 T4QbMxMUgx3RVkdJM6WxPHHFNiIKFuhtYXOqeKIGy100A==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1798802546;
 b=fQiyLjwojUYgAGl9q05o86UtEajwjWnzoirVc3nEEJ05id8pt8yiGvNswiH4227m8AyQaxHc
 qVnz+ZOziP3+hxBA7skDBVJSEG/HxIiNmBZNBJd1gC7qhS29LB6y5xMir9TR9XqegEAj9D1x4GX
 VcEhuGoeZBh7B/9kQ/cHJDQXS2aWkL13PLjEZyqLsR1lXZAMTyONlqBJpdObqPICUj77YtvdEG9
 4UbYNtUljqdJGXPf+esjMYHbk1D4MeN8UcbgAbbWPVJp1wxA2OBJ2W4gXDcEtTiKWtbzDY6jhez
 8S6mumDdrrChClUQTo82WcsslsWRk4dzBv0mEua2naHLA==
Received: from
 mail-germanywestcentralazon11020110.outbound.protection.outlook.com
 ([52.101.171.110]) by mx-gate128-hz1; 
 Fri, 01 Jan 2027 12:22:26 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oZCmegRUcaSAUwf1Ul4RUN+ENIcLtBJji3b4cw52848emv0gBv9DsnBGlGUMWOONj1vEg159FZwPR3BNMfOr0x8ljepyrzY7C2bB/NBySVymaE0ffv+3rCLCygbA4BEMMtDmzkui4CsSyq6j94PaVYMyCIc/tjluM/VbMNwA85d/YEr190Hz+RdD2928ayHR59e7drtgEyj0Gg+Mh+R6c/LcGhd78PVbtDsqDqHtpjuh5ozrOZ7BfVVUmJJYAW+j9S6SNnHSJLXP3M+nSxKexs09JkA2KxHaRL2G/iznGiu/I9v82MwI18xtDRbQzCAAs5k4lg5yXvN5zTrn0nZpmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a1UxmcDIst8H1GqO+f/VNGHkiRaVAfNIh/bO/lL1WRM=;
 b=P+pulVAkcTDwxL8ERR6H00WxXq3JWekBT/O1mkBIHTgiCQspSHADgCkM888xdhTBei2AH6LRwTDmJx8LMlgcyyMcke+QFEjFTK3qIkEdqfLPcLXqNeIUy2SzIUaEIEZY9FNcrHSRT2KPbPurkx28A7+tx+uK5IqW/EddpvsIMVx/MDt3d2AmJjLqPFo3u9/ZsFAt6kbFM4xk+K3H2K14E2f7Fmyq+v3JMNN4XOF3ZRF19v5Myaw1/tgZKVU7TjHT39pcM+DZ0TwcaWVpDlCrronipeaySxxrchiWvIj3wm+aMaJvWcz0WEfkl0+LWz1QryoEuXYJSlcljlv957dsyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sroka.cc; dmarc=pass action=none header.from=sroka.cc;
 dkim=pass header.d=sroka.cc; arc=none
Received: from FR9P281MB906463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:30b::24) by BE1P281MB2981.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:4f::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 11:22:20 +0000
Received: from FR9P281MB906463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::92ba:4d18:38be:3b48]) by FR9P281MB906463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::92ba:4d18:38be:3b48%4]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 11:22:20 +0000
From: "Sroka, Robert" <mail@sroka.cc>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Subject: [BUG] powerpc-ieee1275: "couldn't claim memory" on POWER7
 since 2.12 (also 2.18~rc2)
Thread-Topic: Subject: [BUG] powerpc-ieee1275: "couldn't claim memory" on
 POWER7 since 2.12 (also 2.18~rc2)
Thread-Index: AQHdmeITQW/d3JL1qEqN2rj0ttr5Mg==
Date: Fri, 1 Jan 2027 11:22:20 +0000
Message-ID: <FR9P281MB9064630051DD9C6DAF774E3793B92EA@FR9P281MB906463.DEUP281.PROD.OUTLOOK.COM>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
x-ms-reactions: allow
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sroka.cc;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FR9P281MB906463:EE_|BE1P281MB2981:EE_
x-ms-office365-filtering-correlation-id: 932caefc-007c-4cc3-ebd9-08df67f9804f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|6049299003|23010399003|366016|10070799003|1800799024|376014|261223233116899003|18002099003|38070700021|10067099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|5023799004|56012099006|4053099003|8096899003;
x-microsoft-antispam-message-info: Pw+6SybMDMrHx0DwfLaAj3RYcevZxd4bN6vHlrpgc21pHVw6bb6H+csCGPifdM/G3ZsS4KGXq/AU4heh8xKFhzZ0mAfDK0vcPHlLxWw5tJSHCUAfVu554EXFcmzgC+vND0/f9jFz3rRPUQxkFYxH2624CA99sNxfGAcD7RH65rd1EVT8X3Cfz6RHYXtmxQOajBxr9CbYeun7awU8Q0zLiRiaufFe66ASejmpYFuFks3BrZ1jJAdYnbugJnXio37PHOhYjiRWHi8b3Cr3pvUdA2DURUX+eE3GK+FwaxMZaEkspnlXEIm2fxJyRP30jcnleTSmQ29HM3E38QNWpONuCUhBU1+jnaXwUsizskL6RZstdDd8WyjhOd8HjbrUZkxtbEmZJz5TCitMLSz2qNu2RyH4NE1PE/WGejGOSxMIqj6RU824bOBYFHhnVEAY7XrsmTvqXcXrMEJ1l+CPgvU+WCUmUFIB5OtydafwIC2WwDcCqFGmSASRZ/0PwWc8BmBDRjLsm8XkQ96d30NYmmVtwT421gsl9JODSINQdjjQmQCACrBnbiI+BFI6uo6R/vYYMwiAEwmvkv7erg2P2QGD2Z49nMwK6mK58ARXwdPQcAeOjFUNYmfjbtVpC7BuXVIbV9FyRu31gycjGCAeLjVzzP2MzjCxnd25DVHiv7f9VP9atEmYaylOy5aP0AXCK2UsyI8p76jJ8vsel4E2k9ZMpnBqhIlb+H9oOHIkJn/Cn3w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FR9P281MB906463.DEUP281.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(6049299003)(23010399003)(366016)(10070799003)(1800799024)(376014)(261223233116899003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(5023799004)(56012099006)(4053099003)(8096899003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?b3fXL0G/CG+dCdFu7deaAOWsJJe0Ok6Lwy5ysqVP68goDD9PjIJkUKqZHaDx?=
 =?us-ascii?Q?P9syz+GZTOHoZv9QrEAkNYCY/wQtXowroAZ4NcV1hZ0I4kR/4PeQHiReRBUQ?=
 =?us-ascii?Q?LSNbLYE+OLzYjfqNhyN6H6WTZBFLds6e0LL5MsRgDaYn1JjqfW8VGB+JNyQq?=
 =?us-ascii?Q?8td1UfjczTWoon6rCmie8DLFSl5RfolD1Rw1ojLxA1Ic0d3M15Zy0i6ZhSi2?=
 =?us-ascii?Q?e4qtadfdiOt0RewA7F28gNxGM28/jnCJzE440n0+uNBi7F5Ri8E9QEAO8xI+?=
 =?us-ascii?Q?aAAgoUHWDTcUcdtiajZXy8GraplUlT65QGiwsk+2vX24GoFFdSZlyQyn3Lp1?=
 =?us-ascii?Q?yDmuHFbUxkq1CHp3II/2nwsGdzNtm9AOQMcVVzy/Eyw/ErBoKYMKWul/gVkm?=
 =?us-ascii?Q?R6zhvMQkspDXuY19zmChkMXJdmk7ZhXmSoLpF3Nhc9WZtfGrlmnT32F/oGnh?=
 =?us-ascii?Q?68L4SGBT8r5HkgAE16GTY+xsIOhRQCStU8SE2X9Y+SQAf9qVjX5/W2X+iyUT?=
 =?us-ascii?Q?nC4EseLaRXfgMB+inIKymkbZOJYE3X9IcElfInBjCnriwvhYLqa06EU24exZ?=
 =?us-ascii?Q?Nhk2h96tSoPnPYgnmpcfvVmcm0aZsC9tsEj9kEspqBPpisDjblfBJ1yFvYrB?=
 =?us-ascii?Q?u5xiA2QK/VQKM669Slj5kfbdE79wwVyC1LlUZOfoHpA4gmmYBmEIBfesZ9St?=
 =?us-ascii?Q?pgr4h8YCyhaOQCO7awS8GKQNTKVsJCVE3L2OK0Us+r3rAAG9HbMf3wIUZ5W1?=
 =?us-ascii?Q?t96TCBfJ9oxjggN2qBM21GAZNZnHeTXakjZ5MUZT5dvOUAPci0R9UdXF9GTv?=
 =?us-ascii?Q?gqAoO+ShJmrI0QFlBDQK15Gkswh2uyo+FVPhOG24zvHAs4WOkH9Ax30pfoEm?=
 =?us-ascii?Q?YUBYQf0HTlAwOCJ85N1orz6WGbzU5Z8svCi+Wm6QQcxj8UThgjiMKMzkB7kW?=
 =?us-ascii?Q?rrE/ijJDS9iEFaOAfeZGnwHrxxu6ihQnrPZByh47LlTEnrmU7tpH2PGgI3L0?=
 =?us-ascii?Q?fXc2LRlm3HOsgQQ+zmTfoa3jZMyMFQfesf34iPVBQ6ArLbqEtiwuNRHKS77/?=
 =?us-ascii?Q?W7upmBbvC9fzoMXK/xSBDATdjLhlid5fbDxhwy7YFurM3AyaB9fUGryeVJi9?=
 =?us-ascii?Q?3yyCZn/WS4orqTTxSrX2E6A4OnvEHLkJY2I+KTWWs2SHiYLvVn8nrmjp2R5n?=
 =?us-ascii?Q?6QqMFeFSBtOghMTO2VJQzCeVNPREpCtaPWIlBH3I+Mqpra+7iHvslZhLv7/k?=
 =?us-ascii?Q?nq6bREncdSqQKMQlw2ZsP02q9fwZhpPjgaamegPD7Xy2ofJvJOo50Yn0A0ec?=
 =?us-ascii?Q?QI5KdfBL16BkGBOg22pFBXtPIAFWok0MZQiFgHzZ/jf4si1yPp66UIA2hrwj?=
 =?us-ascii?Q?aWZFQxSwsXtgRxb2kArSLjYyc3Sm0YCMHBlQap/rJtIKrcc3quFCS7K28Bq7?=
 =?us-ascii?Q?fic9IFCcrAOrmK0RtMm7YPXNkiyr9CF6BUzZSWCX/046jPcMYZRGOR1STrHV?=
 =?us-ascii?Q?nn7ve8/ml3R/yhAlVP9l7byx3JCObfPXzPaq9ecfWJhXBG5aVHj8vefHZx7g?=
 =?us-ascii?Q?7zk5fNDoVHS9TgAPItXMoe7PtCbgOxAdSPm/mE2MlivV7Wr6C7x/mlQwVZCX?=
 =?us-ascii?Q?5x7pVf6R7fgg83EcZDq1Ua5eEeS9fkDn3rIWe5EiIX7y6jg0sOiH5f/ZTi0h?=
 =?us-ascii?Q?szZBPFg1h/q+Y2A3TeAu4w9uTlTnbN0zSqlCGZdqmmp+vzTGk1ujcGkVHcA0?=
 =?us-ascii?Q?jkgiH3bAQRqSlsaXbQWDuKPKxviWxp85OoBwZbqFNTSdu+vtyc7UAKEqFkFg?=
x-ms-exchange-antispam-messagedata-1: +AwDVHHd57TyeQ==
Content-Type: multipart/mixed;
 boundary="_004_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: l7nkGLDtEmxjbpKrG98cuzPMnhoqFGMi+DUJ9ZT1yFvFmTxPCLaofnuKwE9C5QC6ioHyNQQ4/Aaj1OV7KfkOyoT1DSo/U8bl1VDyaVQCjSE3ajnLejv39TORAWK5nxG8sFsuIa6HPTxSGdHVYHxz4Q+rU9zVrvkOio7XLkzXi1ElPpgQuJwDnZ7AxzBSxlo1/Ckmn9ukjbUd5hsOwJZR900/JvB2M1cYD3qtNRgueArQ7pJhD3SHpbtEz3+4DS4pNm2uEhy2IybUBkY+2cpbCXqfq2Yz6cl9671RhS7SMOgUoXb7acLrXQ6KtS4ti1az+6yGdV+U+NVs8BQXERDvdQ==
X-OriginatorOrg: sroka.cc
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FR9P281MB906463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 932caefc-007c-4cc3-ebd9-08df67f9804f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 11:22:20.6812 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 62dd0b5c-3dc6-4bda-b795-4e90e6c75871
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 01QQDw4IECBQR3ITeus6SIchabxqS7GnhWwRzkDDIm7WYQanK2orRLvzjs4aPh8p
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BE1P281MB2981
X-cloud-security-sender: mail@sroka.cc
X-cloud-security-recipient: grub-devel@gnu.org
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on
 mx-gate128-hz1 with 4k11cc1NbjzvQ47
X-cloud-security-connect: mail-germanywestcentralazon11020110.outbound.protection.outlook.com[52.101.171.110],
 TLS=1, IP=52.101.171.110
X-cloud-security-Digest: 2d9b8887af5556c6fa358d7f233b1382
X-cloud-security: scantime:1.234
Received-SPF: pass client-ip=94.100.128.37; envelope-from=mail@sroka.cc;
 helo=relay-p26-hz1.hornetsecurity.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Jan 2027 08:48:37 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_004_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_
Content-Type: multipart/alternative;
	boundary="_000_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_"

--_000_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,
since GRUB 2.12 no Linux kernel can be loaded on my two POWER7 machines.
GRUB 2.06 works. The problem is still present in 2.18~rc2, so I hope it can
be looked at before the 2.18 release.
Machines (both run as a single full system partition, no HMC, no VIOS):

     *
IBM Power 740 (8205-E6B), firmware AL730_159, Gentoo ppc64 (big endian)
     *
IBM Power 710 (8231-E2B), firmware AL730_159, ArchPOWER powerpc64 (big
     *
endian), boots with an initramfs

Error with unpatched 2.18~rc2 on the Power 740:
grub> lsmmap
base_addr =3D 0x866c000, length =3D 0x7994000, available RAM
grub> set debug=3Dieee1275,loader
grub> linux /vmlinux-7.4.0-gentoo root=3D...
kern/ieee1275/init.c:grub_regions_claim:473:ieee1275: rejecting region in
RUNTIME_MIN_SPACE reservation (866c000)
error: loader/powerpc/ieee1275/linux.c:grub_linux_load64:260:couldn't claim
memory.
What I think happens:

     *
The RMA is 256 MiB (/memory@0 reg =3D 0 0x10000000) on both machines. It
     *
stays at 256 MiB although GRUB and Linux both ask for more through
     *

     *
RUNTIME_MIN_SPACE reserves the upper 128 MiB of it.
     *
The lower 128 MiB are occupied by GRUB, its heap and Open Firmware
     *
(NVRAM: real-base =3D 0x2000000, real-size =3D 0x6000000).
     *
The only free region, about 121 MiB in one piece, lies in the reserved
     *
half and is rejected. The kernel needs only about 30 MiB.

Before commit 0ac3d938a ("loader/powerpc/ieee1275: Use new allocation
function for kernel and initrd") the loader used any free region.
The attached patch falls back to the old behavior if the restricted
allocation fails. Systems where it succeeds are not affected. With the patc=
h:

     *
Power 740: 2.16 and 2.18~rc2 boot from disk to the login prompt
     *
Power 710: 2.16 boots from disk to the login prompt, with an initramfs

The error can also be reproduced in QEMU (pseries, POWER7 CPU, 256 MiB RAM)
with GRUB 2.12 and dummy ELF kernels: 96 MiB and more fail without the patc=
h
and load with it.
Please note: the analysis and the patch were created with the help of an AI
assistant (Claude), which also ran the QEMU tests. I built GRUB and ran all
tests on the real machines myself. If you cannot accept such a patch, pleas=
e treat this as a bug report only. I am
happy to test any other fix on both machines.
This may be the same problem as Gentoo bug 952852.
Regards,
Robert Sroka


--_000_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body>
<span style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size:=
 12pt; color: rgb(0, 0, 0);">Hi,</span>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
since GRUB 2.12 no Linux kernel can be loaded on my two POWER7 machines.</d=
iv>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
GRUB 2.06 works. The problem is still present in 2.18~rc2, so I hope it can=
</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
be looked at before the 2.18 release.</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
Machines (both run as a single full system partition, no HMC, no VIOS):</di=
v>
<ul>
<ul>
<li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">IBM Power 740 (8205-E6B), firmware AL730_159, Ge=
ntoo ppc64 (big endian)</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">IBM Power 710 (8231-E2B), firmware AL730_159, Ar=
chPOWER powerpc64 (big</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0); display: block;">
<div role=3D"presentation">endian), boots with an initramfs</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
Error with unpatched 2.18~rc2 on the Power 740:</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
grub&gt; lsmmap</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
base_addr =3D 0x866c000, length =3D 0x7994000, available RAM</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
grub&gt; set debug=3Dieee1275,loader</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
grub&gt; linux /vmlinux-7.4.0-gentoo root=3D...</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
kern/ieee1275/init.c:grub_regions_claim:473:ieee1275: rejecting region in</=
div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
RUNTIME_MIN_SPACE reservation (866c000)</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
error: loader/powerpc/ieee1275/linux.c:grub_linux_load64:260:couldn't claim=
</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
memory.</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
What I think happens:</div>
<ul>
<ul>
<li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">The RMA is 256 MiB (/memory@0 reg =3D 0 0x100000=
00) on both machines. It</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0); display: block;">
<div role=3D"presentation">stays at 256 MiB although GRUB and Linux both as=
k for more through</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" dir=3D"ltr"><br>
</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">RUNTIME_MIN_SPACE reserves the upper 128 MiB of =
it.</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">The lower 128 MiB are occupied by GRUB, its heap=
 and Open Firmware</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0); display: block;">
<div role=3D"presentation">(NVRAM: real-base =3D 0x2000000, real-size =3D 0=
x6000000).</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">The only free region, about 121 MiB in one piece=
, lies in the reserved</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0); display: block;">
<div role=3D"presentation">half and is rejected. The kernel needs only abou=
t 30 MiB.</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
Before commit 0ac3d938a (&quot;loader/powerpc/ieee1275: Use new allocation<=
/div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
function for kernel and initrd&quot;) the loader used any free region.</div=
>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
The attached patch falls back to the old behavior if the restricted</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
allocation fails. Systems where it succeeds are not affected. With the patc=
h:</div>
<ul>
<ul>
<li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">Power 740: 2.16 and 2.18~rc2 boot from disk to t=
he login prompt</div>
</li><li style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">Power 710: 2.16 boots from disk to the login pro=
mpt, with an initramfs</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
The error can also be reproduced in QEMU (pseries, POWER7 CPU, 256 MiB RAM)=
</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
with GRUB 2.12 and dummy ELF kernels: 96 MiB and more fail without the patc=
h</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
and load with it.</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
Please note: the analysis and the patch were created with the help of an AI=
</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
assistant (Claude), which also ran the QEMU tests. I built GRUB and ran all=
</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
tests on the real machines myself. If you cannot accept such a patch, pleas=
e treat this as a bug report only. I am</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
happy to test any other fix on both machines.</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
This may be the same problem as Gentoo bug 952852.</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
Regards,</div>
<div style=3D"font-family: Aptos, Arial, Helvetica, sans-serif; font-size: =
12pt; color: rgb(0, 0, 0);">
Robert Sroka</div>
<div style=3D"direction: ltr; font-family: Aptos, Arial, Helvetica, sans-se=
rif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
</body>
</html>

--_000_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_--

--_004_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_
Content-Type: application/octet-stream;
	name="0001-powerpc-ieee1275-small-rma-fallback.patch"
Content-Description: 0001-powerpc-ieee1275-small-rma-fallback.patch
Content-Disposition: attachment;
	filename="0001-powerpc-ieee1275-small-rma-fallback.patch"; size=2383;
	creation-date="Fri, 01 Jan 2027 11:21:54 GMT";
	modification-date="Fri, 01 Jan 2027 11:21:54 GMT"
Content-Transfer-Encoding: base64

U3ViamVjdDogW1BBVENIXSBsb2FkZXIvcG93ZXJwYy9pZWVlMTI3NTogRmFsbCBiYWNrIHRvIHVu
cmVzdHJpY3RlZCBjbGFpbSBvbiBzbWFsbCBSTUEKClNpbmNlIGNvbW1pdCAwYWMzZDkzOGEgKGxv
YWRlci9wb3dlcnBjL2llZWUxMjc1OiBVc2UgbmV3IGFsbG9jYXRpb24KZnVuY3Rpb24gZm9yIGtl
cm5lbCBhbmQgaW5pdHJkKSB0aGUga2VybmVsIGFuZCBpbml0cmQgYXJlIG9ubHkgcGxhY2VkIGlu
Cm1lbW9yeSB0aGF0IGdydWJfcmVnaW9uc19jbGFpbSgpIGNvbnNpZGVycyB1c2FibGUsIGkuZS4g
b3V0c2lkZSBvZiB0aGUKUlVOVElNRV9NSU5fU1BBQ0UgcmVzZXJ2YXRpb24gb2YgMTI4IE1pQiBi
ZWxvdyBtaW4odG9wIG9mIFJNQSwgNzY4IE1pQikuCgpPbiBQT1dFUjcgbWFjaGluZXMgcnVubmlu
ZyBmaXJtd2FyZSBBTDczMCB0aGUgUk1BIHN0YXlzIGF0IDI1NiBNaUIgZXZlbgp0aG91Z2ggYm90
aCBHUlVCIGFuZCBMaW51eCBhc2sgZm9yIG1vcmUgdmlhIGlibSxjbGllbnQtYXJjaGl0ZWN0dXJl
LXN1cHBvcnQuClRoZSB1cHBlciAxMjggTWlCIGFyZSB0aGVuIHJlc2VydmVkLCBhbmQgdGhlIGxv
d2VyIDEyOCBNaUIgYXJlIG9jY3VwaWVkIGJ5CkdSVUIsIGl0cyBoZWFwIGFuZCBPcGVuIEZpcm13
YXJlLiBUaGUgb25seSBmcmVlIHJlZ2lvbiBpcyByZWplY3RlZCBhbHRob3VnaAppdCBpcyBsYXJn
ZSBlbm91Z2gsIGFuZCBsb2FkaW5nIGFueSBrZXJuZWwgZmFpbHM6CgogIGJhc2VfYWRkciA9IDB4
ODY2YzAwMCwgbGVuZ3RoID0gMHg3OTk0MDAwLCBhdmFpbGFibGUgUkFNCiAgaWVlZTEyNzU6IHJl
amVjdGluZyByZWdpb24gaW4gUlVOVElNRV9NSU5fU1BBQ0UgcmVzZXJ2YXRpb24gKDg2NmMwMDAp
CiAgZXJyb3I6IGNvdWxkbid0IGNsYWltIG1lbW9yeS4KCkdSVUIgMi4wNiBib290cyB0aGUgc2Ft
ZSBtYWNoaW5lcy4gSWYgdGhlIHJlc3RyaWN0ZWQgYWxsb2NhdGlvbiBmYWlscywgZmFsbApiYWNr
IHRvIHRoZSBwcmV2aW91cyBiZWhhdmlvciBhbmQgdXNlIGFueSBmcmVlIHJlZ2lvbiBpbnN0ZWFk
IG9mIGdpdmluZyB1cC4KU3lzdGVtcyB3aGVyZSB0aGUgcmVzdHJpY3RlZCBhbGxvY2F0aW9uIHN1
Y2NlZWRzIGFyZSBub3QgYWZmZWN0ZWQuCgpGaXhlczogMGFjM2Q5MzhhIChsb2FkZXIvcG93ZXJw
Yy9pZWVlMTI3NTogVXNlIG5ldyBhbGxvY2F0aW9uIGZ1bmN0aW9uIGZvciBrZXJuZWwgYW5kIGlu
aXRyZCkKCi0tLQotLS0gYS9ncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXgu
YworKysgYi9ncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYwpAQCAtMjQ4
LDYgKzI0OCwxNiBAQAogICAgICAgZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEy
NzVfRkxBR19QT1dFUl9LVk0pKQogICAgIHsKICAgICAgIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9j
bGFpbW1hcF9pdGVyYXRlX3Jlc3RyaWN0ZWQgKGxpbnV4X3NpemUsIGFsaWduKTsKKyAgICAgIC8q
CisgICAgICAgKiBXaXRoIGEgc21hbGwgUk1BIChlLmcuIFBPV0VSNyB3aXRoIDI1NiBNaUIpIHRo
ZSBhcmVhIHRoYXQgaG9ub3JzCisgICAgICAgKiBSVU5USU1FX01JTl9TUEFDRSBtYXkgYmUgdG9v
IHNtYWxsIG9yIHRvbyBmcmFnbWVudGVkIGZvciB0aGUga2VybmVsLgorICAgICAgICogRmFsbCBi
YWNrIHRvIGFueSBmcmVlIHJhbmdlLCBhcyBHUlVCIDIuMDYgZGlkLCBpbnN0ZWFkIG9mIGdpdmlu
ZyB1cC4KKyAgICAgICAqLworICAgICAgaWYgKHNlZ19hZGRyID09IChncnViX2FkZHJfdCkgLTEp
CisJeworCSAgZ3J1Yl9kcHJpbnRmICgibG9hZGVyIiwgInJlc3RyaWN0ZWQgY2xhaW0gZmFpbGVk
LCB0cnlpbmcgd2hvbGUgUk1BXG4iKTsKKwkgIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1h
cF9pdGVyYXRlIChiYXNlX2FkZHIgJiB+RUxGNjRfTE9BRE1BU0ssIGxpbnV4X3NpemUsIGFsaWdu
KTsKKwl9CiAgICAgfQogICBlbHNlCiAgICAgewpAQCAtMzY5LDYgKzM3OSwxMiBAQAogICAgICAg
Z3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk0pKQog
ICAgIHsKICAgICAgIGFkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGVfcmVzdHJpY3Rl
ZCAoc2l6ZSwgMHgxMDAwMDApOworICAgICAgaWYgKGFkZHIgPT0gKGdydWJfYWRkcl90KSAtMSkK
Kwl7CisJICBncnViX2RwcmludGYgKCJsb2FkZXIiLCAicmVzdHJpY3RlZCBjbGFpbSBmYWlsZWQs
IHRyeWluZyB3aG9sZSBSTUFcbiIpOworCSAgZmlyc3RfYWRkciA9IGxpbnV4X2FkZHIgKyBsaW51
eF9zaXplOworCSAgYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZSAoZmlyc3RfYWRk
ciwgc2l6ZSwgMHgxMDAwMDApOworCX0KICAgICB9CiAgIGVsc2UKICAgICB7Cg==

--_004_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--_004_FR9P281MB9064630051DD9C6DAF774E3793B92EAFR9P281MB906463_--

