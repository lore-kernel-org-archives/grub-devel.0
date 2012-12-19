Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TlLEk-00054D-5B
	for mharc-grub-devel@gnu.org; Wed, 19 Dec 2012 10:07:10 -0500
Received: from eggs.gnu.org ([208.118.235.92]:53490)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TlLEg-00052w-Re
	for grub-devel@gnu.org; Wed, 19 Dec 2012 10:07:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TlLEb-0002k4-Rl
	for grub-devel@gnu.org; Wed, 19 Dec 2012 10:07:06 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:53994)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TlLEb-0002k0-Nm
	for grub-devel@gnu.org; Wed, 19 Dec 2012 10:07:01 -0500
X-Authority-Analysis: v=2.0 cv=ScZ1h4tu c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=PJtIR_1cTkwA:10 a=0FHY1YBBu58A:10
	a=S1A5HrydsesA:10 a=-CRmgG0JhlAA:10 a=fxJcL_dCAAAA:8
	a=YGBv1Y2Tdq8A:10 a=QfKxxUxMAAAA:8 a=LfChgoqhyRHs5vx0FdUA:9
	a=jiObf9B0YAUA:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Authenticated-User: 
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:22771] helo=[10.1.1.235])
	by cdptpa-oedge04.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id 4C/DC-29976-418D1D05; Wed, 19 Dec 2012 15:07:01 +0000
Message-ID: <50D1D814.2010407@ubuntu.com>
Date: Wed, 19 Dec 2012 10:07:00 -0500
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1; rv:17.0) Gecko/17.0 Thunderbird/17.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Boot GRUB from USB - potential problem
References: <1355676885.3291.52.camel@pracovna> <50D0D381.4030508@ubuntu.com>
	<1355868560.2783.62.camel@pracovna>
In-Reply-To: <1355868560.2783.62.camel@pracovna>
X-Enigmail-Version: 1.4.6
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
Cc: =?ISO-8859-2?Q?Ale=B9_Nesrsta?= <starous@volny.cz>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Dec 2012 15:07:08 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 12/18/2012 5:09 PM, Ale¹ Nesrsta wrote:
> Probably the only one possibility is to load all necessary USB
> GRUB modules manually before issuing "insmod ehci" as You
> recommend. I will try if it is working in this way, it could be
> usable.

You can also put the modules into a ramdisk and load that.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with undefined - http://www.enigmail.net/

iQEcBAEBAgAGBQJQ0dgUAAoJEJrBOlT6nu75vDEH/A5xqOyePzqep4pAaBaSNtOm
0p5+1a/qIA7okBoSnV85YIyB0LcsvMBGu0UZ+o6aumiHNvwEcEQDfj+fVycv6uyD
fmMMaS+RG3ZNwZ0XGjDffXuUZYAbuT1s2j5HR73V7VXfAUwaZaaeH8DUIrESUbgl
iaWyzGZQZLinLQWzJGJ8o2Y7pvr6WAcvKum7VtZaWU+ji9EN5UdlFAyE1WxVJrTQ
x3OD3FeSbbL9zJlrmSsrkvV2rBcqshHKprPE2A0yg5s3Pj6OJJ70t5Opoox6d+f/
HOSIqQdMAr9CnTYkBU3r4Y8LoOIz8RBjnF7B1JjEn6un6H5h5yz/xNlvsx7ThVo=
=A+2p
-----END PGP SIGNATURE-----

