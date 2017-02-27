Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciOTm-0003NU-6M
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 11:48:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50981)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1ciOTj-0003LD-PC
	for grub-devel@gnu.org; Mon, 27 Feb 2017 11:48:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1ciOTg-0006E8-NM
	for grub-devel@gnu.org; Mon, 27 Feb 2017 11:48:51 -0500
Received: from mx0a-00272701.pphosted.com ([67.231.145.144]:37243)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <skenton@ou.edu>) id 1ciOTg-0006CK-9j
	for grub-devel@gnu.org; Mon, 27 Feb 2017 11:48:48 -0500
Received: from pps.filterd (m0107984.ppops.net [127.0.0.1])
	by mx0a-00272701.pphosted.com (8.16.0.20/8.16.0.20) with SMTP id
	v1RGhXAD023828; Mon, 27 Feb 2017 10:48:45 -0600
Received: from nam02-sn1-obe.outbound.protection.outlook.com
	(mail-sn1nam02lp0016.outbound.protection.outlook.com [216.32.180.16])
	by mx0a-00272701.pphosted.com with ESMTP id 28u6dvp3by-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
	Mon, 27 Feb 2017 10:48:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=xoPm1KQ6OycXt54hvruwmL71XZQmvTZADb1C53Ko8eM=;
	b=OidiVgPaU1cAfDFxliSi02R4+x+o3GwRaSRL9IACkfdSVDANMXoIjldo+LVfALUEziktK7GehHTV/2dxhmELDHwrvM/RPhc/oYhEdw9lBCFfQBVuQfJs/XEdQW6SAomOoXKAIPvXFkegJVUNSvGFhkjWrpEy2fz/bTJSq1Bo5Vw=
Authentication-Results: ou.edu; dkim=none (message not signed)
	header.d=none;ou.edu; dmarc=none action=none header.from=ou.edu;
Received: from [192.168.1.18] (68.97.3.132) by
	MWHPR03MB2703.namprd03.prod.outlook.com (10.168.207.137) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.933.12; Mon, 27 Feb 2017 16:48:42 +0000
Subject: Re: [GRUB PARTUUID PATCH V3 4/5] Support both EFI and NT Disk
	Signature for passing to kernel as root=PARTUUID=$val
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
References: <20170227002055.5829-1-nvinson234@gmail.com>
	<20170227002055.5829-5-nvinson234@gmail.com>
	<CAEaD8JPByPuNDNRaW-YMGGQF9_W0upCE4Uda-MeMj2GCe5wi+w@mail.gmail.com>
	<6E5F97D5-FA10-425C-B947-689F284CA19B@gmail.com>
From: Steve Kenton <skenton@ou.edu>
Message-ID: <8fbdb013-96cb-f195-d9bc-d321a7378087@ou.edu>
Date: Mon, 27 Feb 2017 16:48:38 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <6E5F97D5-FA10-425C-B947-689F284CA19B@gmail.com>
Content-Type: multipart/alternative;
	boundary="------------E88BD06663260882006DE700"
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: DM5PR17CA0019.namprd17.prod.outlook.com (10.168.112.157) To
	MWHPR03MB2703.namprd03.prod.outlook.com (10.168.207.137)
X-MS-Office365-Filtering-Correlation-Id: be337d82-d34d-491e-6da5-08d45f307d47
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:MWHPR03MB2703;
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2703;
	3:9+FB49n4/NbZx5l6O6B49DXMQL+QFO91rbnzZvD5ZGN/SNKWY56XdkAprgdA+t0oNka/jTWmSWOgQtLjCDH965zHMXqrFB/qf3w5Oeuw0KjSW+aMdLFhtzgAyQpnND2wyXm+15wSEMmMYwk8aQQvI4HVs2ONhWtsd/lEDMJ7QyCgVBuHqx79t8u6CTYKr/9dACDeeb50mVsK2h385MBmTn47Ub7etpbQAvPLabA3DTtm4Ea/WdBm+oqIVWgSqb0kG1r2dJk9rZg/KhMnA+pmsw==;
	25:yrRt3bj30KSo+Gl4aIZK/a0/3Vsr4iJFaJUH/J5woxZikE0H0epRuXzvujagUWOcjm/kJSNu5aAUwFBPoLaDnxyv+ifOMoJYVghLQJjw6ox8oIFgJ70KimRiANVZGSrGE9SP9ov9UTTKXT9vNgDe6ksQL+lTEmXw7QmT573UUu9wSRLu+O9WVQLl7c8+TOwcSO162UXi21eNkvgd3K4j5jK8latGVVY0XtgZ32qeyDLWOw2mUih6Zaopw14AFa4/qPm/JuduyNMrUdT3LS7yChLf4laIMRrrvB1TbNhvRA1/vRzzuDCF+amvFMBKFkjECSovXOjryUqQRuqbXGYZ4skCHE+TJvcmxzaJp0px29DGcOznV3j5JotfszeO2fR60W9Ap9GlBdKnGxEH9XH224C5vbyprNF6dbbUCpDsVBxq5XEOckjMOow7RHIxiZ1XTFs3Kz8HYir9z061bGIing==
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2703;
	31:wbB/Y1GtrkPysAWCzAUTdo0rYi3gvfHhs11c1D/VAvfYc1kvmCAD1UQhES2hoOBLh8wIucV15nojFTPQv8vqoqmiw6L+OHImKuRCGqW/aEu08Npc3+FqBEDRm6XumcnZSUcbv304W22RTtZIz2ijaDs1qq51RJFaW3S4IkjewvsQ5F7DlWLnAGnJH09A50voLydmH1v9tBRsH4qcaR1INP9WD/NPQwWWDzJ/HgMwr1KS4g7uOmrdpA6oqofF6IQ6;
	20:1qxRbXtjog85gOQ6teR7ln0R6RguK0PaltS2zx5Wbo/IhFEn3+EBqMJGUXUJP2kK9MqNdiCiNglg0R+vZP8WAlTFeZO8uKkmqyVDqw92B20Xo6wJByoH1NRPdjC1TEChj0N0l5T+u5QGvX1boYPKPHXnkmLWj4x89HIsQYLfsCZo18NkfvhTmrJNk8ziSz1FwtS5VF2oGlEcefqQ4vkIYD1n535FP5r/g1mi1bDG9CNIFsJyDovgXrPwCl33/bYeuzlJjrO7hpxAjOYeiWzWnsYtTxqL4qMeXwvinOc9BSDS6rIV2riHRevAp9X8nvtoi4py82kIvezZkm4xYfgxQ73cC6SBzvOtzIBq3c5SKj+5argk3F+T2rO7PMCjTx/ure/8dnfzefz7B4mCuItj4yYnlnGq8mSR1kBtjdqGOgrYQCCrnnbeGDz53rB9Thgr0BfD19byT9LL3CsgwJ/7Q7XE8GqAW16+uCZN02lxLmeTImqo+OERc4iiPjYj+xUN
X-Microsoft-Antispam-PRVS: <MWHPR03MB27030EB2477F173BE4CEB223DC570@MWHPR03MB2703.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:;
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6041248)(20161123558025)(20161123564025)(20161123562025)(20161123555025)(20161123560025)(6072148);
	SRVR:MWHPR03MB2703; BCL:0; PCL:0; RULEID:; SRVR:MWHPR03MB2703; 
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2703;
	4:AUvK6BL2RLnq4LBtPWivrXCRwU5V5+CUjvDNRy9pdXlVOoKN/50RCw08IPjjBFncQMhCnDwfwRJC4Aqgwwi8Psih3wJT9lnU/9hK/J7LNsTriipPKa+4lpOzmOb2aC8fB1qWpkbPNfh+5NYcnw7T3j5O3eVGT91HVbqyrFUahtVQDgS/rfDFfnG1BWgEkPas4eruBs2v19P68owZmL6JLYPO/8VyeDJA2U1BPa6neNw2BuYB8+KjJd1sJGLZlArmHv0fM3+wGkVDRz9GCdI0nVcF6A4tpAur/VdlVueDH+zSuZ4TTpMGHRzBMIxfJSDFkUM2Poezg+m1kjtmjye9FQBrDDsOkONDMk9ZcBWOf8bLBGKO3WFd+wsQEGl9yyFWIK1SZKdqOoyvzVKdMMWl5C2TXMuDnYRy2FH1reXjJ6E/nbyTNeMAFIVrzJ6WMVjwJwtZTZo6+qsvP7JePRRb8x9sCvHjwvpMtqI8tHc/IiM8ngwSrWshIfAyAnw6Tifo2xP8v0Al+Dax+biBe1LvnjJ9+ZzeILHoirxXcm8cplmEjxQ/P+fNeTrXf6M/GTGvgERTWvUC4f2fvESW4O2FPExKwlQWYIbu1BicyQtPoas=
X-Forefront-PRVS: 02318D10FB
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(7916002)(39450400003)(69234005)(377454003)(24454002)(38730400002)(86362001)(31696002)(54896002)(6486002)(236005)(5660300001)(90366009)(65826007)(8676002)(81166006)(65806001)(84326002)(25786008)(77096006)(53546006)(33646002)(7736002)(6666003)(229853002)(2950100002)(53936002)(83506001)(6246003)(3846002)(6116002)(42186005)(50986999)(54356999)(76176999)(92566002)(93886004)(31686004)(117156001)(2906002)(75432002)(88552002)(512874002)(36756003)(66066001)(4001350100001)(64126003)(189998001)(65956001)(217873001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR03MB2703; H:[192.168.1.18];
	FPR:; SPF:None; MLV:sfv; LANG:en; 
X-Microsoft-Exchange-Diagnostics: =?us-ascii?Q?1; MWHPR03MB2703;
	23:Qf1QdLJYS/UNcIvAe0SKTxhe8JLZVJYR4QQt78cLT?=
	=?us-ascii?Q?eu2a+69XKKT4C01YjtmZVn5n1D+aOtmhsKwPNIyEPBG316ILRH4yarFq2IRU?=
	=?us-ascii?Q?ZtSV+/2c4cbztcLgk7PzxDhHTY5eUCXzpnbaDUGMKvC/iBlTjxJKzQJzI91P?=
	=?us-ascii?Q?/jUpHZTbjBwAn0retjHyTaDFGeSy8pZ8KRKrRPVAmPVeMhHsLVlRgS9NpdAc?=
	=?us-ascii?Q?flWbXmrtaGJM7MlaAoiQlL5fXXsXuqiZI0kiMYhhTs7lYnt6LwObivpeMsOo?=
	=?us-ascii?Q?UQuWY8D1iE1G7ATg9liYYjZLa+rI3pkS37Q/IypmYzjSZkG488tyFLkCL197?=
	=?us-ascii?Q?n/5q7qQtHGZTtnSE/ouvUjLK7fUWrLzBdDJdKRRN62H+T/KC8AmoC8Dppp8j?=
	=?us-ascii?Q?V86GDRDKRRodbQwOM25w2zqpPPsrKJ4T2mTHXnMOIzTYKDSO5LQ1yMLvjdZ+?=
	=?us-ascii?Q?rIVKK+jAd5uyyMtAKMpOZNizLHMQfqz8b4p/43icQGGciavP33+Up78HcCHV?=
	=?us-ascii?Q?g+/yLq8z2Ki5/ex79Bz3fJh31Njlx4fTEfAaBsjolCZg+x+6eHYr8Hn3F5oW?=
	=?us-ascii?Q?US8JUerxgGKek2Kk+ROKqXPQFwDB02vfa3XnF+kDutWBNhs/nfuACsDkvlDx?=
	=?us-ascii?Q?3+7LYdIAa9VekaH99hR+FUOmbVF5YZ7p4no2oyHVJl3/x86TZ1k1n6ZkgmGL?=
	=?us-ascii?Q?OMWajxXxGswHXEa9xqneNsc5CCmts+ia8+oaoopHv+idxAQ+09sx1B5yCJyJ?=
	=?us-ascii?Q?LqCLnsJ8mG42rmAfIYfFfsTwz74BVZMgS+nzdjMnIHvJmo/6ZXiw6i+zbzdE?=
	=?us-ascii?Q?ImLX4QmdLTOx1utS7LEm/o2yfhvZOpvdBVuTE15qKd2jRhKAbgbqLv5nRwva?=
	=?us-ascii?Q?QB8PIdhPq+z4YDIFpCSm5FZdztEUTv0IRWeCHPM0XrkS4RIyn9gDey1tYzIt?=
	=?us-ascii?Q?sorYfjKst7LXZZIZ2SUL3IpScYthBGiiWlBDXXAsnblmcwlAI52HW2ASyWiF?=
	=?us-ascii?Q?y+XUhIQC98MP2MXL1ov/KaqF8zF7NWOrKKKsDE6CP+FLnG00J8T7VliT3o9/?=
	=?us-ascii?Q?txHiZeKpC6H9h1P0u2sdBFakesLKsSjd7NPMZr/DC6Wlg2yQoL/0CnAsk15T?=
	=?us-ascii?Q?sHguvd4Om3YoEtv+vrJ5kCACzQlqG3fQ1I0XasV3Mmxanf3Yz3Wmi6N5KQI0?=
	=?us-ascii?Q?aOTihGGfhUXJIO3wdC4ABlH2Bhxev72YLNAF183A1x0q4Qq+qv1IKZSQxbkH?=
	=?us-ascii?Q?9UBqVQE0tAGommq6Fscl9oHY0xS98T8dOw0LmVc?=
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2703;
	6:w0SI9q+an4B0v2yj5Cib8bzD0a9YrWiKwMSPCEAgI0qG13b32AleUw6T5/Za2Zhg9v5LBkPRSqT0Cc16QIrsrp2168utVVFZSupzHi95zuO/5xS14tAKM3JuDpPzTsKCd/IoZO1Ff0SoAUqenI5Gdqv5EzuljHkyXAAf8FU4CfV9yYK2UYe8Jc/hPOdb+U53APPgGu1M5e/7TV2Y1k0cXtyn8qL+CKSz4hJH/Z93U9gYxmRG/k6hugkarohmhIHoGUt+1TACaCQD10nnz+SB+S7fMNSj4BiRgBqs/aFCqp8iJoB8sG8G+d4cnO7yP/fVbOme/XoP9cEwqySV3MMAji+JcKfDTfBngOE2wjtsBJ4m3YPgT1yjVizrS9iNgjU8/AVASPGgyb7/alvog64NiQ==;
	5:uZvHmwi57i3oUCfmu5qYcZwU4Vh6oTintejMpLoebvmbHGtc86oCdoEMg9Fnm+jh/Xkb2CA+8G7Y1YwZNgkpnHw7jfJ3fuf7O0bLgox3h6TmY+ioDEZUThsX2lDaVVi9VxHmeEctWiURmOfdx45tbA==;
	24:j7auhfIdrT248UvwYlDXCZ6QSttU4vLKjULouBRmQjXyala4nJlaC/MFjTwlmMu2BcWoYCID4VPvP9KFarwyhHpNAKadILsUcDJyxkemc9Q=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2703;
	7:Mi3fkU2s1Pzte6jqFhmeFuDskGDXpLopTi2wX3afuLbWLFGvMGRYEYoOqLxEP+i6HnkcX0ut9hGFESFFlCQIuVM1H6TLHMQcHYxgrkBdRsJCxgs68DxQ5ZC6Hy47M4H2nYcgPtLy1TnYIkabzcPJIOYsA/q13uQYc+vMW0ikCTcWBu9x5rXSmZX33g4bbxJD8bAOG+LvGQNFfUVoQ1Ak6aDCyRMsDv7jp98d+KQA59qbnaDmQYCiUMxXKerltMH+deT1wnY2kDHimQZ+djQN7pu5BUdYmN+lT5Z3+1GsglH/Y2vJ2KFvtLcjIiUVHlUOCrdpF7x5DlxtVRhsPqzWZg==;
	20:mBUnsj02eiJTSPUbGoE/raABrgz0ovOc2rfVpzKxb9WxY00qgJwn1aY2rUi2OdR2/z5jTWGwOwVRENrHC0zZHB/deG/bIshFHKNYb8fdf5MiBWibQBcL+6BsGgb6KDGK455uQd4p4QgNeJzELM2XSYBXZOM0xpMCCAFb0P6zeSY=
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Feb 2017 16:48:42.6641 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB2703
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2017-02-27_11:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1011 lowpriorityscore=0 impostorscore=0 adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1612050000
	definitions=main-1702270161
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 67.231.145.144
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 27 Feb 2017 16:48:53 -0000

--------------E88BD06663260882006DE700
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-00272701.pphosted.com id v1RGhXAD023828

On 02/27/2017 05:54 AM, Andrei Borzenkov wrote:

>
>
> =D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPh=
one
>
> 27 =D1=84=D0=B5=D0=B2=D1=80. 2017 =D0=B3., =D0=B2 3:35, Vladimir 'phcod=
er' Serbinenko=20
> <phcoder@gmail.com <mailto:phcoder@gmail.com>> =D0=BD=D0=B0=D0=BF=D0=B8=
=D1=81=D0=B0=D0=BB(=D0=B0):
>
>>
>>
>> On Sun, Feb 26, 2017, 16:22 Nicholas Vinson <nvinson234@gmail.com=20
>> <mailto:nvinson234@gmail.com>> wrote:
>>
>>     From: Steve Kenton <address@hidden>
>>
>> Please avoid resubmitting patches made by someone else in most cases.=20
>> It obscures proper attribution. We can review his patch in his thread
>
>
> In defense, the idea of consolidated patch series was mine, so blame=20
> me if you think it was wrong.
>
>
Yes, that is why Nick and I have been communicating/cooperating. I=20
intentionally did not incorporate his changes (which I agree with and=20
like btw) until I seemed to stop getting feedback after the nested=20
partition changes. At that point I suggested he roll it into his patch=20
set as Andrei requested. So, how to proceed? If you are unsure about=20
nested partitions, I'm sure I am clueless :-) For what it's worth, I've=20
been running with the --partuuid patches applied on the (shipping)=20
embedded linux video system which started me working on this. Just=20
trying to give something back to the community in the spirit of open sour=
ce.

FYI - Steve Kenton


--------------E88BD06663260882006DE700
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-00272701.pphosted.com id v1RGhXAD023828

<html>
  <head>
    <meta content=3D"text/html; charset=3Dutf-8" http-equiv=3D"Content-Ty=
pe">
  </head>
  <body bgcolor=3D"#FFFFFF" text=3D"#000000">
    <p>On 02/27/2017 05:54 AM, Andrei Borzenkov wrote:<br>
    </p>
    <blockquote
      cite=3D"mid:6E5F97D5-FA10-425C-B947-689F284CA19B@gmail.com"
      type=3D"cite">
      <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Du=
tf-8">
      <div><br>
        <br>
        =D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81=
 iPhone</div>
      <div><br>
        27 =D1=84=D0=B5=D0=B2=D1=80. 2017 =D0=B3., =D0=B2 3:35, Vladimir =
'phcoder' Serbinenko &lt;<a
          moz-do-not-send=3D"true" href=3D"mailto:phcoder@gmail.com">phco=
der@gmail.com</a>&gt;
        =D0=BD=D0=B0=D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0):<br>
        <br>
      </div>
      <blockquote type=3D"cite">
        <div><br>
          <br>
          <div class=3D"gmail_quote">
            <div dir=3D"ltr">On Sun, Feb 26, 2017, 16:22 Nicholas Vinson
              &lt;<a moz-do-not-send=3D"true"
                href=3D"mailto:nvinson234@gmail.com">nvinson234@gmail.com=
</a>&gt;
              wrote:<br>
            </div>
            <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0
              .8ex;border-left:1px #ccc solid;padding-left:1ex">From:
              Steve Kenton &lt;address@hidden&gt;<br class=3D"gmail_msg">
            </blockquote>
          </div>
          <div>Please avoid resubmitting patches made by someone else in
            most cases. It obscures proper attribution. We can review
            his patch in his thread</div>
        </div>
      </blockquote>
      <div><br>
      </div>
      <div><br>
      </div>
      <div>In defense, the idea of consolidated patch series was mine,
        so blame me if you think it was wrong.</div>
      <div><br>
      </div>
      <br>
    </blockquote>
    Yes, that is why Nick and I have been communicating/cooperating. I
    intentionally did not incorporate his changes (which I agree with
    and like btw) until I seemed to stop getting feedback after the
    nested partition changes. At that point I suggested he roll it into
    his patch set as Andrei requested. So, how to proceed? If you are
    unsure about nested partitions, I'm sure I am clueless :-) For what
    it's worth, I've been running with the --partuuid patches applied on
    the (shipping) embedded linux video system which started me working
    on this. Just trying to give something back to the community in the
    spirit of open source.<br>
    <br>
    FYI - Steve Kenton<br>
    <br>
  </body>
</html>

--------------E88BD06663260882006DE700--

