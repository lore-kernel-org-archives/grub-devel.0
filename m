Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WrKuB-00044e-PQ
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2014 01:35:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52919)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrKu3-0003zA-74
	for grub-devel@gnu.org; Mon, 02 Jun 2014 01:35:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrKtv-0003UG-Tr
	for grub-devel@gnu.org; Mon, 02 Jun 2014 01:35:23 -0400
Received: from mail-ve0-x22e.google.com ([2607:f8b0:400c:c01::22e]:33696)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WrKtv-0003U8-Np
	for grub-devel@gnu.org; Mon, 02 Jun 2014 01:35:15 -0400
Received: by mail-ve0-f174.google.com with SMTP id jw12so4657164veb.33
	for <grub-devel@gnu.org>; Sun, 01 Jun 2014 22:35:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=sABdOl9H515N3nawpFgRPJlOuoETKd6qUydcTCZCaFM=;
	b=Y7ndJkfccmQmBBgyFS4tuCIL162hrErqOs/j402pRFXaKLUoiCbeB3aYX2CwyTtXal
	yiUPf+liEyzSuydGYcgeIj6MSJ2a2czHdUaCi3EkMx1qX8O/0wI7Niy7gIEWP0kGeqP6
	g2EOKzS/G7nt37vfN6Wao5kIvIf0OFFYb3Rqs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=sABdOl9H515N3nawpFgRPJlOuoETKd6qUydcTCZCaFM=;
	b=O9E6XKwApnoO6Kk8sKM2zxrLniB5njaJ2MDTUgU2R9aK+urVMsiEzPjiIWw5XUk6eI
	O/BfBMD9yKz0APvJXfGSHRqzesTl1mI9xYi7gQatuHOsc0odtzh7VrhqnBhnoGKTjNz/
	Nr5EVdhYOAaXC42/m/8LOQU6KcsBBlIMkMCTpxgUw9ssxM7Ei2zNr5sZgKfWivvNsLRR
	O7gg0zfakh/h+5kFh17mLPTxmPB9drH2VPrLLwC3u/UpI9sNyuuCymsFEf0p5gm/Sya/
	2oJpE1984T699ucFoTHeiO7xqQRPOJ/LZenWSVscpGHyjNoqwte+wya9dlNa5Kf/rksc
	8FcQ==
X-Gm-Message-State: ALoCoQl8vDg12BHMp6Mc3gFeGpwiGXsgpCK49uY0eVDTtMLWP0fvcNF7SEANE3RjuXCSUwhusWV3
X-Received: by 10.58.19.138 with SMTP id f10mr10046096vee.12.1401687315163;
	Sun, 01 Jun 2014 22:35:15 -0700 (PDT)
Received: from mail-ve0-f172.google.com (mail-ve0-f172.google.com
	[209.85.128.172]) by mx.google.com with ESMTPSA id
	yw1sm21124472vdc.27.2014.06.01.22.35.14 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 01 Jun 2014 22:35:14 -0700 (PDT)
Received: by mail-ve0-f172.google.com with SMTP id oz11so4709871veb.3
	for <grub-devel@gnu.org>; Sun, 01 Jun 2014 22:35:14 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.52.68.72 with SMTP id u8mr9796582vdt.29.1401687314672; Sun,
	01 Jun 2014 22:35:14 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Sun, 1 Jun 2014 22:35:14 -0700 (PDT)
X-Originating-IP: [83.66.220.90]
In-Reply-To: <20140602091519.11933ca5@opensuse.site>
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
Date: Mon, 2 Jun 2014 08:35:14 +0300
Message-ID: <CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
Subject: Re: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a1136a88c7a446c04fad3c298
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::22e
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"Raif S. Berent" <zaphod@berentweb.com>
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
X-List-Received-Date: Mon, 02 Jun 2014 05:35:30 -0000

--001a1136a88c7a446c04fad3c298
Content-Type: text/plain; charset=UTF-8

Hello Andrey,

The linked article, under the "Advanced Options" title (just past middle of
page) covers two interesting aspects of non-tftp transfer alternatives.
One is "Faster Transfers With HTTP",
The other is NFS.

Neither method / description has anything to do with issue of mount_nfs
after the kernel has been loaded.

> Implementing NFS client in grub is a lot of work for very little gain,
> especially if you are speaking about PXE which mandates working tftp
> server. What exact functionality is missing right now?

The advantage of using http or nfs compared to tftp is transfer speed, as
summarized on the page:

"TFTP is not particularly fast when transferring the 200M or larger
compressed filesystems used by some bootable utilities. Newer utilities can
often retrieve their filesystem images by HTTP, which is much faster. One
target system took three minutes to load the sysrcd.dat file by TFTP. With
HTTP, it took only 18 seconds."

The article describes NFS as an alternative to HTTP, with conceivably
similar file transfer speed.

Of course, the grub developers may have decided that "grub is a boot loader
and not a PXE oriented project"; which is of course fine. As stated, I just
wanted to get your view(s) on the described alternative boot method.

Regards.

--001a1136a88c7a446c04fad3c298
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello Andrey,<br><br>The linked article, under the &quot;A=
dvanced Options&quot; title (just past middle of page) covers two interesti=
ng aspects of non-tftp transfer alternatives.<br>One is &quot;Faster Transf=
ers With HTTP&quot;,<br>
The other is NFS.<br><br>Neither method / description has anything to do wi=
th issue of mount_nfs after the kernel has been loaded.<br><br>&gt; Impleme=
nting NFS client in grub is a lot of work for very little gain,<br>&gt; esp=
ecially if you are speaking about PXE which mandates working tftp<br>
&gt; server. What exact functionality is missing right now?<br><br>The adva=
ntage of using http or nfs compared to tftp is transfer speed, as summarize=
d on the page:<br><br>&quot;TFTP is not particularly fast when transferring=
 the 200M or larger compressed filesystems used by some bootable utilities.=
 Newer utilities can often retrieve their filesystem images by HTTP, which =
is much faster. One target system took three minutes to load the sysrcd.dat=
 file by TFTP. With HTTP, it took only 18 seconds.&quot;<br>
<div><br></div><div>The article describes NFS as an alternative to HTTP, wi=
th conceivably similar file transfer speed.=C2=A0</div><div><br></div><div>=
Of course, the grub developers may have decided that &quot;grub is a boot l=
oader and not a PXE oriented project&quot;; which is of course fine. As sta=
ted, I just wanted to get your view(s) on the described alternative boot me=
thod.</div>
<div><br></div><div>Regards.</div></div>

--001a1136a88c7a446c04fad3c298--

