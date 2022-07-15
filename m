Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oCSjx-0007JO-DH
	for mharc-grub-devel@gnu.org; Fri, 15 Jul 2022 17:20:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1oCSjo-0007Ig-FZ
 for grub-devel@gnu.org; Fri, 15 Jul 2022 17:20:40 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:42690)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1oCSjj-00065v-Ic
 for grub-devel@gnu.org; Fri, 15 Jul 2022 17:20:39 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 26FKYMQ5025309
 for <grub-devel@gnu.org>; Fri, 15 Jul 2022 21:20:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=UiEu0eL5fCpp2ttxcHRijc7Vh39HO6/QEzmvHfW+vek=;
 b=pss9G/2nJJhxsd74izTcPRotNuAu7tPFA1qgAI3ntNRDA9ApqoDqkWKkm7uKp+BJxUaH
 L5p8ncBF/I7j40wqTVgTy4q1Ah6biHqZdrZUqRIJ2o1vGZNx5pKxTmVxlKpA6gvm+h9F
 UY7yd/SHrO2nGJpNQkr+zfvUCyNxV6wDjzTnva4RkteD+ilsGQ32wx2EBfv9Q0RUEc3+
 DeKOvLCjR89qaGo1yGiESL8gDsYh6hmQIKxfRfZfZlMcmnLr8UBTTQHbHevgo2Fucv8J
 KhGJFy0iRxH3vYB1HktEuscuea9j8KqVEAxVvUD6KoR8YkUtKIJUyfnxHSoykZcU3+fJ yw== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3h71rg8u04-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 15 Jul 2022 21:20:26 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 26FL9jRI031955
 for <grub-devel@gnu.org>; Fri, 15 Jul 2022 21:20:25 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2044.outbound.protection.outlook.com [104.47.66.44])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3h7047sjfw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 15 Jul 2022 21:20:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ddkZ4CQaAxEokucQqdC9Z6VpEOmAtNwDYwRHWjnxp3gPphLiLbZAzf3f4PlH/krTGBPz3f2j07VRm4rY4c9VYMyOE+Acyio1fF8ms/Aa9b5NDCAfez+oa1BXR1X0OiYCOPgy1mHzryqI/dcka0UBuu2hbJT09+FCmFlYua/YhVKbx1fvXw7IMJXn6SiS//Xo+UO6doOUctxHULfQaLzbOHHw/jgf+PdxAGPpdSJ6PvaQfub2iIdrepLaKEeQCQeZe7zvKdiRyR6bh5UeR/H/PnAyCuMUWMHIcVBdUMp9ZnLsKLYc9dEffh25F2EEyqTr8aRBk7QBjhtfWZOqt9vn5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UiEu0eL5fCpp2ttxcHRijc7Vh39HO6/QEzmvHfW+vek=;
 b=mHtysRNQpw0VWt363jxR4RUSmauZsucHHPosV8WFgQtKfTrMvl5DMogWKI85u3sQ/5dlTOX/DskGm0yo/PsG2990nR4MDY/J7diUGDeTiqNquxXVQoQgSYxX1skAaZtxOTXRcUgzC8W4WJISEf2YvBLpU2a1wIoBGL+wW7OQ0jXmL81VqBV5A9gBnIG2U+dScpm5dhI4lZVv6JeYTK1elPpIfZ54qmHx0LKRX6mdm00Sahm+3PW06KPU9zSiAXguaDlMn5jRMmv6ep1tvwDMtQ9DuH9KKRsZXPRstDVszC2nQDnrPy7tlEDE7/+XYp3WMyBlrVi64d1VPB5IZhs5HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UiEu0eL5fCpp2ttxcHRijc7Vh39HO6/QEzmvHfW+vek=;
 b=0RkkXqjPg/Uk2qKAbf00n9/xjdlSOzjo3/cBEFd0QWObTRIM9KYtPt31+jP5QJYdkVbGwFh33dtgB3PxWlpuOPVU2cxjOBNkgGupaLXCFHoFn1bRbg46Jl3plYNrTaCGQdYrrLaWzoG6rZ2XTT+IvJyQa1W3Qxm453KgAtC/ECA=
Received: from IA1PR10MB5969.namprd10.prod.outlook.com (2603:10b6:208:3ef::8)
 by SA1PR10MB5509.namprd10.prod.outlook.com (2603:10b6:806:1f5::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5438.15; Fri, 15 Jul
 2022 21:20:22 +0000
Received: from IA1PR10MB5969.namprd10.prod.outlook.com
 ([fe80::5972:7000:8142:6dc0]) by IA1PR10MB5969.namprd10.prod.outlook.com
 ([fe80::5972:7000:8142:6dc0%5]) with mapi id 15.20.5438.019; Fri, 15 Jul 2022
 21:20:22 +0000
Date: Fri, 15 Jul 2022 17:21:21 -0400
From: Alec Brown <alec.r.brown@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: Ross Philipson <ross.philipson@oracle.com>, grub-devel@gnu.org,
 daniel.kiper@oracle.com, jag.raman@oracle.com
Subject: Re: [PATCH] Initialize local relocator subchunk struct to all zeros
Message-ID: <YtHaUWgQnxuuYeDk@alec-orcl>
References: <1657806088-4908-1-git-send-email-ross.philipson@oracle.com>
 <m2a69bzrn7.fsf@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <m2a69bzrn7.fsf@oracle.com>
X-ClientProxiedBy: DS7PR06CA0015.namprd06.prod.outlook.com
 (2603:10b6:8:2a::26) To IA1PR10MB5969.namprd10.prod.outlook.com
 (2603:10b6:208:3ef::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 11c4db0b-a542-4486-c491-08da66a7d3aa
X-MS-TrafficTypeDiagnostic: SA1PR10MB5509:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 9UjojeUfmWaxF5BgFom2nrjw93zTMqExTog3MvJjcqB4q23gsOWfXY13wGORZXhxb4ptLjq2sq2w0pFQbDiksn+zgHwPJujKYAt7mE2ZDENkLtc+fm6wd4wCYiuYytoytCg3U8XcORQtss2aZWaEP+fJ4stZUn2ckU41bOuWioGLt6UxEHBrlIVUn4j2TG4dFgtY55RC7Qe6qvOB9m9BeR/51VrMFoBxo5tlLTsNDvfVjyLhGZYqrwj9Qo1/og8x2SzQ/5oQUL97Y46EEec2Sqkg0FQ/omp8vOEo+9OfJ/Yxmroi0lbB12ft0SFlJQYcM5gkLEEquxC/KFJrtQMC7pKhSWonoT+4af385x82BvHfOuc+QznrQLdmkWPWY5x/7JHCqoMnMTMCw04GLYRWtZqmm7240b6RKFRUSRcCB2qxBeE+C6Fa9mKKS6MNPp5apJ1OzknBMJ4rJ/hs0T07ZJsNscZ1TmXSuYxh12aZ2blJiAnNZD4mnYef6W1MjyCdXcBzPYdeX0hW2+TMClPB7iS3EBxqqtlVrizPKeYSN2F/NEEL2nw+hpfQSUxlxDz+9LxwNxPS5sw21ix1OkrNoRbAebm+QMAaJii45eUekWoJxYquvNeVoDuyUXdyS4zpxqhs42SC4oIo/z1DgB8GsbKw+TeM5waQ0rzHSNsfvbyw9/ABgI+zHoSNRj07YJFgjgvenSURE1PP9lyrjKnBU71VeTB9bkA/yZg+m8E6CdAYCFKLXHq+3fngiaEhcKiB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR10MB5969.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(7916004)(39860400002)(136003)(396003)(376002)(346002)(366004)(8936002)(5660300002)(4326008)(8676002)(66476007)(33716001)(66556008)(6862004)(66946007)(38100700002)(2906002)(86362001)(6486002)(478600001)(6506007)(316002)(6636002)(186003)(107886003)(83380400001)(41300700001)(26005)(6512007)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tSsbmzYY8O+h8evZz+HFge6yOiSX+REIdVqZwK088o1DHQJ7y0jL58Yd6ODV?=
 =?us-ascii?Q?JTAvmRzLeUnZBh0rTW8xFwDZg3vGjTcA0rj8VrWoeEoZqJUbX17qzcoprdzD?=
 =?us-ascii?Q?FmU6MWbtx0Hn/YZXMWFPDmC/fQY4XKnUB9gb8duTqnOWGnljrZEIL11KbjiP?=
 =?us-ascii?Q?G0o/dt2ghTRFf8g97f+8y94jP4/lQzCHirv7PYZY4VyXg0Gih38gQ+Vdqxof?=
 =?us-ascii?Q?uGRv0JpjPd3sePpFXpxbjfzif2olMX+n64P7cP4n8TXNeup0Am3X/0QRwnHg?=
 =?us-ascii?Q?ZZbYOUkKxpTKd/pKK7wMnh6S30PdqpXMeC63kw8BM8M8KgbzSjdt3rYZPnqT?=
 =?us-ascii?Q?EpIx6dioIJcD5iimKiqxtftaSXm1ElTXAH0pKYvuOohf+EHnM0ox0cyXbD9j?=
 =?us-ascii?Q?i/Veh/EzlFStGj1F0Hzs/Tano6avdHz0pQ2v2CLyrn9JemcAloub2fIyeLRa?=
 =?us-ascii?Q?Pp1jDWFb/U6zP+3S5EuA7rbzeNLIIZTkNTJ3VMpRZd0hShfbdZ9x2b2te+00?=
 =?us-ascii?Q?G/EG0qQ0H0/0f50BC6+HqKNkfqYEWI2FwOMGcepSZIJSobxrs7V6Zn8t/rBP?=
 =?us-ascii?Q?q30XT0+JL0j7lZ0XqIUlSkBAP5M/IfTSj+h2lA7ceIb0mOOnkYDL+JNAmxFa?=
 =?us-ascii?Q?KRAXqMPfRxikU/5PNNasYF+IzwuWLM66Id60qJuU1mkhBFI439JQH3Enf/OA?=
 =?us-ascii?Q?XFbG7cUzDoFx6QsevuwriWzGB6wO/mUGJOn+x3i7blg26KVo0zCvFlxZL1/D?=
 =?us-ascii?Q?cCYZNMrWcexqnLC1yeN4SvIrQ21q0PL0h5M+YISlBShcoXhCzxhMn1ayyxG4?=
 =?us-ascii?Q?+AJVdKNcmTmtkJ8YWS/KfNcBKu2ShAUL3oAiqWMdPvgC6cBLuzeCmT9we05F?=
 =?us-ascii?Q?WyPObNIGZ0EurQXDAydlyeiIPS+N1+plgMDY3Oh5TGkCNspmaPSMhSBE9pF0?=
 =?us-ascii?Q?sOp5KkRznNhGWqFwHJ6czJTToYRZV73eu33KILUyURCUhm3J9wc+l5ZkbJye?=
 =?us-ascii?Q?IhO5EY/QrkGopRmmDwu6cyDaRSLhNzkis+KO5k0GluoOZvSd+UcEXm5JbNxX?=
 =?us-ascii?Q?eFMhWNGtEHr+juSqEUrsmKl/6rCFz73jKIqRv9AE+QQrYqq4IooR7NR4NB7v?=
 =?us-ascii?Q?fAL/eZb+fwNr9tlMq2Iz1WsDWmpQuTlWZGG1B0s5tBRSbG/1EI/hLO0bqDwc?=
 =?us-ascii?Q?+pXix3HcRpUvvytpdYsSjLdSMl0DtGaM9RQbLU4balQX/FKQayVVUXt6Cw1P?=
 =?us-ascii?Q?DpWVR5ZmDWlWnZKT/RT9dEApZ0hFhZSPn63CDK+s9DWV3wqjDsXMik6jsjqe?=
 =?us-ascii?Q?gzDstlSNHoUP0DCiAiWjlJleerHZw3bgCnJ4Nf3WCbJwW7Au6D2e1nVD1EeP?=
 =?us-ascii?Q?pKcGbHkbAcZ/0W6WSvLtRWhGEoMfQfbPC97bxs51+u7ZJ069B8wHlwpP6ih5?=
 =?us-ascii?Q?5qr+54dDrlOQ+ODV/iGZxmv2oaFfYxD8i3IQL+Y/E9LZUMplDMBHWoysVvso?=
 =?us-ascii?Q?qGc65ytrkBSNE6BnY+TCBS3vLXjtKbeN70f2C1WM3GicxrQE5SV0cPBNBpb7?=
 =?us-ascii?Q?H/McaZi+UB4Y7H3sRCYNeDiAKvR+QcuutIoS60HH?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11c4db0b-a542-4486-c491-08da66a7d3aa
X-MS-Exchange-CrossTenant-AuthSource: IA1PR10MB5969.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Jul 2022 21:20:22.6226 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZAPu2n4dDFxyjQGPoEU5tYvsQN9+Hl2Wtxt82apEDP+FhMQVgB0pm1e7XUJbF5Y+hccWARSQZP41bg5D5kbBqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB5509
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-07-15_13:2022-07-14,
 2022-07-15 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 suspectscore=0 mlxlogscore=999 mlxscore=0 spamscore=0 malwarescore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2206140000 definitions=main-2207150094
X-Proofpoint-GUID: OgtSkHdE8fye45qxVmOQnE-JaPLvvkOi
X-Proofpoint-ORIG-GUID: OgtSkHdE8fye45qxVmOQnE-JaPLvvkOi
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Fri, 15 Jul 2022 21:20:40 -0000

On Thu, Jul 14, 2022 at 03:38:04PM +0100, Darren Kenny wrote:
> Hi Ross,
> 
> This looks good to me.
> 
> On Thursday, 2022-07-14 at 09:41:28 -04, Ross Philipson wrote:
> > The way the code is written the tofree variable would never be
> > passed to the free_subchunk() function uninitialized. Coverity
> > cannot determine this and flags the situation as "Using uninitialized
> > value...". The fix is just to initialize the local struct.
> >
> > Fixes: CID 314016
> >
> > Signed-off-by: Ross Philipson <ross.philipson@oracle.com>
> 
> Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

I ran this through a private Coverity scan which marked the bug as eliminated
and didn't have any issues running it on a VM.

Tested-by: Alec Brown <alec.r.brown@oracle.com>

Alec Brown

> 
> Thanks,
> 
> Darren.
> 
> > ---
> >  grub-core/lib/relocator.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
> > index 68ef128..bfcc70d 100644
> > --- a/grub-core/lib/relocator.c
> > +++ b/grub-core/lib/relocator.c
> > @@ -989,7 +989,7 @@ malloc_in_range (struct grub_relocator *rel,
> >  	if (j != 0 && events[j - 1].pos != events[j].pos)
> >  	  {
> >  	    grub_addr_t alloc_start, alloc_end;
> > -	    struct grub_relocator_subchunk tofree;
> > +	    struct grub_relocator_subchunk tofree = {0};
> >  	    struct grub_relocator_subchunk *curschu = &tofree;
> >  	    if (!oom)
> >  	      curschu = &res->subchunks[cural];
> > -- 
> > 1.8.3.1

