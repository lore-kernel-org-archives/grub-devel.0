Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6CXd-0007sq-Id
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2019 07:04:21 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51260)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6CXc-0007ry-H2
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:04:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6CXb-0002A1-F0
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:04:20 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:40946)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h6CXb-00027I-0X
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:04:19 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2JB45CC044685; Tue, 19 Mar 2019 11:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : mime-version : content-type :
	content-transfer-encoding; s=corp-2018-07-02;
	bh=4/9hA7BWz8yXpSsRpt8250e9x2zMo5DNxVIQDkI6vl0=;
	b=nSTrf1PdqtaKXoriP9IoFV7vgOo+mK2/1JXNtwGuuzrp9MZwNhh8WL7xd2rNmvo4T7mo
	lG54iRPcvNfbyqkPwyfL/C6qMme2dNxi9nRcHa6biW0TtKUpj5cJzqTPhWgIStFugmSb
	l3RC3iQaCJy//8fQwYWBkK8AKxRNDwLy3yAwxClQdg4z3s76nHWAsDDZHSVdpKEpycep
	znBsVEiVzI7kWt2L0lvMQWxjEE+Kmuo+paZLyb+L4+klw1IuBt1lqSI7WuIpkHNB7AFJ
	Z7xeJisWmYgmFwxAKnuXhHZ5Fue+O93XqHKe+Bpk0bvX2KzPu+8SnZtVcuXbUOEjAXCW
	uQ== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2r8rjukxcx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 19 Mar 2019 11:04:16 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x2JB4F7k007752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 19 Mar 2019 11:04:15 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2JB4EKk007136;
	Tue, 19 Mar 2019 11:04:14 GMT
Received: from tomti.i.net-space.pl (/10.175.211.126)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 19 Mar 2019 04:04:14 -0700
Date: Tue, 19 Mar 2019 12:04:11 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: cjwatson@ubuntu.com
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com, grub-devel@gnu.org
Subject: i386 emu build is broken
Message-ID: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9199
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=1 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903190083
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2130.oracle.com id
	x2JB45CC044685
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Tue, 19 Mar 2019 11:04:21 -0000

Hey,

I am trying to fix various build hiccups before the release.
During that I found the following issue in i386 emu build.
It is configured in the following way:
  ./configure --target=3Di386 --with-platform=3Demu --enable-grub-mkfont =
--prefix=3D...

Then during build I see this:

  In file included from lib/gnulib/regex.c:71:0:
  lib/gnulib/regcomp.c: In function =E2=80=98parse_dup_op=E2=80=99:
  lib/gnulib/regcomp.c:2637:41: error: cast to pointer from integer of di=
fferent size [-Werror=3Dint-to-pointer-cast]
         postorder (elem, mark_opt_subexp, (void *) subidx);
                                           ^
  lib/gnulib/regcomp.c: In function =E2=80=98mark_opt_subexp=E2=80=99:
  lib/gnulib/regcomp.c:3859:13: error: cast from pointer to integer of di=
fferent size [-Werror=3Dpointer-to-int-cast]
     Idx idx =3D (uintptr_t) extra;
               ^
  cc1: all warnings being treated as errors

I do build on Debian 9 (stretch).

How should we fix it? In our Gnulib copy or in original Gnulib?
Latter sounds better but I am not sure it is quickly feasible.
Thoughts?

Daniel

