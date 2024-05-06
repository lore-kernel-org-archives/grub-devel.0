Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C850C25B5C
	for <grub-devel@archiver.kernel.org>; Mon,  6 May 2024 18:23:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s42zU-0001qT-T3; Mon, 06 May 2024 14:23:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s42zT-0001qF-8i
 for grub-devel@gnu.org; Mon, 06 May 2024 14:23:07 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s42zO-00040G-5h
 for grub-devel@gnu.org; Mon, 06 May 2024 14:23:05 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 446AmxAq018909; Mon, 6 May 2024 18:22:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=cGoW6VqfTc9II/6zsks1GfIRtG3/uEUzbtxLjbgiTHY=;
 b=NJZIBNt9gT3/yurSMe+f4ZS9tFMqG9U/I8IwqFtgOOeGjhUOKjC3wk7jyKSauan3M4hv
 y7al+XcU/CDCx8uruKuUVCx1bD3cpGZNAHa3Y+AHdS0B307tglFaxkUDWufEb2oFEJW4
 zUBaXOUiCluyT/3ZStuBDw5eM8Y6p6G5WyWqZMYy5Aifp5Nvkxuce/sqgEoA2fDDN7gx
 BKOWXkMC/0UeJHnpWn+fn/eN71LghQxvNJqaxBwl7Uy+xzfmEbllDOtTBvtFI1FwGjb+
 SpPAppvY/Q9kcIsx3mmKHafOQsopoGuy2hRRD601D86fLFwq7jlG8gZ4HrqHKX0UQume fg== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xwcmvb81n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 06 May 2024 18:22:56 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 446Hd7Qx006951; Mon, 6 May 2024 18:22:55 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2040.outbound.protection.outlook.com [104.47.73.40])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3xwbf702bx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 06 May 2024 18:22:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ZjC6/TUtXza/0rdzOIKsrTGq6UqKfyv8ARQJgqKhdpkMSERlqzP/rdIZc4Me5RL1J7y/a0uCN1HiZPmdJdlRpXrd/XPijp5GISYVjeBvlz3hlzMbB30gYdwg7cIxA/8WFU2cHpWwnr0Ryql2Tj3POx6QmawGKMli5/Ec5Kl00Jsj508LU+GDeZRk2sP4zINKj6vB8yHXoRdBSowww5kJ1qf2Q0hGZ23njyBtox8pGGl/lAPu8U6760jNX+ZKriYsSPCn0NawwiWwjh1oOVtGifkdHoyzuGLA3U++C0VI2WydxaJWSu7/snWLsaB4TX9Yi0L2biT/2v4wr7aLG3MgxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGoW6VqfTc9II/6zsks1GfIRtG3/uEUzbtxLjbgiTHY=;
 b=Bxrx9lkDqwmMjbrCnpJAL7zoqKp2oMcpQvq19J5pT5XbTK+QNOh1NvPAuHt65iXMegIb4+ehKBEWzTvn5HWU4ZqoNrQnftouJfP9vuVu1zQo0tV6RWM+B0jPQ1NzobDm30TLbtdWXcwn31dcXND51uiVAOK1bAaPTrpnLCqT9ydU0N1ihgdS6LN8Kn4a2xMC70n4H5GOGLdYX/h5Tk8LQ8owSw8QB8y6xXtKN8sF6byv//sIS/Oz+JmB4vEoOoviuIaVQ4ZqftsKmy749b2CWKA78sbCXXFe/W1njc8MXcb1zxpd+eRzZAP9K0foTqP3wPBwt4CndFcJwEwtqCZfLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGoW6VqfTc9II/6zsks1GfIRtG3/uEUzbtxLjbgiTHY=;
 b=fYfxFNcAI/IO7UBq0QgJBc/L5qeIjxfrXAtOzA0UbUYLDGH4rsOZ0ku89yR2fvLQnlIfIDMTo6Mq3yqpY5fzPLU65SX7kh5SQx5TQ5dvjRrghpp3VClPnmpJkUav3RqOjbpkjgpS6eNW4qqAFTCs1t05Xrcu+PYyIlq8bZOlqVA=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by MW5PR10MB5805.namprd10.prod.outlook.com (2603:10b6:303:192::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7544.41; Mon, 6 May
 2024 18:22:52 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7544.041; Mon, 6 May 2024
 18:22:52 +0000
Date: Mon, 6 May 2024 20:22:48 +0200
To: Forest <forestix@nom.one>
Subject: Re: [PATCH v4] cryptodisk: allow user to retry failed passphrase
Message-ID: <Zjkf+K3YdhuspsfM@tomti.i.net-space.pl>
References: <kk6r2jdtrnva5t8le16292gah0pfjnft7l@sonic.net>
Content-Disposition: inline
In-Reply-To: <kk6r2jdtrnva5t8le16292gah0pfjnft7l@sonic.net>
X-ClientProxiedBy: WA2P291CA0035.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::11) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|MW5PR10MB5805:EE_
X-MS-Office365-Filtering-Correlation-Id: ffe2577e-2dea-421d-2a4b-08dc6df98ac0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|1800799015|376005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?P1A4AhbmiI+vdfdLktMsXpBbUEFKnPL7e/c2tDuOpM6O+WsSnUxNfsADC3Zc?=
 =?us-ascii?Q?X9qsTJtWfP67CLpnPp4ilbMjNyAAWkvxm+ZkwJZedoNVKD6zxYzctURYLlgN?=
 =?us-ascii?Q?SM4+pTO+1Yl9dJ3oDMMJxT2d3Zt8ovoJC2EbrEPSjYpRIfHPtHQo/thsj3Jc?=
 =?us-ascii?Q?C/4GRcz33+bOMQLHlztRwWpU80e7mTBU56xk8XCMQllqdOqgjMu+4AYDDCuR?=
 =?us-ascii?Q?YVEGyJzbFsq+Ftqq0IGKXLBcgKvD5MgGcz3z4QctdcVgCES/NfZxM/FeFYUm?=
 =?us-ascii?Q?uv02pCMR1yoetYiT4zFwFdqyqMmK5RJHoWbVZ/ptp/mRblPcR5pVVj+/fjok?=
 =?us-ascii?Q?9KHo2UpetMoVfsbDBPiXvhJkwOXFVrjYj/UTkGUHcpgQ8+n1O9zg4bTVxaM0?=
 =?us-ascii?Q?GwtodAsg2dkOHY6x/49LgE3HofjLnPGnUrTqGvWY0CVYCx9K+UD6wCGYYv7u?=
 =?us-ascii?Q?QjnxcWRyINSI9zyln3+tvQNEPAwzANiacjBMOsSbqe7QtuEaiRB7ERU6lMKg?=
 =?us-ascii?Q?VnpvGyYyT4D1XMXogUjrWFfO6goL8J6umwUgmuYfl7Yku4usg6eIjwWyAdaS?=
 =?us-ascii?Q?JOUeik2tnT47SLD0O780TfdNEhIhRrQYbWrN5d4uT+9V99PMsCEfHSWOwsog?=
 =?us-ascii?Q?c4+mjZVfFi0h1CrKXEpnAA1ZRe8FWldbsuQYn6tjuOVKmjkWKAPh8g9bN1NA?=
 =?us-ascii?Q?y+yuHMazc9kIBmIExd9MMfjihz3xE4Wo84FyqlOe5Gn62Zi70HyUmJ3YV/c3?=
 =?us-ascii?Q?9/nKACzy7fFO4Fl8ILj4rnvbZ53itqgjTI70Ftqn9Qz8q6lnlwyzQEYuFigZ?=
 =?us-ascii?Q?brGg9QiCIcZAF3U/N3w34iNWtQ4Z6cSj3j21/GJXl88M5eJP98H4Bq8V1Ew5?=
 =?us-ascii?Q?6X7BdI8rjPSoR5l64RQqiE3nA5TgbLoVu15JARr2M7JR+AvJltt0MG02WpmS?=
 =?us-ascii?Q?5czmKcEWugfmP5eltNgxfDVXtRD58EqupvyJ5nJU9aW7bOvcPRKLOp9Jr+8z?=
 =?us-ascii?Q?202rK37E5el5XZYzFsBHwhPZoqKIgeeI9zIUvChForYv6gH15WwuAeQuDQTZ?=
 =?us-ascii?Q?AX5qcDgTM7IajcTfpOeSU9CE1C42zK+nFVEzEmDqZL+5246DbDgZOsC9rSkd?=
 =?us-ascii?Q?Yn3AqJRrZpQtd9g6EJ2smuuSqqg3F391zpFW1Smzyx8Bm6mA2etPhlZ/UGy+?=
 =?us-ascii?Q?JcDnASVbRDiCdn5Wt327s8/l5589WSXd7VgCjAaMZI70lcMyQoEBa4Z+w3k6?=
 =?us-ascii?Q?BBn8I30bVwy3NmeEFKBnSagINRxj50MZduilvR3Gig=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(1800799015)(376005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aKoxAS1PPINXb3k3v7d6QwN6yuN9r4mvQFRmsgwQ/BX78/5z6xdh0hmmBy50?=
 =?us-ascii?Q?IlQzrzXMG8Y7HPAwCy0id6ear+2MI/LZi1yyD/qSk6w7nsQHfTOxLZGM1CHk?=
 =?us-ascii?Q?aP9lNnPt+kKjuH43qVe8OQg6byRXaeVRGVT0BBTEZVy23w5jQ4qN7kN9xCNe?=
 =?us-ascii?Q?63O4oWdWRgOXtX5RfNWVQN3eCLP5Cly/stzwa+bgWHRWs2rppz0+h3dQfUcR?=
 =?us-ascii?Q?vbgt6sIy5fDooeqrrE2lvU+5jE7fbnaSgHQEni+/y4tlbBYdVI6wg4C5sei6?=
 =?us-ascii?Q?Eoaj7wyOxuYmxE9j5kqCcBt2NiucqQqzqdrvh0Z0Xxli7YVw3zwrxhNuiWbY?=
 =?us-ascii?Q?MVCaXUh648tt56ReYHsHQDKShV/LlCo/lAXkMxP70SMGrZYXkoYngRxf1T54?=
 =?us-ascii?Q?RU7qSUpprCeY3PjocZPaUBSN8dUsG8o9xMPI3tCFoosyJfZOcVHzVAVUxWwN?=
 =?us-ascii?Q?u7vCIqjPSTO662AK3b0VHDaE1onuNsWRpE2YDYCgkNQM2Q0lYFbV3+4E3hf7?=
 =?us-ascii?Q?O6Gs6CpI2HQoPJcvch0iWFagpUWthHrCBPhunIpewkgdsDngpX2FhEcMNxbS?=
 =?us-ascii?Q?4mjmUWXa7ONMpE/AK6TgftJ0ephS0LUA0CoZNs4oK5q3cIHmJRVCO6ByCZKV?=
 =?us-ascii?Q?HEkphUpqG6i7ATJkp3YBsac+higxRDhXEEvsKlLP6W0VYWx85QoDjvd/FreE?=
 =?us-ascii?Q?cNDLg8vtdVykK2+rjmC7brGqwyY2TwZ650S5feTwDiHn08Y+9DW6MuF4CmHP?=
 =?us-ascii?Q?ocPsTCV8x6mLaZjzGdbSrT7Zw2RdXEZbql/RH4GmFWbPAOibc70MKSHoc5Kj?=
 =?us-ascii?Q?PoaCQxlAVHtvnyeyLhGZ6OcpQAhHIUC1RRzBDc6z/i7DbdRWMdcH0FsSkDEr?=
 =?us-ascii?Q?wyWEEWF9PK1CyHE0V1JMthU+r6Y1RUpzSSi8L2XNpI+qEwfkNHIwhkeqPHu4?=
 =?us-ascii?Q?6gmFv/q8mEUXC2wJWFPYxaID28j1PG2PpVj/GMeMiEOMPIS2jAjO0weehU9Y?=
 =?us-ascii?Q?C7MNc4GS1XM4x6NiU48CNoPcHGtiX119g6XwRvx6bmeaZeU9De28p86teeMe?=
 =?us-ascii?Q?Vapxrm4jDFWTFQ+mMt8xqPWsw5mxu0BUpmOea3ik8mGV0+y/ywpBFB8+HXlu?=
 =?us-ascii?Q?8K1TO1gtvXGbwi9RLDnaCt6vBiFA5eLqNzvaLHz5KyaVsHfFxnwQtg6pulPU?=
 =?us-ascii?Q?7ImDwjXNKrkmuOy35xU132jqMeRlCcRaNfyVhwlZ9M9WdJ3h0Avki1iFo9Ql?=
 =?us-ascii?Q?DsZiG0f/X1ybxRWOIfxzh+SAt9IDqwKRQUKpP4EoH9ah8tQXxgfm9XhiVXJ3?=
 =?us-ascii?Q?QVWTtIL8wWhqns6GULp/LER70Vf3qJx+Mopw2KuqObLo5RGI+Zc1F/C247ev?=
 =?us-ascii?Q?ohBl3XfEe94MTmdOZ31XLrAMCxJMhZ6WIqyicJcQ5cybYopK1q1r1lYaSFwZ?=
 =?us-ascii?Q?pA8wK9zaGsXRMw+3+h3yLz4bbvGu/32QALJxZg/n/PaVQsxALydyrUrxX1Cn?=
 =?us-ascii?Q?CYUz5mq/tuJnvXfnfp1Vol3g0Ooe7i4IPXix1cu3CMSPgda3Cvh6Ljdaa0SZ?=
 =?us-ascii?Q?kjWFDcASBJ57txUvBBsvfBQCFzGAn08S9b0XOPh9?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: FbggPDjy+TyUmY+nZnIb5XBRzEr/HdRo08mCKmFg/u1oAX4V+SQTmsjjcjmPDAwhQIMeb5VnBRwfMlk/UlQac9LBAnAMap3aF3EfzGTELWKibpauylk5iIg2H8qdLncAULHWgBBZJFGAqNALFayd7qbRj5++GFXOrhA+FLeVTxwhZ9kUUqFqoCMtdGLtdJoH1429/lcnl4cHDsCpJoIQ233xKNA+wr3U2OezdqQXe6jKYXh/MGsaLiJfkKcTW0fmhAdZUD4jq7YRWSeWEq/4IxUHioJ1xtzbxebmLVPUUBXBBeq6DbAlCUyTL01fPBIj5B+5SHqMmw2myqAVue5UI2Qdeba9toDnwSyq+18RPoCMgxjLHJutYMzzAhDCSzP8ZWpcewkk687gPZ2P8TonYEyBuFAjwzLznKSe0G3sHogFfXPZZ9HM90gokmUVM6JrzBChsyOD7nCxqMe++JwxYjiB3DBYJ2yS76P7EO1LlYjXOkeJcVp5w9rW4CfzKQIAYe4n1zUaRkGzKC49VNOmpf4hZ4a2UkZcwMG8Mu3dIZRV84/tb1j9zu4tDpUKZdzEoz5Y5EGxpEEbtIAAYTFOSWUdg1Bq/Js96+QO8cPQGsA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffe2577e-2dea-421d-2a4b-08dc6df98ac0
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 May 2024 18:22:52.3210 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BUISZUUgCZKJbCyH7smVMbmlzPZb96NmHkVdyH3NA/UaBFi/5Skj4s/8T3n7A3lzPnadtCXbXNHFqeVG2qh0Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5805
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-06_13,2024-05-06_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2405060131
X-Proofpoint-GUID: IVNMfW-xzmluwYKx7LD2SXvbpS5qf-ZV
X-Proofpoint-ORIG-GUID: IVNMfW-xzmluwYKx7LD2SXvbpS5qf-ZV
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBBcHIgMjcsIDIwMjQgYXQgMDU6NDg6MzFQTSAtMDcwMCwgRm9yZXN0IHdyb3RlOgo+
IEdpdmUgdGhlIHVzZXIgYSBjaGFuY2UgdG8gcmUtZW50ZXIgdGhlaXIgY3J5cHRvZGlzayBwYXNz
cGhyYXNlIGFmdGVyIGEgdHlwbywKPiByYXRoZXIgdGhhbiBpbW1lZGlhdGVseSBmYWlsaW5nIChh
bmQgbGlrZWx5IGR1bXBpbmcgdGhlbSBpbnRvIGEgZ3J1YiBzaGVsbCkuCj4KPiBCeSBkZWZhdWx0
LCB3ZSBhbGxvdyAzIHRyaWVzIGJlZm9yZSBnaXZpbmcgdXAuIEEgdmFsdWUgaW4gdGhlCj4gY3J5
cHRvZGlza19wYXNzcGhyYXNlX3RyaWVzIGVudmlyb25tZW50IHZhcmlhYmxlIHdpbGwgb3ZlcnJp
ZGUgdGhpcyBkZWZhdWx0Lgo+Cj4gVGhlIHVzZXIgY2FuIGdpdmUgdXAgZWFybHkgYnkgZW50ZXJp
bmcgYW4gZW1wdHkgcGFzc3BocmFzZSwganVzdCBhcyB0aGV5Cj4gY291bGQgYmVmb3JlIHRoaXMg
cGF0Y2guCj4KPiBTaWduZWQtb2ZmLWJ5OiBGb3Jlc3QgPGZvcmVzdGl4QG5vbS5vbmU+Cj4gLS0t
Cj4gTm90ZTogVGhpcyBpcyBpZGVudGljYWwgdG8gdGhlIHYzIHBhdGNoLiBUaGUgY2hhbmdlIEkg
aGFkIGluIG1pbmQgcHJvdmVkIHVudmlhYmxlLgo+Cj4gIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAg
ICAgICB8ICA5ICsrKysrCj4gIGdydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDc0ICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0KPiAgMiBmaWxlcyBjaGFuZ2VkLCA2NyBp
bnNlcnRpb25zKCspLCAxNiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9kb2NzL2dydWIu
dGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gaW5kZXggYTIyNWY5YTg4Li42YWM2MDNhMzIgMTAwNjQ0
Cj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPiArKysgYi9kb2NzL2dydWIudGV4aQo+IEBAIC0zMjc3
LDYgKzMyNzcsNyBAQCBUaGVzZSB2YXJpYWJsZXMgaGF2ZSBzcGVjaWFsIG1lYW5pbmcgdG8gR1JV
Qi4KPiAgKiBjb2xvcl9ub3JtYWw6Ogo+ICAqIGNvbmZpZ19kaXJlY3Rvcnk6Ogo+ICAqIGNvbmZp
Z19maWxlOjoKPiArKiBjcnlwdG9kaXNrX3Bhc3NwaHJhc2VfdHJpZXM6Ogo+ICAqIGRlYnVnOjoK
PiAgKiBkZWZhdWx0OjoKPiAgKiBmYWxsYmFjazo6Cj4gQEAgLTM0NDEsNiArMzQ0MiwxNCBAQCBw
cm9jZXNzZWQgYnkgY29tbWFuZHMgQGNvbW1hbmR7Y29uZmlnZmlsZX0gKEBweHJlZntjb25maWdm
aWxlfSkgb3IgQGNvbW1hbmR7bm9ybQo+ICAoQHB4cmVme25vcm1hbH0pLiAgSXQgaXMgcmVzdG9y
ZWQgdG8gdGhlIHByZXZpb3VzIHZhbHVlIHdoZW4gY29tbWFuZCBjb21wbGV0ZXMuCj4KPgo+ICtA
bm9kZSBjcnlwdG9kaXNrX3Bhc3NwaHJhc2VfdHJpZXMKPiArQHN1YnNlY3Rpb24gY3J5cHRvZGlz
a19wYXNzcGhyYXNlX3RyaWVzCj4gKwo+ICtXaGVuIHByb21wdGluZyB0aGUgdXNlciBmb3IgYSBj
cnlwdG9kaXNrIHBhc3NwaHJhc2UsIGFsbG93IHRoaXMgbWFueSBhdHRlbXB0cwo+ICtiZWZvcmUg
Z2l2aW5nIHVwLiBUaGUgZGVmYXVsdCBpcyBAc2FtcHszfS4gKFRoZSB1c2VyIGNhbiBnaXZlIHVw
IGVhcmx5IGJ5Cj4gK2VudGVyaW5nIGFuIGVtcHR5IHBhc3NwaHJhc2UuKQo+ICsKPiArCj4gIEBu
b2RlIGRlYnVnCj4gIEBzdWJzZWN0aW9uIGRlYnVnCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2Rpc2svY3J5cHRvZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gaW5kZXgg
MjI0NmFmNTFiLi40ZmE3ZGM1OGQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRv
ZGlzay5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gQEAgLTE3LDYgKzE3
LDcgQEAKPiAgICovCj4KPiAgI2luY2x1ZGUgPGdydWIvY3J5cHRvZGlzay5oPgo+ICsjaW5jbHVk
ZSA8Z3J1Yi9lbnYuaD4KPiAgI2luY2x1ZGUgPGdydWIvbW0uaD4KPiAgI2luY2x1ZGUgPGdydWIv
bWlzYy5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9kbC5oPgo+IEBAIC0xMDYzLDYgKzEwNjQsOCBAQCBn
cnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKPiAgICBn
cnViX2NyeXB0b2Rpc2tfZGV2X3QgY3I7Cj4gICAgc3RydWN0IGNyeXB0b2Rpc2tfcmVhZF9ob29r
X2N0eCByZWFkX2hvb2tfZGF0YSA9IHswfTsKPiAgICBpbnQgYXNrcGFzcyA9IDA7Cj4gKyAgdW5z
aWduZWQgbG9uZyB0cmllcyA9IDM7Cj4gKyAgY29uc3QgY2hhciAqdHJpZXNfZW52Owo+ICAgIGNo
YXIgKnBhcnQgPSBOVUxMOwo+Cj4gICAgZGV2ID0gZ3J1Yl9jcnlwdG9kaXNrX2dldF9ieV9zb3Vy
Y2VfZGlzayAoc291cmNlKTsKPiBAQCAtMTExNCwzMiArMTExNyw3MSBAQCBncnViX2NyeXB0b2Rp
c2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKPiAgICAgIGlmICghZGV2KQo+
ICAgICAgICBjb250aW51ZTsKPgo+IC0gICAgaWYgKCFjYXJncy0+a2V5X2xlbikKPiArICAgIGlm
IChjYXJncy0+a2V5X2xlbikKPiArICAgICAgewo+ICsJcmV0ID0gY3ItPnJlY292ZXJfa2V5IChz
b3VyY2UsIGRldiwgY2FyZ3MpOwo+ICsJaWYgKHJldCAhPSBHUlVCX0VSUl9OT05FKQo+ICsJICBn
b3RvIGVycm9yOwo+ICsgICAgICB9Cj4gKyAgICBlbHNlCj4gICAgICAgIHsKPiAgCS8qIEdldCB0
aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8KPiAgCWFza3Bh
c3MgPSAxOwo+IC0JcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3VyY2UtPnBhcnRp
dGlvbik7Cj4gLQlncnViX3ByaW50Zl8gKE5fKCJFbnRlciBwYXNzcGhyYXNlIGZvciAlcyVzJXMg
KCVzKTogIiksIHNvdXJjZS0+bmFtZSwKPiAtCQkgICAgIHNvdXJjZS0+cGFydGl0aW9uICE9IE5V
TEwgPyAiLCIgOiAiIiwKPiAtCQkgICAgIHBhcnQgIT0gTlVMTCA/IHBhcnQgOiBOXygiVU5LTk9X
TiIpLAo+IC0JCSAgICAgZGV2LT51dWlkKTsKPiAtCWdydWJfZnJlZSAocGFydCk7Cj4gLQo+ICAJ
Y2FyZ3MtPmtleV9kYXRhID0gZ3J1Yl9tYWxsb2MgKEdSVUJfQ1JZUFRPRElTS19NQVhfUEFTU1BI
UkFTRSk7Cj4gIAlpZiAoY2FyZ3MtPmtleV9kYXRhID09IE5VTEwpCj4gIAkgIGdvdG8gZXJyb3Jf
bm9fY2xvc2U7Cj4KPiAtCWlmICghZ3J1Yl9wYXNzd29yZF9nZXQgKChjaGFyICopIGNhcmdzLT5r
ZXlfZGF0YSwgR1JVQl9DUllQVE9ESVNLX01BWF9QQVNTUEhSQVNFKSkKPiArCXRyaWVzX2VudiA9
IGdydWJfZW52X2dldCAoImNyeXB0b2Rpc2tfcGFzc3BocmFzZV90cmllcyIpOwo+ICsJaWYgKHRy
aWVzX2VudiAhPSBOVUxMICYmIHRyaWVzX2VudlswXSAhPSAnXDAnKQo+ICAJICB7Cj4gLQkgICAg
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAicGFzc3BocmFzZSBub3Qgc3VwcGxp
ZWQiKTsKPiAtCSAgICBnb3RvIGVycm9yOwo+ICsJICAgIGNvbnN0IGNoYXIgKnAgPSBOVUxMOwo+
ICsJICAgIHRyaWVzID0gZ3J1Yl9zdHJ0b3VsICh0cmllc19lbnYsICZwLCAwKTsKPiArCSAgICBp
ZiAoKnAgIT0gJ1wwJykKPiArCSAgICAgIHsKPiArCQkvKiBBY2NvdW50IGZvciBncnViX3N0cnRv
dWwoKSBpZ25vcmluZyB0cmFpbGluZyB0ZXh0LiAqLwo+ICsJCWdydWJfZXJyX3QgZXJyID0gZ3J1
Yl9lcnJubzsKPiArCQlpZiAocCA+IHRyaWVzX2VudiAmJiB0cmllcyAhPSB+MFVMKQo+ICsJCSAg
ZXJyID0gR1JVQl9FUlJfQkFEX05VTUJFUjsKCllvdSBjYW4gbWFrZSB0aGlzIGNoZWNrIG11Y2gg
c2ltcGxlci4gUGxlYXNlIHRha2UgYSBsb29rIGF0IHRoZSBjb21taXQKYWM4YTM3ZGRhIChuZXQv
aHR0cDogQWxsb3cgdXNlIG9mIG5vbi1zdGFuZGFyZCBUQ1AvSVAgcG9ydHMpLgoKPiArCQlncnVi
X2Vycm9yIChlcnIsCj4gKwkJCSAgICBOXygibm9uLW51bWVyaWMgb3IgaW52YWxpZCB2YWx1ZSBm
b3IgY3J5cHRvZGlza19wYXNzcGhyYXNlX3RyaWVzOiBgJXMnIiksCj4gKwkJCSAgICB0cmllc19l
bnYpOwo+ICsJCWdvdG8gZXJyb3I7CgpJbiBjYXNlIG9mIGFuIGVycm9yIGhlcmUgSSB3b3VsZCBh
c3N1bWUgZGVmYXVsdCB2YWx1ZS4gSSB0aGluayB0aGlzCmJlaGF2aW9yIHNob3VsZCBiZSBkb2N1
bWVudGVkIHRoZW4uCgpPdGhlcndpc2UgcGF0Y2ggTEdUTS4uLgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
