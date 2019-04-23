Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hIwpi-00032s-HO
	for mharc-grub-devel@gnu.org; Tue, 23 Apr 2019 10:55:42 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hIwph-00031j-0D
	for grub-devel@gnu.org; Tue, 23 Apr 2019 10:55:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hIwpf-0007Ks-1K
	for grub-devel@gnu.org; Tue, 23 Apr 2019 10:55:40 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:34466)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hIwpd-0007Hn-JO; Tue, 23 Apr 2019 10:55:38 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3NEiUJX135948; Tue, 23 Apr 2019 14:55:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=S8BwcMJa43e1UzpPrSMRlqpyVR7ALhKxahofm2rmcxg=;
	b=4IuKTZj3IMiJbziWjuJCkuA75RTvqDtSk+Dk97ubkKeSWj1aYEW77Av+efWAi3Z012Dq
	gNRkMLkXCRt/PyKEB//OSoTwZM3xKt3MkbVagz5ysSZM+RDz6QzkyL03Lxkf9836KXLa
	1XwM9oleHCqdct/cfueHRv0H3zjNdqBVurZBz0n6ytJvKfu7AtXXeVmn5HFKkAjTX9YU
	U/YRQ2WDXieakC6FrAVIKm6EzfXa4i0IvRXZlN06Io9DUJhE41zcZgphisrQa3mPY4lc
	nfcEmM6pBTB3kJVvj0mrfHTb0/1v15vcAj61bS1LzHFw7VNwdHbjxSLeqAiE9V6w002p
	Xw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
	by aserp2130.oracle.com with ESMTP id 2ryrxcvy4t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 23 Apr 2019 14:55:20 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
	by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3NEtH7N031107; Tue, 23 Apr 2019 14:55:19 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userp3030.oracle.com with ESMTP id 2ryrhs40fu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 23 Apr 2019 14:55:19 +0000
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x3NEtG2m023948;
	Tue, 23 Apr 2019 14:55:16 GMT
Received: from tomti.i.net-space.pl (/10.175.187.119)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 23 Apr 2019 07:55:16 -0700
Date: Tue, 23 Apr 2019 16:55:12 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Julien ROBIN <julien.robin28@free.fr>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexander Graf <agraf@csgraf.de>,
	Leif Lindholm <leif.lindholm@linaro.org>, bug-grub@gnu.org
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
Message-ID: <20190423145512.kouew2mhojzp5otu@tomti.i.net-space.pl>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
	<83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
	<ed33810b-fb66-8a68-5876-3fd7550bdea9@free.fr>
	<ceb35722-ccfe-af79-13f2-1d9dd0a56b2f@gmx.de>
	<408ff89c-3b07-94eb-9db1-3977f02c8c0c@free.fr>
	<51cf4e0f-d546-5b13-d04c-f5bcd04913e8@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <51cf4e0f-d546-5b13-d04c-f5bcd04913e8@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9236
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904230100
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9236
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904230100
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp2130.oracle.com id
	x3NEiUJX135948
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Tue, 23 Apr 2019 14:55:42 -0000

On Fri, Apr 19, 2019 at 09:11:50PM +0200, Jes=FAs Di=E9guez Fern=E1ndez w=
rote:
> El 19/4/19 a las 17:32, Julien ROBIN escribi=F3:
> > Thanks Heinrich, so I tested with your approach and u-boot.bin.
> >
>
> [...]
>
> >
> >
> > /PS : may be making a summary of all architectures/configurations tes=
ts
> > tutorials would be useful ? Even if it's just QEMU (it would even be =
a
> > lot of work), and used on new releases or wide changes, or just from
> > time to time to see if no accident happened in any recent changes. It
> > would also be an awesome tutorial for people starting to deal with gr=
ub/
> >
>
> As a complete newbie, I can confirm that this is a real need. I recentl=
y
> contributed a small modification and didn't know exactly which
> compilation options I should enable. I finally used a configuration I
> found elsewhere, but that's inconsistent if the official way ignores
> some warnings or the other way around, treats all warnings as errors.
>
> I know that recently a travis configuration file was added to test that
> GRUB builds fine on different platforms. I think that improving it has
> more value than just creating a plain text documentation.
>
> The travis integration requires that the code must be hosted on github
> (or setup something like this https://stackoverflow.com/a/49019950 ).
> Would it be possible to set a remote copy of GRUB's repository on
> github? I mean, not my personal copy, but an official mirror, something
> like the linux kernel has.
> That would allow anyone to make trivial forks on their github account
> that can be tested with travis. To deal with the PR submissions on
> github, the kernel has a bot that automatically replies to people (see
> this example
> https://github.com/torvalds/linux/pull/663#issuecomment-474615610 ).
>
> This way around, the only documentation that should be added to
> grub-dev.texi would be this workflow:
>
> Fork from github -> make changes -> validate travis build -> send patch.

Thank you for the input. Right now we are focusing on the release.
However, after that we are going to change various things in the GRUB
project. We will be looking at GRUB code test automation, etc. too.
So, I hope that at some point we will have something similar to the
thing used by Linux kernel folks.

Daniel

