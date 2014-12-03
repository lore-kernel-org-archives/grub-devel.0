Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XwGdO-0002Bd-C3
	for mharc-grub-devel@gnu.org; Wed, 03 Dec 2014 15:34:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwGdH-000251-AO
	for grub-devel@gnu.org; Wed, 03 Dec 2014 15:34:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwGdC-0007ju-MJ
	for grub-devel@gnu.org; Wed, 03 Dec 2014 15:34:43 -0500
Received: from mail-yh0-f51.google.com ([209.85.213.51]:50056)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XwGdC-0007jP-Bg
	for grub-devel@gnu.org; Wed, 03 Dec 2014 15:34:38 -0500
Received: by mail-yh0-f51.google.com with SMTP id a41so7567020yho.10
	for <grub-devel@gnu.org>; Wed, 03 Dec 2014 12:34:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:references:from:date:message-id:subject:to:cc
	:content-type;
	bh=OStPXFuaa4ztDEvZ0BCK5issvRt0fr4+bRkg433n+9E=;
	b=VqXtFrtAbl5AYv6ePhROUJFvcSQb/WuvvFyFpZK3dgqHrFpKuq+lGNYewq0MkDWarp
	EP1d9qDaxc8/aL6HBCQq+PcsAaj1NZDROvzM70gg00/sxhVvmU2RD8oZvJi/eG11Pxf0
	PwwGlfCBnYbGNhHnA0Mf7c7DxU8cZOHmFk+W07e63Tf2yomKt7nJl/sQKQNVwcOBw33t
	K9d2TNwEQDtHicB21766S20u9atm913VsZouiimNHncxZhAjY77SIYMSQmuDyvpigiBq
	jbqbJfx91b4apVzwzAQRAzjTFxXjylDeviWol1IM5XueP1sw0xYlqVMoURZzfEzBUdOj
	zYGw==
X-Received: by 10.236.228.101 with SMTP id e95mr2411974yhq.56.1417638877760;
	Wed, 03 Dec 2014 12:34:37 -0800 (PST)
MIME-Version: 1.0
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
	<CAA91j0WGnEXuMYePjNXr9pFGwxdvjewTFYZhHUkfYGBfwiKuNA@mail.gmail.com>
	<CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
	<CAA91j0XCUF62U0bBb2+Ki_jN73Hq87WhE=VXZRMdA-aiMXRJQQ@mail.gmail.com>
	<CAODAU+qMbqkeK3qZSHqH8jQ7yfAps3KwbQSWtEBbypu=O-19LQ@mail.gmail.com>
	<CF1979BC-8B07-46FF-B718-36FF3C6D7CDA@snowmoose.com>
	<CAODAU+qn6PBvbQkt5ixG09KDYoxNgNXiiC_HtKtUm=dQEJdKXQ@mail.gmail.com>
From: Brugnara Daniele <daniele@brugnara.me>
Date: Wed, 03 Dec 2014 20:34:37 +0000
Message-ID: <CAODAU+pwi-xztoqw-o-1Oi_FXibi=0D5apXyw6uRSRcdeWq8WQ@mail.gmail.com>
Subject: Re: Autopilot, a module for remotely doing things
To: Brugnara Daniele <daniele@brugnara.me>, Alan Perry <aperry@snowmoose.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2dd2cba95dc050955c59a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.51
Cc: Andrei Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Wed, 03 Dec 2014 20:34:48 -0000

--001a11c2dd2cba95dc050955c59a
Content-Type: text/plain; charset=ISO-8859-1

I think I've found the problem. I'm in virtualbox and no compatible cards
are found. I'll try with a real pc with a real nic and I'll let you know my
progress.
Daniele.
On Wed Dec 03 2014 at 9:03:05 PM Brugnara Daniele <daniele@brugnara.me>
wrote:

> Do I have to initialize the network or grub does it self? I suppose that
> calling *net_ls_cards* something should be printed out but this is not
> true in my case.
> *FOR_NET_CARDS* macro doesn't output any cards.
> In the source code, I've found that there is a function *grub_net_card_register
> *and for what I have understood, this should be called somewhere. I think
> that this is done by the modules: *efinet, emunet, ofnet, ubootnet *and*
> pxe*. I'm trying to insmod-ding *ofnet* but with no fortune.
> If I'm doing something stupid, please tell me. I don't want to waste your
> time.
>
> Thanks.
>
>
>
>
> On Wed Dec 03 2014 at 7:03:19 PM Alan Perry <aperry@snowmoose.com> wrote:
>
>>
>>
>> > On Dec 3, 2014, at 9:00 AM, Brugnara Daniele <daniele@brugnara.me>
>> wrote:
>> >
>> > source (http,http://192.168.1.70:1273)/
>> > source (http:http://192.168.1.70:1273)/
>> > source (http,192.168.1.70,1273)/
>> > source (http:192.168.1.70:1273:/)
>> > [...]
>> >
>> >
>>
>> The syntax for a net device is (<protocol>, <server>).  <protocol> in
>> your case would be 'http'.  <server> would be 192.168.1.170. The http
>> module is hard-coded to use port 80.
>>
>> I am in the process of extending the syntax to allow the port to be
>> specified (with syntax (<protocol>, <server>, <port>)). Working through a
>> bug in my code.
>>
>> alan
>>
>>

--001a11c2dd2cba95dc050955c59a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I think I&#39;ve found the problem. I&#39;m in virtualbox and no compatible=
 cards are found. I&#39;ll try with a real pc with a real nic and I&#39;ll =
let you know my progress.<br>Daniele.<br><div class=3D"gmail_quote">On Wed =
Dec 03 2014 at 9:03:05 PM Brugnara Daniele &lt;<a href=3D"mailto:daniele@br=
ugnara.me">daniele@brugnara.me</a>&gt; wrote:<br><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Do I have to initialize the network or grub does it self? I suppose th=
at calling <b>net_ls_cards</b>=A0something should be printed out but this i=
s not true in my case.<br><b>FOR_NET_CARDS</b>=A0macro doesn&#39;t output a=
ny cards.=A0<br><div>In the source code, I&#39;ve found that there is a fun=
ction=A0<b>grub_net_card_register </b>and for what I have understood, this =
should be called somewhere. I think that this is done by the modules: <b>ef=
inet, emunet, ofnet, ubootnet </b>and<b> pxe</b>. I&#39;m trying to insmod-=
ding <b>ofnet</b>=A0but with no fortune.</div><div>If I&#39;m doing somethi=
ng stupid, please tell me. I don&#39;t want to waste your time.</div><div><=
br></div><div>Thanks.</div><div><br></div><div><br></div><div><br></div><br=
><div class=3D"gmail_quote">On Wed Dec 03 2014 at 7:03:19 PM Alan Perry &lt=
;<a href=3D"mailto:aperry@snowmoose.com" target=3D"_blank">aperry@snowmoose=
.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br>
<br>
&gt; On Dec 3, 2014, at 9:00 AM, Brugnara Daniele &lt;<a href=3D"mailto:dan=
iele@brugnara.me" target=3D"_blank">daniele@brugnara.me</a>&gt; wrote:<br>
&gt;<br>
&gt; source (http,<a href=3D"http://192.168.1.70:1273" target=3D"_blank">ht=
tp://192.168.1.70:1273</a><u></u><u></u>)/<br>
&gt; source (http:<a href=3D"http://192.168.1.70:1273" target=3D"_blank">ht=
tp://192.168.1.70:1273</a><u></u><u></u>)/<br>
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
</blockquote></div></blockquote></div>

--001a11c2dd2cba95dc050955c59a--

