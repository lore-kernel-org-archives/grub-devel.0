Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jOp3v-0003Pe-CV
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2020 16:55:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40347)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jOp3s-0003O1-Hq
 for grub-devel@gnu.org; Wed, 15 Apr 2020 16:55:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jOp3r-0003f8-Hp
 for grub-devel@gnu.org; Wed, 15 Apr 2020 16:55:08 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:44115)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jOp3r-0003eh-9L
 for grub-devel@gnu.org; Wed, 15 Apr 2020 16:55:07 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 472B6B32;
 Wed, 15 Apr 2020 16:55:06 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Wed, 15 Apr 2020 16:55:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=tZEPz8PtdTvGb+5Li5Q/hs4GhcY
 OJ5Ci6eEDGGd1VZ4=; b=b9lGXuf+emqC2gZaTvP7koUewi7OvEu/ZzKK4mM410O
 7LgIMF6qkJkCtH3VOysBTui5hIyyCklBa9e8C4JKnFsNltiYcLjAzXwbEYAuMB3K
 rzWfMZaop8T1nKAdxDKDzOr38wCDw0cRJUj8L3W/xG2QPzHw2T3rGx3urMjae7JD
 3TySP6BEbLEV18Qwcs+an1TErWxvwt5teWUslZpLMdwRlnjYMuvTxPvwSvt6m+6u
 orEkI9AHxILwiTKvpK5KfLWIdM2ijVwLNWMgkvRhkLFYs/CteL5VUb+Sw6QZVLj+
 T+GGxskvhR07V6smWKhJLFHu0Nd+ddEJcP51dn782Eg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=tZEPz8
 PtdTvGb+5Li5Q/hs4GhcYOJ5Ci6eEDGGd1VZ4=; b=Y4IQp5skPUeuRzh4b0XScy
 fdEYCwLepTwrEJsre2RtoR979CBzclGAIFFOuE5Ddoo9tZC4O/88lT/UUbw+ekEW
 6E9iHh3YcyEbn/zrTXXcuiEVItaHO83ozyFmZzTIQOJ1K306AWIVoznf/5YcCb9n
 K/7LXhF+QikFxmkm2nk4xLkAaNMS3d5QIffH60bGR5p2dnpaIQewiY4WQm+QFcdn
 VhZ4FjbMV/CbT/waPJYIvHom/f3NOk504VKBZLLW4p/16huKdkcDWFi6HvCK/uJ9
 nQbYqbmZtj6+eLMSvOYcgWRifhJVOSvH+mCExdUNjlXAsnla87tGaliq/nEFr1/A
 ==
X-ME-Sender: <xms:qXSXXmxz3qclOX5CLU1rJmeS2ilp7UMBCNZVIRfiDIxfJQPqfSTRcA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeefgddugeehucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrdduke
 efrdduieehrdeltdenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:qXSXXsgC8Vb_HXJNiu7V2IB86H_-6hxWb2wv6V-QTzuYjzW_ViThdw>
 <xmx:qXSXXsZFajRqnunUG8GmQubMd_VyAOnwrRcP3nQbAVS-rCz-Dmfzdg>
 <xmx:qXSXXnv2nWyhRrWWTOPyoINRG4rxrtVO-RcZMBewoWZZ85cwiheUVA>
 <xmx:qXSXXhhxyuCPE9yJc0xMjAeyrFmXEEEf2ztItzDhEV_xdEj2kUqYrA>
Received: from vm-mail.pks.im (x4db7a55a.dyn.telefonica.de [77.183.165.90])
 by mail.messagingengine.com (Postfix) with ESMTPA id DC120328005E;
 Wed, 15 Apr 2020 16:55:04 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 6c78619f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 15 Apr 2020 20:55:04 +0000 (UTC)
Date: Wed, 15 Apr 2020 22:55:51 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] json: Update jsmn library to get rid of casts
Message-ID: <20200415205551.GB4561@xps.pks.im>
References: <cover.1586274919.git.ps@pks.im>
 <b596084d45eec8d5b636b551362adb37c09536cd.1586274919.git.ps@pks.im>
 <20200414181901.l3pvqrrnnzmbcqks@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="7iMSBzlTiPOCCT2k"
Content-Disposition: inline
In-Reply-To: <20200414181901.l3pvqrrnnzmbcqks@tomti.i.net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.24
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
X-List-Received-Date: Wed, 15 Apr 2020 20:55:09 -0000


--7iMSBzlTiPOCCT2k
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Apr 14, 2020 at 08:19:01PM +0200, Daniel Kiper wrote:
> On Tue, Apr 07, 2020 at 06:02:29PM +0200, Patrick Steinhardt wrote:
> > @@ -80,7 +80,7 @@ typedef struct {
> >   * JSON parser. Contains an array of token blocks available. Also stor=
es
> >   * the string being parsed now and current position in that string.
> >   */
> > -typedef struct {
> > +typedef struct jsmn_parser {
>=20
> Commit message says about jsmntok only. Here you add jsmn_parser too.
> If it is needed then it should go into separate patch.

Note that this is pulled in by the upgrade to the newer jsmn library,
bringing in not only the changes I want to make sure of.

> >    unsigned int pos;     /* offset in the JSON string */
> >    unsigned int toknext; /* next token to allocate */
> >    int toksuper;         /* superior token node, e.g. parent object or =
array */
> > @@ -154,6 +154,9 @@ static int jsmn_parse_primitive(jsmn_parser *parser=
, const char *js,
> >      case ']':
> >      case '}':
> >        goto found;
> > +    default:
> > +                   /* to quiet a warning from gcc*/
> > +      break;
>=20
> It seems to me that this belongs to separate patch.

See above. This is brought in by the update to 053d3cd. I could split
this up into two parts, though. First the update of "jsmn.h", followed
by our own changes in our wrapper. That would probably clear things up?

Patrick

--7iMSBzlTiPOCCT2k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6XdNYACgkQVbJhu7ck
PpTYKRAAhkSsp7M+u0CMnxXLIKswNxntxuK4Tr0BLcgXLS0yys9cUcHldrKt7mSX
xUy/Bq36UxBqPuU832QBXKIAjpbPj+E+Yof8u4q7xO45zAzmZ95TNMFwPRvIGoyx
tLEPomaIjtslmx9bLd9B7hcoiWXKqxMmW/wTRNZ2uAr0Y0GGhr/8OHakOHtOkhkY
YGHdV783TNotJDo+jgWcct6zi+5LcvJEfxCX1MteV0WBEB9xwoITTOO+VS66Ch2p
1l4801TQUQfeuJ2rwucmbvMhPiPxdVbFclh9lIVK5mHaNX2pufbZrguLb0a+KOQW
6p0ejaN8K17JlwCrmg1laAfoPIdsJXqzc4IKZlpYjolWlDOgU0uL+feXtwqossdj
TPta3GmAFsP/aJvLC9GBidGOjsgmuS4nk3MiPeVsrdkPArogJ+JfymWD6UAD2CAy
2wVizGzyTELIFSmNnuLa67sNgDVVqPpSd3aGtbRbAfS+kuNKSY8CiIVMuGWlHGK8
e7eQrTV4H9HEFdExxOGK3omvlagdGHqWW4dCrYPTkQVemwxVHz5fCGeO9qje/UOn
3bRjdWRgEKMkIgJDUEgQRTy+VkShuVS7LBp9PIw9cBcLZouSmlQZXiJEaUaFW5ji
rvBQ9m8j04C3RhagYT24l//n5eaKfw9EQL6xlM09X76sHwQCU5s=
=I5z2
-----END PGP SIGNATURE-----

--7iMSBzlTiPOCCT2k--

