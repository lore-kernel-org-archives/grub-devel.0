Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XwG8r-0005u2-Vi
	for mharc-grub-devel@gnu.org; Wed, 03 Dec 2014 15:03:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53152)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwG8l-0005pS-10
	for grub-devel@gnu.org; Wed, 03 Dec 2014 15:03:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwG8g-00023b-Ef
	for grub-devel@gnu.org; Wed, 03 Dec 2014 15:03:10 -0500
Received: from mail-yh0-f50.google.com ([209.85.213.50]:54578)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwG8g-00023V-9k
	for grub-devel@gnu.org; Wed, 03 Dec 2014 15:03:06 -0500
Received: by mail-yh0-f50.google.com with SMTP id 29so8122981yhl.9
	for <grub-devel@gnu.org>; Wed, 03 Dec 2014 12:03:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:references:from:date:message-id:subject:to:cc
	:content-type;
	bh=Hxp+XTkVAOEvvbvQ8BVCYITmIG8aHAfxPWaIzVwANKU=;
	b=DAGCVEhtgtHiZL+makcpjQ6MY1k2ZH/brgnkff4NAKA0Nxc9P90XglB51KQJuAHDhO
	i29GaAKYyNc4nrKlabxlHcOZdyU5tB7kJfk2KhCtkuLeZlzH8/vis/sE93Siy/6DHRF3
	rbglBIBmKLPJgsWxsc1lGQ22o6nOwyLtKnHM+git2We9zZQuIps7LlCLfEW1Fv27ixcY
	4KXsg9plIlpjcHyFfQ+ZLNLssQfyhXSDdFTIwZUtug9AyV6EPEBd6zPBpw4JC/35CcIV
	UvBBQUYS1nFwE2zLZz8ej7TlGBrKoq7OFD622s7eT+q9D4w28n2wgYHJlVJm+CTEnvUD
	Fbkw==
X-Received: by 10.170.209.208 with SMTP id a199mr9517079ykf.120.1417636985643; 
	Wed, 03 Dec 2014 12:03:05 -0800 (PST)
MIME-Version: 1.0
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
	<CAA91j0WGnEXuMYePjNXr9pFGwxdvjewTFYZhHUkfYGBfwiKuNA@mail.gmail.com>
	<CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
	<CAA91j0XCUF62U0bBb2+Ki_jN73Hq87WhE=VXZRMdA-aiMXRJQQ@mail.gmail.com>
	<CAODAU+qMbqkeK3qZSHqH8jQ7yfAps3KwbQSWtEBbypu=O-19LQ@mail.gmail.com>
	<CF1979BC-8B07-46FF-B718-36FF3C6D7CDA@snowmoose.com>
From: Brugnara Daniele <daniele@brugnara.me>
Date: Wed, 03 Dec 2014 20:03:04 +0000
Message-ID: <CAODAU+qn6PBvbQkt5ixG09KDYoxNgNXiiC_HtKtUm=dQEJdKXQ@mail.gmail.com>
Subject: Re: Autopilot, a module for remotely doing things
To: Alan Perry <aperry@snowmoose.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113983caf3287405095554e4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.50
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	Brugnara Daniele <daniele@brugnara.me>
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
X-List-Received-Date: Wed, 03 Dec 2014 20:03:15 -0000

--001a113983caf3287405095554e4
Content-Type: text/plain; charset=ISO-8859-1

Do I have to initialize the network or grub does it self? I suppose that
calling *net_ls_cards* something should be printed out but this is not true
in my case.
*FOR_NET_CARDS* macro doesn't output any cards.
In the source code, I've found that there is a function *grub_net_card_register
*and for what I have understood, this should be called somewhere. I think
that this is done by the modules: *efinet, emunet, ofnet, ubootnet *and*
pxe*. I'm trying to insmod-ding *ofnet* but with no fortune.
If I'm doing something stupid, please tell me. I don't want to waste your
time.

Thanks.




On Wed Dec 03 2014 at 7:03:19 PM Alan Perry <aperry@snowmoose.com> wrote:

>
>
> > On Dec 3, 2014, at 9:00 AM, Brugnara Daniele <daniele@brugnara.me>
> wrote:
> >
> > source (http,http://192.168.1.70:1273)/
> > source (http:http://192.168.1.70:1273)/
> > source (http,192.168.1.70,1273)/
> > source (http:192.168.1.70:1273:/)
> > [...]
> >
> >
>
> The syntax for a net device is (<protocol>, <server>).  <protocol> in your
> case would be 'http'.  <server> would be 192.168.1.170. The http module is
> hard-coded to use port 80.
>
> I am in the process of extending the syntax to allow the port to be
> specified (with syntax (<protocol>, <server>, <port>)). Working through a
> bug in my code.
>
> alan
>
>

--001a113983caf3287405095554e4
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Do I have to initialize the network or grub does it self? I suppose that ca=
lling <b>net_ls_cards</b>=A0something should be printed out but this is not=
 true in my case.<br><b>FOR_NET_CARDS</b>=A0macro doesn&#39;t output any ca=
rds.=A0<br><div>In the source code, I&#39;ve found that there is a function=
=A0<b>grub_net_card_register </b>and for what I have understood, this shoul=
d be called somewhere. I think that this is done by the modules: <b>efinet,=
 emunet, ofnet, ubootnet </b>and<b> pxe</b>. I&#39;m trying to insmod-ding =
<b>ofnet</b>=A0but with no fortune.</div><div>If I&#39;m doing something st=
upid, please tell me. I don&#39;t want to waste your time.</div><div><br></=
div><div>Thanks.</div><div><br></div><div><br></div><div><br></div><br><div=
 class=3D"gmail_quote">On Wed Dec 03 2014 at 7:03:19 PM Alan Perry &lt;<a h=
ref=3D"mailto:aperry@snowmoose.com">aperry@snowmoose.com</a>&gt; wrote:<br>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><br>
<br>
&gt; On Dec 3, 2014, at 9:00 AM, Brugnara Daniele &lt;<a href=3D"mailto:dan=
iele@brugnara.me" target=3D"_blank">daniele@brugnara.me</a>&gt; wrote:<br>
&gt;<br>
&gt; source (http,<a href=3D"http://192.168.1.70:1273" target=3D"_blank">ht=
tp://192.168.1.70:1273</a><u></u>)/<br>
&gt; source (http:<a href=3D"http://192.168.1.70:1273" target=3D"_blank">ht=
tp://192.168.1.70:1273</a><u></u>)/<br>
&gt; source (http,192.168.1.70,1273)/<br>
&gt; source (http:192.168.1.70:1273:/)<br>
&gt; [...]<br>
&gt;<br>
&gt;<br>
<br>
The syntax for a net device is (&lt;protocol&gt;, &lt;server&gt;).=A0 &lt;p=
rotocol&gt; in your case would be &#39;http&#39;.=A0 &lt;server&gt; would b=
e 192.168.1.170. The http module is hard-coded to use port 80.<br>
<br>
I am in the process of extending the syntax to allow the port to be specifi=
ed (with syntax (&lt;protocol&gt;, &lt;server&gt;, &lt;port&gt;)). Working =
through a bug in my code.<br>
<br>
alan<br>
<br>
</blockquote></div>

--001a113983caf3287405095554e4--

