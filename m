Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WvScB-0007DC-B5
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2014 10:37:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57175)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WvSc8-0007D5-FV
	for grub-devel@gnu.org; Fri, 13 Jun 2014 10:37:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WvSc3-0005Vm-OD
	for grub-devel@gnu.org; Fri, 13 Jun 2014 10:37:56 -0400
Received: from mail-yk0-x22d.google.com ([2607:f8b0:4002:c07::22d]:52511)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WvSc3-0005Uq-Iv
	for grub-devel@gnu.org; Fri, 13 Jun 2014 10:37:51 -0400
Received: by mail-yk0-f173.google.com with SMTP id q200so2098910ykb.4
	for <grub-devel@gnu.org>; Fri, 13 Jun 2014 07:37:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=nhPYoEpZE+ojZC+yza+ssL757c2UPRl5KhT+SKRpirU=;
	b=rsqkDd6HYr0NmlYBZWG5Q4vmnm2wyHb1qUxtNBVG2EStLUQEXHnfnnzAH5S7ZEKoC8
	jWXTfLEjfWgECK4EjBP5YtLFFKyPQwoXxIbi0KM2qFz7uM0M9VA2fhHd0WTp8MC1akJM
	tdi2cOQD52Gtyb4Eiv2fEOegXU11tVRjryeKuogRstrt5Daz8n6/Hx1zVv2S08YlxLWv
	PXmJJkA5VTs/FK3/FAIHf9/gXC00xKN/DU9T7GSqqXY5VjJYP2E4pjX6sj+XNh9o2IbI
	P1QENk0NLg5qS0po7KacxCMX9OqqAC8Fl9rhjiuGb/NrURnmdwagCwEqaPNHFSXj5yh6
	g4bA==
MIME-Version: 1.0
X-Received: by 10.236.170.194 with SMTP id p42mr4808200yhl.103.1402670270620; 
	Fri, 13 Jun 2014 07:37:50 -0700 (PDT)
Received: by 10.170.208.214 with HTTP; Fri, 13 Jun 2014 07:37:50 -0700 (PDT)
Received: by 10.170.208.214 with HTTP; Fri, 13 Jun 2014 07:37:50 -0700 (PDT)
In-Reply-To: <539B00B7.9090208@gmail.com>
References: <539B00B7.9090208@gmail.com>
Date: Fri, 13 Jun 2014 14:37:50 +0000
Message-ID: <CAEaD8JObv5fE+i8e=mKMKN1G1-CouiUKBR7Ubh_EeW=Nwr_47w@mail.gmail.com>
Subject: Re: How should 30_os-prober be working?
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf305641eb37a93c04fbb89f3b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::22d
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
X-List-Received-Date: Fri, 13 Jun 2014 14:37:57 -0000

--20cf305641eb37a93c04fbb89f3b
Content-Type: text/plain; charset=UTF-8

On 13 Jun 2014 13:47, "Gene Czarcinski" <gczarcinski@gmail.com> wrote:
>
> This deals with 30_os-prober and the os-prober package itself.
>
> In days of old, it was linux and initrd for linux systems (ignoring
linuxefi and initrdefi).  Fedora 21 is in the process of starting up and it
brings in grub2-2.02-0.3 and os-prober-1.58-7.  While these updates bring
in improved support for /boot on btrfs subvols and LVMlvs, they also
introduce using linux16 instead of linux and initrd16 instead of initrd.
>
> This last change breaks 30_os-prober so that no output is produced even
when appropriate systems are identified.  The problem is that os-prober was
only recognizing linux/initrd and the grub.cfg had linux/16/initrd16.  I
have created an update for os-prober which now identifies the "type" of
linux | linux16 (actually linux*) and initrd | initrd16 (actually initrd*)
and linux-boot-prober now returns whatever linux* and initrd* matches to
30_os-prober.
>
> The question is: what should 30_os-prober do with this information?
Currently, I simply use the "linux_type" and initrd_type" returned by
linux-boot-prober (40grub2) as "operation" to be performed?  Is this
correct?
>
Just ignore if it's linux16. Fedora uses it only for some obscure hardware
with obscure drivers for obscure reasons. Moreover their way of using it
breaks compatibility with anything but BIOS. I tried to sit with them to
find proper solution or at very least limit it to BIOS systems were
unfruitful (mostly Fedora and Red Hat don't care)
> Another approach would be to force the use of linux16 and initrd16 for
the menuentry elements.
>
> BTW, since I have your attention, with GRUB_DISABLE_SUBMENU=true
specified in /etc/default/grub, should 30_os-prober be generating submenus?
>
> Gene
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--20cf305641eb37a93c04fbb89f3b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 13 Jun 2014 13:47, &quot;Gene Czarcinski&quot; &lt;<a href=3D"mailto:gcz=
arcinski@gmail.com">gczarcinski@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; This deals with 30_os-prober and the os-prober package itself.<br>
&gt;<br>
&gt; In days of old, it was linux and initrd for linux systems (ignoring li=
nuxefi and initrdefi). =C2=A0Fedora 21 is in the process of starting up and=
 it brings in grub2-2.02-0.3 and os-prober-1.58-7. =C2=A0While these update=
s bring in improved support for /boot on btrfs subvols and LVMlvs, they als=
o introduce using linux16 instead of linux and initrd16 instead of initrd.<=
br>

&gt;<br>
&gt; This last change breaks 30_os-prober so that no output is produced eve=
n when appropriate systems are identified. =C2=A0The problem is that os-pro=
ber was only recognizing linux/initrd and the grub.cfg had linux/16/initrd1=
6. =C2=A0I have created an update for os-prober which now identifies the &q=
uot;type&quot; of linux | linux16 (actually linux*) and initrd | initrd16 (=
actually initrd*) and linux-boot-prober now returns whatever linux* and ini=
trd* matches to 30_os-prober.<br>

&gt;<br>
&gt; The question is: what should 30_os-prober do with this information? Cu=
rrently, I simply use the &quot;linux_type&quot; and initrd_type&quot; retu=
rned by linux-boot-prober (40grub2) as &quot;operation&quot; to be performe=
d? =C2=A0Is this correct?<br>

&gt;<br>
Just ignore if it&#39;s linux16. Fedora uses it only for some obscure hardw=
are with obscure drivers for obscure reasons. Moreover their way of using i=
t breaks compatibility with anything but BIOS. I tried to sit with them to =
find proper solution or at very least limit it to BIOS systems were unfruit=
ful (mostly Fedora and Red Hat don&#39;t care)<br>

&gt; Another approach would be to force the use of linux16 and initrd16 for=
 the menuentry elements.<br>
&gt;<br>
&gt; BTW, since I have your attention, with GRUB_DISABLE_SUBMENU=3Dtrue spe=
cified in /etc/default/grub, should 30_os-prober be generating submenus?<br=
>
&gt;<br>
&gt; Gene<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--20cf305641eb37a93c04fbb89f3b--

