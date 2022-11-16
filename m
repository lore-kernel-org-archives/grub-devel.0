Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ovMSw-0005Wl-R1
	for mharc-grub-devel@gnu.org; Wed, 16 Nov 2022 12:44:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ovMSu-0005VK-Q4
 for grub-devel@gnu.org; Wed, 16 Nov 2022 12:44:48 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ovMSs-0000Ip-IN
 for grub-devel@gnu.org; Wed, 16 Nov 2022 12:44:48 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AGH3qH9024216; Wed, 16 Nov 2022 17:44:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=TA0Wciho6nk77czm6Jbfq8sSs75eMyux7YhBTrmEzVI=;
 b=vOnfNAv8Xz9l1UqscOLslcZRsc08aEGZX4jFPFk2fXThUdrZHrEFTSM9pGEbiqpIrv8J
 EMcNOiv8Wvdc/32TZf0weVSfR5w/ZP2lf15pbD8pYDKXweOaiJNgA1/jhr3JdM40yb0b
 XcX3wvVCVQn15plLLvhPyeT25WSJhW/PGnheKfmNmuzJhWyItXhvhWgWp/GEXGaG+3YH
 3QtcCClnUXJmMAA0yjGZS6fjWeu30phN+tjkYHJG2aXmt8GrknSUHEGGsruEOHwI9Cnz
 3kRI+QbTRQ0/lTdvThCPQLzaaaFJ/VOj8olrRbGJsj3vkClGuv5GomHoixnxc5P8CMj1 0A== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3n160md-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Nov 2022 17:44:24 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AGGhsPt009469; Wed, 16 Nov 2022 17:44:23 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2170.outbound.protection.outlook.com [104.47.55.170])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1x7smxh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Nov 2022 17:44:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=UWOeRAFHizsmqN705lqAXXk0oyPFE5yjUr7I9Rl1gxhGoYj7ct0ezsdhy/nXSuqbhb9EQCfOCuKf5NyCttl8O0HbInWJK3JPs4umkKhBTl3mTJd46AN9USe5+8lueLK4+DzmhFlYiO8QtuEvaxRrQ4IClUBTc0p+av9mi2Mm3BcG38OmgILAUxx72bk1khQRyL75TIOZ0ggVv2N+84mgHFYIlANAFOoo8122azMf2/DwS1payZXri+kWVY8vo6grJmx0qcKJFzAJpZvvP0S3r1Bm6E73xSo1PZ9qvkaNtMeCIq/QSfe7o48MgDD1qbOnnehZ+iPqVKaO7p60vEvncg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TA0Wciho6nk77czm6Jbfq8sSs75eMyux7YhBTrmEzVI=;
 b=NyAWdRFNvx47m1uHhUJWy6VuMuEUVhFLHZoVdHYwG1ckq0eJLgVewdjD88SnSWWwqUuHJDkBEO4yJBS3ESX2uvFnTRfkfdQiPc4P70zhXgHSBOtSXT7whGZXwvR1s1LBVhinp7n+o9zIXs6QRjz16+deperpRkwpIXSGCyDHPfrV4kxT7fbEWDOzIEpy5vFRel6aoarWlFCxYlHN0IC06QthTxI8k5hJfSEFpfWFxoeUgiaYJs1ljlH/qcH3zwCUtXomPtvTJGOahr6x6xPUte5gTMn2M0VeyFzv+M9DkwLTixA0fbVcJnZtyt3Vq+wLbHU+anTM+u2lA7TB2jQcpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TA0Wciho6nk77czm6Jbfq8sSs75eMyux7YhBTrmEzVI=;
 b=Bmu2yAvqZYkXTsj/1qtAglfL+urddVH/t3dYRIT1/yOEt2UbyzCmcW8rGtyrqT7LREwThUUgxw9DQR3S7XwQ29NcvsHMR942qBH55Xydb9dWG9G7lXRW+/bq0dCfZlp9WT1UWZONvDzSTNvo/9331jMIP1hNvIR8zGfaPlt55HY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by DS7PR10MB4942.namprd10.prod.outlook.com (2603:10b6:5:3ab::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.19; Wed, 16 Nov
 2022 17:44:20 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Wed, 16 Nov 2022
 17:44:20 +0000
Date: Wed, 16 Nov 2022 18:44:10 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: 93sam@debian.org, alec.r.brown@oracle.com, alexander.burmashev@oracle.com, 
 andrew.cooper3@citrix.com, chris.coulson@canonical.com,
 darren.kenny@oracle.com, dja@axtens.net, eric.snowberg@oracle.com,
 ilya.okomin@oracle.com, jag.raman@oracle.com,
 jan.setjeeilers@oracle.com, jaredz@redhat.com, john.haxby@oracle.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com,
 konrad.wilk@oracle.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, meissner@suse.de, mlewando@redhat.com,
 narayav1@uci.edu, nardini@google.com, nicholasbishop@google.com,
 phcoder@gmail.com, pjanda@redhat.com, pjones@redhat.com,
 rharwood@redhat.com, robert.truxal@microsoft.com,
 ross.philipson@oracle.com, roxabee@google.com, sudhakar@linux.ibm.com,
 zhangboyang.id@gmail.com
Subject: Re: [SECURITY PATCH 00/13] Multiple GRUB2 vulnerabilities - 2022/11/15
Message-ID: <Y3UhaktqjBKfdDQA@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
X-ClientProxiedBy: BE0P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:14::14) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|DS7PR10MB4942:EE_
X-MS-Office365-Filtering-Correlation-Id: 36e002f1-e552-491c-0889-08dac7fa30c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: DdGAMNNY5lLBYL0Jce9bUsTy9T6XlopjY+Xp1FParuxC8Dey1aPDE36ODkGma7vzZair6ArmdSXbLlBpVw34Uf1NZYuI+vSyPoaUfUGXASKGFj4gueZcLGyqKDCurUP3yVD5LCh2Apgs4EwhfveHvuBVu/H18YbKoLe+rBmCQYW7pIuKerfpbssgCqzBvAQt7RwXlgVzwL6P7i+KytSsXF9LNVJ2MDnx9UNBa1slvLcTUofSpaViKehdrpnxajniNgU6Y9DuzrY0m2ActzofpgDR6EQaT0iTVI4m1S4raYgCoKdX86WAbaxjlSs5cEwGXjyjqDVNowtXK6rifX/AmbG45yGYfuCjZcd1AcfaeFiWRxX0/D/UBdxxx+HeqX2ee9oo/wMYDpEm1hz90xFljrUD8Au2vLn/JmecTSZzbKoK6Sl92uQbrtnuLpj72eCOX82HC0jbzRiMQuKECy8putN105VcP7NVJVzVBUfo6N9VWkLAl7hWgwl9mJF1U1VNuLLBgvkzjA4QpIBUrqqGQ5bRm/QbSz8VRtZes9M49K5yZ+/0cxC8ZYZ+v0mS/bGRBcKum0C2lmefpletLpLgxfVU06y04YbHyhXB5YFIAKYYG0nCWUXQN0K2xl0wOPtLSYKWSY+daG6kLU2Eu37nd99rzDX4iG5GXs61Lt6IGnqpC85zMj6BifQ7UvFO8p3ELag16QT1VvitAA47KM16+w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(376002)(396003)(366004)(136003)(346002)(39860400002)(451199015)(41300700001)(9686003)(6512007)(8676002)(66476007)(4326008)(66556008)(66946007)(8936002)(15650500001)(7416002)(2906002)(86362001)(6486002)(5660300002)(44832011)(316002)(6916009)(26005)(186003)(6666004)(83380400001)(6506007)(478600001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qoM9tmcWx0ABmdteyFTvzA/qqPlEjSjtW46j5ubANpfsfsUzIcDEe7FJG84h?=
 =?us-ascii?Q?LbOdQbTWtIraXTFcxjjSir5XvbL9idSd+e1OM5fytZO6OXqRETG6Znx+zBBs?=
 =?us-ascii?Q?eDrTCXMjOoyIgZq2XPaLw4ku/Gcj9Peb/FTOsjbFhb3ATeXESft/+BCT/4/i?=
 =?us-ascii?Q?y9nk/VAmT/kU7iHCBid0Zh+5vMJ1p4mDZt1CWNsJS13dvU1k24WQkbBSHxYA?=
 =?us-ascii?Q?KMExi74xyEENfhWvx7riNNUL3pcwVk7p42GkHKS5ltEp8XDuLl67UWOm/7Hm?=
 =?us-ascii?Q?OQHwu8pgIl8Ggy86S3tqqFICve0BVNPGUZQTzlGUTEEe5fS4YvrzICTOpRN1?=
 =?us-ascii?Q?Ybl3w7we7bem9zXjCfIqi3SZANDw5cBncdX/Cmi7qskVyzk9UObSNSFPZvWu?=
 =?us-ascii?Q?wLGbLe4G/qrdd4LfrvxmP8piG9RA9uHOkJ5l6Uz9ALeZzKBJUEWA+DRZEk4b?=
 =?us-ascii?Q?gaR87B+g+4gy1wxxmz04eZnBkkoyK7AA6O9Dcx7nkvMlhnNz0vAW1xjKQzBg?=
 =?us-ascii?Q?5Qj8LhwTQvNwikYY/uh52Q7pqdNJjhP2Sy8iWS+SAL08CyRC+v+4zPgXtyd1?=
 =?us-ascii?Q?PqCdqqYFGvnVQwmGSkWUut6dE6sFXsNUSlqNjPj3OdkmT2LajQ/BzHcDseUg?=
 =?us-ascii?Q?oUd3UTLk/vwd9swOSMmy90nX1SIed9Vqs4KkZEc1tx49g/c/3Bj5ass1TS40?=
 =?us-ascii?Q?sY0FGV81XAE17mVaY6o7C9DAM/+vT+M+uh8o2e9Uai+bjsRKvMsPv0yVWaO4?=
 =?us-ascii?Q?CfqqTps1vA5gv8PzYP/W0bw1zqHxpdhPoEf3PL6awEUW1SB6pD9dCDXKSlrP?=
 =?us-ascii?Q?qSzVyweVW0wWlyVEwtX915mK8DbYtZuo904jJOurulHSc6+pHd0f43omGkUi?=
 =?us-ascii?Q?cZLIbEQmugMSJyWoOn23LX20wEVMeaGusk4JNspjN6c0qAQeHHndB77jVMvT?=
 =?us-ascii?Q?yJc2q06n9xbnbzENx/MQAjbiGETVIKExMzT21CHntQy3O2a6no5tGPSr9Kjm?=
 =?us-ascii?Q?ZnDMbf1zPNX07b68QJvzs97iTitNN9d+UR/K4MTgg/S3Y5GxvsJHBimKgI1p?=
 =?us-ascii?Q?LOGdUn6R42983q2FDAaxjEpmCkAety/AStJrlaIgsHxIepsqczAVIkkypCLd?=
 =?us-ascii?Q?SaNy2sdE6aMkME3gm+a08PoGrkq2yp//MtZF/1xzr0VJh7iLBuxB5nDzKdzi?=
 =?us-ascii?Q?JN4XsfpW6kBXI6lArg+ARq4nLRmyXXyp7EJt74PtR949k9ZxJdW/vJ8/jp9V?=
 =?us-ascii?Q?ln43QSsMYfWnpbxlxwiP7u6JWKk3dP+Hyjy6ausYgxmCk7GeDOiCfu9OtjQz?=
 =?us-ascii?Q?3cRmEgQo1MkkSUWXTXu/p+yUhZAX2oJ0saRhRmoSRMxqreb2T0anAU5MnROh?=
 =?us-ascii?Q?1rDdsnl4P6y7BP1v9s7iUWk3ei00w8kdk2OpHG85XTnAmmZwrKNqXdo1fP+4?=
 =?us-ascii?Q?xN0NqAKltMJp3cX0EIUsUexUpZE4z3ceZ6ajCyl/tx+RP1o1xVf5YNTg8bBK?=
 =?us-ascii?Q?/E9Czu0lXuSwYD1H5V2NPaqiUXPRtlOGqVPVbOyyMrozIPmjgA4fOz9zjngf?=
 =?us-ascii?Q?8HYwp1ZF0xzvf1ESS6ybv/F+sxllROF/89Y+w01A?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?tPsFZsCFH/lpCYxCoNdQUOysjqoYMLtVksFG8njtxy9Q9NCvOJwnGz6Dy8/5?=
 =?us-ascii?Q?uokzpmJkZbTgHS2C+I7KpkRpceaP4jUm+2NHiBQ9qvHr1IqrliJqE9nWoJ19?=
 =?us-ascii?Q?LdAxjH1AnpTqa1BbVB2CENzOiD0qaPRn+MuckB8hNjhQ+2wCdNASmRKZBbEV?=
 =?us-ascii?Q?WoPod11RgfntWPvw7UfW+hOTMOQfN08x1SKnGpJ5kSiYWikS26qPhjQhed5+?=
 =?us-ascii?Q?RXwhisZo0rKP1oCJJiEA8vdWsNw8ovON0JVz5now57BZHQwYsNTozTbQ4C5Q?=
 =?us-ascii?Q?mIEcvR8OBte9mbi69/CsimDxfB59IgsIXBz9ojgxOcZaZi/5iKtT+G5QBUqB?=
 =?us-ascii?Q?qCWgQNBaJ7ILEH2/PX9Y0dLluJ8Dwp7vs1RIirxsPGiGbF/ezDy6GKcQ4Exy?=
 =?us-ascii?Q?KBLPSYUpay29XBTGuR0xTxx9hy3k5QGiJxJZXGoJrOOSZEl/5lrdekgLZTnV?=
 =?us-ascii?Q?Nt3Rd49CDXiXZ+kO1EW4fXWn7zNEFsaowC0eh9aruGp2rPtgvH0zJQt/wsss?=
 =?us-ascii?Q?jxE1ngMbyWsDFi7r4hBrB5X3pkMqjjSjUyGGqPV52TFZZR5Z61F6N/MQGuMu?=
 =?us-ascii?Q?adSUHI7rYaWis11U9gsWIOpSbH+VAMt+SpFZKQuWFJDw5AVkkZMy0eb4SLBa?=
 =?us-ascii?Q?aVUjKiG6pGNLxERpZVF0s1fY4Bj96+4xKGgDrEUv1jpW6/cW2lHWiSVC7Jhl?=
 =?us-ascii?Q?t5S0iSiVp+hN9RRVvvcQipcCo8G5dTC6NDBafXLAMXqucz7q/ENg3Wa8Av0U?=
 =?us-ascii?Q?vv+UKqDtzCSc9CWBgd3bNwGMVYOshUfTDf4Nj1keVuSbHuAwJ+7hFAGy2eE8?=
 =?us-ascii?Q?bBubw0pEYfae2vhl5A1PZhW4M5QZrCRDqJhZ6K3SACwuW/URA54ClMwKtkoQ?=
 =?us-ascii?Q?LXKtrjMsDuJfYn2HcwdG0I3kx/gTCTBVghPkfahuDk8b3Ce6maQYdKtrHxYZ?=
 =?us-ascii?Q?PGC7HGllYYY9kGRMeA0ngBYwPUji+oliDhOgwrxBDrFumxy/H2iWfyyZOTkX?=
 =?us-ascii?Q?u/3HFcjZ8CAGCmtAufLRuaQB1oAf3kOh25DOM10rOnCcAFirGAwzFtWHMMpl?=
 =?us-ascii?Q?ZgSwvpadqQa5jg0HXSIHNy6syEJsuIq0kqWv9fgyR2CRJ8LHckV7oQQemLYw?=
 =?us-ascii?Q?//P6I99pD7P9gEqprFWr46XUErjpK88yGlU4dOP3t1qGjIyjzXNEiyA3sDA8?=
 =?us-ascii?Q?f5oB1SgzhdGU+b0sefX5kCAqLI1330PYBvCkG3IDQqW/ekdOdaIC8ocJbZVP?=
 =?us-ascii?Q?SOLZ2NMwXXo3YyflQM5AxsiNuxzuqoJkg7i41p/qHgMFIZeR331wi4JrZ/97?=
 =?us-ascii?Q?e1TCuZqJLlybC65BP8RjFJECrFX2J/9zQl3oGhFQYqbxrycC7/8F1GjbwL31?=
 =?us-ascii?Q?psZEVyM=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36e002f1-e552-491c-0889-08dac7fa30c5
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Nov 2022 17:44:20.3142 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zrE7lW8PS8d5E+00LuKndnMYzxnGRVb/T/4Kqnj+WQ+4wXHV9JyOOWzHPUtq3hSPZKP8VOw7mGDSdp/7Hx/mSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB4942
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-16_03,2022-11-16_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 phishscore=0
 spamscore=0 mlxlogscore=999 suspectscore=0 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211160122
X-Proofpoint-GUID: RbPoG9mQpX7xbNFgjr5cxmAkSGe-vOUo
X-Proofpoint-ORIG-GUID: RbPoG9mQpX7xbNFgjr5cxmAkSGe-vOUo
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 16 Nov 2022 17:44:49 -0000

On Tue, Nov 15, 2022 at 07:00:20PM +0100, Daniel Kiper wrote:
> Hi all,
>
> This patch set contains a bundle of fixes for various security flaws discovered
> in the GRUB2 font code during last few months. The most severe ones, i.e. potentially
> exploitable, have CVEs assigned and are listed at the end of this email.
>
> Details of exactly what needs updating will be provided by the respective
> distros and vendors when updates become available. Here [1] we are listing at
> least some links to the messaging known at the time of this posting.
>
> Full mitigation against all CVEs will require updated shim with latest SBAT
> (Secure Boot Advanced Targeting) [2] data provided by distros and vendors.
> This time UEFI revocation list (dbx) will not be used and revocation of broken
> artifacts will be done with SBAT only. For information on how to apply the
> latest SBAT revocations, please see mokutil(1). Vendor shims may explicitly
> permit known older boot artifacts to boot.
>
> Updated GRUB2, shim and other boot artifacts from all the affected vendors will
> be made available when the embargo lifts or some time thereafter.
>
> I am posting all the GRUB2 upstream patches which fix all security bugs found
> and reported up until now. Major Linux distros carry or will carry soon one
> form or another of these patches. Now all the GRUB2 upstream patches are in
> the GRUB2 git repository [3] too.
>
> I would like to thank, in alphabetical order, the following people who were working
> really hard on the GRUB, shim and other things related to these issues:
>   - Alexander Burmashev (Oracle),
>   - Chris Coulson (Canonical),
>   - D. Jared Dominguez (Red Hat),
>   - Daniel Axtens,
>   - Eric Snowberg (Oracle),
>   - Ilya Okomin (Oracle),
>   - Jan Setje-Eilers (Oracle),
>   - Julian Andres Klode (Canonical),
>   - Marco A Benatto (Red Hat),
>   - Marta Lewandowska (Red Hat),
>   - Peter Jones (Red Hat),
>   - Robbie Harwood (Red Hat),
>   - Steve McIntyre (Debian),
>   - Zhang Boyang.

I was told Petr Janda (Red Hat) should be added to this list. Sorry
about that. This was not intentional omission.

Daniel

