Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaTsz-0005H9-I9
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaTsx-0005GA-8v
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaTss-0005E9-0A
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:54 -0400
Received: from [199.232.76.173] (port=60246 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaTsr-0005E6-RF
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:49 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:34237)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaTsq-0005en-Ca
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:49 -0400
Received: by bwz22 with SMTP id 22so2767553bwz.42
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 05:21:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Nc4LmNpZffNB2a7LBOP8ZjdB1cZ8VC4tX8z+6YEtO0k=;
	b=Vi4wuNyT5WL34rXuxtQHMhuXnCto5eCAgIMYKcrz6ulSJLpGPqbYQE6ATNKDnYLyi+
	KTGk1yGanwRZecR4tMZCRnbgdbS5wIbRDqnV2SUiam3K9iULEtKg43VjOVcdvYk1HfBR
	A2scy4JD3UQ5vTluG/AqvP0XyY0C5yLvCSHA4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xawsfmcOIVkoBmhicbK1+4Chkrk/vpRS/92SQhkpOMh9xezwPz2Rs5kYCMTwthKE1w
	kwLueI1dfzagCLhmbkPMC2GZFbjkL2jWux8t/ERAOrgLJCyJaRRVjXjwfWB2Mos5d3dP
	drsfklnlIBjA+BMQ0j6QA0lY9jFS+B08Od26k=
MIME-Version: 1.0
Received: by 10.204.61.137 with SMTP id t9mr5911098bkh.204.1249906907161; Mon, 
	10 Aug 2009 05:21:47 -0700 (PDT)
In-Reply-To: <20090810114450.GH9344@thorin>
References: <20090810103811.GO11691@riva.ucam.org>
	<20090810114450.GH9344@thorin>
Date: Mon, 10 Aug 2009 14:21:47 +0200
Message-ID: <d7ead6de0908100521j7b749463uc11114e3c3d3ea7c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Integrate hiddenmenu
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
X-List-Received-Date: Mon, 10 Aug 2009 12:21:55 -0000

On Mon, Aug 10, 2009 at 1:44 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 10, 2009 at 11:38:11AM +0100, Colin Watson wrote:
>> I'd like to integrate http://grub.enbug.org/Hiddenmenu as a
>> grub-mkconfig option so that we can use it by default in Ubuntu. How
>> does the attached patch look? I dropped the --verbose from the wiki page
>> since I personally prefer it to be silent, although obviously this could
>> be patched in or out as desired. I also moved the timeout down to after
>> the point when the graphical terminal is initialised, to decrease the
>> period when GRUB isn't in the desired screen resolution.
>
> GRUB Legacy users would expect the verbose behaviour. =A0I tend to prefer
> making that the default. =A0Does anyone else prefer silent?
A timeout with a black screen gives a very bad impression. For a
distro it can be ok since you'll probably provide a nice splash image
but since upstream provides none I prefer it to be verbose by default
>
> If we default to verbose, we could also have an option to turn it off fro=
m
> /etc/default/grub, if that makes life easier for you.
>
> Other than this, the patch itself looks fine.
>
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


