Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNfww-0004ZP-NO
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2023 15:12:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pNfwv-0004Z9-0u
 for grub-devel@gnu.org; Thu, 02 Feb 2023 15:12:49 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pNfwn-0006Jm-M6
 for grub-devel@gnu.org; Thu, 02 Feb 2023 15:12:48 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 312IDpoJ011716; Thu, 2 Feb 2023 20:12:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=9VhouCdlR9zF6l2tN28RiqnfnGQ+SW1SZUezXgzNfJs=;
 b=AIEkEJlWKlCzCzUhx9DvQMHYosTfdcWz00N1z8CKycdu0e35wC9NKVPOGfrfbYqQBhRT
 nZ0HCEU3BuS2E5orcXVFnH496LPN+AWVj4Waptl0HWuZe4Fg2ytQz9G7xHeyDcGQAzCG
 QyO+YmksDEngZ4HrNYSDLY1fAoMky4VAxSasus6CTxFhpjmP1HYO58NAGVVf+BZW6USK
 9t4z7PHbfVuOutcET9PVm1FnhWktFYd4ud6eC9Ns3/Byvhv7/VgRNYaygtyUz9OmvjCc
 RGlHSCPaQsN+SRYqjI4Na7/CssNnUrFQmf2i/skpWyoZyHcbPSbL94eh7BUfYFeDjdWG yA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3nfkd1v9hf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Feb 2023 20:12:30 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 312JbMKf040630; Thu, 2 Feb 2023 20:12:29 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2171.outbound.protection.outlook.com [104.47.59.171])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3nct59hr59-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Feb 2023 20:12:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Y2lNUa7fqbGRdfdySYWQWq5TJ1PU3Xr7MVhXVIowE87CrXj/VjNXPtIPlKEob6tfjycVRSpfRF5LbwuyKb3n30QMa0LI0kgLMm60xQU0KCA/Pi3HXZCl+apmoXDW2iC1KdJHSOucfXVgQFT/azOSOgNMR+hW7YI3KDooLdWrmgKSI8glRenQ1AAD058hYJW1dA/GRgM48YGOMAVGxl9BoUEyeT039qdW2Gwafkt6XRiSLQ0MIWBYvEPZpP5rt6qZ4qjooncinkioTpwRn+lRubJFgTnKQsrTlUi3RFetE2oEcOBvg2IAKXLx8PZgsqp+z3nFZKGRnUv+792BBSuuNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9VhouCdlR9zF6l2tN28RiqnfnGQ+SW1SZUezXgzNfJs=;
 b=f/SfwxZfYWjBC5zW+QTTfllqkkpAIu4tUa8gXdwXmL50H7hp1ekdKUlQv8wpMQjzcmyGD8tklLOEcy1icsbTdH1c0jjRBAaBN49K2Y0QzargwjEFGQTClOZG4cD8bFIEoC49oP1f5NSroyLWf8c+EstJllmdw5P/93KuFoxgn5wlMlGAoafRi4LJdcN1aRD/2ZHKzLczS5Sy2BbFAHDnNq1zPICcyo6fjGctgIRy3ZVnfyOhbXJZNA2QLoGYio754165BtkILLjDM8zKCjIBpOlKXWDg0ODTxz3/NWNhfTCK14Dy0WH9k4d5euCKD5SCAxpbSjZzmQEd0GX50xhMPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9VhouCdlR9zF6l2tN28RiqnfnGQ+SW1SZUezXgzNfJs=;
 b=lhKg4B2YZirPjDRpfROCgX9oZ1jwErawaw17etT+lmqoMXAerCG9KV8n0Wjs7B/cBuvSWBIiJtigRL7xoark1FePuJf8qyMpUSW3RrLeIT60tSr2PVn3ws0Rk4vTxd/rB1Yu3Bh1+2LUyWlBMVFaQdWePmEQ+3R2hHOkWURXP54=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA2PR10MB4794.namprd10.prod.outlook.com (2603:10b6:806:113::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6064.28; Thu, 2 Feb
 2023 20:12:26 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff%7]) with mapi id 15.20.6086.007; Thu, 2 Feb 2023
 20:12:26 +0000
Date: Thu, 2 Feb 2023 21:12:18 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Atish Patra <atishp@rivosinc.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v7 PATCH 2/3] efi: Remove arch specific image headers for
 RISC-V & ARM64
Message-ID: <Y9wZIlLrZ2LkBG6H@tomti.i.net-space.pl>
References: <20230121011714.1617716-1-atishp@rivosinc.com>
 <20230121011714.1617716-3-atishp@rivosinc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230121011714.1617716-3-atishp@rivosinc.com>
X-ClientProxiedBy: BE1P281CA0153.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:67::19) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SA2PR10MB4794:EE_
X-MS-Office365-Filtering-Correlation-Id: 1830e1f3-13f1-4390-25b8-08db0559cd67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: F+DVPC8sAKBwkv3YQNvKUPrazW4XhdiX26KDI4kPBzP5GKbiAnw+Rxc+Y+7UNexx8dZImep4xq3QF1/v1lxhdGSwfartGcOIZeEjOpLjJl2G9xHvqT0iPw21U1Jr5BiRZA8AQo0s4CzcpJ1WomF3hf4iJ12m5gS19U4Wj4uw4HrgLd0CQUHW/8+Ad1ayrYSABMKcpu2kNbYrV1HvHZ+89dhz41uho0hZbyjoJzwcUX1KctMKSVRcTktP+1A2bw/37qPxaEZraKgFdubyw8ese3TGevIaw8Ys19w554GOuBBe+xoq6wmYoalJxSMgnkHnJppGtDcxwyDP5gEkAhmO+oFa2jCdeOuWb65xWNysM2phGne3hcmIzzUhgNRfKx1ah0nvQJs54TFD8SmKGcXBYuW1jVWU3nap6jqYF6WwCHMyHyN2R8BAMFWw66dvqB3VnrFmQf4PJzMnE4oux1w9k96iviGD2EwQNawmMdTZKdeaTn5YwgVc6+D4h+O4f/JTg5B/yJgerIqxcgbrw1VWpLPS+m81IKArZ5lCLfTz52/VH9wBaXSiW7TdiDuehlw1nBTVEuYnpCT9iYJXcl82cJ8zyK71LqlDKxh4XRietytPcIyZdfwgSrm29GfYr0wkAnzBF+krfw25ivLdUsuALOxFht9ar38XhURXVgHIs7uosRY2po3x9Kb8wdokk2k+sQDGIpMZUxV/WzzcQ5JHwp+z77gxX+56iXterUCZlNE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(346002)(366004)(396003)(376002)(39860400002)(136003)(451199018)(2906002)(44832011)(30864003)(7416002)(8936002)(5660300002)(83380400001)(66556008)(6916009)(41300700001)(8676002)(4326008)(66476007)(66946007)(6512007)(54906003)(9686003)(53546011)(86362001)(186003)(316002)(6506007)(26005)(38100700002)(6486002)(6666004)(478600001)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZbLG4QG/FDUjtyi+ZlFL/5j7ngV+ogClJylDZKvqpWo2GeFkOZn4ozii4IDI?=
 =?us-ascii?Q?5yqv43LepmyT0TcuhbG8bWwhAV7URKMPr5nHkHVjiPpTTcInac2yLJlA1be7?=
 =?us-ascii?Q?D/q/zTAn37e50CXNhj6rIlPpVDk6wd2TjS45rrAP8CkYa8SHu9lEz7nhVaB1?=
 =?us-ascii?Q?1rPK1rWHoYQ/Y3DHajz1yfdeK6UU8rTBqTcAtlXA29fHqyESo3BFRbPvm9Ej?=
 =?us-ascii?Q?Lvx2jjZLNulajuIFogm6nxm/7/824cjRF/sfzHEYmEpcwskqLJMeS/FWIy68?=
 =?us-ascii?Q?g9bV90zxTGdn2EU9UZLUNprjLaMVuyDDADsASSaSUpdFTbMz1rJEzm6T/4o3?=
 =?us-ascii?Q?3g7E/1MQ5MwrzDR779az8t+QoqjGDMXhf7cpBpJIuwsCKt/FCUm4+hUbps9n?=
 =?us-ascii?Q?htslAJf935czMLDaU8RatHsDdpiOdJHHLAvL9NEOxS+v7Fa780/dLU3xKrF0?=
 =?us-ascii?Q?y9j7b3h/lMCXVbOQxndlGzznBegTIcraBm/8OM1axO61ehu0lBcub8E8yUPR?=
 =?us-ascii?Q?01m3faGCG7wjd6mbHbtSV5PimdgtIenyjdeqQ8ojv9pZmlk2wrjehYQXlcGW?=
 =?us-ascii?Q?JOEcrUlTwcB0HSjYuyzDs+DBuaw8rwh3yv84kL/NuEIOOpnAAYU7A7ByPDbE?=
 =?us-ascii?Q?goz5eKCoFNsWbOPGwZijJb8au6igWodO/qH/mTlSVbOosZD3tcmgGfTSWtBw?=
 =?us-ascii?Q?kRAgY/AniyXftzi0MRKrYJERO8CUc7kpZRZACC0VcWT2VvsrdNwuJ6G435ZX?=
 =?us-ascii?Q?sX1uHcWUnRGYm+0HxRGIouQLOMqmKVVn/ea7fR/pNaVLAHrrtnHWKQIDBTHt?=
 =?us-ascii?Q?cH63idV6uiXSruIrAWhFPI8GGv0oMuU3k0aSm7UL0RMTPgZE7qMI6hVwy6vu?=
 =?us-ascii?Q?pW1lDkghHzN0mFHdQmJDt+097B5nZkU3cUbJi4Bpj/F81CqyuZ7WEqWNYupf?=
 =?us-ascii?Q?yNhWNeLKbVJOBazBWixjyNIQlCQyNno3q/8Lq9Ay9MQP/pz5JaaVW0Eu9HbJ?=
 =?us-ascii?Q?iLVwjEOkzLZkJKb0llbAoKiRdi+I7B2fgq7+9sPLkHu4YJDKfAK0uA0Dr7TQ?=
 =?us-ascii?Q?a+Ap9dMFdhlyd0zvvSmRSLEdRrCJ5V8kme5xSYOsnmuyGMvTd0tfbaUShHui?=
 =?us-ascii?Q?F02NH8MPa0OnpiEUpl56ZQcwU5HuFFfs2jQmb7QKjGWDyJSIBlEpBKr4Ji7a?=
 =?us-ascii?Q?QO95pcWt2DZPpdCrqiDYgnLdG5SSfdoxQIJGRwZ2GFQs3x+k53NvCy1swKSq?=
 =?us-ascii?Q?EgZrb15qfvWk0+08LqKJWZmkmTQuo/8MZrqiWmWyvjKtT8paFsgjaWUmenBt?=
 =?us-ascii?Q?OF/XdihtKjoHsI7C2r4anuRe5IVBNDDFsQ4kAWTxsEc6gLMk1I0Ii06ut+Z9?=
 =?us-ascii?Q?iU4s443ZjRLhFHNPQB7v8znpBBv7GJkNLwLm5WgD0oz/aTcRL//SfBVKtSaQ?=
 =?us-ascii?Q?c6iO5VxnMDK0RT3Iqs79O4GXM80xydsd913bv/1n6BpizK8ZUGBO+Nj4+ErX?=
 =?us-ascii?Q?qZxSdVgdqbTFujYwdhiQASseUqNoyCBQ07XAmCEeylZxuLpD5eWT5XO8PG7p?=
 =?us-ascii?Q?LKwRVlg1iATPTmglH3gTtDT7vkd0u/IR8TIXbP7ul6BfzGjUS12486yiiRSe?=
 =?us-ascii?Q?dw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?rkH74F7TkqGIu5eA5fHWdchbtgfLNFgiaU9vwQPJN6N8N0YbXKBExiUjSoCb?=
 =?us-ascii?Q?UNGRe4gPrpglVD57SQc0g4NG8WwnqiBp8sTC1LYf3QliqK+jX8W3vUnWWDml?=
 =?us-ascii?Q?jWYmZlvCxedpl4bxLvPyl32tuCT7+WLM5TRHgZGiJpAXaHlfWlA7BeekBQu8?=
 =?us-ascii?Q?OMGR389fThKxKzgusmCmVE1k7DHIyBlWpnrD7VNtev0lZI7joA4m63ZVZXRY?=
 =?us-ascii?Q?jrzKMcKRIc2v5MQkx2m3gWpG78rrvyLOszyb85bRNIAm8DRC8rxDxcAtIhhL?=
 =?us-ascii?Q?aRtq7YK4xukp6+Dk2VV+4XqDMe2451czyrFAH4YrF6FKPOCFEHqrNT7e3G8a?=
 =?us-ascii?Q?BZHhOpa9PXHHv7+NmqnQsqiYgucGB4EBKLz3Slrg1UHEgezj0LEG7WL0faP5?=
 =?us-ascii?Q?CzfvTFbGCVD0xap9vTw5Mc+8jVZ9ueXOaQUy67pNSiNrRURhJKPmzArkE7H/?=
 =?us-ascii?Q?NmqiBo+427yMK9AJiZ2TrI9eWs6Hu3/LzLyxOwrxpRzagUDHAmCmSVFYanZv?=
 =?us-ascii?Q?P6CoFWzbNfkAIPBzix1r6oYqt5Am2K4TXm13Ka7Kg8vtdyIBBLEgQhDLEMVh?=
 =?us-ascii?Q?UU63i05xa9aSfE7Xxlf+7YK4sfpBb6X9YHAIPFBwBPdZPZynMSjljGCrBgwT?=
 =?us-ascii?Q?OREnMob9zoFlMAOq/rUxbPHXgiMBUMz0fbXe0KVR6c+BM9yfI0ID3VLCX4gQ?=
 =?us-ascii?Q?hcp7babP4rGbJmqzEX7KhJkpa7cCQe2K+g8BlSrXKzNPn4thOtENKw/hX3CO?=
 =?us-ascii?Q?d+4ogjGgGrV7Xes4VVa29I2Vtvxd4f6By5vWSGHb7WTAxOg/6IKYUarJx/Hj?=
 =?us-ascii?Q?qVTND3CgI0vZY9BGK9aRi5IY/FDxslgVAyXRc1mU+E/+3qzvCz/az7DQq148?=
 =?us-ascii?Q?wciiIPwx/lXpluYmglCU0VxwlCqILQrBwjKFyAcf/pFJ9U7R/lqx/gbpv2Dq?=
 =?us-ascii?Q?0VZKQZech0mUweJ7ZolrIYKhbU7gAEKEhFIF0jcTlTiRsesswYIr/DNCNQQ/?=
 =?us-ascii?Q?RGtP?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1830e1f3-13f1-4390-25b8-08db0559cd67
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Feb 2023 20:12:26.0936 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hIabYlHOOFXsRkhgqY3i5kESXq0JnC8pnvIEDfyRSJDONIbEIyo3U5EAanY4v7JErCxZxGZhtB8tDow80H55PQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4794
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-02-02_14,2023-02-02_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 bulkscore=0
 suspectscore=0 mlxlogscore=999 mlxscore=0 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2302020180
X-Proofpoint-GUID: gj2j4ZbKgYI78_ZG8TBmLhzVdQko9JZN
X-Proofpoint-ORIG-GUID: gj2j4ZbKgYI78_ZG8TBmLhzVdQko9JZN
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 02 Feb 2023 20:12:49 -0000

On Fri, Jan 20, 2023 at 05:17:13PM -0800, Atish Patra wrote:
> The arch specific image header details are not very useful as
> most of the grub just looks at the PE/COFF spec parameters (PE32 magic
> and header offset).
>
> Remove the arch specific images headers and define a generic
> arch headers that provide enough PE/COFF fields for grub to parse kernel
> images correctly.
>
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> ---
>  grub-core/commands/file.c         |  8 +++---
>  grub-core/loader/arm64/xen_boot.c |  3 +-
>  grub-core/loader/efi/linux.c      |  1 -
>  include/grub/arm64/linux.h        | 48 -------------------------------
>  include/grub/efi/efi.h            | 11 ++++++-
>  include/grub/riscv32/linux.h      | 41 --------------------------
>  include/grub/riscv64/linux.h      | 43 ---------------------------
>  7 files changed, 15 insertions(+), 140 deletions(-)
>  delete mode 100644 include/grub/arm64/linux.h
>  delete mode 100644 include/grub/riscv32/linux.h
>  delete mode 100644 include/grub/riscv64/linux.h

Sadly this patch broke normal ARM builds. I had to apply following fix...


diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
index 9ba0e5eca..db9fdc5f2 100644
--- a/grub-core/commands/file.c
+++ b/grub-core/commands/file.c
@@ -391,7 +391,7 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, char **args)
       }
     case IS_ARM_LINUX:
       {
-	struct linux_arm_kernel_header lh;
+	struct linux_arch_kernel_header lh;

 	if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
 	  break;
diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
index f00b538eb..19ddedbc2 100644
--- a/grub-core/loader/arm/linux.c
+++ b/grub-core/loader/arm/linux.c
@@ -26,6 +26,7 @@
 #include <grub/command.h>
 #include <grub/cache.h>
 #include <grub/cpu/linux.h>
+#include <grub/efi/efi.h>
 #include <grub/lib/cmdline.h>
 #include <grub/linux.h>
 #include <grub/verify.h>
@@ -304,7 +305,7 @@ linux_boot (void)
 static grub_err_t
 linux_load (const char *filename, grub_file_t file)
 {
-  struct linux_arm_kernel_header *lh;
+  struct linux_arch_kernel_header *lh;
   int size;

   size = grub_file_size (file);
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index f38e695b1..5b8fb14e0 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -24,26 +24,6 @@

 #include <grub/efi/pe32.h>

-#define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
-
-struct linux_arm_kernel_header {
-  grub_uint32_t code0;
-  grub_uint32_t reserved1[8];
-  grub_uint32_t magic;
-  grub_uint32_t start; /* _start */
-  grub_uint32_t end;   /* _edata */
-  grub_uint32_t reserved2[3];
-  grub_uint32_t hdr_offset;
-#if defined GRUB_MACHINE_EFI
-  struct grub_pe_image_header pe_image_header;
-#endif
-};
-
-#if defined(__arm__)
-# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
-# define linux_arch_kernel_header linux_arm_kernel_header
-#endif
-
 #if defined GRUB_MACHINE_UBOOT
 # include <grub/uboot/uboot.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index b9e7f6724..329c4f9b2 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -25,13 +25,15 @@
 #include <grub/efi/api.h>
 #include <grub/efi/pe32.h>

+#define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
+
 struct linux_arch_kernel_header {
-	grub_uint32_t code0;
-	grub_uint32_t code1;
-	grub_uint64_t reserved[6];
-	grub_uint32_t reserved1;
-	grub_uint32_t hdr_offset; /* Offset of PE/COFF header */
-	struct grub_pe_image_header pe_image_header;
+  grub_uint32_t code0;
+  grub_uint32_t code1;
+  grub_uint64_t reserved[6];
+  grub_uint32_t magic;
+  grub_uint32_t hdr_offset; /* Offset of PE/COFF header */
+  struct grub_pe_image_header pe_image_header;
 };


So, final version of this patch will look like this...


From d6f32defa2523a9145fae839ebcdfff4f406dde4 Mon Sep 17 00:00:00 2001
From: Atish Patra <atishp@rivosinc.com>
Date: Fri, 20 Jan 2023 17:17:13 -0800
Subject: [PATCH 2/3] efi: Remove arch specific image headers for RISC-V &
 ARM64

The arch specific image header details are not very useful as most of
the GRUB just looks at the PE/COFF spec parameters (PE32 magic and
header offset).

Remove the arch specific images headers and define a generic arch
headers that provide enough PE/COFF fields for GRUB to parse kernel
images correctly.

Signed-off-by: Atish Patra <atishp@rivosinc.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/file.c         | 10 ++++----
 grub-core/loader/arm/linux.c      |  3 ++-
 grub-core/loader/arm64/xen_boot.c |  3 +--
 grub-core/loader/efi/linux.c      |  1 -
 include/grub/arm/linux.h          | 20 ----------------
 include/grub/arm64/linux.h        | 48 ---------------------------------------
 include/grub/efi/efi.h            | 13 ++++++++++-
 include/grub/riscv32/linux.h      | 41 ---------------------------------
 include/grub/riscv64/linux.h      | 43 -----------------------------------
 9 files changed, 20 insertions(+), 162 deletions(-)
 delete mode 100644 include/grub/arm64/linux.h
 delete mode 100644 include/grub/riscv32/linux.h
 delete mode 100644 include/grub/riscv64/linux.h

diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
index 9de00061e..db9fdc5f2 100644
--- a/grub-core/commands/file.c
+++ b/grub-core/commands/file.c
@@ -25,10 +25,10 @@
 #include <grub/i18n.h>
 #include <grub/file.h>
 #include <grub/elf.h>
+#include <grub/efi/efi.h>
 #include <grub/xen_file.h>
 #include <grub/efi/pe32.h>
 #include <grub/arm/linux.h>
-#include <grub/arm64/linux.h>
 #include <grub/i386/linux.h>
 #include <grub/xnu.h>
 #include <grub/machoload.h>
@@ -391,7 +391,7 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, char **args)
       }
     case IS_ARM_LINUX:
       {
-	struct linux_arm_kernel_header lh;
+	struct linux_arch_kernel_header lh;

 	if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
 	  break;
@@ -412,13 +412,13 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, char **args)
       }
     case IS_ARM64_LINUX:
       {
-	struct linux_arm64_kernel_header lh;
+	struct linux_arch_kernel_header lh;

 	if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
 	  break;

-	if (lh.magic ==
-	    grub_cpu_to_le32_compile_time (GRUB_LINUX_ARM64_MAGIC_SIGNATURE))
+	if (lh.pe_image_header.coff_header.machine ==
+	    grub_cpu_to_le32_compile_time (GRUB_PE32_MACHINE_ARM64))
 	  {
 	    ret = 1;
 	    break;
diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
index f00b538eb..19ddedbc2 100644
--- a/grub-core/loader/arm/linux.c
+++ b/grub-core/loader/arm/linux.c
@@ -26,6 +26,7 @@
 #include <grub/command.h>
 #include <grub/cache.h>
 #include <grub/cpu/linux.h>
+#include <grub/efi/efi.h>
 #include <grub/lib/cmdline.h>
 #include <grub/linux.h>
 #include <grub/verify.h>
@@ -304,7 +305,7 @@ linux_boot (void)
 static grub_err_t
 linux_load (const char *filename, grub_file_t file)
 {
-  struct linux_arm_kernel_header *lh;
+  struct linux_arch_kernel_header *lh;
   int size;

   size = grub_file_size (file);
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
index 763d87dcd..26e1472c9 100644
--- a/grub-core/loader/arm64/xen_boot.c
+++ b/grub-core/loader/arm64/xen_boot.c
@@ -27,7 +27,6 @@
 #include <grub/misc.h>
 #include <grub/mm.h>
 #include <grub/types.h>
-#include <grub/cpu/linux.h>
 #include <grub/efi/efi.h>
 #include <grub/efi/fdtload.h>
 #include <grub/efi/memory.h>
@@ -439,7 +438,7 @@ static grub_err_t
 grub_cmd_xen_hypervisor (grub_command_t cmd __attribute__ ((unused)),
 			 int argc, char *argv[])
 {
-  struct linux_arm64_kernel_header lh;
+  struct linux_arch_kernel_header lh;
   grub_file_t file = NULL;

   grub_dl_ref (my_mod);
diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
index 48ab34a25..15e068654 100644
--- a/grub-core/loader/efi/linux.c
+++ b/grub-core/loader/efi/linux.c
@@ -25,7 +25,6 @@
 #include <grub/loader.h>
 #include <grub/mm.h>
 #include <grub/types.h>
-#include <grub/cpu/linux.h>
 #include <grub/efi/efi.h>
 #include <grub/efi/fdtload.h>
 #include <grub/efi/memory.h>
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index f38e695b1..5b8fb14e0 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -24,26 +24,6 @@

 #include <grub/efi/pe32.h>

-#define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
-
-struct linux_arm_kernel_header {
-  grub_uint32_t code0;
-  grub_uint32_t reserved1[8];
-  grub_uint32_t magic;
-  grub_uint32_t start; /* _start */
-  grub_uint32_t end;   /* _edata */
-  grub_uint32_t reserved2[3];
-  grub_uint32_t hdr_offset;
-#if defined GRUB_MACHINE_EFI
-  struct grub_pe_image_header pe_image_header;
-#endif
-};
-
-#if defined(__arm__)
-# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
-# define linux_arch_kernel_header linux_arm_kernel_header
-#endif
-
 #if defined GRUB_MACHINE_UBOOT
 # include <grub/uboot/uboot.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
deleted file mode 100644
index 3da71a512..000000000
--- a/include/grub/arm64/linux.h
+++ /dev/null
@@ -1,48 +0,0 @@
-/*
- *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2013  Free Software Foundation, Inc.
- *
- *  GRUB is free software: you can redistribute it and/or modify
- *  it under the terms of the GNU General Public License as published by
- *  the Free Software Foundation, either version 3 of the License, or
- *  (at your option) any later version.
- *
- *  GRUB is distributed in the hope that it will be useful,
- *  but WITHOUT ANY WARRANTY; without even the implied warranty of
- *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- *  GNU General Public License for more details.
- *
- *  You should have received a copy of the GNU General Public License
- *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
- */
-
-#ifndef GRUB_ARM64_LINUX_HEADER
-#define GRUB_ARM64_LINUX_HEADER 1
-
-#include <grub/types.h>
-#include <grub/efi/pe32.h>
-
-#define GRUB_LINUX_ARM64_MAGIC_SIGNATURE 0x644d5241 /* 'ARM\x64' */
-
-/* From linux/Documentation/arm64/booting.txt */
-struct linux_arm64_kernel_header
-{
-  grub_uint32_t code0;		/* Executable code */
-  grub_uint32_t code1;		/* Executable code */
-  grub_uint64_t text_offset;    /* Image load offset */
-  grub_uint64_t res0;		/* reserved */
-  grub_uint64_t res1;		/* reserved */
-  grub_uint64_t res2;		/* reserved */
-  grub_uint64_t res3;		/* reserved */
-  grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "ARM\x64" */
-  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
-  struct grub_pe_image_header pe_image_header;
-};
-
-#if defined(__aarch64__)
-# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM64_MAGIC_SIGNATURE
-# define linux_arch_kernel_header linux_arm64_kernel_header
-#endif
-
-#endif /* ! GRUB_ARM64_LINUX_HEADER */
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index e61272de5..329c4f9b2 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -23,6 +23,18 @@
 #include <grub/types.h>
 #include <grub/dl.h>
 #include <grub/efi/api.h>
+#include <grub/efi/pe32.h>
+
+#define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
+
+struct linux_arch_kernel_header {
+  grub_uint32_t code0;
+  grub_uint32_t code1;
+  grub_uint64_t reserved[6];
+  grub_uint32_t magic;
+  grub_uint32_t hdr_offset; /* Offset of PE/COFF header */
+  struct grub_pe_image_header pe_image_header;
+};

 /* Functions.  */
 void *EXPORT_FUNC(grub_efi_locate_protocol) (grub_efi_guid_t *protocol,
@@ -101,7 +113,6 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
 #if defined(__arm__) || defined(__aarch64__) || defined(__riscv)
 void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
 grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
-#include <grub/cpu/linux.h>
 #include <grub/file.h>
 grub_err_t grub_arch_efi_linux_load_image_header(grub_file_t file,
                                                 struct linux_arch_kernel_header *lh);
diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
deleted file mode 100644
index 512b777c8..000000000
--- a/include/grub/riscv32/linux.h
+++ /dev/null
@@ -1,41 +0,0 @@
-/*
- *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2018  Free Software Foundation, Inc.
- *
- *  GRUB is free software: you can redistribute it and/or modify
- *  it under the terms of the GNU General Public License as published by
- *  the Free Software Foundation, either version 3 of the License, or
- *  (at your option) any later version.
- *
- *  GRUB is distributed in the hope that it will be useful,
- *  but WITHOUT ANY WARRANTY; without even the implied warranty of
- *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- *  GNU General Public License for more details.
- *
- *  You should have received a copy of the GNU General Public License
- *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
- */
-
-#ifndef GRUB_RISCV32_LINUX_HEADER
-#define GRUB_RISCV32_LINUX_HEADER 1
-
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
-
-/* From linux/Documentation/riscv/booting.txt */
-struct linux_riscv_kernel_header
-{
-  grub_uint32_t code0;		/* Executable code */
-  grub_uint32_t code1;		/* Executable code */
-  grub_uint64_t text_offset;	/* Image load offset */
-  grub_uint64_t res0;		/* reserved */
-  grub_uint64_t res1;		/* reserved */
-  grub_uint64_t res2;		/* reserved */
-  grub_uint64_t res3;		/* reserved */
-  grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
-  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
-};
-
-#define linux_arch_kernel_header linux_riscv_kernel_header
-
-#endif /* ! GRUB_RISCV32_LINUX_HEADER */
diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
deleted file mode 100644
index 3630c30fb..000000000
--- a/include/grub/riscv64/linux.h
+++ /dev/null
@@ -1,43 +0,0 @@
-/*
- *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2018  Free Software Foundation, Inc.
- *
- *  GRUB is free software: you can redistribute it and/or modify
- *  it under the terms of the GNU General Public License as published by
- *  the Free Software Foundation, either version 3 of the License, or
- *  (at your option) any later version.
- *
- *  GRUB is distributed in the hope that it will be useful,
- *  but WITHOUT ANY WARRANTY; without even the implied warranty of
- *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- *  GNU General Public License for more details.
- *
- *  You should have received a copy of the GNU General Public License
- *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
- */
-
-#ifndef GRUB_RISCV64_LINUX_HEADER
-#define GRUB_RISCV64_LINUX_HEADER 1
-
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
-
-#define GRUB_EFI_PE_MAGIC	0x5A4D
-
-/* From linux/Documentation/riscv/booting.txt */
-struct linux_riscv_kernel_header
-{
-  grub_uint32_t code0;		/* Executable code */
-  grub_uint32_t code1;		/* Executable code */
-  grub_uint64_t text_offset;	/* Image load offset */
-  grub_uint64_t res0;		/* reserved */
-  grub_uint64_t res1;		/* reserved */
-  grub_uint64_t res2;		/* reserved */
-  grub_uint64_t res3;		/* reserved */
-  grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
-  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
-};
-
-#define linux_arch_kernel_header linux_riscv_kernel_header
-
-#endif /* ! GRUB_RISCV64_LINUX_HEADER */
--
2.11.0


Please check I did not make any mistake. If my fix is correct then
I will push the patches with it applied.

Though even after this there is still a problem with ARM64 Linux kernel
detection code in grub-core/commands/file.c:grub_cmd_file(). The
lh.pe_image_header.coff_header.machine field can be in different
place of the PE file. I think the logic should be aligned with
grub-core/loader/efi/linux.c:grub_arch_efi_linux_load_image_header().
If you could do that it would be nice.

Daniel

