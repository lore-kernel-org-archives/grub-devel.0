Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C1D27C5AE59
	for <grub-devel@archiver.kernel.org>; Thu,  5 Jun 2025 13:58:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uNB6n-0000aM-I0; Thu, 05 Jun 2025 09:58:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uNB6l-0000Zz-FS
 for grub-devel@gnu.org; Thu, 05 Jun 2025 09:58:15 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uNB6j-0004bS-8z
 for grub-devel@gnu.org; Thu, 05 Jun 2025 09:58:15 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 555Atc3L029369;
 Thu, 5 Jun 2025 13:58:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=/1WdTmWJiwAjF5TISJ1/WnttqZ7pEHU2RH2+3X5my8o=; b=
 l+FqD6V0mPpf3dJ+UyltjPNWrj3UGEbbCVbPmxLLM/q45fpg5jLXfJQHMJd8tJh0
 bNupekEcstt4G5EaEplPyNkooy5Z2lIhkhWNmNrfjMq1YBu6Ogh4482fd0nLoK+Y
 kR0SSXSw8fEpCN89kwKsmbBbTTAWT5ZG7xv3PExKUYxEY6/krr01c1YWiXI/vcrt
 zBaQAVSVW7q3dCC7LVjG5vSiB1ycasuJOympfugHW+tXuIqDNZ2ha9fnCzyS1clk
 QwATNfNrMFBU1St+VLYUm1/cznzGRPI8167J2Q6YRlibUMF+E9k3Bar9vtFNdLoh
 lN3G9QoaLd73GAPR9NxzKg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 471g8cx65y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 05 Jun 2025 13:58:10 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 555DqSqk034422; Thu, 5 Jun 2025 13:57:59 GMT
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010029.outbound.protection.outlook.com [52.101.85.29])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46yr7c3t1d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 05 Jun 2025 13:57:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LW34bAs54S+XBAgKOAB4PpZpmEchtZMFt+VKMJ0ciqJcJWLIWGVp+VSZaQUnGoWxlsDXwU5FEbo3oMzpLlSIv8+vF4HAUPoQuYmoe5zE/4y93igw1MT75NJ8aUnrLbbTDjFg0pI6upWly/kwWeGUJHQS8sp+Jcl2RnW8KQQkwz0hbe76a3FBzmM1uryJoVtVWvsCHFWuSZYc0Un/peral1SW1oQrpzOMeNelAjLWvS8OBNU66mc5BUd1yIDOfcQMBZ1sJB8VDd2o7x6BFPXvsO/h/Cp5B+pWsUem6nYmQXFfuxD/GvforP7+ERviy98Igyriy4WHoJww/PDrKY//Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/1WdTmWJiwAjF5TISJ1/WnttqZ7pEHU2RH2+3X5my8o=;
 b=LSdOd6uuge0+1UHy35MPbVT5c28mZVMFa0WwP183db83M+z/bv76f25C/AArCcFU98vNlM0dVJS7/6xU0eFsdfC/RA/vz/c3yZLuVd61CfY/OpQXOpHJw1rOM9mdSzdS7pOj57bJUEd+wwCYvo991GNAaQyY6IRxknGy+We9lKUryxduyhIiPZL3Hza9izyONxvf41j48fBeJafZ2pdzWXs7GAlid95X30CHnpTLlHSgM3Dd1IuQeFYbvlMvtwkRwLqrzRqOxIEEV1VF3S2JwMHYlsK5GGAqQ27WntFAPozCU2tr33oTtW6zZ9Np1rbl7UT5Moxn3IgD6m/7gp7cVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/1WdTmWJiwAjF5TISJ1/WnttqZ7pEHU2RH2+3X5my8o=;
 b=tTJQ7r7y+6FsL6g5RKFVuWk3i3TPBrVT9rVDxRVh9FA5tk0Hgy6rugnnI9jnhD33WhWGaEUuzqaHgAnhMq5q4HrAS2HboTgU4OeK/aeG8K76rQNfLGRDYIdjaof/Ht2uhFrcYYgtjaiXDe5uG+rOSLi47uogcRgUoLYmeLp8gFQ=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by DS0PR10MB7480.namprd10.prod.outlook.com (2603:10b6:8:165::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8792.33; Thu, 5 Jun
 2025 13:57:55 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%3]) with mapi id 15.20.8813.018; Thu, 5 Jun 2025
 13:57:55 +0000
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: RE:  : Re: [PATCH v4 2/4] blsuki: Add blscfg command to parse Boot
 Loader Specification snippets
Thread-Topic: : Re: [PATCH v4 2/4] blsuki: Add blscfg command to parse Boot
 Loader Specification snippets
Thread-Index: AQHb1d9oWdqytSjw0E+0xa09aJCn87P0lxOA
Date: Thu, 5 Jun 2025 13:57:55 +0000
Message-ID: <CH3PR10MB68346F75101CEE1D878604E2BC6FA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <mailman.2919.1747831917.8051.grub-devel@gnu.org>
 <7f60d0d1dc924a12c3bfadb029356c3c@linux.ibm.com>
 <CH3PR10MB6834564CB474D40E85F36552BC6DA@CH3PR10MB6834.namprd10.prod.outlook.com>
 <68169d1c553d9f8f587318712fb60665@linux.ibm.com>
In-Reply-To: <68169d1c553d9f8f587318712fb60665@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|DS0PR10MB7480:EE_
x-ms-office365-filtering-correlation-id: 35ab0f86-f388-403c-77e6-08dda438f8ae
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|376014|366016|1800799024|38070700018;
x-microsoft-antispam-message-info: =?us-ascii?Q?tBJ43VsLnKTZ8rA4BSL6o128lyqhrrbuu/gRtQEybymL1KGwMJfjGuTqOgVx?=
 =?us-ascii?Q?LueZWX1Qq5XeKkg+F6frPVZ+7RrDcFQ/q1i38P+NKV6p2oonEI26A8HqdN7U?=
 =?us-ascii?Q?NdUQ9WQde6x+pvK7HaEJCxSC7Ui3FyMY4egm4te1prqkbZBBk1L4VZY/RI+s?=
 =?us-ascii?Q?/ozpJFJA5G6PCghuWdMSLN0X4tvNS8W8d0TQPnDeIZJNiS9+b9GpiuaqZ6Sp?=
 =?us-ascii?Q?eKYVyioL6ihKdITX+ZIg2C7ZV10cjhVofAx2r3SA7QLpeykwx942kkyJXJoX?=
 =?us-ascii?Q?CwyB9cCGR5oKGsDYaURobaYI66cZjuCCImQ9nwArz02WAJ6l4iieeoD/Q/Yv?=
 =?us-ascii?Q?PcZlFjUOcTDWlwWwzwEC1gtAOWA49o44EYUH0EvP/3+qh5QwiTh7toowecgb?=
 =?us-ascii?Q?AD9D3G9WFfTMF3u720OF/ed6QDpNm2ibwv3MMlmNvGku6P07rU9p7Obh+9pc?=
 =?us-ascii?Q?FtunrvD9KcBFHZ54LV8iw/P59AcJFpdHIzSv0Jq+orb9a6Kg5+VGxJPyu+c3?=
 =?us-ascii?Q?Q8VXD0jYRYvJ1FIXRIPdr6jyXxuAz+l5nMBYAmIeGsYn9kViA5kixzXV9p2T?=
 =?us-ascii?Q?8S427YDPs/k1VD3i4qVFIUnefTOb5bH/G7RMOumnv93ltFbGgugFTe5T05Ai?=
 =?us-ascii?Q?ciDPoBhzd7cva4NDtoHHV4tn9sYPEZvaKWBz+TZCdDUZ8ksLb66YD+JJfzcM?=
 =?us-ascii?Q?zvonX/E1jThAtPUwBap9MsyhmRLnYpeYfTXhwpxXucAf5rCW9nNEOTeFntwR?=
 =?us-ascii?Q?ARxXB4mvv1L55jj4hcNjhKntGOm+F2GKQKr6trHppiGaH1NlfzkHnkEMdQ64?=
 =?us-ascii?Q?GrDEYB6zbA4y2b632dSegFyOKjDNgXoRfe+L0CoX3sYnF1o3wiaeH/yYT4ro?=
 =?us-ascii?Q?5pOYEdGOzibGQFbTv8550WUZQWKYlppgLbxzTNkgI9L8U6UoYtXCfZE/RmfZ?=
 =?us-ascii?Q?PfBpNAjvYpLoj4X512IHktKDBMIINyQQ3C8+7j1D7IjT6oLQ4FarrZ8X1IlU?=
 =?us-ascii?Q?Z6cKnwXjvVM/sqDLkbVCYqreGGVpV7cg/GmoBUk1TL1RHe1E/Ba1U59CcKxE?=
 =?us-ascii?Q?ELdHzLTMZ6f/MChaHL+KoPmynVUZQ3EV4pVsrRD0CxJERbq2SGVF4tWOi0Y+?=
 =?us-ascii?Q?RjDpSLVNuX/OX7+G6wLcrgp2x9tqEsWYYMXBBAcQ6gT28pv/iOb0DHKW7QEB?=
 =?us-ascii?Q?Xf6U8EmwDuLJh6R6mhbHXgrpv7m1BlTpPiCA0PKi5tmR+4U4BAIvYat1vb56?=
 =?us-ascii?Q?Hf77KUMLsFtVbWhisUxaWWa12+5B0XC74uiSS/IVqar/rH6SoS56zpBhqbmb?=
 =?us-ascii?Q?uEaDYKJ5Mqvxh/pim17vMLfdUugQZCEgUE43BVm9mHcBcHcOe8aWdpdhJHbp?=
 =?us-ascii?Q?vAmjhVJeZLo0rxlO3FpUzvWjK23NkAdq70YgMhIGZC6wSbIw6nzkP4SNAOgM?=
 =?us-ascii?Q?n9AH4X8/AOQvxbTiNAXkJqArfA5Vw4MjwxZw5yCYENvizjvFYr2BYcqkTpP9?=
 =?us-ascii?Q?8jCfeIcZbdAl7Io=3D?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(38070700018); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?p7YiJSjqy8NgcclbUuJVvDfF84brfvIgW5pFYX2HHPz2l0jDUraaR6g0YLQb?=
 =?us-ascii?Q?/ck3MQFBafEahLN+8T6JhxhOxMUwgQGnWEjjMuR6OJNtMXYas879xZumNSW2?=
 =?us-ascii?Q?fX222THjH+u/OiIpvvqJWYaeGc224MOUqC2lh+TyV6fr9fyXmblq873v51Sk?=
 =?us-ascii?Q?XuWErMxUTHZlBJXfU01OsAPIpvADPt8BR0j5SvKNT0L+hcznuIROh++zC2Fo?=
 =?us-ascii?Q?L6BkRTU0PKLxpSL3ycJnnsacktLuOiDs7XklZDsZOHypuwJjHiSgRgRHYirn?=
 =?us-ascii?Q?WQdtTbFD92jMcxfdmlARFsiLNUmKUW2/hJOfuqpi6Dph2GAO5Xmrpcsk2esE?=
 =?us-ascii?Q?fMv46ZaQEzs/RisnaMkX73iKxmm6F1FTgAV/zdzNXJn9f6PoBvNxyxOv22EM?=
 =?us-ascii?Q?7Z/DUSGVKlVlW+Ds7FR/ornYX0jm6gAKzlau0KPa9r6gq3vRmI8vOT2zOXDM?=
 =?us-ascii?Q?f4PojhGaRlSaWwjXgMRoFefDju/MQuWS8fFxBNZaLvCRF6ynOYyePgtmVzT0?=
 =?us-ascii?Q?jBwHed2Bngt09O5SWBOT/kEVgwPn9qHcGTd8IdzBNOpAnm9Lj/mogK7dZT5M?=
 =?us-ascii?Q?Ep+Dv+Z6ToT3J9AyZelS4SySJZbr27e3XeV80nzFBQoM+m23Y8rbY19E6Sj1?=
 =?us-ascii?Q?0kEUNK4u5gqWjxMxjXCBgbxVKCd5GO499NSL48FUpKK6+8ECUui6UhEJYvdJ?=
 =?us-ascii?Q?uR8knrrreIjiaX/jUBHoexKomHJnk6xx9R3R7Z4tqKgxAuFG45nbY0LE5K6v?=
 =?us-ascii?Q?mnhy+R1MaBQVpilIhK1PAgutb/4dWgbUmmOcXRsoiJ4KMe7clWujY1HbL3Pf?=
 =?us-ascii?Q?bDhq+PczXSheiMfisJ77V0n3deLA9yb2Ucs9PfA+ppFcdK+/Ut6Tz1GV3BX5?=
 =?us-ascii?Q?RRPAphzQ6i6NKZa+pXwmCkN2D861BlcqxwrEIuKzTIo31d6c+ZNVgo24V3Rl?=
 =?us-ascii?Q?M03Fmb3Gp3cQ+z1RlroDEHLv86OvAdmJqDyAcKJEvQzYmUYqhQELnbefagtv?=
 =?us-ascii?Q?Ok2uY+5Sav5V0dukymWi/qUC/euzGgDVJwRWCiW9hVXnTMnoem4HHwsvXegh?=
 =?us-ascii?Q?+vP70/HWrCUbe+gectslMwbB0By5or690aKxu8P1LlXNP12H4x/OMrjh/f80?=
 =?us-ascii?Q?EiPhw6grUyo3CDPRv1aA+87UFmKU/4S9SSGXvWJ5VXWD9czFQ2QqdXSvrtyW?=
 =?us-ascii?Q?b54BVwWrgONJ+HI+D3a3A2NuH4T4n09mNBPKGqk1xKc91xMi3A4sHofp+hB+?=
 =?us-ascii?Q?3H3Ln1KYyEbE6MNmBZO59GcmbJJsLC69rkK6jBC+iwlQt7HQy+y/38Unc3h9?=
 =?us-ascii?Q?TgkCNysDt8a0VwNkXapCBKbwruH4e9gND3DDs/KQERB4TOA9ljmeNOUmuIBn?=
 =?us-ascii?Q?k3wVgQJ06rUpAa+KS+AnKbhtLlZHRWqAhq5FRa6A9M5IOVf0nYWExbjcxweC?=
 =?us-ascii?Q?AyfLSJchmXZjczzDlJswm0gReJkOCV4rtTQOqVeiKobXWIW14t0YvxRW+wDX?=
 =?us-ascii?Q?a9LAY4urmbcplc9A+se45RI79zlEZvVphDAvW1sQEqht/klrznhShlS2DUtA?=
 =?us-ascii?Q?zqFolroeoHgjPs5e67kezrEoJvoRu0NaEYr02WN+?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: bpLrcq9YSjVFtuv161JSovBcsq4BH7ZCJBc/gk69uVt6XlrS+wP3LlC15fgHYpPsKH2VXycxeu4mwSu398GXe4masV6ZO3vh8jPaOU8smZ/yCMafhMRfLlQIJfdAfm7FNyEZfUThX4GRAQlSrVjS0BjCkit1h0V2PZDM8mP2YU0PD/vrvURA4HhkRq9joV3XVmWeSBJarP9ndZbVDFYE/wwCpGPUgdfqLgrkpKHAPziOMk0evw9VYSciG6sZyZZ2dbhygyoOQC/E2wNGXqqlnVESH7bSQNEA3B66hnfxajEooQDYUHTAwBWeZ+Ot3J7lvLYnR0xNeyuQszjI77UzSuQp7ObaNZkfucVMS3Xsarz+7J4H0DRm71ookr5DwrFuO5ssmttVtckIDeVZkTk+el9xYGFqlqAET7l+yiRet3/Y4eIF89FQ8/FmViTR9WibITYLAZ8y0ALJr2RehpfMC4V+UwELJ8cSxZ3SUlhFIDr1jSRM6r97uEScoTloMX9k3O+dLDjP58xNjRngawIHHfD+igZrcu6EvM9NDXRl0gL4yR3y8sjn59yY4mkRDy+x1JhweIoksWnSAtAHRMUitxv4abbF7FpNRN+fDSaHkvY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35ab0f86-f388-403c-77e6-08dda438f8ae
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Jun 2025 13:57:55.3479 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uYy7HDhSlCFIznBdcZXL7oBO9bV2enKdR5s5FMpvwHJZWPgqTyqs3cZdRpwUk+beU+2SJW6s1UClqRiCgmdJvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7480
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-05_02,2025-06-05_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 bulkscore=0
 mlxscore=0 phishscore=0 suspectscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506050119
X-Proofpoint-GUID: XX-J7sKjDFRVdBIrhcSkuNX6F7X2zqUQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjA1MDEyMCBTYWx0ZWRfX59Ui3Fa8voxP
 uEYPn2aY24udijPlv/Gl/Xc/YBCxslMj4qhhp+9yMYjwUZ5lN1pOOkAY7Myc+enQTlEPCWjdiuz
 5R+zhXP5t4TlPtOS1aXfE/wKQgTdfC152VoV1TC4HGZru7jhNIFLoOUnyCtFdNBhcls6lSuCqm7
 pWe3rgusLuQGGC0k/A3NRwykcB3Jmn4xHBhX9IeatMwDzYkk/gY18J19jKlDxzJ+ojPPpLkROlA
 GpcYnKostqFOx17yIt4ljJlzMq1ZtX6IoENsvuieFOSXUUms42kVoFJqEoJN0IYSYC449XfFHLd
 YSrbQOXaIALdyFN1wCIDKp1EhjyqR/6DTMe6zdQN7rPdP4nili8Iouo4MokjKsY1fSLqb8ETMxY
 PEOrheD08tKtRtp37LuQ8XdLV2mvPVrmqynbWUnzUbBtFUHSBLCBeAVJcon3EL488k8PHFsQ
X-Authority-Analysis: v=2.4 cv=KaTSsRYD c=1 sm=1 tr=0 ts=6841a272 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10
 a=VnNF1IyMAAAA:8 a=mDV3o1hIAAAA:8 a=tKWuKaQ6AB2drux3qw0A:9 a=CjuIK1q_8ugA:10
 cc=ntf awl=host:13207
X-Proofpoint-ORIG-GUID: XX-J7sKjDFRVdBIrhcSkuNX6F7X2zqUQ
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Ck9uIFRodSwgSnVuZSA1LCAyMDI1IGF0IDI6MDIgQU0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gT24gMjAyNS0wNi0wNCAwMToxNywgQWxlYyBCcm93biB3
cm90ZToKPiA+IE9uIFRodSwgTWF5IDI5LCAyMDI1IGF0IDY6NTkgQU0sIEF2bmlzaCBDaG91aGFu
IDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiA+IHdyb3RlOgo+ID4+IE9uIDIwMjUtMDUtMjEgMTg6
MjEsIGdydWItZGV2ZWwtcmVxdWVzdEBnbnUub3JnIHdyb3RlOgo+IFsuLi5dCj4gPj4gPiArICAg
ICAgd2hpbGUgKCpzZXBhcmF0b3IgPT0gJyAnIHx8ICpzZXBhcmF0b3IgPT0gJ1x0Jyk7Cj4gPj4K
PiA+PiBXaGF0J3MgdGhlIHVzZSBvZiB0aGlzIHdoaWxlIGNvbmRpdGlvbj8gSXQgbWF5IHJlc3Vs
dCBpbiBhbiBpbmZpbml0ZQo+ID4+IGxvb3AuLi4KPiA+Pgo+ID4KPiA+IFRoZSBwdXJwb3NlIG9m
IHRoaXMgd2hpbGUgbG9vcCBpcyB0byByZW1vdmUgYW55IGFkZGl0aW9uYWwgc3BhY2VzIG9yCj4g
PiB0YWJzCj4gPiBzZXBhcmF0aW5nIHRoZSBrZXkgZnJvbSB0aGUgdmFsdWUuIEkgZG9uJ3QgYmVs
aWV2ZSB0aGlzIHdvdWxkIHJlc3VsdCBpbgo+ID4gYW4KPiA+IGluZmluaXRlIGxvb3AgdW5sZXNz
IHRoZSByZXN0IG9mIG1lbW9yeSB3YXMgYSBzcGFjZSBvciB0YWIuIEhvd2V2ZXIsIGFuCj4gPiBp
c3N1ZQo+ID4gSSBkbyBzZWUgaXMgd2UgYXJlbid0IGNoZWNraW5nIGlmIHRoZXJlIGlzIGEgdmFs
dWUgYWZ0ZXIgcmVtb3ZpbmcgdGhlCj4gPiBleGNlc3MKPiA+IHNwYWNlcyBhbmQgdGFicyBpbiB0
aGUgbG9vcC4gSSdsbCBmaXggdGhpcy4KPiAKPiBIaSBBbGVjLAo+IAo+IEluIG15IG9waW5pb24s
IGlmIHdlIGhhdmUgYW55IG9mIHRoZSBnaXZlbiBjb25kaXRpb24gZXZhbHVhdGVzIGFzCj4gJ1Ry
dWUnLCBpdCB3aWxsIGJlIGFuIGluZmluaXRlIGxvb3AuIFdlIGFyZSd0IGluY3JpbWluYXRpbmcg
dGhlIHBvaW50ZXIKPiBhbmQgd2Ugd2lsbCBiZSBpbiBhIGxvb3AgZm9yZXZlciBpZiAiKnNlcGFy
YXRvciA9PSAnICcgb3IgKnNlcGFyYXRvciA9PQo+ICdcdCciIGV2YWx1YXRlcyAnVHJ1ZScuCj4g
CgpIaSBBdm5pc2gsCgpGb3IgdGhlIGxvb3AsIHdlIGFyZSBpbmNyZW1lbnRpbmcgdGhlICdzZXBh
cmF0b3InIHBvaW50ZXIgYnV0IHNpbmNlIHdlIGFyZQp1c2luZyBhIGRvLXdoaWxlIGxvb3AsIGl0
J3MgaGFwcGVuaW5nIGJlZm9yZSB3ZSBjaGVjayB0aGUgZXNjYXBlIGNvbmRpdGlvbiBvZgp0aGUg
bG9vcC4KCj4gSWYgSSB1bmRlcnN0b29kIHRoZSBwdXJwb3NlIG9mIHRoaXMgbG9vcCBjb3JyZWN0
bHksIEkgd291bGQgZG8gc29tZXRoaW5nCj4gbGlrZSB0aGlzIGJlbG93Ogo+IAo+IHdoaWxlICgq
c2VwYXJhdG9yID09ICcgJyB8fCAqc2VwYXJhdG9yID09ICdcdCcpCj4gICAgewo+ICAgICAgLi4u
Cj4gICAgICBzZXBhcmF0b3IrKzsKPiAgICB9Cj4gCgpXZSBjb3VsZCB3cml0ZSBpdCB0aGlzIHdh
eSBidXQgd2Ugd291bGQgc3RpbGwgbmVlZCB0byBpbmNyZW1lbnQgdGhlICdzZXBhcmF0b3InCnBv
aW50ZXIgYmVmb3JlIGVudGVyaW5nIHRoZSBsb29wIHNpbmNlIHdlIGp1c3Qgd3JvdGUgYW4gZW5k
IG9mIHN0cmluZyBjaGFyYWN0ZXIKd2hlcmUgdGhlIHByZXZpb3VzIHNwYWNlIG9yIHRhYiB3YXMu
CgpBbGVjIEJyb3duCgo+IAo+IFRoYW5rIHlvdSEKPiAKPiBSZWdhcmRzLAo+IEF2bmlzaCBDaG91
aGFuCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
