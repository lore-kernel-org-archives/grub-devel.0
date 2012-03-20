Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S9zrH-0004ks-H3
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 10:16:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34759)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S9zr8-0004iH-Vg
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:16:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S9zr3-0004vq-Cq
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:16:10 -0400
Received: from qmta12.westchester.pa.mail.comcast.net ([76.96.59.227]:34668)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S9zr3-0004vd-90
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:16:05 -0400
Received: from omta09.westchester.pa.mail.comcast.net ([76.96.62.20])
	by qmta12.westchester.pa.mail.comcast.net with comcast
	id nqC81i0050SCNGk5CqG4Ni; Tue, 20 Mar 2012 14:16:04 +0000
Received: from sz0019.wc.mail.comcast.net ([76.96.58.67])
	by omta09.westchester.pa.mail.comcast.net with comcast
	id nqG41i00J1T1lLC3VqG4rr; Tue, 20 Mar 2012 14:16:04 +0000
Date: Tue, 20 Mar 2012 14:16:04 +0000 (UTC)
From: jlcenter@comcast.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <1293880540.240707.1332252964638.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <4F685D14.1080301@gmail.com>
Subject: Re: Configure options questions
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [98.225.199.152]
X-Mailer: Zimbra 6.0.13_GA_2944 (ZimbraWebClient - FF3.0
	(Linux)/6.0.13_GA_2944)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.59.227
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
X-List-Received-Date: Tue, 20 Mar 2012 14:16:18 -0000



----- Original Message -----
From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
To: grub-devel@gnu.org
Sent: Tuesday, March 20, 2012 6:33:56 AM
Subject: Re: Configure options questions

On 20.03.2012 03:59, jlcenter@comcast.net wrote:
> various modules
Exact error message?

Unfortunately, the messages scrolled by so quickly I wasn't able to see whi=
ch ones.  In /etc/default/grub, I had added:

GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"

I think it was these.  They were added to grub.cfg by the 00_header when I =
ran grub-mkconfig.  Is there a way to get grub to pause on error, or to ste=
p through its execution at boot, so that I can capture which ones exactly?

Thanks.

    -John

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

