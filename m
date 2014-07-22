Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9Rcp-00064S-Oa
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2014 00:24:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1X9Rcn-00064G-0x
	for grub-devel@gnu.org; Tue, 22 Jul 2014 00:24:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1X9Rcl-000517-W7
	for grub-devel@gnu.org; Tue, 22 Jul 2014 00:24:24 -0400
Received: from mail-vc0-x22f.google.com ([2607:f8b0:400c:c03::22f]:33345)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1X9Rcl-000511-Qw
	for grub-devel@gnu.org; Tue, 22 Jul 2014 00:24:23 -0400
Received: by mail-vc0-f175.google.com with SMTP id hu12so13751798vcb.20
	for <grub-devel@gnu.org>; Mon, 21 Jul 2014 21:24:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=p5n0IPcd0izw3TJlxXAju7yKvRo7VBF9Y/C7S0j208M=;
	b=HeezxrQx4dsVCBEHfMHoyJHwccHTHdcFl5EH1NfJSA9srpnJGDIBFogccqDoDjtloF
	6wc7lopaXxV22SqIDbesmV32Dmhao1WjSHl+kM2T1pI1OK7hJPmI96fPnm34f1hOb1tS
	abvWWeBfAdbJrNpLwa9OKOx80uq19r/opKQNE9wjILCHNW/EmWIGbIJ5t/0FPervCChU
	vlTkRl/O9JlZxGJXbMyiFIB3jSWQjKarBADJOFLwduRzr9Haqh9tSK6JhkBpTaZXYBeB
	V5jDa1CuJy1XD0bUfPmsb+HFsAY0n9oTxh9jvfJU4Lt7pgMeFtUE3aFHOGVAH41K93jy
	CXwQ==
MIME-Version: 1.0
X-Received: by 10.52.146.17 with SMTP id sy17mr30576605vdb.29.1406003063253;
	Mon, 21 Jul 2014 21:24:23 -0700 (PDT)
Received: by 10.220.155.72 with HTTP; Mon, 21 Jul 2014 21:24:23 -0700 (PDT)
In-Reply-To: <20140722005525.0872c093@rsbsd.rsb>
References: <20140702124650.683dd1a1@rsbsd.rsb>
	<20140702163755.50be186b@rsbsd.rsb>
	<20140702175254.5bc1b2ab@rsbsd.rsb> <53CD678D.6090704@gmail.com>
	<CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
	<20140722005525.0872c093@rsbsd.rsb>
Date: Mon, 21 Jul 2014 22:24:23 -0600
Message-ID: <CAKcyEGq4SCY+FgRkiOKXgEy4-4YOcf2SwojQgZZJ21hdeoxEVQ@mail.gmail.com>
Subject: Re: Chainloadig from grub2 to isolinux
From: Ben Hildred <42656e@gmail.com>
To: "Raif S. Berent" <rsb@berentweb.com>
Content-Type: multipart/alternative; boundary=bcaec52d598723712804fec099fc
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22f
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 22 Jul 2014 04:24:26 -0000

--bcaec52d598723712804fec099fc
Content-Type: text/plain; charset=UTF-8

On Mon, Jul 21, 2014 at 3:55 PM, Raif S. Berent <rsb@berentweb.com> wrote:

> <snip>
> > The netboot images work just fine. (including live images)
> Yes, but this is a "minimal image" as I understand and additional
> binaries (for example if you want an lxde desktop) will be downloaded.
> That's fine for a single install, but requires re-download of same
> packages should one aim to install on several systems.
>
> yes,but a local repo takes care of that. (and that repo can be the
contents of the cd)


> If there is one, I have not come across a desktop (gnome/kde/lxde) live
> image+netboot iso file in the repository.
>
you are right that there are no live+netboot/install images (iso or other),
but since grub has great menu capability, you can offer either netinstall
or live (which can be created from any iso created by debian live by
extracting the kernel, initrd, cmdline and rootfs (I have done it with a
gparted iso))


-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--bcaec52d598723712804fec099fc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_extra"><br><br><div class=3D"gmail=
_quote">On Mon, Jul 21, 2014 at 3:55 PM, Raif S. Berent <span dir=3D"ltr">&=
lt;<a href=3D"mailto:rsb@berentweb.com" target=3D"_blank">rsb@berentweb.com=
</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"">&lt;snip&gt;<br>
&gt; The netboot images work just fine. (including live images)<br>
</div>Yes, but this is a &quot;minimal image&quot; as I understand and addi=
tional<br>
binaries (for example if you want an lxde desktop) will be downloaded.<br>
That&#39;s fine for a single install, but requires re-download of same<br>
packages should one aim to install on several systems.<br>
<br></blockquote><div>yes,but a local repo takes care of that. (and that re=
po can be the contents of the cd)</div><div>=C2=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">

If there is one, I have not come across a desktop (gnome/kde/lxde) live<br>
image+netboot iso file in the repository.<br>
</blockquote></div>you are right that there are no live+netboot/install ima=
ges (iso or other), but since grub has great menu capability, you can offer=
 either netinstall or live (which can be created from any iso created by de=
bian live by extracting the kernel, initrd, cmdline and rootfs (I have done=
 it with a gparted iso))<br>
<br clear=3D"all"><div><br></div>-- <br><div>--</div><div><div>Ben Hildred<=
/div><div>Automation Support Services</div></div><div>303 815 6721</div>
</div></div>

--bcaec52d598723712804fec099fc--

