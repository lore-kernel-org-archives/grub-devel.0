Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdrs7-0008NN-9C
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:35:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdrs5-0008Mu-AI
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:35:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdrs0-0008Lt-Pn
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:35:01 -0400
Received: from [199.232.76.173] (port=34606 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdrs0-0008Ll-JO
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:34:56 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:52152)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mdrs0-0002Ip-6L
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:34:56 -0400
Received: by fxm26 with SMTP id 26so3740254fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:34:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NduXoF2pcwR3XXCBJ5PGO/R8iots/U5XNj8i3tyh/bY=;
	b=udiRMsvWKIeImdg/Wk+WjqpvqvcE0YO74FaCR46cn7blHdG0JAgDwqNOpFA+NhU6zA
	xh3gLqM/y8On1fwz6YtgnVuJ+wFHJNeWifZPySK+G8LYRTT7t4Bw6gqHI7a+fqrFp6+n
	ke1Mor+jTT2XxIRkUv82P29Hqd6SNvLXQAARA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rjZO+9RnO2kz1Ix7Y2UO22AFILvy57NVcwGI2JYGjFsWwTpjPGF1fjb48GnlWqAHdF
	6RUtgL4zHf8x9gP4Io44K4BFGkjTs4jlqjnnRjQ2XrdVKXUG0+sCo4AO/VcFQWxyVt9f
	lzB+ZmJ6T0IlvmvfMeQL93XFZ3aHSVn7wVeJE=
MIME-Version: 1.0
Received: by 10.204.7.220 with SMTP id e28mr5324560bke.210.1250714094889; Wed, 
	19 Aug 2009 13:34:54 -0700 (PDT)
In-Reply-To: <20090819203336.GI3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908190451j6ea310eaj5ae0e6641b786921@mail.gmail.com>
	<200908191425.29202.michael@gorven.za.net>
	<20090819144232.GD4210@thorin>
	<20090819201645.GH3561@mammon.mene.za.net>
	<d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
	<20090819203336.GI3561@mammon.mene.za.net>
Date: Wed, 19 Aug 2009 22:34:54 +0200
Message-ID: <d7ead6de0908191334u4d99b563h3d309148481acefa@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:35:01 -0000

On Wed, Aug 19, 2009 at 10:33 PM, Michael Gorven<michael@gorven.za.net> wro=
te:
> On Wed, Aug 19, 2009 at 10:27:59PM +0200, Vladimir 'phcoder' Serbinenko
> wrote:
>>>>
>>>> Since we're going to say no anyway, there's no reason to do it later.
>>>> =A0The
>>>> longer we wait the stronger they'll be, and the more difficult for us =
to
>>>> reject their unreasonable demands.
>>>
>>> Because there are valid use cases that aren't about restricting the
>>> owner's
>>> freedom.
>>
>> Yes but the cost is too high. And few people who really need high
>> security can afford coreboot motherboard.
>
> Your coreboot solution isn't really feasible. The flashed BIOS would cont=
ain
> a checksum of the bootloader, which means that you can't change the
> bootloader once the BIOS is flashed. Since the bootloader contains a
> checksum of the kernel, you can't change the kernel either.
>
Signatures.
> -- http://michael.gorven.za.net/
> PGP Key ID 6612FE85
> S/MIME Key ID AAF09E0E
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.9 (GNU/Linux)
>
> iQIcBAEBAgAGBQJKjGGgAAoJEIOxIz1l+OmhbikP/RhE5ToVXuBjPxolIbTQVOVM
> 5SbmeCDA8Uu6H0eB4VoISxjJZ5hySObOMuDRjGua2ABfqxfxE8+yQARzbtaBq6tn
> COPWFoc8hMlcq1JptwsM16R+Qe2inM0Lp/Zew6npLVRWHv1ouQUsiRDp3QiWFVwQ
> ao+U+WfG532mDMgDlyPRamflsBxtzmg+Eb0v26OBAzh6T+k5bBAWUmbFo+iKfhp8
> pnb1j0YUxBxuOHsfQBlDytAwRzNoB4u7MP86LFwjoilo+xaCIw/7wLwq8GRfASEX
> gspgrL0vKUErxHGAYSLNkOW/DfUj82GTKO6NXEiqA7b9jMCIdNiz7CanbZQun+qK
> EICT1mB8FmWsqYjJJI+I5f1K12TQJGy/VWAejs9M/JUZA1dCPSF1q0jxtNEOluOO
> O+4+mJ8zzzt22A+p9RbANR34ix/5zG4z4T9erBqt6/+36b8FYNTth7z6S8qksW4V
> rzS76UMhSydNItFfAEgkywWI1TDrGxFcynY9vncdFiOBKFf/vIFbzJdYA1FRL5PT
> j5+0pZ8WbqokjqeLNOXYSOt/kMSRFuA1goL+io3aBMNajire55j+Ff5rKZ1PmamJ
> 8xArEgEMvoLX09FamxQ0BCcB1XPNDBzZ4sby+uTORic+h7YkKMiAkK8Rv78nOHmc
> f3Y/7dZtLqEUSEF9Eq6L
> =3DT4Gi
> -----END PGP SIGNATURE-----
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


