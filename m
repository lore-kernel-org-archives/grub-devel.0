Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WrW9n-0007nz-7m
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2014 13:36:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39486)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrW9e-0007lW-Gl
	for grub-devel@gnu.org; Mon, 02 Jun 2014 13:36:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrW9X-0003kN-6y
	for grub-devel@gnu.org; Mon, 02 Jun 2014 13:36:14 -0400
Received: from mail-vc0-x232.google.com ([2607:f8b0:400c:c03::232]:50717)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrW9X-0003kF-0F
	for grub-devel@gnu.org; Mon, 02 Jun 2014 13:36:07 -0400
Received: by mail-vc0-f178.google.com with SMTP id hy4so1763254vcb.37
	for <grub-devel@gnu.org>; Mon, 02 Jun 2014 10:36:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=B4rrUidxj7b+ihKNfafv9iHX54hmQVJ0hToYyD4yEw0=;
	b=Pnfm8kwweVnB7atOL91miDJa9EJEo4ycdGtM9N/HM7VZsHEcTWKFaxg3C015Bjh0AG
	crKD60lVo5R9huyMr4k5x8nBvCODRkNbWaRLoAr/7+egjnS3Wp5adCy+MapJw5qlydVE
	MOOJC1o6WthlY4rFXkUt8JT7dhrhR14RKi2ew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=B4rrUidxj7b+ihKNfafv9iHX54hmQVJ0hToYyD4yEw0=;
	b=U3/bonOxhzo07Ei354DVSm1cWLadHe0EcUdt9fbHB3IlOBuaVK8e854VzXYVz3widF
	aKZ2wQTPUxwmjRZi+6+YbqakudpsdJAzKWVj3IOiuMWckmslc0pgRaUSIFg74yLyUqWG
	uE/sL84wEZdeFptmVIAhf+6D3lLQCo6GjxS4ST4G+Ym/61dIUFBdXmGEYGq0qXOHJIRv
	caYShduNkuZlqi4d3G57kQkAKpQGnP3Kt439vHdD7Fnfcfl3qHVDh4y638ORe+cZbpiM
	es9TO7+0n6DlQ7VpUIO8BP0XEZuuoppnkhohxylNqnpf/uI57IUIR2OEW5dVZxCupwy+
	zcgw==
X-Gm-Message-State: ALoCoQk6RJu+bPffvYLu4rJQPdVG+vc1yMOjXRO+ABAPTl2WXAir0sP2sbDPNeivCiMjhWgCD0NK
X-Received: by 10.58.160.134 with SMTP id xk6mr1952901veb.64.1401730565981;
	Mon, 02 Jun 2014 10:36:05 -0700 (PDT)
Received: from mail-vc0-f177.google.com (mail-vc0-f177.google.com
	[209.85.220.177])
	by mx.google.com with ESMTPSA id k16sm9031833vdg.3.2014.06.02.10.36.05
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 02 Jun 2014 10:36:05 -0700 (PDT)
Received: by mail-vc0-f177.google.com with SMTP id hy4so2512312vcb.8
	for <grub-devel@gnu.org>; Mon, 02 Jun 2014 10:36:05 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.220.106.7 with SMTP id v7mr2138017vco.46.1401730565450; Mon,
	02 Jun 2014 10:36:05 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Mon, 2 Jun 2014 10:36:05 -0700 (PDT)
X-Originating-IP: [83.66.220.90]
In-Reply-To: <20140602195031.5cdd6497@opensuse.site>
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
	<CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
	<C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
	<CAPSTskukWX7kYMMXj+fdb5xKHbN3ZC+jXvJE4QqHNF==HjU6ug@mail.gmail.com>
	<20140602195031.5cdd6497@opensuse.site>
Date: Mon, 2 Jun 2014 20:36:05 +0300
Message-ID: <CAPSTskvHJx-ArBDuiSMit3WYmMB1hgN8uQwpYetaxP16jzC4Yg@mail.gmail.com>
Subject: Re: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b3432366cc60504faddd4f9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::232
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
X-List-Received-Date: Mon, 02 Jun 2014 17:36:21 -0000

--047d7b3432366cc60504faddd4f9
Content-Type: text/plain; charset=UTF-8

>
> set root=http,192.168.2.1
> loopback loop0 ($root)/tftp/$isofile
>

Thank you - that was very useful and solves the iso-boot problem.

I must also boot FreeBSD on NFS via TFTP (not HTTP), but this won't work:
menuentry 'FreeBSD chainload BTX' {
   kfreebsd      boot/loader  }

It's probably because this is a PXE setup and not HDD. If one wishes to
chainload to FreeBSD's BTX, I think one would have to actually call
boot/pxeboot in order to allow BTX to become aware of the PXE structure.

That means we are left with direct-boot. What are the necessary additions /
modifications for below? "192.168.2.1:/data/amd64" is the NFS export which
will be mounted as root. TFTP path is "/boot", so any & all files under
that folder are visible.

menuentry 'FreeBSD over TFTP & root on NFS' --class freebsd --class bsd
--class os {
   set kFreeBSD.vfs.root.mountfrom="nfs:192.168.2.1:/data/amd64"
   set kFreeBSD.vfs.root.mountfrom.options="ro"
   kfreebsd $path/kernel
   kfreebsd_loadenv $path/device.hints   }

Thanks & Regards.

--047d7b3432366cc60504faddd4f9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;paddi=
ng-left:1ex">
<div class=3D"">set root=3Dhttp,192.168.2.1<br></div>
<div class=3D"">loopback loop0 ($root)/tftp/$isofile</div></blockquote><div=
>=C2=A0</div><div><div>Thank you - that was very useful and solves the iso-=
boot problem.</div><div><br></div><div>I must also boot FreeBSD on NFS via =
TFTP (not HTTP), but this won&#39;t work:</div>
<div>menuentry &#39;FreeBSD chainload BTX&#39; {</div><div>=C2=A0 =C2=A0kfr=
eebsd =C2=A0 =C2=A0 =C2=A0boot/loader =C2=A0}</div><div><br></div><div>It&#=
39;s probably because this is a PXE setup and not HDD. If one wishes to cha=
inload to FreeBSD&#39;s BTX, I think one would have to actually call boot/p=
xeboot in order to allow BTX to become aware of the PXE structure.</div>
<div><br></div><div>That means we are left with direct-boot. What are the n=
ecessary additions / modifications for below? &quot;192.168.2.1:/data/amd64=
&quot; is the NFS export which will be mounted as root. TFTP path is &quot;=
/boot&quot;, so any &amp; all files under that folder are visible.=C2=A0</d=
iv>
<div><br></div><div>menuentry &#39;FreeBSD over TFTP &amp; root on NFS&#39;=
 --class freebsd --class bsd --class os {</div><div>=C2=A0 =C2=A0set kFreeB=
SD.vfs.root.mountfrom=3D&quot;nfs:192.168.2.1:/data/amd64&quot;</div><div>=
=C2=A0 =C2=A0set kFreeBSD.vfs.root.mountfrom.options=3D&quot;ro&quot;</div>
<div>=C2=A0 =C2=A0kfreebsd $path/kernel</div><div>=C2=A0 =C2=A0kfreebsd_loa=
denv $path/device.hints =C2=A0 }</div><div><br></div><div>Thanks &amp; Rega=
rds.</div></div><div><br></div></div>
</div></div>

--047d7b3432366cc60504faddd4f9--

