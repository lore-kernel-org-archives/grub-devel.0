Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrlxN-0005N6-Vn
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:33:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40951)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlxK-0005JQ-Ek
	for grub-devel@gnu.org; Mon, 11 May 2015 07:33:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlxI-0004Ao-Vp
	for grub-devel@gnu.org; Mon, 11 May 2015 07:33:06 -0400
Received: from mail-wg0-x233.google.com ([2a00:1450:400c:c00::233]:33572)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlxI-0004AT-Jr
	for grub-devel@gnu.org; Mon, 11 May 2015 07:33:04 -0400
Received: by wgin8 with SMTP id n8so125180009wgi.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 04:33:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=JIgzlmydNYJM+0ZSDD0dWWXBpV5xuAX87eIBqoEYE2I=;
	b=Vh2szGS1Y87C29lDKydhUvNy2j47U13q1v88+fAU90Y9PjoSp5MD5Mg1ro+eF+7CMo
	EIITBF0loQqVtMy9KqZ94HCn2Wr+687oYL1IIdNFcBy/HH1O0G5OAp53XjxRpxBKtPA5
	sNWWWhepUUuEhGFjEatnRFXglV5fK5BcojcmAVXJZTFPR9oZiSeJAeb4kvDjJzD0BZ1X
	1uuOotwxycLnHQ39fgCsQd8kP8z1ayKOtnQQQZANUOmgVK81I0UOeLqe1ljHwxyfTGvO
	snyerQR+fB2InidhMMrkOJMUZK96JnCPZlyr/Lc/mn+jjcSh7FQUrJ12FRahXUN2CxUE
	ivPg==
MIME-Version: 1.0
X-Received: by 10.180.90.82 with SMTP id bu18mr19735053wib.88.1431343983965;
	Mon, 11 May 2015 04:33:03 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:33:03 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:33:03 -0700 (PDT)
In-Reply-To: <20150511113013.GA19976@aepfle.de>
References: <1431342798-12811-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JOnsPNNXnoifP-+yxePASOLYn7NNXF5dapcU9_C5Dc2Zw@mail.gmail.com>
	<20150511113013.GA19976@aepfle.de>
Date: Mon, 11 May 2015 13:33:03 +0200
Message-ID: <CAEaD8JNU-JxiF9ZkmwUKPzx=cO3+2GO+OB+Hdv44iLJTWF_GtQ@mail.gmail.com>
Subject: Re: [PATCH] Remove CPPFLAGS_XEN
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043893fbb73bc60515ccbd36
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::233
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
X-List-Received-Date: Mon, 11 May 2015 11:33:08 -0000

--f46d043893fbb73bc60515ccbd36
Content-Type: text/plain; charset=UTF-8

GRUB is built with -nostd*. So when we want headers from /usr/include we
can't omit including them
On May 11, 2015 1:30 PM, "Olaf Hering" <olaf@aepfle.de> wrote:

> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
>
> > What is the problem you're trying to solve? We shouldn't require user to
> pass
> > additional parameters for common cases of we can avoid it
>
> My xen headers are in /odd/path, so I first tried
> env CPPFLAGS_XEN=/odd/path/include ./configure && make
> This failed because CPPFLAGS_XEN is a private make variable. Later I
> looked at ./configure --help and noticed the CPPFLAGS variable, wich is
> aoppearently the prefered way to specify them.
> And the common case is maybe that /usr/include already has the xen
> headers, in which case CPPFLAGS_XEN is not needed. I assume the initial
> change should have done what my patch does.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d043893fbb73bc60515ccbd36
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">GRUB is built with -nostd*. So when we want headers from /us=
r/include we can&#39;t omit including them</p>
<div class=3D"gmail_quote">On May 11, 2015 1:30 PM, &quot;Olaf Hering&quot;=
 &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br typ=
e=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, May 11, Vladimir &=
#39;phcoder&#39; Serbinenko wrote:<br>
<br>
&gt; What is the problem you&#39;re trying to solve? We shouldn&#39;t requi=
re user to pass<br>
&gt; additional parameters for common cases of we can avoid it<br>
<br>
My xen headers are in /odd/path, so I first tried<br>
env CPPFLAGS_XEN=3D/odd/path/include ./configure &amp;&amp; make<br>
This failed because CPPFLAGS_XEN is a private make variable. Later I<br>
looked at ./configure --help and noticed the CPPFLAGS variable, wich is<br>
aoppearently the prefered way to specify them.<br>
And the common case is maybe that /usr/include already has the xen<br>
headers, in which case CPPFLAGS_XEN is not needed. I assume the initial<br>
change should have done what my patch does.<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--f46d043893fbb73bc60515ccbd36--

