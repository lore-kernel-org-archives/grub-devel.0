Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dakzF-0003UN-8r
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 11:46:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53722)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakzB-0003RX-DH
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:46:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakzA-0002cy-Ai
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:46:01 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:33486)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dakzA-0002ch-1P
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:46:00 -0400
Received: by mail-yw0-x241.google.com with SMTP id u207so6788441ywc.0
	for <grub-devel@gnu.org>; Thu, 27 Jul 2017 08:45:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=JKD1m5kz+Yma3IUXgJ0Nwb34Ymc3TNDjm8P1mrMEk/U=;
	b=m2TVEAYJWiP9+kMAxc4GBTHjh1D7u/FLxhKk58triTQJeTI4cL/x3tNWG9V7ZtnHo6
	ZHagGTP8nbsOuYmKUkJRX6ubfT0mAKTJ7o72AnKAS+tOVVaITV0EzCCho7E1Edf0b1Ap
	ctIt5KZ5XnfKFDSklgLrVpoc49y5IPzYsAu8FmgzR9kugwY0MjSN0Dy2PDulYmPdV6+y
	DkGhfANAKLtBhUPnEccY61ZuhdNHrpH7Cc8Vxv0PlbM3vm/ly0jcH1oIZm7ylobrI/jQ
	c9o6yqkpic+V1dtv4owibdAOaP7hWaMYZpSSp+cRHc/RProS9rV6sFeCqSHA7KpZdA5z
	LP1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=JKD1m5kz+Yma3IUXgJ0Nwb34Ymc3TNDjm8P1mrMEk/U=;
	b=ObrdRSoQ55p7CV5dhhFh4b72NsUvoZ4x5YMv2+QAI0GFSYMITDbALeIiDV5p48iDU6
	YnIB2qTRC3EaqOioUs7UBVzYkn4d8WO25b5ypMJw/voT6qO6K4EK4iCddq9vrOXEKox4
	V8upLhSWRYwb+EmHVPj9eMeUmLlpuDeSiRVpyTIc71SLdQVWf2IBrFBb3guWLbYME+yo
	5WtadqMaV0W1ENI2t7zAraimUkFI9WK9bk+zRryF9L7F1fkWuI4xZYbKWmCcf/dNiC7s
	u7IZsDNVLcAD5l/E6z2FDn5Uzz/9nuvStpcNzY+70VlnyBT+qZ58EN4+ilAbvKN9fHIi
	3F/A==
X-Gm-Message-State: AIVw112b++ttIr0SNBqXW1gNamSi56M8UcFKnKO0sUw0KE2hBs0Lk73g
	BrN5R0qYStGVHgASi7PeWF3Ns2N7JQ==
X-Received: by 10.37.221.135 with SMTP id u129mr3900486ybg.185.1501170359237; 
	Thu, 27 Jul 2017 08:45:59 -0700 (PDT)
MIME-Version: 1.0
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-8-leif.lindholm@linaro.org>
	<20170727152936.GI25491@router-fw-old.local.net-space.pl>
	<CAEaD8JP3G-P0oEmJJTcdD=xWSvZ0goURujqTDVaNvEAjNhpDnQ@mail.gmail.com>
	<20170727154427.GL25491@router-fw-old.local.net-space.pl>
In-Reply-To: <20170727154427.GL25491@router-fw-old.local.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Jul 2017 15:45:48 +0000
Message-ID: <CAEaD8JOzuf2J6m8=q5xLU-S+ik06wjsWXY0ZTKTftv4WmH7JEA@mail.gmail.com>
Subject: Re: [PATCH 7/7] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Cc: agraf@suse.de, ard.biesheuvel@linaro.org, kraxel@redhat.com, 
	leif.lindholm@linaro.org, lersek@redhat.com
Content-Type: multipart/alternative; boundary="001a114bc9d602909b05554e7621"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::241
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
X-List-Received-Date: Thu, 27 Jul 2017 15:46:02 -0000

--001a114bc9d602909b05554e7621
Content-Type: text/plain; charset="UTF-8"

On Thu, Jul 27, 2017, 17:44 Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Jul 27, 2017 at 03:33:06PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > On Thu, Jul 27, 2017, 17:30 Daniel Kiper <dkiper@net-space.pl> wrote:
> > > On Mon, Jun 12, 2017 at 03:53:41PM +0100, Leif Lindholm wrote:
> > > > With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA
> may
> > > > not return regions with execute ability. Since modules are loaded
> onto
> > > > the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
> > > > order to permit execution on systems with this feature enabled.
> > > >
> > > > Closes: 50420
> > > >
> > > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > > ---
> > > >  grub-core/kern/efi/mm.c | 4 +++-
> > > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > > >
> > > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > > index 7b1763bc5..f27a48e68 100644
> > > > --- a/grub-core/kern/efi/mm.c
> > > > +++ b/grub-core/kern/efi/mm.c
> > > > @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> > > *memory_map,
> > > >         pages = required_pages;
> > > >       }
> > > >
> > > > -      addr = grub_efi_allocate_pages (start, pages);
> > > > +      addr = grub_efi_allocate_pages_real (start, pages,
> > > > +                                        GRUB_EFI_ALLOCATE_ADDRESS,
> > > > +                                        GRUB_EFI_LOADER_CODE);
> > >
> > > Is it really needed? Is any module exectued in place or does it contain
> > > code ready to run out of the box?
> > >
> > All the modules are loaded to heap
>
> I do not see why modules have to be loaded into memory region with
> GRUB_EFI_LOADER_CODE type.

He means grub modules not initrd or multiboot modules

> > Kernels

>  are different things and I can
> agree that they should be loaded into GRUB_EFI_LOADER_CODE.
>
> Daniel
>

--001a114bc9d602909b05554e7621
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Jul 27, 2017, 1=
7:44 Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-spa=
ce.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, Jul 27=
, 2017 at 03:33:06PM +0000, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br=
>
&gt; On Thu, Jul 27, 2017, 17:30 Daniel Kiper &lt;<a href=3D"mailto:dkiper@=
net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; wrote:<br>
&gt; &gt; On Mon, Jun 12, 2017 at 03:53:41PM +0100, Leif Lindholm wrote:<br=
>
&gt; &gt; &gt; With upcoming changes to EDK2, allocations of type EFI_LOADE=
R_DATA may<br>
&gt; &gt; &gt; not return regions with execute ability. Since modules are l=
oaded onto<br>
&gt; &gt; &gt; the heap, change the heap allocation type to GRUB_EFI_LOADER=
_CODE in<br>
&gt; &gt; &gt; order to permit execution on systems with this feature enabl=
ed.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Closes: 50420<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lind=
holm@linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt;=C2=A0 grub-core/kern/efi/mm.c | 4 +++-<br>
&gt; &gt; &gt;=C2=A0 1 file changed, 3 insertions(+), 1 deletion(-)<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm=
.c<br>
&gt; &gt; &gt; index 7b1763bc5..f27a48e68 100644<br>
&gt; &gt; &gt; --- a/grub-core/kern/efi/mm.c<br>
&gt; &gt; &gt; +++ b/grub-core/kern/efi/mm.c<br>
&gt; &gt; &gt; @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_desc=
riptor_t<br>
&gt; &gt; *memory_map,<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pages =3D required_pages;<b=
r>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; -=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages (star=
t, pages);<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages_real =
(start, pages,<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 GRUB_EFI_ALLOCATE_ADDRESS,<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 GRUB_EFI_LOADER_CODE);<br>
&gt; &gt;<br>
&gt; &gt; Is it really needed? Is any module exectued in place or does it c=
ontain<br>
&gt; &gt; code ready to run out of the box?<br>
&gt; &gt;<br>
&gt; All the modules are loaded to heap<br>
<br>
I do not see why modules have to be loaded into memory region with<br>
GRUB_EFI_LOADER_CODE type.</blockquote></div><div>He means grub modules not=
 initrd or multiboot modules</div><div class=3D"gmail_quote"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex"> </blockquote></div><div>&gt; Kernels</div><div class=3D"g=
mail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">=C2=A0are different things and I=
 can<br>
agree that they should be loaded into GRUB_EFI_LOADER_CODE.<br>
<br>
Daniel<br>
</blockquote></div>

--001a114bc9d602909b05554e7621--

