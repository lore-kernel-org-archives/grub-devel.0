Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HjcNk-0004H3-9z
	for mharc-grub-devel@gnu.org; Thu, 03 May 2007 10:34:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HjcNi-0004BF-Id
	for grub-devel@gnu.org; Thu, 03 May 2007 10:34:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HjcNi-00049q-0u
	for grub-devel@gnu.org; Thu, 03 May 2007 10:34:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HjcNh-00049W-SL
	for grub-devel@gnu.org; Thu, 03 May 2007 10:34:05 -0400
Received: from wx-out-0506.google.com ([66.249.82.224])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jyckcrl@gmail.com>) id 1HjcHA-00019d-98
	for grub-devel@gnu.org; Thu, 03 May 2007 10:27:20 -0400
Received: by wx-out-0506.google.com with SMTP id s17so476076wxc
	for <grub-devel@gnu.org>; Thu, 03 May 2007 07:27:19 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=ZL7kojM32pJ/8IIWT4P2SA76D0pK9Jqn7mMnt4b2zACVRI+lgYc8zUa7yyXEa3OKnIgOFQlo7/Q8mNfzRKc5Y6dzWjXcf+qtP3CHs5jga/4PYalg1/lVheSN+kJonRIoAk5YU+JMdSp0GMfvQUiuho1nAnJKO9IUK9TFEXbZ788=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=WVjCkZut//9kcHlirQ/SEwCVNPU2Aj0mqF076z8bBx+CtY5SWKAd2Hk5Kw08mrwqaQK7xJwryllmH+vegI7l0nj14X8O1+13/ZfQd+uuBM89lYnfuJl6fQ9X1+aCDh0/L/QcZMGW62Bf9hA+kv3pTWWDhS9JkI1yCFzGMRO0Sl0=
Received: by 10.90.90.16 with SMTP id n16mr1792332agb.1178202438571;
	Thu, 03 May 2007 07:27:18 -0700 (PDT)
Received: by 10.90.100.11 with HTTP; Thu, 3 May 2007 07:27:18 -0700 (PDT)
Message-ID: <5f4e66f70705030727u12b40f5al56260660d5afce95@mail.gmail.com>
Date: Thu, 3 May 2007 16:27:18 +0200
From: "=?ISO-8859-1?Q?Javier_Rodr=EDguez_S=E1nchez?=" <jyckcrl@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070503141708.GA1668@aragorn>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15718_32398192.1178202438446"
References: <20070501191808.GA19766@aragorn>
	<5f4e66f70705030633w2dc3492dtdd34bb69da58fcbd@mail.gmail.com>
	<20070503141708.GA1668@aragorn>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GPT on PC/BIOS computers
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
X-List-Received-Date: Thu, 03 May 2007 14:34:06 -0000

------=_Part_15718_32398192.1178202438446
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Great!, now It compile, when I return to home, I will try it on my
MacBookPro. When I have the results I will post them here.

Thanks

2007/5/3, Robert Millan <rmh@aybabtu.com>:
>
> On Thu, May 03, 2007 at 03:33:58PM +0200, Javier Rodr=EDguez S=E1nchez wr=
ote:
> > Hello Robert,
> >
> > I have applied the patch to the latest CVS rev. but when I compile grub=
2
> I
> > get this error:
> >
> > grub_setup-util_i386_pc_grub_setup.o: In function `main':
> > /usr/src/grub2/util/i386/pc/grub-setup.c:666: undefined reference to
> > `grub_gpt_partition_map_init'
> > /usr/src/grub2/util/i386/pc/grub-setup.c:768: undefined reference to
> > `grub_gpt_partition_map_fini'
> > collect2: ld returned 1 exit status
> > make: *** [grub-setup] Error 1
>
> Did you regenerate conf/i386-pc.mk ?
>
>   ruby genmk.rb < conf/i386-pc.rmk > conf/i386-pc.mk
>
> --
> Robert Millan
>
> My spam trap is honeypot@aybabtu.com.  Note: this address is only intende=
d
> for spam harvesters.  Writing to it will get you added to my black list.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_15718_32398192.1178202438446
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Great!, now It compile, when I return to home, I will try it on my MacBookP=
ro. When I have the results I will post them here.<br><br>Thanks<br><br><di=
v><span class=3D"gmail_quote">2007/5/3, Robert Millan &lt;<a href=3D"mailto=
:rmh@aybabtu.com">
rmh@aybabtu.com</a>&gt;:</span><blockquote class=3D"gmail_quote" style=3D"b=
order-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddin=
g-left: 1ex;">On Thu, May 03, 2007 at 03:33:58PM +0200, Javier Rodr=EDguez =
S=E1nchez wrote:
<br>&gt; Hello Robert,<br>&gt;<br>&gt; I have applied the patch to the late=
st CVS rev. but when I compile grub2 I<br>&gt; get this error:<br>&gt;<br>&=
gt; grub_setup-util_i386_pc_grub_setup.o: In function `main&#39;:<br>&gt; /=
usr/src/grub2/util/i386/pc/grub-
setup.c:666: undefined reference to<br>&gt; `grub_gpt_partition_map_init&#3=
9;<br>&gt; /usr/src/grub2/util/i386/pc/grub-setup.c:768: undefined referenc=
e to<br>&gt; `grub_gpt_partition_map_fini&#39;<br>&gt; collect2: ld returne=
d 1 exit status
<br>&gt; make: *** [grub-setup] Error 1<br><br>Did you regenerate conf/i386=
-<a href=3D"http://pc.mk">pc.mk</a> ?<br><br>&nbsp;&nbsp;ruby genmk.rb &lt;=
 conf/i386-pc.rmk &gt; conf/i386-<a href=3D"http://pc.mk">pc.mk</a><br><br>=
--<br>Robert Millan
<br><br>My spam trap is <a href=3D"mailto:honeypot@aybabtu.com">honeypot@ay=
babtu.com</a>.&nbsp;&nbsp;Note: this address is only intended<br>for spam h=
arvesters.&nbsp;&nbsp;Writing to it will get you added to my black list.<br=
><br><br>_______________________________________________
<br>Grub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org">Grub-d=
evel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman/listinfo/grub-d=
evel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote>
</div><br>

------=_Part_15718_32398192.1178202438446--


