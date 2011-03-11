Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PyAiM-0000A0-OB
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2011 17:21:42 -0500
Received: from [140.186.70.92] (port=42636 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PyAiK-00009e-3i
	for grub-devel@gnu.org; Fri, 11 Mar 2011 17:21:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jackie.craig.sparks@gmail.com>) id 1PyAiI-00075L-M5
	for grub-devel@gnu.org; Fri, 11 Mar 2011 17:21:39 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:38581)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jackie.craig.sparks@gmail.com>) id 1PyAiI-00074q-ID
	for grub-devel@gnu.org; Fri, 11 Mar 2011 17:21:38 -0500
Received: by iyf13 with SMTP id 13so4056661iyf.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2011 14:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=ias7T2AG4ot20Ce447kJckjsYjrBS8Upx2AThS+ufHg=;
	b=T3PHL1MW+oD5+e808zVXQHSpiJArAvn4GWQK5lStq27/DH6ZNw/jbVMp8eN90TAhje
	T9YWcvmmDKmMjbj7qIGbIpE8463wdF710Y7+wx3qPXC3/94kOBU95WCLRIZjQ+bGuO2+
	FXjXs1FRSJg1tLRO0o2wAJKb0l9Td4aHU1N24=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YnGTn0gDcCdJ2jghe9ZKSjWSg//RD5d+EhCkCVO/891dXHUJctIYNIj9mv8F2OvHrc
	4wStABICECLP673mkMhrb62IDyj6hbvg/EF1wmJty83o736oihiegctMAqrES2svdc58
	JVryNYaoTqY7EMDopGhnHiNjyeN05xO+/yH4A=
MIME-Version: 1.0
Received: by 10.231.200.85 with SMTP id ev21mr7275853ibb.138.1299882096196;
	Fri, 11 Mar 2011 14:21:36 -0800 (PST)
Received: by 10.231.213.130 with HTTP; Fri, 11 Mar 2011 14:21:35 -0800 (PST)
Received: by 10.231.213.130 with HTTP; Fri, 11 Mar 2011 14:21:35 -0800 (PST)
In-Reply-To: <AANLkTinp5DKWrqBHLhH9G01HVRkfHuQPwEiE1AA=_aWP@mail.gmail.com>
References: <AANLkTimHHeT60QS=KpUv-6Un=jCKeQjhzOxE6qbE8VnQ@mail.gmail.com>
	<AANLkTim=QsGXnjX6Japc-Mx2q4L871Ab_c7UaZQsJJFH@mail.gmail.com>
	<AANLkTinp5DKWrqBHLhH9G01HVRkfHuQPwEiE1AA=_aWP@mail.gmail.com>
Date: Fri, 11 Mar 2011 15:21:35 -0700
Message-ID: <AANLkTim0MQVeq+kegRWLwh6u2w-wPcNmg1+oUZj1FeGG@mail.gmail.com>
From: Craig Sparks <jackie.craig.sparks@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502984797fc69049e3c6285
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Subject: Re: luks and grub
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Mar 2011 22:21:41 -0000

--00504502984797fc69049e3c6285
Content-Type: text/plain; charset=ISO-8859-1

I started fillowing that also but when I come to the grub-mkimage part it
asks for a target and I don't know if those modules listed are the only.
Ones needed. Inside boot - grub there are tons more modules. Iv tried twice
and had to reload my laptop eachtime

On Mar 11, 2011 10:51 AM, "Miguel Landaeta" <nomadium@gmail.com> wrote:

On Thu, Mar 10, 2011 at 12:46 AM, Craig Sparks

<jackie.craig.sparks@gmail.com> wrote:

> Iv been trying to work with micael gorvens luks patches. Has anyone
> had any experience with this...
The last time I used their patches I followed this howto:
http://xercestech.com/full-system-encryption-for-linux.geek

--

Miguel Landaeta, nomadium at gmail.com
secure email with PGP 0x7D8967E9 available at http://keyserve...
_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel

--00504502984797fc69049e3c6285
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>I started fillowing that also but when I come to the grub-mkimage part i=
t asks for a target and I don&#39;t know if those modules listed are the on=
ly. Ones needed. Inside boot - grub there are tons more modules. Iv tried t=
wice and had to reload my laptop eachtime=A0 </p>

<p><blockquote type=3D"cite">On Mar 11, 2011 10:51 AM, &quot;Miguel Landaet=
a&quot; &lt;<a href=3D"mailto:nomadium@gmail.com">nomadium@gmail.com</a>&gt=
; wrote:<br><br><p><font color=3D"#500050">On Thu, Mar 10, 2011 at 12:46 AM=
, Craig Sparks</font></p>
<p><font color=3D"#500050">&lt;<a href=3D"mailto:jackie.craig.sparks@gmail.=
com">jackie.craig.sparks@gmail.com</a>&gt; wrote:</font></p><p><font color=
=3D"#500050">&gt; Iv been trying to work with micael gorvens luks patches. =
Has anyone<br>
&gt; had any experience with this...</font></p>The last time I used their p=
atches I followed this howto:<br>
<a href=3D"http://xercestech.com/full-system-encryption-for-linux.geek" tar=
get=3D"_blank">http://xercestech.com/full-system-encryption-for-linux.geek<=
/a><br>
<br>
--<br>
<p><font color=3D"#500050">Miguel Landaeta, nomadium at <a href=3D"http://g=
mail.com">gmail.com</a><br>secure email with PGP 0x7D8967E9 available at <a=
 href=3D"http://keyserve.">http://keyserve.</a>..</font></p>_______________=
________________________________<br>

Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></p>

--00504502984797fc69049e3c6285--

