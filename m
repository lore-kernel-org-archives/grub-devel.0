Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxHg3-0005zF-Rj
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 05:58:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxHg1-0005xn-Ce
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:58:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxHfw-0005vI-Vw
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:58:48 -0400
Received: from [199.232.76.173] (port=43716 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxHfw-0005vE-CA
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:58:44 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:57366)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MxHfv-00047o-TL
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:58:44 -0400
Received: by pzk30 with SMTP id 30so4865038pzk.24
	for <grub-devel@gnu.org>; Mon, 12 Oct 2009 02:58:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=1vPVmzJR4nWefiUX8A6Av1ME95BtXHbw6PyqzWEcyC0=;
	b=MHRk6ArPiYk34fgEtVkhkArAA5LYwPsUowQ9jjUJYCzaXbH5BoiAr3zn/TZatYi5o/
	zrzAm533dTt5sdpVyhGBBxf5Xr23HmJRGKve0J15x6aggUru+zuOxIMq1+BukP2EkCE2
	0FIUea7oHwy9Qe9lkaLq0RQJayEy4UfMIE/TQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=MVuGUmU1J0IzNIovpGKvUd7gBVxdq7KMZ35Ty4d3W8ve92rJgr145FDUlKDbpIvERO
	lGdCfVTsdSMhWi2ax0BOY2Hw1acK9mm++ZfnSEEgcB8vwZQqHyiJg+QpQqsBoHnXZi4x
	P+DJrZioS9cvNxBuLtbpNTCCdVE+qTOXoScBc=
MIME-Version: 1.0
Received: by 10.140.194.7 with SMTP id r7mr422487rvf.294.1255341522138; Mon, 
	12 Oct 2009 02:58:42 -0700 (PDT)
In-Reply-To: <1255337746.3204.23.camel@fz.local>
References: <1255337746.3204.23.camel@fz.local>
Date: Mon, 12 Oct 2009 17:58:42 +0800
Message-ID: <ca0f59980910120258x50007a88g8ae9623a94111c37@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Mon, 12 Oct 2009 09:58:49 -0000

On Mon, Oct 12, 2009 at 4:55 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> David are you still there?
> And also anyone who has access to a powerpc machine (and experience)?
>
> In Debian we the problem that the `__ashldi3' and `__bswapsi2' symbols
> can't be found in the grub-ieee1275 build on powerpc and also sparc.
>
> Jordi already noticed this with the 1.96+20090721-4 IIRC and now other
> people noticed this with 1.97~beta3
> AFAICS there wasn't anything relevant changed on our side, so seems to
> be a gcc issue.
>
> `__ashldi3' is listed in include/grub/powerpc/libgcc.h and `__bswapsi2'
> in the sparc64 header.
> But something has now changed that this isn't enough anymore, at least
> in Debian.
>
> We used gcc 4.3.3 at the time Jordi noticed this and now switched to
> gcc-4.4.1.
>
> And David we still have this sparc bug open, which I forwared to
> grub-devel:
> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=538030

Hi,

Try my branch, it includes the libgcc functions in grub instead of
rely on external library. It builds and run properly for
powerpc-ieee1275 last time I check.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


