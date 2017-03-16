Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1coazC-00087C-HW
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2017 15:22:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32867)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1coazA-000871-CT
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:22:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1coaz9-0001zn-EX
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:22:56 -0400
Received: from mail-yw0-x230.google.com ([2607:f8b0:4002:c05::230]:35949)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1coaz9-0001za-9j
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:22:55 -0400
Received: by mail-yw0-x230.google.com with SMTP id o4so39871588ywd.3
	for <grub-devel@gnu.org>; Thu, 16 Mar 2017 12:22:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Izi81EJOcvC/I3kpeVu3p4nJ0whgNfOAYD+QaxnQ048=;
	b=ifymJIFDXuWOVDzYpArWUQHiGfRm5U6JFItBPgKtekxapPMEOb6QhkYoAixPhZyaoQ
	lZK5+gkNGpz32yvufCneHVyuLhzwTzrJSuwvcHTTo3C/eVqHvsra78mhr9OdtpJoK5eS
	aZLeZtXzb9Zy7DxBz7+Xp9nrXQiasAMP6qkK7ScSm5oFjdgArlgGPcHCQr9sqXOs9aac
	PU+Vg5DkGdSjRnwL4qGxXrGIqNtLvlolMEYeQm5tkZ7DnOQi9x+pMYhVN8i4d418MQz4
	bHBbw9+ilm4XgE5voXNWCia+03cy7PlPmBuXl2Ml6vOib31h/TM9GrM7dbijWPzG5yhZ
	H4hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Izi81EJOcvC/I3kpeVu3p4nJ0whgNfOAYD+QaxnQ048=;
	b=IJEGnVcOOoTXe2if4GU+wvfGWu5O6/Cv8d3kXbVxMat7/ezgt1Bqmcu5aLC64kw2sc
	dvyseqidA8o2fH3PDecGGXE5Clr8JaDT3de6BlL/38hSsawns3uGnqCSS++tqZoH6kHm
	SwbjhjW59b7tnU+6cmFr2BVyxbHwG8ByDIp5iWWAgGYeahNmLs/yAYb13bgyB+vJ1P4K
	+ZH12LHlELpmXQRpd4gdXIrE6ve+y+k2BRTu6S6ykeY1BMrHZruTVwCNg32eyjSi+0F7
	xzGzjZ1KFdxnOakVqOiErV9Ut3cUW/6Y89otWCKCEYCWgWo8kpBK3c3s3ob48SzH6Bqz
	rhrg==
X-Gm-Message-State: AFeK/H1V8CW8Q+b7vqZiiNww/K2GVMrFocOhUjpgtNKb+yN1m1USdn2qNwjJepczifzY2fU7zEmwRQOLo0sMMQ==
X-Received: by 10.129.138.70 with SMTP id a67mr8934407ywg.348.1489692174568;
	Thu, 16 Mar 2017 12:22:54 -0700 (PDT)
MIME-Version: 1.0
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
In-Reply-To: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 16 Mar 2017 19:22:43 +0000
Message-ID: <CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c07f75ae3d3c4054addfcf2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Mar 2017 19:22:57 -0000

--94eb2c07f75ae3d3c4054addfcf2
Content-Type: text/plain; charset=UTF-8

On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:

> Hi Experts,
>
> I am using grub2 with coreboot and configured with --with-platform=coreboot.
>
>
> I am able to load grub2 from coreboot. However when I run ls command, I do
> not see cbfsdisk. ls only shows
>
> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
>
> I have added file in the cbfs as follows and need to access it but when I
> try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
>
> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile -t
> raw
>
> Any idea how to access myfile on cbfsdisk?
>
Try insmod cbfs

>
> Thanks.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c07f75ae3d3c4054addfcf2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Mar 16, 2017, 1=
2:18 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" cl=
ass=3D"gmail_msg">Hi Experts,<div class=3D"gmail_msg"><br class=3D"gmail_ms=
g"></div><div class=3D"gmail_msg">I am using grub2 with coreboot and config=
ured with=C2=A0<span style=3D"background-color:rgb(249,249,249);color:black=
;font-family:monospace,courier;font-size:14px;white-space:pre-wrap" class=
=3D"gmail_msg">--with-platform=3Dcoreboot. </span></div><div class=3D"gmail=
_msg"><br class=3D"gmail_msg"></div><div class=3D"gmail_msg">I am able to l=
oad grub2 from coreboot. However when I run ls command, I do not see cbfsdi=
sk. ls only shows</div><div class=3D"gmail_msg"><br class=3D"gmail_msg"></d=
iv><div class=3D"gmail_msg">(memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)=
</div><div class=3D"gmail_msg"><br class=3D"gmail_msg"></div><div class=3D"=
gmail_msg">I have added file in the cbfs as follows and need to access it b=
ut when I try (cbfsdisk)/myfile I get error disk &#39;cbfsdisk&#39; not fou=
nd. =C2=A0</div><div class=3D"gmail_msg"><br class=3D"gmail_msg"></div><div=
 class=3D"gmail_msg"><div class=3D"gmail_msg">build/util/cbfstool/cbfstool =
build/coreboot.rom add -f myfile -n myfile -t raw</div></div><div class=3D"=
gmail_msg"><br class=3D"gmail_msg"></div><div class=3D"gmail_msg">Any idea =
how to access myfile on cbfsdisk?</div></div></blockquote></div><div>Try in=
smod cbfs</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><d=
iv dir=3D"ltr" class=3D"gmail_msg"><div class=3D"gmail_msg"><br class=3D"gm=
ail_msg"></div><div class=3D"gmail_msg">Thanks.</div></div>
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c07f75ae3d3c4054addfcf2--

