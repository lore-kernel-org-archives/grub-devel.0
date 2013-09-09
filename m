Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VJ3Tn-0001AO-De
	for mharc-grub-devel@gnu.org; Mon, 09 Sep 2013 11:34:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35905)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VJ3Th-0001A2-Hr
	for grub-devel@gnu.org; Mon, 09 Sep 2013 11:34:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VJ3Tf-0007Fw-S7
	for grub-devel@gnu.org; Mon, 09 Sep 2013 11:34:13 -0400
Received: from mail-ie0-x236.google.com ([2607:f8b0:4001:c03::236]:46055)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VJ3Tf-0007Fn-KH
	for grub-devel@gnu.org; Mon, 09 Sep 2013 11:34:11 -0400
Received: by mail-ie0-f182.google.com with SMTP id aq17so13313188iec.13
	for <grub-devel@gnu.org>; Mon, 09 Sep 2013 08:34:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=SBVtPsCyFwRxQQwwOZmBE2fWLe3HLOSHMTiGgXgr8oI=;
	b=W6F1AVdA/zOs3vgUQuHJtbSKQ2uwZ6rCXgunTSKbnwjojGQFJ6qXyCew8IsDbSgCKN
	eODYE7eHyMJyMrRLnw0K5rwT+Cr3xdmdOWWB14RZewEws9QzrJqNAZwoOfd/kQW3dLFh
	TM833r5oSxtKwErVwONs/+y/VtWYjz5ew2OLBgupf1jYudAXzrovW5EYSkjxwHm4GHzW
	gocIGYSYEV+ncwDaqT0URe9ecbzRCq9mhIV6bATFVDGF8QJqwx/4qJ91JQRxL0B1HSEO
	NTxI59suUA5pIv/KT4r6GY4wvDHUHyw3l4xIJZkmFsOk7gFwCm9rI8343YyShsQ6y2PD
	wEEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=SBVtPsCyFwRxQQwwOZmBE2fWLe3HLOSHMTiGgXgr8oI=;
	b=XDC0M42ZfjEZl6EH1awPgLP6Egf0NZYOxYdR426SMLEFvS0P6xOv9PmyaT4Cg+ZI9j
	VPo/4SjFCafl4mhhbfZ+tCGzCpcBqMYXNzr0zuwz9kXxJgiY75hY3aWJ3gv2KfHS0lTa
	KEeu20NdZ6vDLsvan2aLSsoXd+uBbAjLicA+wYBZKzPu2QpjZ/Dmwcj+hN9G+hBkM9tn
	G0hT+VFQlTyaUnjA71u7dZ1VKgM9FTGTxAyngHQXk0qvhDSCMXLriE26tBX05oOaTRHS
	lUkGu1c6uEfxwjFQmPK8HIw/llAsCn//LJnx4oGme7KovHSuB7mFejbEU4k/vDUsJnFZ
	fMlA==
X-Gm-Message-State: ALoCoQnNiLKlDF7UkGEFOSMUAg1y0ZGA8pgMwoWS5cZfvEoz841sp5YkvbG64bkfnfZzKKXOPguk3Mm0ofF8jd62oRYSthe3G1rnfRfikc+ZCfzwOygQGxrNotLTmzFnok2YGJg/P4HNwe+O4iojWKwLix2LOfceX2M57VTkTg3crdu9YYGBlESvSZSyyPY9JIUG4+uKBixf
MIME-Version: 1.0
X-Received: by 10.43.138.8 with SMTP id iq8mr2064586icc.37.1378740850555; Mon,
	09 Sep 2013 08:34:10 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Mon, 9 Sep 2013 08:34:10 -0700 (PDT)
In-Reply-To: <20130907133350.0a9f7c5d@opensuse.site>
References: <1378484333-13577-1-git-send-email-jonmccune@google.com>
	<1378484333-13577-3-git-send-email-jonmccune@google.com>
	<20130906234845.4eb45795@opensuse.site>
	<CADtfRCW-6SaxdTnC9KBBikOao1Ngspir8q7iLf3SLyGG-ZhkHw@mail.gmail.com>
	<20130907133350.0a9f7c5d@opensuse.site>
Date: Mon, 9 Sep 2013 08:34:10 -0700
Message-ID: <CADtfRCW2Ae2Gh3=AP9dtf1YR=C2aHtZzYT0NjQ-Bci2dSve-mQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] load_env support for whitelisting which variables
	are read from an env file, even if check_signatures=enforce
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c20364a2f59c04e5f51e0d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::236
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
X-List-Received-Date: Mon, 09 Sep 2013 15:34:18 -0000

--001a11c20364a2f59c04e5f51e0d
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: quoted-printable

On Sat, Sep 7, 2013 at 2:33 AM, Andrey Borzenkov <arvidjaar@gmail.com>wrote=
:

> =F7 Fri, 6 Sep 2013 14:10:01 -0700
> Jonathan McCune <jonmccune@google.com> =D0=C9=DB=C5=D4:
>
> > Thanks for the feedback, inline:
> >
> > On Fri, Sep 6, 2013 at 12:48 PM, Andrey Borzenkov <arvidjaar@gmail.com
> >wrote:
> >
> > > =F7 Fri,  6 Sep 2013 09:18:50 -0700
> > > Jon McCune <jonmccune@google.com> =D0=C9=DB=C5=D4:
> > >
> > > > This works by adding an open_envblk_file_untrusted() method that
> bypasses
> > > > signature checking, but only if the invocation of load_env includes=
 a
> > > > whitelist of one or more environment variables that are to be read
> from
> > > the
> > > > file.
> > >
> > > What is the use case? load_env is called exactly once at the beginnin=
g
> > > of configfile processing. At this point file still has valid signatur=
e
> > > assuming grub-editenv (or some other tool) computed one. When do you
> > > need to load environment more than once?
> > >
> >
> > I agree that the default grub.cfg behaves such as you describe, but
> > consider a configuration where the signing key is not available during
> > every boot cycle.  E.g., it is password-protected by a password that I
> > know, but that other users of the machine do not know.  Let's assume
> it's a
> > server in a physically secure location so that, e.g., booting from a CD
> or
> > USB drive is not a viable attack.  Let us also assume that the attacker
> may
> > gain root privileges in the OS at some point after the bootloader
> > configuration is completed and the signing key is secured.
> >
> > Now suppose I want to enable "savedefault" functionality, so that users
> can
> > control which of several installed OSes, kernels, kernel configurations=
,
> > ... to boot.  I don't care which configuration boots, or which one is t=
he
> > default, but I want to make sure the machine only boots known
> > configurations.
> >
>
> So just use another environment block for untrusted variables, that's
> all. I do not see why any change in sources is required.
>
>
What about variables that are set in a load.cfg (grub-mkimage -c FILE)?
 Those can no longer be trusted after doing an untrusted load-env, even if
it's the very first thing in grub.cfg.


> Now if you could come up with solution that maintains compatibility
> with existing grub.cfg, that would be valid reason. But right now
> grub.cfg must be changed anyway at which point just save untrusted
> variables separately from trusted.
>
>
I don't think my changes break compatibility with anybody's existing
grub.cfg.  Can you be more specific?

Thanks,
-Jon

--001a11c20364a2f59c04e5f51e0d
Content-Type: text/html; charset=KOI8-R
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_extra"><br><br><div class=3D"gmail=
_quote">On Sat, Sep 7, 2013 at 2:33 AM, Andrey Borzenkov <span dir=3D"ltr">=
&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmai=
l.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">=F7 Fri, 6 Sep 2013 14:10:01 -0700<br>
Jonathan McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@googl=
e.com</a>&gt; =D0=C9=DB=C5=D4:<br>
<div><div class=3D"h5"><br>
&gt; Thanks for the feedback, inline:<br>
&gt;<br>
&gt; On Fri, Sep 6, 2013 at 12:48 PM, Andrey Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt;wrote:<br>
&gt;<br>
&gt; &gt; =F7 Fri, =9A6 Sep 2013 09:18:50 -0700<br>
&gt; &gt; Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@=
google.com</a>&gt; =D0=C9=DB=C5=D4:<br>
&gt; &gt;<br>
&gt; &gt; &gt; This works by adding an open_envblk_file_untrusted() method =
that bypasses<br>
&gt; &gt; &gt; signature checking, but only if the invocation of load_env i=
ncludes a<br>
&gt; &gt; &gt; whitelist of one or more environment variables that are to b=
e read from<br>
&gt; &gt; the<br>
&gt; &gt; &gt; file.<br>
&gt; &gt;<br>
&gt; &gt; What is the use case? load_env is called exactly once at the begi=
nning<br>
&gt; &gt; of configfile processing. At this point file still has valid sign=
ature<br>
&gt; &gt; assuming grub-editenv (or some other tool) computed one. When do =
you<br>
&gt; &gt; need to load environment more than once?<br>
&gt; &gt;<br>
&gt;<br>
&gt; I agree that the default grub.cfg behaves such as you describe, but<br=
>
&gt; consider a configuration where the signing key is not available during=
<br>
&gt; every boot cycle. =9AE.g., it is password-protected by a password that=
 I<br>
&gt; know, but that other users of the machine do not know. =9ALet&#39;s as=
sume it&#39;s a<br>
&gt; server in a physically secure location so that, e.g., booting from a C=
D or<br>
&gt; USB drive is not a viable attack. =9ALet us also assume that the attac=
ker may<br>
&gt; gain root privileges in the OS at some point after the bootloader<br>
&gt; configuration is completed and the signing key is secured.<br>
&gt;<br>
&gt; Now suppose I want to enable &quot;savedefault&quot; functionality, so=
 that users can<br>
&gt; control which of several installed OSes, kernels, kernel configuration=
s,<br>
&gt; ... to boot. =9AI don&#39;t care which configuration boots, or which o=
ne is the<br>
&gt; default, but I want to make sure the machine only boots known<br>
&gt; configurations.<br>
&gt;<br>
<br>
</div></div>So just use another environment block for untrusted variables, =
that&#39;s<br>
all. I do not see why any change in sources is required.<br>
<br></blockquote><div><br></div><div>What about variables that are set in a=
 load.cfg (grub-mkimage -c FILE)? =9AThose can no longer be trusted after d=
oing an untrusted load-env, even if it&#39;s the very first thing in grub.c=
fg.</div>
<div>=9A</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
Now if you could come up with solution that maintains compatibility<br>
with existing grub.cfg, that would be valid reason. But right now<br>
grub.cfg must be changed anyway at which point just save untrusted<br>
variables separately from trusted.<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br></div></div></blockquote><div><=
br></div><div>I don&#39;t think my changes break compatibility with anybody=
&#39;s existing grub.cfg. =9ACan you be more specific?</div><div><br></div>=
<div>
Thanks,</div><div>-Jon</div><div><br></div></div></div></div>

--001a11c20364a2f59c04e5f51e0d--

