Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhZHL-0007nJ-6Z
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 22:09:11 -0500
Received: from [140.186.70.92] (port=58805 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhZHI-0007mq-Oc
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:09:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PhZHH-0007sy-Pl
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:09:08 -0500
Received: from mta6.srv.hcvlny.cv.net ([167.206.4.212]:52163)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PhZHH-0007st-Ky
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:09:07 -0500
Received: from pavo.local (ool-45702956.dyn.optonline.net [69.112.41.86])
	by mta6.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0LFK00HK6636BWB0@mta6.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Mon, 24 Jan 2011 22:09:07 -0500 (EST)
Received: from gavron by pavo.local with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1PhZHG-0005Nd-Lh	for grub-devel@gnu.org;
	Mon, 24 Jan 2011 22:09:06 -0500
Date: Mon, 24 Jan 2011 22:09:06 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4D3E33EC.5080100@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20110125030906.GC4161@pavo.local>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: QUOTED-PRINTABLE
Content-disposition: inline
References: <20110125021041.GA4161@pavo.local> <4D3E33EC.5080100@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: Documentation bug?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Jan 2011 03:09:09 -0000

On Mon, Jan 24, 2011 at 09:22:36PM EST, Bruce Dubbs wrote:
> Chris Jones wrote:

>> I plan to make extensive changes to a multi-boot environment and
>> I looked in =C3=A2=E2=82=AC=CB=9CGNU GRUB Manual 1.99~beta0=C3=
=A2=E2=82=AC=E2=84=A2 for a way to create a CD/DVD
>> that would reflect the state of my grub environment, (including my
>> /boot/grub/menu.cfg) that would let me boot the system as if I was
>> booting from the HD.=20
>
> I don't know where you looked, but the information you refer to is =
for =20
> GRUB Legacy.  The configuration file for GRUB 2 is /boot/grub/grub.=
cfg=20

Same place as usual :-)

http://www.gnu.org/software/grub/manual/grub.html#Making-a-GRUB-boota=
ble-CD_002dROM

OK wise guy.. I meant =E2=80=98grub.cfg=E2=80=99 ..

The file referred to in the _grub 1.99_ manual (grub 1.99.. that shou=
ld
be grub2 right?) and that is missing from _both_ the ubuntu 10.10 sys=
tem
_and_ the tarball, is *stage2_eltorito*.=20

> Try http://grub.enbug.org/Manual

Never heard of this site..=20

Anybody?

Thanks,

cj



