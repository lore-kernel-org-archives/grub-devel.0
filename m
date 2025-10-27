Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8D09CCF9EB
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 17:45:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDRGZ-00055i-D0; Mon, 27 Oct 2025 13:44:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vDRGU-00054E-KW
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:44:19 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vDRGO-0007uz-4U
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:44:18 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59RDYGgo022180;
 Mon, 27 Oct 2025 17:44:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=kplW5S6RR4snEcmLHX2ErclcusQS4I38ZZm3UOAhtIA=; b=
 hl/f+YuDVG1bNgXG5PEKh+CcTRq9qoCxt2MaFRbjPLrzaH0RnW6ZVno6Z7uY4i6t
 Dp/dahl1iRA5ULvOiE880OemJcOHAiY3RscSz+RnzDZ3EZmOyuULiNATkpUqrfAZ
 zCc7fZXNCSuRkb5vmsIyKtRu/DK3SdIF1W2ccKFJ2zk/ry93pBVxbByqCSN9Re5N
 TyHJzi0aREZhkyb+u9j7f1YKYCUzfYX+6SU+E5KRFllQZ2Inie/YRiD0Ucwhhf3A
 RhQ3qsfhCkRCCqQ2Dw5uF3hzzGMfQRTYs6cF2whQ/F+ATjVgekI1DMyHasnYEkfu
 cE1/tjh4p3kAw8q5bWfgxw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a22x6sh22-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:44:00 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59RGZU7P037542; Mon, 27 Oct 2025 17:43:59 GMT
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11010044.outbound.protection.outlook.com [52.101.46.44])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a0n0744fx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:43:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NXnHhqNLB+LfvjO8ewKNG3pFIDa1Cq7Z++PMEDajH5uYDauxTRfciiisYGc3rMkJ4C4b5WxvDaqLRqnzf8EX0NSRtw16uChBCQHEUdG8iUakRzEg8ICJgtyUZqv3h0Y0HhM81kZ8Y0HEhXKvJ+vIuSGJrIPjvT2yDUJN9R2V91s+fOkMXqDWTLoMWTcrhpEcf7S3XtK6BHJzBqtrulnHSWRH8lZ4HC1JTdFJjRM+7BMJCRUNZnatvYz81DH6kBamOHiqJGXWECoSXuGP8BSsiyVLkSqQRoqF+ayUgK00rOkSaiY8rGR6xNaoBLCnyY6sXKmXUjY3Q319crHEHmO27g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kplW5S6RR4snEcmLHX2ErclcusQS4I38ZZm3UOAhtIA=;
 b=H8467+hnZKUsA/p5X7yfCnY182D0weqGvIwtdHHSr1NMAtyyJDkkd447acg+0ISPk9zLCTrDZVvvs18ND0vHIjtRJucvxhM9Gwo1Xo02s1HilNat1sUOq1oPAr/va+oyAQv28I4+pSBGKrigcmYJuKINVqqAuN/ZwW8p4F0Oq5eU686IFSMy2perGrFgx4WJK+itXh5Fbb2MX85bpeOOebKB2l5o5g4P+BEsBcA5Ef39NHRp2a7l70gKG4Rx9gdMzlE4m8uGmfLMQPA/XmDIPupHr4B7KI4+P3m1tWLRixCK1jVjmjn8diKAV+39MoEZ0wLUHduK1suhgRjPkcMLfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kplW5S6RR4snEcmLHX2ErclcusQS4I38ZZm3UOAhtIA=;
 b=mjvXgZ3dTvOSN7WaVD650aaRcGB7BKEZzMl136D7yOR/uwrhSSwZSvHVVjar/D+VrliPsSR5leIece7u+VCJ5VrucPZtF+2qFYHC0p4O4tIeb3QQ6ijFyXYTlAjV1ntbdSR2JEGQWxmDug6vPAETClTe8gx8sTnhcpDmwTXKgII=
Received: from IA1PR10MB6830.namprd10.prod.outlook.com (2603:10b6:208:426::13)
 by SA2PR10MB4795.namprd10.prod.outlook.com (2603:10b6:806:11d::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.18; Mon, 27 Oct
 2025 17:43:57 +0000
Received: from IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9]) by IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9%5]) with mapi id 15.20.9253.017; Mon, 27 Oct 2025
 17:43:56 +0000
To: Daniel Kiper <daniel.kiper@oracle.com>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
Subject: RE: [PATCH 0/2] Fix GRUB image generation on Windows platforms
Thread-Topic: [PATCH 0/2] Fix GRUB image generation on Windows platforms
Thread-Index: AQHcR2PjQn9MH2KlykGWzIx+l+N4DLTWQusw
Date: Mon, 27 Oct 2025 17:43:56 +0000
Message-ID: <IA1PR10MB68308FBD586135A0F61DD0ABBCFCA@IA1PR10MB6830.namprd10.prod.outlook.com>
References: <20251027170502.18214-1-daniel.kiper@oracle.com>
In-Reply-To: <20251027170502.18214-1-daniel.kiper@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=cc526626-957b-4aa2-9707-41c4ab29ef9b;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2025-10-27T17:41:11Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR10MB6830:EE_|SA2PR10MB4795:EE_
x-ms-office365-filtering-correlation-id: 960e1a3f-be6f-42b4-0e09-08de15806761
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|366016|376014|1800799024|38070700021;
x-microsoft-antispam-message-info: =?us-ascii?Q?NjD5z4FuMbj6HuG+ZXmZj5Rltw2Z0EJ62LSJEsX4B1j9zLSrExFTAzACqqoO?=
 =?us-ascii?Q?ZeJd1kGwhjR7JF0dvE0boMfV+5lEyD1qle7ysJ4YzXk193S3tnWuunXld8v+?=
 =?us-ascii?Q?dU9BNLPl6wxR+FAQPYXnfaSxQ2Cor0LMx1diIGHg+mjwF2GMbZtPa03PoZb0?=
 =?us-ascii?Q?d8e4pQhf2l3l0aM6Zw4H4uIHNL+dIeSmIVnni8mB+OBKbkEjw+bYWzphGJHy?=
 =?us-ascii?Q?n/e8TQEzUTe2jqJBmNaeuqlgPtUgAXQo+4BIRgIIDjOh1uO/QesXSJx9WhAq?=
 =?us-ascii?Q?Bl4CkXUnbRO++SqLnosVhYMd+PngowuQ4oQxBHjBkSjA4ibFObiU3KciiLi4?=
 =?us-ascii?Q?J1TZfq44m2msbRmRLXDnsYeOOqCGX2N/iFYG+dVnUYHra/9Pw2KshJTt+lcW?=
 =?us-ascii?Q?cPfozEkUUnY6woEkldMX/JJCvCv+bjiL0wxcKPIuHw+mp5kQCfv4YM56+Hot?=
 =?us-ascii?Q?ebKsd0FAjjcDAdDJH8rvL5JpDi+CIyTc/bThoOwqy+lzpAAnbHdgp5bbIJeB?=
 =?us-ascii?Q?4umW4rX3KjIFZw8G22tXkblbDo+jLEcYPbbHm54s8sqXv1zwg7NwCH2T0jv2?=
 =?us-ascii?Q?WRTioyc1nKQn4k64WYBQN1VWTEaPzElJhpkqDUqRghqlTOz+r7qE4Rpq+CqX?=
 =?us-ascii?Q?mvB35oIG6bJ7ogofVsuNc5psDriUuBGho9Ogwe5eXgSRqc9+u66cokr1EKu5?=
 =?us-ascii?Q?12OMuZYnyRLhCjJBcnjKLQjVuJ/9nLGER3zyk3xjk2VTRxmyu5y+f5GVkckA?=
 =?us-ascii?Q?JgbrcsGllFZnMMr5p9KBEnqTGoohsXpADt7hId2VhW3YtH9CaQASTXoXt752?=
 =?us-ascii?Q?eccD9s1zcN86/ya4leuEw79m4T+3a8ily3DjqHeUs2ZNhgb/GntKBACmzgfH?=
 =?us-ascii?Q?yD8V+thm8+L/CW78jsPMAh8BG7PY5axsLWENX5IW8x3jfkbaCRco400kmcyR?=
 =?us-ascii?Q?BefCdw/7eA7KrIiJfFbVWX3xHsbhZc6BYSdXEQctG02+f7jMQhP8bjUUcTvO?=
 =?us-ascii?Q?0/r6hJMP+AixtyN/HPi5yJkTS9uw1hFReWMYzsha+zRbOSYWRL4ZzVyuXjrO?=
 =?us-ascii?Q?wZNEmXuLRK1eI7OStSazRp2xYVurU/ifwVMu9XKGFeD3f9z8F/MVz5rC1MWp?=
 =?us-ascii?Q?q/D8zXhOxpKiqd2hx93/ZfCyzcDBd4oxNbH7lXEUrYJcMV5wlvlEv2r+UmRj?=
 =?us-ascii?Q?6F0sM7jok1SXHIlD32j/50wpEW5MOly7mnTJrGDPRlyHhdw+IVfF2rgf1E5q?=
 =?us-ascii?Q?U0rZcMS0hLVa/Id8TsL+vy1WkbEdgQGDJHW+55gDwQkY7AWpJQyfLBScq4gk?=
 =?us-ascii?Q?hWUiDPyClw9Wy7QWl5eZV0V+KN4bODykWigVGiIadhNQ9Nqw8PSHU95x3zz0?=
 =?us-ascii?Q?6FItqr5AjYlcBuKyOBLBdQEHKUlJXuXrSkqMU/jGYc1dMeJMUKG9pQoLIsgi?=
 =?us-ascii?Q?1SUUNYjnUcWhNkUxl/9b5UUS3T3jN3jNmOh1ZaRriI20nMCFu5IvQYhyxlVJ?=
 =?us-ascii?Q?A51TEdqLjdCj3dTMygPNMZ1dJa7R0bwtActh?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR10MB6830.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?g/PlLmb9fziMZaw4IKcBdf3mqYT8UHzpE/DAt0Xsjh7dCHj45GFDwRoD/BhB?=
 =?us-ascii?Q?oOEEqsIroY/8E3sIaqL/cIcqSedOKhyNtvzS2MEVsDwgh8NEFf2qddfNtg7H?=
 =?us-ascii?Q?IW6/oJ3/eq+VUecImUuB3Z3Vu13xbflQ5fUwevmml3hSxbpI90j2M4IeVr+C?=
 =?us-ascii?Q?s0mz5lATBi+cOE8YZPnIFCuSQN23lAGtI3LExuOp4eH2Hg4iB+mPEptsGR6Z?=
 =?us-ascii?Q?W7kCTx+B+3SUA7RgEl8E5yuwwBZzI6SKbvQUTbhM/xsfjlP4aJOdxkheRY43?=
 =?us-ascii?Q?XUCKuJyidyVUufppBVIA517zekXOenYgBqzSLKBG5+6lENlixbzI78gGyvbw?=
 =?us-ascii?Q?l0dVNtX2kpSSNC5gM6es8msfJPBoS7wRTujNwDog7OAPBIBTp4+ob/uvg1VD?=
 =?us-ascii?Q?OZCNYpa7qA7Ajh5RuYxjNgPTpZaBDqRMKzmv8IQboZpm/ZREKyA14ernRUYh?=
 =?us-ascii?Q?G6ewU679/fvHcJCoFw0TnYMQkBpD6yFMBfO7jNrD189HQRiv+Dyr4AnLqt0m?=
 =?us-ascii?Q?WnjrDtpjEhcJ7YUVech1EaE5O+Ml75zHAu727Qp2sJ0APi1rIXOMzFdHD+sQ?=
 =?us-ascii?Q?TaEtzCoZ7D6RbAvTEJhDl+zqzi6YShZ7+tkBFaJfmkucr7fOcG0X5mtSTgO4?=
 =?us-ascii?Q?1CWCfg8WOLyjuRp75YSUg0KAL9Sl+NFOX6JZ1Ll0L39A7+mxqf79PVr5fBje?=
 =?us-ascii?Q?V/DjfoimxPLSns4O6ES3W8vzvA2KJFwWC3taNxi/mveFVbhXA/4tjlzYi90T?=
 =?us-ascii?Q?UZ8YDDiWqPVdObcns7WeKB0tISjouH3a8u2CUoSuKLcJfETCjIWhC6xP3m2M?=
 =?us-ascii?Q?fJS5+9cNLYc8Tj6TVKPwv82rgQKfgC5G/Q+MxSQrpIBBV8wDMateHZo1ooiu?=
 =?us-ascii?Q?SWzvfGbotQOQby11WhC0/46NqzqGk7dprIxiPlH54qjEQpsL3BF7HZ1Tw9MH?=
 =?us-ascii?Q?IBf5sGYuyLWEt8AaVvU2l4daMei4yeVFIdPqEsuWTmxoSfekl+2r1OLCqlkk?=
 =?us-ascii?Q?8Nxi9P1lNgeaxYUjfeeNcG279/VV1lzDK0tAlapkIRYa06qV1bKClS6ks8Eu?=
 =?us-ascii?Q?xAXCnxWyBMtlCR5g20+kxZ/WsBmut+bw9SIe92cMTcyg7ZfRPtPiYPICfLyS?=
 =?us-ascii?Q?9Z0UKvuHloNSqdbP6fnQtEiCgndTcCQMHKKsUUClgKWtOik2a1wnTLTUuIPJ?=
 =?us-ascii?Q?+iS+/21L17JkLHf6f/9w3emkU2L7omSY5YdIXQncb2m8hdxpq84hdX6ne9+a?=
 =?us-ascii?Q?zv7GTZE7srciUF6IpGqj7Myp6eFVQc1Akcqs3LZg40b9o60cGTpLuKxDwl5P?=
 =?us-ascii?Q?4se0HXrhr5cKwN7x+Q87gSZbbTUrtky/rOkF5tWb+eQPKxp42JbQmec/txJz?=
 =?us-ascii?Q?MMaAB2OqRJf9e8uLiECj9U4O5Lf0zRdphnqdfJrelOsI7I4y5eRG5H+xpw9V?=
 =?us-ascii?Q?ZcQOD+2y/Zf8A1nYmMiR1B9vEBUNpzbO+enNnl8qj19E/LoQjePJnHpy2lAb?=
 =?us-ascii?Q?Vmqa2psYr2SQpzTDCCxG3EcyXoPJ8/bZFkRnMrOcOqe1ejVAuFSvdxmSZUHU?=
 =?us-ascii?Q?pplThty1DKcA3RZ7ITzjKTXarsPsfwA1OkQ43y/X?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: T1ol7ny5ek7PgM2FoNAf5gdCGAt9Vn7ND2qCFZu08RlDxlIs2QAO/E8NFD/1O8yBTk6mrsymB5cce2FI18ZRTtN+p/KgnVkaIK267TTDAzyh23CGil9/zUUTk/Kb/pI2yn7akUA1c/y+iwpzqaHPXHIflFZZtXl4rMcOpsbTRa1zPtFcN3EZ6keOWBQQrUP+TbI5m3N/ivGDUuhoGkO7PLnP2dWVnGxzqRn7YnzJiwb1++h+odvEyWLaJdYR4Q1M7SA+XexXjQT/SXjN4+NmxsTEPTnmgRnG579BzniSPLGXZqwvxcUuKSMhCRjgdqS9KOCxH57JUS77Gc7MmWKzugfMW5owXrLy9i+g2KZFQysJGtanJiPMWkWlJcbUmLj2UE3UwFAE643EbGI843afhkaJNUmSeynlfZYnGZvejCYyH9OmnvhP7ARqx2us3JMidjETKyhlWkqo1wG0r4I5NWfyqY2bo1noxsMs2DPO1OiaQyM3BI6LmPXOaUcoK5tXD4H2lsExS4n6yuMbhO3fzHo8213eLpmVzCak/A/PWqhpUPtjjAjSEixTJW/wlm7l6l1VrqkKK8z8u0GUoLv2+l0r9mhQZMMRBsUm3RU1hz4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR10MB6830.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 960e1a3f-be6f-42b4-0e09-08de15806761
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Oct 2025 17:43:56.7217 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g1LmID5Q87SQ19jCJHM+KejJz0eFeGpjrwKeOoN9rjnHuuogFq3m0Oxp/UAR9xK+fFfJT62iLgyrTMBAabLYug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4795
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_07,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 malwarescore=0 adultscore=0 mlxscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510270164
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI3MDA1MiBTYWx0ZWRfX/ToD40BlTq/6
 j7DlN/VI+Y475z/EGn6c1VSrbMfcz+xIzjF6eiWilrOb2TXwB1STsA1zUyJG1O9Y+HPrOfVEoS/
 sNo+UiCtW3KBs7A/n7XlexRZpClBNgq/FiMiDiCJ6E63t53SGCvmUwqNacqgnkIhFWr6SQ8Pc8Z
 BS/tfG247nzAViJ4vBDujdzEWV5rdK56QN+ZUcHHo42PWDwVLX2m5hUznbfD6EASd48wwVHGkSp
 YAzZFGRSBRimsdm7UpEXfig1d4LNf4PCHExumc0KqQw7lbqSrXiDLUYhC4+90r2bLzuusFSohYc
 XHyS8jR6+LGOeEEQUpV4MrEEjJhpxO54IPSzMGDyZBYFluTBPyakD2kdfLXVAdJcWHxLH4hYFec
 lJBl+6DXDm3ykEe0oeJOEhWQZAFExw==
X-Proofpoint-GUID: 4YHNhQ4_ULWAgm9AJesgBJo4D15uAKh6
X-Proofpoint-ORIG-GUID: 4YHNhQ4_ULWAgm9AJesgBJo4D15uAKh6
X-Authority-Analysis: v=2.4 cv=dbiNHHXe c=1 sm=1 tr=0 ts=68ffaf60 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8 a=725-o15FvCmytiKNEHYA:9
 a=CjuIK1q_8ugA:10 a=HhbK4dLum7pmb74im6QT:22
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 "phcoder@gmail.com" <phcoder@gmail.com>,
 Ross Philipson <ross.philipson@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMjcsIDIwMjUgYXQgMTowNSBQTSwgRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4gd3JvdGU6Cj4gCj4gSGV5LAo+IAo+IEFzIGluIHN1YmplY3QuLi4KPiAK
PiBEYW5pZWwKPiAKPiBEYW5pZWwgS2lwZXIgKDIpOgo+ICAgICAgIHdpbmRvd3M6IEZpeCByZWxv
Y2F0aW9uIHNlY3Rpb25zIGdlbmVyYXRpb24gZHVyaW5nIG1vZHVsZSBjb252ZXJzaW9uIGZyb20g
UEUgdG8gRUxGCj4gICAgICAgd2luZG93czogRml4IHN5bWJvbCB0YWJsZSBnZW5lcmF0aW9uIGR1
cmluZyBtb2R1bGUgY29udmVyc2lvbiBmcm9tIFBFIHRvIEVMRgo+IAo+ICB1dGlsL2dydWItcGUy
ZWxmLmMgfCA5ICsrKysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQoKVGhpcyBwYXRjaCBzZXQgTEdUTS4KClJldmlld2VkLWJ5OiBBbGVjIEJy
b3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
