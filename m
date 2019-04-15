Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hG8kc-0003Sm-EV
	for mharc-grub-devel@gnu.org; Mon, 15 Apr 2019 17:02:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58710)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hG8ka-0003Sf-8K
	for grub-devel@gnu.org; Mon, 15 Apr 2019 17:02:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hG8kZ-0004YJ-5o
	for grub-devel@gnu.org; Mon, 15 Apr 2019 17:02:48 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:58756)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1hG8kY-0004XE-Oz
	for grub-devel@gnu.org; Mon, 15 Apr 2019 17:02:47 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3FKwgFW096610; Mon, 15 Apr 2019 21:02:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=ZPs/oJTbsuDMwmhALS603XCE3a8dnGDAbPyhjVD7vgU=;
	b=MAoZbFwICLejxqbIvsvzcjMIE6WQhgFn5RC+eQyuxNU6ooHyXRLJuNJviJ/Lwh3B3dLK
	ZiuaDbecd/0JPt4O6dZfTqHcJ0knZ9Jjp0BU9nzFK0mAs0FEF1gcJGV+DzJQKkl+b19Z
	fMIg+HgJT81HtFsqfcX+kdp7UvrJd4paq+NOhxPWCXLXn1U9oxP/8yuaX93XCBbzXf26
	1jYFFu5+JGzuY9J3wpZTr4lMCFJimTMCk4+C6CTYfANmvGHSVi0/Y7O26EXXvj61yzbD
	xXyWlfHYLpxwXvqAaBrBpeB9XX5gqcshExAa40yWYqixjW1O9uIAZdLJGPP95cnQYEI/
	/A== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
	by userp2130.oracle.com with ESMTP id 2rvwk3h7jf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 15 Apr 2019 21:02:35 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
	by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3FL25Kt003959; Mon, 15 Apr 2019 21:02:34 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserp3030.oracle.com with ESMTP id 2rvv13dtvr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 15 Apr 2019 21:02:34 +0000
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x3FL2U4s006050;
	Mon, 15 Apr 2019 21:02:33 GMT
Received: from [10.39.202.130] (/10.39.202.130)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 15 Apr 2019 14:02:30 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH] x86/msr: Fix build with older GCC versions
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20190412115959.18097-1-daniel.kiper@oracle.com>
Date: Mon, 15 Apr 2019 15:02:26 -0600
Cc: list@eworm.de, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	=?utf-8?B?SmVzw7pzIERpw6lndWV6IEZlcm7DoW5kZXo=?= <jesusdf@gmail.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	adrian15sgd@gmail.com, Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <F57694F5-DAD6-4F11-A7EB-C2A9B0C18021@oracle.com>
References: <20190412115959.18097-1-daniel.kiper@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9228
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904150144
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9228
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904150144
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
X-List-Received-Date: Mon, 15 Apr 2019 21:02:49 -0000


> On Apr 12, 2019, at 5:59 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> Some older GCC versions produce following error when x86 MSR modules =
are build:
>=20
>  In file included from commands/i386/rdmsr.c:29:0:
>  ../include/grub/i386/rdmsr.h:27:29: error: no previous prototype for =
=E2=80=98grub_msr_read=E2=80=99 [-Werror=3Dmissing-prototypes]
>   extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
>                               ^
>  cc1: all warnings being treated as errors
>=20
> This is due to incorrect use of extern keyword. So, replace it with
> static keyword.
>=20
> Additionally, fix incorrect coding style.
>=20
> Reported-by: Eric Snowberg <eric.snowberg@oracle.com>
> Reported-by: adrian15 <adrian15sgd@gmail.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>

Reviewed-by: Eric Snowberg <eric.snowberg@oracle.com>

> ---
> include/grub/i386/rdmsr.h | 3 ++-
> include/grub/i386/wrmsr.h | 3 ++-
> 2 files changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/include/grub/i386/rdmsr.h b/include/grub/i386/rdmsr.h
> index bddb7bbbb..c0a0c717a 100644
> --- a/include/grub/i386/rdmsr.h
> +++ b/include/grub/i386/rdmsr.h
> @@ -24,7 +24,8 @@
>  *       Accessing a reserved or unimplemented MSR address results in =
a GP#.
>  */
>=20
> -extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
> +static inline grub_uint64_t
> +grub_msr_read (grub_uint32_t msr_id)
> {
>   grub_uint32_t low, high;
>=20
> diff --git a/include/grub/i386/wrmsr.h b/include/grub/i386/wrmsr.h
> index e14d7807f..dea60aed1 100644
> --- a/include/grub/i386/wrmsr.h
> +++ b/include/grub/i386/wrmsr.h
> @@ -24,7 +24,8 @@
>  *       Accessing a reserved or unimplemented MSR address results in =
a GP#.
>  */
>=20
> -extern inline void grub_msr_write(grub_uint32_t msr_id, grub_uint64_t =
msr_value)
> +static inline void
> +grub_msr_write(grub_uint32_t msr_id, grub_uint64_t msr_value)
> {
>   grub_uint32_t low =3D msr_value, high =3D msr_value >> 32;
>=20
> --=20
> 2.11.0
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


