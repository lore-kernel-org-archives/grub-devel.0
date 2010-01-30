Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NbM1Q-0003FJ-P6
	for mharc-grub-devel@gnu.org; Sat, 30 Jan 2010 17:42:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NbM1P-0003Dp-4G
	for grub-devel@gnu.org; Sat, 30 Jan 2010 17:42:31 -0500
Received: from [199.232.76.173] (port=36409 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NbM1O-0003DS-Px
	for grub-devel@gnu.org; Sat, 30 Jan 2010 17:42:30 -0500
Received: from imr-ma04.mx.aol.com ([64.12.206.42]:61720)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <demetrioussharpe@netscape.net>) id 1NbM1O-0006kY-7g
	for grub-devel@gnu.org; Sat, 30 Jan 2010 17:42:30 -0500
Received: from imo-ma01.mx.aol.com (imo-ma01.mx.aol.com [64.12.78.136])
	by imr-ma04.mx.aol.com (8.14.1/8.14.1) with ESMTP id o0UMgKFP020440
	for <grub-devel@gnu.org>; Sat, 30 Jan 2010 17:42:20 -0500
Received: from demetrioussharpe@netscape.net
	by imo-ma01.mx.aol.com  (mail_out_v42.9.) id 7.c18.72b7f80a (37568)
	for <grub-devel@gnu.org>; Sat, 30 Jan 2010 17:42:15 -0500 (EST)
Received: from smtprly-mc01.mx.aol.com (smtprly-mc01.mx.aol.com [64.12.95.97])
	by cia-mb04.mx.aol.com (v127.7) with ESMTP id
	MAILCIAMB045-d3cb4b64b5bd249; Sat, 30 Jan 2010 17:42:15 -0500
Received: from webmail-d045 (webmail-d045.sim.aol.com [205.188.181.80]) by
	smtprly-mc01.mx.aol.com (v127.7) with ESMTP id
	MAILSMTPRLYMC015-d3cb4b64b5bd249; Sat, 30 Jan 2010 17:42:05 -0500
References: <4B5796A3.80009@gmail.com> <20100129215200.GA20114@thorin>
To: grub-devel@gnu.org
Date: Sat, 30 Jan 2010 17:42:05 -0500
X-AOL-IP: 24.162.156.187
In-Reply-To: <20100129215200.GA20114@thorin>
X-MB-Message-Source: WebUI
MIME-Version: 1.0
From: demetrioussharpe@netscape.net
X-MB-Message-Type: User
Content-Type: multipart/alternative; 
	boundary="--------MB_8CC701494DEB924_551C_1FEAA_webmail-d045.sysops.aol.com"
X-Mailer: AIM WebMail 30462-STANDARD
Received: from 24.162.156.187 by webmail-d045.sysops.aol.com (205.188.181.80)
	with HTTP (WebMailUI); Sat, 30 Jan 2010 17:42:05 -0500
Message-Id: <8CC701494CE0F84-551C-FECA@webmail-d045.sysops.aol.com>
X-AOL-SENDER: demetrioussharpe@netscape.net
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [multiboot2] Tagged multiboot2 header
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 30 Jan 2010 22:42:31 -0000


----------MB_8CC701494DEB924_551C_1FEAA_webmail-d045.sysops.aol.com
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"



-----Original Message-----
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Sent: Fri, Jan 29, 2010 3:52 pm
Subject: Re: [multiboot2] Tagged multiboot2 header


On Thu, Jan 21, 2010 at 12:49:55AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko=20
wrote:
> +@node Header tags
> +@subsection General tag structure
> +Tags constitutes a buffer of structures immediately following each othe=
r.
> +Every structure has following format:
> +
> +@example
> +@group
> +        +-------------------+
> +0       | type              |
> +4       | size              |
> +8-11    | optional          |
> +        +-------------------+
> +@end group
> +@end example

This looks fine.  Please go ahead with the proposed new layout.

As for the addition of new fields for architecture / endianess, I wonder
if it makes sense to continue supporting aout-kludge in Multiboot 2.  It
seems that all of the projects interested in Multiboot use ELF natively
themselves and shouldn't have trouble with it, whereas projects that don't
use ELF are almost invariably proprietary OS and never showed any interest
in Multiboot.



Is there a way to do this that would make it binary format agnostic?

Dee

=20

----------MB_8CC701494DEB924_551C_1FEAA_webmail-d045.sysops.aol.com
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="utf-8"

<font color=3D'black' size=3D'2' face=3D'arial'>
<div style=3D"clear: both;"></div>

<div style=3D"font-family: helvetica,arial; font-size: 10pt; color: black;=
">-----Original Message-----<br>
From: Robert Millan &lt;rmh@aybabtu.com&gt;<br>
To: The development of GNU GRUB &lt;grub-devel@gnu.org&gt;<br>
Sent: Fri, Jan 29, 2010 3:52 pm<br>
Subject: Re: [multiboot2] Tagged multiboot2 header<br>
<br>






<div id=3D"AOLMsgPart_0_7c8fb06e-565e-4a9d-b858-29614bff569c" style=3D"mar=
gin: 0px; font-family: Tahoma,Verdana,Arial,Sans-Serif; font-size: 12px;=
 color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">

<pre style=3D"font-size: 9pt;"><tt>On Thu, Jan 21, 2010 at 12:49:55AM +010=
0, Vladimir '=CF=86-coder/phcoder' Serbinenko <br>
wrote:<br>
&gt; +@node Header tags<br>
&gt; +@subsection General tag structure<br>
&gt; +Tags constitutes a buffer of structures immediately following each=
 other.<br>
&gt; +Every structure has following format:<br>
&gt; +<br>
&gt; +@example<br>
&gt; +@group<br>
&gt; +        +-------------------+<br>
&gt; +0       | type              |<br>
&gt; +4       | size              |<br>
&gt; +8-11    | optional          |<br>
&gt; +        +-------------------+<br>
&gt; +@end group<br>
&gt; +@end example<br>
<br>
This looks fine.  Please go ahead with the proposed new layout.<br>
<br>
As for the addition of new fields for architecture / endianess, I wonder<b=
r>
if it makes sense to continue supporting aout-kludge in Multiboot 2.  It<b=
r>
seems that all of the projects interested in Multiboot use ELF natively<br=
>
themselves and shouldn't have trouble with it, whereas projects that don't=
<br>
use ELF are almost invariably proprietary OS and never showed any interest=
<br>
in Multiboot.<br>
<br>
</tt><font size=3D"2"><font face=3D"Arial, Helvetica, sans-serif"><br>
<br>
<font size=3D"4">Is there a way to do this that would make it binary forma=
t agnostic?<br>
<br>
Dee<br>
</font></font></font></pre>
</div>
 <!-- end of AOLMsgPart_0_7c8fb06e-565e-4a9d-b858-29614bff569c -->

</div>
</font>

----------MB_8CC701494DEB924_551C_1FEAA_webmail-d045.sysops.aol.com--


