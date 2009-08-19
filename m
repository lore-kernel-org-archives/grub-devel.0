Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdsHJ-0002mg-2W
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 17:01:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdsHF-0002m4-Pr
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:01:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdsHA-0002lD-HS
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:01:00 -0400
Received: from [199.232.76.173] (port=44862 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdsHA-0002ke-B5
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:00:56 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:56521)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdsH9-0007WB-KX
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:00:55 -0400
Received: by fxm26 with SMTP id 26so3756872fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 14:00:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fM1XSa4BvTOEoSpfQB53flnwhedigz/zxStH7o+q2QE=;
	b=fgrUT0kJkZLiefiK5AE/pCzC9hui0D7TEmQmSte3QRzNmO+5IEnykytW96mUYBR6Ua
	cpf0HRUhf3h/5kbnaIuOOeqNqRtDzGXWOqWDb4yXR5BFin5JhR3hg0J1e777mk6YsaTQ
	l0vrJWcBbgt3VZsOXUxz2FF52LZUeKKWlf57g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=h7gcMv50Zlxx/tTblqIjkCn+4kDGHUir/UrLdKfL5XJpiOY4WTM/hXOzIqrGHFiCDu
	Nw+dadMXqFKmHJWJoCKt9cW1K9SQqcVJPiwNqoMeJC+e+A2xxsEapmGXaMzkdTixF/51
	mMCTGvO8gSjcBU7yk08EE+O9p4YVGvfiH5Hfo=
MIME-Version: 1.0
Received: by 10.204.10.6 with SMTP id n6mr5325505bkn.27.1250715654346; Wed, 19 
	Aug 2009 14:00:54 -0700 (PDT)
In-Reply-To: <4A8C674E.4020401@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr> <4A8C40CB.5020209@duboucher.eu>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
	<4A8C4F85.80102@duboucher.eu>
	<d7ead6de0908191228g7f1d30f7m474301616fe8539b@mail.gmail.com>
	<4A8C5CF7.9090408@duboucher.eu>
	<d7ead6de0908191322g2d00583el6d5087d24fe980c2@mail.gmail.com>
	<4A8C6293.7030102@duboucher.eu>
	<a5d587fb0908191342g6149980y29690c33edd6da2d@mail.gmail.com>
	<4A8C674E.4020401@duboucher.eu>
Date: Wed, 19 Aug 2009 23:00:54 +0200
Message-ID: <d7ead6de0908191400m17bc23dfn344fb657608e93eb@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 Aug 2009 21:01:02 -0000

On Wed, Aug 19, 2009 at 10:57 PM, Duboucher Thomas<thomas@duboucher.eu> wro=
te:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> Michal Suchanek a =E9crit :
>>>> Without threat model we're speaking placebo.
>>>>
>>> Stoned Bootkit?
>>
>> Coreboot can prevent that as well as TPM can.
>>
>
> Coreboot can be "stoned" as easily as your MBR since you can easily
> rewrite the MBR from the software. On MB that does not support online
> overwriting, you may require physical access (but since you already have
> to do some dirt work to replace your RO BIOS, that is not really difficul=
t).
You can remove TPM too
>
>> Any threat model which shows the advantage of TPM?
>>
>> Thanks
>>
>> Michal
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.9 (MingW32)
> Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org
>
> iEYEARECAAYFAkqMZ04ACgkQBV7eXqefhqheswCgmq2li5PD64osiSJROj9Db1iI
> ZYAAoK4bgTrOivSSjzHufIWvDlCzO/OF
> =3DSmrd
> -----END PGP SIGNATURE-----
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


