Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maNeB-000864-4S
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 15:41:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56524)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1maNe9-00085V-Rv
 for grub-devel@gnu.org; Tue, 12 Oct 2021 15:41:09 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:33480)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1maNe6-0007Rj-Ab
 for grub-devel@gnu.org; Tue, 12 Oct 2021 15:41:09 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19CItZnC013010; 
 Tue, 12 Oct 2021 19:40:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=w9uKuWbYL5duY7ge7kS8/SnCcIXicZIh99YAu/vwd4E=;
 b=BnrvOMElRAe7mV+iHaPKx8ZDI/iaPSwPWiVSdAIGoGBN4eE4OHH2qr+1Ih7URrNWbZcR
 poMC8AO4YflVgCtsIA/r1CSv/cD9n97E+fWhpxRMDEL2NffRyflpp4yLm+m/I4iEzmS5
 xMCpbl1ImPqt4vkyhXgGXSoceNoHVvEXy79uaDdzRvMQ4j52AaU1R6XA/6M5JMqfpgp2
 qSsM1yY7t2vnvPhUbuTmwNKNiCkFyba9+kcc5kMU7uLWEdclxtPOf0QODwm26ccXEULF
 Jdhx5Ns/KNDVxRDKXFiX8cKRnGpVPqK6fNsdh+E3PjVbWk34aSEtv0RaJBBbVSp04brp yA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bmpwnavgj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Oct 2021 19:40:57 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19CJV8sD157770;
 Tue, 12 Oct 2021 19:40:56 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam08lp2177.outbound.protection.outlook.com [104.47.73.177])
 by userp3020.oracle.com with ESMTP id 3bkyvas38n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Oct 2021 19:40:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RUoIenCCJkO7DRzo6skhp6P1SyZapEPixjphujI7vKWLvS23ZwLPUtpcP8tQIPPgO4fA1aylLpWOzhFcayhYOjWVcQpAyR47XeWNRcegJl1bE7ewhQvhTtrWx4tREirMKtSBNbQZnpVSPQ3tBllIMxFyJ6uR3bvluH438SyRLqNqyvE+dRF7AeRIe6uQeR5WBfCJUDKhX25v2riM47cRROBp6VX6styUDJbDrUjx2ww31adfsOm0VKpU70zzSIB5yj9Zi5f5Qn8ewcWnqCGwREGeyXjDbjMicAEmqzo4bVoVs4k8FeF/GdePt+6kOpgGoF5JDZ4T+MXNQ1dyGL+oOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w9uKuWbYL5duY7ge7kS8/SnCcIXicZIh99YAu/vwd4E=;
 b=OU4++k0tyWEfQuT1Kwyr11PpN9o4joeA+sz8IxFN8sxzErb+nNLwPvIXXpalTBzmcY1Gvz2qXr+RNibET7/u7ekI8Tsd7fi56Wom6flPxIAZEfd6OqydADt6uKKXrJyaRkYGDOsXN5e+rFv7cY5WXtSwZmGZwinthCLvXTtF1t2uF9uKCq3v2p7CATVochfjKoYSCPOirJFlPBWLsxaS38HW6bHpt/2xzqsX/a1qSNjyzF6JM+4s/p/Oxjm5Zp+dMff2mnaOlC2eo2ADQS4nvqleD7pxBbRixfDGeaSuc64nczh0f20HsbCAb0m6duxtRoM0OwEKH7Mu0lND+gEmFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w9uKuWbYL5duY7ge7kS8/SnCcIXicZIh99YAu/vwd4E=;
 b=nGuOP/q7yVI9sqAsOkPJmdF6lnwuRsSuXx3qdO20UUwXVlgWOHlzx7gU+YMF/yEgVhYlrnZf4LaRluNz5teUWFMicq9Q6DalAb0ylpK6T4IDMo4151mFznVt0LqqkB7LhdQ2KL4KKGjE8KHI9xeDsiH3fBMrMzT/NPD7IjT3k6w=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MW4PR10MB5837.namprd10.prod.outlook.com (2603:10b6:303:18d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4608.14; Tue, 12 Oct
 2021 19:40:53 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4587.026; Tue, 12 Oct 2021
 19:40:53 +0000
Date: Tue, 12 Oct 2021 21:40:45 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/4] tests: Do not occlude subshell error codes
Message-ID: <20211012194045.amuqfv57rivuyrbq@tomti.i.net-space.pl>
References: <20211007203327.159098-1-development@efficientek.com>
 <20211007203327.159098-3-development@efficientek.com>
 <20211011142046.dgf4bh5mz3znanrk@tomti.i.net-space.pl>
 <20211011130617.5f0368db@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211011130617.5f0368db@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P192CA0104.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:209:8d::45) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P192CA0104.EURP192.PROD.OUTLOOK.COM (2603:10a6:209:8d::45) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4608.15 via Frontend Transport; Tue, 12 Oct 2021 19:40:51 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 34484996-5121-4f07-af2e-08d98db83390
X-MS-TrafficTypeDiagnostic: MW4PR10MB5837:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MW4PR10MB583704709692B88BF208E282E3B69@MW4PR10MB5837.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: q+qYzNIlUxaf9Egrx+7pWWuiBInf1PL9tXbugH2VxfZtizhDv9FjwUm3bQG37Rq6/eOttCOqNoPxWT+8VOEK2or4mu37pJ8PbcGKESYXKkWHHLu3t0cfi38qDzYYI24DI1i8fcl6giqWNyupFENKiDL/00IvD2xj3JNYOgagxzGD5FZsHQrfJunjB/ZX0srVox/mK/uRilKnyzAAnlbAtookKZE2SrEWGtaWliiR+lvQ7mpUPk6lTWc97mEdErLGplpli9V9veyxAKah3wDjCc+EQsO9Kfy9Kq884xtU6UzJ7BEWtWeYNJDftrUsGjUZizQUUIUEj2D7QbYo1eUrnluyfkPXRGY1n7acJ+16aVU3JURWOSW5Ysz16CIxeFOsUSZEJ/8P/Z4eAvtSslTtDfzUp3j8YBmKADkRJ2mTnzqdzzoOVqtJlFJNGw4H+RdWpNHn30YUSwmcLkNg8ZhPIJvIpIjspwKZ1k9+7A5tMMBPuV/7FQZbRkD+XmppmtmyXAhp+C27wR/SbS9+fAgXaGGgQdWgXZXv4NIrwi0Qu5zhTKT/WbONSB9aOFflhQp++OFeTTeBCJoHHhGet/oz0q41OtJNlnMr+FAOswYW9AGx45Mx+e2TBJhRMgd80d6qVujtISKTrX9pZHI10TTZmeQQxKU3ds4zGPTrNr8DttBcfllD38TVS3HTz156KEeNqMEAMokHsvku1q6ScOOyfA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(38100700002)(186003)(8936002)(38350700002)(956004)(55016002)(6916009)(26005)(6666004)(6506007)(86362001)(508600001)(316002)(66556008)(66946007)(5660300002)(7696005)(52116002)(66476007)(2906002)(83380400001)(8676002)(44832011)(4326008)(1076003)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?En6M+1lzZNtgCWcl4uLA2zxAB7LXnlWwuRCuZZQUiRJ8yMJt1xjvFU5g4xzb?=
 =?us-ascii?Q?qv7fVu7+bN/ORpVSsP06pOo4bl+jr4r2xb5cfnjouLY6AFwfK/2uN4/d1nOz?=
 =?us-ascii?Q?xoAOioedb8Moy1O4PkAmo8FFM7R9u9UGxR1MnAVrnLAt4wKqhfF1ZTV36t2W?=
 =?us-ascii?Q?7lGtFv17lDE9t8N+5mmMdN+sNiAX9TzklDv18fWepvlC0ESJnPcqTQeRpsje?=
 =?us-ascii?Q?F+8lc0FFGPOGxt70iG2Uchv4kbltMz5QUi57Yy2lHeoSafbq25ceb4NNUZfd?=
 =?us-ascii?Q?hEk2HNiecVmwtKypV4uysBsQlFVxHYkmg2YB/2FE2Cs5NiqHUSBeSTOhiqtF?=
 =?us-ascii?Q?EffMhQwJLACYTtINK25OV1HrRRNKhcLWDAiPVrzBqB/2euRPr13l9NjWrrJe?=
 =?us-ascii?Q?8J1sawrPNEOS/Z3CGsa2eUll2MNRZUYXK5OnkZ8XO9CDi8KmtdXf1x8VECq7?=
 =?us-ascii?Q?VA5j/Ivs7KGztva1uL/V8V+XxvDz2je4dYPnIci3iFJqmlM7mXtt+TqEGcEf?=
 =?us-ascii?Q?mdQtdhZaqIAsevu70vRjk2ncHWpfTVsvkvsmT25ku1KsPh6wUhpSKrFLtrGV?=
 =?us-ascii?Q?VpgHFB9Vs5CMTEJMOy+IATbqhDNv9a8GIB1mDRHOggVOCP8zlu//uzCqQIXU?=
 =?us-ascii?Q?HpX/LP8+ThU43sRPiOEgRYWj2IqG9/d1LyrL+HGIDIko+UCn7JDxexn2+qbL?=
 =?us-ascii?Q?Uk1jveGVj8SJfKZKJgeJlg2NtutXmbJJ6D5xyfXBY1jl6LM7AVOd1Sh2uGJl?=
 =?us-ascii?Q?fxdmFzX6Jj6geSTBzEHW2inkjHAvSKdbouWA1BjXYKH5V+TDwixf+WvF2/Rn?=
 =?us-ascii?Q?9soH3vtfK/rreflQWYvzrQ7f3rB3BWb+6PZ2YBMXHSDL890lD+EEJsV62Ycc?=
 =?us-ascii?Q?xvhKCR7qyAzQRZygfOyFI1Z5ahL/4CI/ftu9rFTbZUmX7uyQ6GgE8F3E0Pi+?=
 =?us-ascii?Q?kLhWPO0C+mjOtSpeJHwEgHjWfVVi/HqR2Dx/EtXPvB1h/HBO8FVEBor6M788?=
 =?us-ascii?Q?5fK6h58nW2FrGouZU8+/bFduorSZea22jPlqfiYgwNwjrpxs/DLkvsqCgXIZ?=
 =?us-ascii?Q?Lh2cS0kWZllfPQedMs3sCtcoBWISah67vsTi0yw3HQKzcCc5TTrYBXavpreA?=
 =?us-ascii?Q?TvoBx3Tv73+9SfqSjRwwj6fWFER+RwSjH2iB4qixKIyK4c3+eCYX9K7JE8LL?=
 =?us-ascii?Q?BdFLT8FDwFTkXjjTdaCVj1ABIQNqknoKTYoSSwd3KzL3AIDi2K3Lu7WCIrzU?=
 =?us-ascii?Q?FM1vrVLZzWrKNc8Q1Py13LR3DaXO/3mfecia6w6TD67IUKZh9GcbbjKEDSd+?=
 =?us-ascii?Q?A0IsSa+0IHsU2x8Y1IcEleZ4?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34484996-5121-4f07-af2e-08d98db83390
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Oct 2021 19:40:52.9997 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Am5wQbiBHrjth4KqNiDNRWaFTJBWDBRselDxvM4ANQTCUCzxhghVhiojlnheOB1ZCOeDydekxLRcj0Bpk6kh8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB5837
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10135
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 adultscore=0 bulkscore=0 mlxscore=0 spamscore=0 mlxlogscore=999
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2109230001 definitions=main-2110120104
X-Proofpoint-GUID: ikO8v-A1ygnBeI-Mu5qXGfpMRNNQOIdj
X-Proofpoint-ORIG-GUID: ikO8v-A1ygnBeI-Mu5qXGfpMRNNQOIdj
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, MSGID_FROM_MTA_HEADER=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 12 Oct 2021 19:41:10 -0000

On Mon, Oct 11, 2021 at 01:06:17PM -0500, Glenn Washburn wrote:
> On Mon, 11 Oct 2021 16:20:46 +0200
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > On Thu, Oct 07, 2021 at 03:33:25PM -0500, Glenn Washburn wrote:
> > > When a subshell's output is used as input to a "simple command", its return

I think you should move "(usually the test command)" from below here
and/or add definition of "simple command".

> > > code is not checked. These subshells contain an execution of the grub-shell
> > > script which does the work of the actual test. If grub-shell returns an
>
> This "grub-shell" should be "subshell"
>
> > > error code, the test should fail. So refactor to not have the subshell which
> > > contains grub-shell be direct input into a simple command (usually the test
>
> This "grub-shell" is correct, as far as I can tell.
>
> > > command). Mostly this is accomplished by having the output first go to a
> > > shell variable, and then using the shell variable in the simple command.
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > >  tests/ahci_test.in          | 7 ++++++-
> > >  tests/cdboot_test.in        | 3 ++-
> > >  tests/core_compress_test.in | 6 ++++--
> > >  tests/ehci_test.in          | 7 ++++++-
> > >  tests/fddboot_test.in       | 3 ++-
> > >  tests/gzcompress_test.in    | 3 ++-
> > >  tests/hddboot_test.in       | 3 ++-
> > >  tests/lzocompress_test.in   | 3 ++-
> > >  tests/netboot_test.in       | 3 ++-
> > >  tests/ohci_test.in          | 7 ++++++-
> > >  tests/pata_test.in          | 3 ++-
> > >  tests/uhci_test.in          | 7 ++++++-
> > >  tests/xzcompress_test.in    | 3 ++-
> > >  13 files changed, 44 insertions(+), 14 deletions(-)
> > >
> > > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > > index 9b1d85df4..1e4e3e443 100644
> > > --- a/tests/ahci_test.in
> > > +++ b/tests/ahci_test.in
> > > @@ -41,7 +41,12 @@ echo "hello" > "$outfile"
> > >
> > >  tar cf "$imgfile" "$outfile"
> > >
> > > -if [ "$(echo "nativedisk; source '(ahci0)/$outfile';" | "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none -device ahci,id=ahci -device ide-hd,drive=disk,bus=ahci.0 " | tail -n 1)" != "Hello World" ]; then
> > > +v=$(echo "nativedisk; source '(ahci0)/$outfile';" |
> > > +    "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none
> > > +				-device ahci,id=ahci
> > > +				-device ide-hd,drive=disk,bus=ahci.0" |
> > > +    tail -n 1)
> >
> > The first change partially contradicts what you said in the commit
> > message. I had to take a look at the patch #3 to understand why you did
> > not drop "tail -n 1". I think the commit message should be clarified in
> > a such way which does not require referring to another patch to
> > understand this one.
>
> Yep, mix up. Please see correction above to see if it removes the
> contradiction you're seeing. The intent was not to refer to a further
> patch.

I think it improves situation a bit. If you could think how to reword
this commit message in general that (probably) would be better.

> > > +if [ "$v" != "Hello World" ]; then
> > >     rm "$imgfile"
> > >     rm "$outfile"
> > >     exit 1
> > > diff --git a/tests/cdboot_test.in b/tests/cdboot_test.in
> > > index 75acdfedb..7229f79fb 100644
> > > --- a/tests/cdboot_test.in
> > > +++ b/tests/cdboot_test.in
> > > @@ -34,6 +34,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
> > >  	exit 0;;
> > >  esac
> > >
> > > -if [ "$(echo hello | "${grubshell}" --boot=cd)" != "Hello World" ]; then
> > > +v=`echo hello | "${grubshell}" --boot=cd`
> >
> > I would prefer if you are more consistent and use "$(...)" instead of "`...`".
> > The former looks more common in these scripts.
>
> Yep, I agree and prefer in general the former style. Not sure, why I
> changed style there. I see its done in a few places. Want me to just
> resend this patch or the whole series?

I think it would be easier for me if you could merge v3 with v2 patch
series and repost as one batch.

Daniel

