Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X2M1H-0000yJ-QA
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2014 11:00:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54007)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2M1E-0000ug-Kj
	for grub-devel@gnu.org; Wed, 02 Jul 2014 11:00:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2M1D-0007cn-B1
	for grub-devel@gnu.org; Wed, 02 Jul 2014 11:00:20 -0400
Received: from mail-qc0-x22f.google.com ([2607:f8b0:400d:c01::22f]:41225)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2M1D-0007ci-6h
	for grub-devel@gnu.org; Wed, 02 Jul 2014 11:00:19 -0400
Received: by mail-qc0-f175.google.com with SMTP id i8so9809453qcq.20
	for <grub-devel@gnu.org>; Wed, 02 Jul 2014 08:00:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=XRK4agLo+B/LAaig/ti8r2zLs6SBy/0raFFH/N9yXwI=;
	b=exQcEiVeT6JXW0dDQPOlfQiq6fqdjWZsy1s49zdp3E51tXoMHRhN6lWlDNA458VQZK
	ukbLfJ+lowTYrp9S/FFCUR3LnS4GsJbNdp9nEPPHQEf7nOrliFebMjH4YnHNTuEFdiY+
	uSULLWXxvQ9tCAbveeA4F6Dq66JvsqFsT8abrR+udZQd9jQkm7rmy2AV2a+zEDE3EwBJ
	S3gMBHiM9Gk3Rt4sGMfp5pqqnZxE6gikez+GSF3IoE605ahjLjwmRe2PmZ6tcg1n3Z4O
	UXWbJfz/JzZrg8/JreRshPGcuvKOScxsn57XDU7Q0WCZcy3lm/77ETTxXcTmqBcmm5jS
	3F5w==
MIME-Version: 1.0
X-Received: by 10.224.120.193 with SMTP id e1mr44546346qar.42.1404313218660;
	Wed, 02 Jul 2014 08:00:18 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Wed, 2 Jul 2014 08:00:18 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Wed, 2 Jul 2014 08:00:18 -0700 (PDT)
In-Reply-To: <20140702175254.5bc1b2ab@rsbsd.rsb>
References: <20140702124650.683dd1a1@rsbsd.rsb>
	<20140702163755.50be186b@rsbsd.rsb>
	<20140702175254.5bc1b2ab@rsbsd.rsb>
Date: Wed, 2 Jul 2014 17:00:18 +0200
Message-ID: <CAEaD8JN0nK-6RfkcqsgfB=v30cEm6v51TDLA_DBJDUjzyr8srA@mail.gmail.com>
Subject: Re: Chainloadig from grub2 to isolinux
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c1bf528d408104fd3726a2
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22f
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
X-List-Received-Date: Wed, 02 Jul 2014 15:00:22 -0000

--001a11c1bf528d408104fd3726a2
Content-Type: text/plain; charset=UTF-8

On 2 Jul 2014 16:53, "Beeblebrox" <zaphod@berentweb.com> wrote:
>
> I got it partially working. The background image changes to Debian, but
> it displays "press any key to continue.." then drops back to the main
> Grub menu. So what am I doing wrong here?
>
> menuentry "Debian-Jesse-i386-lxde" --class gnu-linux --class gnu
> --class os {
>   set thtp="http,192.168.2.100"
>   set isofile=($thtp)"/pub/tftp/debian/debian-testing-i386-lxde-CD-1.iso"
>   search --set=root --file $isofile
>   loopback loop $isofile
>   set root=(loop)
>   syslinux_configfile -i (loop)/isolinux/isolinux.cfg -r (loop)

This is not going to work because debian doesn't support netloopback boot
AFAIK.
>   #linux (loop)/install.386/vmlinuz
>   #initrd (loop)/install.386/initrd.gz  }
>
> Thanks a lot & Regards.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c1bf528d408104fd3726a2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 2 Jul 2014 16:53, &quot;Beeblebrox&quot; &lt;<a href=3D"mailto:zaphod@be=
rentweb.com">zaphod@berentweb.com</a>&gt; wrote:<br>
&gt;<br>
&gt; I got it partially working. The background image changes to Debian, bu=
t<br>
&gt; it displays &quot;press any key to continue..&quot; then drops back to=
 the main<br>
&gt; Grub menu. So what am I doing wrong here?<br>
&gt;<br>
&gt; menuentry &quot;Debian-Jesse-i386-lxde&quot; --class gnu-linux --class=
 gnu<br>
&gt; --class os {<br>
&gt; =C2=A0 set thtp=3D&quot;http,192.168.2.100&quot;<br>
&gt; =C2=A0 set isofile=3D($thtp)&quot;/pub/tftp/debian/debian-testing-i386=
-lxde-CD-1.iso&quot;<br>
&gt; =C2=A0 search --set=3Droot --file $isofile<br>
&gt; =C2=A0 loopback loop $isofile<br>
&gt; =C2=A0 set root=3D(loop)<br>
&gt; =C2=A0 syslinux_configfile -i (loop)/isolinux/isolinux.cfg -r (loop)</=
p>
<p dir=3D"ltr">This is not going to work because debian doesn&#39;t support=
 netloopback boot AFAIK.<br>
&gt; =C2=A0 #linux (loop)/install.386/vmlinuz<br>
&gt; =C2=A0 #initrd (loop)/install.386/initrd.gz =C2=A0}<br>
&gt;<br>
&gt; Thanks a lot &amp; Regards.<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c1bf528d408104fd3726a2--

