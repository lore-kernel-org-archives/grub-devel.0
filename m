Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6Dwu-00058H-7p
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2019 08:34:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55309)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexander.burmashev@oracle.com>) id 1h6Cn0-0004TF-HT
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:20:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexander.burmashev@oracle.com>) id 1h6Cmz-0006Wq-MJ
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:20:14 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:51228)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <alexander.burmashev@oracle.com>)
	id 1h6Cmz-0006V6-8H
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:20:13 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2JBENV1089983; Tue, 19 Mar 2019 11:20:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=subject : to : cc :
	references : from : message-id : date : mime-version : in-reply-to :
	content-type : content-transfer-encoding; s=corp-2018-07-02;
	bh=YFs7Mst0OPxFRoF6jOF2Wo/DYoAa6MRgQhBgiDwwFAk=;
	b=OpEbcvft2qIMBZVtHCQfomUKbK5soJouIZIJp2IREaEM0Uw1lvl7GkNGct5qGBip1pcM
	HIW5ICIHQZ/KBH/5a69yUSbwx3t1IvWI4J+1mk0Vc8S/drJ+Dc6TsXYt+omVTtUtcWkM
	lIDPO3QfAqOSr7grVOp1J66LkvwgDEKtDryNBb2W7TI2MXWot/9CuimQtH+D4xWoaHkB
	y7WSwEpWxxJ409Vmtsh2LJcV3jyUmMs8EpWg6CkEpYlM1m9f0sWR4Te5ONoWIegEx2pC
	OSn9rwpcxXRSy8/XnHxo1HOJNuxHJcZeAluXN5+0hs1F4dLe/0AkTz8aIrkmYUHamD3g
	AQ== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2r8pnem6jv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 19 Mar 2019 11:20:09 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x2JBK8u0030605
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 19 Mar 2019 11:20:08 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2JBK7CB016762;
	Tue, 19 Mar 2019 11:20:07 GMT
Received: from [192.168.0.104] (/109.183.7.14)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 19 Mar 2019 04:20:06 -0700
Subject: Re: i386 emu build is broken
To: Daniel Kiper <daniel.kiper@oracle.com>, cjwatson@ubuntu.com
Cc: phcoder@gmail.com, grub-devel@gnu.org
References: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
From: Alex Burmashev <alexander.burmashev@oracle.com>
Message-ID: <4c5450aa-cb2a-22b6-f25d-d0d8260d0d7f@oracle.com>
Date: Tue, 19 Mar 2019 12:20:04 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.3
MIME-Version: 1.0
In-Reply-To: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: ru
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9199
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903190084
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp2130.oracle.com id
	x2JBENV1089983
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
X-Mailman-Approved-At: Tue, 19 Mar 2019 08:34:31 -0400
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
X-List-Received-Date: Tue, 19 Mar 2019 11:20:17 -0000

Hi!

Strange, i thought it was fixed long ago:

https://github.com/coreutils/gnulib/commit/3a4836d1fa061adf7b2f96fbda9c23=
45e6210732

19-Mar-19 12:04 PM, Daniel Kiper =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> Hey,
>
> I am trying to fix various build hiccups before the release.
> During that I found the following issue in i386 emu build.
> It is configured in the following way:
>    ./configure --target=3Di386 --with-platform=3Demu --enable-grub-mkfo=
nt --prefix=3D...
>
> Then during build I see this:
>
>    In file included from lib/gnulib/regex.c:71:0:
>    lib/gnulib/regcomp.c: In function =E2=80=98parse_dup_op=E2=80=99:
>    lib/gnulib/regcomp.c:2637:41: error: cast to pointer from integer of=
 different size [-Werror=3Dint-to-pointer-cast]
>           postorder (elem, mark_opt_subexp, (void *) subidx);
>                                             ^
>    lib/gnulib/regcomp.c: In function =E2=80=98mark_opt_subexp=E2=80=99:
>    lib/gnulib/regcomp.c:3859:13: error: cast from pointer to integer of=
 different size [-Werror=3Dpointer-to-int-cast]
>       Idx idx =3D (uintptr_t) extra;
>                 ^
>    cc1: all warnings being treated as errors
>
> I do build on Debian 9 (stretch).
>
> How should we fix it? In our Gnulib copy or in original Gnulib?
> Latter sounds better but I am not sure it is quickly feasible.
> Thoughts?
>
> Daniel

