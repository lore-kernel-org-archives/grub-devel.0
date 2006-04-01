Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPkti-0005Sl-RF
	for mharc-grub-devel@gnu.org; Sat, 01 Apr 2006 13:32:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPkth-0005SC-D6
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:32:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPktg-0005Rf-Ep
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:32:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPktf-0005Rb-VQ
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:32:28 -0500
Received: from [66.249.92.207] (helo=uproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPkwL-0003H7-5a
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:35:13 -0500
Received: by uproxy.gmail.com with SMTP id m3so529157ugc
	for <grub-devel@gnu.org>; Sat, 01 Apr 2006 10:32:26 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Dcnj7Xow9JfD/QelvKciAHBX0aGXMpkvuC8ecJkYcIBF9U7thxMFXgatujyBXI2J9TyxznuIdmcULQqf6IsrUjsvoHK1rhygpmVidJYw0yK9O86ifXmH28Mp1ZSmowSlZAFt03y7w+xO2WYHB/u6AGl+8VJaqe3Z/wW/QBxDlBo=
Received: by 10.78.17.4 with SMTP id 4mr69467huq;
	Sat, 01 Apr 2006 10:32:25 -0800 (PST)
Received: by 10.78.48.17 with HTTP; Sat, 1 Apr 2006 10:32:25 -0800 (PST)
Message-ID: <437e81e00604011032j2e64bbd7ndb5b2e637c5f4af9@mail.gmail.com>
Date: Sat, 1 Apr 2006 10:32:25 -0800
From: "Z3tbl4 []" <z3tbl4@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <442eb29a.7d8f0f21.5e62.3520SMTPIN_ADDED@mx.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <442eb29a.7d8f0f21.5e62.3520SMTPIN_ADDED@mx.gmail.com>
Subject: Re: Grub-devel Digest, Vol 26, Issue 1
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
X-List-Received-Date: Sat, 01 Apr 2006 18:32:29 -0000

Christian Laursen, nobody could help you HERE, i tried to get some
help about week with no result. but i still don't loose a hope.

2006/4/1, grub-devel-request@gnu.org <grub-devel-request@gnu.org>:
> Send Grub-devel mailing list submissions to
>        grub-devel@gnu.org
>
> To subscribe or unsubscribe via the World Wide Web, visit
>        http://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
>        grub-devel-request@gnu.org
>
> You can reach the person managing the list at
>        grub-devel-owner@gnu.org
>
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>
>
> Today's Topics:
>
>   1. Problem building grub 1.93 on FreeBSD (Christian Laursen)
>   2. [patch] fixed menu so you can use it... (Vesa J??skel?inen)
>   3. Re: [patch] fixed menu so you can use it... (Marco Gerards)
>   4. TCP timers and telnet (Marco Gerards)
>   5. Re: TCP timers and telnet (Yoshinori K. Okuji)
>   6. Re: TCP timers and telnet (Marco Gerards)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Fri, 31 Mar 2006 19:48:01 +0200
> From: Christian Laursen <xi@borderworlds.dk>
> Subject: Problem building grub 1.93 on FreeBSD
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Message-ID: <86r74i1p66.fsf@borg.borderworlds.dk>
> Content-Type: text/plain; charset=3Dus-ascii
>
> I am attempting to build grub 1.93 on FreeBSD but are experiencing proble=
ms
> when trying to tell the configure script where to find the LZO library.
>
> Lzo 2 is installed and located in /usr/local/lib:
>
> -rw-r--r--  1 root  wheel  161066 Mar 31 15:33 /usr/local/lib/liblzo2.a
> -rwxr-xr-x  1 root  wheel     798 Mar 31 15:33 /usr/local/lib/liblzo2.la
> lrwxr-xr-x  1 root  wheel      12 Mar 31 15:33 /usr/local/lib/liblzo2.so =
-> liblzo2.so.2
> -rwxr-xr-x  1 root  wheel  120428 Mar 31 15:33 /usr/local/lib/liblzo2.so.=
2
>
> I am defining LDFLAGS and CFLAGS before running ./configure they do not
> seem to be used when trying to detect LZO.
>
> The typescript of the configure run is here:
> http://borderworlds.dk/~xi/grub2/configure.txt
>
> The config.log is here:
> http://borderworlds.dk/~xi/grub2/config.log
>
> As far as I can see, my CFLAGS and LDFLAGS are used in some of the tests
> but not in the last ones when trying to detect LZO. I don't understand
> autoconf enough to figure out how to fix this so any hints would be
> greatly appreciated.
>
> Thanks.
>
> --
> Christian Laursen
>
>
>
>
> ------------------------------
>
> Message: 2
> Date: Sat, 01 Apr 2006 17:32:42 +0300
> From: Vesa J??skel?inen <chaac@nic.fi>
> Subject: [patch] fixed menu so you can use it...
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Message-ID: <442E8F0A.30803@nic.fi>
> Content-Type: text/plain; charset=3D"utf-8"
>
> Hi,
>
> I made some fixes to menu. Now you can even select a menu entry :).
>
> There were also some odd code in elsewhere so I fixed some issues
> related to those too.
>
> Thanks,
> Vesa J=C3=A4=C3=A4skel=C3=A4inen
> -------------- next part --------------
> Index: ChangeLog
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> RCS file: /sources/grub/grub2/ChangeLog,v
> retrieving revision 1.228
> diff -u -r1.228 ChangeLog
> --- ChangeLog   31 Mar 2006 14:26:33 -0000      1.228
> +++ ChangeLog   1 Apr 2006 14:28:58 -0000
> @@ -1,3 +1,9 @@
> +2006-04-01  Vesa Jaaskelainen  <chaac@nic.fi>
> +
> +       * normal/main.c (grub_normal_menu_addentry): Fixed menu size
> +       calculation.
> +       (read_config_file): Made it to close file before returning.
> +
>  2006-03-31  Vesa Jaaskelainen  <chaac@nic.fi>
>
>        * DISTLIST: Added include/grub/i386/pc/vbeblit.h,
> Index: normal/main.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> RCS file: /sources/grub/grub2/normal/main.c,v
> retrieving revision 1.14
> diff -u -r1.14 main.c
> --- normal/main.c       17 Jan 2006 09:50:47 -0000      1.14
> +++ normal/main.c       1 Apr 2006 14:28:59 -0000
> @@ -153,6 +153,8 @@
>   (*last)->next =3D 0;
>   (*last)->sourcecode =3D sourcecode;
>
> +  current_menu->size++;
> +
>   return GRUB_ERR_NONE;
>  }
>
> @@ -223,10 +225,8 @@
>       grub_script_free (parsed_script);
>     }
>
> -  return newmenu;
> -
>   grub_file_close (file);
> -  return 0;
> +  return newmenu;
>  }
>
>  /* This starts the normal mode.  */
>
> ------------------------------
>
> Message: 3
> Date: Sat, 01 Apr 2006 16:37:46 +0200
> From: Marco Gerards <mgerards@xs4all.nl>
> Subject: Re: [patch] fixed menu so you can use it...
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Message-ID: <873bgx9xad.fsf@xs4all.nl>
> Content-Type: text/plain; charset=3Diso-8859-1
>
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>
> Hi Vesa,
>
> > I made some fixes to menu. Now you can even select a menu entry :).
> >
> > There were also some odd code in elsewhere so I fixed some issues
> > related to those too.
>
> This looks fine to me.  Please apply it.
>
> Thanks,
> Marco
>
>
>
>
>
> ------------------------------
>
> Message: 4
> Date: Sat, 01 Apr 2006 18:15:43 +0200
> From: Marco Gerards <mgerards@xs4all.nl>
> Subject: TCP timers and telnet
> To: The development of GRUB <grub-devel@gnu.org>
> Message-ID: <87y7yp8e6o.fsf@xs4all.nl>
> Content-Type: text/plain; charset=3Dus-ascii
>
> Hi,
>
> Lately I have been reading a bit about Open Firmware and that it has
> TCP support and support to telnet into an Open firmware box:
> http://developer.apple.com/technotes/tn/tn2004.html
>
> So I was thinking, why not add such functionality to GRUB 2?  It's
> easy to implement with the networking code I currently have.  The only
> thing about it that sucks is that we have to implement multitheading,
> kinda...
>
> My idea is that we use the timer interrupt to regularly schedule time
> for the TCP timers and the incoming telnet connections.  It will not
> be very hard to implement, but we have to think about how to do proper
> locking.  We will at least need locking in disk access and for the
> loaders.  So only in a small part of GRUB.
>
> What do you guys think?  I think it is not as hard as it sounds now...
>
> Thanks,
> Marco
>
>
>
>
>
>
> ------------------------------
>
> Message: 5
> Date: Sat, 1 Apr 2006 18:25:14 +0200
> From: "Yoshinori K. Okuji" <okuji@enbug.org>
> Subject: Re: TCP timers and telnet
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Message-ID: <200604011825.15250.okuji@enbug.org>
> Content-Type: text/plain;  charset=3D"iso-8859-1"
>
> On Saturday 01 April 2006 18:15, Marco Gerards wrote:
> > So I was thinking, why not add such functionality to GRUB 2?  It's
> > easy to implement with the networking code I currently have.  The only
> > thing about it that sucks is that we have to implement multitheading,
> > kinda...
>
> I object to multithreading. It makes our life just harder. I prefer an
> event-driven approach as you suggested before.
>
> Okuji
>
>
>
>
> ------------------------------
>
> Message: 6
> Date: Sat, 01 Apr 2006 18:30:52 +0200
> From: Marco Gerards <mgerards@xs4all.nl>
> Subject: Re: TCP timers and telnet
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Message-ID: <87u09d8dhf.fsf@xs4all.nl>
> Content-Type: text/plain; charset=3Dus-ascii
>
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>
> > On Saturday 01 April 2006 18:15, Marco Gerards wrote:
> >> So I was thinking, why not add such functionality to GRUB 2?  It's
> >> easy to implement with the networking code I currently have.  The only
> >> thing about it that sucks is that we have to implement multitheading,
> >> kinda...
> >
> > I object to multithreading. It makes our life just harder. I prefer an
> > event-driven approach as you suggested before.
>
> My previous suggestion would have worked, if you didn't telnet into
> GRUB.  The current discussion is about having multiple different GRUB
> sessions simultaniously.  So in that case you will need locking, etc.
>
> --
> Marco
>
>
>
>
>
> ------------------------------
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> End of Grub-devel Digest, Vol 26, Issue 1
> *****************************************
>


