Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPzXC-0007Zx-Fo
	for mharc-grub-devel@gnu.org; Sun, 02 Apr 2006 06:10:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPzXB-0007Zs-Ez
	for grub-devel@gnu.org; Sun, 02 Apr 2006 06:10:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPzX8-0007Zc-8M
	for grub-devel@gnu.org; Sun, 02 Apr 2006 06:10:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPzX8-0007ZZ-0K
	for grub-devel@gnu.org; Sun, 02 Apr 2006 06:10:10 -0400
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPzZw-0007qP-Fb
	for grub-devel@gnu.org; Sun, 02 Apr 2006 06:13:04 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 1CE4994
	for <grub-devel@gnu.org>; Sun,  2 Apr 2006 12:10:08 +0200 (CEST)
Received: from 84.242.81.204 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Sun, 2 Apr 2006 12:10:08 +0200 (CEST)
Message-ID: <1077.84.242.81.204.1143972608.squirrel@drak.ucw.cz>
In-Reply-To: <6d34f88ca003c35fd5b2a062aad2ade4@penguinppc.org>
References: <87y7yp8e6o.fsf@xs4all.nl> <200604011825.15250.okuji@enbug.org>
	<87u09d8dhf.fsf@xs4all.nl>
	<6d34f88ca003c35fd5b2a062aad2ade4@penguinppc.org>
Date: Sun, 2 Apr 2006 12:10:08 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: TCP timers and telnet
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
X-List-Received-Date: Sun, 02 Apr 2006 10:10:13 -0000


On 1 Duben 2006, 20:31, Hollis Blanchard napsal(a):
> On Apr 1, 2006, at 10:30 AM, Marco Gerards wrote:
>
>> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>>
>>> On Saturday 01 April 2006 18:15, Marco Gerards wrote:
>>>> So I was thinking, why not add such functionality to GRUB 2?  It's
>>>> easy to implement with the networking code I currently have.  The
>>>> only
>>>> thing about it that sucks is that we have to implement multitheading=
,
>>>> kinda...
>>>
>>> I object to multithreading. It makes our life just harder. I prefer a=
n
>>> event-driven approach as you suggested before.
>>
>> My previous suggestion would have worked, if you didn't telnet into
>> GRUB.  The current discussion is about having multiple different GRUB
>> sessions simultaniously.  So in that case you will need locking, etc.
>
> What about allowing only a single telnet connection? Or multiple
> connections, but they all show the same session?
>
> -Hollis

I also think that multiHEADing is okay. I think there is no use for
multiUSER (and multitasking). The only thing when you don't want terminal=
s
to "share contents" is when one of them is used for logging. So I propose
that there can be any number of terminals, and widgets (like menus,...)
should be handled by them (so there can be parallel session 80x25, 190x64=
,
braille and speech...), but controlling grub will be UNIsession, i.e.
selecting menu entry, typing on command line, etc. will show on all heads=
.

More like 'VNC' but with support for different terminal devices...

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



