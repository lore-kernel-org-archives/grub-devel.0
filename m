Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2CB1C47DDB
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 18:28:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTQva-0000nx-LE; Fri, 26 Jan 2024 13:27:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rTQvY-0000nf-FF
 for grub-devel@gnu.org; Fri, 26 Jan 2024 13:27:44 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rTQvV-0006G5-Vt
 for grub-devel@gnu.org; Fri, 26 Jan 2024 13:27:44 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40QEi3mI024923; Fri, 26 Jan 2024 18:27:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=sulnt6NTs6Y86ptXoTqzPJYRDfwsXbAmwphfVwWQV34=;
 b=KN+/5YMtw5KxA4FvePXPXjOKlv4uSwoMBafauMRPtSWnwazpYfIWLXcF52eCgI9Coq1r
 XzjwZXoiafc+zuJb1MBZZLpVhf8tIwygxRzWZtSAAafKV0iCQZxV0g4nDTVrg1s+07pC
 i33+9MpJ2lCEOuSl7Mb95zhAvkDhXOeNvNvqAsVhIjJDwreSWkXxJP2PBs7ly6yDOAuQ
 ztRcSBW0oTsEfm2eJVsKNSe+ufgWmwLsrGZ1YsiGMusl/1VkTOgqfxjvZSub4Z9BnncH
 Xk+4IgUxHTle0C7L1mtgOHwpybGICLMmkR7qjwMgSnsppXGKCTWaNXn0h7XzvJB2Wkaa dw== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3vr7cya3fh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 26 Jan 2024 18:27:34 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 40QHN2KU029272; Fri, 26 Jan 2024 18:27:33 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2040.outbound.protection.outlook.com [104.47.66.40])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3vs33ykg0u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 26 Jan 2024 18:27:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GFH3urEG0achMU5QoCxuecU6Z5M6zwy9CsSgpPgCfEPTof0zohWvGoGog3AXuMagsE/lCLHEbsyLandIaZGtqhIj2s/ezXmCrB4OYEqPKiCEholsN4WvNrkGk0hU5UJ1trqn8ceG7acSINP6VZFnw1A8zpj8Nm+MnUYY25wdTpKGfoVqAWofaKp+CF7ak1F6ZF1dF4ArDoQIrt3nhglJdJT1AtYJQ6ymUsW/EA8uumeP66IIS3ZWYss+Du3zWCK62oSFF0CzrSKmndD+JeKgEigvQITzVfqnwNrmtYMnsSqB3QmIV+hFVJrBbXsUcm0SMDFrC3b5PRhE0HmkA8SvFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sulnt6NTs6Y86ptXoTqzPJYRDfwsXbAmwphfVwWQV34=;
 b=Rn1lJC0wrv03RHh687EcNVDTbpdjUGB/20nzfSFg64wC8hz5LVevBk8SGTEjD79kgVdNzVF73tiETKEvtzDDwYJh77t8JS+VQcWI1dXSOtSIefR+YIwB3/CZP0VaPDMKJGXoXGe9j10zipmrk3uIczGEc0vonsj1aKJDZsJkfKx+haj+oFGBe6IRXNPVrKL8IwyAE2TPQSH69TPBKaDfT6mBvwuNScFk+Oed/Ki4aV58u3KGOM2vTTt1V2EHSFiUZScUG9bF80h1Evfw1Z2xOR653dhTSTcm2aFsBApjJ1ptRNoW0hw9T/5stwqvSJzNj1qPo9MpsUhg3sgwUrj3LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sulnt6NTs6Y86ptXoTqzPJYRDfwsXbAmwphfVwWQV34=;
 b=C9Us2OoX+S7YDI1NaFJK6azrEH4cMnPNfDS29Ld5pjVATak5n2X9Us3v9pMNp4KMFGARj5zS8Bwsu8kxihfw0iPbaHRL1YaDPRXjj05vReq9zycz5pTDUUOizV6ufrXvpnhYRKW8Nh/5oKL+5/3VTCD8xp9Vy2RR2FVsxKAmEAU=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SJ0PR10MB4480.namprd10.prod.outlook.com (2603:10b6:a03:2d7::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7202.37; Fri, 26 Jan
 2024 18:27:30 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7228.026; Fri, 26 Jan 2024
 18:27:30 +0000
Date: Fri, 26 Jan 2024 19:27:25 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] cli_lock: Added build option to block command line
 interface
Message-ID: <ZbP5jSpvWeZGcbsP@tomti.i.net-space.pl>
References: <20240124062637.2271127-1-alec.r.brown@oracle.com>
 <20240124082839.4c207290.olaf@aepfle.de>
Content-Disposition: inline
In-Reply-To: <20240124082839.4c207290.olaf@aepfle.de>
X-ClientProxiedBy: WA1P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::29) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SJ0PR10MB4480:EE_
X-MS-Office365-Filtering-Correlation-Id: a858a621-014b-4991-d5d3-08dc1e9c7499
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: nEi4zDUW+f1sevkgCBdasOrDJ8h6bGqil+Sp/GRhT9ksomyqI+/nVI5hNlyyJ1531JBlHLfsBiijcAzNDf3E2t6JAeb+FHO3yBm7pzHAQMchrFIqLfsCv1G3NtzlMOoJQ9+xc4Xjtfc+TzkRb16VyAVhKBws9qHI3tejQwRUJI6H0FgXTN8gVZjzvjSf7Nxq0giSLqFgOHGOaXXXv76R7Ht5ZhoRoOkqVkUyQezB7EvYbhYCcBQK+C1rpJqQ43g0lxASWayHSCoPEBsSVzFSbJjxWZMedAzfzsO2T4NZBYd7am9AAdweCi/etB0ZQQ7PsoRSepjBGIcKTbRnW0Wa+4ZXhthRgLmJUI6ath+fO1fGtJNPzTnnLVobADby9d5aKI0XJxHM+AlIa8KknKkz+t+EOkoJuzClNaJeUHVXOOiYf3LsAiX9T174hvJZaQu2Lg/SgwB2PG5a0dRIKyldmQ6oJQAlZqDZpTXnmM5mF/YLlj0AT/tpx6tpgVnaJwpLLV9vS5YS+sXIpQxvWwNndGNdkVrjLSoKOMu4odWCLrGyRbdWUs9sojuQQLx47JS/
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(39860400002)(366004)(396003)(136003)(346002)(230922051799003)(186009)(1800799012)(451199024)(64100799003)(2906002)(38100700002)(8936002)(9686003)(4326008)(83380400001)(6916009)(6666004)(54906003)(44832011)(66946007)(6512007)(26005)(66556008)(8676002)(66476007)(4744005)(5660300002)(6506007)(316002)(478600001)(41300700001)(6486002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PrFHCWjSqFeqKGexYPJnxsra3VrEoBwD9vZbuNL7FEOvPP//l8DRtHLK5ad/?=
 =?us-ascii?Q?iRO+2PpBFQF84peLsetNckxLGeWZn8TVlJND0agR48zd7JkrEPxldfAC7svO?=
 =?us-ascii?Q?fz+iRXSlvZqh4X9t+AWco7zEl+OVnKPURlF8gFbmw5niHC/guyZfQWeI/b4l?=
 =?us-ascii?Q?NjsEGiIlMs82pjZ0GAwOgANVZrHZ4FsXjnHkXQJYvfXBGdUXWYQ+r1aLJ2G3?=
 =?us-ascii?Q?UVYsPetFR+LM0d/CRGGxkP5+T25Rf8nix9WM4ZYVvbvHe6UlngQpbxzgpjye?=
 =?us-ascii?Q?/3FR0rXJWsDodOx/F2D6JZggMqzptM/lWTjKgpl2JLNiWjpnaEWG4nbrIl0U?=
 =?us-ascii?Q?BrprCBsmeDOHSQIUQaORcDZbIMk41vmldPCh3neHCkGgesacgryzJp1rbe3u?=
 =?us-ascii?Q?oAtUI00a4/icr8FpYQEtWN6lN2S8IfvNaLPQfA3V8SM7z2A66hI03meEreCo?=
 =?us-ascii?Q?iEBu9BmJm9S2k3Y+zIZheI0SYl6pvJABqiUTJbWVh2mdpyWth9H2LTkOIQaY?=
 =?us-ascii?Q?8UI3NGNOYk3pQBnYoNYbLkVGww6jSiOPz7k/92mRDsIq68tcRhrUCoJrnMyE?=
 =?us-ascii?Q?zGHBDexVCgRS1M3KjaBlLwJ3PbZ1WIGwCjcEMWsoQcWh+TlbkEJG955Z//XR?=
 =?us-ascii?Q?0vBvZlrkdCMPSo5NGeXHkFOKatQcuvEjl71NnDhmAIgexYtYeXYfCVqKNV1K?=
 =?us-ascii?Q?cE3GYvZUV3Ct9hhZfSxDGJ/z6/dhV4Sirb5Eumpu7cNV+dp7+dKoh3Oqcpn0?=
 =?us-ascii?Q?gCsVuth+H5BWpbWavlldWMRgCB2HolKfEvH6GMvR6S2Xmsa5ipLWncum9bPq?=
 =?us-ascii?Q?uQrc3RUqk0YpVCOSuiJFLfTUTOyeZuilqr4leC9V3bFAS6wLJO270RF9+0wh?=
 =?us-ascii?Q?LKg98sSz41QhwcBTlZfzksaGHZDyMmfwdeHe1+PJA33MpO0Lofo/60YIbOaY?=
 =?us-ascii?Q?otQMFAMVA80myHsEiEzoKfaszBuFr+cCEigDH14ZK/PryNoLmqOTyRBvv6+a?=
 =?us-ascii?Q?FOFmVZSUnBVrPBQnc2mCjpEhI3634CztwO29rVxkVTqyJCOjvJiAC485jkL2?=
 =?us-ascii?Q?zT+KZkJBUUuxXgw1vHqbXcAlFNqCG6xYOuWXySruEAJpOgCY4kCNvoum9XQJ?=
 =?us-ascii?Q?TkN5pslpg74qcWCvtnM8OX9i+svroCCID4rszrdmv5NpSY9BlAubbqgshEFa?=
 =?us-ascii?Q?5UEienmoL5RO8kZMZx6+C1FdzqItqMGTePEgf9KNsmAdzHQRDCezyXl+aqsf?=
 =?us-ascii?Q?5cvyS4mJb7Ie8Xl98NdZ5Qn5THFo0LZjmikVVHEfc6VDcsjKtNEGLdXYwrl9?=
 =?us-ascii?Q?HQvV15aKZJ7oI6zIG3HelGfn2ar6cIszxIplAMmSJpW0OtKTeaIDjlaj+491?=
 =?us-ascii?Q?xXp1TJB4Lgex+ttVoPBazblpBX1Rz0RnnE1gcZotbQldAckfzSGaWnl+Bkqb?=
 =?us-ascii?Q?09CZQ4IEiPSsiuSZ8RI7IC7OU2Zs3Tuvv6u6npPXenrLZTDwlhDAYFdLcbRG?=
 =?us-ascii?Q?7l8Knp5D5FM8yAm8TTaDvIrMAU2vWOyYfB79OEhzVXmgsk98FA/Y20Aag0ha?=
 =?us-ascii?Q?zWXqpGUdpMWWeyCaTxCdfbROjUsaDn6O7GtYf5kR?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: JjAlB0mdkUcIJkGBoSUdsx1t4nzBJQIJSMtW/WcV8UfkLNcVVnVyMSmdI88D8cYbThdcjc+yAx/V7LT/15bMOwo2IVkiwL6r7+9eBS4BReeUr9hv+KcPiSqliAx0B3lyM+heXCOfDQGrEWQ53eOrIk2ZKxT94Zt5ox1AZ1/rZks5bCUsc+SwVpNdHCL/PXSdOBQyh2vY2LbYmQASH+UJ73r2TFjvFgK1UQh7MU1QbXEyic44FMGYrbxQTfDBsLrr5gsQ4XE0vt/e1VB6raD9GmEYO9ccXHEPRg6Q44kjhLyCnaKQteoCgueF/MpcqPTr4YffHIMDAkyd194xTC8AhWzmGH7C8CWG5D4Z0fkA8Z/EveprnmC0yx+xKsJk2aCHTDciMyz9U0VxhTCf9SwroSNHMNiVwjaJOBDMqmQKF0syzBICua12L90kAg7E6qLiBb+RyAkDlQYI0R+uG/zXQ9y0bKmGSTnrVRKgnGvlmgY3DuQdIcKTlwrqg2qwVBNzfPis5h+6KdXRQbR2oaYKaAR8PapflZ8RDPGaX5L4kYPUPE8RT/IgkqobIXC5evq1ikgDX0Xhjr9aH/hMXnR5xM3iTvvwb1ltcioFwB2cjck=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a858a621-014b-4991-d5d3-08dc1e9c7499
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Jan 2024 18:27:30.0693 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n7tk3bUmvHqQWhUpoRKuGP5wmWTn3SlOw3PwQUAA9xtbSMGarrraDp1I/AW7kqOoT/DVfDLg7Sqe+rZWz8dtUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4480
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-25_14,2024-01-25_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 malwarescore=0
 mlxlogscore=999 suspectscore=0 bulkscore=0 adultscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2401260135
X-Proofpoint-ORIG-GUID: 6iBQ2U8epzCAZuwAA2mF_8LU1yIMZiAO
X-Proofpoint-GUID: 6iBQ2U8epzCAZuwAA2mF_8LU1yIMZiAO
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKYW4gMjQsIDIwMjQgYXQgMDg6Mjg6MzlBTSArMDEwMCwgT2xhZiBIZXJpbmcgd3Jv
dGU6Cj4gV2VkLCAyNCBKYW4gMjAyNCAwNjoyNjozNyArMDAwMCBBbGVjIEJyb3duIDxhbGVjLnIu
YnJvd25Ab3JhY2xlLmNvbT46Cj4KPiA+ICtzdGF0aWMgYm9vbCBjbGlfZGlzYWJsZWQgPSBmYWxz
ZTsKPgo+IEFyZSB0aGVyZSBhbnkgb3RoZXIgdmFsdWVzIHRoYW4gemVybyBmb3IgImZhbHNlIj8K
PiBJZiBub3QsIHRoZSBpbml0aWFsaXphdGlvbiBjYW4gYmUgcmVtb3ZlZC4KCkV2ZW4gaWYgeW91
IGFyZSB0ZWNobmljYWxseSBjb3JyZWN0IEkgdGhpbmsgd2Ugc2hvdWxkIG5vdCBkcm9wIHRoaXMK
aW5pdGlhbGl6YXRpb24gdG8gbWFrZSBjb2RlIGNsZWFyIGF0IGZpcnN0IGdsYW5jZS4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
