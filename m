Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WrTwo-0005wY-CS
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2014 11:14:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49294)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrTwe-0005jS-MZ
	for grub-devel@gnu.org; Mon, 02 Jun 2014 11:14:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrTwX-0006P9-Ct
	for grub-devel@gnu.org; Mon, 02 Jun 2014 11:14:40 -0400
Received: from mail-vc0-x22c.google.com ([2607:f8b0:400c:c03::22c]:59256)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrTwX-0006P4-6x
	for grub-devel@gnu.org; Mon, 02 Jun 2014 11:14:33 -0400
Received: by mail-vc0-f172.google.com with SMTP id lf12so5085058vcb.17
	for <grub-devel@gnu.org>; Mon, 02 Jun 2014 08:14:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=KwMuU2l1pulZgl2B08kAptx+TWQqocNMhjbVvlBKN6s=;
	b=Y7i8eSQbA72/FR31PhvCD1lE8JtHDBjfw59ebwqAlNntlOF6Oijnn6fympI5DNMYwh
	kq5mfCDtntNLPpjbv33GjOrrnv1UHOlD9dzzCZaCJpRz9znumjO48h+C89jrLgXyBRKl
	TarOM9M84H5kR/Pl50puQSRg0vheM1J36a97g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=KwMuU2l1pulZgl2B08kAptx+TWQqocNMhjbVvlBKN6s=;
	b=NnmhP88rzIJXlulRyLEQDhbKFm0IclY54aq9RANAAa4cjgbbbSeNsiyM/GOc3wIwT4
	Ht/GYSQ9QRxB5Z5EyqJilXoDH1vW8J1IknhbMNoN+ldtRBfJ+M+cGY9kE2ervoludtDU
	vz+SWn/+z7i6FmQQaeiqwQFuAkhY1sAGHWv/I8gxTJfJd2fPUBKu2M9fpAJ/nMg2nCu1
	CTcSa2dh0mS26+x6PrXdXCFJY71SeWMhv3G5LjA5COGV1DJ0WZS0YfPkpvq9ytuVN3rR
	yMHWME7B65cXgwmdnU3UmNslMkUP4PrvxW6QE9GiQgxIYc9pI5mDmk/wURcKAW7aGKBZ
	7Vfw==
X-Gm-Message-State: ALoCoQlYwSDA9+ChHvti4/fGXnUA5r6ld4VQ0gZV8RBJ2hG4Dv+O4t/hANnzmitE7e6bMr2218i+
X-Received: by 10.52.12.129 with SMTP id y1mr1070578vdb.59.1401722072530;
	Mon, 02 Jun 2014 08:14:32 -0700 (PDT)
Received: from mail-vc0-f179.google.com (mail-vc0-f179.google.com
	[209.85.220.179])
	by mx.google.com with ESMTPSA id j8sm14220434vet.7.2014.06.02.08.14.32
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 02 Jun 2014 08:14:32 -0700 (PDT)
Received: by mail-vc0-f179.google.com with SMTP id ij19so788772vcb.10
	for <grub-devel@gnu.org>; Mon, 02 Jun 2014 08:14:32 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.52.244.84 with SMTP id xe20mr9338571vdc.3.1401722072001;
	Mon, 02 Jun 2014 08:14:32 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Mon, 2 Jun 2014 08:14:31 -0700 (PDT)
X-Originating-IP: [83.66.220.90]
In-Reply-To: <C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
	<CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
	<C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
Date: Mon, 2 Jun 2014 18:14:31 +0300
Message-ID: <CAPSTskukWX7kYMMXj+fdb5xKHbN3ZC+jXvJE4QqHNF==HjU6ug@mail.gmail.com>
Subject: Re: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c24e182d1dda04fadbda8c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22c
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Mon, 02 Jun 2014 15:14:48 -0000

--001a11c24e182d1dda04fadbda8c
Content-Type: text/plain; charset=UTF-8

Hello.
It seems I misunderstood the article I had referenced. I emailed the author
of that article for clarification and his response (partially) is below. My
apologies to the members of the list for this mistake I have made.

"Actually, the kernel there is being loaded by TFTP, although HTTP can also
be used.
   label xubuntu
   #define XUDIR HTTPURL/images/xubuntu/casper
   menu label XUbuntu
   kernel XUDIR/vmlinuz
   append boot=casper netboot=nfs nfsroot=NFSROOT/images/xubuntu
   initrd XUDIR/initrd.lz

The "kernel" line uses HTTPURL, which is just the path to the kernel file
on the web server.  The appended options tell that kernel to use the NFS
filesystem, which provides access to the rest of the XUbuntu install CD
files.

This section serves as an example of network-mounting the filesystem,
rather than copying an image of a filesystem into memory on the target
computer and running it from there.  It starts faster because the image
does not have to be copied, and can run on computers with less RAM because
the whole filesystem does not occupy memory."

Grub already supports HTTP. Did you try it?
>

Not yet. I was planning on getting around to that, but I had wanted to
clarify the "NFS option" first. Can you advise what the syntax is for HTTP
booting the kernel with loopback? Like this for example?

menuentry 'Ubuntu 13.04.iso' {
  set root='http://192.168.2.1/tftp'
  set isofile="ubuntu-13.04.iso"
  loopback loop http://192.168.2.1/tftp/$isofile
  linux (loop)/casper/vmlinuz boot=casper iso-scan/filename=$isofile
noprompt noeject
  initrd (loop)/casper/initrd.lz    }

Regards.

--001a11c24e182d1dda04fadbda8c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><div=
><span style=3D"font-family:arial,sans-serif;font-size:13px">Hello.</span><=
/div><div><span style=3D"font-family:arial,sans-serif;font-size:13px">It se=
ems I misunderstood the article I had referenced. I emailed the author of t=
hat article for clarification and his response (partially) is below.=C2=A0<=
/span>My apologies to the members of the list for this mistake I have made.=
<br>
</div><div><span style=3D"font-family:arial,sans-serif;font-size:13px"><br>=
</span></div><div><span style=3D"font-family:arial,sans-serif;font-size:13p=
x">&quot;Actually, the kernel there is being loaded by TFTP, although HTTP =
can also be used.</span></div>
<div><span style=3D"font-family:arial,sans-serif;font-size:13px">=C2=A0 =C2=
=A0label xubuntu</span><br style=3D"font-family:arial,sans-serif;font-size:=
13px"></div><div><span style=3D"font-family:arial,sans-serif;font-size:13px=
">=C2=A0 =C2=A0#define XUDIR HTTPURL/images/xubuntu/casper</span><br style=
=3D"font-family:arial,sans-serif;font-size:13px">
<span style=3D"font-family:arial,sans-serif;font-size:13px">=C2=A0 =C2=A0me=
nu label XUbuntu</span><br style=3D"font-family:arial,sans-serif;font-size:=
13px"><span style=3D"font-family:arial,sans-serif;font-size:13px">=C2=A0 =
=C2=A0kernel XUDIR/vmlinuz</span><br style=3D"font-family:arial,sans-serif;=
font-size:13px">
<span style=3D"font-family:arial,sans-serif;font-size:13px">=C2=A0 =C2=A0ap=
pend boot=3Dcasper netboot=3Dnfs nfsroot=3DNFSROOT/images/xubuntu</span><br=
 style=3D"font-family:arial,sans-serif;font-size:13px"><span style=3D"font-=
family:arial,sans-serif;font-size:13px">=C2=A0 =C2=A0initrd XUDIR/initrd.lz=
</span><br style=3D"font-family:arial,sans-serif;font-size:13px">
<br style=3D"font-family:arial,sans-serif;font-size:13px"><span style=3D"fo=
nt-family:arial,sans-serif;font-size:13px">The &quot;kernel&quot; line uses=
 HTTPURL, which is just the path to the kernel file on the web server. =C2=
=A0The appended options tell that kernel to use the NFS filesystem, which p=
rovides access to the rest of the XUbuntu install CD files.</span><br style=
=3D"font-family:arial,sans-serif;font-size:13px">
<br style=3D"font-family:arial,sans-serif;font-size:13px"><span style=3D"fo=
nt-family:arial,sans-serif;font-size:13px">This section serves as an exampl=
e of network-mounting the filesystem, rather than copying an image of a fil=
esystem into memory on the target computer and running it from there. =C2=
=A0It starts faster because the image does not have to be copied, and can r=
un on computers with less RAM because the whole filesystem does not occupy =
memory.&quot;</span><br>
</div><div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);bord=
er-left-style:solid;padding-left:1ex"><div>Grub already supports HTTP. Did =
you try it?</div>

</blockquote><div><br></div><div>Not yet. I was planning on getting around =
to that, but I had wanted to clarify the &quot;NFS option&quot; first. Can =
you advise what the syntax is for HTTP booting the kernel with loopback? Li=
ke this for example?</div>
<div><br></div><div><div>menuentry &#39;Ubuntu 13.04.iso&#39; {</div><div>=
=C2=A0 set root=3D&#39;<a href=3D"http://192.168.2.1/tftp">http://192.168.2=
.1/tftp</a>&#39;</div><div>=C2=A0 set isofile=3D&quot;ubuntu-13.04.iso&quot=
;</div><div>=C2=A0 loopback loop <a href=3D"http://192.168.2.1/tftp/$isofil=
e">http://192.168.2.1/tftp/$isofile</a></div>
<div>=C2=A0 linux (loop)/casper/vmlinuz boot=3Dcasper iso-scan/filename=3D$=
isofile noprompt noeject</div><div>=C2=A0 initrd (loop)/casper/initrd.lz =
=C2=A0 =C2=A0}</div></div><div><br></div><div>Regards.</div><div><br></div>=
</div>
</div></div>

--001a11c24e182d1dda04fadbda8c--

