Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8wpU-0007il-5r
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 20:54:08 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8wpS-0007e2-5q
	for grub-devel@gnu.org; Tue, 26 Mar 2019 20:54:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8wdp-0002Js-UR
	for grub-devel@gnu.org; Tue, 26 Mar 2019 20:42:06 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:41874)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h8wdp-0002JJ-J6
	for grub-devel@gnu.org; Tue, 26 Mar 2019 20:42:05 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2R0dCdo195103; Wed, 27 Mar 2019 00:42:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=4DQWV/SrPiK8hGfDr3vWdLEqf1RLbtHNhipyTCBZDHE=;
	b=RxJap/eFNi9Ow3R0zxgjrbDz4wl492uZUoFN7zxPYbFM+qRzxLAAuMxc4PUeIEQ0rq1g
	6hFVe6fyLGvx/lYGrB8nTuKrwgoAmTQboeN18BML/7ZiAf97yIM/cKBYZqNcmk8vimXM
	cxFPgQnvO82pEf+tmtCX8Sx2Goc3tRkINM6m1DCT/O7DYacP1kTg9OgpFLHpgRE1enj1
	uB3NZe3IJCOifbrrHIdY1ai9RaR/zP2Rrba1yB2ZPezM4jly7FbYMrzU+hHKCo8aWbB0
	676EIGn+lcMuL6k66N1mM2pRCFHrTQ8Bscgzx/iPYtD9lv8Xjlyv0VnAx8QElrit70IZ
	pg== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2re6g0wmn1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 27 Mar 2019 00:42:01 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2R0g0pe027519
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 27 Mar 2019 00:42:00 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x2R0fx5l010462;
	Wed, 27 Mar 2019 00:41:59 GMT
Received: from dhcp-10-65-176-98.vpn.oracle.com (/10.65.176.98)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 26 Mar 2019 17:41:59 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH v2] msr: Rearrange return values.
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20190326114019.n75dtloybkju2wzp@tomti.i.net-space.pl>
Date: Tue, 26 Mar 2019 18:42:01 -0600
Cc: =?utf-8?B?SmVzw7pzIERpw6lndWV6IEZlcm7DoW5kZXo=?= <jesusdf@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <758B2B96-2E06-4050-8D17-2F379E700C6B@oracle.com>
References: <20190325183729.14884-1-jesusdf@gmail.com>
	<20190326113051.54g6pmft6gwddhfr@tomti.i.net-space.pl>
	<20190326114019.n75dtloybkju2wzp@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9207
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=3 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903270002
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
X-List-Received-Date: Wed, 27 Mar 2019 00:54:07 -0000


> On Mar 26, 2019, at 5:40 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> On Tue, Mar 26, 2019 at 12:30:51PM +0100, Daniel Kiper wrote:
>> CC-ing Eric.
>>=20
>> On Mon, Mar 25, 2019 at 07:37:29PM +0100, Jes=C3=BAs Di=C3=A9guez =
Fern=C3=A1ndez wrote:
>>> Rearrange return values in the function declaration of rdmsr.h and =
wrmsr.h.
>>=20
>> The most important thing here is extern drop. By the way we do =
cleanup.
>> Anyway, I can fix the commit message before push if you do not =
object.
>> So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>=20
> Err... Forgot to CC Eric. So, again this time with Eric address.
> Eric, could you test this patch?
>=20

The V1 patch compiles and builds fine.

I see compile errors with the V2 patch on OL7.6:

In file included from commands/i386/rdmsr.c:29:0:
../include/grub/i386/rdmsr.h:28:1: error: no previous prototype for =
_grub_msr_read_ [-Werror=3Dmissing-prototypes]
 grub_msr_read (grub_uint32_t msr_id)
 ^
In file included from commands/i386/wrmsr.c:29:0:
../include/grub/i386/wrmsr.h:28:1: error: no previous prototype for =
_grub_msr_write_ [-Werror=3Dmissing-prototypes]
 grub_msr_write (grub_uint32_t msr_id, grub_uint64_t msr_value)
 ^
cc1: all warnings being treated as errors
cc1: all warnings being treated as errors




