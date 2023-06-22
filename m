Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCRY8-0000AA-Qn
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 17:09:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qCRY4-00005q-5w
 for grub-devel@gnu.org; Thu, 22 Jun 2023 17:09:00 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qCRY2-0001FJ-1e
 for grub-devel@gnu.org; Thu, 22 Jun 2023 17:08:59 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35MJo6aR021617; Thu, 22 Jun 2023 21:08:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=sD+7hkTcjsbO2ILFZuevL1hJNPXGWgmCy5YcHKlqGho=;
 b=HfyKIj9QUTRevQwYkAO1YhCIK4ycAWkoNZiZj3QyDlgW6/yDVY2nS3CmgryTLAdimyG+
 vAsZJjt3dpNh/H48FCGBYZ3ZQjqGV3Z42RYZLmFdKKJRCXb0IpFFvCK6Q1+xNT8LTZQK
 BstUqjZhGAz+g1MAyOmOBKaaQI7Svmsu37IwFUj65m2BLjIVeZl9Ko3oVwDzF1cCszE9
 lI/5rpT968uy43hw/KntWjRdpbEbEGhZXsSP9AbQZ29bDB813CTTNY236L9hoiFNmd5y
 EIq22Y4H1zlHfHBfskwkgJTJLHox68Hfy/4KHX3F2ZRCNW8cPqlwltDRD/ydwDSDBzs2 JQ== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r93m3tw2c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 22 Jun 2023 21:08:53 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35MKVksm008401; Thu, 22 Jun 2023 21:08:52 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2107.outbound.protection.outlook.com [104.47.70.107])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3r9398dgct-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 22 Jun 2023 21:08:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Fem0var+Onl5FVuwGH5Up45J9id0Y8ZA34xf+KD3ZdfgNvuw0qJBcexDSfkIjZo6hakru9QbdD2W0zuRauPOcP6hSDK9ap4DCS57Q/u4cvTN3DAIH5TR67sCgTcBduezokFZD0WuunF+Rx5m+C/ii17oZCkeri6gMuX6ye8v5uuP4xzCvxr4IYfTlP23tDD6tinzF1jXGephwuIRUsoWy9qB2J2llnHdahv7QDXz9xVtxjs8rRtGAlKp1RQTlsYeDAV7iuA2vk2jFTvPDJnagpXwLSl0XbfH4oMQa5nkFIQevRR7arlke4JRf1+Mb4Z1nTqvdJInCKDOz3ZjnB5dbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sD+7hkTcjsbO2ILFZuevL1hJNPXGWgmCy5YcHKlqGho=;
 b=e4mw/P7ABfpfVpCNppDJh0dYafVNNdwCniufagk5MTQC95YN74kgRGHcvP8xmnJAb8pcClM6o4xxRQyW3TBmxnXxiEvZ7XX3gm2zov+ZWcqbjR15S58I8du6jbOAGKpqZ0AUqhDJUpBmsfTwGTEdnvL5drzeGPQ4v9Au0K7znM1geD0FBeNlB1nQvCrAMEvkqNj0V71JKq/loNH0IaHq6tiRSUs2J38sPop+EjdQx3KKQwZr6WIxv64n6j1aB1e7M7HKdRXo5e2f+a/WEMyiacfOG1kI6zGIE1KCPeYmnweibSB89VH/JRxmH8JXQzUwSrgltsPTxFX3RrvEqqQcIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sD+7hkTcjsbO2ILFZuevL1hJNPXGWgmCy5YcHKlqGho=;
 b=paQ5nE9xn4dzTVzg/A9M5ZuXR/RwkGEHoSkbEgH11hs19X/5z3hw0sljGXbfIHwuLAPnza9mAT9cMEv0w9iHm8yh8u+8d0OZbFahNymDwvUtcyqA4tuGlitqWHQm+Qm6Ngs86nmPTXsOWKaBi7JNcpTcOQq/XgFRWN6l0zs7tIY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA2PR10MB4588.namprd10.prod.outlook.com (2603:10b6:806:f8::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6521.24; Thu, 22 Jun
 2023 21:08:27 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6521.026; Thu, 22 Jun 2023
 21:08:21 +0000
Date: Thu, 22 Jun 2023 23:08:14 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH] bootstrap: Fix patching warnings
Message-ID: <ZJS4PuFYk78yrtsk@tomti.i.net-space.pl>
References: <20230615144709.13102-1-daniel.kiper@oracle.com>
 <ZJSBmUGWf49tHa+2@alec-orcl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ZJSBmUGWf49tHa+2@alec-orcl>
X-ClientProxiedBy: BE1P281CA0228.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8c::7) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SA2PR10MB4588:EE_
X-MS-Office365-Filtering-Correlation-Id: 88d77a01-eb79-4bf9-33d4-08db7364cf2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EaByI+QWxVylKwUKXMxtQpgGFtjMMpjNc9+Dip26PayKI9K6zGYVA13rwEf336t/aNhEwAa6zcQaN1DlkibbrnrkmpbCv51P1u9yPBmW3ZVwhdKYVT/YobqZVRBVW2ak0QRjHKPQ0w5gMN5avUZieTkgd/22HJ+dQdNeD1HwaKb6+ZRp2F7Nf/4uG1scf3DjVIKmtux5xdCFd4eeN9SXiPgzeV7FGyFkMUORe8glmuk22AWJCzvtyAausMHCragwrTfUeh851sZcxt6Lovw53JfyRmqG+YpIvs+nZ3TkroaqAPS2XsuxgpLTrLSAj0iKJ7QSFRGNnodEuv9NMJ47432WbOhdDFfxcpxef2hBGA8HLMcfMdRlrYmfsrpTHh+WEeA11VxZ9x1c16VuYbDPWNa+OQKePTcu1u5GEZ30LFm/+oWfkNJkEezZ8I+KBnHvTu72jrI1aRfwJbimvfKYuMQoSQ+yqPZRKSZgwq+xdmpNbEgPOASjt05WHu5I4NeLNxbmE5bYrQEp6hkYVYZHsyGlBKsy8FD1g+k3Guic+JA2OlSOqFxJcS7PbgPbW5sk
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(396003)(136003)(366004)(39860400002)(376002)(346002)(451199021)(6862004)(4744005)(478600001)(2906002)(38100700002)(5660300002)(6486002)(6666004)(66946007)(66556008)(66476007)(4326008)(6636002)(316002)(86362001)(41300700001)(44832011)(8936002)(8676002)(6506007)(9686003)(6512007)(186003)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RtE7wTe6yuI3+xBuFZd7IyDD6zocDqsZ8P7E3ZxGUz0/uMY78DW6Voa1h9K4?=
 =?us-ascii?Q?pP12F47rzqG5nB+IGZ543Ge1JNChMBrLq8evQax8hik1jq0MR9tAryZoVYbe?=
 =?us-ascii?Q?UUXCj/iGTLQ22dGUOWFsVB7BAXz6UUi+6Lfif3N+4u2HY51RPbI666+SdA5R?=
 =?us-ascii?Q?kXneAcPewsQ4AW3EQZTJAH4XiSDxElCIamvixy1e0SXMFkrV8b8ykt4NiwQM?=
 =?us-ascii?Q?HDV8/+w2B96mnuGJHhSdS+l1UEHocU03FNk34gXaFR1MKOaVnqcIYb/GGvYy?=
 =?us-ascii?Q?LcoED6Nen7GruSz/AqHVWjlL2ayzNYycRFQJW1i9Dd7emuTPcBHiyaUz5bAf?=
 =?us-ascii?Q?1Qqmj+xXKFlixcbNxxvfGXMGLKfzEFaaH+b/qz2rDsp7+30jq42QmEF4jcyu?=
 =?us-ascii?Q?ETNBw5LEiujVK6j9RSP/6FawwLFW0UQ5hubvQ2ZuxiEasb5t2rIHC/071/It?=
 =?us-ascii?Q?K/o0vLCYzvbay0xgo9wans1DhOPAWQD/zjL/Cqnn0jTxegSfoTHMUFVbF4Co?=
 =?us-ascii?Q?Wu7H0HHhfq1ZIZpzdGfLt25cPE7jtTWsmSrlMleJKbqW3VKJYihuPTtlwHmb?=
 =?us-ascii?Q?VZVCfa4d+x8SrpKtdJO2moJtQoImOuofB/tzI4wpkEo3DL0w5IzRo9PqH23X?=
 =?us-ascii?Q?0QL3rM9OT+MTlkZSK7CSwsZPyPsNYDrSjuy0MZBKql73BcBIFgFe5sSddREo?=
 =?us-ascii?Q?tJGStcGmvFn5//kJW1PhnIudU1xDT61XDiLYFgmu5VFaqkxrPmmXXiJriXGm?=
 =?us-ascii?Q?VnY232/c4wqIS0YMXi5q0iPVBD+P4cIBdSTGle2IywuJO7fAH0x4iIKVp3cu?=
 =?us-ascii?Q?ertSUDH+aSzJckHeOJ9O5nACZcbsOjyxYhuY409/mPIRcXgDu98KGT6rPpeK?=
 =?us-ascii?Q?vaDOppMyZkcODLZY3zDzoHcuLiuSPIMePAKcjxXfE2PeVENLDE9nXo6B08TT?=
 =?us-ascii?Q?tspakXgYq/m9bPbnjWZFIbHqZP23mmx8J4B3Ywb7RByaVA/GmT2V0nZ5LqwQ?=
 =?us-ascii?Q?inhFFVqu1/0ID+Ri8tSXI62mt7WhDOoY6kodZU6cXynvybvsBpFHjyusJKnu?=
 =?us-ascii?Q?A73G51It18MTI/gV183hHsFgYBM9x5b9pZXM67zKMfQoITTdKDB04HTuUIi0?=
 =?us-ascii?Q?ndr8630KsXJVj+Dy//bxif6A4PLEQT3vpAGDo+Xb7fhqcjBmx/V/E/bboY41?=
 =?us-ascii?Q?D1iEtC5e4rmac7XOC/+JaGnEjwJ5C9mEkymt+1SyqbU4ONVT+1rX9lUuSvUr?=
 =?us-ascii?Q?9J37cCQNaBRRoKbd8HwtayI8CvXF5zkKmCMBUUNuen3HSSTOGEAmVsKFxOV/?=
 =?us-ascii?Q?57HQMKXjKsYqk4vCtdtq3WTrl6pey2pNIXYrhTfvkzXwz20CtKY8DBcvdIF0?=
 =?us-ascii?Q?2yz/vV5bUtRSavnUAVxAt+P1ZOQJkuYo10Ji4MQ7vBj+VnobFJoc6pAp68tw?=
 =?us-ascii?Q?YnFIV8Ad6yK+NsbNAl4bFmFcT4B7tv8Fhv7wCp686mtDYjQd95s2IEZW9Ura?=
 =?us-ascii?Q?imPnO8LjO6MbEG6jFR0rHl3ne6oSPE22nUNNXIfKJ3zp7kJt2HjX8SzRfKf7?=
 =?us-ascii?Q?TzAQkZ3mYFmS0DcfoiVjIyCK/y1pQWSYDVfRAkjn?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: YQ9mWH6y62BauF83NJU3MSM92QnvfoMQ/7/LSUdMkH3L/UB8NPtJWfLztgFokXm1NAVuoYyehU7/8hhmUPAiZGIPUrj/sYbkArtwBI00wPnMdJtDzCn9Y0TnmhVa+pOiFJuclmFT1lNDn3NYdaVrmzYzm53/L1iO9LCWjZeldy5MAr1hBqMFCiei6/b+vmqP7RDNALhRVWY2yAdWGe+8I/eX55JrNNf8HF4jCKIRHhVhUEdjo3gLbgvyBODLVjvsAvifGvUEt1dgFDv7ODaHNyfVCmkw1KaKFjxLvj24SlgWu7tm6mNMqmd+SFMnTuUd7QdQ6hiMqBNu/leXFcx112R1PIG+O7OwoSnLlyEnf+bLELopxh4ZlcZWYBjfl+Cp2AyvmtIvhFJFRwvRQ5ydYHgWzBzTUbuXMClGK4/h+50Wy57anJLPPnCSJ13FEktsz+Gm9UswcsA50AGad/PkKBlIK1kQKS53g7Tm5Cknp+NH0OvqzL4045Q2/ZtZS22NKLSYRWVgazwetoUeV3xzbmqhFIg+wkyOuEJX2kWp3+wJrnh6QjlJ5dwlzlUK6cH00zRaPOluiwa0Wa4oUITnmlbgEnt+MiNoGdwH/K8OTfupPiX0B4iOAEB+ihWNIEG38zGTaT2TLbp6tE36h9Y2KPp1DGleBauNl2gq+INA0AjuAm/icPkuE1dlJ06X0oCT/NL9Ph9cuv1ahaneuXzuVy2/YrXpPx8UVWzse2MLY+elgIW/ZFOwr+ky1xmHNJGCedRyScdvCIiJz6VDNCF9Tj21WNAZ2sxv5c+Xp0TE97o=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88d77a01-eb79-4bf9-33d4-08db7364cf2a
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Jun 2023 21:08:21.5504 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jI80uvi7s/BTPOZpp8B+MjFgidpdpgQqbZ0CbWwPaOn4EQXKIkgaxOQBduclAarXRLc84o5xuUYnHn39AGuJOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4588
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-22_16,2023-06-22_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=989
 adultscore=0
 spamscore=0 phishscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2305260000 definitions=main-2306220180
X-Proofpoint-GUID: JJKDm5co9ROLiUCA4l06SUbCPhYvwcdc
X-Proofpoint-ORIG-GUID: JJKDm5co9ROLiUCA4l06SUbCPhYvwcdc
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
X-List-Received-Date: Thu, 22 Jun 2023 21:09:01 -0000

On Thu, Jun 22, 2023 at 01:15:05PM -0400, Alec Brown wrote:
> On Thu, Jun 15, 2023 at 04:47:09PM +0200, Daniel Kiper wrote:
> > Currently bootstrap complains in the following way when
> > patching gnulib files:
> >
> >   patching file argp-help.c
> >   Hunk #1 succeeded at 52 (offset 1 line).
> >   Hunk #2 succeeded at 1548 (offset 115 lines).
> >   patching file mbswidth.c
> >   patching file mbswidth.h
> >   Hunk #1 succeeded at 40 (offset -5 lines).
> >
> > Let's fix it by amending line numbers in the patch.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Looks good to me!
>
> Reviewed-by: Alec Brown <alec.r.brown@oracle.com>

Thank you!

Daniel

