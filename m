Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqPHm-0001EZ-Gt
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2013 10:31:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34828)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqPHj-0001E7-Mc
	for grub-devel@gnu.org; Tue, 10 Dec 2013 10:31:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqPHd-0007x0-9W
	for grub-devel@gnu.org; Tue, 10 Dec 2013 10:31:43 -0500
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:33433)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqPHc-0007vz-VI
	for grub-devel@gnu.org; Tue, 10 Dec 2013 10:31:37 -0500
Received: by mail-wi0-f180.google.com with SMTP id hn9so5515143wib.7
	for <grub-devel@gnu.org>; Tue, 10 Dec 2013 07:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=FdQxVK7o/XDmsM/0i8hYGKwoeMwA7+NLKR4W2BZqoXs=;
	b=w9tS3/NvI0WyYmV5d0ETFF6uAeEDUuoEMdDsZQk5GBLUDxd2f5DRF0x1DTxd1T+zM2
	y3xb0ylXuvn4JXugm2jDScvcFjXf2+wL7jY9uOixuHxt1KDvD2qENbH6KrmfJuvIRr0b
	BwZj2ureE/XQ7hUq41sv6fhu0cx2CGVRRAxo9K7t4k0TGd32Wr0bb2hwILSFbJs8y1eA
	Mw6bjsITaRd8gho5lumdNLbnsagtQIkQL8cn5FnDXTcJOOmCEL4wwfxTvl5QyOytdQih
	3xqm43fyYzr9aOZumcGLkOa/C8Oa4EgCgL8S6jU3QGsqZ8OIXCne+0C5797Wgig+Y0nn
	1xfA==
MIME-Version: 1.0
X-Received: by 10.195.12.75 with SMTP id eo11mr62483wjd.92.1386689495624; Tue,
	10 Dec 2013 07:31:35 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Tue, 10 Dec 2013 07:31:35 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Tue, 10 Dec 2013 07:31:35 -0800 (PST)
In-Reply-To: <ee9f355f5a68ddee2854b42d7373378f.squirrel@ashoka.iitp.ac.in>
References: <ee9f355f5a68ddee2854b42d7373378f.squirrel@ashoka.iitp.ac.in>
Date: Tue, 10 Dec 2013 16:31:35 +0100
Message-ID: <CAEaD8JNwh0dCcxtVaCTkkcyysi92uk81Rdyyqb7jHHbL6cv1VQ@mail.gmail.com>
Subject: Re: Using librsvg for adding svg support
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcec5cccf17804ed2fce09
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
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
X-List-Received-Date: Tue, 10 Dec 2013 15:31:45 -0000

--047d7bfcec5cccf17804ed2fce09
Content-Type: text/plain; charset=ISO-8859-1

No floats or doubles are present in GRUB. Half of our platforms have no
standard fp unit. Other half don't enable it on boot. msoft-float would
pull in too many libraries. The only possibility is to have some fixed
point type instead. Since C has no operator overload this would require
either heavy preparse or librsvg rewrite. Both are too expensive in
maintenance cost for almost no benefit. Using C++ for some modules is
possible if relevant libraries can be used in sane cross-platform way
outside of kernel. This can depend heavily on how platform independent
libstdc++ is. Given trouble we got from libgcc I'm reluctant linking eith
another library. Idk if C++ can be used without libstdc++
On Dec 10, 2013 3:38 PM, "Ashutosh Agarwal" <ashutosh.ee12@iitp.ac.in>
wrote:

>
> I am a student and I wish to contribute. Reading through the tasks list on
> savannah.gnu.org I found this thread of my interest - task #11047: Support
> SVG.
>
> I suggest using librsvg, created and used by Gnome.org. It is licensed
> under GNU GPL v2+ as stated on the documentations page.
>
> I seek guidance for starting the actual implementation work and coding. I
> am comfortable with C and have cloned the repos.
>
> Here are the references to librsvg for your perusal.
> https://wiki.gnome.org/Projects/LibRsvg
> https://developer.gnome.org/rsvg/2.40/
>
>
> Radsaggi
> (Ashutosh Agarwal)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfcec5cccf17804ed2fce09
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>No floats or doubles are present in GRUB. Half of our platforms have no =
standard fp unit. Other half don&#39;t enable it on boot. msoft-float would=
 pull in too many libraries. The only possibility is to have some fixed poi=
nt type instead. Since C has no operator overload this would require either=
 heavy preparse or librsvg rewrite. Both are too expensive in maintenance c=
ost for almost no benefit. Using C++ for some modules is possible if releva=
nt libraries can be used in sane cross-platform way outside of kernel. This=
 can depend heavily on how platform independent libstdc++ is. Given trouble=
 we got from libgcc I&#39;m reluctant linking eith another library. Idk if =
C++ can be used without libstdc++</p>

<div class=3D"gmail_quote">On Dec 10, 2013 3:38 PM, &quot;Ashutosh Agarwal&=
quot; &lt;<a href=3D"mailto:ashutosh.ee12@iitp.ac.in">ashutosh.ee12@iitp.ac=
.in</a>&gt; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
I am a student and I wish to contribute. Reading through the tasks list on<=
br>
<a href=3D"http://savannah.gnu.org" target=3D"_blank">savannah.gnu.org</a> =
I found this thread of my interest - task #11047: Support<br>
SVG.<br>
<br>
I suggest using librsvg, created and used by Gnome.org. It is licensed<br>
under GNU GPL v2+ as stated on the documentations page.<br>
<br>
I seek guidance for starting the actual implementation work and coding. I<b=
r>
am comfortable with C and have cloned the repos.<br>
<br>
Here are the references to librsvg for your perusal.<br>
<a href=3D"https://wiki.gnome.org/Projects/LibRsvg" target=3D"_blank">https=
://wiki.gnome.org/Projects/LibRsvg</a><br>
<a href=3D"https://developer.gnome.org/rsvg/2.40/" target=3D"_blank">https:=
//developer.gnome.org/rsvg/2.40/</a><br>
<br>
<br>
Radsaggi<br>
(Ashutosh Agarwal)<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bfcec5cccf17804ed2fce09--

