Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuUFJ-000626-KX
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 18:47:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuUFG-00061I-NO
	for grub-devel@gnu.org; Thu, 05 Nov 2015 18:47:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuUFE-0007oh-Jm
	for grub-devel@gnu.org; Thu, 05 Nov 2015 18:47:06 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34211)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuUFE-0007ob-A0
	for grub-devel@gnu.org; Thu, 05 Nov 2015 18:47:04 -0500
Received: by wmnn186 with SMTP id n186so28191148wmn.1
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 15:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=qWoSRXEvhaH5DSLOntaf1JwRyO4QcoQrDDHAADK0fgY=;
	b=SV1+o/CwXMRqrTtYawNpJyt2p82l6MLx0+bjmhPS+bVB7mE8nwxcdoikT3pgQvjyqW
	ie5XE7rrwDrzqvFvDeH/fENw0OrSMS3qAjYbEdyM7PkOphOz/tVcdwEjeC+cPuxVM+gK
	vxL86N0NS1BNnAx8DqXEOrLT0Ajy4ySw2XEIlHMWeelEJwwHSAD+kjGLi6hCpPz6i4XM
	bL/+Os24HBIIYgzlgMiLjALd2rjoHK84iSvVuWXSzCwliolig+XWwI8xN3yH/GwoMpD2
	RcAXHZ9U0843QpXz1CBoMLwFpc8/MoBWa6sP9nBTK4EhHeufabVisXv3z2tpAUzgaouW
	ajhg==
MIME-Version: 1.0
X-Received: by 10.28.8.205 with SMTP id 196mr6967766wmi.50.1446767223788; Thu,
	05 Nov 2015 15:47:03 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 15:47:03 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 15:47:03 -0800 (PST)
In-Reply-To: <563BC763.1080002@fb.com>
References: <1446751432-2184661-1-git-send-email-jbacik@fb.com>
	<CAEaD8JP-usrQQhcSc0bqazg4T_WNdKkN4XBr3GF4MkEhU9Q_jg@mail.gmail.com>
	<563BC763.1080002@fb.com>
Date: Fri, 6 Nov 2015 00:47:03 +0100
Message-ID: <CAEaD8JMV3wrnEPFqgVKJQpNgoMhAZERQ3TU8VHGqx4Tgdxejwg@mail.gmail.com>
Subject: Re: [PATCH] efinet: add efinet_multicast_filter command
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11443a7e725c100523d3be20
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Thu, 05 Nov 2015 23:47:08 -0000

--001a11443a7e725c100523d3be20
Content-Type: text/plain; charset=UTF-8

If we can't figure out which ones we need to filter out, then it's
unrealistic to expect our users to be able to configure. We need to go with
multicast filter per default and switch to promiscuous only when we
actually need it: when we override mac address. You can add function to go
to promiscuous mode to network interface structure
On 11/05/2015 03:28 PM, Vladimir 'phcoder' Serbinenko wrote:

> I don't have EFI spec under my hand now. Can we get away with making it
> a default or at least for the case when no interface overrides mac
> address. Extra config to workaround firmware bugs is usually harmful
>
>
http://wiki.phoenix.com/wiki/index.php/EFI_SIMPLE_NETWORK_PROTOCOL

That is what I've been using.  The thing I worry about is that this is just
the multicast address for ipv6.  There's a wikipedia page that lists about
15 addresses for different things.  Now how many do we care about for
grub?  I have no idea.  I _think_ that we only really care about multicast
traffic for ipv6 router advertisements, I can't think of when else we'd
want to use it.  So in that sense I think it would be ok to do this.  But I
have no way of knowing what would break in current working configurations
which is why I went with the config option.  I can test with the variety of
hardware I have here and see how it does with it set by default.  It's up
to you, I'm good either way.  Thanks,

Josef

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11443a7e725c100523d3be20
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">If we can&#39;t figure out which ones we need to filter out,=
 then it&#39;s unrealistic to expect our users to be able to configure. We =
need to go with multicast filter per default and switch to promiscuous only=
 when we actually need it: when we override mac address. You can add functi=
on to go to promiscuous mode to network interface structure</p>
<div class=3D"gmail_quot&lt;blockquote class=3D" style=3D"margin:0 0 0 .8ex=
;border-left:1px #ccc solid;padding-left:1ex">On 11/05/2015 03:28 PM, Vladi=
mir &#39;phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
I don&#39;t have EFI spec under my hand now. Can we get away with making it=
<br>
a default or at least for the case when no interface overrides mac<br>
address. Extra config to workaround firmware bugs is usually harmful<br>
<br>
</blockquote>
<br>
<a href=3D"http://wiki.phoenix.com/wiki/index.php/EFI_SIMPLE_NETWORK_PROTOC=
OL" rel=3D"noreferrer" target=3D"_blank">http://wiki.phoenix.com/wiki/index=
.php/EFI_SIMPLE_NETWORK_PROTOCOL</a><br>
<br>
That is what I&#39;ve been using.=C2=A0 The thing I worry about is that thi=
s is just the multicast address for ipv6.=C2=A0 There&#39;s a wikipedia pag=
e that lists about 15 addresses for different things.=C2=A0 Now how many do=
 we care about for grub?=C2=A0 I have no idea.=C2=A0 I _think_ that we only=
 really care about multicast traffic for ipv6 router advertisements, I can&=
#39;t think of when else we&#39;d want to use it.=C2=A0 So in that sense I =
think it would be ok to do this.=C2=A0 But I have no way of knowing what wo=
uld break in current working configurations which is why I went with the co=
nfig option.=C2=A0 I can test with the variety of hardware I have here and =
see how it does with it set by default.=C2=A0 It&#39;s up to you, I&#39;m g=
ood either way.=C2=A0 Thanks,<br>
<br>
Josef<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</div>

--001a11443a7e725c100523d3be20--

