Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vky9K-0003AY-9Z
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 10:32:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50645)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vky9H-00038T-4T
	for grub-devel@gnu.org; Mon, 25 Nov 2013 10:32:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vky9F-0001WE-At
	for grub-devel@gnu.org; Mon, 25 Nov 2013 10:32:31 -0500
Received: from mail-wg0-x235.google.com ([2a00:1450:400c:c00::235]:36856)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vky9F-0001Vm-3q
	for grub-devel@gnu.org; Mon, 25 Nov 2013 10:32:29 -0500
Received: by mail-wg0-f53.google.com with SMTP id k14so1431380wgh.8
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 07:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=uGDmuhE303jcy0e0QT+s3Zn+wU/IwJO2y5kM1TdTDLo=;
	b=vBVutAvwHGX8zW+207gHJV7cWs0yT7+ocrkRe+7nhDgmO7WndkeAMC3FMdq1i6PBsT
	1Y6y9yBn5T3y/BInTGTmia26UFcbyisUnMKEu5j7veI32Sr91mxfXeiBQRCDBFOc/zBL
	ACVW3RRRPUaCM7NwRImroDdGWXFgfl034aN5mIdwsyZr8d5V/kqJ1KtwIPlqTaGaRW1z
	q5EGeme6K01bYepJHO25VVRHRAOP3pV9ReFz2kzGbIjjkGgzG9hmkizEfQDVrW95BN5f
	cguJiq+02cl078sPNW0mqswU+Vm46OTH8wQRnChSTc7NNA62/Mv/ba1Gz9XajjJgS4wx
	Qdww==
MIME-Version: 1.0
X-Received: by 10.180.85.42 with SMTP id e10mr14324447wiz.1.1385393548090;
	Mon, 25 Nov 2013 07:32:28 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Mon, 25 Nov 2013 07:32:27 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Mon, 25 Nov 2013 07:32:27 -0800 (PST)
In-Reply-To: <CAPSTskvaoFWRC_kidExfBoGg_C+yivVeVyqv_qBMNwBuPeJabQ@mail.gmail.com>
References: <CAPSTskvaoFWRC_kidExfBoGg_C+yivVeVyqv_qBMNwBuPeJabQ@mail.gmail.com>
Date: Mon, 25 Nov 2013 16:32:27 +0100
Message-ID: <CAEaD8JPSCMYfY51p7-Jvt0ToTy4Jcnk-JcQ=_i3ZQL_E8w8fPg@mail.gmail.com>
Subject: Re: Configure grub for pxe boot and nfs-mounted root
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d044304724ee2a904ec02120a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::235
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
X-List-Received-Date: Mon, 25 Nov 2013 15:32:32 -0000

--f46d044304724ee2a904ec02120a
Content-Type: text/plain; charset=ISO-8859-1

On Nov 25, 2013 4:29 PM, "Beeblebrox" <zaphod@berentweb.com> wrote:
>
> I tried as suggested,
> # grub-mknetdir --net-directory=/data/tftp --subdir=boot
> And no files were plced in /data/tftp/boot
>
paste full output with -v
> I did not see the relevance, but I also tried,
> # grub-mknetdir --net-directory=/data/tftp --subdir=boot /dev/ada0
> grub-mknetdir: Too many arguments

> Try 'grub-mknetdir --help' or 'grub-mknetdir --usage' for more
information.
>
> What am I doing wrong? Do I need to start NFS services and set
> net-directory=192.168.2.1:/data/tftp?
> I do not understand the meaning of "install_device" from man page:
> SYNOPSIS
>        grub-mknetdir [OPTION] install_device
>
it's a leftover
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d044304724ee2a904ec02120a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p><br>
On Nov 25, 2013 4:29 PM, &quot;Beeblebrox&quot; &lt;<a href=3D"mailto:zapho=
d@berentweb.com">zaphod@berentweb.com</a>&gt; wrote:<br>
&gt;<br>
&gt; I tried as suggested,<br>
&gt; # grub-mknetdir --net-directory=3D/data/tftp --subdir=3Dboot<br>
&gt; And no files were plced in /data/tftp/boot<br>
&gt;<br>
paste full output with -v<br>
&gt; I did not see the relevance, but I also tried,<br>
&gt; # grub-mknetdir --net-directory=3D/data/tftp --subdir=3Dboot /dev/ada0=
<br>
&gt; grub-mknetdir: Too many arguments</p>
<p>&gt; Try &#39;grub-mknetdir --help&#39; or &#39;grub-mknetdir --usage&#3=
9; for more information.<br>
&gt;<br>
&gt; What am I doing wrong? Do I need to start NFS services and set<br>
&gt; net-directory=3D192.168.2.1:/data/tftp?<br>
&gt; I do not understand the meaning of &quot;install_device&quot; from man=
 page:<br>
&gt; SYNOPSIS<br>
&gt; =A0 =A0 =A0 =A0grub-mknetdir [OPTION] install_device<br>
&gt;<br>
it&#39;s a leftover<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d044304724ee2a904ec02120a--

