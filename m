Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mab3T-0003HH-Fg
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 16:01:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mab3R-0003GM-Md
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:01:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mab3N-0003Dx-5S
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:01:13 -0400
Received: from [199.232.76.173] (port=50247 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mab3M-0003Dr-RY
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:01:08 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:63613)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mab3M-0001pq-3i
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:01:08 -0400
Received: by fxm1 with SMTP id 1so2527563fxm.31
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 13:01:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=MU+iBAGUWiBGOUno9Yw1sIOSbW4coXgpFRaod7l3Ass=;
	b=xkBMpiZrzedmArELbHrcdX0s9aRJlGAHeHF07+eFVa6WloYjx7gZwNBaB+dYOAMEcP
	/VbVRkWBL3qa24p2UFTUV2Kx4kJBAWlscD6EGtM2OPxFmvp7HPPZ59WIqUx0vMCV4tab
	tLLLEF0bmCZJYYIumM9IH7coGTNP7cd8Xc1HA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=HBGqhV83EzxURkPSy9Y0N8yLgvnaLwEl1d07M3j0k6e1JWwjU6t2i404D4Jpjnq1Dv
	hD5E2LXJigJukNIcX62PLCSDjI7yRgKeBDTmiL5aG9ZNGisHHFq3K1YhaBiROu7haMH3
	ggEqRKMOpOMfKAZWNjmKl8oa/Q2PfP9lAtNnw=
MIME-Version: 1.0
Received: by 10.204.120.70 with SMTP id c6mr1124019bkr.11.1249934467034; Mon, 
	10 Aug 2009 13:01:07 -0700 (PDT)
In-Reply-To: <20090810161841.GB11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
	<d7ead6de0908100505w2e3f38b9o151db8fbc0c5870d@mail.gmail.com>
	<20090810152725.GC11134@thorin> <20090810161841.GB11691@riva.ucam.org>
Date: Mon, 10 Aug 2009 22:01:06 +0200
Message-ID: <d7ead6de0908101301y67a36190r9f826f6abfe6d40f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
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
X-List-Received-Date: Mon, 10 Aug 2009 20:01:13 -0000

>
> Hmm. You seem to be right, on investigation (I'd missed the fact that
> the 32-bit boot protocol skips a whole bunch of initialisation code),
> but in that case I'm thoroughly confused about why setting it made any
> difference at all in my tests. Back to the drawing board, I guess.
>
> (It's not actually quite true that vid_mode isn't used *at all* with the
> 32-bit boot protocol; it's still saved for use with ACPI sleep.)
>
>> Does 0x0F04 really do something when used in combination with Linux' ves=
afb?
>
> It seems to be 16-bit boot protocol only. I withdraw this patch for the
> time being as I'm obviously confused.
If these numbers are still needed it needs to be uniform between
gfxpayload=3D1024x768 or gfxpayload=3Dkeep + gfxmode=3D1024x768. Derive the
number from video mode information if you really need it
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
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


