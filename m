Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DAF65C9EC90
	for <grub-devel@archiver.kernel.org>; Mon, 12 Jan 2026 13:50:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfIJN-0005Rq-BZ; Mon, 12 Jan 2026 08:50:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vfIIn-000534-Ca
 for grub-devel@gnu.org; Mon, 12 Jan 2026 08:49:53 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vfIIl-00087N-Cs
 for grub-devel@gnu.org; Mon, 12 Jan 2026 08:49:49 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 60BNd7i4761527; Mon, 12 Jan 2026 13:49:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=OTUYMgD3u257Lmx1uI
 JZTNSvN5zcDT+WH75Q2yulvno=; b=mCV8zc7YtfchhXXPQU9XGhFuJNaNalW1Ku
 QSyHYIZwPsw8901vh0Uf46R9NIGaeZJ2e44oqXsDJWbSVTayRGUuzBzwMzS27a9M
 qgeZjKPvUFsL5Fr8hrKAv9xFtpeWtc+rPHa6CzOMW5eYNhPaXLA+3PjfXEBZ121k
 4b5Vp+TDZZw+BYpqkcwY0+pVQSSE8ZS2unABC3/T6tKxkNvP4uni4VWYG0/sphGK
 2uHwiYrV8WUu1A/B+i1wSk0AUrVmIRRZoCGHg9ckLKappymwENGQebg2PN5qTzjs
 DJvUQ0e0RvEVQGWk1d7pkHsXyVebj8R9YbVMtXLzIYl6ODd7PJVw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4bkrp8hn6t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 12 Jan 2026 13:49:44 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 60CCQY0r029144; Mon, 12 Jan 2026 13:49:43 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11013004.outbound.protection.outlook.com
 [40.93.196.4])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4bkd7h6sb4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 12 Jan 2026 13:49:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L4QzikfJ3lofPEudIwRxk1NRWKNP5rv1mBd6x6aR7uxfVIGWL/GiFHu5/6F0WrCrW3VMkLRBNhQ2pcTvbe1MRlLCekzDx6c0dGS0Yyf7/xP4BQngx1V6oycQLgOe8f0D7yrdPHFx9cGlF5GK8ohzUcJjU/TwKlVIdPttXVfX1oFDA1grBVj0FoMfHSqTGqCkAcT5itlWvNpVSogewR1sPICIUzOp9rFRz3Zkqc3tAdJkNXdVme6b3PAoQIz2zbP3OuT1UGGpLvTDKwJTGaCl2Ac3uWQSNTVbgjmHEUoB8yMdrPFsfQChMzQS/j+ab4FXNmbH/urhEwf0rQrq9cgBHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OTUYMgD3u257Lmx1uIJZTNSvN5zcDT+WH75Q2yulvno=;
 b=H/3rsmBFCgj8RQ1CTCoG9faG/m93CN+CoQMQjmpopofO0JuAFTAhLkTS2Sls8H6xUlCpnVhGMNtllMHeue/+Io+Jl8FtYeGeGdvqaeMmARnr1nOoqq+H//lR10vDjsicwewbDIBg8RSuJeG6ucNwZ3YTaPqPUk+pqD2FxeAlF/UmOXg4U2fEYez8Odd532CdpKyMJfXBQocZoWouyDjGEQsTJK3KAStoGoC0Ub8gyDtpd8ivneZfTjnqmF8JE+UkdEf3c6+N68WipxsCQYDQbJS8oh27tMHueHSV5UH3Og+cH8JbFctNXTrLF65fAnuxFAhDmcsSgWLGZ2gWm4Ie2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTUYMgD3u257Lmx1uIJZTNSvN5zcDT+WH75Q2yulvno=;
 b=htTMukDGcejkgz/bc6ZkK1HPxmAHe8BfoUw6WIqpWWiKj62lZtX/anZqs4TLFAbD6khUokag0uz+qpnKw15N30tLkr/xmHTwnStbiWcAoHHSo1qSmYqj+/U+Ei6kl6Ip04JHJ9Mf2whkN27cu1Atc89zwvtvP2epCT5tqnbkJI0=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SN7PR10MB6668.namprd10.prod.outlook.com (2603:10b6:806:29a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9499.7; Mon, 12 Jan
 2026 13:49:39 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9499.005; Mon, 12 Jan 2026
 13:49:39 +0000
Date: Mon, 12 Jan 2026 14:49:34 +0100
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v3] ieee1275 : Add a check for invalid partition number
Message-ID: <aWT77rzbICiPaLYU@tomti.i.net-space.pl>
References: <20260112132900.23648-1-avnish@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <20260112132900.23648-1-avnish@linux.ibm.com>
X-ClientProxiedBy: BE1P281CA0210.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:89::11) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SN7PR10MB6668:EE_
X-MS-Office365-Filtering-Correlation-Id: e1d57dbb-9e4f-4094-9955-08de51e16e03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?O5BBowsEmQm03DH2NcsAXx/lvBwrpNAC1AozwrJbayuQAexjJILTSHFmNZEi?=
 =?us-ascii?Q?v3jTcNBre2tn+BYnbJ9GhUxsUg8e36KZxNbfd/o88Kfk1d4EaaVlPEeKyW0i?=
 =?us-ascii?Q?i4cUxDhN9rGf5LFgK7FELtj0ZJlWO4z6S8+sOlsWnIF0nrB3GTQ65xpmpORq?=
 =?us-ascii?Q?mlOYbA+qPiCXLiyZHk/Dxs6YdOA12tr9P9KH0ihjrT5NQwEm+kmAghrEkd/E?=
 =?us-ascii?Q?JDn9dGzXKb0FotDM45+kqHzIDBsxvC8Vmt1sjXsi1Z2vq19egHcR0fYYSrA1?=
 =?us-ascii?Q?6UnAA98+sxDxxN5eW3jwE2uAPdIOjHaF0/F2HpeY6XNehPqWPJd4NgsVc4BW?=
 =?us-ascii?Q?TbgKoXPx2NOHxWVyfUTKdVWtHT8Mda+WtN2CMEvvBHt3s0hEFZVKH3IoyZuU?=
 =?us-ascii?Q?bmZZeKJz3+OQk2Fmvr9dQJ1h9w7mda43LnME9v82GFeJcoYXFiJUjDrPDva1?=
 =?us-ascii?Q?kVzMyLh/xGleu0UnmEo7NEwR0Dfd6fE342R6xjGhjh3YFwauR60Ah2eoMsMj?=
 =?us-ascii?Q?7VrAXQrqJq+PR+/rIYAo7OYiMJGd7q1FY8lyloL1RK/Y2fJRYIIgmS/jDDkf?=
 =?us-ascii?Q?DcD3AKGc0DhZvw79k2hp83JnsblfyDxu9maR8f1cWhmelUUBnX+RZUofSVmk?=
 =?us-ascii?Q?IF8RzPjw8FYzKyWmC4doubQOocYBVKkEnx/5V9qlF5TxHQtQsak3/V9mPrNM?=
 =?us-ascii?Q?JhdnQtBy/GNZ5fv35V2bfALZ5pEgL91XqXFQS487KLepSnQk1auqmxasuCWm?=
 =?us-ascii?Q?4AAcnfKqzCGy+6vdvW/DhpsJuYHr3endFvluE1sY538nQ0cxDP/59pXAWe2J?=
 =?us-ascii?Q?bat6U1vaUAc6/gHmD5diw7vOmS6I3SAugi8HA9ynttav6Bhdoltvfd4RU55y?=
 =?us-ascii?Q?nLxZrcSkhVMaIjqeHi1TKglBigHvkRvV5Pp80qX4dJqNdLE5sunDXs32Xyp4?=
 =?us-ascii?Q?CbVAUX1DKUvX1MBaO3Krj+8Vf4L3+00aZMei7H9yZZoRS7stfW87PmtKMJdc?=
 =?us-ascii?Q?N838n+awagbvCKU1tzvfA7yxWnVab5QqZW36rTZzFoGD83KCklkgRz1Vc4x/?=
 =?us-ascii?Q?F1Q9lRPdvo1Cf9MVSFFbcMFfV8XCf6gLQd/cxMYoh0BK7AdZnYCt6Fk9uqEC?=
 =?us-ascii?Q?trHoQQPuv4c3wmhzhhJjnRzjwZuJZj5db7+Ye7Y29lI7VEB74I3d6C1kWlGr?=
 =?us-ascii?Q?//e14QxLw3bLDwvqSNoLaLbclPJAEaQN81yh2S5xG8MbApKy2wDlvkb/TrHl?=
 =?us-ascii?Q?U5VaHvhetb+KHzXGWhNRJwsR0h0VYubIg1iTWhukXwcyaPjwGkdGatP61LCL?=
 =?us-ascii?Q?Faz+7oeMaGr5hmTFB6sKas5PZ3Fcp+VCioeg+o15bb/y2Lv0z9x3uKnwIXDW?=
 =?us-ascii?Q?UGr9+9o7rvWQihSVKfbUMSPb7Y6aK6KQLj8yw6QLvcae9/DhIRhL0sGnWLVj?=
 =?us-ascii?Q?nRQH6mOPu+gOFvUrRLqQh6sTQISz0Yqi?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cJrpFFo1/pQbjuRdWk+tjJIQ3yeD8+74aOE/672p2UTH4ublD7uRZsAOZRaz?=
 =?us-ascii?Q?33sUb1xaVkezoMLKyHqV2rhWUDzEj0oIL3Ch7DDZfOPAr6I+BWwNm1wC6ev0?=
 =?us-ascii?Q?t+Q5bRS3ubsnxjK7fnzoJdoEK1aDNJzBSxasPE7xJkBYLi0MIs9uzSq4T+jZ?=
 =?us-ascii?Q?q/DzvoYcEWh/a+AsEMRMOeImRZBNl6sU8+FV4OeSXcpb/ZvoK7CfVHEaqBXQ?=
 =?us-ascii?Q?LbgquviOLKuT6oCy5kyF3wSVHBbdU+TCYmaZDrAJTjG3xE6iAsxx+Q65of9n?=
 =?us-ascii?Q?S7K7zwjjsabHT1dIVO2m/EOsqVfiynJJABsSqf8kT4Zrf4R3ThV4KqHfsRDf?=
 =?us-ascii?Q?6lJ7DwwQ8u3LhmRVUl2h6RwG9wmIf7oCnf2fRGiFBRQIBc5JqT4q+lY8o0Ep?=
 =?us-ascii?Q?OVJEoHoml/yKrGgWK9Gva8KlqEVxyYl/a4LCGjp5tmjWSljfKPBX4gWPyj/M?=
 =?us-ascii?Q?cnUMQxiV+YqQDKdh9tDb52+5KPjCBECfXlveoqaPS2vIzpXIscttQn7PzIvU?=
 =?us-ascii?Q?/lzVvlQqZ+DNz/Ui2cJRPnccv7N54AG5lERNpvIJRav8uFwIha4zdIDgmuSb?=
 =?us-ascii?Q?5bkUuR/Vwmp6ufzDhaMDiMBHGVnfHY6vo4UsCswx7sf1p+VnQvZr94UG3XZl?=
 =?us-ascii?Q?00hM/zW8V5lgc8jRmf+DWKLucbQoCH7SXPpZxgNR8eKObPusxom8/Rs8HFAb?=
 =?us-ascii?Q?jVXy6TLZfAkB4YC6snLixHSIkY1cWYjAvGJ+66okeHD15T/K7OTeIe3NCrd2?=
 =?us-ascii?Q?zjYJFDQRFn8O5nYcuZ2sZcYdXZht253W4JjjGvcORAcOg38bcE06GRJPEKf5?=
 =?us-ascii?Q?JSJPDoR2Y66Y1Jk4Bz3NIGIc5zS0xMV5cYWoryI6SLMMNpFlx/QXWbR560Xu?=
 =?us-ascii?Q?UW2Qll8XyRsj+O3UMuivWNvj9p4TuJwAPjlDVyU1AbHB/A4KaZqvWDPXLMH2?=
 =?us-ascii?Q?vlXCfIjDejb39IhNkP9hRbHqoXypKJS9q/HadtwIqkqxzrNhdxmvud8Fe00h?=
 =?us-ascii?Q?aQcwyImJNbLcBfXaJTGQEAh2e15ckdwWeXX3c6p90Vf+Uu5/YGKd6VsY+p3A?=
 =?us-ascii?Q?JknlMdbhaVCQw/vCTXVcNcLJ4TpjMFalKDPkhF+EGcZbFHwGZ5fgqZWDmCO0?=
 =?us-ascii?Q?ekWkSXC5P8YfOqfDiYsYNXBQ2SMBTFCc9HbLBZQdJFJO74gLyacbL0AETk99?=
 =?us-ascii?Q?iAb+tf/JzGmajMAPa4kHotVb3xCu5W6q8PSBAFoCfITLQQ5fez21H4F9QOEh?=
 =?us-ascii?Q?sFg0zdjwHgX56lRsBP04yz2bRQuKqtHn4Q3NrVuysnwQejPBRR5To0KrDFZV?=
 =?us-ascii?Q?+is3pDv6WsZRWhjEamNhI/3DsVsAewIfqSVZrqMrnwfNIZaf9U2AaGm+cc7t?=
 =?us-ascii?Q?zM3+UdPzA99OjvXN5JYJ7AR4+21s2bri2pWVtx0fQAZ4inI4Tnrg2tXKVb2m?=
 =?us-ascii?Q?D17EkiXlVDfshoh38rVtljKFSgaXlJ/YqnJHnyKo6wyuYlIKuayv3ZTsiWd9?=
 =?us-ascii?Q?/rrxTY5tjVVxQhWMAe4ipkYPrKqZ92iF2QY4dgHSZGZqmD4fUk6MavBpkjII?=
 =?us-ascii?Q?5lmbGKXBHb2mNcQ2dgS76LHZapzop+lJz8IpWSpbXo4GRbgCDs8/ohPrgIIr?=
 =?us-ascii?Q?Wfzz/3+gNzOmTdA7xgRVL9qw5nc0NsNB2Cm32o9l+vvIDDCy0CkC1hw0wxbM?=
 =?us-ascii?Q?YF4XTGt7BG/1cYSdhKMfFqG442hjZvU+2PS8eI2p2ulFiZkFI9iWPjyRh8+G?=
 =?us-ascii?Q?NGxvgdrs4Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Mcq23A3HhLuwTYXxfddldyW6TR4mPYmgt4evlAALP7SwM6qSVsw1sZhXa48J7Q+EjN2oUlh+dDPpuT5dAukv4Kk4TZKL/KlP/TU0b9zxusTLIrInXxg6UzX2J6qTxDNalrDZE/qXa3DEOICMvL0KzsUGghqMzV/AKAnJdIP1wEUcVA9Gn8808OZvZk6RZzCRXNzODJVMGsCHoSFJ20CN33vR0+FQUn5PqoQfUAuRwNdDD5Dzh7sa+LhKE6lvU1H19apHs7s8i0GGAHCmH8W1WfJlelR9UzojZVLiRhOjPio5bqhG6BzJU/HNER6wQtVdB8OTwd6Vwdl2NrMO9hkXDKMoyjnv/gWRxvjtOADZzCEN++jc2+iwUtnv2Ba7z2kf/YK+KYeiWJk0Sa65X+UujYQqz0IXvxVMKhhh1ko0bMj8RU0lNf0O5SkRnfceF9xffxWAl9qw9TgUr/jRM+4omZLi2xY7VZjsR60PgPpCJxHf4iHoSJXdp36NYVOZNfiP4to6hLLFLW9t82Y/y5THuKw1UCNMlprc4sw+a3nKIaZf23nph92g2IvHJ01yEm3A3l4PmSCJt+PxN34FdaIX+h2Ev/0oeblV/x7Q0jdbtdM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1d57dbb-9e4f-4094-9955-08de51e16e03
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Jan 2026 13:49:39.3639 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p7RGQT3QhJLvfjONJNb6OT5MRiFhl6/o/LVzyzBsR35tn5zf7cemRoeMI/CWB1++OxNYjNhf9i/IDU7WzurxhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6668
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-12_04,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0
 mlxlogscore=999 suspectscore=0 mlxscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2512120000 definitions=main-2601120111
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTEyMDExMSBTYWx0ZWRfX0kRP26qSGsBX
 wuAPpNtGxf73Dm7hW13bjEnkoIH1CCJntoVYYjwxUTJz6T0UChmJi63ApH9meZm2gWyoPsavXPO
 0d4+s9nnQ/5wBiSaiYqz3MiTf+T6LzY6jfZkPIM3MKg8Df53BIDxYDUpvwJtJg7aw2L9aqTVEU4
 Kn3LqAunKH5NUmoawJ0tRbjPFEx9RPADgfoRj791TIuJ0fJ2B3E4Ez+Z4wOiRnTe41Sa1eg6cPx
 1e6FvlgxRXx+apQ4pOcV7ZAxF+DB9WE77rOpSnv3NXPzt9erg82gNYUvgmtqv6F9SmEbzkKMPbx
 M0wqvlooDOijRYmtl5w0L4xt0jHHYPTMNlhlxn5kg/sq0xkRy84b+kSxLLgDeHPbuXxyxr4jIzP
 QCyGfYu9KBgtJuxiz2OIgttATh7l2KJeVdein0Yutdh8QVg4hU1cBqrAnqcI+slzfW1lS0a9xEf
 oNOuTZYQ7rnYHudsVyNBf7v62jrhTiwNgW1TB0DY=
X-Authority-Analysis: v=2.4 cv=YcGwJgRf c=1 sm=1 tr=0 ts=6964fbf8 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=vUbySO9Y5rIA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=si7G07qwAOVIypH-U3EA:9 a=CjuIK1q_8ugA:10 cc=ntf
 awl=host:12109
X-Proofpoint-GUID: KfJ7tf93EL6hHqdY3m4MTyjRFYvIEj22
X-Proofpoint-ORIG-GUID: KfJ7tf93EL6hHqdY3m4MTyjRFYvIEj22
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKYW4gMTIsIDIwMjYgYXQgMDY6NTk6MDBQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQWRkaW5nIGEgY2hlY2sgZm9yIGludmFsaWQgcGFydGl0aW9uIG51bWJlci4gZ3J1
Yl9zdHJ0b3VsKCkgY2FuIGZhaWwKCnMvQWRkaW5nL0FkZC8Kcy9jYW4vbWF5LwoKPiBpbiBzZXZl
cmFsIHNjZW5hcmlvcyBsaWtlIGludmFsaWQgaW5wdXQsIG92ZXJmbG93LCBldGMgd2lsbCByZXN1
bHQgaW4KCnMvZXRjL2V0Yy4vCgo+IGFuIGludmFsaWQgcGFydGl0aW9uIG51bWJlciB3aGljaCBj
b3VsZCBsZWFkIHRvIGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KCnMvd2lsbCByZXN1bHQgaW4gYW4g
aW52YWxpZCBwYXJ0aXRpb24gbnVtYmVyIHdoaWNoIGNvdWxkIGxlYWQgdG8gYW4gdW5kZWZpbmVk
IGJlaGF2aW9yLgogL0xhY2sgb2YgcHJvcGVyIGNoZWNrIG1heSBsZWFkIHRvIHVuZXhwZWN0ZWQg
ZmFpbHVyZXMgaW4gdGhlIGNvZGUgZnVydGhlci4vCgo+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBD
aG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vaWVl
ZTEyNzUvb3BlbmZ3LmMgfCAxNyArKysrKysrKysrKysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwg
MTUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5m
dy5jCj4gaW5kZXggM2I0OTJkZC4uZjhhZTUxNSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9vcGVuZncuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5m
dy5jCj4gQEAgLTUxMiw3ICs1MTIsMjAgQEAgZ3J1Yl9pZWVlMTI3NV9lbmNvZGVfZGV2bmFtZSAo
Y29uc3QgY2hhciAqcGF0aCkKPiAgICAgIH0KPiAgICBpZiAocGFydGl0aW9uICYmIHBhcnRpdGlv
blswXSkKPiAgICAgIHsKPiAtICAgICAgdW5zaWduZWQgaW50IHBhcnRubyA9IGdydWJfc3RydG91
bCAocGFydGl0aW9uLCAwLCAwKTsKPiArICAgICAgY2hhciAqZW5kcHRyOwo+ICsKPiArICAgICAg
dW5zaWduZWQgbG9uZyBwYXJ0bm8gPSBncnViX3N0cnRvdWwgKHBhcnRpdGlvbiwgJmVuZHB0ciwg
MCk7Cj4gKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwoKSSB3b3VsZCBkbyB0aGlz
CgogIHVuc2lnbmVkIGxvbmcgcGFydG5vOwogIGNoYXIgKmVuZHB0cjsKCiAgcGFydG5vID0gZ3J1
Yl9zdHJ0b3VsIChwYXJ0aXRpb24sICZlbmRwdHIsIDApOwogIGdydWJfZXJybm8gPSBHUlVCX0VS
Ul9OT05FOwoKPiArICAgICAgaWYgKCplbmRwdHIgIT0gJ1wwJyB8fCBwYXJ0bm8gPiA2NTUzNSB8
fAo+ICsgICAgICAgICAgKHBhcnRubyA9PSAwICYmICEgZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcg
KEdSVUJfSUVFRTEyNzVfRkxBR18wX0JBU0VEX1BBUlRJVElPTlMpKSkKPiArICAgICAgICB7Cj4g
KyAgICAgICAgICBncnViX2ZyZWUgKHBhcnRpdGlvbik7Cj4gKyAgICAgICAgICBncnViX2ZyZWUg
KGRldmljZSk7Cj4gKyAgICAgICAgICBncnViX2ZyZWUgKGVuY29kaW5nKTsKPiArICAgICAgICAg
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImludmFsaWQgcGFydGl0aW9u
IG51bWJlciIpKTsKPiArICAgICAgICAgIHJldHVybiBOVUxMOwo+ICsgICAgICAgIH0KPgo+ICAg
ICAgICAqb3B0cisrID0gJywnOwo+Cj4gQEAgLTUyMCw3ICs1MzMsNyBAQCBncnViX2llZWUxMjc1
X2VuY29kZV9kZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQo+ICAJLyogR1JVQiBwYXJ0aXRpb24g
MSBpcyBPRiBwYXJ0aXRpb24gMC4gICovCj4gIAlwYXJ0bm8rKzsKPgo+IC0gICAgICBncnViX3Nu
cHJpbnRmIChvcHRyLCBzaXplb2YgKCJYWFhYWFhYWFhYWFgiKSwgIiVkIiwgcGFydG5vKTsKPiAr
ICAgICAgZ3J1Yl9zbnByaW50ZiAob3B0ciwgc2l6ZW9mICgiWFhYWFhYWFhYWFhYIiksICIlbHUi
LCBwYXJ0bm8pOwoKV2h5IGlzIHRoaXMgY2hhbmdlIHBhcnQgb2YgdGhlIHBhdGNoPyBFdmVuIGlm
IGl0IGlzIHZhbGlkIGl0IGlzIGxvZ2ljYWxseQpkaWZmZXJlbnQgdGhpbmcuIEFuZCBJIHdvdWxk
IHVzZSAiJXp1IiBpbnN0ZWFkLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
