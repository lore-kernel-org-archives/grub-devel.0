Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVu7a-0003Ae-8U
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:22:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVu7X-00039i-QG
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:22:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVu7S-00037H-Oh
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:22:02 -0400
Received: from [199.232.76.173] (port=50087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVu7S-000378-9W
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:21:58 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:45099)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVu7R-00009C-MS
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:21:57 -0400
Received: by fxm17 with SMTP id 17so424348fxm.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 14:21:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=XIHRev8+myRVl2zVzW6MJp532AOHyJEGzRNOw8mdCaE=;
	b=O8AWwewkr2rhfj2pMD8UJwh8LLQQsJ2vftgqQMX+vGazrea3vsm9xJLZiQ5ylvq5PL
	opTEazXHdYgQkl5QKkwPZpFpxduRwLQx8wUX9FZf+OsmfBcwN7bvvdNzjZbk7x05NJOg
	ZOR3qfuEnZUhWfGPqUy6WACKAwyVrm2Rvhz+Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Dynye1DpQstr23HYZBYN7EU/Xqw4lFuZuvqDOU92hFEPknYRAeiRKZgOM1n++m6wom
	menHYIiitRA9aIHMOTB3aVulPyu0jWbg6ArubOiEz6HxACH9+yAUMqGqM4pjBJFddxu9
	UAdPqdTUMTlVqZexVcxaYtIRmKP9fsoNa6bRo=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr4797582bkh.39.1248816116484; Tue, 
	28 Jul 2009 14:21:56 -0700 (PDT)
In-Reply-To: <20090728175052.GD32726@thorin>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230250h13df5d6du29ce32ef0e187123@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090728175052.GD32726@thorin>
Date: Tue, 28 Jul 2009 23:21:56 +0200
Message-ID: <d7ead6de0907281421v1d9188a9mc08a12aacabc7622@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Jul 2009 21:22:04 -0000

On Tue, Jul 28, 2009 at 7:50 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Jul 27, 2009 at 12:06:17AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Removed parts which are purely moving code around (of course it will
>> be restored on commit).
>
> This is not a full review of the patch, just a quick overview. =A0But I h=
ave
> a few comments:
>
> =A0- The "fb" naming is confusing. =A0"framebuffer" refers to a Linux API
> =A0 =A0exported to userland on GNU/Linux, but it seems to be used for
> =A0 =A0referring to the backend. =A0I think it's better if we call it jus=
t
> =A0 =A0that ("backend"). =A0Or maybe "driver" but that doesn't apply well=
 to
> =A0 =A0vbe.
backend and driver aren't good names because it's neither a complete
backend nor a driver. It's more like a functions library which can be
used by drivers. Prefix video_fb was chosen deliberately to avoid
names to become too long. I don't think that video_fb is of any more
problem than video_vbe since FB is a widely used abbreviation when
speaking about graphics.
>
> =A0- Some copyright years need updating (I noticed video_fb.h, but please
> =A0 =A0review the other files as well).
>
Thanks
> =A0- It'd help if the patch could actually be split in standalone parts
> =A0 =A0that can be committed separately. =A0Maybe this is not possible, b=
ut
> =A0 =A0at least for some parts of it, it probably is.
>
Some parts yes but the main part of patch is dispatching functions
from vbe.c and splitting it may cause intermediary states to be easily
broken.
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


