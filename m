Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnYs9-0008CB-Em
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 14:09:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43340)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnYs5-0008AO-7X
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:09:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnYrz-00089b-PX
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:09:29 -0500
Received: from mail-ie0-x236.google.com ([2607:f8b0:4001:c03::236]:52180)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnYrz-00088U-Hw
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:09:23 -0500
Received: by mail-ie0-f182.google.com with SMTP id as1so21548900iec.41
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 11:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=jhQ4k1Z/Dw8iYEFwjnYHzFLkV0W4H5gQRgfT2miOSjc=;
	b=An00NUMr2eNsqny6wYEvxqFHmaaazo3zra/gk47Vvmcq9Aa+1IppVFc21Gq0omFb0t
	ZKB6NOddGuGCciTQfEipmGLRNk3ox3POvFxQUdterBjH8ECF2DipQDt6J5bZGeuQL3Lu
	h3ae/bNfUyX/1g6NniKJRb/5K3qfav9hihjD1Vs8ObHgne6PZ2thEliptx/7xb1gb5ie
	W0JqGA6KWi0nSjg3NH4Xb05L5N9zwmGOpDeeUG7YqZA6R9tApkQkgDQ2EWj6s09OPTmL
	etbk+gmz1QPhLAVa72x/aRzwKT+/EPJ7zOFGbU9YonwTMqEsd2/9qV2liHbJ5MDfhGOE
	JRUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=jhQ4k1Z/Dw8iYEFwjnYHzFLkV0W4H5gQRgfT2miOSjc=;
	b=nFkVO3fgKmiPyQykFttdYXALi7T27/3DuUWspt9kRA17548QrsFqYRXHHAb50V5AOR
	rvZ7rDJO3eRlybAry2A+ogFfjyI3aPqgLWOoP3FAoUte8sP77hPVopXcT6HeMQjW6t+O
	ecLNXJZ43mjfzpvn878fBRxGMrfDf+ST0/7js/9JIebHQzER3pWyP+sDzeJL/bW6BroT
	0p6tDrrVGUSLmciVzdKZsuCEU7x20wm0R+ScIyXUKyebjku2wOycm3zqiX+AebgQvKA6
	fB7iLA/PU/c7uG/f/dS2v/YTmkNoI6pvTwco5htWAEz+Ms6N9wYJroRlGAuxxoUEB/LO
	sVHQ==
X-Gm-Message-State: ALoCoQlunuQB+5qIgOgUrS/fLpS6QtclD2eK7V0N0vgKy9OaBjeDNvlARSYID7Rgq3vnRmM4GFGfm2G0jaPJdVRQ4kyjK313i1/ON2ujFjek0+k58WsCNHT41jKuVBKreJpG9hWX0F8Ntiq8q6iGSt+KgaxVySCPd9iWUprEtQDDwC2AnIdD3QlpqPwWLtxp2IV6ZPLvraLA
MIME-Version: 1.0
X-Received: by 10.50.66.101 with SMTP id e5mr19546757igt.26.1386011361316;
	Mon, 02 Dec 2013 11:09:21 -0800 (PST)
Received: by 10.64.81.17 with HTTP; Mon, 2 Dec 2013 11:09:21 -0800 (PST)
In-Reply-To: <527E2FBD.6060501@gmail.com>
References: <527E2FBD.6060501@gmail.com>
Date: Mon, 2 Dec 2013 11:09:21 -0800
Message-ID: <CADtfRCXc5TU9Znt00s8KqWZOuLV36MxtiJvdia6RgasJLps5=w@mail.gmail.com>
Subject: Re: Install_c merge intention
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1135ec0cd8a45c04ec91ea1b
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
X-List-Received-Date: Mon, 02 Dec 2013 19:09:30 -0000

--001a1135ec0cd8a45c04ec91ea1b
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 9, 2013 at 4:51 AM, Vladimir '=F6-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Hello, all. install_c is feature complete and I intent to make it
> upstream unless issues are raised until 16 Nov. It's available under
> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c


I just realized that the option --grub-mkimage is now accepted silently
without having any effect in
util/grub-install-common.c:grub_install_parse(). This makes it no longer
feasible to easily wrap the mkimage command.  While most of the meaningful
reasons to wrap grub-mkimage have now been added to grub-install, I've run
into something I'm struggling to work around:  How do I add custom contents
to a load.cfg, since util/grub-install.c seems to unconditionally
grub_util_unlink(load_cfg)?

As a second concern, I think it is more appropriate that passing
--grub-mkimage to grub-install is now an error. Existing scripts that use
that argument presumably do so for a reason, and it has taken me longer
than I would have liked to invest to root cause why my wrapper was not
being invoked.  I'll follow up with a (tiny) patch.

Thanks,
-Jon

--001a1135ec0cd8a45c04ec91ea1b
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On S=
at, Nov 9, 2013 at 4:51 AM, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko=
 <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blan=
k">phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">Hello, all. install_c is feature complete and I intent to =
make it<br>

upstream unless issues are raised until 16 Nov. It&#39;s available under<br=
>
<a href=3D"http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/insta=
ll_c" target=3D"_blank">http://git.savannah.gnu.org/cgit/grub.git/log/?h=3D=
phcoder/install_c</a></blockquote><div><br></div><div>I just realized that =
the option --grub-mkimage is now accepted silently without having any effec=
t in util/grub-install-common.c:grub_install_parse(). This makes it no long=
er feasible to easily wrap the mkimage command. =A0While most of the meanin=
gful reasons to wrap grub-mkimage have now been added to grub-install, I&#3=
9;ve run into something I&#39;m struggling to work around: =A0How do I add =
custom contents to a load.cfg, since util/grub-install.c seems to unconditi=
onally grub_util_unlink(load_cfg)?</div>
<div><br></div><div>As a second concern, I think it is more appropriate tha=
t passing --grub-mkimage to grub-install is now an error. Existing scripts =
that use that argument presumably do so for a reason, and it has taken me l=
onger than I would have liked to invest to root cause why my wrapper was no=
t being invoked. =A0I&#39;ll follow up with a (tiny) patch.</div>
<div><br></div><div>Thanks,</div><div>-Jon</div><div><br></div><div><br></d=
iv><div><br></div><div><br></div></div></div></div>

--001a1135ec0cd8a45c04ec91ea1b--

