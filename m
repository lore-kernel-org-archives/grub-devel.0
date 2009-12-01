Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFabb-0007yr-1t
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2009 16:49:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFabZ-0007xy-M3
	for grub-devel@gnu.org; Tue, 01 Dec 2009 16:49:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFabU-0007uT-EB
	for grub-devel@gnu.org; Tue, 01 Dec 2009 16:49:52 -0500
Received: from [199.232.76.173] (port=47352 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFabU-0007uM-78
	for grub-devel@gnu.org; Tue, 01 Dec 2009 16:49:48 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:36208)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NFabT-0004rV-JG
	for grub-devel@gnu.org; Tue, 01 Dec 2009 16:49:47 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nB1Lnjeh006460
	for <grub-devel@gnu.org>; Tue, 1 Dec 2009 13:49:45 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_+Ww24hqSVflEUqaFVjJBYA)"
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KTZ00900TV47J00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Tue,
	01 Dec 2009 13:49:45 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KTZ007BVTYXCN10@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Tue, 01 Dec 2009 13:49:45 -0800 (PST)
Date: Tue, 01 Dec 2009 13:49:07 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B157B51.2060402@gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912011313420.22969@oretfbsg.Jrfg.Fha.PBZ>
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Customization of GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Dec 2009 21:49:53 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_+Ww24hqSVflEUqaFVjJBYA)
Content-type: TEXT/PLAIN; format=flowed; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-2.sun.com id nB1Lnjeh006460

Hi,

   I'm going to make an unpopular suggestion, so feel free to tell me to =
take a=20
hike, but I think Bruce's question highlights a very important point-- th=
e=20
documentation that we have for GRUB2 at this point is very poor.  In orde=
r to=20
continue to get new users to use GRUB2, we need quality documentation at =
least=20
initially written by the people who authored the code.  User documentatio=
n is=20
at least as important as the multitude of features that are pouring in, a=
nd I=20
think we'll see a dramatic uptake of GRUB2 as well as a more-satisfied=20
userbase with comprehensive documentation.  Feel free to flame me, but th=
is=20
is my opinion.

  --S


Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the followi=
ng on...:

> Bruce Dubbs wrote:
>> I am trying to provide documentation about GRUB2 (1.97.1)
>> customization for the Linux From Scratch book.  I am having quite a
>> bit of trouble finding anything describing how to set up a splash
>> screen directly in grub.cfg.
>>
> Could you help us with documenting grub better? Patches against texinfo
> manual are welcome
>> I've looked in info, faqs, the GRUB2 wiki, and google.  I do find
>> references to /etc/grub.d/05_debian_theme, but that is an indirect way
>> of customizing grub.cfg.  I am trying to show our LFS users how to
>> edit grub.cfg directly.
>>
>> Right now I have tried a reasonably simple configuration:
>>
>> ### grub.cfg
>> set default=3D0
>> set timeout=3D15
>>
>> insmod ext2
>> set root=3D(hd0,1)
>>
>> loadfont /grub/unifont.pf2
>> #set gfxmode=3D"1024x768;800x600;640x480"
>> insmod gfxterm
>> insmod vbe
>> insmod png
>>
>> terminal_output gfxterm
>> if terminal_output gfxterm ; then true ; else
>>     terminal gfxterm
>> fi
>>
>> if background_image=3D/grub/lfs-logo2.png ; then
> There is a space between background_imge and filename, not '=3D'
> if background_image /grub/lfs-logo2.png ; then
>>     set menu_color_normal=3Dred/black
>>     set menu_color_highlight=3Dgreen/black
>> else
>>     set menu_color_normal=3Dcyan/blue
>>     set menu_color_highlight=3Dwhite/blue
>> fi
>>
>> #menuentrys
>> ...
>> ----------------
>>
>> The primary function of GRUB, booting the OS, works great. However
>> the background image does not display.
>>
>> Dropping to the command line shows that gfxterm is enabled, the font
>> is loaded, and the background image is loaded.
>>
>> terminfo shows VT100.
>>
>> Reloading the background image from the command line brings up the
>> image and returning to the menu then works with the image now
>> displayed, although I can not find any documentation or examples on
>> how to control the menu frame or menu items.
>>
>> I hesitate to claim that the problem I am having is a bug in the code,
>> but I do wonder if the problem is in my configuration or the code.
>>
>> Any insights or pointers to documentation of customization or examples
>> of grub.cfg will be much appreciated.
>>
>>   -- Bruce
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>

--Boundary_(ID_+Ww24hqSVflEUqaFVjJBYA)--


