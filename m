Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZnKC-00041b-7m
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 10:55:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZnKA-00040U-2q
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:55:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZnK5-0003s5-EP
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:55:09 -0400
Received: from [199.232.76.173] (port=51513 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZnK5-0003rj-5p
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:55:05 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:60432)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MZnK3-0006tm-Vc
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:55:04 -0400
Received: by fxm1 with SMTP id 1so1589273fxm.31
	for <grub-devel@gnu.org>; Sat, 08 Aug 2009 07:55:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=O7e+8qtpUkugQR+TZTcz6ttfTlx7FqphQ2hPj26qYnk=;
	b=vRVku4DJw19JOpC1I7Q6y2jP+L5k52XoIj8f1wtHQ6XWbyX50/wanP5XAA3C+QXfP9
	g6tnkcINBgWnxePxDnPxGg+gojWIzwu0z2RNiw12AZVhTOcHTfRkSbic3bwlSjRTAVhp
	7OoWUO9Ob8AmohNFe+DZSq17Ez0uNbR0ctkOM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZRiDxev2jlFlDbekOC6zUw+1omBjEDG+gdER5v0d9hdBQpL+zdqjf0JdF5/FiwNUfm
	pLNDh530buLG1rC4X+f8XfI/nbUuGepGmC9gqwMoKWrorJerIeSp3OjocoYVHDUmbd8G
	qgUD3oaRCCuoPn40U/cQ0LWq5Lgb0Rpp1LNQs=
MIME-Version: 1.0
Received: by 10.204.51.65 with SMTP id c1mr4243396bkg.59.1249743302911; Sat, 
	08 Aug 2009 07:55:02 -0700 (PDT)
In-Reply-To: <0EAFAFCD-18DB-46F1-905D-30AF8B743D13@zetam.org>
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
	<0EAFAFCD-18DB-46F1-905D-30AF8B743D13@zetam.org>
Date: Sat, 8 Aug 2009 16:55:02 +0200
Message-ID: <d7ead6de0908080755g703eedb5s757f3431540e5c22@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] RFT: Rename local labels with a macro from 
	boot/i386/pc/boot.S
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
X-List-Received-Date: Sat, 08 Aug 2009 14:55:10 -0000

On Sat, Aug 8, 2009 at 4:48 PM, Yves Blusseau<blusseau@zetam.org> wrote:
> Here a patch to be apply after the 2 pavel's patch (Eliminate Apple speci=
fic
> code and Remove ABS macro). This patch create a new macro LOCAL to define
> local labels and rename all labels starting with "L_" with the new macro.
>
Nice. I will submit later the patch to eliminate a lot of APPLE_CC
using LOCAL() macro. Could you test it on cygwin, linux and FreeBSD
and confirm that three patches together don't break anything?
> I have compil boot.img under OSX and boot with the new generated file
> without a problem.
>
> Yves Blusseau
>
> ChangeLog:
>
> =A0 * include/grub/symbol.h: add the LOCAL macro.
> =A0 * boot/i386/pc/boot.S: Rename all local labels starting with "L_"
> =A0 with the new macro: LOCAL.
> ---
>
> boot/i386/pc/boot.S =A0 | =A0 66
> +++++++++++++++++++++++++------------------------
> include/grub/symbol.h | =A0 =A02 +
> 2 files changed, 36 insertions(+), 32 deletions(-)
>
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


