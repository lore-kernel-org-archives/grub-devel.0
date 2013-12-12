Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vr8tE-0007fb-Fw
	for mharc-grub-devel@gnu.org; Thu, 12 Dec 2013 11:13:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr8t7-0007dI-CT
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:13:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr8t1-0000rt-Me
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:13:21 -0500
Received: from mail-we0-x235.google.com ([2a00:1450:400c:c03::235]:53490)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vr8t1-0000rZ-Br
	for grub-devel@gnu.org; Thu, 12 Dec 2013 11:13:15 -0500
Received: by mail-we0-f181.google.com with SMTP id x55so679295wes.12
	for <grub-devel@gnu.org>; Thu, 12 Dec 2013 08:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=XOgou3wKw9Xef4qkUUt0uGg7LmLJuRwW1VF3DBfYgfs=;
	b=ThvL3+lugRLJMbdUxuqCJLozrYywPSgYgIAazfoJHLBgsaQOE58Im4i3eugjGvI4w2
	0i3WckFNL3UuRTPIfgLQ3i+Km4Zz7FoeHv6JWyVSc0txo+1UGFJuTUSQiJWO10yiJ1hu
	yOxRs1jLcYVfZAstZx4ewdFYe5ETsZQsMRM5lLv0jsDPILy+0FelfRxy49XYq+BlkqfW
	Sk1Sbk7BmJvJsdnrsT6hpOp2k840Lt/WOfQNS0mMXtNhs9ddjbzf3uhHTFsFcXuy6kUF
	TY4HdhYG/Wc/cXgee3SskzbGeSG5Tcx8WUM0v3uF+fswUNo+ovNr4aMGYpZ7qBzDO7IC
	ddbw==
MIME-Version: 1.0
X-Received: by 10.180.211.199 with SMTP id ne7mr8374101wic.6.1386864793737;
	Thu, 12 Dec 2013 08:13:13 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 12 Dec 2013 08:13:13 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 12 Dec 2013 08:13:13 -0800 (PST)
In-Reply-To: <20131212194805.5d81a2e7@opensuse.site>
References: <20131212153643.GA1431@riva.ucam.org>
	<20131212153722.GC1431@riva.ucam.org>
	<20131212194805.5d81a2e7@opensuse.site>
Date: Thu, 12 Dec 2013 17:13:13 +0100
Message-ID: <CAEaD8JMdjAkxSfU4vCu=aQ2KL7iS5iRLv67KumQAqdN_npemwQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] Accept environment variables on the command line for
	Xen.
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel <xen-devel@lists.xenproject.org>
Content-Type: multipart/alternative; boundary=001a11c3473a61def704ed589fe0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::235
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
X-List-Received-Date: Thu, 12 Dec 2013 16:13:26 -0000

--001a11c3473a61def704ed589fe0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I was about to post similar remarks. I'm on phone so will tell just the key
points.
- Most of GRUB platforms have command lines. I.a xen, efi, loongson,
ieee1275, arc.
- Many platforms add their own command line arguments even if user didn't
ask for it. Those shouldn't interfere. In your patch root=3Dsda1 from xen
will either be lost or will clobber GRUB root.
- IEEE1275 code already looks into command line. If it does sth sane it
could be used as base, otherwise it should be replaced with sth common.
- Perhaps we should use some prefix to avoid unintended clobbering.
- There should be a way to emulate pvgrub1 behaviour which took config name
from commandline. Perhaps pvgrub2 should even do it by default (by using
legacy_configfile)
On Dec 12, 2013 4:48 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> =D0=92 Thu, 12 Dec 2013 15:37:22 +0000
> Colin Watson <cjwatson@ubuntu.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > * grub-core/kern/xen/init.c (fetch_command_line_word): New function.
> > (parse_command_line): Likewise.
> > (grub_machine_init): Call parse_command_line.
> > ---
> >  ChangeLog                 |  8 ++++++++
> >  grub-core/kern/xen/init.c | 44
> ++++++++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 52 insertions(+)
> >
> > diff --git a/ChangeLog b/ChangeLog
> > index 766fe4b..fc86601 100644
> > --- a/ChangeLog
> > +++ b/ChangeLog
> > @@ -1,5 +1,13 @@
> >  2013-12-12  Colin Watson  <cjwatson@ubuntu.com>
> >
> > +     Accept environment variables on the command line for Xen.
> > +
>
> Thank you!
>
> It may make sense to generalize it to other archs. At least EFI
> definitely comes in mind. In this case platform specific part is only
> to fetch parameter string(s). What about
>
> - move fetch_command_line_word and parse_command_line to separate file
>   that is included for specific platforms only
> - make each platform that can accept fetch parameters in platform
>   specific way and call common code (parse_command_line)
>
> Does it make sense?
>
> I will add EFI part then later.
>
> > +     * grub-core/kern/xen/init.c (fetch_command_line_word): New
> function.
> > +     (parse_command_line): Likewise.
> > +     (grub_machine_init): Call parse_command_line.
> > +
> > +2013-12-12  Colin Watson  <cjwatson@ubuntu.com>
> > +
> >       Add an option to exclude devices from search results.
> >
> >       * grub-core/commands/search.c (struct search_ctx): Add excludes a=
nd
> > diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c
> > index 1d8eaec..eb9b8b3 100644
> > --- a/grub-core/kern/xen/init.c
> > +++ b/grub-core/kern/xen/init.c
> > @@ -525,6 +525,48 @@ map_all_pages (void)
> >    grub_mm_init_region ((void *) heap_start, heap_end - heap_start);
> >  }
> >
> > +static char *
> > + (char *pos, char **word)
> > +{
> > +  while (grub_isspace (*pos))
> > +    pos++;
> > +
> > +  if (!*pos)
> > +    return NULL;
> > +
> > +  *word =3D pos;
> > +  while (*pos && !grub_isspace (*pos))
> > +    pos++;
> > +  if (*pos)
> > +    *pos++ =3D '\0';
> > +  return pos;
> > +}
> > +
> > +static void
> > +parse_command_line (void)
> > +{
> > +  char *cmd_line;
> > +  char *pos, *word;
> > +
> > +  cmd_line =3D grub_malloc (MAX_GUEST_CMDLINE + 1);
> > +  grub_memcpy (cmd_line, grub_xen_start_page_addr->cmd_line,
> > +            MAX_GUEST_CMDLINE);
> > +  cmd_line[MAX_GUEST_CMDLINE] =3D '\0';
> > +  pos =3D cmd_line;
> > +  while ((pos =3D fetch_command_line_word (pos, &word)) !=3D NULL)
> > +    {
> > +      char *equals;
> > +
> > +      equals =3D grub_strchr (word, '=3D');
> > +      if (!equals)
> > +     continue;
> > +
> > +      *equals =3D '\0';
> > +      grub_env_set (word, equals + 1);
> > +    }
> > +  grub_free (cmd_line);
> > +}
> > +
> >  extern char _end[];
> >
> >  void
> > @@ -547,6 +589,8 @@ grub_machine_init (void)
> >    grub_xendisk_init ();
> >
> >    grub_boot_init ();
> > +
> > +  parse_command_line ();
> >  }
> >
> >  void
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c3473a61def704ed589fe0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>I was about to post similar remarks. I&#39;m on phone so will tell just =
the key points.<br>
- Most of GRUB platforms have command lines. I.a xen, efi, loongson, ieee12=
75, arc.<br>
- Many platforms add their own command line arguments even if user didn&#39=
;t ask for it. Those shouldn&#39;t interfere. In your patch root=3Dsda1 fro=
m xen will either be lost or will clobber GRUB root.<br>
- IEEE1275 code already looks into command line. If it does sth sane it cou=
ld be used as base, otherwise it should be replaced with sth common.<br>
- Perhaps we should use some prefix to avoid unintended clobbering.<br>
- There should be a way to emulate pvgrub1 behaviour which took config name=
 from commandline. Perhaps pvgrub2 should even do it by default (by using l=
egacy_configfile)</p>
<div class=3D"gmail_quote">On Dec 12, 2013 4:48 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=D0=92 Thu, 12 Dec 2013 15:37:22 +0000<br>
Colin Watson &lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com=
</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; * grub-core/kern/xen/init.c (fetch_command_line_word): New function.<b=
r>
&gt; (parse_command_line): Likewise.<br>
&gt; (grub_machine_init): Call parse_command_line.<br>
&gt; ---<br>
&gt; =C2=A0ChangeLog =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | =C2=A08 ++++++++<br>
&gt; =C2=A0grub-core/kern/xen/init.c | 44 +++++++++++++++++++++++++++++++++=
+++++++++++<br>
&gt; =C2=A02 files changed, 52 insertions(+)<br>
&gt;<br>
&gt; diff --git a/ChangeLog b/ChangeLog<br>
&gt; index 766fe4b..fc86601 100644<br>
&gt; --- a/ChangeLog<br>
&gt; +++ b/ChangeLog<br>
&gt; @@ -1,5 +1,13 @@<br>
&gt; =C2=A02013-12-12 =C2=A0Colin Watson =C2=A0&lt;<a href=3D"mailto:cjwats=
on@ubuntu.com">cjwatson@ubuntu.com</a>&gt;<br>
&gt;<br>
&gt; + =C2=A0 =C2=A0 Accept environment variables on the command line for X=
en.<br>
&gt; +<br>
<br>
Thank you!<br>
<br>
It may make sense to generalize it to other archs. At least EFI<br>
definitely comes in mind. In this case platform specific part is only<br>
to fetch parameter string(s). What about<br>
<br>
- move fetch_command_line_word and parse_command_line to separate file<br>
=C2=A0 that is included for specific platforms only<br>
- make each platform that can accept fetch parameters in platform<br>
=C2=A0 specific way and call common code (parse_command_line)<br>
<br>
Does it make sense?<br>
<br>
I will add EFI part then later.<br>
<br>
&gt; + =C2=A0 =C2=A0 * grub-core/kern/xen/init.c (fetch_command_line_word):=
 New function.<br>
&gt; + =C2=A0 =C2=A0 (parse_command_line): Likewise.<br>
&gt; + =C2=A0 =C2=A0 (grub_machine_init): Call parse_command_line.<br>
&gt; +<br>
&gt; +2013-12-12 =C2=A0Colin Watson =C2=A0&lt;<a href=3D"mailto:cjwatson@ub=
untu.com">cjwatson@ubuntu.com</a>&gt;<br>
&gt; +<br>
&gt; =C2=A0 =C2=A0 =C2=A0 Add an option to exclude devices from search resu=
lts.<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 * grub-core/commands/search.c (struct search_ctx)=
: Add excludes and<br>
&gt; diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c<br>
&gt; index 1d8eaec..eb9b8b3 100644<br>
&gt; --- a/grub-core/kern/xen/init.c<br>
&gt; +++ b/grub-core/kern/xen/init.c<br>
&gt; @@ -525,6 +525,48 @@ map_all_pages (void)<br>
&gt; =C2=A0 =C2=A0grub_mm_init_region ((void *) heap_start, heap_end - heap=
_start);<br>
&gt; =C2=A0}<br>
&gt;<br>
&gt; +static char *<br>
&gt; + (char *pos, char **word)<br>
&gt; +{<br>
&gt; + =C2=A0while (grub_isspace (*pos))<br>
&gt; + =C2=A0 =C2=A0pos++;<br>
&gt; +<br>
&gt; + =C2=A0if (!*pos)<br>
&gt; + =C2=A0 =C2=A0return NULL;<br>
&gt; +<br>
&gt; + =C2=A0*word =3D pos;<br>
&gt; + =C2=A0while (*pos &amp;&amp; !grub_isspace (*pos))<br>
&gt; + =C2=A0 =C2=A0pos++;<br>
&gt; + =C2=A0if (*pos)<br>
&gt; + =C2=A0 =C2=A0*pos++ =3D &#39;\0&#39;;<br>
&gt; + =C2=A0return pos;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +parse_command_line (void)<br>
&gt; +{<br>
&gt; + =C2=A0char *cmd_line;<br>
&gt; + =C2=A0char *pos, *word;<br>
&gt; +<br>
&gt; + =C2=A0cmd_line =3D grub_malloc (MAX_GUEST_CMDLINE + 1);<br>
&gt; + =C2=A0grub_memcpy (cmd_line, grub_xen_start_page_addr-&gt;cmd_line,<=
br>
&gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MAX_GUEST_CMDLINE);<br>
&gt; + =C2=A0cmd_line[MAX_GUEST_CMDLINE] =3D &#39;\0&#39;;<br>
&gt; + =C2=A0pos =3D cmd_line;<br>
&gt; + =C2=A0while ((pos =3D fetch_command_line_word (pos, &amp;word)) !=3D=
 NULL)<br>
&gt; + =C2=A0 =C2=A0{<br>
&gt; + =C2=A0 =C2=A0 =C2=A0char *equals;<br>
&gt; +<br>
&gt; + =C2=A0 =C2=A0 =C2=A0equals =3D grub_strchr (word, &#39;=3D&#39;);<br=
>
&gt; + =C2=A0 =C2=A0 =C2=A0if (!equals)<br>
&gt; + =C2=A0 =C2=A0 continue;<br>
&gt; +<br>
&gt; + =C2=A0 =C2=A0 =C2=A0*equals =3D &#39;\0&#39;;<br>
&gt; + =C2=A0 =C2=A0 =C2=A0grub_env_set (word, equals + 1);<br>
&gt; + =C2=A0 =C2=A0}<br>
&gt; + =C2=A0grub_free (cmd_line);<br>
&gt; +}<br>
&gt; +<br>
&gt; =C2=A0extern char _end[];<br>
&gt;<br>
&gt; =C2=A0void<br>
&gt; @@ -547,6 +589,8 @@ grub_machine_init (void)<br>
&gt; =C2=A0 =C2=A0grub_xendisk_init ();<br>
&gt;<br>
&gt; =C2=A0 =C2=A0grub_boot_init ();<br>
&gt; +<br>
&gt; + =C2=A0parse_command_line ();<br>
&gt; =C2=A0}<br>
&gt;<br>
&gt; =C2=A0void<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a11c3473a61def704ed589fe0--

