Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IpnGw-0004LD-4F
	for mharc-grub-devel@gnu.org; Wed, 07 Nov 2007 10:56:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IpnGu-0004Kq-A4
	for grub-devel@gnu.org; Wed, 07 Nov 2007 10:56:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IpnGr-0004In-Lj
	for grub-devel@gnu.org; Wed, 07 Nov 2007 10:56:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IpnGr-0004Ib-Ir
	for grub-devel@gnu.org; Wed, 07 Nov 2007 10:56:49 -0500
Received: from server1.secure-linux-server.com ([207.44.172.97])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <azez@ufomechanic.net>) id 1IpnGr-0007Nx-4X
	for grub-devel@gnu.org; Wed, 07 Nov 2007 10:56:49 -0500
Received: from [192.168.0.180] ([82.153.158.114]) (authenticated (0 bits))
	by server1.secure-linux-server.com (8.11.6/8.11.6) with ESMTP id
	lA7GOTD02145 for <grub-devel@gnu.org>; Wed, 7 Nov 2007 16:24:35 GMT
Message-ID: <4731E032.8040502@ufomechanic.net>
Date: Wed, 07 Nov 2007 15:56:34 +0000
From: Amin Azez <azez@ufomechanic.net>
User-Agent: Thunderbird 2.0.0.6 (X11/20071022)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <fgihln$flh$1@ger.gmane.org>	<472F3D31.3010204@nic.fi>	<fgo3rt$83k$1@ger.gmane.org>	<47303B5C.90401@ufomechanic.net>
	<4730DEB2.3090307@nic.fi>
In-Reply-To: <4730DEB2.3090307@nic.fi>
Content-Type: multipart/alternative;
	boundary="------------020909060207070503050801"
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: Outline menu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Nov 2007 15:56:52 -0000

This is a multi-part message in MIME format.
--------------020909060207070503050801
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: quoted-printable

* Vesa J=E4=E4skel=E4inen wrote, On 06/11/07 21:37:
> Amin Azez wrote:
>  =20
>>
>> At the same time, can we consider supporting specification of
>> alternative short menu texts, suitable for display on 16 character LCD=

>> screens.
>>
>> I'll be doing some work on grub-legacy to support boot menu's on such
>> serial-port based displays as soon as I get a firmware update from one=

>> manufacturer.
>>
>> I hope grub 2 can consider this early on.
>>    =20
>
> It will be more modular than old grub legacy hacks. But I fear you need=

> to hack this yourself :). Basicly current idea is that you just
> re-implement viewer/controller module for the menu.
>
> But using both serial (text terminal) and graphical menu could be an
> issue that could be solved... could be nice feature for servers as a
> backup control.
>  =20

I will hack it support of the display myself, but I want the config file
to recognize that some displays are small and support provision of an
alternate small-title.

I want this to be a property of a menu entry, specifiable in the config
file, representable in the menu item structs, etc. That much is beyond
my scope as it affects grub2 as a whole.

Perhaps it would be simpler to just suggest something as simple as tab
character would delimit the short text from the full text, rather than
make the changes I suggested. It would be a hack and less intrusive, but
I would rather grub2 had the capability to deal with constrained displays=
=2E

Sam


--------------020909060207070503050801
Content-Type: text/html; charset=ISO-8859-15
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
  <meta content=3D"text/html;charset=3DISO-8859-15"
 http-equiv=3D"Content-Type">
</head>
<body bgcolor=3D"#ffffff" text=3D"#000000">
* Vesa J=E4=E4skel=E4inen wrote, On 06/11/07 21:37:
<blockquote cite=3D"mid:4730DEB2.3090307@nic.fi" type=3D"cite">
  <pre wrap=3D"">Amin Azez wrote:
  </pre>
  <blockquote type=3D"cite"><br>
    <pre wrap=3D"">At the same time, can we consider supporting specifica=
tion of
alternative short menu texts, suitable for display on 16 character LCD
screens.

I'll be doing some work on grub-legacy to support boot menu's on such
serial-port based displays as soon as I get a firmware update from one
manufacturer.

I hope grub 2 can consider this early on.
    </pre>
  </blockquote>
  <pre wrap=3D""><!---->
It will be more modular than old grub legacy hacks. But I fear you need
to hack this yourself :). Basicly current idea is that you just
re-implement viewer/controller module for the menu.

But using both serial (text terminal) and graphical menu could be an
issue that could be solved... could be nice feature for servers as a
backup control.
  </pre>
</blockquote>
<br>
I will hack it support of the display myself, but I want the config
file to recognize that some displays are small and support provision of
an alternate small-title.<br>
<br>
I want this to be a property of a menu entry, specifiable in the config
file, representable in the menu item structs, etc. That much is beyond
my scope as it affects grub2 as a whole.<br>
<br>
Perhaps it would be simpler to just suggest something as simple as tab
character would delimit the short text from the full text, rather than
make the changes I suggested. It would be a hack and less intrusive,
but I would rather grub2 had the capability to deal with constrained
displays.<br>
<br>
Sam<br>
<br>
</body>
</html>

--------------020909060207070503050801--


