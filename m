Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8090C369C9
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 18:44:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5UDK-0008K5-LD; Thu, 17 Apr 2025 14:43:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u5UD9-000840-A2
 for grub-devel@gnu.org; Thu, 17 Apr 2025 14:43:44 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u5UD7-0003F6-Gm
 for grub-devel@gnu.org; Thu, 17 Apr 2025 14:43:43 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 53HGMqML004102;
 Thu, 17 Apr 2025 18:43:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=J9tnXEZwE5yC611By0Poo6dyRZ/xYfsciDJTQ8NJ5p4=; b=
 EfPDAE2Vb/8Xm8sWZrnK901NznoObC1QxR5w3zbxCXDTItHg2t2D3uNRDXC6t86m
 TICFVWvpg7cLYZZ75QRy+qpQkFtcR7B+rosdcJKHv28pQ4FiTR672mCpv33NjBEd
 /IrT5R09stcheC8EM9ou4WJR3l29u67+u2naZAjgnS2zVYz6ArmYTh/qYaShBFrT
 XkK21rke/Q45EzAlmmKVazqg7XA6o9p+9EB6DC1vT69yMt5ZPHLSVBG0xyi9LMPd
 Fw53RLYI8zAMTFs0lsyrwrdG17rnuSH9jjKcLAbo+tcsAgpiSqQkD9aY0yCxe06P
 +hOzylL2z6j06x98GSTqaw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4616uf79sn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 17 Apr 2025 18:43:23 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 53HHq7M9038800; Thu, 17 Apr 2025 18:43:22 GMT
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazlp17012035.outbound.protection.outlook.com [40.93.6.35])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 460d4ux8yb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 17 Apr 2025 18:43:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UWJkoFTWmvnKwkDrVW77R0KnIWdZ3TQWHkBlgAnZXCOpX/wKI2IbAOnRNxSkha4eQMfaG5LvilxdM1deqhr5jwGBB2APQXyZzm8DZXvvbU+4HcdAjB0jokI7+o4OpBv96P/z+uhXncsy2dLDZiHA7BneVWQ3SA6N7e2TjK9zlUXhlNsN0afXEInZX6rKaXssbEa7NgU5n5xm0KeVRgstNZMQqXCXtXuqZLe84Q7mFP85m3mEYjW6AgT0V79SZdscQXSE6v4in6YA6LdZnm0RTujJH9EFEvYpP6YGCzt4jzwDsQAjteh67AEPwF1kAdnu/dUqiCet5Ug5oBL9L8hvPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J9tnXEZwE5yC611By0Poo6dyRZ/xYfsciDJTQ8NJ5p4=;
 b=utoVIU0xAX36kYEVO3IaH98xw4lYI7124D7dDLje0AOJ/e+jmUnQRTr5cDk1sZ62M9nF5RgA57roxjHMVy5L7NE4EXeJFr6GptuPPQWxcPxwTsC9tll7HWQ9fcJ48DqTM8Ic3rAagUJXdRZ6hr2Id9HX/GZxWiHO7KESb852ke4kWerKFMUsNEoA6ioPmGUntHywj/Mfg8YtGk5voMTv3UdYxnHaNcl9IDGlILupaCJOaOb8m/GglsvOOeaodGMyUJl9lQfL3dinm5KeKwvZ01cC3K86kaEQwpAnLrCRor1yHVE8tz2nD12y+MNU2f2B9t+O8Pex+G9lAOQwqvIEPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J9tnXEZwE5yC611By0Poo6dyRZ/xYfsciDJTQ8NJ5p4=;
 b=cMy6GQkRa2EP9zkJukbwORXMktqfytEFp8/ZA6Fd2oKdeZRe4YU+JnxXeSOqC/L3HFjN5FlbN/znk5/6JMiE9u/4OKg2SRvnA8Y9Xmc9ccu6v8we/kudKHEfoLKGUqTI1IJP3F8wuf48elyWiV/waDV7aT7WHB3Fop4RDIkCg78=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS7PR10MB5038.namprd10.prod.outlook.com (2603:10b6:5:38c::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8632.35; Thu, 17 Apr
 2025 18:43:19 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8655.022; Thu, 17 Apr 2025
 18:43:19 +0000
Date: Thu, 17 Apr 2025 20:43:12 +0200
To: Neal Gompa <ngompa13@gmail.com>
Subject: Re: [PATCH v3 0/3] Add commands to load BLS and UKI files
Message-ID: <aAFLwNWBJDXIaVeW@tomti.i.net-space.pl>
References: <20250412035311.3067657-1-alec.r.brown@oracle.com>
 <CAEg-Je_g_mN-g=a5rWN5uNcPZRmne-o_HMC95ey4rAhdfKBhRg@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAEg-Je_g_mN-g=a5rWN5uNcPZRmne-o_HMC95ey4rAhdfKBhRg@mail.gmail.com>
X-ClientProxiedBy: WA0P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS7PR10MB5038:EE_
X-MS-Office365-Filtering-Correlation-Id: 60fb7fa9-ce83-4666-2384-08dd7ddfb914
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?aWZoQjhCVVY0WHdqU3p3QmlHbENRQ1IzQjJLemNra2lkZjd5S3FVMWpGd1pi?=
 =?utf-8?B?Y3Z2UXhnVTc3UjdiWWVkRDI2bWtmdUFuaWN1OTFLSGtlekNxOTVqb3FYSCtp?=
 =?utf-8?B?b3NGNllxdFZhb2tsNTdZRVpyREV4N2VzMHlWcFd0aXd5VWpicHgxQ1BtSnR2?=
 =?utf-8?B?R0RPOW56TDZ4SmZOZjJ1ZTB5VEpIM1NJNzQ4TXAwRHVjeDQreTlzSkJwdllk?=
 =?utf-8?B?eW9TM202RmhpMzQ0Szh2N0JScjlRNHlFRlBubUErTU50MGxFbFZMZDRlRnRN?=
 =?utf-8?B?UjFyZFhWTy9ZckF4VUFRbDJhaWF0Zi9Zc2J1c2NFWk5JL3dQeXdtazRDUTVw?=
 =?utf-8?B?Y2h6dFROVVdsQUM3WUp0eXdvSnRTQXR2KzhodU5Vbjg2Q1RoUzd6OWVuWFE4?=
 =?utf-8?B?RlcvYmVxM0NXOXh2Y0tRcmZ0dndPYXIvcDhuUlo3S1ZxcWdmQUhqUXQ2NXVB?=
 =?utf-8?B?c01TLzY2TlJNSFhVWHpNWVBaaElUbDBCWWROYXYvM1dIWXZIMGNRUnpOMHV2?=
 =?utf-8?B?eXJ1bC9PbW9QbllsR2c4NkxJOWlhNjBSWjlnQlJzRGRVUmxSV2N0M0FwQkNY?=
 =?utf-8?B?MFhFTll0KzFxQzhwRU1yR0FBdHF2c0E5S0hMbk50d21MOU5jd1RScHpwbjZR?=
 =?utf-8?B?VEpUcmR6UTR0eS9teWRpZUtvZWR2aEVCbUFBUTB0dlhMQkM2eHQ4Ymk2QjhS?=
 =?utf-8?B?bWdwNDMyejRuK1VIVkhFOU9Na2JFdlIrV2lFbCtVYlNXMm9Nc3hHdVd3OFpw?=
 =?utf-8?B?cGFyaVByVFdNYU1uRlhnbm96NW9NeVIwQmU1U3hIY1JabGhkUVdzYXc3bXRm?=
 =?utf-8?B?YWJzOVB2MXFYaTVEbkR2cURRM21XRyt2MUZqbHhlMFJNaVpEOHNxY0IzZWtm?=
 =?utf-8?B?dGVWZnExUnlLZWJPa1E2bmlTYkZFeEt4aXVKYm4yV1hIcjUwTXlhRFZNMXc2?=
 =?utf-8?B?cmZ4bW5EbVRoRGViMUpUSGVNa1ZiZzJlMUhXd1NnZ1dUYTJNeFNtdE9ZbXg2?=
 =?utf-8?B?K0F3Q3FhUUM0dDd4TU1yRW0wQVBMK3p1TFozV3RETnM2RVRSNndVbWd1K3hz?=
 =?utf-8?B?MlA0MitJZWxONmk3d3VscXFPdWJSaDRNaStTZkZpdDg2MmFWQUVTdHJXKytQ?=
 =?utf-8?B?c212aUZWaHMzTjBab1VKUkJwRFZlS0t6YnNhZlVSYW9QMGl1b2NBYjNvTGo4?=
 =?utf-8?B?MjdWeHFmc2dHcjV2T3hkWFU3YlRqOC90VzJBbmNxUGFqTFhDYXJ0K1gva2JG?=
 =?utf-8?B?dmpsWlBUcjFFMlhUZ3ZTbDlLZjN4VFUwWGJ5RTVUZVBhL0RFZWVkYUNOZXpS?=
 =?utf-8?B?T1V2RFJOWHZUcDRtUkgyNGJxQ0tsbUFTMUE5YkplcDlQOC9yRXROZ3o1VUk2?=
 =?utf-8?B?cGMyalJUVlBPL3NxV0pYcnkxQkdRMisxWEYrVmtkQmJPMXh2V3JTUlhBSEdh?=
 =?utf-8?B?OTdBcFkwYzhPWjk2MFFMWW9nenVRK3N0UEhuQTFFQzhNZVNranlRT0NhZkJX?=
 =?utf-8?B?NnFJWEdzTm5yellwbnZPczZrbjRUbTFjclNwSlQ2aGI4ZW11c2Qwdzk2MUtM?=
 =?utf-8?B?SFVSS09mRFFpWUdJcGhrRUpZcEFMKy9WcUpZcUQ2OE1ld3B5WS9KbDd4K20x?=
 =?utf-8?B?ZVU0cmxiaGtudEFXd28xVC8xMXpEZmxVdzczcS9rTVo5eTQvejV3VkhQUlMz?=
 =?utf-8?B?cktGbWczQnd1NzZTbnBvK2JQcUZoOEllUndPL0I4Y3hiZmpLdGdrZEVUalVI?=
 =?utf-8?B?TkNwOUN4WTA0S0x1bWpFbDhqUVNrSWZMeU5ENmdDTnNnYWlCMTlxT3dpUkp0?=
 =?utf-8?B?cDJDOGNyTzNocUE1a2VESGJyVXpVQkxiNjFGZU5JV3BlSGpvMitRa3kwcmcz?=
 =?utf-8?B?MTJyMzBCQ1p1MTBDMHRxSGxNMG1hK3A3eFdwSjRRbXdUQ2xpdTk4QlZHVTBH?=
 =?utf-8?Q?h05tg8Sa0u0=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REhQNy9vTlJxK3VBQk9FQ0I1bUZvVk90UE9hYzUrVi9DcjljRDgxVmVPMEVM?=
 =?utf-8?B?c2Q3Z2Q1OFoxT2Y2R0x1M1JBWk4yMk41YUdvVnlmWU9YVEc2a1ZmK2owa2tT?=
 =?utf-8?B?cTk5SVphSTRwNUFLR0FhRFRnUTZUNklmV3orTzNiaDk0ME9tYkFkT3F3T3BC?=
 =?utf-8?B?QVgzY1lTYlR4NXhJY3JsRk5sK2NpSURCRVZWZ2w4RXlSeTg5dHl1dGpxNURj?=
 =?utf-8?B?L3pXUUVqVmROelpUcUtMaFRtaStiZTNoUDRRNEVTTll6OFdFWjA4UHhWR1k0?=
 =?utf-8?B?QWlMWnR0TTBKVUx1MzJvMFgwN2c1bVZncGRQK0xQVC9YNXE2T0ROMVVpVEVW?=
 =?utf-8?B?T0k2U2FrT2g0dkx6MTR0RmVzZllQYm90a2RCT2RKbkpFVnpQY2ozN0FMZEQ1?=
 =?utf-8?B?K241M2RYL0RMUzJocldXcGRSUmRSK21uUzJzQmwxbDRjWkRjRGVya2xOOXI0?=
 =?utf-8?B?cWMyMzZJWURHazRNRUF0Y0VXNk1nRE44TVE0eTgxbHcrbitFbkZOMVk1LzVJ?=
 =?utf-8?B?aTVTS0FhK0lJVUFJVkduaFg1THpVZVJhUG1SYlNtdTJnSGhmMVdFUlY2aER4?=
 =?utf-8?B?SVBxblp4QzA0MkVZcURCWm5CWUJvaVdkL1dmd3NNRktpdEx1TE15cEpvYmlx?=
 =?utf-8?B?cXoxTGc1TVJ6bmFlZnh4RWV2aDJGN21WRlJrWHlITVU4NWFpRWJ6MVFqZlFw?=
 =?utf-8?B?c1JwaXpGZGdhVW80cGd0R2RqWkpzd2I1TnRTQ0JlWFdLd3dvUmZNME45TlVl?=
 =?utf-8?B?dGhSeXFJV1JRTlVDdGVpWEZJaVlTbWN4TFEzelJtaWRDdjlPd3diTnpsRjNS?=
 =?utf-8?B?WXlFMmZPMWhJMUwyaHY5ZjJUUjlTcTNiY1JBeFZrTVBERmRKNnlpNSsvZGox?=
 =?utf-8?B?RUZLSk91UTFkMThlY2ROajZXbklndCtGOS85bU1kMGlwdzhlM3VaOTVXYjNM?=
 =?utf-8?B?VitpcjR5NnM5Y2UrNXpzcTJJenpCSFBoTlFOQ1RhbkVNbEhzeUxmeks3U0I5?=
 =?utf-8?B?ODJNWkZVbktrZ3RWVzY0Nkk1UjFWR21pRGVCZUpIVjFBWGgwY0lZbWdBdWEv?=
 =?utf-8?B?OWZBTUR2N09SL2l4R0NsTVR6cVhmVkluN2RNalJPSVEySFZuWld6U3lSdDRv?=
 =?utf-8?B?ZlhSVDhjOVFQdVJWSHFWZHdNcm1iczllcWROamVYeW5CYnhrYWlHb0d2OVZk?=
 =?utf-8?B?aHpINkxlV3VtOUIzNlY2T3BUNWVtdWEvcEwyMW5nWTJqbkI3aEdFaEt1S0dq?=
 =?utf-8?B?bjNnVWJ4RGtzYlpINk8vQ2VLeGw5OGhBWUl3SnlSdlRRYVhCL2hwRmdsTWcy?=
 =?utf-8?B?TytCMTlINXMrYUZHeFBwM0pSYTI0SXBxcFdqYU9RR29CUndMU28zbEQ1M2Ew?=
 =?utf-8?B?VzkxSWkwTzhGU3AxSjZ2VGhnZVJrSFMwV1IvU2U4RDU5azZUcnRPSjRSZEIv?=
 =?utf-8?B?YmtNcVNlQTZzTHhsTXUwQUpocGl2Smp2K3JQS1dYZmlWYll5SkcvTWUxWUUv?=
 =?utf-8?B?VHlJdW9Qd0NpOEhEUGFoMFpHOEhndDB3K3l1a0JuTkdNN1VoWlR6Y3BBSzZB?=
 =?utf-8?B?bVpTaXBoK29OOEFlNW4vZ2dOaTU0dXdLdjJCTEl1Q0hTWmtFK0JYZzA0azVa?=
 =?utf-8?B?ZDdKc2tuRnE4V2VyVzdaQ2VNSVF6S1hvcW5SZjd1MWZtOEZKK1Z0N2FKQzRh?=
 =?utf-8?B?QjhGS1NuUVpwZGZ5MXZmZWFzcUYxRFdWRFg0b09MaFBLUlJac2gxUVFKZ2l1?=
 =?utf-8?B?RG05MEFyVWlEY2c2MlRDQTQ1Z0hJQ2J3NktRTHoxREgrRkpPaE1lUkY3K3Uy?=
 =?utf-8?B?N1ZZVytsbWcrR3BmTS92bGJQb0JiRlFGZVFMR3puSWJYNXNPSUJBdFZYWDVR?=
 =?utf-8?B?Q0txeGdodStrTXFuV1cybHJUZFU0ZnpETE1PNUtUQVc2ai90cnMxZVNsbEJL?=
 =?utf-8?B?TTdTNzZpMVdCOGhhTGJjVU9Jbkh0TU1sZE1laFQ4aFp4UmYyNlFwN2diblBD?=
 =?utf-8?B?N2V1blc4T1RWbXpMWWN6T1pWdE94SjdPRGI0YW9xOEtmZ1ZqdDlDWkhxTVFZ?=
 =?utf-8?B?OVJ2Q2VpczJzSFcrY0VSd29LYjAvNWdycktUWHNGdnRqRDRqQXgvRGFmUjlj?=
 =?utf-8?Q?FmuzqUBWVbHKqzQGAazG0TbBO?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 5K1q4pBrNRTQzfQ/NrwlPYXiylvpfOx11VnMrnORThlqY0hizTYPm77/G8unTRB4z6Nk1vZpi79iEOYXSUYy7vxOCoL1U/rLhlq8VEhmWx8wlW9nCF2sQbaLYHbhlLE/7j+p5J2e+EIQi1ROm64q8jDweNvfIyp470iug+wyVfAEzQdN++Z8mjg1w7SK1OqLe7tw+Vc3cem4SXlmciuum42WUsYIOAM/oKx+xgm1vdmJB7gAmEFMdAHVCI0u6HBkMUUqADXQzwwEA7BEAr51Ls7rc/CPGJ7SAvaKmzRHuey2pASy1lCDi3WVcp9ix6zpSMHlCDBFpEQn0RKe+YYCDWtb+S5LZnA2AAT44sASu2xfmqsiiVCDzIoVAenDdAekW/FLRY3zpLbKByW8Udgwn/wEM2wZ4PaTUOJAFF1j23Oz7J3d+ui0eyptQXlohtayFRnZx+J1Fy4IT71SAwTZthLLzEaYqJuAco9kCcER3NhbkRU1jdOXy7irj+jUd6LjK+Cyuf/qFLMppxFtt/odjA8apS6zaEnveqQEgLRCaHN/ITKY6+/zSrFN3mKISc1zff3SZhy9KDyuAbbCx9c/14tk0OsCwHjrHm0A905uz6E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60fb7fa9-ce83-4666-2384-08dd7ddfb914
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Apr 2025 18:43:19.3990 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lbL4oahbTV8rURaiUxuhGlIb9TF4Ao4pVz62kBTDH0HZrEif45oaH8OTZ0mlJdFMqLo7c/FHQMRXOxZMWCC55w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5038
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-17_06,2025-04-17_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 spamscore=0
 bulkscore=0 mlxscore=0 phishscore=0 malwarescore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2504170137
X-Proofpoint-GUID: 7QA59OWKbExTOY1uVIyLGqtX6o5RoYxb
X-Proofpoint-ORIG-GUID: 7QA59OWKbExTOY1uVIyLGqtX6o5RoYxb
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 jan.setjeeilers@oracle.com, mate.kukri@canonical.com, pjones@redhat.com,
 ross.philipson@oracle.com, 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBcHIgMTcsIDIwMjUgYXQgMDc6Mzc6MTNBTSAtMDQwMCwgTmVhbCBHb21wYSB3cm90
ZToKPiBPbiBGcmksIEFwciAxMSwgMjAyNSBhdCAxMTo1NeKAr1BNIEFsZWMgQnJvd24gdmlhIEdy
dWItZGV2ZWwKPiA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPiA+Cj4gPiB2MzoKPiA+ICAt
IEFkZGVkIC0tZW5hYmxlLWZhbGxiYWNrIG9wdGlvbiB0byBjaGVjayB0aGUgZGVmYXVsdCBkaXJl
Y3RvcnkgaWYgdGhlIC0tcGF0aAo+ID4gICAgb3B0aW9uIGlzbid0IGFibGUgdG8gZmluZCBlbnRy
aWVzLgo+ID4gIC0gQWRkZWQgdGhlIGZ1bmN0aW9uIGJsc3VraV9zZXRfZmluZF9lbnRyeV9pbmZv
KCkgdG8gaGVscCBzZXQgdGhlIHBhdGggYW5kCj4gPiAgICBkZXZpY2Ugb2YgQkxTIGFuZCBVS0kg
ZW50cmllcy4KPiA+ICAtIFJlbW92ZWQgZ3J1Yl9zdHJjaHIgdXNlcyBpbiB1a2lfcmVhZF9vc3Jl
bCgpLgo+ID4gIC0gQ29udmVydGVkIHRoZSBzdGF0aWMgdmFyaWFibGUgImNtZF90eXBlIiBpbnRv
IGEgcGFyYW1ldGVyIGFuZCBhZGRlZCBlbnVtcy4KPiA+ICAtIEZpeGVkIGltcHJvcGVyIGhhbmRs
aW5nIG9mIHRoZSBvdXRwdXQgb2YKPiA+ICAgIGdydWJfbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2
ZV90b19pdHNfcm9vdCgpLgo+ID4KPiA+IFRoaXMgcGF0Y2ggc2V0IGlzIGludHJvZHVjaW5nIEJv
b3RMb2FkZXJTcGVjIHN1cHBvcnQgdG8gdXBzdHJlYW0gR1JVQiBmcm9tCj4gPiBGZWRvcmEgR1JV
Qi4gSSd2ZSBhbHNvIGFkZGVkIGEgdWtpIGNvbW1hbmQgdG8gbG9hZCBVbmlmaWVkIEtlcm5lbCBJ
bWFnZXMgc2luY2UKPiA+IGl0IHNoYXJlcyBzaW1pbGFyIGNvZGUgdG8gbG9hZGluZyBCTFMgY29u
ZmlnIGZpbGVzLgo+ID4KPiA+IEFsZWMgQnJvd24KPiA+Cj4gPiBBbGVjIEJyb3duICgxKToKPiA+
ICAgICAgIGJsc3VraTogQWRkIHVraSBjb21tYW5kIHRvIGxvYWQgVW5pZmllZCBLZXJuZWwgSW1h
Z2UgZW50cmllcwo+ID4KPiA+IFBldGVyIEpvbmVzICgxKToKPiA+ICAgICAgIGJsc3VraTogQWRk
IGJsc2NmZyBjb21tYW5kIHRvIHBhcnNlIEJvb3QgTG9hZGVyIFNwZWNpZmljYXRpb24gc25pcHBl
dHMKPiA+Cj4gPiBSb2JiaWUgSGFyd29vZCAoMSk6Cj4gPiAgICAgICBibHN1a2k6IENoZWNrIGZv
ciBtb3VudGVkIC9ib290IGluIGVtdQo+Cj4gSSBub3RpY2VkIGluIHlvdXIgcGF0Y2ggc2V0IHRo
YXQgeW91IGhhdmVuJ3QgZG9uZSB0aGUgcmVxdWlyZWQgIkZyb206Igo+IG92ZXJyaWRlcyB0byBt
YWludGFpbiBhdXRob3JzaGlwIHdoZW4gdGhlc2UgYXJlIGFwcGxpZWQgdG8gZ2l0LiBDb3VsZAo+
IHlvdSBmaXggdGhhdCB1cD8gQWxzbyB3aXRoIHBhdGNoZXMgd2l0aCBtdWx0aXBsZSBzZWNvbmRh
cnkgYXV0aG9ycyBvcgoKWWVhaCwgdGhlICJGcm9tOiIgdGhpbmcgaGFzIHRvIGJlIGZpeGVkLgoK
PiBpZiB5b3UndmUgZG9uZSBzdWJzdGFudGlhbCBjbGVhbnVwLCBjb3VsZCB5b3UgcGxlYXNlIGFk
ZCB0aGUKPiBhcHByb3ByaWF0ZSAiQ28tYXV0aG9yZWQtYnk6IiBzdGFuemFzPwoKV2UgdXNlIFNP
QiBvbmx5IG5vdy4KClRoYW5rcyBmb3IgdGhlIGNvbW1lbnRzIQoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
