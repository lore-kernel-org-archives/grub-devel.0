Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F64Ya-0003uA-V0
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2006 06:29:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F64YC-0003d7-Un
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:28:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F64Y6-0003bU-3g
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:28:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F64Xp-0003Ua-Ja
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:28:34 -0500
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F64XN-000086-2G
	for grub-devel@gnu.org; Mon, 06 Feb 2006 06:28:05 -0500
Received: from mail.morph.sk (meta.morph.sk [147.175.55.175])
	by meta.morph.sk (Postfix) with ESMTP id 6489D3AC
	for <grub-devel@gnu.org>; Mon,  6 Feb 2006 12:22:19 +0100 (CET)
Received: from 213.81.186.66 (SquirrelMail authenticated user lkundrak)
	by mail.morph.sk with HTTP; Mon, 6 Feb 2006 12:22:19 +0100 (CET)
Message-ID: <1103.213.81.186.66.1139224939.squirrel@mail.morph.sk>
In-Reply-To: <200602042226.17904.okuji@enbug.org>
References: <200602031210.k13CAlbN013146@ALPHA.tu-sofia.bg>
	<200602042226.17904.okuji@enbug.org>
Date: Mon, 6 Feb 2006 12:22:19 +0100 (CET)
From: "Lubomir Kundrak" <lkundrak@skosi.org>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: serial line - file interface
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Feb 2006 11:29:11 -0000

Would it be hard to implement SLIP driver in existing network code?

> On Friday 03 February 2006 13:10, Kiril Paunov wrote:
>> I hope that this will be interesting for you...
>
> Great. :)
>
>> I'm making some experiments with embedde OS, currently with RTEMS on
>> i386.
>> I use some PC (to hand) for my tests and got to the problem with
>> booting.
>> See, it's just to much time for each boot! So I made some changes to
>> grub
>> to be able to boot images from the serial line. I know that there are
>> better sulutions for this problem but maybe this can help on some way =
to
>> the grub project. There is a new command 'comload' - it's a bit silly
>> but
>> that's Ok for me. That's what I have used first... before the idea for
>> the
>> `(com)' device.
>
> I'd like to ask why you invented your own protocol. Why don't you use a=
n
> existing protocol, for example, Kermit?
>
>> + * include/grub/comio.h io/comio.c: New file interface.
>> + This allows to download and boot ower the serial line.
>> + I't usefull for people that work with embedded systems.
>> + It's not very good covered by the file interface but i't
>> + works well. There is not a good abstraction for this kind
>> + off filesystem (net/serial/???)!!!
>
> This should be handled by the network device layer. Actually, the purpo=
se
> of
> "net" devices in GRUB 2 is to support all non-disk devices.
>
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


-------------------------------------------------------------------------=
--
  o        Lubomir Kundrak
 =B0O=B0        <lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)        SKOSI -- Slovak OpenSource Initiative
-------------------------------------------------------------------------=
--



