Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fc2jm-00083o-Ug
	for mharc-grub-devel@gnu.org; Fri, 05 May 2006 12:01:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fc2jl-00082i-5X
	for grub-devel@gnu.org; Fri, 05 May 2006 12:01:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fc2ji-000806-3c
	for grub-devel@gnu.org; Fri, 05 May 2006 12:01:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fc2jh-0007zN-NH
	for grub-devel@gnu.org; Fri, 05 May 2006 12:00:57 -0400
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fc2js-00025J-VR
	for grub-devel@gnu.org; Fri, 05 May 2006 12:01:09 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 2B6C5F8
	for <grub-devel@gnu.org>; Fri,  5 May 2006 18:00:54 +0200 (CEST)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Fri, 5 May 2006 18:00:54 +0200 (CEST)
Message-ID: <1634.213.192.3.1.1146844854.squirrel@drak.ucw.cz>
In-Reply-To: <87irokn1k8.fsf@xs4all.nl>
References: <002101c66f09$ada21ff0$0b00a8c0@yoda> <87irokn1k8.fsf@xs4all.nl>
Date: Fri, 5 May 2006 18:00:54 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: RE : grub-emu state of the art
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
X-List-Received-Date: Fri, 05 May 2006 16:01:01 -0000

>> Little changes in source code, though I had to adapt asm files to
>> passing parameters in stack (I compile without -mregparm=3D3 -mrtd opt=
ions
>> as I didn't want to recompile the whole C library with those passing
>> parameters conventions).
>
> It would be nice to get this to work for the regular modules too.  In
> that case we do not need two set of modules.  Besides that, it should
> also work on the PPC, for example.  Which is a lot harder.

I tried that a year ago and I failed: There are lots of hooks, and you
don't know if passed pointer is pointer to function from module
(with -mregparm) or from main binary (w/o -mregparm).

The only solution that comes to my mind now is to have all function
declaration with -mregparm gcc directives. Then all grub functions
will be with -mregparm and all standard library functions without.
Other option will be recompiling standard libraries or creating some
wrappers for them. But again, we must be careful when manipulating
pointers to functions...

I was also thinking about throwing the -mregparm stuff away, but other
developers here want it.

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



