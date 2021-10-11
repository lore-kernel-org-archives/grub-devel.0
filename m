Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mZwQ1-0001Vx-06
	for mharc-grub-devel@gnu.org; Mon, 11 Oct 2021 10:36:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46280)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwPy-0001TS-Jz
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:36:42 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:9732)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwPv-0001SH-Rt
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:36:41 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19BET7mO012831; 
 Mon, 11 Oct 2021 14:36:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=LX/3aF9fV3X0M060Y3/2TnvxC6xnj9PFZtHAgnr/RfA=;
 b=WBh0WztIvyZU9zfYDMTOQiWgc7J6IrC+o7Wx4l9vPAPXedr3Rozr/B15fbJUVfvgt+fT
 mdwcNFEBo8FEfHVRIJeQj+ekfyzA/fR4bYx0lnvDDVWsKiHay8Vy9o346tyh3f39TiSF
 9B142FVBHdSS7F+E8JCZi7PoIkw7R+sxQoEdQWbE74zulUNfFPM1eC3mcRyPu+Hlht2T
 7xEmPHIx3r7gjwHp+GFv66OjkGn3prH3hJxVyrn+6ZoPXjKwujK0BbYbTFJ2G6bcUZc/
 od1xS5JEk5HXqUBBgFbQf0mMWiHTJiFhQ8vCOlcjYZwFFP41UXkBEyTAJYBinpyOEKsd uQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bmq2vg1hb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:36:38 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19BEEewu013622;
 Mon, 11 Oct 2021 14:20:55 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2100.outbound.protection.outlook.com [104.47.55.100])
 by aserp3020.oracle.com with ESMTP id 3bmadwajqf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:20:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AaolsQPPyy+5ktzj5gyY/NOacKhzjEI8btY4Ybk7wkbJyO8RmF6UMLIz2WdHfA0kxvqWaG/Tztww1r8ytKV0Cu79Slwfzn6jiboBCElpmSuZeC1lfdJV/trfVOJvPMzlSAOTiUAspGPf0fSKW9mSVE/SPJ16zs2zrabNC50SrIhyFU8tN1hrwnYse5aEWsibV7AOHGo3YiM3Gq2zccKcoX0YJW3f1MqStxVhpg26nsEkYsDXX6V7y4HXcOfd4tKiQCVe2V8mo+hBAY6aiTDuEVNyVMMLz+/70z4GgReXegPaO31EEKmPsf0UllJqoqqqaP/4+U1qm9kmbJXh3QAynA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LX/3aF9fV3X0M060Y3/2TnvxC6xnj9PFZtHAgnr/RfA=;
 b=cMbmXMxfarDX5PYEQ2Y1DSNwezrIrunqO132nTiwX5uZQ8sKZbexXWSxFZyIe8DV9RUj5SU16cc2/4NQ8wtwgJvcwIaGR1q+63SdUaOnyUhpBryn2OJgU7MEmfmiubBY7ltX+RM7PJEypYIz12BRT1eNpuKz2kyGiKN/hYmQGlMrxs3Xo1n2ypwE0C//4d7iQGgMzzgNS6PHjbrzzVUQA3CwOUQXha/vM1rPt25V/RZVJ6YkP15F2AkSY+mAOG4edillEKdiWnHP17uwljUz8KCGi3FnNsvVxhAjySGTS3MmGXg0NR2fGB05Q9WbpDb5GnfkxhTNVDyJbETwpH4w1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LX/3aF9fV3X0M060Y3/2TnvxC6xnj9PFZtHAgnr/RfA=;
 b=aJzJiFh9qH7LcSJHBta3aMGhv+SEUv4KlRTslqc0t0eP9TZ1yXZ0x0AKwhOIiqUJtfK6tEEdwKpM1186lI7/3DBUzTqea0dFCuipxlk7722dgtXkdhAlRtVOg8RqmUK4BDzWrTjeyxb/ENsJBr56XmQ+kkbJVrixYF50r0ko35c=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by CO1PR10MB4548.namprd10.prod.outlook.com (2603:10b6:303:97::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.20; Mon, 11 Oct
 2021 14:20:53 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4587.026; Mon, 11 Oct 2021
 14:20:53 +0000
Date: Mon, 11 Oct 2021 16:20:46 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/4] tests: Do not occlude subshell error codes
Message-ID: <20211011142046.dgf4bh5mz3znanrk@tomti.i.net-space.pl>
References: <20211007203327.159098-1-development@efficientek.com>
 <20211007203327.159098-3-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211007203327.159098-3-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: FR0P281CA0010.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:15::15) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 FR0P281CA0010.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:15::15) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4608.4 via Frontend Transport; Mon, 11 Oct 2021 14:20:52 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3a01cff9-9fc6-4630-08ab-08d98cc2553e
X-MS-TrafficTypeDiagnostic: CO1PR10MB4548:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CO1PR10MB4548C08F8357850321138199E3B59@CO1PR10MB4548.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: fjEnNe48+75jSTK0pefuAHrd7pLwPAXx8lALxjyIlcoO19U09laQU66dH7YafM5zVqt66JMhzk+w6CDpBywxM7HB1P3YUGi/CUz/OUqUFSn+U6bu5K2BSRWI+ZqhS5GnOads1fNUq1NsgVZPDsDfv5LADx75Dt+ROTnKnulCtipEoLRSfYu634ZG5wlhIiHG1WRKhlsghM636CXdmp45+FXBVgMhkrY2VBV0x8VFvby1svrAYT70MauukY+fFBCN5saN06DxPzFdrWAMpniEgZ8Peiuo80vkicuwpkc2eZbaDVAm/HEYP61Dpsxa8f4djLiIgb9Wv9wB2jIZakl0ZWTCAfwwAcFkwsQ5QZgHDl4L7crF2FjTTDBdC5TmvaLclGvs186dpgSx4hKVLhCkc74Ckurz0TX7tHnSpvoHKN5dpmjlFtamQA5etNp1XBSezBmJy2hLwLw3/Wny0p5WRdp8JlR2Hvvwh2+ruh7TrpzZJ6rdT6v6JzT/r/krDwNAHCfj6DZtPgtQzZei32ad/Xk4ryqnUHqTHAsWK9smc6/+DwnZJv9tzkiZEVkR0bYyNnz1lQ3QLL/UtXtkk63+J32tboX41s0txDnstzXHH85+x+Vy9QMP4CMAWJlx66pn/sWDjPte+Z+y3A2gaRKlUVj78eupuRQDnLv1NZzJ1Uyjc6o/iWMY+xS9U4R9E+ortcMjpAsj2rvd1A3OwYRmcA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(2906002)(38350700002)(38100700002)(44832011)(6916009)(5660300002)(316002)(8936002)(83380400001)(508600001)(86362001)(7696005)(52116002)(4326008)(186003)(8676002)(6506007)(26005)(6666004)(55016002)(9686003)(66946007)(1076003)(66556008)(956004)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4cjPnh0OkOvFNBDhn7usDni2mubqhcoGOYTiF0I/I6A2LHnxYmbifRmLMPY5?=
 =?us-ascii?Q?UGGL5x9d5kbkdyTJ75DS9jOuDJ3jbFexFAFjabdnlsIWzd4rHkbLYiK748ZY?=
 =?us-ascii?Q?rs+jUD7emr4f0COdVf+F0i29PGhhuyGNdWEBWWDOcbkmM1302Ib0b0lPTfMk?=
 =?us-ascii?Q?OYsd/YY59gsb41OiJuSleeWQQ5aMF8OkwZlS7YwE7u8IOB+1BpUSCYkMWzvk?=
 =?us-ascii?Q?mhQ0WOJWI596ZPtCxwcdYze1SmzIU7KGk4ihKFqFrKrP87XU1+/xQ9kcPMEf?=
 =?us-ascii?Q?st/kSj8drVQZkrXlsFwqQ3CS4Vxk5tcb3jk8CN/WjdY5mmLLFBQGAYsaOX8C?=
 =?us-ascii?Q?2lZClY7TzJfAypqlqR4uJM7VVyBdKMWclLIeN1EYU+MeAYgTChQWBAZFdcGG?=
 =?us-ascii?Q?khE0hAr5DxtyA7K7BG7IXJEGU2g/hS4Wc1+5RRWffoJSd08Xd3JAhKl1Sm7M?=
 =?us-ascii?Q?p6d6vvm2+uL4vNwCk+CByk9Og1WAFxECex49vMAcmXDMi7I+6pJFLI8hWFDI?=
 =?us-ascii?Q?NgE5Gjdk8sIMJprxT6foSj9aAhYYV42byPxO41H/7XzrVRr2393Cj6Fhc2sG?=
 =?us-ascii?Q?Vp0JQyemHOq3wwrcYJdrxlphsODTWVwn9kjajc9iDEfgrVea5CaHSNzW1UCa?=
 =?us-ascii?Q?aw15XzROrsCOlSjsGwQQLApvo1NnTQ367RXk+rTLmI6SaR2gQK2xI4PWu1Or?=
 =?us-ascii?Q?lZLl1ab7+5GZGdxiMoJTgJ4tlG7693q6raaLm8f+dl7WM97PW9L/aEF7bW2B?=
 =?us-ascii?Q?KMqs2fztqEpQmMVqJpJNzjFP14KQaQuQRchCIy8uULAIKp5sAaJY5HKPACD6?=
 =?us-ascii?Q?roW5bWmgKnAexZY9TRS4Y+Vrfub2XTl+Ur1PLW68tu52ieRjgeR+cavcdauo?=
 =?us-ascii?Q?4Vn6IpOeCtMTWEgn/33KhemK7vh9reLJnObMaIYM1cd5NopyAgZbDJap8Sve?=
 =?us-ascii?Q?qNJYi5PphA+5G3Fxpa3mhvJLtS/p8qVluJ4ZhRN9FELn6Z3vFq32DbcrPUwz?=
 =?us-ascii?Q?k/rt02aYBTuTKBS/SKaTzGNIv2Uwqmn3fbOdEYFEbhfvw6XYIAe+9wHZAIcy?=
 =?us-ascii?Q?CR0VBoN3aG84Mx1PI8EgY2Pf1Byq3yTkpwyBIf3i4By9DUpqW6IDb2o5x9Om?=
 =?us-ascii?Q?QD7YelXzQNURFZFVmFf/zYF9TY0JAADyemQJmvlM2lmEu0HsqpjnJo9SLuOW?=
 =?us-ascii?Q?Y4i+NWYZMEbUQ5Q74QqkFKeNnwW2S3ifoKnfLscsRjPueJTolMth8DQYcN/s?=
 =?us-ascii?Q?U7q14cHejxD0sSKFpCLV1Ff2Xhet1C0CJBgAZjgnpa7mO6lMwfvfbUyQo3HA?=
 =?us-ascii?Q?fwQTwqWG4hDUj/bMj+oCV9oH?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a01cff9-9fc6-4630-08ab-08d98cc2553e
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Oct 2021 14:20:53.2364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BqCIz6GH1XZyRN15FWZ/1eJpHQKQ6iKZU1Zb+m2BwJzKecEr9vAcKfn5wN/VKz4PT4U1rotGHPTxoEYPm+F8+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4548
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10133
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 suspectscore=0 mlxlogscore=999 bulkscore=0 mlxscore=0 malwarescore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2109230001 definitions=main-2110110084
X-Proofpoint-GUID: As8E0p7KvEbAANkeFerob9CwGavZXmpi
X-Proofpoint-ORIG-GUID: As8E0p7KvEbAANkeFerob9CwGavZXmpi
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Mon, 11 Oct 2021 14:36:43 -0000

On Thu, Oct 07, 2021 at 03:33:25PM -0500, Glenn Washburn wrote:
> When a subshell's output is used as input to a "simple command", its return
> code is not checked. These subshells contain an execution of the grub-shell
> script which does the work of the actual test. If grub-shell returns an
> error code, the test should fail. So refactor to not have the subshell which
> contains grub-shell be direct input into a simple command (usually the test
> command). Mostly this is accomplished by having the output first go to a
> shell variable, and then using the shell variable in the simple command.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  tests/ahci_test.in          | 7 ++++++-
>  tests/cdboot_test.in        | 3 ++-
>  tests/core_compress_test.in | 6 ++++--
>  tests/ehci_test.in          | 7 ++++++-
>  tests/fddboot_test.in       | 3 ++-
>  tests/gzcompress_test.in    | 3 ++-
>  tests/hddboot_test.in       | 3 ++-
>  tests/lzocompress_test.in   | 3 ++-
>  tests/netboot_test.in       | 3 ++-
>  tests/ohci_test.in          | 7 ++++++-
>  tests/pata_test.in          | 3 ++-
>  tests/uhci_test.in          | 7 ++++++-
>  tests/xzcompress_test.in    | 3 ++-
>  13 files changed, 44 insertions(+), 14 deletions(-)
>
> diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> index 9b1d85df4..1e4e3e443 100644
> --- a/tests/ahci_test.in
> +++ b/tests/ahci_test.in
> @@ -41,7 +41,12 @@ echo "hello" > "$outfile"
>
>  tar cf "$imgfile" "$outfile"
>
> -if [ "$(echo "nativedisk; source '(ahci0)/$outfile';" | "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none -device ahci,id=ahci -device ide-hd,drive=disk,bus=ahci.0 " | tail -n 1)" != "Hello World" ]; then
> +v=$(echo "nativedisk; source '(ahci0)/$outfile';" |
> +    "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none
> +				-device ahci,id=ahci
> +				-device ide-hd,drive=disk,bus=ahci.0" |
> +    tail -n 1)

The first change partially contradicts what you said in the commit
message. I had to take a look at the patch #3 to understand why you did
not drop "tail -n 1". I think the commit message should be clarified in
a such way which does not require referring to another patch to
understand this one.

> +if [ "$v" != "Hello World" ]; then
>     rm "$imgfile"
>     rm "$outfile"
>     exit 1
> diff --git a/tests/cdboot_test.in b/tests/cdboot_test.in
> index 75acdfedb..7229f79fb 100644
> --- a/tests/cdboot_test.in
> +++ b/tests/cdboot_test.in
> @@ -34,6 +34,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>  	exit 0;;
>  esac
>
> -if [ "$(echo hello | "${grubshell}" --boot=cd)" != "Hello World" ]; then
> +v=`echo hello | "${grubshell}" --boot=cd`

I would prefer if you are more consistent and use "$(...)" instead of "`...`".
The former looks more common in these scripts.

Daniel

