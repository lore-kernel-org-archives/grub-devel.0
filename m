Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLL6t-0008Oi-2m
	for mharc-grub-devel@gnu.org; Tue, 01 Nov 2011 16:39:03 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52800)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bremby@seznam.cz>) id 1RLL6q-0008OW-Sj
	for grub-devel@gnu.org; Tue, 01 Nov 2011 16:39:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bremby@seznam.cz>) id 1RLL6o-0008Vf-Ao
	for grub-devel@gnu.org; Tue, 01 Nov 2011 16:39:00 -0400
Received: from mxl2.seznam.cz ([77.75.76.44]:38847)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bremby@seznam.cz>) id 1RLL6o-0008Su-5N
	for grub-devel@gnu.org; Tue, 01 Nov 2011 16:38:58 -0400
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=seznam.cz;
	h=In-Reply-To:Received:Date:To:From:Subject:Mime-Version:Message-Id:Content-Transfer-Encoding:Content-Type:X-Country:X-Abuse:X-Seznam-User;
	b=Y88lbafAfX9bsx7VFvOyTUCDzKRL1s6uuepvpR59HYN6QR3zE2IRYh0XR3pQRTujr
	Mv9Az1IN7rHWl/N7IsMCkgkFnYbf0jj1nANn0JscocRaWT0hM/L5sdKo6j7bkkPFuMR
	RsjOZjwpJC/gP8xxo16QqqdIjLq7nU7/ZheEnUY=
In-Reply-To: <4EB04BEE.8080500@gmail.com>
Received: from eddy.kolej.mff.cuni.cz (eddy.kolej.mff.cuni.cz
	[78.128.198.216])	by email.seznam.cz (Email.Seznam.cz) with
	HTTP	for Bremby@seznam.cz; Tue, 1 Nov 2011 21:35:42 +0100 (CET)
Date: Tue, 01 Nov 2011 21:38:53 +0100 (CET)
To: =?us-ascii?Q?The=20development=20of=20GNU=20GRUB?= <grub-devel@gnu.org>
From: =?iso-8859-2?Q?Dominik=20T=E1borsk=FD?= <Bremby@seznam.cz>
Subject: =?us-ascii?Q?Re=3A=20porting=20info?=
Mime-Version: 1.0
Message-Id: <15578.484.790-20957-551239258-1320179933@seznam.cz>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;	charset="utf-8"
X-Country: --
X-Abuse: abuse@seznam.cz
X-Seznam-User: Bremby@seznam.cz
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 77.75.76.44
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
X-List-Received-Date: Tue, 01 Nov 2011 20:39:02 -0000


> ------------ P=C5=AFvodn=C3=AD zpr=C3=A1va ------------
> Od: Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>
> P=C5=99edm=C4=9Bt: Re: porting info
> Datum: 01.11.2011 20:44:06
> ----------------------------------------
> On 28.10.2011 14:47, Dominik T=C3=A1borsk=C3=BD wrote:
> > Hi,
> >
> > I am considering porting Grub2 to HelenOS system, which does not pr=
efer any
> standard API and instead has its own.
> >
> > On the IRC channel a guy told me I need to port just grub-probe and=
 grub-setup
> (please correct me if wrong). I am looking for some information, over=
view or
> something that would help me understand how things work inside GRUB2.=

> >
> > Primarily I'd like to know what should be ported (files and stuff) =
and a bit
> of guidance (like "don't try to fix that [...]").
> >
> > Any help would be much appreciated.
> >
> BTW I've just checked. GRUB2 is able to load HelenOS just fine (I use=
d
> legacy_configfile). So porting is limited to compiling it under Helen=
OS.
> bdsh is obviously not enough to hold our build system or scripts. For=

> the required dependencies see INSTALL. 

Yes, I know :-) But thanks for caring :-)
PCC and binutils have already been ported, so I was advised to check th=
em out, how has it been done. But I haven't had time, yet...

> In case of more questions you can
> ask here.

Thanks a lot for this one...


Dominik

