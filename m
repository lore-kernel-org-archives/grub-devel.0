Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iQEBE-0002dX-5E
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2019 13:24:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47491)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <msalter@redhat.com>) id 1iQEBA-0002dI-Lb
 for grub-devel@gnu.org; Thu, 31 Oct 2019 13:24:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <msalter@redhat.com>) id 1iQEB7-0004gS-Hd
 for grub-devel@gnu.org; Thu, 31 Oct 2019 13:24:11 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:54292
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <msalter@redhat.com>) id 1iQEB7-0004fN-9W
 for grub-devel@gnu.org; Thu, 31 Oct 2019 13:24:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1572542647;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zk/hs8VtnuNFrcEQHJVl+7HBs8HW+c5dT+RH/xOveUQ=;
 b=B/vyEXqmyCAaN7BFuVS6PF7KACCm8tesSeTOraftA8tSa4VYAybN1x7wIo8kQr1V4qNXk2
 uVeptfchA/xwmUw/q4LpzhIhGciQvFmf3qulvZ0ZhZS9wimoOr59pbi8OrH1ORagllKygt
 C25fr5m1A17EZt+t37rkf2xSoUoEZnA=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-6-PyT57rp0P5moHZrIpiPf9Q-1; Thu, 31 Oct 2019 13:24:05 -0400
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.phx2.redhat.com
 [10.5.11.13])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id ACEFC1800D55;
 Thu, 31 Oct 2019 17:24:04 +0000 (UTC)
Received: from ovpn-124-234.rdu2.redhat.com (ovpn-124-234.rdu2.redhat.com
 [10.10.124.234])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 3C41060852;
 Thu, 31 Oct 2019 17:24:01 +0000 (UTC)
Message-ID: <33b0c93e7388970d1398e8580df4f8c4a4df2ac3.camel@redhat.com>
Subject: Re: [PATCH] arm64: make sure fdt has #address-cells and #size-cells
 properties
From: Mark Salter <msalter@redhat.com>
To: Javier Martinez Canillas <javierm@redhat.com>, The development of GNU
 GRUB <grub-devel@gnu.org>, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Thu, 31 Oct 2019 13:24:01 -0400
In-Reply-To: <8a4c2abd-cf49-53dc-3e64-49d676de7f64@redhat.com>
References: <20191031103740.5400-1-javierm@redhat.com>
 <CAEaD8JOw610Mqy3QnS=xTeE1xAoLuXxya0=qa_xUDTB18yy7TQ@mail.gmail.com>
 <8a4c2abd-cf49-53dc-3e64-49d676de7f64@redhat.com>
Organization: Red Hat, Inc
User-Agent: Evolution 3.32.4 (3.32.4-1.fc30)
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.13
X-MC-Unique: PyT57rp0P5moHZrIpiPf9Q-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 205.139.110.120
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Oct 2019 17:24:14 -0000

On Thu, 2019-10-31 at 16:59 +0100, Javier Martinez Canillas wrote:
> On 10/31/19 12:56 PM, Vladimir 'phcoder' Serbinenko wrote:
> > This patch looks incomplete. What if "chosen" is there but does not con=
tain
> > the relevant fields?
> >=20
>=20
> My understanding is that if there's a chosen node already defined in the
> Device Tree but without #address-cells and #size-cells properties, then
> is a malformed DT and is not up to GRUB to correct it.

Right. IIRC, this was the case where firmware only has ACPI tables and grub
has to create a DT with just a chosen node.

>=20
> But if GRUB is adding a child node as is the case of the chosen node, the=
n
> is up to GRUB to make sure that there are #address-cells and #size-cells
> properties also defined so the child nodes are addressed correctly.
>=20
> But maybe I'm wrong on this, so I'll let Mark comment since he authored
> the patch and knows better what's the problem that's fixing.
>=20
> > On Thu, 31 Oct 2019, 11:39 Javier Martinez Canillas, <javierm@redhat.co=
m>
> > wrote:
> >=20
> > > From: Mark Salter <msalter@redhat.com>
> > >=20
> > > Recent upstream changes to kexec-tools relies on #address-cells
> > > and #size-cells properties in the FDT. If grub2 needs to create
> > > a chosen node, it is likely because firmware did not provide one.
> > > In that case, set #address-cells and #size-cells properties to
> > > make sure they exist.
> > >=20
> > > Signed-off-by: Mark Salter <msalter@redhat.com>
> > > Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> > > ---
> > >=20
> > >  grub-core/loader/arm64/linux.c | 16 +++++++++++++++-
> > >  1 file changed, 15 insertions(+), 1 deletion(-)
> > >=20
> > > diff --git grub-core/loader/arm64/linux.c grub-core/loader/arm64/linu=
x.c
> > > index ef3e9f9444c..24d73732d89 100644
> > > --- grub-core/loader/arm64/linux.c
> > > +++ grub-core/loader/arm64/linux.c
> > > @@ -78,7 +78,21 @@ finalize_params_linux (void)
> > >=20
> > >    node =3D grub_fdt_find_subnode (fdt, 0, "chosen");
> > >    if (node < 0)
> > > -    node =3D grub_fdt_add_subnode (fdt, 0, "chosen");
> > > +    {
> > > +      /*
> > > +       * If we have to create a chosen node, Make sure we
> > > +       * have #address-cells and #size-cells properties.
> > > +       */
> > > +      retval =3D grub_fdt_set_prop32(fdt, 0, "#address-cells", 2);
> > > +      if (retval)
> > > +        goto failure;
> > > +
> > > +      retval =3D grub_fdt_set_prop32(fdt, 0, "#size-cells", 2);
> > > +      if (retval)
> > > +        goto failure;
> > > +
> > > +      node =3D grub_fdt_add_subnode (fdt, 0, "chosen");
> > > +    }
> > >=20
> > >    if (node < 1)
> > >      goto failure;
> > > --
> > > 2.21.0
> > >=20
> > >=20
> =20
> Best regards,



