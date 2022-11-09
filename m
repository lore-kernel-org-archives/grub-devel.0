Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osjmD-0005yM-T0
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 07:01:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1osjlx-0005us-QJ
 for grub-devel@gnu.org; Wed, 09 Nov 2022 07:01:39 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1osjlu-0000SY-7q
 for grub-devel@gnu.org; Wed, 09 Nov 2022 07:01:37 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2A9AvSko005692; Wed, 9 Nov 2022 12:01:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=quicinc.com;
 h=date : from : to :
 cc : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=qcppdkim1; bh=ZG9NSfBagUtuZVHOofT7M7V8wOBCx1/K7xM5/eCsiNc=;
 b=DLwLcnueYEVxbK51FY3kAEbA+40PMCB7rWbL91g9eh5K5ZJO4couWRvYi9cKgbUb8D8G
 nsVE4hSrBgG2esOGd8yjk+iXJaLdr0qAxvGEPjZrECC+BmPL9Fw7tbUyc+p3nUgKrQsT
 GKjshL30y5L/iak7zvokGSBruwnQCy4K5+36odAiZBKpcQ2zUmnQL8vyRXjcn2ZFZTk3
 ekEKA3BSV8ggQU6fCX20RI2pd0D30fKbWVX4QVj3emvUmMWeKAkjLqdc260fq1/emrWe
 5WclZsVzzQrD9mLfWYLSxNp4GP5EDR63u7INhC9LVJQwLicWQKXXV+Lgas9rW/BdtiFd mQ== 
Received: from nasanppmta01.qualcomm.com (i-global254.qualcomm.com
 [199.106.103.254])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 3kr6qfrqur-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Nov 2022 12:01:27 +0000
Received: from nasanex01c.na.qualcomm.com (corens_vlan604_snip.qualcomm.com
 [10.53.140.1])
 by NASANPPMTA01.qualcomm.com (8.17.1.5/8.17.1.5) with ESMTPS id 2A9C1QMY007811
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 9 Nov 2022 12:01:26 GMT
Received: from qc-i7.hemma.eciton.net (10.80.80.8) by
 nasanex01c.na.qualcomm.com (10.45.79.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.986.29; Wed, 9 Nov 2022 04:01:24 -0800
Date: Wed, 9 Nov 2022 12:01:21 +0000
From: Leif Lindholm <quic_llindhol@quicinc.com>
To: Ard Biesheuvel <ardb@kernel.org>
CC: Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atishp@rivosinc.com>,
 <grub-devel@gnu.org>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>,
 Fu Wei <tekkamanninja@gmail.com>, Nikita Ermakov <arei@altlinux.org>,
 Atish Patra <atishp@atishpatra.org>, Julian
 Andres Klode <julian.klode@canonical.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
Message-ID: <Y2uWkYdGelqBQYw9@qc-i7.hemma.eciton.net>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
 <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
X-Originating-IP: [10.80.80.8]
X-ClientProxiedBy: nasanex01b.na.qualcomm.com (10.46.141.250) To
 nasanex01c.na.qualcomm.com (10.45.79.139)
X-QCInternal: smtphost
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=5800
 signatures=585085
X-Proofpoint-GUID: jF3aA38mU64f8zaBnplgZfqsTR28DnTP
X-Proofpoint-ORIG-GUID: jF3aA38mU64f8zaBnplgZfqsTR28DnTP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-09_05,2022-11-09_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 impostorscore=0 mlxscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 mlxlogscore=329
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211090092
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=quic_llindhol@quicinc.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 09 Nov 2022 12:01:39 -0000

On Wed, Nov 09, 2022 at 12:33:58 +0100, Ard Biesheuvel wrote:
> > > Can we get rid of these header definitions entirely?
> > >
> > > The only GRUB code that seems to care about the fields that are not
> > > defined in the PE/COFF spec is grub_cmd_file(), which currently parses
> > > the magic field, but given that we only support EFI boot anyway, that
> > > code should just parse the PE machine type instead.
> >
> > Right, so your patch from August dropped that check in the loader
> > itself. I missed that one.
> >
> > The drawback to that is that not all EFI executables are destined for
> > the Linux loader. So while trying to boot them using the linux loader
> > is definitely user error, that change removed a potentially useful
> > user-visible error message.
>
> The new EFI zboot images don't have the arch specific magic numbers
> either, and those are Linux images too.
>
> So pretending that Linux EFI PE/COFF images are always hybrid images
> that could also boot in bare metal mode is no longer appropriate in
> any case,

Is that true for arm32 as well?

Certainly for arm64, *a* change was needed.

> and we should really just deal with the fact that the linux
> loader and the chainloader are mostly the same thing on EFI-only
> architectures.

Architectures that only support *linux* booting via EFI.
Which arm32 isn't.

*Dealing* with that would mean merging the linux- and chain-
loaders. Not dropping sanity checks and keeping both.

The change may have been the appropriate compromise, but it wasn't
treated as one.

/
    Leif

