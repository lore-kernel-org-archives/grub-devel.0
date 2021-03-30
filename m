Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRKBz-0001JG-DM
	for mharc-grub-devel@gnu.org; Tue, 30 Mar 2021 15:38:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44658)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Narendra.K@dell.com>)
 id 1lRIOr-0005Lm-JQ
 for grub-devel@gnu.org; Tue, 30 Mar 2021 13:43:35 -0400
Received: from mx0a-00154904.pphosted.com ([148.163.133.20]:23346)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Narendra.K@dell.com>)
 id 1lRIOl-0005nU-Hf
 for grub-devel@gnu.org; Tue, 30 Mar 2021 13:43:33 -0400
Received: from pps.filterd (m0170390.ppops.net [127.0.0.1])
 by mx0a-00154904.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 12UHgFvZ028809; Tue, 30 Mar 2021 13:43:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dell.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=smtpout1;
 bh=eNVrxksVZ+T2KExpYv4QGQRyTgOyjlS69XMf92XE9z4=;
 b=nBHH1DLQNFBhe182+SgrtRzr5xByKHhYO0nulMRVa/3fLTsxQ0zRqXz0GrczArCi7ZIu
 yMidS+jczxrSipC72L8SWBRc40IzMckAkm+EVXSfxZufFERvQon7x/ikmcow2h+bYW/K
 rwbhAasDfFn/qlGHKiEHbo3xRwOcaRhRaLuzREwNYeNLgJj4SxNlnBupAcxfUpm3vBDA
 Afklpcns04zgWa3TIyo7MlS5SpVmv22iS3z3plle7C1XolXAhp4k2HOIyVuTR47mPDm5
 e1dFq0EDc4Nz4ydPCR2LvgKXMZ+PXvGWIOlgMsu4/qZeiOHqsXmMeISQ9mEK1BGYGPx4 hQ== 
Received: from mx0b-00154901.pphosted.com (mx0b-00154901.pphosted.com
 [67.231.157.37])
 by mx0a-00154904.pphosted.com with ESMTP id 37kkj04fyg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 30 Mar 2021 13:43:20 -0400
Received: from pps.filterd (m0144103.ppops.net [127.0.0.1])
 by mx0b-00154901.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 12UHfGYh119534; Tue, 30 Mar 2021 13:43:19 -0400
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam08lp2045.outbound.protection.outlook.com [104.47.73.45])
 by mx0b-00154901.pphosted.com with ESMTP id 37jhkqw2ke-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 30 Mar 2021 13:43:19 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Gp3dp/t0e/lktIK1ULpllJ25QGhi6dxoSpcVZ3iUPb8E3d7qIk6AnC2bKi4GuwjjXn4H1u+m4cZoInsS6Lby+csNvhVzQhK9pr6qisTTPAaME1XuPZ/iAlX1JI3PoxVIvknN0FUU50qLX1hItgGy66TYmqlaQ8a4MSsFZ0LwK/UvBJkv1fNMyRzzVDfBIftWkrSNetz3UEBAEd7/RurFkYfkDs70W7IhRpgvdMnWHaw61C0e9kxy1j++zz3gkyowg3AAhpIK255mEShon4QO2yjfvHhiN/ieKtQEFWiofPxvlUoGdGdpo08DGBaozjGywFk2ujKtm1r8EiSskFVMJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eNVrxksVZ+T2KExpYv4QGQRyTgOyjlS69XMf92XE9z4=;
 b=Xe+xgPK7D5OZvbFh9bJIbbMy6g0BMogf33gR4Q1wkAH5PdDGMsLU/8Ig4asQOXbI3wqNHEW1EWYeTdF+kWEuhsNz8PXABoB1DQ4PdtgXza/emFvZr7ai0vN/oRDtT3PKQe9+otPvMClgB+cIvn7L99hd+mzIVlm3tYAP2+h9H5EyxF9solZCBUfINEUKI3V6x7yYH2wqX1eF6Uz85v/6DTCZO4n6SI3qTrSxGqBIPjCRVi4J5A+fp7ggufp9ZW3Ts6sWlGRu+BNjz/N43Ae3vDW9m40jJFwH5AhhmENleOYiWUe3gdHeSWyGpw8hRhj54NgLQXol/IRrAbY4qkvXQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=dell.com; dmarc=pass action=none header.from=dell.com;
 dkim=pass header.d=dell.com; arc=none
Received: from BYAPR19MB4711.namprd19.prod.outlook.com (2603:10b6:a03:9b::15)
 by BYAPR19MB2808.namprd19.prod.outlook.com (2603:10b6:a03:b0::27)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3977.29; Tue, 30 Mar
 2021 17:43:16 +0000
Received: from BYAPR19MB4711.namprd19.prod.outlook.com
 ([fe80::9c43:6339:1219:688f]) by BYAPR19MB4711.namprd19.prod.outlook.com
 ([fe80::9c43:6339:1219:688f%2]) with mapi id 15.20.3977.033; Tue, 30 Mar 2021
 17:43:16 +0000
From: "K, Narendra" <Narendra.K@dell.com>
To: Guilherme Piccoli <gpiccoli@canonical.com>, "Limonciello, Mario"
 <Mario.Limonciello@dell.com>
CC: "Barabash, Alexander" <Alexander.Barabash@dell.com>, "Engel, Amit"
 <Amit.Engel@Dell.com>, "Guilherme G. Piccoli" <kernel@gpiccoli.net>,
 "halves@canonical.com" <halves@canonical.com>, Jay Vosburgh
 <jay.vosburgh@canonical.com>, Dan Streetman <ddstreet@canonical.com>, Gavin
 Guo <gavin.guo@canonical.com>, "x86@kernel.org" <x86@kernel.org>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>, "K, Narendra"
 <Narendra.K@dell.com>
Subject: RE: Dell BIOS issue reading Disk Extended data
Thread-Topic: Dell BIOS issue reading Disk Extended data
Thread-Index: AQHW8O1kX0+QzphaaUubCsaEKvZb3Koz+nMAgEzQzwCAHGbj8A==
Date: Tue, 30 Mar 2021 17:43:16 +0000
Message-ID: <BYAPR19MB47111EEF68658E9E3B1AFED1817D9@BYAPR19MB4711.namprd19.prod.outlook.com>
References: <aa4ab0c5-76b3-7b0d-ee61-f2df4e28b689@canonical.com>
 <SA1PR19MB4926F137272CF5AB3FB788A6FAA09@SA1PR19MB4926.namprd19.prod.outlook.com>
 <CAHD1Q_ymyoN5rFmmcA4JseGsb_2sesHCwPoAcBPrdYDFvXWfGQ@mail.gmail.com>
In-Reply-To: <CAHD1Q_ymyoN5rFmmcA4JseGsb_2sesHCwPoAcBPrdYDFvXWfGQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_Enabled=True;
 MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_SiteId=945c199a-83a2-4e80-9f8c-5a91be5752dd;
 MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_Owner=Narendra_K@Dell.com;
 MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_SetDate=2021-03-30T17:43:08.6383910Z;
 MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_Name=Internal Use;
 MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_Application=Microsoft Azure
 Information Protection;
 MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_ActionId=31748dbf-239e-4c0d-85eb-eb92b8e851e8;
 MSIP_Label_7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90_Extended_MSFT_Method=Manual;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_Enabled=True;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_SiteId=945c199a-83a2-4e80-9f8c-5a91be5752dd;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_Owner=Narendra_K@Dell.com;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_SetDate=2021-03-30T17:43:08.6383910Z;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_Name=Visual Marking;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_Application=Microsoft Azure
 Information Protection;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_ActionId=31748dbf-239e-4c0d-85eb-eb92b8e851e8;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_Parent=7de70ee2-0cb4-4d60-aee5-75ef2c4c8a90;
 MSIP_Label_da6fab74-d5af-4af7-a9a4-78d84655a626_Extended_MSFT_Method=Manual
authentication-results: canonical.com; dkim=none (message not signed)
 header.d=none;canonical.com; dmarc=none action=none header.from=Dell.com;
x-originating-ip: [157.46.215.130]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: f630a993-6601-43cb-ed32-08d8f3a34c89
x-ms-traffictypediagnostic: BYAPR19MB2808:
x-ms-exchange-transport-forked: True
x-microsoft-antispam-prvs: <BYAPR19MB2808B13C4780A957B1EE7059817D9@BYAPR19MB2808.namprd19.prod.outlook.com>
x-exotenant: 2khUwGVqB6N9v58KS13ncyUmMJd8q4
x-ms-oob-tlc-oobclassifiers: OLM:10000;
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: RlIjG3poPZio+zcmOpj3QL8RxTwWCj7ESJJ8GbzVeaSCX1iCiGY+5J6koLmqhMMWajJ9pbOmNg7/PY8KpArAxZIFQbDkBIIt5uLKbWuqSsd7soWTPOlySxz5I1iyBsTpayIQch/Js3K1kB/xQjPTKMhZTqnqmoYnVaUU7kmBnlvo0YjWR9i7zxF6BqxDjIpXDo2GxDJn6DOaJ8uXepmjD1SJZ4b9w0cKVgVl9LY4tK9GNQr9O/nmbeQZaTXIBcQV4GhYncnDKjYoc86FFX3NN98u9HoGYEV8T68XGXd/e4DSLn0OPt+dn5eS+9W7MMPENIuoT9GwTuXx3aYucEB+wyjBvbHSKqvQBOBQphLqpHBzjjjmcT61cEgtPngzhN0+R7Id1k2s0SEKSfxmTGrPQdBDOUmqRryp0FVZWI299RbAMPsoCwE2t49l2wWDZf55V66SGrelt5l6TENGpvkrWf6Ci+L1hW5Or4ebE/wUQ1nuJI6/76/GwIynPXtse/zuz1sz1dAGqxrOFCFeZ3dz42DH30999BHVejqCGWnGPjVkKkBdc6/RhiePYaiJYKu3+VZoI1OpdHLk5c2xXtRoVXU+wyVYirJRt2InPmW1rVYTEtWGg9guC3PIG+HIRtkgo6/EKvsk1bwZqpIuTa1rsXvpooXz0HchneH0HR6sKHU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BYAPR19MB4711.namprd19.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(376002)(346002)(366004)(39860400002)(396003)(136003)(8676002)(33656002)(7696005)(26005)(54906003)(8936002)(66946007)(110136005)(66446008)(64756008)(76116006)(66476007)(55016002)(316002)(38100700001)(478600001)(71200400001)(107886003)(83380400001)(2906002)(4326008)(786003)(6506007)(186003)(6636002)(52536014)(9686003)(5660300002)(86362001)(66556008)(53546011);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata: =?utf-8?B?NTZDdDAwa1V5Qm84SnFET0NuN1U4Y0pJYXVwb1hSODhST29LcXZLUzZ2SjJo?=
 =?utf-8?B?SlhEUm9tQUF4MHNYamdTYmZzbzYxZktWTGJOOTdsdUFIbjBTeThXeHBXdXlw?=
 =?utf-8?B?VXJDaENBT0ZoamNSUW51RkRiemVQejJOZk1YUUZ6dHNkWWhzK1B0ZzNqRjhy?=
 =?utf-8?B?TGFPOEJTK3hLSlc1bnErK1BDWDIvclIzcitlNmgrNHNYMWJOcThxck56Z1VT?=
 =?utf-8?B?enAxd0g4ZytwdTQ4RTd2UVA0NnNhZ0Y3eGpON1lYS2YxZ2c4L01ndlo5eVY1?=
 =?utf-8?B?enNtaEZrQ3NWS1pLRmduczhnb05jN2xKenV1WktUQU1Mdk9hcDRKWTZiOC82?=
 =?utf-8?B?aFRtZ0pSQWVWcXRzTUY4SkJ1SE1mWnFqUmh2RjFWRG9qT3hWQ09RbFVvMFRW?=
 =?utf-8?B?TkNoa2dEOVI3Nkt6V0IyMEZPYTJNR0NULyt0elpkMEVndkVUQ3luMzBnTE1U?=
 =?utf-8?B?STNkbCtUaFRhN3N0VE5Va0c4MjFEOHpqbDZoWnMyKy91NjcvT3JTam5tdCto?=
 =?utf-8?B?NFROQUtNWUVyZW9JUWIwbkhYYWFqa0tER2E0cVphcXJYR09DcWJqWFA0bHdj?=
 =?utf-8?B?SklWclgxZnJPcFFwTmc1Z2RVWUVSQzg3VGx5Y3ZjTXhlcmtpb3J2SU1pbUps?=
 =?utf-8?B?TkhMcEdQKy9iR3YzSEEvSkRrQUtLd0hTOCtuVXhRWDZTbTVjNDNEWmNlS05t?=
 =?utf-8?B?dXpscVMxeCtGeGsydGlaWVloSHVKWWFNa1pJdmZCeHRuK0RoLzRqMEsvbmp2?=
 =?utf-8?B?YUJTelVkSmJacE5PRW5vZDdNejZsYTY3VFlCb1FWNHJmOFpYOHA5V2o0dldK?=
 =?utf-8?B?RFR1M2VBLzQ1eDg0K0VJdkQrQUYvOVNUVFE2T3ZYVjBkdXVWNlRQWUNCZDhE?=
 =?utf-8?B?VVpQQzVCSk9hUHF4N3lMTmdGTWthYlhWdDh4ZzBqY1FhWUdKaXJERzVrSWs2?=
 =?utf-8?B?RVh3bkp4QXluSkR6Z1lCSWExTldsYnpQY3pnVjJnb3hiRy9XaHRaUWZIR1p2?=
 =?utf-8?B?eDAwdGRhRWhCUHpSN3YrQjMrUENsaldIN2REWmtwRkppNjhzUGZtZjUyb1h0?=
 =?utf-8?B?WmlpNTV3MDNUc2pJNi9pMWpzdy9YN2VSK3QrQzN0TzFERHFwVGY1Q013Mjlw?=
 =?utf-8?B?c3BQV1VCZFdxTzlDSGkya3B2aXdnYUFzeTBVRExBUWZQQU1ZY0t3MlkzMWdj?=
 =?utf-8?B?YVlyMnBqekUyVmNlSlZjNmZhMjFscUtobnRHdnlENEFWWjB0Znd2d1MzVXM1?=
 =?utf-8?B?bnB1S0xtTjI1ZGRHaTFyQy92VUJyTTNlWmlhNi92dnN2UEcyMVAwdHhNMTNx?=
 =?utf-8?B?MHNTZWFmd2lDb3hsMldRN2t6YUFOUE5qSmQvSnZkRWZibDRueWFmZlViUkRU?=
 =?utf-8?B?S09IRWdvSUlvV3dYZkNsUUxkQUo0RmVZbUtDTVJYNUtBZlFKTHo0bEtRbDNk?=
 =?utf-8?B?MmV3THdhRnBKd1NGOVJ1V21JOWZXVUlhU254aVVZNTVldVNlakkyUlI0NmxK?=
 =?utf-8?B?dG0rUm16L1djN216SytKY0RKd2hzRHEvZlFvL05vMmRqZERqY1U1ZjEzZFdP?=
 =?utf-8?B?aExHeE5LZFJEVDA4bzI3UTVNWFdBVXJLL0ZnazB3Y2pFRitIRU1zeXIvUm42?=
 =?utf-8?B?VElhTC9qUnh3TzJEU3BKM2NORTgzKzMzYWFPV1l3RFZBOXk3QnBDNzJ0ZHg4?=
 =?utf-8?B?dEtmRC9vV3ROVVJ6Y1ZtZjNCbm9GQjM1bWR3NDNiV2dzRGQvZHFBT2VkMmZD?=
 =?utf-8?Q?YnaXRV96mS6iv60NxR0JadfnPOWORQlMFoy1eL1?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: Dell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BYAPR19MB4711.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f630a993-6601-43cb-ed32-08d8f3a34c89
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Mar 2021 17:43:16.0482 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 945c199a-83a2-4e80-9f8c-5a91be5752dd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XZxUquC5WpT9JUExuXmFcNTjT9VsMQxboGvOsL4qxvk7APnnnTyZlg/Xg+OEm0+QzcP/l39a7+eovg8vtmxD0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR19MB2808
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.369, 18.0.761
 definitions=2021-03-30_08:2021-03-30,
 2021-03-30 signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 clxscore=1011
 impostorscore=0 mlxlogscore=852 bulkscore=0 malwarescore=0 mlxscore=0
 spamscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2103250000 definitions=main-2103300128
X-Proofpoint-GUID: GDVQvD_Pxuhn5l53JIANmzbUgNY4Tqcc
X-Proofpoint-ORIG-GUID: GDVQvD_Pxuhn5l53JIANmzbUgNY4Tqcc
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=987 adultscore=0
 bulkscore=0 phishscore=0 spamscore=0 malwarescore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2103250000
 definitions=main-2103300128
Received-SPF: pass client-ip=148.163.133.20; envelope-from=Narendra.K@dell.com;
 helo=mx0a-00154904.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 30 Mar 2021 15:38:22 -0400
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
X-List-Received-Date: Tue, 30 Mar 2021 17:43:35 -0000

SW50ZXJuYWwgVXNlIC0gQ29uZmlkZW50aWFsDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0t
LS0NCj4gRnJvbTogR3VpbGhlcm1lIFBpY2NvbGkgPGdwaWNjb2xpQGNhbm9uaWNhbC5jb20+DQo+
IFNlbnQ6IEZyaWRheSwgTWFyY2ggMTIsIDIwMjEgOToxNCBQTQ0KPiBUbzogTGltb25jaWVsbG8s
IE1hcmlvOyBLLCBOYXJlbmRyYQ0KPiBDYzogQmFyYWJhc2gsIEFsZXhhbmRlcjsgRW5nZWwsIEFt
aXQ7IEd1aWxoZXJtZSBHLiBQaWNjb2xpOw0KPiBoYWx2ZXNAY2Fub25pY2FsLmNvbTsgSmF5IFZv
c2J1cmdoOyBEYW4gU3RyZWV0bWFuOyBHYXZpbiBHdW87DQo+IHg4NkBrZXJuZWwub3JnOyBncnVi
LWRldmVsQGdudS5vcmcNCj4gU3ViamVjdDogUmU6IERlbGwgQklPUyBpc3N1ZSByZWFkaW5nIERp
c2sgRXh0ZW5kZWQgZGF0YQ0KPiANCj4gDQo+IFtFWFRFUk5BTCBFTUFJTF0NCj4gDQo+IE9uIEZy
aSwgSmFuIDIyLCAyMDIxIGF0IDM6NDEgUE0gTGltb25jaWVsbG8sIE1hcmlvDQo+IDxNYXJpby5M
aW1vbmNpZWxsb0BkZWxsLmNvbT4gd3JvdGU6DQo+ID4NCj4gPiA+DQo+ID4gPiBIZWxsbyBEZWxs
IGZvbGtzLCBJJ20gR3VpbGhlcm1lIFBpY2NvbGkgZnJvbSBDYW5vbmljYWwgLSBmaXJzdCBvZg0K
PiA+ID4gYWxsLCBhcG9sb2dpZXMgZm9yIHRoZSBvdXQtb2Ytbm93aGVyZSBjb21tdW5pY2F0aW9u
LiBXZSd2ZSBiZWVuDQo+ID4gPiBpbnZlc3RpZ2F0aW5nIGFuIGlzc3VlIHRoYXQgc2VlbXMgdG8g
ZGF0ZSBsb25nIHRpbWUgYWdvLCBhbmQNCj4gPiA+IGV2ZW50dWFsbHkgd2UgY291bGQgbmFycm93
IGl0IHRvIHdoYXQgYXBwZWFycyB0byBiZSBhIERlbGwgQklPUyBidWcuDQo+ID4gPiBOb3RpY2Ug
SSdtIGFsc28gbG9vcGluZyBhIGtlcm5lbCB4ODYgTUwgYW5kIGdydWItZGV2ZWwsIGp1c3QgZm9y
IHRoZQ0KPiA+ID4gcHVycG9zZSBvZiBhcmNoaXZpbmcgc3VjaCBkaXNjdXNzaW9uIGluIHB1Ymxp
YyBsaXN0cywgdG8gaGVscCBvdGhlcnMNCj4gPiA+IHRoYXQgbWF5IGZpbmQgc3VjaCBhbiBpc3N1
ZSBpbiB0aGUgZnV0dXJlLg0KPiA+ID4NCj4gPiA+IFNpbmNlIEkgZG9uJ3QgaGF2ZSBjb250YWN0
cyBvZiBEZWxsIHJlcHJlc2VudGF0aXZlcywgSSd2ZSBqdXN0DQo+ID4gPiByYWlzZWQgYSBsaXN0
IG9mIHBlb3BsZSBmcm9tIERlbGwgY29udHJpYnV0aW5nIHRvIGtlcm5lbCBpbiB0aGUgbGFzdA0K
PiA+ID4gMiB5ZWFycyAtIG1heWJlIG9uZSBvZiB5b3UgY291bGQgcG9pbnQgbWUgdG93YXJkcyB0
aGUgcGF0aCBvZiBhDQo+ID4gPiBwcm9wZXIgY29udGFjdC9jaGFubmVsIHRvIGRpc2N1c3Mgc3Vj
aCBhbiBpc3N1ZS4gSWYgbm90LCBJJ20gc29ycnkgZm9yIHRoZQ0KPiBub2lzZS4NCj4gPiA+IExl
dCBtZSBkZXRhaWwgdGhlIHByb2JsZW0gd2UncmUgb2JzZXJ2aW5nIC0gbm90aWNlIGFsbCBvZiB0
aGlzIGlzDQo+ID4gPiBhYm91dCBsZWdhY3kgQklPUyBtb2RlLCBub3QgVUVGSS4NCj4gPg0KPiA+
IE1vc3Qgb2YgdGhlIGd1eXMgeW91IENDJ2VkIGZyb20gRGVsbCB3b3JrIG9uIGNsaWVudCByZWxh
dGVkIHRoaW5ncywNCj4gPiBub3Qgc2VydmVycy4gIFNvIEknbGwgbW92ZSBzb21lIG9mIHRoZSBj
bGllbnQgZ3V5cyBvZmYgb2YgdGhpcyB0aHJlYWQgaW50byBCQ0MuDQo+ID4gQEssIE5hcmVuZHJh
IGNhbiB5b3UgcGxlYXNlIHJhaXNlIHRoaXMgd2l0aCB0aGUgYXBwcm9wcmlhdGUgdGVhbT8NCj4g
Pg0KPiANCj4gVGhhbmtzIE1hcmlvIGFuZCBLLCBOYXJlbmRyYSAtIGRvIHdlIGhhdmUgYW55IG5l
d3MgYWJvdXQgdGhhdD8NCj4gQ2hlZXJzLA0KDQpIaSBHdWlsaGVybWUsDQoNClNvcnJ5IGZvciB0
aGUgZGVsYXkgaW4gcmVzcG9uZGluZy4gIA0KDQpJIGNoZWNrZWQgd2l0aCB0aGUgdGVhbSBhYm91
dCB0aGUgZmluZGluZ3Mgc2hhcmVkIGluIHRoaXMgdGhyZWFkLiBQbGVhc2UgZmluZCB0aGUgZGV0
YWlscyAtDQoNClRoZSBiZWhhdmlvciBzZWVtcyB0byBiZSB3b3JraW5nIGFzIGRlc2lnbmVkLiBM
ZWdhY3kgQklPUyBPcHRpb24gUk9NIGltcGxlbWVudHMgbG9naWNhbCBibG9jayBhZGRyZXNzaW5n
IHN1cHBvcnQgb25seSB1cCB0byAyVEIuIA0KVGhlIG9wdGlvbiBST00gd2lsbCByZXNwb25kIHdp
dGggMlRCIGFzIHRoZSBzaXplIHdoZW4gcXVlcmllZCBieSBJTlQxM2ggZnVuY3Rpb24gNDhoLiBG
b3IgYm9vdGluZyBmcm9tIHZvbHVtZXMgPiAyVEIsIFVFRkkgaXMgbmVlZGVkLg0KDQpXaXRoIHJl
Z2FyZHMsDQpOYXJlbmRyYSBLDQo=

