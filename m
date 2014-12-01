Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XvU4C-0006v7-JP
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2014 11:43:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53251)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1XvU49-0006uV-5k
	for grub-devel@gnu.org; Mon, 01 Dec 2014 11:43:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1XvU47-0004Nu-6s
	for grub-devel@gnu.org; Mon, 01 Dec 2014 11:43:13 -0500
Received: from mail-ie0-x22d.google.com ([2607:f8b0:4001:c03::22d]:59633)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1XvU46-0004NN-Um
	for grub-devel@gnu.org; Mon, 01 Dec 2014 11:43:11 -0500
Received: by mail-ie0-f173.google.com with SMTP id y20so9772940ier.18
	for <grub-devel@gnu.org>; Mon, 01 Dec 2014 08:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=u02LpkA8fLP8D1vegRKB/gE9UMG/LW8Hyc4qDsaGVIM=;
	b=fRc+SveZmbNextrxm+pt5arBh2C2jqDiPtom9KbuwTkcQ5a8nIUVdzUxi01AOzmYHD
	6N3wb2l71ki1kKXEnNCRvAK6m2srsN19um0wyAk4VoUXE/jjC/899PCissV64Hb4tSd2
	boHcYawVmH4MDYBeay6pcSmaMtuXGsrHzXnnK4/dW62Ps3LoBw4+FS4sSfuX58CbfBoi
	mY/erSfFyDE5ZFC1/dpVVPVoNhZqPd9zuX42gUxtk8ghGkXceVQ7YK4F1p+ENdTQ/2ZQ
	/wC/U8ydUXan3VgMK3of637leg0ewKrObNbvRomjkhzEn7EgKCmRr0xdPMpBu7FQcSQr
	m6jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=u02LpkA8fLP8D1vegRKB/gE9UMG/LW8Hyc4qDsaGVIM=;
	b=F7ux1Re9O34apE2DMDBgtG0/WCE9CeRKYLvG+IeU+CIzwFarjMWBVupfAqJBUW3hhg
	i7DzgnDjngyomZ+ck0DG9k7ar6B5piGylOmFKm85bGOlnJPs95w1VWfnWhB1FoU0oYsg
	wno+kC67Ov31QxsXdyQWs/JPP8i1qCR4NOFx/FhjcMQ8m3kpuqnENlGenqtU7HK1szU1
	NOHhLhfU+lq5YLjFAMnGNlEIYXqdhmT2/5PuLQ+veYqXb1jh/y8gFKLmgUSJqzPXu4GT
	BeFC6SThl+lsOnR+QZ+oAGadEPlqhrHh3seW4oysGAovFrbopFF2orm5gxMluVZ7kjud
	1oeQ==
X-Gm-Message-State: ALoCoQkpg21b/AJaOvQs7dBHRaF3lKkzl6imeGxWlptqLav3I64cvXsRzDTvmKrKzUAZrhAIibmz
MIME-Version: 1.0
X-Received: by 10.50.79.229 with SMTP id m5mr46535803igx.10.1417452188587;
	Mon, 01 Dec 2014 08:43:08 -0800 (PST)
Received: by 10.64.32.132 with HTTP; Mon, 1 Dec 2014 08:43:08 -0800 (PST)
In-Reply-To: <CAODAU+rr5TW+Gomf9s2YVxCVa32wyoAGd+pzP3cTSj7wcfhAJQ@mail.gmail.com>
References: <CAODAU+rr5TW+Gomf9s2YVxCVa32wyoAGd+pzP3cTSj7wcfhAJQ@mail.gmail.com>
Date: Mon, 1 Dec 2014 08:43:08 -0800
Message-ID: <CADtfRCWnx4vnoct2rCkt3xKGokEqYrAvCbZwuYOzoD_=_Oo58w@mail.gmail.com>
Subject: Re: Remotely choose a menu entry
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, daniele@brugnara.me
Content-Type: multipart/alternative; boundary=089e0122a3fa3009bb05092a4e95
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22d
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
X-List-Received-Date: Mon, 01 Dec 2014 16:43:14 -0000

--089e0122a3fa3009bb05092a4e95
Content-Type: text/plain; charset=UTF-8

Some half-baked thoughts:

On Mon, Dec 1, 2014 at 4:03 AM, Brugnara Daniele <daniele@brugnara.me>
wrote:

> You have simply misunderstood me. I'm trying to explain deeply :)
>
> When grub starts, it asks for a choice, lets take this, as an example:
>
> 1) Linux
> 2) Linux (mem test ecc)
> 3) Windows 7
> 4) Windows Server 2000
>
> I want grub to listen for an encrypted UDP packet that emulate an human
> choice.
>
> Continuing the example:
>
> 1) send a WOL to aa:bb:cc:dd:ee:ff
> 2) start an UDP loop to the same mac address, to start the 3rd grub menu'
> choice (in this example, windows 7)
>

This "push" model doesn't seem like a good idea to me. I would suggest
configuring GRUB to query (perhaps HTTP GET) something centralized, from
which it can read an index (0-3, or 1-4, or whatever) or a label ("Windows
Server 2000", etc). Then, the machine can boot upon receiving WOL, and then
execute its local configuration file. Depending on your threat model, it
might even be fine not to authenticate the central server, if their
behavior is confined to selecting from among existing entries.

I haven't played with GRUB's network-aware capabilities, but the .cfg file
language is likely expressive enough to do something like this. If a new
command is needed, I suggest something like a constrained assignment to an
environment variable. E.g., net_load_env_or_timeout LABEL_FROM_NET 10
example.com:8080

The idea being that the command will either timeout after 10 seconds, fail
because example.com:8080 returned something nonsensical, or assign a new
value to LABEL_FROM_NET. HTTP GET over TCP as the network protocol. Typical
GRUB scripting can then be used depending on the value of $LABEL_FROM_NET
(it would select from among the entries in the list, or fail). You can also
work in one-time boot / savedefault, etc. Mimic the existing load_env
functionality as much as possible.

If everything fails, then fallback to the local menu as usual.

3) when grub receives that UDP packet, successfully decrypts it and it is
> sure that this packet is trusted (rsa or what you want), selects that menu
> choice
>

If you want to authenticate I encourage you to stick with the existing
OpenPGP (RFC4880) functionality. Maybe
net_authenticated_load_env_or_timeout, where the requests are just http
GETs and a signature over the possible new environment file, and a detached
signature file.

4) grub boots the selected item.
>
> No files are passed in any way. I'm telling GRUB to boot a specific and
> preconfigured entry.
>

I think the proposed "simplification" of not passing files is not actually
a simplification. Not passing files full of executable code is good. But
passing a little file foo.cfg with some VAR_NAME="some value", with perhaps
also a foo.cfg.sig sitting on the fileserver, where the .cfg file will only
lead to setting environment variables if it is properly signed, and even
then only set whitelisted variables, seems promising.

In the UDP packet, I'm thinking to insert a grub command line. This is very
> similar to pressing E when grub asks what to do at boot.
>

I don't think it is the best choice to mimic user input. It is much safer
to select from among existing entries.


> I'm not sure of why you have wrote about kernel files. I never wrote about
> sending files because this should be done by a PXE or bootp but this is NOT
> my goal.
>
> Another very useful thing, should be that GRUB sends an encrypted UDP
> packet with his menu configuration in order to do a reasonable choice from
> a third party application.
>

> Many thanks for your time.
>
> Daniele.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--089e0122a3fa3009bb05092a4e95
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">Some=
 half-baked thoughts:</div><div class=3D"gmail_quote"><br></div><div class=
=3D"gmail_quote">On Mon, Dec 1, 2014 at 4:03 AM, Brugnara Daniele <span dir=
=3D"ltr">&lt;<a href=3D"mailto:daniele@brugnara.me" target=3D"_blank">danie=
le@brugnara.me</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rg=
b(204,204,204);border-left-style:solid;padding-left:1ex"><div dir=3D"ltr">Y=
ou have simply misunderstood me. I&#39;m trying to explain deeply :)<div><b=
r></div><div>When grub starts, it asks for a choice, lets take this, as an =
example:</div><div><br></div><div>1) Linux</div><div>2) Linux (mem test ecc=
)</div><div>3) Windows 7</div><div>4) Windows Server 2000</div><div><br></d=
iv><div>I want grub to listen for an encrypted UDP packet that emulate an h=
uman choice.</div><div><br></div><div>Continuing the example:</div><div><br=
></div><div>1) send a WOL to aa:bb:cc:dd:ee:ff</div><div>2) start an UDP lo=
op to the same mac address, to start the 3rd grub menu&#39; choice (in this=
 example, windows 7)</div></div></blockquote><div><br></div><div>This &quot=
;push&quot; model doesn&#39;t seem like a good idea to me. I would suggest =
configuring GRUB to query (perhaps HTTP GET) something centralized, from wh=
ich it can read an index (0-3, or 1-4, or whatever) or a label (&quot;Windo=
ws Server 2000&quot;, etc). Then, the machine can boot upon receiving WOL, =
and then execute its local configuration file. Depending on your threat mod=
el, it might even be fine not to authenticate the central server, if their =
behavior is confined to selecting from among existing entries.</div><div><b=
r></div><div>I haven&#39;t played with GRUB&#39;s network-aware capabilitie=
s, but the .cfg file language is likely expressive enough to do something l=
ike this. If a new command is needed, I suggest something like a constraine=
d assignment to an environment variable. E.g., net_load_env_or_timeout LABE=
L_FROM_NET 10 <a href=3D"http://example.com:8080">example.com:8080</a></div=
><div><br></div><div>The idea being that the command will either timeout af=
ter 10 seconds, fail because <a href=3D"http://example.com:8080">example.co=
m:8080</a> returned something nonsensical, or assign a new value to LABEL_F=
ROM_NET. HTTP GET over TCP as the network protocol. Typical GRUB scripting =
can then be used depending on the value of $LABEL_FROM_NET (it would select=
 from among the entries in the list, or fail). You can also work in one-tim=
e boot / savedefault, etc. Mimic the existing load_env functionality as muc=
h as possible.</div><div><br></div><div>If everything fails, then fallback =
to the local menu as usual.</div><div><br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-=
color:rgb(204,204,204);border-left-style:solid;padding-left:1ex"><div dir=
=3D"ltr"><div>3) when grub receives that UDP packet, successfully decrypts =
it and it is sure that this packet is trusted (rsa or what you want), selec=
ts that menu choice</div></div></blockquote><div><br></div><div>If you want=
 to authenticate I encourage you to stick with the existing OpenPGP (RFC488=
0) functionality. Maybe net_authenticated_load_env_or_timeout, where the re=
quests are just http GETs and a signature over the possible new environment=
 file, and a detached signature file.</div><div><br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;bo=
rder-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex">=
<div dir=3D"ltr"><div>4) grub boots the selected item.</div><div><br></div>=
<div>No files are passed in any way. I&#39;m telling GRUB to boot a specifi=
c and preconfigured entry.=C2=A0</div></div></blockquote><div><br></div><di=
v>I think the proposed &quot;simplification&quot; of not passing files is n=
ot actually a simplification. Not passing files full of executable code is =
good. But passing a little file foo.cfg with some VAR_NAME=3D&quot;some val=
ue&quot;, with perhaps also a foo.cfg.sig sitting on the fileserver, where =
the .cfg file will only lead to setting environment variables if it is prop=
erly signed, and even then only set whitelisted variables, seems promising.=
</div><div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);bord=
er-left-style:solid;padding-left:1ex"><div dir=3D"ltr"><div>In the UDP pack=
et, I&#39;m thinking to insert a grub command line. This is very similar to=
 pressing E when grub asks what to do at boot.</div></div></blockquote><div=
><br></div><div>I don&#39;t think it is the best choice to mimic user input=
. It is much safer to select from among existing entries.</div><div>=C2=A0<=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left-width:1px;border-left-color:rgb(204,204,204);border-left-style:so=
lid;padding-left:1ex"><div dir=3D"ltr"><div>I&#39;m not sure of why you hav=
e wrote about kernel files. I never wrote about sending files because this =
should be done by a PXE or bootp but this is NOT my goal.</div><div><br></d=
iv><div>Another very useful thing, should be that GRUB sends an encrypted U=
DP packet with his menu configuration in order to do a reasonable choice fr=
om a third party application.</div></div></blockquote><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border=
-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex"><div=
 dir=3D"ltr"><div><br></div><div>Many thanks for your time.</div><span clas=
s=3D""><font color=3D"#888888"><div><br></div><div>Daniele.</div><div><br><=
/div><div><br></div></font></span></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div></div>

--089e0122a3fa3009bb05092a4e95--

