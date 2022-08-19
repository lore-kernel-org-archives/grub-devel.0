Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP55G-00044O-Ta
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 12:42:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44820)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1oP55F-00044F-Gh
 for grub-devel@gnu.org; Fri, 19 Aug 2022 12:42:57 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:17780)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1oP55B-0007Uo-SX
 for grub-devel@gnu.org; Fri, 19 Aug 2022 12:42:57 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 27JFxDxJ004896
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 16:42:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2022-7-12;
 bh=5q47L9SlTT2a4wzPFD9RmsSxpzYkYtTmO/e0gVsKU10=;
 b=XbHRmBNLXAz7rml0rndV60MzFOGHorG48jkq0UsvK8aRXsKCRh26SX31fc4IrWqU2AXd
 RRoMELXIOEVTOZPz+7QsjhAkk/j3+l8YCnMhg11K+PJyeoTa1Bvvac7uqpNIPCNzK5c2
 xDpN/au9z0E1wPSCmqCvmu3k1VjoQwAbKBSum8K4Y0tztIf0MnYEi6lCWp7PF6dfrjb3
 3gUH0y4DdIEabGM+oHnOYy1wHyPHkItCw6oXeyoW1RfU8H0Nc5eWVBlMK2QZXp9BraAX
 Ke1priYrTvs1nMy7MygckYrvpZ5M8vHpsQ6KWLFSEsU2Xtptodf/dQPFVZN4sAprR438 Qg== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3j2dkw83fr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 16:42:47 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 27JDpqcm010353
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 16:42:47 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2048.outbound.protection.outlook.com [104.47.73.48])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3hx2d5nhb1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 16:42:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aDwjYtUo6+aC6MeY6osWNiauO/iim+yishhB5WG/qtXKeR/oLa6E1DHVkYx7lIUdc5MyCjDg5qmvW4m+FBiIN/uQ+yvEK4PK6adXVaSXYPHHLs1BinOAzZMZYBVRr860tg8k/a0xwovK3EGiyOVSeZYLVdWw9B1ScLiysj6Tu8d5hYDj0tOHVEYVCT0A1N29K3o0AME60bN14MCtXYkt5DfOp8XtBBZQkDuYIb8iRBVShkHtqKgEEPLDhCmT5Kc/oXu0si/K4ZO2Pe4Uoxw3VD3+R4SryWGPFlsCU+VsfcrdqyWeN59g292XFD/m5j110gFjTnI5oC+BvAaKSnpgXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5q47L9SlTT2a4wzPFD9RmsSxpzYkYtTmO/e0gVsKU10=;
 b=KhpjGOn55mqD1A0fTr1sWjoL7aJJxtqlv6pkSXB+fdccIGPCWxqPTmmOXVsDR8j/fH9fZIzqpQfBkdzDQ/kz7F1qUIMZ59NFkHPMVyrB6j1MoBBbebjhJ0WwM+hYstYhQoBsNgrVuyVAbHHj0Hb+zBgZN5bNQADi08I0fNU/Jfl8bRg9SSWJOw54b8tWEbT1hTF5+shVLBpfOBGE4njdKNt3fSN0OCOYEcqLXkCVqDVa+c6CrqdM7NQY6gwSlVsCsIysB14JOhZnoujkfxOMOBAuPXFRB9hbAepq4lIRJThRzX+JHWwWFdb2wpWrq93vfjoku33sSIZVg7pJeTKaEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5q47L9SlTT2a4wzPFD9RmsSxpzYkYtTmO/e0gVsKU10=;
 b=EsFC8jwfYpau0QsJR5bZFiHeD0fFo748MWivB4nF05AgBOPkwiUx2ej7asUC9qsnPJuwI36Szs5WrdiFhNWbkAqT3AMIKloW/WQ+csTiU2TVt0rmwY0Vx6A+aFjD7hZvWZGIcq6kLqUXIvFObJMa9/t/JeQiQBEl5sC7od+igp4=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA1PR10MB6319.namprd10.prod.outlook.com (2603:10b6:806:252::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5525.11; Fri, 19 Aug
 2022 16:42:45 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4c6e:d814:c9fe:1578]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4c6e:d814:c9fe:1578%4]) with mapi id 15.20.5546.019; Fri, 19 Aug 2022
 16:42:45 +0000
Date: Fri, 19 Aug 2022 18:42:39 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Jag Raman <jag.raman@oracle.com>
Cc: Darren Kenny <darren.kenny@oracle.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] fill_fs_info: pass pointer to dnode_end_t instead of value
Message-ID: <Yv+9f7gRmd5fok59@tomti.i.net-space.pl>
References: <20220819145722.31111-1-jag.raman@oracle.com>
 <m2h728w9qp.fsf@oracle.com>
 <D8C67285-0B35-46E2-B63F-650814041703@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <D8C67285-0B35-46E2-B63F-650814041703@oracle.com>
X-ClientProxiedBy: BE1P281CA0041.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:22::19) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9a298fd1-989b-44b3-5612-08da8201d782
X-MS-TrafficTypeDiagnostic: SA1PR10MB6319:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: +anXWBvnGwqWAOaFcDv1bkq0ncaxm4Xmx0Ljddk59n2GLetRJpwpGzphTEFMZvg1q+uUDhh2oTNHVl/7QORXiywsIEsQfgUAXSVDINd7qS0Z1EfijXRM7ze2WxJSmvPVjMV72jJ7O/OAeTfkpNTcMT4xT48kZPD4jlHVn3zGKdSp1/cyOz1W61GBGupcb0CzVIHPM7cIAAugV9iAqj9Y0JsvG6UHss281Snl6Nmsj9kbLtdXQoSY9fC3q8XT0x2nXzYl7WlxMMhpBnDNVq2rHzvVqAZjWZsFKqKByDiezdx7uYsYfg+MeEGWxEl/bFfsf+5C+2LNTDitkt1TICvte51V3g+oIJVM13OO4PtsxfPLJbM/xHmaJblyElqBMzm1YJsOKRzLhnND9vYmwEKmzDFtqJcoa0Y//w6M96+NQMIVriBH30HPNLLRqx8Khsl6v37AxMMoxhZql1UuDALUlf3k7Fun0eKc3uPN6WVlIJdDSxP5b9nPk0avGOL/IbnI+ExJ0Y3AzakFXkTbcSjtAZ03fh6Frmcci3Xqvd8Omc11RIdmVPSEqIqc1vTEIGU4tI3uxU3Q8fQ5hCETCPXBUfBu6iGu//mCUgvwKILkmRawXHyWUFZ+lL7hOev3gwWvABiM497T2kkKqq98yHfYq3CbHZ6Ok8/B+6MoCr5YpWA2i+D5+5dSNyB/t3GjwNfxGRzBYQZvsf0qtM/OAgj5RaDzWnucI/V6PpBLPawkmbsMS0MAAbUnTDo5fildc3QMFYYjLx2EhXmcUbyUqpy8gg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(346002)(366004)(39860400002)(136003)(396003)(376002)(41300700001)(6862004)(6512007)(9686003)(6506007)(26005)(2906002)(8936002)(6666004)(44832011)(478600001)(6636002)(6486002)(54906003)(53546011)(86362001)(83380400001)(186003)(66556008)(38100700002)(4744005)(8676002)(66476007)(316002)(4326008)(5660300002)(66946007)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVlvNjUveDVSTzRObSt5b3luOXJYY2paUTNKK2ZOU3N1YjcvaW5jZmlFQVlM?=
 =?utf-8?B?bjl2aS8yYklCdVV5eDUyWFllRkgvcjFxQTBRV040cEJIa21rbDRmS1g3VXlt?=
 =?utf-8?B?c0R6L0lxQTFBaTBVNFVkaTNKdFNyaWZxaTgvbjB5YUhENit0eGpPY3dmSlIv?=
 =?utf-8?B?MjhTb3RXYU5JdFc2Q2s2cWZGN0RwVHBWT3BEdDE0U0l2T2R5Uk03WG9QUTJF?=
 =?utf-8?B?TDk5T1kzTk16MlVNMmE0M1VYREpMREJSaWhrSU5lOTQzMSszN2I3bFlmR2hq?=
 =?utf-8?B?akkwSEl5VlFhZkNqSVU3RnFqbmxzSGxLUUFDUjlNTW9mcnhBVnBzS2M0K3ht?=
 =?utf-8?B?N3J1eW9HS2kyMHNCaFRFcHVjSm1IbFE4eVhYbnh2RG5WSDJVcEdRT1g5TXVv?=
 =?utf-8?B?aW12Q3FzeVJwRGs3djRnaG1vbGJheWs2SFg1VlZoVS9SMlJNbGV0Q09XcFp5?=
 =?utf-8?B?QlRISHlwVDhSUjNpVXg4NUFvSmNHSHlCS01XdmRNNjU3MVUxYzZCd3d6RFBX?=
 =?utf-8?B?cmdvbDUrc3p2K1dpUjlvWmlOTFgwZUt3dXo1bzJieWJ2dE91OHR1Nm54d1hx?=
 =?utf-8?B?R3gycHQvcUw4UGxXS2tTZGI1QTZTSmJROUE2RlgvSytYTWt1akhqVk5vMXlz?=
 =?utf-8?B?NloyNWJkMGJpSkpOVFQ0UjNuOUh2enZQcWpwOC9pVnFneXF6Qzh2c1YyZFpz?=
 =?utf-8?B?b2JxMnVoalBPQ2R3Q254OUliOFZxK1E5MUo2R1BZemZMNmVjWG16d2pjQU9M?=
 =?utf-8?B?cEx6T1NFWkNoWGdMejA5ekVleU9CMGhITHNURkpXZmkzb0xYSEZEdVFyWldO?=
 =?utf-8?B?czAyS1JGOXhrVlA1UGZ1MDdHbFF4TjhrV3pKdDgveVViVnFlUkNrQVg1elRx?=
 =?utf-8?B?Y1lqZS9IUEFTN2RtUXRyUzB5dDlWWlJzZnhTaDFJSWRpbUxBZVcxTE5RM0ZS?=
 =?utf-8?B?Qmd4ZUlOZmM4QURCYi8vQkQ1ZXVZNXEwSnNOeGZpNG5XMUwwSE1TS2pHc24r?=
 =?utf-8?B?TnRUTWNPRWd2OThDOUx0TXp1N0JrVVVFVzlGZEhWdTh4OEgzaXl4MXdaNTIw?=
 =?utf-8?B?dDBmWjlhbGw5WVJPM05YY0pjMCsxN1VHRENIY0lzUk9Rby9EK3E1OXZUdzlQ?=
 =?utf-8?B?T01EV1BoL3RkMzF4RTZJeTllRGNNU3REancvMEZuQ1F6VFJSaUxFNGk5U1Na?=
 =?utf-8?B?akRENng5L3VwZDM0U3hIbThobmdKNEdpdkxsWlVSaFdzc1N5S2ZvZTB1aVpr?=
 =?utf-8?B?eEF5TXgxcHF0TW5tZ28vcVg5UGs0eFZReS9GSTI5SGl3bEN3Ti9LcDArZkE0?=
 =?utf-8?B?dmd5NitYQ0Z0ODB1Sml5MVdtbVhhenpTd2RDZ3l2N3JicWlDU1ZnZ2hmS1B1?=
 =?utf-8?B?dnVjQ2F3NTJGSDlpQ3NBTW90TE5NTHBRV2hOZzF4R1FaMnV3WFZkM3NJUHRi?=
 =?utf-8?B?emJhWmdSRlZRTEJ3RTR2UXAwcy9xZGtTMW1rM2k2YlV0WDJ6MjVtODBPa0xH?=
 =?utf-8?B?Uk16L3NkczdnLzV4dUNyLzM1ZGJ4V3IyT1UxUEtpdFR4VWZXS1NvZnp3dDVw?=
 =?utf-8?B?S0tHZzZsaFIydFRrV3VoMXBVOFdGZDMweWZEUy9GNC94S2hvVTZDaitWWEJE?=
 =?utf-8?B?NG15dnpXS2R6MjZ6TW5Cem9RWUdRdUVCcWk5ZW1CUit0QzU4ZVZCY2lNTHpG?=
 =?utf-8?B?WkhMU2t4M0ptZmNzelo1WVJDakZZV0VoQk5TcWNhb3FnOTZVZWRrOG5oNWRa?=
 =?utf-8?B?SE5hVWkxNjVFQ0xaeXNyVGEvcGtnTGRHUm4zY0gvUWQ1aGZNT0E3aEdiUTZY?=
 =?utf-8?B?TWEyVVBIa1hzMy82VVZma1hCNldBUTUwRGhvcGZURk5tU1N2ZnJSemFwVzFO?=
 =?utf-8?B?RCtKTDArM2dwMHkzZkpUYWlzSUF2RWdOSHdiMS9LVWdOb1RUU3NDVUpEVWox?=
 =?utf-8?B?R1p6L3RsakRZQmdMVngrOTRlbW9KTkZITGJXeWtEN3cxaHdZRmZwTjJIOUJV?=
 =?utf-8?B?UTlUMFdSTHVwbUp6cXhKdjdWY1hkNllLUGc2NHZEbWVWSWt5a1NiSWhuUDRo?=
 =?utf-8?B?VzUyY3hlUGVIY1ZIWVBHY2xPbFNCZjVrc29DSWhRMGhSaW9JdHpmeDhaRHY1?=
 =?utf-8?B?WHJzMUcrV3JiV3Roc2cxT2NNVzk1RWtwYVRaVndZNUNDYzA0VTRSRzlUdFYx?=
 =?utf-8?B?ZkE9PQ==?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a298fd1-989b-44b3-5612-08da8201d782
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Aug 2022 16:42:45.1536 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YJ1r/dsE5MlgtEulx3Tirq9LlG2B/fb9Gsg+an081UqFCBjqxFmVxP8aEFtMp54sY+SHxquQRY1019z9O/MwTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6319
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-08-19_08,2022-08-18_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxlogscore=999
 phishscore=0 suspectscore=0 spamscore=0 mlxscore=0 bulkscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2207270000 definitions=main-2208190060
X-Proofpoint-ORIG-GUID: CjAgoLZ7MaxYZ0RXasl5__hzlV6EktaD
X-Proofpoint-GUID: CjAgoLZ7MaxYZ0RXasl5__hzlV6EktaD
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 19 Aug 2022 16:42:57 -0000

On Fri, Aug 19, 2022 at 05:11:39PM +0200, Jag Raman wrote:
> > On Aug 19, 2022, at 11:09 AM, Darren Kenny <darren.kenny@oracle.com> wrote:
> >
> > Hi Jag,
> >
> > These changes look good to me.
> >
> > Just to confirm, you have run 'make check' and this has no negative
> > impact on the zfs tests?
>
> Hi Darren,
>
> Yes, I ran ‘make check’ and this patch had no negative impact on the ZFS test.
>
> >
> > Assuming that is the case...
> >
> > On Friday, 2022-08-19 at 10:57:22 -04, Jagannathan Raman wrote:
> >> Coverity reports that dnode_end_t argument of fill_fs_info() is too
> >> large to pass-by-value. Therefore, replace the argument with a pointer.
> >>
> >> Fixes: CID 73631
> >>
> >> Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
> >>
> >
> > Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

