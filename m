Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X2KsF-0002Kk-Bx
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2014 09:46:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54781)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2KsC-0002KG-EK
	for grub-devel@gnu.org; Wed, 02 Jul 2014 09:46:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2KsB-0000yy-EP
	for grub-devel@gnu.org; Wed, 02 Jul 2014 09:46:56 -0400
Received: from mail-qa0-x234.google.com ([2607:f8b0:400d:c00::234]:52602)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2KsB-0000ys-9i
	for grub-devel@gnu.org; Wed, 02 Jul 2014 09:46:55 -0400
Received: by mail-qa0-f52.google.com with SMTP id w8so8891674qac.39
	for <grub-devel@gnu.org>; Wed, 02 Jul 2014 06:46:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=OmrOhpLSduAA1hozkYXKmm9RiTcpgc5IrN8GaA5fki0=;
	b=YgAYWVb7/hnjbWOWnNzaxpW7lMx0EjIis/sLKjXUvFZx013YU3CUSAnL562f6f6y/B
	a77ZGiFIgxqqR0ue6As5a/1qTHP99SqM0KZK9dAqinZ4MF+Vvna8rwd7w8iSXmkwEqJ3
	tkLtN01lg9qZcMHuqSvgDzK8MmzqA2I0g0F+rn6/NGrTw2i3esfykJ1bJOqUFKVs7s4M
	ophTuMh1vx/guWfI1gNmwhqYiWJGBNm/6oACIg+HVypa+Pob9GgW4EELwj3oH+EWGNVI
	t4tVdJkt8RdwQvQcFtEYigG9yLi3dMl8WxGX9gG/kigERBSWAwtHCRnz6GzOTVKzKeIH
	JAoQ==
MIME-Version: 1.0
X-Received: by 10.224.120.193 with SMTP id e1mr43770527qar.42.1404308814731;
	Wed, 02 Jul 2014 06:46:54 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Wed, 2 Jul 2014 06:46:54 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Wed, 2 Jul 2014 06:46:54 -0700 (PDT)
In-Reply-To: <20140702163755.50be186b@rsbsd.rsb>
References: <20140702124650.683dd1a1@rsbsd.rsb>
	<20140702163755.50be186b@rsbsd.rsb>
Date: Wed, 2 Jul 2014 15:46:54 +0200
Message-ID: <CAEaD8JM2mHgXR4pPP-5Se1mJT6P3jtZyXWRpgJpwe1=YH_8Dig@mail.gmail.com>
Subject: Re: Chainloadig from grub2 to isolinux
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c1bf520ea66404fd362040
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::234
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
X-List-Received-Date: Wed, 02 Jul 2014 13:46:57 -0000

--001a11c1bf520ea66404fd362040
Content-Type: text/plain; charset=UTF-8

On 2 Jul 2014 15:38, "Beeblebrox" <zaphod@berentweb.com> wrote:
>
> > GRUB has isolinux config parser.
>
> Is there any link to usage with examples? The Grub manual does not
> mention it & all I could find was from osdetect.cfg:
> syslinux_configfile -i /isolinux/isolinux.cfg
>
syslinux_configfile --help
> Which still isn't much to go on.
> --
> FreeBSD_amd64_11-Current_RadeonKMS
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c1bf520ea66404fd362040
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On 2 Jul 2014 15:38, &quot;Beeblebrox&quot; &lt;<a href="mailto:zaphod@berentweb.com">zaphod@berentweb.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; GRUB has isolinux config parser.<br>
&gt;<br>
&gt; Is there any link to usage with examples? The Grub manual does not<br>
&gt; mention it &amp; all I could find was from osdetect.cfg:<br>
&gt; syslinux_configfile -i /isolinux/isolinux.cfg<br>
&gt;<br>
syslinux_configfile --help<br>
&gt; Which still isn&#39;t much to go on.<br>
&gt; --<br>
&gt; FreeBSD_amd64_11-Current_RadeonKMS<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c1bf520ea66404fd362040--

