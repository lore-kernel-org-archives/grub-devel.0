Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEXGa-000694-W6
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 09:30:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50496)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mEXGU-00068r-99
 for grub-devel@gnu.org; Fri, 13 Aug 2021 09:30:26 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:11960)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mEXGO-0007LY-Lg
 for grub-devel@gnu.org; Fri, 13 Aug 2021 09:30:24 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 17DDCvqe019941; Fri, 13 Aug 2021 13:30:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2021-07-09;
 bh=ba7E/gF7kZPQXLIy7QPsD+OGn+ZZBhN5LN2LThd3So8=;
 b=cyG6zHmtx0JIVOmsZJ3jiK08/zR6dDUlReo5vh3jr671xt6x3sU9g/XYguJ3iHtgWL60
 IWwXHy2drR7R7hksHYt8DD3+VVThXYYt95A5nx8e77OCUqTyD2BK5ts2gGz09i4tYKBx
 cTPuqK4XUQo7sIfSiZ/PxdFWi7EPGEs7ibmHzck5SblRQtYgQcWtezfh7wOPiCuCxdQv
 Kuqh0BEvffwbK1zK0S7gYX3Ith8Pw6NuUvyjwA7l8zVLBxBxwuMGBFBkXd5x4vUQ+TKG
 QJM/2mjjAghSOklzx0Q4xFJGFZYZM+kv8qfVroDAuRMNFY39JM08OWJWF2dIKoOhSlqe fw== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2020-01-29;
 bh=ba7E/gF7kZPQXLIy7QPsD+OGn+ZZBhN5LN2LThd3So8=;
 b=tx7FnOlaSO3ZChges/V18c06pH46Y/iltWvzr5fFMZFbyJHNKOJVOtNfshO913E4P+lb
 ysG1WCjRxElUEFyF86LfTTErZEHmricNC3JkryXudcD43uhk7oZ7JMjOpWQqLGTxzCAn
 zpqtI+EPUEmAbRFjzGk5cYwkXbd6ePrAvFOj7O6efzEsH+tE4fmyUkObVKnRjtPEpYbM
 sBQOJCkkPW+fWQINKEJse1zYjLW2itq4WykM2S4VmqIh7eIfe2aJWo2ymtmhuzKymn55
 9h6z8BmcC3W36Vs3yCAVvZhZ+RvHk/fGXhuKa2yvOk00mW7H5w9lL5e2vWUsGMDtv4sf 2g== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3acw9p3crw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Aug 2021 13:30:08 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 17DDAU7J078043;
 Fri, 13 Aug 2021 13:30:07 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2176.outbound.protection.outlook.com [104.47.59.176])
 by userp3020.oracle.com with ESMTP id 3adrmd3j1w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Aug 2021 13:30:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mAnYtNDZrUYxz9cjxpz/PI7gSAFzGFD0+kjeSmqANtI4tNR6mvVq3E0V4zT9DNyXMEFqA4S0MoadP17ORK7oCo0T3Qo13P84F44mZDCZRTXL2PXQQxC+XNcBFLv90br9Mc3NCgKNnVtrQNoia4jiokQpC21WlCQl1dzSSiZDApJGNkZIle9F5sKZi9EQTNgxfzbKcZaChMJ2xuBiySuVt68NQcEp9nkPUklLAx5I+pzEJIhM5ekh7cXC6cInMiTttH0CH+w4UZZEFXCrnpZWl9GwvmE4NZpu2LNVrmQIUMtz/kHBe2UH/yCihrDNuJgcooXomiMsnjLQN4ZrIhl4IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ba7E/gF7kZPQXLIy7QPsD+OGn+ZZBhN5LN2LThd3So8=;
 b=kP8VJBhhttsRQEUh2qaymficGr79eKFYzMISsbmnmBNiszm00Q6CWkf57oyU40EJG/4o7B7ahn7gYqRFqNwJHP1trF+2bKCFKEs3tusR15S2GJo0j4JwSpSLNzHduNfIBnoh01U3jgINqW1Swpxg6Hgbk3+E+41TWI19+AO1hz/84Va63JlU6I7xAIQv10/EIkpsZrBKbv6/1A29Q7FLx5qyY6LzotMHoZzmJIgCKgoIixlT3uUTWdqcI1WABdmyNHtoFBWXK3VTBj2XvIOGSlbDcPjndvhTVlYDubMCuoVgkDqRzLTYYD5hWWsgTQ7mGntiiBu5oG5NQX94VpjvHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ba7E/gF7kZPQXLIy7QPsD+OGn+ZZBhN5LN2LThd3So8=;
 b=smC3AuaIJciUd0/LqxscelabvHzqy0cri7hOA5owSkZihsgerDh+hG71asCu7ZjmsiFbc0XdG15IXuOpEbGEdaV53UfDCi6TBDn+bU81X2b2fIvNHbcnBEiOkuGgiBzuyZsVi7CXnvURD/g7pPkSj7CO8DXid2LZnwf6X0Jczqc=
Authentication-Results: canonical.com; dkim=none (message not signed)
 header.d=none;canonical.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3123.namprd10.prod.outlook.com
 (2603:10b6:408:c7::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4415.14; Fri, 13 Aug
 2021 13:30:04 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240%7]) with mapi id 15.20.4373.026; Fri, 13 Aug 2021
 13:30:04 +0000
Date: Fri, 13 Aug 2021 15:29:57 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: grub-devel <grub-devel@gnu.org>,
 "heinrich . schuchardt" <xypron.glpk@gmx.de>
Subject: Re: [PATCH 1/1] libgcrypt: avoid -Wsign-compare in rijndael do_setkey
Message-ID: <20210813132957.xukmcptjlulsyyxn@tomti.i.net-space.pl>
References: <20210813124745.267013-1-heinrich.schuchardt@canonical.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210813124745.267013-1-heinrich.schuchardt@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P191CA0042.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:7f::19) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P191CA0042.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:7f::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4415.13 via Frontend Transport; Fri, 13 Aug 2021 13:30:03 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 6a3ff97d-0acf-426b-0a00-08d95e5e7588
X-MS-TrafficTypeDiagnostic: BN8PR10MB3123:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB3123EA49D139ED9A8ED09402E3FA9@BN8PR10MB3123.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2887;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: fVxzWC3UeiDQobuulmRS8SD/ayxX7mYRMojcVs2tpiH906bCiKCdHTPqS78/NuwH8/FIfsjR0Ug/ekdfX9wEeQNlO+mBko9voN3NtS1nzfQmS4WMgruv65VkjoSr40khyNSvMMeLWB1uikrnMkkEJOR5/vzd47ML5iYx9yr1IxI0+67rvpHVn22s2KBmUBrE1MQVZuXav1HJuttgZ9B86q6xpNr6MLccFZTlemES48J12Xg1C1OsLLmPLGhdbGEwNwuwTN/RRB6lU7cN56byIq/gbvn2qDz+Aqedteey0W5EsHsyAJ20DQqgi8rcxbNkjAmIay4HkMr3P7D8U4/LToWr1OrbB6IPvy/5irHro5H+lGffZwvnO/x49H/nJPZdrnUO/a7Nxb6p0djlvvnjV8nlrlH030c/nCyB3i2XjeJJ2TKWFwUhF4+WLuyOOO8kXTPWQgCsd75nFioUZwZYUSDWG8XVepsFYCmOgGY3SuJ5qtZfilVxc8i84ixMBKDWOrS5GiamEYxFUr4gAbB51nvEEJ4Gdly3kmGfiw7GPQwfza28NgwDzFWFoG1sJpgsq55nKlgQH4RAcsOhb+4x6uz+2Pn8RmD1zfllYNOAZ6UWfbBBClRsk9HPi5x8UH0DGZqbMz25uVl1tEoq8pyqplYIWJokN+deCi6iwamAUsMGyLXLQC/NPgWHL/LM+7ZyJaCp/sFrZn2RlqIUM/Oh0w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(366004)(376002)(136003)(39860400002)(346002)(3716004)(6916009)(66946007)(6666004)(7696005)(44832011)(38100700002)(9686003)(83380400001)(186003)(38350700002)(8936002)(26005)(66476007)(478600001)(4326008)(6506007)(2906002)(316002)(54906003)(86362001)(1076003)(8676002)(55016002)(5660300002)(956004)(66556008)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2llVjM5V2VTOEIrTHQ5WGNscnFQZFVtbllXdDVxay9oK0hYNEk0bkl0dXpx?=
 =?utf-8?B?N3pQVmhVd1dQYU45azZKakVmU28wU01KdTczcXMycFlkSUVOL3g0SFk3OC9z?=
 =?utf-8?B?QWk3MVRXc2NNd0xPakZYTTdXSzNibmhrUFBOYmxveFBEVGZENDFIV25Hb1Zl?=
 =?utf-8?B?RmNvSWxTdXhsbVhqYzNsTzV3ZHh6cGkrMmo0OXliWXZ4cTZrSXgzU3ZEZlpD?=
 =?utf-8?B?c3BJekNIbE1VZ095ZUJUQW1QdUN5VWpiWmJFRmJIbmw4dVgwSzhERlpMdTVw?=
 =?utf-8?B?NHB6bTdpZWdESEdaTFpjQmNjWmVENnJ3U29FSWZqc2EzOWprczJteUM3ejhR?=
 =?utf-8?B?SUw1ODl4bEVEZUlIUUN3TkF5NlVuNElSQmMyODZlTy8zcjg0SXc1bENLVGll?=
 =?utf-8?B?bUpRQlc0OG92QzNaNExkbyt2dENNRWFTb291WHBkSjc2Z2lDSEx0L1VJVGFN?=
 =?utf-8?B?cGI5ZlFTV1pxMEFzb2RETGtQMDZLRFhtUytia2lJNHB5TWs0K1MzVDh5UmVD?=
 =?utf-8?B?dEtkL2NGQWx1Z0dra3FpbmVtVk9Sc3Z1aXh3N1R4MkZDWGsxWEZvbUNyZHlw?=
 =?utf-8?B?VUNUSHJOazkvTDhGQlRmZytrMkhoUGVXckFqUUxLWGU4ZSsxS3grL2VrN3JN?=
 =?utf-8?B?RVhtNVlDMDhmZ1NnMEc0OXFTNkduVXhPMytnWlMrbVpOZE1BTElqYkhtekNo?=
 =?utf-8?B?YW05eTRrUG9kWktTNVFiTnFpa0R5QnRNbTN3aEdxYitUVStHVmtuc0MzUWl6?=
 =?utf-8?B?d3BtZitkVk9qbkhxSUgxL25rODc2YTZ3QXQ4aytmbnFJb2RsdjBWRFl0M01l?=
 =?utf-8?B?dzRFMVFzc3E4NWhKV1F2OUlqYmV2TWQ2azVtTm50clN2VytCazFva3gvcHpu?=
 =?utf-8?B?VkltYk1QdDUrbnNBc0hrampkS28vRTNsK201Z3hsODNkMFh5NnJaTThHQlZa?=
 =?utf-8?B?WXg5RFBtODdMY1pwUytaOXlhMVpQWHV5eEJnVTdrVG1RUXZkc0NqaXJiRU10?=
 =?utf-8?B?YW5zbnhHSElxZ3BWN2xVbndJZnZmaTRQblhLeFJFZnd6cTVlQWRYdzM3QSsy?=
 =?utf-8?B?Zk9oYXhYY09BSmZlNW1KQ2M2clJrYVR4a0wvTXVSNDBsTEh1U3FtV0h5L2kv?=
 =?utf-8?B?Y1hJWkZLOWVNbUxGN1cyYy94VXZZYWUyZ09zWWFFcVpWMnVwOU1iaFN3dXlD?=
 =?utf-8?B?ekNmVWduZ1JtTFBJZGxnelY2NHptdFc0QUNlbTVqRjQydlBxWXo1eVpTeW1D?=
 =?utf-8?B?L3JUNERNdEcrR3FBREpWRVZpdTE1bmJ5Z3lJUHlDZzZjcUNTMjRqSlErejlr?=
 =?utf-8?B?aDhiWkp4WEhobWsyWCt5V1kraVRldjR2MDZPOExERUIyYTAvRHhSaW9JMzQx?=
 =?utf-8?B?WENId3VaNkEyYVNWSDdRVFdrL1I5MmJncjJFeDd0ZTdGVTkyN0pZd3Z5SkhR?=
 =?utf-8?B?VGJNTU1LOWJxVnBTSXNHV3R3M24rYVBzMDFjL0YycU9hTHovZ1BxdGhhRE90?=
 =?utf-8?B?ZlRZSFZRZm9LZGh5TUJ6VHVpMFdoSjBaVDA2Yi9YdlpuK21UbG5WNTNaeCsw?=
 =?utf-8?B?YWZ6VHFOTXQ0OGJYZi84S1BxQ0NBM0Q1K1drV2UxcGd0S3Q1MDljaC9TeTFC?=
 =?utf-8?B?RTJid2JYSDZ4NktOOE1tTVp2L3FxVVk5TW1pZ1BTbVh3S0YzT0VHK0o4RGlF?=
 =?utf-8?B?TTZLVFlxMWJOeG0yNUZERWJmOXFjMnNtYitmMTdvYXJWVjJMaEsydU5yQjlu?=
 =?utf-8?Q?oAJ9aQWRyhDXJkeB3LRyiINSDepOgZIwVk22OHl?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a3ff97d-0acf-426b-0a00-08d95e5e7588
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Aug 2021 13:30:04.2701 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nMJal0vltF6c1huvqvaSsMT9Eg5sjSqKoEpgUoQMXyqRx2HlUXtwDDnFLZM5VwI2/jae0llpIqQMWDDrV/O++w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3123
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10074
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0
 suspectscore=0 mlxscore=0 mlxlogscore=999 phishscore=0 spamscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2107140000 definitions=main-2108130081
X-Proofpoint-GUID: 7hwQsAODK-aTqmy4R7gGoZZgOWj-Yhfr
X-Proofpoint-ORIG-GUID: 7hwQsAODK-aTqmy4R7gGoZZgOWj-Yhfr
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Aug 2021 13:30:27 -0000

On Fri, Aug 13, 2021 at 02:47:45PM +0200, Heinrich Schuchardt wrote:
> Avoid a warning
>
> lib/libgcrypt-grub/cipher/rijndael.c:352:21: warning:
> comparison of integer expressions of different signedness:
> ‘int’ and ‘unsigned int’ [-Wsign-compare]
>   352 |       for (i = 0; i < keylen; i++)
>       |
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

One nit below. Otherwise: Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

> ---
>  grub-core/lib/libgcrypt/cipher/rijndael.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/lib/libgcrypt/cipher/rijndael.c b/grub-core/lib/libgcrypt/cipher/rijndael.c
> index 9d884c9d3..acb6ca66e 100644
> --- a/grub-core/lib/libgcrypt/cipher/rijndael.c
> +++ b/grub-core/lib/libgcrypt/cipher/rijndael.c
> @@ -181,7 +181,8 @@ do_setkey (RIJNDAEL_context *ctx, const byte *key, const unsigned keylen)
>    static int initialized = 0;
>    static const char *selftest_failed=0;
>    int rounds;
> -  int i,j, r, t, rconpointer = 0;
> +  unsigned i;

s/unsigned/unsigned int/

I will fix it before committing.

> +  int j, r, t, rconpointer = 0;
>    int KC;
>    union
>    {

Daniel

