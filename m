Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDE97E7AD7A
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 17:13:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qniww-0000aN-3s; Tue, 03 Oct 2023 13:12:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qniwu-0000a4-Rk
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:44 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qniwt-0003JM-Bp
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:44 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 393DwqSd015985; Tue, 3 Oct 2023 17:12:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=XQx+t1yoVhEa7mZtlHOeJ11ORJ306c/3U57rLFH0d/k=;
 b=rJVY8v+wDUcV5wFan9rHaeoo1Pl4NlXs8qc2FxVFcDOAFm5HFkOrPCUonAihXHK2Rgj+
 Q4MbamuNcbaat/kY8pf7/QJ0ALK8vWEf9J1GhJmWrsV+lyOZv87GVf+yOVmRUhZLov78
 gqKbGANLVP58mtsU8nmS+A3/DvwQbOY4nNTsMox9YMozQ6d9rw0cWiD2vFGbfYFzgSzV
 50KplfsueU/A+/J5LnSXEqu2XQT+TzLULM21fdIohRIF+f898Kr0zIpVe5UCFFsrrUub
 A5GZeZAzIED1B7a3iM+XJN/M12JZRUOee5aWj+dSfcd0nElK3X4HWgU0SiDzWcgUNH+4 Qg== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3tebqdw9b6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:42 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 393GjrJP002847; Tue, 3 Oct 2023 17:12:41 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2107.outbound.protection.outlook.com [104.47.55.107])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3tea46ahph-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HPq+dUspf1+jqEI0IoZdKFPpuVFzRiXVDNddaWaa7UDR7yMPa4nsnszPFfEmMybgv8nq5J6A4xhXYdiWAr4GWPvgWJawy81EgqiuUc7Ma5IjpCQVRvc/UaWuhu04uP5YC8tx0oPPg6UhbOQMu0cNtgHIrzU2TvaxczJDVqokAvaO/Nee0YNcIlpiJJhPgl7ymOSDK5ONY7H3594iR0zT67kd/EaDXoOofOSG0OmzBdqj8zv2dFHGs3WHSkI+qcLR8Xc5xZ6eAhiNvDLIbJpAcVlxGW2r8XX6fliAFu6EXTvddq6Ju7/Ql+dAOL97kgvp8/1iB5BaeoWlE9i2GlIQZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XQx+t1yoVhEa7mZtlHOeJ11ORJ306c/3U57rLFH0d/k=;
 b=I6Y2UqI7ElbJAKF52JfxP2v6Vdz6DkQfsuJ3RmjhF2jS3xtIaGZn4vxQlL/hTFmurp8jBNGPfUoavRXghV3mGLDdS73Xii9BacCrBaBuEDzcZaQw6wf/gR6e9pW6LKdFQC3vBA4m3/ZVuPgJHqB/z94hhpSYaySftMIlAwy5QhnxR5tqVGCMUDKPBRSHc4vpIQuVuD+MnZV3+tKDLSawVjmqB8gWwCvuqwerI9HmMaV8T2fvPJin1kr+0UKzPvSpLiT05Obd8q50ZqngdA2YhPZgISlkjlAyIdNkryH3DDdeeeRQHr348Z+IWhwlO6kJquyFkEv4yikZ2p7E51W75w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XQx+t1yoVhEa7mZtlHOeJ11ORJ306c/3U57rLFH0d/k=;
 b=Tl9jZOP6edDOjJ/rqasqB+ZNOfyilQxAf4fDJymUmT0KBXKJiH3PQUdDCQL7hI+sDw9AHsMb5m39Y5uUfMMqkFpavccJYS6LzVu5JaHqlroVwoCpAebhjfONZNa25CdCnfm0gc5w0ZCFmHBayALk31jRCEtILkmvZbGcBZwDFJY=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV8PR10MB7968.namprd10.prod.outlook.com (2603:10b6:408:200::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 17:12:39 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6838.024; Tue, 3 Oct 2023
 17:12:39 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dfirblog@gmail.com
Subject: [SECURITY PATCH 2/6] fs/ntfs: Fix an OOB read when reading data from
 the resident $DATA attribute
Date: Tue,  3 Oct 2023 19:12:24 +0200
Message-Id: <20231003171228.17251-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
References: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::15) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV8PR10MB7968:EE_
X-MS-Office365-Filtering-Correlation-Id: 8eb7710e-f905-44fa-f734-08dbc433f263
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: v11qmnj5xupebf9WEEE/RvJYXOoSpwB1aIJpQdLgloBzmwAd6GTCkZejtdH8F5vqoYrYscMiuS0bOPWg2AKyLLxhZVRyyIxvtPpmmHJD4YENaqEMbg9hyyFwlPqWAnuElETZzoZTI8YwZauVursMDgenVKvEH5sns3SqcE2xVltgiW4rRU5iEizUiQp98LrUJV8wo9agD6OWue5eDTFl9GxwHH8Oc6jfhxpTRqyK/jvZ+LlgBhZ2ougMo9muXqKlmrZOI/1hd+nyc2J7z+af9l2ImtbiMARotseH5mofS3C25Ok5eMhNuWk/TKZ6Se9rCRD/6mGrb8tLeJi0GDzaGECCEQP8c7ZouCh5kZDv9VUcd4yW9MsPreHsBWAUIHjAgT+7CQxWNX8e9Y7ekiEj2X9hMpwNe3uPm2TzkYkgbDXiLnfwSf3/McwiBsk1K2jOOCVmkuIcizX4lXWlUCTPcbad6N6b4+iE0+ELsfhEJHEhknUe0jcfTVS9n+8+Y0HddP3q2pFvBTgQ+N4WxS0kX53VtIw/1R4N4RqKpLaJ2ccgQju8Q2DBV2JnGRL/rP87
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(136003)(346002)(396003)(376002)(39860400002)(230922051799003)(1800799009)(64100799003)(186009)(451199024)(6506007)(6666004)(478600001)(6486002)(2616005)(6512007)(26005)(1076003)(83380400001)(2906002)(6916009)(41300700001)(66556008)(44832011)(66946007)(5660300002)(8676002)(8936002)(66476007)(4326008)(36756003)(316002)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GDxbtAJFqVSV7nESVjhvpSR6n1jJimQtI4Wbu5zuavN2dfRRyzLKTdTugFF2?=
 =?us-ascii?Q?vBBQTtywJ3OGJsPYdf9hQ9gU5Hkyx98lCLAL87szLgv7UWMwz13E83CVeAn9?=
 =?us-ascii?Q?C3eG9BOFyhSvUPyruZr3YlLgkB+1lYHf4tDfTYtwcaPOr6F/zX0rc+EhV3nS?=
 =?us-ascii?Q?NtObKEiO2fx73EWEamhD25noU2aMMJzr7nTXILvuKYvKJ4k1fSCIe1l3EA63?=
 =?us-ascii?Q?OFVrb3t4rjIwdwn+Y4WTWIA1V8GrQ9TME6PESNRvp/vL61T63830o1noZtUI?=
 =?us-ascii?Q?tDRPUUVsyojdAYiAVv91h/TUoy/XN1zw6DUQyootM+BifddsGWFqWVuvojcw?=
 =?us-ascii?Q?GnKCb2Q+Yz1X2lLP2DI1PBcNQBKnx3naUkIdt+2S0849YXiiSX2jFrahs/up?=
 =?us-ascii?Q?OR7CCTIbG6p05sLCWrQzvUMtk3Ei2VgTo+BGY4/N+DY4mfQt+pehxDDfhOQg?=
 =?us-ascii?Q?mU21uZIK4C/M0+kM6aPx3QcAalx6B4Hy+z24Kgc0O7GBhE1ilDDdwvMJJhqP?=
 =?us-ascii?Q?oiSTvL263VzdXUEMwEsjdycn+eXZJyW6LY5ZP/eh8413SLSjzKY7iRcNOwK3?=
 =?us-ascii?Q?QD7j1IKAkncZYbWI1AojSMMjtG/d8O2P0ExsMqG63Ag6J5hApl6p0JAiOg78?=
 =?us-ascii?Q?c93FoUKGSEI+NBv35X3q7jUrsU3+AMp6LrPP/5mMZO5GppmVcmWrGPdVX9Ol?=
 =?us-ascii?Q?2BvzqQzTxvSnB+I2/iJIaGwal9VFftkOSMYL59m0w9RIbTGbWg3w0rguLpIJ?=
 =?us-ascii?Q?Yo5zd+N6t+qljFU/zYqCgPnFInDZJVwbfmpOEYMmCCCRgaa1C5CFp1O3/Rc0?=
 =?us-ascii?Q?8ZLIuOA6WSetwYT025RVGzq1e73We2Y7uVO3y54+HR7L7geLzmemui0RDwUx?=
 =?us-ascii?Q?Dt/rpHfbhtEZUbbHBFNuqHuHA8tAz6YHMnSbKK/Hg4F40uQZDH+SD6tyMkzn?=
 =?us-ascii?Q?AOze+QCQjJm4ZJYPk51xJByVwzVFEg8Om8Z2zJsGBUYi2UmU+sigAKyw5Whd?=
 =?us-ascii?Q?ApTkCErI5NZD6a1XrZ90uNkQFO4xDucE93bcpYPJ6tfBLnhwaaMMmI/q6BHJ?=
 =?us-ascii?Q?bDWcbWyI0ASHxcAIMpy5QuyXIPwCXJ6MquHAmW5Lbhua5R0xzQDVjrqi4x66?=
 =?us-ascii?Q?/ueY/OsFtUwwGxOe2+qbTT46FlmRaqQf4U53BTrAa9bgrAD2bgvUQvmPXeyw?=
 =?us-ascii?Q?uL/YEu9sVWNjpPVnySp0USQQ51riVaQA43ek4YG99/KYa9COfVP+v/dS3+/S?=
 =?us-ascii?Q?FPdekHY/ZQy+mfPtmkWFr89eS1cSAMgz7MXuPK8bytdKnTwJCgai64OcvzO9?=
 =?us-ascii?Q?Nr5gLMTAXDmqjiWsO9Ne9kxT1lw1r7y/STu7USfR2lg3+9WVKvJCnwnCHCPe?=
 =?us-ascii?Q?mXy92+bF/xAzFSuFNdI8wBcZb/7zGu7G6ux2+31iH+55IB5euwvPk+Md6upO?=
 =?us-ascii?Q?jUjSUpOWSf0nYYhfQXaxmbkMkEZ2VS8zQpzHpr8CdHQ+Q1z0wjGyZ5uS16eV?=
 =?us-ascii?Q?rnEXxU/JMnJsJFZ2poNRbl5q18wy2Jm5qmSG7cww67oB1Jky0rfvxrGjbbK0?=
 =?us-ascii?Q?gHoD5cIoxjmE9giefB0GxN8Egx3htsWGO9E/G1B7?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: tB//RUSTh6J3p12M+s1tI1C/iTgcBPBd8KjuthWnw85Xhfs4ntyZstsTLui6n0H6v8v9oJ6Dkin9xlVhmP2lkKEYHuFxoUSSHswnyrRu1dKLWr1aAadC9wR4p7uo5ViHxVPodvK4qP1+6LQtxHyaFnkyziKbQlhwBGoHWkMmJB9kuEtsj3ysp87KePhPti0WXLFgQtv60Wk7XJhSGEWRElD8eja6ZKZ38bcenscb44OeLY6fKgpjs+h5vVR+wpSk8b31kTPIPRKo3ITSNrFoybrc1+9TIGC2T5NsuZAWzLV6gp1u7oqPY4cCrScJHnQ8a5pbrsalWBMtmz7Z1fVoghlWgGH1VvzEMdni4j1GwYKtTfZQcJgwrB6Kutqv33TzmY8iJ+rcO4ReyEK/S7YsZ2bGakktXL0DpIQQxZgSG1vCkqbPLeIlSLam39HC0SIQ5kCA46Wb0W8H/T456krOfMPT19dHAniV5r7vhidG9DBhQkffulurB23Vipzau3yuc6t2zjreb1z2qx8+MiNiCddKR+N9zUyiJj1NaEtAzCUV/T6oCJ4epw3NVZWyef4D6rKpxHN3MvI+tIVRwOEtf/XWkURZrgX0Hq5+zDG/O8FO0rvSTYBqKYIwmoUreoi2/yckVF9GvfbgkIizsHdgOku1J7CwgdBT5arIxXkGC+pzJ8BD3vKQmZ4ffBl2iqIrS7dfYDIWI8AEaM+ZWi7Zz/Ycqvyg5ZMAngHzml7kNcE8wHLIV5zYmmwwtyndw2tS2i/t9h9KaHVwz3NyqPPeZw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8eb7710e-f905-44fa-f734-08dbc433f263
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 17:12:39.2828 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JZkizFKudAO70d09yK5JRMHqTp+GaaKvh9J59PKn2w86Jj/5wPCboRxp9J8iF5GIt5gqquPA/p4wsPQCN5nfJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7968
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-03_14,2023-10-02_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999 mlxscore=0
 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2310030130
X-Proofpoint-GUID: aMxYflOearIG71rbPvKzh-xtPUGS8u4G
X-Proofpoint-ORIG-GUID: aMxYflOearIG71rbPvKzh-xtPUGS8u4G
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKV2hlbiByZWFkaW5nIGEg
ZmlsZSBjb250YWluaW5nIHJlc2lkZW50IGRhdGEsIGkuZS4sIHRoZSBmaWxlIGRhdGEgaXMgc3Rv
cmVkIGluCnRoZSAkREFUQSBhdHRyaWJ1dGUgd2l0aGluIHRoZSBOVEZTIGZpbGUgcmVjb3JkLCBu
b3QgaW4gZXh0ZXJuYWwgY2x1c3RlcnMsCnRoZXJlIGFyZSBubyBjaGVja3MgdGhhdCB0aGlzIHJl
c2lkZW50IGRhdGEgYWN0dWFsbHkgZml0cyB0aGUgY29ycmVzcG9uZGluZwpmaWxlIHJlY29yZCBz
ZWdtZW50LgoKV2hlbiBwYXJzaW5nIGEgc3BlY2lhbGx5LWNyYWZ0ZWQgZmlsZSBzeXN0ZW0gaW1h
Z2UsIHRoZSBjdXJyZW50IE5URlMgY29kZSB3aWxsCnJlYWQgdGhlIGZpbGUgZGF0YSBmcm9tIGFu
IGFyYml0cmFyeSwgYXR0YWNrZXItY2hvc2VuIG1lbW9yeSBvZmZzZXQgYW5kIG9mCmFyYml0cmFy
eSwgYXR0YWNrZXItY2hvc2VuIGxlbmd0aC4KClRoaXMgYWxsb3dzIGFuIGF0dGFja2VyIHRvIGRp
c3BsYXkgYXJiaXRyYXJ5IGNodW5rcyBvZiBtZW1vcnksIHdoaWNoIGNvdWxkCmNvbnRhaW4gc2Vu
c2l0aXZlIGluZm9ybWF0aW9uIGxpa2UgcGFzc3dvcmQgaGFzaGVzIG9yIGV2ZW4gcGxhaW4tdGV4
dCwKb2JmdXNjYXRlZCBwYXNzd29yZHMgZnJvbSBCUyBFRkkgdmFyaWFibGVzLgoKVGhpcyBmaXgg
aW1wbGVtZW50cyBhIGNoZWNrIHRvIGVuc3VyZSB0aGF0IHJlc2lkZW50IGRhdGEgaXMgcmVhZCBm
cm9tIHRoZQpjb3JyZXNwb25kaW5nIGZpbGUgcmVjb3JkIHNlZ21lbnQgb25seS4KCkZpeGVzOiBD
VkUtMjAyMy00NjkzCgpSZXBvcnRlZC1ieTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwu
Y29tPgpTaWduZWQtb2ZmLWJ5OiBNYXhpbSBTdWhhbm92IDxkZmlyYmxvZ0BnbWFpbC5jb20+ClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdy
dWItY29yZS9mcy9udGZzLmMgfCAxMyArKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMTIg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9u
dGZzLmMgYi9ncnViLWNvcmUvZnMvbnRmcy5jCmluZGV4IGMzYzRkYjExNy4uYTY4ZTE3M2Q4IDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5jCisrKyBiL2dydWItY29yZS9mcy9udGZzLmMK
QEAgLTQwMSw3ICs0MDEsMTggQEAgcmVhZF9kYXRhIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0
LCBncnViX3VpbnQ4X3QgKnBhLCBncnViX3VpbnQ4X3QgKmRlc3QsCiAgICAgewogICAgICAgaWYg
KG9mcyArIGxlbiA+IHUzMmF0IChwYSwgMHgxMCkpCiAJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX0JBRF9GUywgInJlYWQgb3V0IG9mIHJhbmdlIik7Ci0gICAgICBncnViX21lbWNweSAoZGVz
dCwgcGEgKyB1MzJhdCAocGEsIDB4MTQpICsgb2ZzLCBsZW4pOworCisgICAgICBpZiAodTMyYXQg
KHBhLCAweDEwKSA+IChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NI
UikpCisJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJlc2lkZW50IGF0dHJp
YnV0ZSB0b28gbGFyZ2UiKTsKKworICAgICAgaWYgKHBhID49IGF0LT5tZnQtPmJ1ZiArIChhdC0+
bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUikpCisJcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJlc2lkZW50IGF0dHJpYnV0ZSBvdXQgb2YgcmFuZ2Ui
KTsKKworICAgICAgaWYgKHUxNmF0IChwYSwgMHgxNCkgKyB1MzJhdCAocGEsIDB4MTApID4KKwkg
IChncnViX2FkZHJfdCkgYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8
IEdSVUJfTlRGU19CTEtfU0hSKSAtIChncnViX2FkZHJfdCkgcGEpCisJcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9GUywgInJlc2lkZW50IGF0dHJpYnV0ZSBvdXQgb2YgcmFuZ2UiKTsK
KworICAgICAgZ3J1Yl9tZW1jcHkgKGRlc3QsIHBhICsgdTE2YXQgKHBhLCAweDE0KSArIG9mcywg
bGVuKTsKICAgICAgIHJldHVybiAwOwogICAgIH0KIAotLSAKMi4xMS4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
