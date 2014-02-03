Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WAqni-00082Z-Pi
	for mharc-grub-devel@gnu.org; Tue, 04 Feb 2014 19:57:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36457)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1WALgv-0006o6-1a
	for grub-devel@gnu.org; Mon, 03 Feb 2014 10:44:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1WALgq-0005qK-Ai
	for grub-devel@gnu.org; Mon, 03 Feb 2014 10:44:08 -0500
Received: from smtp.citrix.com ([66.165.176.89]:16305)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1WALgq-0005py-5i
	for grub-devel@gnu.org; Mon, 03 Feb 2014 10:44:04 -0500
X-IronPort-AV: E=Sophos;i="4.95,773,1384300800"; d="scan'208";a="99253857"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 03 Feb 2014 15:44:02 +0000
Received: from FTLPEX01CL01.citrite.net ([169.254.4.32]) by
	FTLPEX01CL03.citrite.net ([169.254.1.150]) with mapi id 14.02.0342.004;
	Mon, 3 Feb 2014 10:44:02 -0500
From: Roger Cruz <roger.cruz@citrix.com>
To: Ben Guthro <ben@guthro.net>, Colin Watson <cjwatson@ubuntu.com>
Subject: RE: grub2 code
Thread-Topic: grub2 code
Thread-Index: AQHPIN1ceiqSVXZSqkKNX91ndEvz0ZqjqExg
Date: Mon, 3 Feb 2014 15:44:01 +0000
Message-ID: <4BB4E7FB3D5D7B498824D5E3C1D3056522F5BF@FTLPEX01CL01.citrite.net>
References: <52EE9BBF.3090906@gmail.com> <20140203115746.GA18795@riva.ucam.org>
	<CAOvdn6WRxfKwSV+6C9Wb-QWDU9F0+cQEyv6PGRL8PGvgXye34A@mail.gmail.com>
In-Reply-To: <CAOvdn6WRxfKwSV+6C9Wb-QWDU9F0+cQEyv6PGRL8PGvgXye34A@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.204.248.212]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
X-Mailman-Approved-At: Tue, 04 Feb 2014 19:57:11 -0500
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 03 Feb 2014 15:44:13 -0000

This was a bug that was introduced into GRUB when the code to detect if the=
 SHIFT key is being pressed was added.  The symptom was that customers were=
 complaining that even though they had turn on NUMLOCK in the BIOS, once we=
 booted our software, NUMLOCK was off.  It was easy to "see" when the bug w=
as happening because the NUMLOCK LED would turn off sometime during GRUB ru=
nning.=20

I tracked it down to that one line which ANDs the BIOS state area and blows=
 away the NUMLOCK state in it  (it stores the value in the address in BX vi=
a indirect addressing). =20

Hope this helps.  If it is not clear, please feel free to ask for more deta=
ils.

Roger R. Cruz


-----Original Message-----
From: ben.guthro@gmail.com [mailto:ben.guthro@gmail.com] On Behalf Of Ben G=
uthro
Sent: Monday, February 03, 2014 7:42 AM
To: Colin Watson
Cc: grub-devel@gnu.org; Roger Cruz
Subject: Re: grub2 code

On Mon, Feb 3, 2014 at 6:57 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Sun, Feb 02, 2014 at 07:25:51PM +0000, Robert Parnell wrote:
>> I was just looking at the grub2 source code and saw that=20
>> https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub2/tru
>> sty/view/head:/TODO=20
>> <https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trusty/grub2/
>> trusty/view/head:/TODO>
>> says to contact with questions.
>> I was looking at the source because I encountered a bug on my machine=20
>> that has been previously reported
>> (https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1027694) and=20
>> thought I'd have a look to see if I could find the problem.
>> So I have 2 questions:
>> 1. Is the code on launchpad the up to date code?
>
> It's an automatically-imported version of the Ubuntu packaging.  It's=20
> up-to-date with what we're shipping, yes, but we do our work in git=20
> these days.  The upstream code is here:
>
>   http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git
>
> ... and the packaging used by both Debian and Ubuntu is here (the=20
> "experimental" branch is most current):
>
>   http://anonscm.debian.org/gitweb/?p=3Dpkg-grub/grub.git
>
>> 2. Line 177 of
>> https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub2/tru
>> sty/view/head:/grub-core/boot/i386/pc/startup_raw.S
>> <https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trusty/grub2/
>> trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S>
>> is a function that flushes the keyboard buffer, could this be what is=20
>> causing the bug?
>
> That seems unrelated.
>
> Ben's patch referenced in https://savannah.gnu.org/bugs/?34547 touches=20
> code that I wrote and that I maintain as a patch, so this would=20
> presumably be my problem to fix.  But I don't understand why Ben's=20
> patch fixes anything related to NumLock.  The code being commented out=20
> is
> essentially:
>
>         movw    $(GRUB_MEMORY_MACHINE_BIOS_DATA_AREA_ADDR + 0x17), %bx
>         andb    $3, (%bx)
>
> ... followed by something that tests the condition flags.  But all=20
> that does is test whether either Shift key is held down, not actually=20
> set the NumLock state (see http://www.bioscentral.com/misc/bda.htm). =20
> That is, it reads from the BIOS Data Area, but it doesn't write to it.
>
> Ben (CCed), could you shed some light on why your patch would fix this?

Adding Roger Cruz, as he was the original author of this fix, where I was j=
ust trying to get it upstreamed - though, this was quite some time since he=
 developed it (Oct 2011), so I'm sure this isn't exactly fresh in his mind.

Roger, could you shed some light on  this?

Ben

>
> Thanks,
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]

