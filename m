Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvZDE-0005TH-A7
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2009 11:45:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvZDD-0005Rz-2c
	for grub-devel@gnu.org; Sun, 19 Apr 2009 11:45:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvZD8-0005K4-Ea
	for grub-devel@gnu.org; Sun, 19 Apr 2009 11:45:42 -0400
Received: from [199.232.76.173] (port=34616 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvZD8-0005K1-89
	for grub-devel@gnu.org; Sun, 19 Apr 2009 11:45:38 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:41123)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LvZD7-0005Zg-LJ
	for grub-devel@gnu.org; Sun, 19 Apr 2009 11:45:38 -0400
Received: by ewy4 with SMTP id 4so1507522ewy.42
	for <grub-devel@gnu.org>; Sun, 19 Apr 2009 08:45:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=zBxW3djnuPlg+xBlt0lpRXyKVYXzo1EnyqnQvGoDeTM=;
	b=U9NdbFJBpqVWDVYXDOZbtqOyRCKYc2XWg6J32W8jPnhB1OtVTlYN0RbYcH5K3qgx1L
	3YRqCTRMmbpzgbG5F8j78FvVFe/s4eH5K06c3B+VO6PRnDaFof0pn6X6pA+Kg6a61wU0
	Vsdr+iHDM1J1ro9kCqkSyg8tR2z8RN+1XXOAU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YirxMiKQnwTMN9BC2chbzV9o9sjcFNNjE4c/UCmFXrB0LLeqsKvqyGj/DOxfKew+52
	u1DhFy5E8iYgWBtbBj90GzVFhcarZ797xwdI9RhnBhwc+EAIwUd8HdAaW5EatMm+OSHP
	TmBBRTvzvykmkLu3glUNu5DhiXU+0m30lpvQE=
MIME-Version: 1.0
Received: by 10.210.27.20 with SMTP id a20mr3914956eba.78.1240155936708; Sun, 
	19 Apr 2009 08:45:36 -0700 (PDT)
In-Reply-To: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
References: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
Date: Sun, 19 Apr 2009 17:45:36 +0200
Message-ID: <d7ead6de0904190845v695fededy175f2632cf127e7@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c0df012d7260467ea4ea2
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Idea: Move kernel to upper memory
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
X-List-Received-Date: Sun, 19 Apr 2009 15:45:43 -0000

--0015174c0df012d7260467ea4ea2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello, I resurrect this thread because of the recent developement in
preboot, mmap and drivemap this subject becomes very actual

On Fri, Aug 29, 2008 at 1:15 PM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> The traditional memory is quite small, and is used by real mode apps.
> By moving grub2 kernel to upper memory, it's possible to keep it after
> dos started, and we can invoke grub2 service using interrupts. One
> important usage is to provide disk related function to dos via int 13,
> for example, loopback device, ata/usb disk or linux software raid. It
> would also be possible to reenter grub2 at any time.
>
> I have thought of a method to implement this. First, we put kernel
> code in a module kernel.mod. The platform initialization code is
> separated and placed in startup.img. Startup.img would do things like
> getting memory map, relocate real mode trunk and save the information
> in a platform dependent structure. It then pass it to the first
> module, which would be kernel.mod. kernel.mod relocates itself and
> other embedded modules to upper memory, then calls the entry point for
> further tasks.
>
> One advantage of this scheme is that symlist.c is not longer needed.
> Kernel is a module, other module can use its exported function. And
> platform dependent data and function, such as efi system table, x86
> interrupt call, etc, can be passed using a structure.
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174c0df012d7260467ea4ea2
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello, I resurrect this thread because of the recent developement in preboo=
t, mmap and drivemap this subject becomes very actual<br><br><div class=3D"=
gmail_quote">On Fri, Aug 29, 2008 at 1:15 PM, Bean <span dir=3D"ltr">&lt;<a=
 href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt;</span> wro=
te:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Hi,<br>
<br>
The traditional memory is quite small, and is used by real mode apps.<br>
By moving grub2 kernel to upper memory, it&#39;s possible to keep it after<=
br>
dos started, and we can invoke grub2 service using interrupts. One<br>
important usage is to provide disk related function to dos via int 13,<br>
for example, loopback device, ata/usb disk or linux software raid. It<br>
would also be possible to reenter grub2 at any time.<br>
<br>
I have thought of a method to implement this. First, we put kernel<br>
code in a module kernel.mod. The platform initialization code is<br>
separated and placed in startup.img. Startup.img would do things like<br>
getting memory map, relocate real mode trunk and save the information<br>
in a platform dependent structure. It then pass it to the first<br>
module, which would be kernel.mod. kernel.mod relocates itself and<br>
other embedded modules to upper memory, then calls the entry point for<br>
further tasks.<br>
<br>
One advantage of this scheme is that symlist.c is not longer needed.<br>
Kernel is a module, other module can use its exported function. And<br>
platform dependent data and function, such as efi system table, x86<br>
interrupt call, etc, can be passed using a structure.<br>
<font color=3D"#888888"><br>
--<br>
Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br>

--0015174c0df012d7260467ea4ea2--


