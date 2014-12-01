Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XvWBp-0000gD-Ob
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2014 13:59:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvWBm-0000fd-Bz
	for grub-devel@gnu.org; Mon, 01 Dec 2014 13:59:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvWBe-0000rH-E6
	for grub-devel@gnu.org; Mon, 01 Dec 2014 13:59:14 -0500
Received: from mail-yh0-x234.google.com ([2607:f8b0:4002:c01::234]:57420)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvWBe-0000r5-7y
	for grub-devel@gnu.org; Mon, 01 Dec 2014 13:59:06 -0500
Received: by mail-yh0-f52.google.com with SMTP id z6so5122531yhz.39
	for <grub-devel@gnu.org>; Mon, 01 Dec 2014 10:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type;
	bh=RfsUaAmzkIcC2sJ2xpf/7BCKZGck/FIZ0MAcrqmj68c=;
	b=ziaPMCa70EPUBnRjZjICZSofb6yZe3iB2vSRPP/lsZnhbdY2tWDQm52nzoKXuAGq6u
	g5REemvBSS044KTuR6o6Ss0PqXllJI/2Qk6xmAVsafV4GqdP/oTZdimMkxVN/eoHOKxj
	0btdit4bC46nOcgUgGBw/bMQGKvY9J+t3qzf+tfN4yM+5xHv5K9pPHlJniUQl1EuRL7O
	inr/FdOirN1FKMMN4IF/2+pvP9sgjl3fqikHBSetdQlSJEsJlJXA5TF52u9lMJhgLH8L
	hZzZo0GxdkApvzbiq2PVjVLW9XeAXuQnGVU1N8KH1Rh720+js3CEqgupVCwCXCJy5SVk
	H37g==
MIME-Version: 1.0
X-Received: by 10.170.71.8 with SMTP id n8mr68723980ykn.63.1417460345380; Mon,
	01 Dec 2014 10:59:05 -0800 (PST)
Sender: hellismyhouse@gmail.com
Received: by 10.170.54.78 with HTTP; Mon, 1 Dec 2014 10:59:05 -0800 (PST)
Received: by 10.170.54.78 with HTTP; Mon, 1 Dec 2014 10:59:05 -0800 (PST)
In-Reply-To: <CADtfRCWnx4vnoct2rCkt3xKGokEqYrAvCbZwuYOzoD_=_Oo58w@mail.gmail.com>
References: <CAODAU+rr5TW+Gomf9s2YVxCVa32wyoAGd+pzP3cTSj7wcfhAJQ@mail.gmail.com>
	<CADtfRCWnx4vnoct2rCkt3xKGokEqYrAvCbZwuYOzoD_=_Oo58w@mail.gmail.com>
Date: Mon, 1 Dec 2014 19:59:05 +0100
X-Google-Sender-Auth: tMZx3IpsTzmKZimqEXANNgFzy80
Message-ID: <CAODAU+rgY_0chNoyk6ODb-NYUw4+JaQHEo5GT-LgiZ-QxkQ53g@mail.gmail.com>
Subject: Re: Remotely choose a menu entry
From: Brugnara Daniele <daniele@brugnara.me>
To: Jonathan McCune <jonmccune@google.com>
Content-Type: multipart/alternative; boundary=001a1139c8d25ea77a05092c34d5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c01::234
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 01 Dec 2014 18:59:16 -0000

--001a1139c8d25ea77a05092c34d5
Content-Type: text/plain; charset=ISO-8859-1

See inline.

Il 01/Dic/2014 17:43 "Jonathan McCune" <jonmccune@google.com> ha scritto:
>
> Some half-baked thoughts:
>
> On Mon, Dec 1, 2014 at 4:03 AM, Brugnara Daniele <daniele@brugnara.me>
wrote:
>>
>> You have simply misunderstood me. I'm trying to explain deeply :)
>>
>> When grub starts, it asks for a choice, lets take this, as an example:
>>
>> 1) Linux
>> 2) Linux (mem test ecc)
>> 3) Windows 7
>> 4) Windows Server 2000
>>
>> I want grub to listen for an encrypted UDP packet that emulate an human
choice.
>>
>> Continuing the example:
>>
>> 1) send a WOL to aa:bb:cc:dd:ee:ff
>> 2) start an UDP loop to the same mac address, to start the 3rd grub
menu' choice (in this example, windows 7)
>
>
> This "push" model doesn't seem like a good idea to me. I would suggest
configuring GRUB to query (perhaps HTTP GET) something centralized, from
which it can read an index (0-3, or 1-4, or whatever) or a label ("Windows
Server 2000", etc). Then, the machine can boot upon receiving WOL, and then
execute its local configuration file. Depending on your threat model, it
might even be fine not to authenticate the central server, if their
behavior is confined to selecting from among existing entries.

I really like this. My doubts are about the protocol required to contacting
an http server. This requires an Ip. Does grub have an ip address? If yes,
we can think about exposing a sort of API from grub allowing a better
security and control about this. I am also thinking if this is
affordable...

>
> I haven't played with GRUB's network-aware capabilities, but the .cfg
file language is likely expressive enough to do something like this. If a
new command is needed, I suggest something like a constrained assignment to
an environment variable. E.g., net_load_env_or_timeout LABEL_FROM_NET 10
example.com:8080
>
> The idea being that the command will either timeout after 10 seconds,
fail because example.com:8080 returned something nonsensical, or assign a
new value to LABEL_FROM_NET. HTTP GET over TCP as the network protocol.
Typical GRUB scripting can then be used depending on the value of
$LABEL_FROM_NET (it would select from among the entries in the list, or
fail). You can also work in one-time boot / savedefault, etc. Mimic the
existing load_env functionality as much as possible.
>

> If everything fails, then fallback to the local menu as usual.

Absolutely yes.

>
>> 3) when grub receives that UDP packet, successfully decrypts it and it
is sure that this packet is trusted (rsa or what you want), selects that
menu choice
>
>
> If you want to authenticate I encourage you to stick with the existing
OpenPGP (RFC4880) functionality. Maybe
net_authenticated_load_env_or_timeout, where the requests are just http
GETs and a signature over the possible new environment file, and a detached
signature file.

Thanks for the hint.

>
>> 4) grub boots the selected item.
>>
>> No files are passed in any way. I'm telling GRUB to boot a specific and
preconfigured entry.
>
>
> I think the proposed "simplification" of not passing files is not
actually a simplification. Not passing files full of executable code is
good. But passing a little file foo.cfg with some VAR_NAME="some value",
with perhaps also a foo.cfg.sig sitting on the fileserver, where the .cfg
file will only lead to setting environment variables if it is properly
signed, and even then only set whitelisted variables, seems promising.

Very interesting. This can be more flexible for any future add-on.

>
>> In the UDP packet, I'm thinking to insert a grub command line. This is
very similar to pressing E when grub asks what to do at boot.
>
>
> I don't think it is the best choice to mimic user input. It is much safer
to select from among existing entries.

I agree about the safety but allowing this will complete the circle.

>
>>
>> I'm not sure of why you have wrote about kernel files. I never wrote
about sending files because this should be done by a PXE or bootp but this
is NOT my goal.
>>
>> Another very useful thing, should be that GRUB sends an encrypted UDP
packet with his menu configuration in order to do a reasonable choice from
a third party application.
>>
>>
>> Many thanks for your time.
>>
>> Daniele.
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--001a1139c8d25ea77a05092c34d5
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">See inline. </p>
<p dir=3D"ltr">Il 01/Dic/2014 17:43 &quot;Jonathan McCune&quot; &lt;<a href=
=3D"mailto:jonmccune@google.com">jonmccune@google.com</a>&gt; ha scritto:<b=
r>
&gt;<br>
&gt; Some half-baked thoughts:<br>
&gt;<br>
&gt; On Mon, Dec 1, 2014 at 4:03 AM, Brugnara Daniele &lt;<a href=3D"mailto=
:daniele@brugnara.me">daniele@brugnara.me</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; You have simply misunderstood me. I&#39;m trying to explain deeply=
 :)<br>
&gt;&gt;<br>
&gt;&gt; When grub starts, it asks for a choice, lets take this, as an exam=
ple:<br>
&gt;&gt;<br>
&gt;&gt; 1) Linux<br>
&gt;&gt; 2) Linux (mem test ecc)<br>
&gt;&gt; 3) Windows 7<br>
&gt;&gt; 4) Windows Server 2000<br>
&gt;&gt;<br>
&gt;&gt; I want grub to listen for an encrypted UDP packet that emulate an =
human choice.<br>
&gt;&gt;<br>
&gt;&gt; Continuing the example:<br>
&gt;&gt;<br>
&gt;&gt; 1) send a WOL to aa:bb:cc:dd:ee:ff<br>
&gt;&gt; 2) start an UDP loop to the same mac address, to start the 3rd gru=
b menu&#39; choice (in this example, windows 7)<br>
&gt;<br>
&gt;<br>
&gt; This &quot;push&quot; model doesn&#39;t seem like a good idea to me. I=
 would suggest configuring GRUB to query (perhaps HTTP GET) something centr=
alized, from which it can read an index (0-3, or 1-4, or whatever) or a lab=
el (&quot;Windows Server 2000&quot;, etc). Then, the machine can boot upon =
receiving WOL, and then execute its local configuration file. Depending on =
your threat model, it might even be fine not to authenticate the central se=
rver, if their behavior is confined to selecting from among existing entrie=
s.</p>
<p dir=3D"ltr">I really like this. My doubts are about the protocol require=
d to contacting an http server. This requires an Ip. Does grub have an ip a=
ddress? If yes, we can think about exposing a sort of API from grub allowin=
g a better security and control about this. I am also thinking if this is a=
ffordable... </p>
<p dir=3D"ltr">&gt;<br>
&gt; I haven&#39;t played with GRUB&#39;s network-aware capabilities, but t=
he .cfg file language is likely expressive enough to do something like this=
. If a new command is needed, I suggest something like a constrained assign=
ment to an environment variable. E.g., net_load_env_or_timeout LABEL_FROM_N=
ET 10 <a href=3D"http://example.com:8080">example.com:8080</a><br>
&gt;<br>
&gt; The idea being that the command will either timeout after 10 seconds, =
fail because <a href=3D"http://example.com:8080">example.com:8080</a> retur=
ned something nonsensical, or assign a new value to LABEL_FROM_NET. HTTP GE=
T over TCP as the network protocol. Typical GRUB scripting can then be used=
 depending on the value of $LABEL_FROM_NET (it would select from among the =
entries in the list, or fail). You can also work in one-time boot / savedef=
ault, etc. Mimic the existing load_env functionality as much as possible.<b=
r>
&gt;<br></p>
<p dir=3D"ltr">&gt; If everything fails, then fallback to the local menu as=
 usual.</p>
<p dir=3D"ltr">Absolutely yes. </p>
<p dir=3D"ltr">&gt;<br>
&gt;&gt; 3) when grub receives that UDP packet, successfully decrypts it an=
d it is sure that this packet is trusted (rsa or what you want), selects th=
at menu choice<br>
&gt;<br>
&gt;<br>
&gt; If you want to authenticate I encourage you to stick with the existing=
 OpenPGP (RFC4880) functionality. Maybe net_authenticated_load_env_or_timeo=
ut, where the requests are just http GETs and a signature over the possible=
 new environment file, and a detached signature file.</p>
<p dir=3D"ltr">Thanks for the hint. </p>
<p dir=3D"ltr">&gt;<br>
&gt;&gt; 4) grub boots the selected item.<br>
&gt;&gt;<br>
&gt;&gt; No files are passed in any way. I&#39;m telling GRUB to boot a spe=
cific and preconfigured entry.=A0<br>
&gt;<br>
&gt;<br>
&gt; I think the proposed &quot;simplification&quot; of not passing files i=
s not actually a simplification. Not passing files full of executable code =
is good. But passing a little file foo.cfg with some VAR_NAME=3D&quot;some =
value&quot;, with perhaps also a foo.cfg.sig sitting on the fileserver, whe=
re the .cfg file will only lead to setting environment variables if it is p=
roperly signed, and even then only set whitelisted variables, seems promisi=
ng.</p>
<p dir=3D"ltr">Very interesting. This can be more flexible for any future a=
dd-on. </p>
<p dir=3D"ltr">&gt;<br>
&gt;&gt; In the UDP packet, I&#39;m thinking to insert a grub command line.=
 This is very similar to pressing E when grub asks what to do at boot.<br>
&gt;<br>
&gt;<br>
&gt; I don&#39;t think it is the best choice to mimic user input. It is muc=
h safer to select from among existing entries.</p>
<p dir=3D"ltr">I agree about the safety but allowing this will complete the=
 circle. </p>
<p dir=3D"ltr">&gt; =A0<br>
&gt;&gt;<br>
&gt;&gt; I&#39;m not sure of why you have wrote about kernel files. I never=
 wrote about sending files because this should be done by a PXE or bootp bu=
t this is NOT my goal.<br>
&gt;&gt;<br>
&gt;&gt; Another very useful thing, should be that GRUB sends an encrypted =
UDP packet with his menu configuration in order to do a reasonable choice f=
rom a third party application.<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Many thanks for your time.<br>
&gt;&gt;<br>
&gt;&gt; Daniele.<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">http=
s://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;&gt;<br>
&gt;<br>
</p>

--001a1139c8d25ea77a05092c34d5--

