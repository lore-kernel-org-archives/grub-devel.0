Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnZvR-0003Os-K9
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 15:17:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59810)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnZvN-0003N7-JL
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:16:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnZvL-00052F-Qp
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:16:57 -0500
Received: from mail-ie0-x22a.google.com ([2607:f8b0:4001:c03::22a]:47687)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnZvL-00051z-Fm
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:16:55 -0500
Received: by mail-ie0-f170.google.com with SMTP id qd12so22194591ieb.15
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 12:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=v9Uo7/y8ZT22MTDbb/Wv2O8i18N/P+8cfTTCwgfD8WA=;
	b=P37PRhSfaxYrp/gImOFERlqgMgGcl7Gx24fcAdfwhTavwVTlDdT7L7Bc9jjR3sjoTg
	OXrna7FuKvoRPkGAKt3lKcmPb2+Z+yjUQhcDY3hoEoFSLYG8E/w9IWw0R84T3d6Xg3Ro
	UKGH6KHpYmJ2/rwtItRWjL2IbnGjs4xDZ4koC4XXL0DSZ/r96bsvY0x7gtkpW4NBLBMK
	pSe+AgTMsFC0Ero1dP48CIYES/7LIxyN5I5Fj0S7DKg9BI52QsHggED6K0Cnty1F58EJ
	fYytNhosaw8P5InG1HZ2ZDUz4Jn/i5MxK31cTuJaJTqbLXXP26LzBClYhsWMwwfPGsey
	VPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=v9Uo7/y8ZT22MTDbb/Wv2O8i18N/P+8cfTTCwgfD8WA=;
	b=RjeF/vOE59IWLOLl/GBqD09M4U8egJAX8D7P1Bw8oofxu9bVVKUICgLCGpsMChrYiY
	XP/AAVcQ0O/NtzrQyYoduvfsa1T91QcS8tFUn8C1yW4lpkYipKkz+w8mDyTUEld3oX9Y
	2DK73MHo2ybk11mL9odtA+fR3rYqhgPrI5I/rndIUhsCMjmu71WThRSlWu07WunIYF9g
	+Ags+JA7zId5hyQlXS4bR43IRHzZKXhEQFppUpHT4dkR8L/HwfGbGIiGaJaD9MtnVPy2
	QofXicVl60yMT4DVyGSK66NZfqct/4mXgXN2VpXZMenwHMa4V516ncjoWIKAp9sx27qs
	0ekg==
X-Gm-Message-State: ALoCoQmA8UDq8qhEWLyHMiTUOoOMmSL5RaVJ8bGZ0PMNw2pRI00qoQ4CgV6JOWQ7f+FNStzAUqMVVJtCAilVu/nTlQ4VT7dSZl6NYX7NjjCchGSyeloRbr4d9UAW5IRI40TZ7VZ4MYnA3+Swq8xdhmWGuKwSrzou/Me6zGU9ukIDFw5/7fX38slA8EIKWXxRgqzpnnVGmdy4
MIME-Version: 1.0
X-Received: by 10.50.62.3 with SMTP id u3mr19387373igr.49.1386015414519; Mon,
	02 Dec 2013 12:16:54 -0800 (PST)
Received: by 10.64.81.17 with HTTP; Mon, 2 Dec 2013 12:16:54 -0800 (PST)
In-Reply-To: <20131128213455.2aa3d691@opensuse.site>
References: <1385423208-18212-1-git-send-email-jonmccune@google.com>
	<20131128213455.2aa3d691@opensuse.site>
Date: Mon, 2 Dec 2013 12:16:54 -0800
Message-ID: <CADtfRCVW1djg-y64f=cxRPOb156zAZwpWcp-zc=U8bt4+HJFWw@mail.gmail.com>
Subject: Re: [PATCH v0] Require human interaction to go to normal shell if
	grub.cfg has a problem
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bdc15e86fa75b04ec92dce6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22a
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
X-List-Received-Date: Mon, 02 Dec 2013 20:16:59 -0000

--047d7bdc15e86fa75b04ec92dce6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Replying here instead of the install_c thread to try to keep it clean.  In
response to:

On Mon, Dec 2, 2013 at 11:18 AM, Andrey Borzenkov <arvidjaar@gmail.com>
 wrote:

> On Mon, Dec 2, 2013 at 11:09 PM, Jonathan McCune <jonmccune@google.com>
> wrote:
> > On Sat, Nov 9, 2013 at 4:51 AM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko
> > <phcoder@gmail.com> wrote:
> >>
> >> Hello, all. install_c is feature complete and I intent to make it
> >> upstream unless issues are raised until 16 Nov. It's available under
> >> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
> >
> >
> > I just realized that the option --grub-mkimage is now accepted silently
> > without having any effect in
> > util/grub-install-common.c:grub_install_parse(). This makes it no longe=
r
> > feasible to easily wrap the mkimage command.  While most of the
> meaningful
> > reasons to wrap grub-mkimage have now been added to grub-install, I've
> run
> > into something I'm struggling to work around:  How do I add custom
> contents
> > to a load.cfg, since util/grub-install.c seems to unconditionally
> > grub_util_unlink(load_cfg)?
> >
>
> Could you provide examples of your grub.cfg usage? I think we need to
> have more real-life use cases to understand better how and when it is
> used.


The real life use case is a headless / unattended environment where it is
better to reboot than to present a console prompt if there is some kind of
GRUB problem, since the machine will just sit there until somebody or
something notices that it never booted up.

I was thinking that adding something in load.cfg (not grub.cfg) might be a
reasonable way to specify the desire to predispose GRUB towards rebooting
in the event of problems for use in headless/unattended environments.
 Whether that is true or not, I see now that the intention is for the
contents of load.cfg to be generated by the appropriate grub tools, and not
from arbitrary shell scripts. No problem.

I'm wondering what is the "right" way to enable rebooting behavior.  Flag
to grub-install? I also think this new functionality should have some kind
of delay and be cancelable at the console (current patch does this).

Thoughts?

Thanks,
-Jon



On Thu, Nov 28, 2013 at 9:34 AM, Andrey Borzenkov <arvidjaar@gmail.com>wrot=
e:

> =D0=92 Mon, 25 Nov 2013 15:46:48 -0800
> Jon McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > The rescue prompt is very useful for human operators, but not so
> > useful in unattended environments.  Add a facility for rebooting
> > after a delay, so that, e.g., the system can still PXE boot if
> > there is no console attached.
> >
> > Signed-off-by: Jon McCune <jonmccune@google.com>
> > ---
> >  grub-core/normal/main.c | 25 +++++++++++++++++++++++++
> >  1 file changed, 25 insertions(+)
> >
> > diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
>
> You get rescue prompt when you can *not* launch normal.mod.
>
> > index ad36273..f8953d5 100644
> > --- a/grub-core/normal/main.c
> > +++ b/grub-core/normal/main.c
> > @@ -32,6 +32,7 @@
> >  #include <grub/i18n.h>
> >  #include <grub/charset.h>
> >  #include <grub/script_sh.h>
> > +#include <grub/time.h>
> >
> >  GRUB_MOD_LICENSE ("GPLv3+");
> >
> > @@ -333,6 +334,21 @@ grub_normal_execute (const char *config, int
> nested, int batch)
> >      }
> >  }
> >
> > +/* Copied from grub-core/commands/sleep.c. */
> > +static int
> > +grub_interruptible_millisleep (grub_uint32_t ms)
> > +{
> > +  grub_uint64_t start;
> > +
> > +  start =3D grub_get_time_ms ();
> > +
> > +  while (grub_get_time_ms () - start < ms)
> > +    if (grub_getkey_noblock () =3D=3D GRUB_TERM_ESC)
> > +      return 1;
> > +
> > +  return 0;
> > +}
> > +
> >  /* This starts the normal mode.  */
> >  void
> >  grub_enter_normal_mode (const char *config)
> > @@ -340,6 +356,15 @@ grub_enter_normal_mode (const char *config)
> >    grub_boot_time ("Entering normal mode");
> >    nested_level++;
> >    grub_normal_execute (config, 0, 0);
> > +  /* Control only returns from grub_normal_execute() if there is some
> kind of
> > +   * problem with grub.cfg, like it does not exist.  Reboot by default
> unless
> > +   * ESC is pressed within 5 seconds. */
>
> grub-mkrescue creates CD that starts normal CLI without grub.cfg. So
> please - not as default. You can make it dependent on variable which
> can be set in embedded grub.cfg for the cases when you really need it.
>
> > +  grub_printf ("Press ESC in 5 seconds for a rescue shell.\n");
>
> "for a command line". This is not rescue shell.
>
> > +  if (!grub_interruptible_millisleep (5000))
> > +    {
> > +      grub_printf ("Rebooting instead of going to rescue shell.\n");
>
> Ditto.
>
> > +      grub_reboot ();
> > +    }
> >    grub_boot_time ("Entering shell");
> >    grub_cmdline_run (0);
> >    nested_level--;
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bdc15e86fa75b04ec92dce6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Replying here instead of the install_c thread to try to ke=
ep it clean. =C2=A0In response to:<div><br></div><div>On Mon, Dec 2, 2013 a=
t 11:18 AM, Andrey Borzenkov=C2=A0<span dir=3D"ltr">&lt;<a href=3D"mailto:a=
rvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span>=C2=
=A0wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex"><div class=3D"im">On Mon, Dec 2, 2013 at 11:09 PM, Jonatha=
n McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@google.com</=
a>&gt; wrote:<br>
&gt; On Sat, Nov 9, 2013 at 4:51 AM, Vladimir &#39;=CF=86-coder/phcoder&#39=
; Serbinenko<br>&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail=
.com</a>&gt; wrote:<br>&gt;&gt;<br>&gt;&gt; Hello, all. install_c is featur=
e complete and I intent to make it<br>
&gt;&gt; upstream unless issues are raised until 16 Nov. It&#39;s available=
 under<br>&gt;&gt;=C2=A0<a href=3D"http://git.savannah.gnu.org/cgit/grub.gi=
t/log/?h=3Dphcoder/install_c" target=3D"_blank">http://git.savannah.gnu.org=
/cgit/grub.git/log/?h=3Dphcoder/install_c</a><br>
&gt;<br>&gt;<br>&gt; I just realized that the option --grub-mkimage is now =
accepted silently<br>&gt; without having any effect in<br>&gt; util/grub-in=
stall-common.c:grub_install_parse(). This makes it no longer<br>&gt; feasib=
le to easily wrap the mkimage command. =C2=A0While most of the meaningful<b=
r>
&gt; reasons to wrap grub-mkimage have now been added to grub-install, I&#3=
9;ve run<br>&gt; into something I&#39;m struggling to work around: =C2=A0Ho=
w do I add custom contents<br>&gt; to a load.cfg, since util/grub-install.c=
 seems to unconditionally<br>
&gt; grub_util_unlink(load_cfg)?<br>&gt;<br><br></div>Could you provide exa=
mples of your grub.cfg usage? I think we need to<br>have more real-life use=
 cases to understand better how and when it is<br>used.</blockquote><div>
<br></div><div>The real life use case is a headless / unattended environmen=
t where it is better to reboot than to present a console prompt if there is=
 some kind of GRUB problem, since the machine will just sit there until som=
ebody or something notices that it never booted up.</div>
<div><br></div><div>I was thinking that adding something in load.cfg (not g=
rub.cfg) might be a reasonable way to specify the desire to predispose GRUB=
 towards rebooting in the event of problems for use in headless/unattended =
environments. =C2=A0Whether that is true or not, I see now that the intenti=
on is for the contents of load.cfg to be generated by the appropriate grub =
tools, and not from arbitrary shell scripts. No problem.<br>
</div><div><br></div><div>I&#39;m wondering what is the &quot;right&quot; w=
ay to enable rebooting behavior. =C2=A0Flag to grub-install? I also think t=
his new functionality should have some kind of delay and be cancelable at t=
he console (current patch does this).<br>
</div><div><br></div><div>Thoughts?</div><div><br></div><div>Thanks,</div><=
div>-Jon</div><div><br></div><div><br></div><div><div class=3D"gmail_extra"=
><br><div class=3D"gmail_quote">On Thu, Nov 28, 2013 at 9:34 AM, Andrey Bor=
zenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=
=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">=D0=92 Mon, 25 Nov 2013 15:46:48 -0800<br>
Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@google.com=
</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div class=3D"im"><br>
&gt; The rescue prompt is very useful for human operators, but not so<br>
&gt; useful in unattended environments. =C2=A0Add a facility for rebooting<=
br>
&gt; after a delay, so that, e.g., the system can still PXE boot if<br>
&gt; there is no console attached.<br>
&gt;<br>
&gt; Signed-off-by: Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">=
jonmccune@google.com</a>&gt;<br>
&gt; ---<br>
&gt; =C2=A0grub-core/normal/main.c | 25 +++++++++++++++++++++++++<br>
&gt; =C2=A01 file changed, 25 insertions(+)<br>
&gt;<br>
&gt; diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>
<br>
</div>You get rescue prompt when you can *not* launch normal.mod.<br>
<div><div class=3D"h5"><br>
&gt; index ad36273..f8953d5 100644<br>
&gt; --- a/grub-core/normal/main.c<br>
&gt; +++ b/grub-core/normal/main.c<br>
&gt; @@ -32,6 +32,7 @@<br>
&gt; =C2=A0#include &lt;grub/i18n.h&gt;<br>
&gt; =C2=A0#include &lt;grub/charset.h&gt;<br>
&gt; =C2=A0#include &lt;grub/script_sh.h&gt;<br>
&gt; +#include &lt;grub/time.h&gt;<br>
&gt;<br>
&gt; =C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;<br>
&gt; @@ -333,6 +334,21 @@ grub_normal_execute (const char *config, int nest=
ed, int batch)<br>
&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt; =C2=A0}<br>
&gt;<br>
&gt; +/* Copied from grub-core/commands/sleep.c. */<br>
&gt; +static int<br>
&gt; +grub_interruptible_millisleep (grub_uint32_t ms)<br>
&gt; +{<br>
&gt; + =C2=A0grub_uint64_t start;<br>
&gt; +<br>
&gt; + =C2=A0start =3D grub_get_time_ms ();<br>
&gt; +<br>
&gt; + =C2=A0while (grub_get_time_ms () - start &lt; ms)<br>
&gt; + =C2=A0 =C2=A0if (grub_getkey_noblock () =3D=3D GRUB_TERM_ESC)<br>
&gt; + =C2=A0 =C2=A0 =C2=A0return 1;<br>
&gt; +<br>
&gt; + =C2=A0return 0;<br>
&gt; +}<br>
&gt; +<br>
&gt; =C2=A0/* This starts the normal mode. =C2=A0*/<br>
&gt; =C2=A0void<br>
&gt; =C2=A0grub_enter_normal_mode (const char *config)<br>
&gt; @@ -340,6 +356,15 @@ grub_enter_normal_mode (const char *config)<br>
&gt; =C2=A0 =C2=A0grub_boot_time (&quot;Entering normal mode&quot;);<br>
&gt; =C2=A0 =C2=A0nested_level++;<br>
&gt; =C2=A0 =C2=A0grub_normal_execute (config, 0, 0);<br>
&gt; + =C2=A0/* Control only returns from grub_normal_execute() if there is=
 some kind of<br>
&gt; + =C2=A0 * problem with grub.cfg, like it does not exist. =C2=A0Reboot=
 by default unless<br>
&gt; + =C2=A0 * ESC is pressed within 5 seconds. */<br>
<br>
</div></div>grub-mkrescue creates CD that starts normal CLI without grub.cf=
g. So<br>
please - not as default. You can make it dependent on variable which<br>
can be set in embedded grub.cfg for the cases when you really need it.<br>
<div class=3D"im"><br>
&gt; + =C2=A0grub_printf (&quot;Press ESC in 5 seconds for a rescue shell.\=
n&quot;);<br>
<br>
</div>&quot;for a command line&quot;. This is not rescue shell.<br>
<div class=3D"im"><br>
&gt; + =C2=A0if (!grub_interruptible_millisleep (5000))<br>
&gt; + =C2=A0 =C2=A0{<br>
&gt; + =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;Rebooting instead of going to=
 rescue shell.\n&quot;);<br>
<br>
</div>Ditto.<br>
<div class=3D"im"><br>
&gt; + =C2=A0 =C2=A0 =C2=A0grub_reboot ();<br>
&gt; + =C2=A0 =C2=A0}<br>
&gt; =C2=A0 =C2=A0grub_boot_time (&quot;Entering shell&quot;);<br>
&gt; =C2=A0 =C2=A0grub_cmdline_run (0);<br>
&gt; =C2=A0 =C2=A0nested_level--;<br>
<br>
<br>
</div><div class=3D""><div class=3D"h5">___________________________________=
____________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div></div></div></div>

--047d7bdc15e86fa75b04ec92dce6--

