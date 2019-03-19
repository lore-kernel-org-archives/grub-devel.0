Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6Cu2-00072N-Hw
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2019 07:27:30 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57032)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6Cu0-00071z-Nr
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:27:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6Ctz-0006HA-OW
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:27:28 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:47560)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h6Ctz-0006Dh-C3
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:27:27 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2JBOJcq068293; Tue, 19 Mar 2019 11:27:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=vSueKMN+L4KAuOFPw+mzw3gnblI2SuUpPVpFO3UVoAo=;
	b=D/sce3JWfitj2/9gXw4uWbd5iMqviWi7L6yT5njb9e9E0dzVrqbrGeccPbX+U6u8HqaG
	t+GN0fsNxii4g8bwcpy+F8GPLW5Ot1xLjlsuRywJlEPLAwKLzZuBQnzEusfKWB9bWvsz
	da0rt+mvbPt1Tbp+JPbqHG8PBZJcxR/SRz5p+oe8eh4/yCnf0+7KRKMIQRJ0fHQgRslJ
	cpeSg+Ymt9X6bWAHS4VXz4UX9twNsX+qpUOASdXpwQJqk6hKl34kKYfPsllQSpy2YCGP
	JRhfHUm6KGN860jmJ9oc5lbA59IlC08z8Z8lPONtPT+bt9SzDpW+WwtNO4fNmXH0B3eY
	gA== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2120.oracle.com with ESMTP id 2r8ssrbw3b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 19 Mar 2019 11:27:25 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2JBROJS007997
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 19 Mar 2019 11:27:24 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2JBROJk032403;
	Tue, 19 Mar 2019 11:27:24 GMT
Received: from tomti.i.net-space.pl (/10.175.211.126)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 19 Mar 2019 04:27:24 -0700
Date: Tue, 19 Mar 2019 12:27:20 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: cjwatson@ubuntu.com
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: i386 emu build is broken
Message-ID: <20190319112720.bpsc3vo5xtqem5vz@tomti.i.net-space.pl>
References: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9199
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=1 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903190085
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2120.oracle.com id
	x2JBOJcq068293
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Tue, 19 Mar 2019 11:27:29 -0000

On Tue, Mar 19, 2019 at 12:04:11PM +0100, Daniel Kiper wrote:
> Hey,
>
> I am trying to fix various build hiccups before the release.
> During that I found the following issue in i386 emu build.
> It is configured in the following way:
>   ./configure --target=3Di386 --with-platform=3Demu --enable-grub-mkfon=
t --prefix=3D...
>
> Then during build I see this:
>
>   In file included from lib/gnulib/regex.c:71:0:
>   lib/gnulib/regcomp.c: In function =E2=80=98parse_dup_op=E2=80=99:
>   lib/gnulib/regcomp.c:2637:41: error: cast to pointer from integer of =
different size [-Werror=3Dint-to-pointer-cast]
>          postorder (elem, mark_opt_subexp, (void *) subidx);
>                                            ^
>   lib/gnulib/regcomp.c: In function =E2=80=98mark_opt_subexp=E2=80=99:
>   lib/gnulib/regcomp.c:3859:13: error: cast from pointer to integer of =
different size [-Werror=3Dpointer-to-int-cast]
>      Idx idx =3D (uintptr_t) extra;
>                ^
>   cc1: all warnings being treated as errors
>
> I do build on Debian 9 (stretch).
>
> How should we fix it? In our Gnulib copy or in original Gnulib?
> Latter sounds better but I am not sure it is quickly feasible.
> Thoughts?

The same issue happens when I build riscv32-linux target:
  ./configure --target=3Driscv32-linux --with-platform=3Defi --enable-gru=
b-mkfont --prefix=3D...

I use compiler from here:
  http://mirrors.kernel.org/pub/tools/crosstool/files/bin/x86_64/8.1.0/x8=
6_64-gcc-8.1.0-nolibc-riscv32-linux.tar.xz

Hmmm... Last week it built correctly. Do we use latest Gnulib from master=
?
Should not we use specific tag/commit which works for us?

Daniel

