Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pIJd6-0003Dl-6w
	for mharc-grub-devel@gnu.org; Wed, 18 Jan 2023 20:22:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIJd5-0003DV-1j
 for grub-devel@gnu.org; Wed, 18 Jan 2023 20:22:11 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIJd2-00016i-Ht
 for grub-devel@gnu.org; Wed, 18 Jan 2023 20:22:10 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 30ILmoPM013700; Thu, 19 Jan 2023 01:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=B+X4nmAIz0koGBEzGgk3MOoHL4j+WJO+sFh3cECmWNo=;
 b=QmegTDaFixEhhOM3qThzq4NBV/CyzKvCG2v2BB3XDi7YLKIs4FJ6afBTE85yqD0cIdvs
 8wvwy1tkxZeTY0txQ8abbdzF+N7pD46QgJ1G7aEtMdTXl1KS22MY71nmf9VoyDtTx7SI
 DewRwaKJmD+uJgNbzy23QsKsJMi2ylqyrcfXiM1ADeWR9uGVuYV3AJ/tK+UMeP/XjYrI
 fvGDbFCknYyndyMuPyP9snu4bdszFSDsS2x/Vs3+GvWbeIiqH852Z+aPQX6+lP4865iB
 7cmjTsQSaB47kg44Hiw1qu+Aiv3g83IGT9e0NvbujPRleEF6xNP3yhY3IWO15aPWaE5Z oQ== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3n3medh4r1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Jan 2023 01:22:04 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 30J0igGb009414; Thu, 19 Jan 2023 01:22:03 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2049.outbound.protection.outlook.com [104.47.74.49])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3n6qmd11b0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Jan 2023 01:22:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lyheio9yQCmq0HcQ3iY9p4EipQvb2Dq5jJlz85bdCsxnw3tguJmhBKPW0BYO5DEbUcA8ODtjGxNgYFpjfz1s+wWkwNNhaNn0XuRAq9dFH81NJspsOLBJXG0soPMYsKiSWChOMAGe2G+8QEgIuDVsnldRrQICObM3PkxznY31w9m5NEUwJyoUXUxTgEUh2lN1nY3yjgSjecNrVpMybaZMfMBTdZEzZ/+v+Cw0sw0W+ASf3LryqqCptHeuwc13VWXTzYciLEN7ZGz5520DJa7Wg975Rbk7m/rGRP0bSGUnoHobPsJC21RgNBiS8ze3bv8PPyuH21F4rFvPr9vkfQreZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B+X4nmAIz0koGBEzGgk3MOoHL4j+WJO+sFh3cECmWNo=;
 b=flQenJ8HZ3NIA7F1NO25pgstOIKvyA1V1JWVUt9pQJFgAFP+69W6V45LrfIE9r9ENaMKxgfRthpkxjglYJsv3OOQKYzd2g0H3NxsYHHIV7TX9a58rdITW2ULyBYk6+mQ60c7ZK2xsQWRV9SPJjBYlc7qoYvcqrxTE+Hf2UOpW1l2l9gvSR6mOdKzAXRUuKfG8y2a7ZScEfcUKo7wrw7gTZblu6MjIFGhkJZpXq9/CCb2MTLV77/Qgr7m1fTuIHYqhQxS6Hxqz5fNIoPljtXtzQONyfhyh/iwShlvqMfM0MugwxIZCExK/t2RH0yeVIesDLcHuI0krxW4Bjrg6lS7OA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B+X4nmAIz0koGBEzGgk3MOoHL4j+WJO+sFh3cECmWNo=;
 b=wTwjxLQqUnFmRhzMPKIF49x849q/8rOrqfBzwoznPKJYbrvvlWLvJBcPjh/HpXMfW5EmKkpbGRSaou7FwJa+Hnel1WZ6318UYX68wshez4bV18hB5Dy3UekUKDexyaHqaPjCV6XbzMFk6OJkWZg7LEy6AqRxlpUWJ8jSLpB3jXw=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 CY8PR10MB6754.namprd10.prod.outlook.com (2603:10b6:930:95::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6002.12; Thu, 19 Jan 2023 01:22:02 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.6002.013; Thu, 19 Jan 2023
 01:22:02 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: [PATCH v2 0/5] fs/iso9660: Fix out-of-bounds read
Thread-Topic: [PATCH v2 0/5] fs/iso9660: Fix out-of-bounds read
Thread-Index: AQHZK1sllAJPvSkx3kiECWuEVBv+fK6k8iUA
Date: Thu, 19 Jan 2023 01:22:02 +0000
Message-ID: <5E5AF397-9011-4B59-BE15-20D8521B40CE@ORACLE.COM>
References: <cover.1673991546.git.lidong.chen@oracle.com>
 <129543930331941016732@scdbackup.webframe.org>
In-Reply-To: <129543930331941016732@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|CY8PR10MB6754:EE_
x-ms-office365-filtering-correlation-id: 7ee369b7-31a1-454a-0790-08daf9bb917a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: 3dv2lMvIXEj4pMWtz+Suipa/qooBjJNWeRaSDInWteAeI4TS9S7G4oKInsKDo2cO5QjhKQQTTcuiimky5Kk2M48OVm+y83ojcPwo4RBHtc7FM1a5f/hpJMxcJqw2GJtZBlcNVi4RUA21megc8sZ1q7MY9nQ3HQlCoRdXAhbmj4sELM1hxKlMo0sNc0dctn/qdb7uUwbGMunp0qDuk/1Iyj6ss5BX9bkkSOj0m4WGfQkUfuD2W1Hfbvu/x8E5MhqZTDGRvkukUg2HXK+F21c7ntP5noTgcOfcUvWB/0DBHMJKtDWylF49lQ4byzGKREBkxMsp/9zNhYnMj54LtbX3he9Pxh8j4t0WjuF88a4AY+QDZo08FDaI3Qss1zEeuZyJuQejfZo8rKfpOIzZQzgXc1AS4GIHfiP61EVuy3ZeRZkf4REwlsdk1X9bbBp1mR0A8qsVuFT2+kxgkpC7Ykk8WK0PG0d0AzDYjF/smgqp0JHp2X/d9pBm0+SGRip7w8PKS5jbB6DMmImHKgP4sagbJT6AV5KvSSXSiVOZUrout5LZi57dLC3QdhIJd/9zLMOlAGUXpYmHZm53pJFbZeM5/LlpAimsLTGmHX2MNwu3DWsQ9WYobMcSPK/wHdRVrAndWb+b6Q8CrXsUWleL9iNcXN7xzxQQeO79A43EhwUVbbhXpACzDABAfnVDgKSJDlFoe1LPLi3y7Pq+V0BPU4OsUe5iw89Y/JharkAxTCw8RdFm9DNKWRKFRQ325JTe5TKZ
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(39860400002)(376002)(396003)(136003)(366004)(451199015)(33656002)(36756003)(8676002)(6916009)(66556008)(66946007)(66446008)(41300700001)(4326008)(66476007)(64756008)(76116006)(44832011)(91956017)(53546011)(83380400001)(478600001)(6512007)(186003)(8936002)(6486002)(5660300002)(6506007)(966005)(54906003)(316002)(71200400001)(2616005)(38070700005)(86362001)(2906002)(38100700002)(122000001)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?nS0TjOtkRoKJ1EZxbcHdAoU6OqNF8VeHA7SSYRf12ouAON9U30WBPI0YGdYC?=
 =?us-ascii?Q?pDYFImqYcsMhnkMaePUtUk82yz/5QH+Lnq2SjjgnsoEUkT55/3wpLNdCNdKj?=
 =?us-ascii?Q?72fsaQnE3gn3JfYqcddPxQKDSvEoOnkIze2vdAE8rIVZa0z2PmHyEZnWwBGF?=
 =?us-ascii?Q?E6hmirEgb0fHfV7zapvsvy4wrJlPCwK6/1mqfujRnO7uAeyams6DIzJWTbo5?=
 =?us-ascii?Q?BRAFsrH2Wj1zHyHTXTr0FtJ58TT/w9QuGPn1+KzG/mk/ey5kGssQqBOIXuuF?=
 =?us-ascii?Q?Swkme5RwtwmJcRsMf5RNkAR1W0UNLotFXOQYqOjrwecyMlPQC9P2tUXFn2RH?=
 =?us-ascii?Q?23kuVs0fG+xlJM/tXc/slnMlP4Q0TsTMEA1tJS7v5cpX1pXCsTDgpxCUOs4p?=
 =?us-ascii?Q?ZkFAaKp5Cw40NO7t70fqCmgk3qzk6fIQhJmVUPppOpUK1gct2af33qPY4SH6?=
 =?us-ascii?Q?3eb+BJx91XaH5CYkslLlY/RUUa9vCa8CM2BfThOFE6m7ndqVFU81LRyyJYix?=
 =?us-ascii?Q?fxtR4e01M+ozqwZbdGYfS8tv75SRWkMFXiQZSQOqPIYz39eQKKtii+UBi2x/?=
 =?us-ascii?Q?sk4wxpP+72KvIWKccpfJlkQfIH8BQ57GWiFjetmG1zvU3AX2XnSQ6Ae4g9e1?=
 =?us-ascii?Q?PU4SVDDZvUo+BX4NB4oLwNlXXJA72/GVzxAJHcLloLPH7MKjWs8+hem5sGeE?=
 =?us-ascii?Q?KS+cGh7k2VLBg40WkHzJsuruHBRVzloUowGfwwq9WiHQ2OWhjUvHu2HTdE7Q?=
 =?us-ascii?Q?NxKPVuTIfhVQMFbpnQopj87f1hwfbANAh9TKgZWYnNs8O28IkuaCZHKoewum?=
 =?us-ascii?Q?J8LZ09/qWxfB84gfOBhtIKX06FEwWpcOfZ8gDhXdv7+te0eM/XskVdYI9hcP?=
 =?us-ascii?Q?J3mvYSO9VFardo+BDaSBIE4Vm/fkteLmCgC/s6uJEcV3r9vmPs41uoZfDxIh?=
 =?us-ascii?Q?o1I1stIw4+xVqtbIcn4hYCmhYk1WuVNgRQpzKlQ6IUZqBA1Wdth/dvtdcrSW?=
 =?us-ascii?Q?kbb+BNQgjI5yMrJK75tWNpIBXTssWtR8M7g71I/9z94KQOeBD1T3kNn0svHd?=
 =?us-ascii?Q?/bAAaPbXMHUySCYpey+OSJZzjQedGSXYCp7FwAv5cZsLWrBhayvFFLLAvlT2?=
 =?us-ascii?Q?bgRlg5kuoEWQC9Sh0Xgd++JzTqIWQm3uVGyTr7jjkt8CzpZggdS/Xg18fPSA?=
 =?us-ascii?Q?wd/elcYa3NbKOlnLbJtI3X3Z7r0J0nDk79BmQpHkZNKbXfKugbAXEJGBfpYI?=
 =?us-ascii?Q?j98xNxm6fVx/p+XJfKRf//+zvi5sjOXTnemv4mqgteJwfeXgLq/vCwMPbMha?=
 =?us-ascii?Q?eOP34CN9taTnXHOuJtFvi//Rpz0FY5xVM6OD3jDExHGdEd3FxfFCYUUhOWlA?=
 =?us-ascii?Q?koM/ggzaaOqPAPy3+8AeJ8DfLL7ByOUek7+kMToDatlzoA9pW5BbqDqPCktu?=
 =?us-ascii?Q?dEFfdOoIze/PHysIeCSChHnKStQ1CpxYwK+lzdNQg3jw2xWpPSDgxQR7KSAQ?=
 =?us-ascii?Q?hiQ6CEa1WHqJEi9c8mqrx/0Mun6AqjzVIVLJTy7qd22lnXsfoYpmZZQqxIKT?=
 =?us-ascii?Q?ZB2LhgkGj8YtYHlGr+Xads6PrHjnNpalGx5HpYJrb4LU6+/bPe8cOCtkbSjH?=
 =?us-ascii?Q?j9q7myKIVVnpfAqRlkKvqVhMFiXPbVk62nrBLedvJjaGblf2kjXiLyDAC3Ig?=
 =?us-ascii?Q?tpubDg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <B8B003776AE43843819A2392CC13651D@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: aGprKGO8ABlTOZCjeoLlFnuUF2ZmbkpypCW3/1iQX1Yl9Ka8kj5gE4BeSSgTX7oPZcfV6Hj3G6FlWZ7VxpxwMXvHn1nfUsXWhlOD/tm4JLru6B+P4WWNUBHqXvXeGzycXB3R4c3H4AvOThuzj7QTVSAOAK7+qEFdANcVXDiIMah2KlkhQgPx5O9cw31rmiKvoYbPE+ZdZlvZClJCaqxSFMbmBMasSWCNiyKXuJdj4RB4E944SPo8aM+7vCZ1gO/d+M69q75nfzhQklw/XIqMgz0icW0yfhIHmbIUt6T79dZmIVe3/PO5Y10zO2/gxzE41BJ4U6THOdWyCYOTBy+q+2ZOL7PJpKlu5FfKCxrleo8TQtwxsL6+Pg4ZZ5ZOrKF9l6Zj6dO6p5Y8U322PAV+TcZU926YRWBekpMU6ApXveaO4OOcJJln9Qs+dfOCUWsbH1SnfUI47mq5qeUtuytEdq3+uGsdBYVEpDRBmEk0FcQn6wCyhWfgGW9R4RZt0M1tzqC1Dox81b+/6P3pxZ2l5CL7d08z418PykHRH3eSeATWR861rpXLFM7ukB1d7MUX8L5irA66k+ScuoSJq1PLhNVoFYs2j5icsElpcTxEQoS3mOmnKsTXm3LCwjDVbbyLDENspWqCk80lH7qgiB3WjdNCMasY0jwXegW6lnu6/qqB3ubHquZY38GJ5cHCaSUuP7qh1mTdzvf2u4xdqezP0RfhsnXnM/zVPIgQrNSlM5AxWvRnwEMl8HY35scL3oa2eF0xeasg7NuYW0X0CMv3B9LR+Bk/hB2v4pt69idUNiF0sckmPnhaQ7GFq4kmT7WS
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ee369b7-31a1-454a-0790-08daf9bb917a
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Jan 2023 01:22:02.0926 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PlRcdyZ8F5v8L7ctahzsbubgacmRRWvJHaPG90RVGxrN5ycnzndNQRprFuj6YAgR/Gbfu79mrOhKBu5rPyu4vw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6754
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-01-18_05,2023-01-18_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 adultscore=0 mlxscore=0 mlxlogscore=999 spamscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2212070000 definitions=main-2301190006
X-Proofpoint-ORIG-GUID: 3FHpwx8PUjyqKYWXjkIb1zXLpsyTpHUn
X-Proofpoint-GUID: 3FHpwx8PUjyqKYWXjkIb1zXLpsyTpHUn
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 19 Jan 2023 01:22:11 -0000

Hi,

> On Jan 18, 2023, at 8:31 AM, Thomas Schmitt <scdbackup@gmx.net> wrote:
>=20
> Hi,
>=20
> On Wed, 18 Jan 2023 08:23:53 +0000 Lidong Chen <lidong.chen@oracle.com> w=
rote:
>> Thomas also pointed out the issue of the potential endless
>> loops by CE. Since the sugguested fix requires a bit more
>> investigation, and as Thomas pointed out that it should be
>> handled in a separate patch, the fix is not included in this
>> this v2 patches set. Because I am not an expert, it would
>> be better that someone else can work on it. For the background
>> info and the comments, please see this email. The bottom half
>> of the email addressed the endless loop issue:
>>=20
>> https://urldefense.com/v3/__https://www.mail-archive.com/grub-devel@gnu.=
org/msg35785.html__;!!ACWV5N9M2RV99hQ!PnDkQnGTDLOfxl9IryXHlAoUSWaeNHsXVtkVb=
_R8FghhG18JFoFQGCllHBnL9fpX3MJUFMN2vjoj6pcyPqE$=20
>=20
> I had a look at Linux fs/isofs/rock.c about the handling of CE loops.
>=20
> It works with a hop counter like my current untested proposal for GRUB,
> which i made in above mail.
> But Linux is very restrictive:
>=20
>  /* Maximum number of Rock Ridge continuation entries */
>  #define RR_MAX_CE_ENTRIES 32
>  ...
>                ret =3D -EIO;
>                if (++rs->cont_loops >=3D RR_MAX_CE_ENTRIES)
>                        goto out;
>=20
> So probably my proposed limit of a million is just oversized. But i think
> that 32 would be too low.
>=20
> The Linux limit is bad news for people who want to put larger data blobs
> into SUSP controlled blocks, because the size of a continuation area is
> also restricted by Linux to a single block of 2048 bytes.
> The EIO in case of too much CE entries does not show up in the system log
> or on the terminal. Just the file is not listed and not accessible:
>=20
>  $ wc /mnt/iso/x
>  wc: /mnt/iso/x: No such file or directory
>=20
> I understand from source code and experiments that the actual maximum
> number of CE hops in Linux is 31 rather than 32.
>=20
> libisofs and xorriso are in the process of getting an adjustable curb to
> prevent the production of ISO filesystems with files which would not show
> up in Linux. I decided for 100,000 hops as hard limit but set the default
> to 31.
I am not sure I understand the hard limit vs the default in terms of checki=
ng the number of hops.
Will checking against the hard limit be enough?  Since the limit of CE hops=
 has been decided,
if the previous proposed fix still stands, I can create a patch for it. The=
 tough part for me is the
testing.=20

Regards,
Lidong
=20

> (SUSP prescribes that entries of unknown type be "ignored and skipped",
> which Linux normally does fine. Here it could do better.)
>=20
>=20
> Have a nice day :)
>=20
> Thomas
>=20


