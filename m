Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGgOh-0004Xt-V9
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 17:13:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGgOg-0004WE-BW
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:13:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGgOb-0004Qg-1B
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:13:05 -0500
Received: from [199.232.76.173] (port=40765 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGgOa-0004QW-OS
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:13:00 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:46675)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NGgOZ-0001tf-VN
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:13:00 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nB4MCsGw007067
	for <grub-devel@gnu.org>; Fri, 4 Dec 2009 14:12:55 -0800 (PST)
MIME-version: 1.0
Content-type: text/plain; delsp=yes; format=flowed; charset=utf-8
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KU500600ESOQK00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Fri,
	04 Dec 2009 14:12:54 -0800 (PST)
Received: from [10.101.241.2]
	(166-205-135-139.mobile.mymmode.com [166.205.135.139])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KU500AUXF1E6Q90@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Fri, 04 Dec 2009 14:12:54 -0800 (PST)
Date: Fri, 04 Dec 2009 14:12:46 -0800
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20091204212518.GM1528@thorin>
Sender: Seth.Goldberg@Sun.COM
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <EA095997-8522-4168-8FE5-057E259A4199@sun.com>
X-Mailer: iPhone Mail (7D11)
Content-transfer-encoding: QUOTED-PRINTABLE
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
	<4B1582CD.2020906@gmail.com> <4B159308.3050503@gmail.com>
	<20091204212518.GM1528@thorin>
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
X-List-Received-Date: Fri, 04 Dec 2009 22:13:06 -0000

It should be noted that use of the generation scripts is optional and=
 =20
may not be used on some systems...

   --S

On Dec 4, 2009, at 1:25 PM, Robert Millan <rmh@aybabtu.com> wrote:

> On Tue, Dec 01, 2009 at 11:04:56PM +0100, Vladimir '=CF=86-coder/ph=
coder'=20
>  Serbinenko wrote:
>> Bruce Dubbs wrote:
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>>> Bruce Dubbs wrote:
>>>>> I am trying to provide documentation about GRUB2 (1.97.1)
>>>>> customization for the Linux From Scratch book.  I am having =
=20
>>>>> quite a
>>>>> bit of trouble finding anything describing how to set up a spla=
sh
>>>>> screen directly in grub.cfg.
>>>
>>>> Could you help us with documenting grub better? Patches against =
=20
>>>> texinfo
>>>> manual are welcome
>>>
>>> I may be able to do that, however, I need to learn it myself.
>>> I don't really mind reading code either, but a general idea about
>>> where the drawing of the menu entries is located would be helpful=
.
>>>
>>> I quick check shows that GRUB2 has 287 .c files, but I suspect th=
at
>>> most of the menu customization is handled in the term/ directory.
>>>
>> Actually most is in normal/ and gfxmenu/. Some stuff is in term/=
=20
>> gfxterm.c
>
> And util/ (notably, util/grub.d) for the menu generation scripts.
>
> --=20
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide =
=20
> when (and
>  how) you may access your data; but nobody's threatening your =20
> freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


