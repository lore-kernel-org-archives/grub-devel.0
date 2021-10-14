Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maytc-0002jY-QL
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2021 07:27:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mayta-0002j7-CS
 for grub-devel@gnu.org; Thu, 14 Oct 2021 07:27:34 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:54128)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1maytX-0007W6-Qn
 for grub-devel@gnu.org; Thu, 14 Oct 2021 07:27:34 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19EBHb25007382; 
 Thu, 14 Oct 2021 11:27:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=2EIfKLOE3hk+h0qRatg80TjIE7RZX0tp1fVCKf8MNLs=;
 b=pexxbgjKg7PmwXQuzdq/fGyXlAR8732OM/W8pJM84v2h8GQmQzR4kR5zIgcxWUVeNWl0
 fP+Hzp3X7caKE7Iw+viQanq2q5bHMRuz7BMN+ApNlWip8fmUk1XvSaqoE0YaxsIrj0gH
 61rwsLZ8MVkTkY83VuEFptGDthcCVT8APSCtWB9l7HvsDEwsnpbsCI0uutfxjRP4YUqO
 gk3LwJ24lJ5x5tZtEhOtrtZe9P3jyEqttPoY1D1YdtPjMurEUjc6XGBN+GeMQAG6c9hX
 UvxYv74hQgCkfYqkHC12UiGgky7uKHMt5l7BY5ZLw14gejLL4SjDQ6bToiaDccDBVNno aQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bpfsyhd7h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Oct 2021 11:27:25 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19EBPD2Z136262;
 Thu, 14 Oct 2021 11:27:22 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by userp3030.oracle.com with ESMTP id 3bkyvcgefj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Oct 2021 11:27:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=P4zFr0aMPsnq06khPazo0jQ0iDQZVCcnD78kBnL4lmmFNkrLQGlsEpRujHjN5U8WbWmVYWugOfnZHU9jsQeRFV2wY8iHuZPV8OH3lLF/0llbhVp0TVmSeR9ieVz6yoaa4Vv4ipGghnxScWbsh3CLwEv50zbLje/hTxtdsIdzFOniwrKkG2ZrPdQzteClFEG8mg8SGRsKZFJNVFZjTDUMB4pxsvSbtEfZUNZQX+bgDY9vZ3zRiBe1j2ApDafci87q8FDde0c0F9v2SlM9aRDHJb6DUwyswCrcudx5lMArBe/BX5ovzOkdQk/sKg5jsBJctWpRi5n11O6FAhPCgelsdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2EIfKLOE3hk+h0qRatg80TjIE7RZX0tp1fVCKf8MNLs=;
 b=HraDt2SBaJH7l0msOFbsPBM4biDLqDHjz+sH1PJQEHZuGfLqC9ZhgvAmXKoZyLCJsOIqLR93TpqDKSRpLlIMOj5T2aDqqwCQLzBlpKRnWJWE+fs3bvWS12BjdmkTCjdYXPLZXBWF9DnRL+WxmaJi1rBLV9ihITgUcqgH1T4lhyPrJpcJc9Vi5gCHgPpV5JhU6rx2BCbhzW1CpT6O/M4r2iGpnRxZGc5HJ2ZlrO+v2X+ktUGmm+rg1Rk/hM/97xupALqUKdTao1TQPMaY6FxPM22W7riPl3SqIzAaX75V9bfSWBGRq4gGN0NfWRMgivl62senNHev+vAtpHQAsBw8WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2EIfKLOE3hk+h0qRatg80TjIE7RZX0tp1fVCKf8MNLs=;
 b=slCrXX0W++QsyJ63Nb2REiuTEqgQ2YjItgVMNAQ8QP5J+dzKdO2TWVjDDarJmHYfNSCXCk+PG6ajCb0qWvYKmWF6sLhD0gXlOuApsA0pZ8ZLe90xv9cQTUBxWhY4DYoqSb2hUsL4rV08Ef/4qRwWrhwzFNAw2rFCcvd8j6C3b48=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR1001MB2224.namprd10.prod.outlook.com (2603:10b6:301:2e::26) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4608.15; Thu, 14 Oct
 2021 11:27:20 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4608.017; Thu, 14 Oct 2021
 11:27:20 +0000
Date: Thu, 14 Oct 2021 13:27:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 4/9] tests: Do not occlude subshell error codes when
 used as input to the test command
Message-ID: <20211014112711.pko6ihdz6iriztpq@tomti.i.net-space.pl>
References: <cover.1634084103.git.development@efficientek.com>
 <5828e4c793fff96c367e72699d022b452d55ca13.1634084103.git.development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5828e4c793fff96c367e72699d022b452d55ca13.1634084103.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: FR0P281CA0049.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:48::15) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 FR0P281CA0049.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:48::15) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4628.9 via Frontend Transport; Thu, 14 Oct 2021 11:27:18 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d210ec83-243e-4f01-ea25-08d98f0595c9
X-MS-TrafficTypeDiagnostic: MWHPR1001MB2224:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR1001MB2224A434EA073170929F1B18E3B89@MWHPR1001MB2224.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: DzKweowHCjtPXcCUU7w9+YIGLgwKOLjAWbP8vd9Ju+jthPEz1IjMpamVYrTAlvLgV5wXJqFu17dPN1EdoPEEtTsCuu0N6eAW8wYWKM25f+HrwWHWG1KYJVX1Og0VH42OGpBNBLT0a/6/bUcpcUpLATZimbq+sqWDuig17XQXPSRUO7wj2Ikq9/VVz3+spru5G4ITTfBLogxIdt4wvpVNHVinQ1Fw54pVFnO/3hIaYM9KDwaZFOrEuiTPKjx+w7qMxiNQRJN5fpfJmcLc4kKawdTrYYWZsl5PdIb7CMz75pVHOm4jjarkNH/0xlPXL4rRUBV+OIeVzrMoqt3X9UB/C4WcF2epDYOoS8X0ipNgY2iuR57kfmqwiBAXB3KgooVB06R9Yf6fsZrXu0OP2pvRTuEg7NdjD2HJdmFbUZtxw82qIxgK3l6Dd61QA4w1uncibGiwDi2QxKspDNosPAeoVeiZHXD+tdf+Ntvzf7L2MkCmtoXMlqJIx9YG1n/4fhzZHr034J85vcuyT8erJXN0eufjewo5qJbX0CiTyui79ZLE+J7na/RxmjpUf3jhVikYw9JYePKYygzSL8JVuS/BufaYoafiP7QRXftT36quc1NAjXus3awfwjMseCe8hDg0Giu6ypMZUKP6JuyLCnsUuWo+4RKuD1NSbQb+rbr5QX9hT2Jmp+5h8lYxYoMb8+nZ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(52116002)(7696005)(26005)(6506007)(66946007)(316002)(508600001)(5660300002)(9686003)(38100700002)(38350700002)(4744005)(55016002)(956004)(6916009)(186003)(2906002)(66476007)(8936002)(83380400001)(6666004)(66556008)(8676002)(44832011)(4326008)(1076003)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hkOLK20Cxsw6gmUTvuR7z6Z9OFK19xuaxx9OY9vMM8ES2Zkrb4Jck3f2C6Dl?=
 =?us-ascii?Q?8c0HAS+iUyUWucyb3+H4q3OazT5TnOjtf5RPIowCr3b4+zFnFXU9agqMcbvA?=
 =?us-ascii?Q?xucLZQ+fxD1OFEEKWSwp1yaDUeWw6lqA15WRm9JhyNUD6MMcopVAhgyESAs8?=
 =?us-ascii?Q?3AvY85LopD/3yJeeXY8lO6bftAiA7gr5Lh/8xn1LnKJGA6qJIejj1dKIJy+b?=
 =?us-ascii?Q?l5CykYcVoB4MqLavph6YN4fG2iI5D7IOB/GaHM9oyW2y3l4Id1cV5bWsLC3z?=
 =?us-ascii?Q?5gad9kGQn16MZwKtH0WqnuN//S1vjjll57DTOzMzHzQ57sAiY7bsl8QOnkAP?=
 =?us-ascii?Q?GcZSIfYlQo9W8y5C7fr5vBxpEnHeSeSyh0BEPZpq7N/l9pgRIdM/xJfZxN/x?=
 =?us-ascii?Q?455K+m0AX+o3a4hGxNdJKscyL4HZivpll0v5twd74k18YUwzQXpXAk0cL1CO?=
 =?us-ascii?Q?zROd5ApfSzBvgZwxBJsOYHTr3rZJQWjIJeQiAS6zdbj7xsoM3yx5KruPpV0M?=
 =?us-ascii?Q?/RJjrWVQhDt5jSwZWfaPdCkJOOl3tKOYgrsLRWTgUxdvprtXXG4RLpxs8Y7C?=
 =?us-ascii?Q?tvpIocsvBieiAIBt53GObexde7cDKQpYImm0cH6L+pBGj5dWbswQstU5mkNi?=
 =?us-ascii?Q?mEDdcQ+Do0Fry7HBL1btnYdUpUyzMc2xLdCIEcrenAUEHIzd/2VVwMQbRvD8?=
 =?us-ascii?Q?uWCvphmXrLMcdCY9rQAmo9a9XH8xPkqzhLT4ObSmppQ/342HHS+GfyNLhXjW?=
 =?us-ascii?Q?/VUYAuZMO03Ej8AawvHYGfNYeNalGnofxS13crDr2pTO7RLxgSFfPHMNPwBJ?=
 =?us-ascii?Q?8HpntjtW5HpgA49fGAP/uHF7Za/a/NCRcU5HESYCrmIvKwJZ6QD4oBb7K1a+?=
 =?us-ascii?Q?exzLf25UAgwdIiScqFhaDPwcJUYqCCYOteIshKX5PPosbHmDalem73dUWSI+?=
 =?us-ascii?Q?6hfhW14DrwIBCQEAs2gTcWvbW4L21EJqZVVGGvvdbzMt/tkeyIMm0jUccFIK?=
 =?us-ascii?Q?sS1Euf129Ry0vrrHC5tnyJ/Z/3Q5I/V2cnMOig2Ad3FF/l+ldMdTOv58urC6?=
 =?us-ascii?Q?35Kunqatlblh6D77kndOwqzcraCYpaaAsXyBv5sdJoNh/JdO3druCG8S94s9?=
 =?us-ascii?Q?OizMIGIQSq6yo6elhpaHyRrRMi2+u/gwy5JjWXES4Bdcpu8xJB7aD3nh98jp?=
 =?us-ascii?Q?Db2O8jDBbdvP/wn1+OvhDFu1T7ZWQnCQKbAZpRmgL2taMqeJPYIc1sSr00pn?=
 =?us-ascii?Q?4aiqp8C0NAaEJLRvnwRGW8eC4XmUWn4oYizrc6ns0l822ykOSSYt8J+db8Yp?=
 =?us-ascii?Q?jrYmlKE3f1FpU5ZpYHyi/wyz?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d210ec83-243e-4f01-ea25-08d98f0595c9
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Oct 2021 11:27:20.3488 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q6JhX+wvmB+2NuLk25T2LwZ2PUGI76/BpbGnFo1v9Dvd3DEN6fnlko98Za5kAZypBlhFNx9LGL7HN5Am9ocZEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR1001MB2224
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10136
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 bulkscore=0
 malwarescore=0 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2109230001
 definitions=main-2110140071
X-Proofpoint-ORIG-GUID: fUTPMcHUy_1WHzHCVGAxv-tfBo-qMyMH
X-Proofpoint-GUID: fUTPMcHUy_1WHzHCVGAxv-tfBo-qMyMH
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
X-List-Received-Date: Thu, 14 Oct 2021 11:27:34 -0000

On Tue, Oct 12, 2021 at 07:39:58PM -0500, Glenn Washburn wrote:
> When using the output of a subshell as input, its error code is ignored in
> the context of "set -e". Many test scripts use grub-shell in a subshell with
> output used as an argument to the test command to test for expected output.
> Refactor these tests so that the subshell output goes to a shell variable,
> so that if the subshell errors the script will immediately exit with an
> error code.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

