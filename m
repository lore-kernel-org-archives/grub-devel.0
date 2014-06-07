Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wt9vL-0002bw-7X
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2014 02:16:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56774)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wt9vC-0002ag-E9
	for grub-devel@gnu.org; Sat, 07 Jun 2014 02:16:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wt9uy-0005l3-W0
	for grub-devel@gnu.org; Sat, 07 Jun 2014 02:16:06 -0400
Received: from mail-ve0-x230.google.com ([2607:f8b0:400c:c01::230]:53126)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wt9uy-0005kd-RV
	for grub-devel@gnu.org; Sat, 07 Jun 2014 02:15:52 -0400
Received: by mail-ve0-f176.google.com with SMTP id db12so1459817veb.7
	for <grub-devel@gnu.org>; Fri, 06 Jun 2014 23:15:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=pijn5jcdgrkuGlhdKc4feTtfr5s9pD+lW/ZUdTaW9xw=;
	b=keupSiUh5z2yu7mLpxUox7ws2MA0uaFzm+dBvw9PZm3dYoNzMqIBXX7XuPijrZSqbz
	J6CpXXzbiMmEy0lJE0lnyGr25lOy8gqu9YBFFDzdRCLSwlyZZypxD9ItSYWrl1mKPbDV
	3SoWXeM/zxw76Mawas/2lCC6fUylXK/dE8d24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=pijn5jcdgrkuGlhdKc4feTtfr5s9pD+lW/ZUdTaW9xw=;
	b=OngEkN/G5OuB9aXcazLg9LGXmA/CVFn0TpIZ/5p5KNIEI6E+9WMRWiJG0Q2PHEVO3L
	KquS1uyNAFDmUBxIAktUtVhOTj5IKhnWbHhYWnz0b1jKnzr6BDPInhd0Y/30UBLh/c24
	PMUlvBoBCzgcPaSUbojjf85TyVzTKH3mQn6ViEGaMpY67fRUusIYk/ZZwQFLg/Q+siX5
	hV7UyggzXdapzsx6cpCx+0h33U7oEw46IRna+1puWffwu8OyZD85k3c9vcErJW9uIUrx
	KlXJzPjeJrUXPrCdSER3aTQmQQhegfYjdMf7hIlWFuyxwwz6YT8iR5Bb40rxEEjqVUEk
	rwmw==
X-Gm-Message-State: ALoCoQmnItGP+d6L9976aviidqUYwN6nqs2zfRFH6hY0st7M/j9RntJUJXBTqV6yQaMPDUrH9wwB
X-Received: by 10.52.238.161 with SMTP id vl1mr8367685vdc.88.1402121752095;
	Fri, 06 Jun 2014 23:15:52 -0700 (PDT)
Received: from mail-ve0-f171.google.com (mail-ve0-f171.google.com
	[209.85.128.171]) by mx.google.com with ESMTPSA id
	tp8sm22265236vdc.20.2014.06.06.23.15.51 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 06 Jun 2014 23:15:51 -0700 (PDT)
Received: by mail-ve0-f171.google.com with SMTP id jz11so251824veb.2
	for <grub-devel@gnu.org>; Fri, 06 Jun 2014 23:15:51 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.52.244.84 with SMTP id xe20mr9151606vdc.3.1402121751523;
	Fri, 06 Jun 2014 23:15:51 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Fri, 6 Jun 2014 23:15:51 -0700 (PDT)
X-Originating-IP: [83.66.218.11]
In-Reply-To: <20140607085931.6e540749@opensuse.site>
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
	<CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
	<C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
	<CAPSTskukWX7kYMMXj+fdb5xKHbN3ZC+jXvJE4QqHNF==HjU6ug@mail.gmail.com>
	<20140602195031.5cdd6497@opensuse.site>
	<CAPSTskvHJx-ArBDuiSMit3WYmMB1hgN8uQwpYetaxP16jzC4Yg@mail.gmail.com>
	<CAPSTsksFBbKSKn4a+akDzmMTvpyLt_pBXop4YsvTyQGGrbhNpw@mail.gmail.com>
	<20140607085931.6e540749@opensuse.site>
Date: Sat, 7 Jun 2014 09:15:51 +0300
Message-ID: <CAPSTsktxqXEOmH_BB1gfX7gsZ4cqg6dP+7C66567X1U--NCkLQ@mail.gmail.com>
Subject: Re: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c24e18ee8beb04fb38e877
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::230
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
X-List-Received-Date: Sat, 07 Jun 2014 06:16:13 -0000

--001a11c24e18ee8beb04fb38e877
Content-Type: text/plain; charset=UTF-8

>
> Did you try pxechainloader instead? It should leave working PXE
> environment.
>

Ah, very interesting. I have that file in the grub folder, but how / where
is it invoked from? dhcp.conf has:
{next-server 192.168.2.1;
filename "grub/i386-pc/core.0";}
You are NOT suggesting modification to this I presume?

Therefore I should place it in grub.cfg? The below example did not work
either unfortunately. It gets to the BTX loader but no PXE devices are
available (same as before)
menuentry 'FreeBSD amd64' --class freebsd --class bsd --class os {
insmod pxe
insmod pxechainloader
kfreebsd loader
kfreebsd_loadenv device.hints    }

Thanks & Regards.

--001a11c24e18ee8beb04fb38e877
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;paddi=
ng-left:1ex">
<div><div class=3D"h5"><span style=3D"color:rgb(34,34,34)">Did you try pxec=
hainloader instead? It should leave working PXE</span><br></div></div>
environment.<br>
</blockquote></div><br><div>Ah, very interesting. I have that file in the g=
rub folder, but how / where is it invoked from? dhcp.conf has:</div><div><d=
iv>{next-server 192.168.2.1;</div><div>filename &quot;grub/i386-pc/core.0&q=
uot;;}</div>
</div><div>You are NOT suggesting modification to this I presume?</div><div=
><br></div><div>Therefore I should place it in grub.cfg? The below example =
did not work either unfortunately. It gets to the BTX loader but no PXE dev=
ices are available (same as before)</div>
<div>menuentry &#39;FreeBSD amd64&#39; --class freebsd --class bsd --class =
os {<br></div><div><div>insmod pxe<br></div><div>insmod pxechainloader</div=
><div>kfreebsd<span class=3D"" style=3D"white-space:pre">	</span>loader<br>
</div><div>kfreebsd_loadenv<span class=3D"" style=3D"white-space:pre">	</sp=
an>device.hints =C2=A0 =C2=A0}</div></div><div><br></div><div>Thanks &amp; =
Regards.</div>
</div></div>

--001a11c24e18ee8beb04fb38e877--

