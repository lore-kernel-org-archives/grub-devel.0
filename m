Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vl4OU-0002SZ-J4
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 17:12:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50769)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl4OR-0002RA-E8
	for grub-devel@gnu.org; Mon, 25 Nov 2013 17:12:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl4OP-0004tw-Qm
	for grub-devel@gnu.org; Mon, 25 Nov 2013 17:12:35 -0500
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:43945)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl4OP-0004tp-JB
	for grub-devel@gnu.org; Mon, 25 Nov 2013 17:12:33 -0500
Received: by mail-wi0-f181.google.com with SMTP id hq4so4748742wib.8
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 14:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=XFtvhKEucwk6JFnf8Eqp5cz1RHIT4HJF/Oa2MVU49q0=;
	b=Mbt95oGX3+5SU/KQvHe6S2q3G1HxhgNQVPn3ay/EKplUh7vym5mMRd0KQilDCueX0B
	lJFazyHKl9TKKgZVqnC8hXcI0MCWUr8zkB8L1Ya04L2vnOt0d0npykOo7GCx/C3K1wNe
	Q5v4MzZcSVhgU7/qHp/Uu6mVUP+pZPPyYOYCF1I0rVPyz2u+yKrFt2FtcugYhjiEOr7M
	OdGsUtsH8xKIfj1543xCkQtSNaDEpCBDkwOqrObTo+MuuIcPBvk1sc1fpoVHxIzPVT6j
	TXCfe2ykHAc9Jsvh6klpwj6ja+zk1JDbfEc4s3qWKh5vjqQ6sty51yHyjGfScxUs5uLl
	cL3A==
MIME-Version: 1.0
X-Received: by 10.180.13.142 with SMTP id h14mr15650009wic.3.1385417552660;
	Mon, 25 Nov 2013 14:12:32 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Mon, 25 Nov 2013 14:12:32 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Mon, 25 Nov 2013 14:12:32 -0800 (PST)
In-Reply-To: <CAPSTskuwTB0+V31Oopbhu0wbsTOyBMZF__G1dLjV82XzYEiJWw@mail.gmail.com>
References: <CAPSTsksxNk2Rz5EKHuDH3vZK1GT=WibQPjrc8GV-Anc2pu_h4g@mail.gmail.com>
	<20131124190855.1ffc1147@opensuse.site>
	<CAPSTskuwTB0+V31Oopbhu0wbsTOyBMZF__G1dLjV82XzYEiJWw@mail.gmail.com>
Date: Mon, 25 Nov 2013 23:12:32 +0100
Message-ID: <CAEaD8JNupcGE_S6aUK1TTsaL1KDQ1+WOYtYg3oBN_xGmH0uj+g@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c23dc217ac6304ec07a9c0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Mon, 25 Nov 2013 22:12:37 -0000

--001a11c23dc217ac6304ec07a9c0
Content-Type: text/plain; charset=ISO-8859-1

paste your grub.cfg to give context
On Nov 25, 2013 12:09 PM, "Beeblebrox" <zaphod@berentweb.com> wrote:

> Hello.
> I have built and installed Grub from trunk (lbeit without docs and
> efiemu, which I don't need). I have also installed the boot code and
> have booted from grub. Here are my results:
> * grub-probe correctly identifies partitions as ZFS.
> * grub-mkconfig correctly generates a config file and has the correct
> path, insmod code for zfs-booting.
> * grub-mkconfig does not detect an ubuntu linux (btrfs) install on
> separate HDD.
> * At boot time, grub menu comes up, and starts to boot normally into
> the ZFS pool. However boot stops at mounting root because "no such
> file system", and BTX (the FreeBSD loader) is very unresponsive. This
> is probably because I have newcons installed as patch in
> FreeBSD-current (11).
> * Modified grub.cfg to include menu item having "kfreebsd
> //@/boot/loader" for chain-loading into BTX. Chain-load method
> successfully boots into zfs-based root and mounts all FS. Difference
> between direct-boot and chainload seems to be access to zpool.cache,
> which is actually different and maybe even a little buggy at this date
> in 11 (I had some problems with automatically bringing up non-root
> zpools and had to make some modifications in order to get it working)
>
> Advise if any other info is required.
> Thanks and Regards.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c23dc217ac6304ec07a9c0
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>paste your grub.cfg to give context</p>
<div class=3D"gmail_quote">On Nov 25, 2013 12:09 PM, &quot;Beeblebrox&quot;=
 &lt;<a href=3D"mailto:zaphod@berentweb.com">zaphod@berentweb.com</a>&gt; w=
rote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Hello.<br>
I have built and installed Grub from trunk (lbeit without docs and<br>
efiemu, which I don&#39;t need). I have also installed the boot code and<br=
>
have booted from grub. Here are my results:<br>
* grub-probe correctly identifies partitions as ZFS.<br>
* grub-mkconfig correctly generates a config file and has the correct<br>
path, insmod code for zfs-booting.<br>
* grub-mkconfig does not detect an ubuntu linux (btrfs) install on separate=
 HDD.<br>
* At boot time, grub menu comes up, and starts to boot normally into<br>
the ZFS pool. However boot stops at mounting root because &quot;no such<br>
file system&quot;, and BTX (the FreeBSD loader) is very unresponsive. This<=
br>
is probably because I have newcons installed as patch in<br>
FreeBSD-current (11).<br>
* Modified grub.cfg to include menu item having &quot;kfreebsd<br>
//@/boot/loader&quot; for chain-loading into BTX. Chain-load method<br>
successfully boots into zfs-based root and mounts all FS. Difference<br>
between direct-boot and chainload seems to be access to zpool.cache,<br>
which is actually different and maybe even a little buggy at this date<br>
in 11 (I had some problems with automatically bringing up non-root<br>
zpools and had to make some modifications in order to get it working)<br>
<br>
Advise if any other info is required.<br>
Thanks and Regards.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a11c23dc217ac6304ec07a9c0--

