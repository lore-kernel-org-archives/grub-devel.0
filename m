Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VpRVt-0006rU-Ns
	for mharc-grub-devel@gnu.org; Sat, 07 Dec 2013 18:42:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52198)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VpRVl-0006qT-VQ
	for grub-devel@gnu.org; Sat, 07 Dec 2013 18:42:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VpRVf-0001iV-VE
	for grub-devel@gnu.org; Sat, 07 Dec 2013 18:42:13 -0500
Received: from [50.115.112.57] (port=57539 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VpRVf-0001iJ-M3
	for grub-devel@gnu.org; Sat, 07 Dec 2013 18:42:07 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:56320
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VpRVY-003mc1-VY; Sat, 07 Dec 2013 16:42:01 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: Behaviour if GRUB_ENABLE_CRYPTODISK is unset?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131207140058.GB28299@riva.ucam.org>
Date: Sat, 7 Dec 2013 16:42:02 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <8DA92A3A-4743-4924-932E-CDD51EAE9303@colorremedies.com>
References: <20131207132726.GA28299@riva.ucam.org> <52A32779.9030604@gmail.com>
	<20131207140058.GB28299@riva.ucam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Colin Watson <cjwatson@ubuntu.com>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Sat, 07 Dec 2013 23:42:20 -0000


On Dec 7, 2013, at 7:00 AM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Sat, Dec 07, 2013 at 02:49:45PM +0100, Vladimir '=CF=86-coder/phcoder=
' Serbinenko wrote:
>> On 07.12.2013 14:27, Colin Watson wrote:
>>> I've never totally understood why GRUB_ENABLE_CRYPTODISK is optional =
to
>>> begin with; it seems like a bit of a "do you want things to work? =
[y/N]"
>>> option to me.  My preferred approach would be to delete the option.=20=

>>=20
>> Cryptodisk support is allowed to ask user for password which is not
>> possible for unattended systems.
>> E.g. in old config GRUB was looking for unifont under /usr/share. If =
you
>> make cryptodisk default a server doing this would stop in password
>> prompt rather than skipping unifont and going to text mode and
>> continuing booting.
>=20
> OK.  I get that we don't necessarily want to be noisy if it's just for
> something optional.  But if somebody's /boot is on LUKS, it would be
> nice to tell them how to enable support for that rather than just =
having
> grub-mkconfig fail, right?  I think grub-install already gives =
specific
> instructions, so we could do that in grub-mkconfig too.

Encrypted /boot seems to be an edge case, at least for x86 UEFI, on =
which increasingly systems are shipping with a firmware that doesn't =
initialize USB at all in order shave off boot time. For these systems, =
as far as I know, GRUB, or any boot manager, can't initialize USB while =
boot services is still active. So we're looking at systems with no =
interactive means to manipulate a boot menu at boot time, or type in =
passwords. Instead it seems we need an application that modifies e.g. =
grubenv so the grub.cfg knows what to boot.=20

Anyway, I'm uncertain about the benefit of encrypted /boot. If boot =
files are supposed to be protected from modification then that's what =
secure boot is for.


Chris Murphy=

