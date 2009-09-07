Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkiL3-0003oQ-OH
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 13:49:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkiL1-0003nD-CV
	for grub-devel@gnu.org; Mon, 07 Sep 2009 13:49:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkiKw-0003ka-LF
	for grub-devel@gnu.org; Mon, 07 Sep 2009 13:49:10 -0400
Received: from [199.232.76.173] (port=51926 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkiKw-0003kO-DA
	for grub-devel@gnu.org; Mon, 07 Sep 2009 13:49:06 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:43481)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MkiKv-0004X3-Tj
	for grub-devel@gnu.org; Mon, 07 Sep 2009 13:49:06 -0400
Received: by bwz20 with SMTP id 20so80424bwz.42
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 10:49:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=kfgFVoKh81OfQMrxSoT+nTydma71/2xxQIUY44Xfzvs=;
	b=UKR7XnM5DdPyQ20SDhy9fw4dMXxJXvbTKbtVx8NOtjrh7cmmtiIkbAKua/6GdJFA+u
	5YQxzt+3kT6behUI7Xikot87nvilwiWo9zzgmdyAascQio3b9in3iTeZ/NV6dO7fpBKC
	UmGksu1DeMqYM3BEUlE7thQhJQ5CAZYyPFFRY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=akSvwXJ30DcUe9Zrx/DOJAoiAi7WObZc/YREEiKqtNHJ+eudO2raDdRfIo4Xxq7oSE
	4H3ZU++cYtvFJP8cLh8ZuZ5j+GoB+aXwrsyIkEsDNLPHVWowCoMrn+K1tzWWLEtwHYRk
	THqwVW/a8eUtG4nfdv4p5BmJ/x+zfj3GCwOgc=
MIME-Version: 1.0
Received: by 10.204.34.208 with SMTP id m16mr12322950bkd.47.1252345743516; 
	Mon, 07 Sep 2009 10:49:03 -0700 (PDT)
In-Reply-To: <20090907093030.GL13423@riva.ucam.org>
References: <20090907093030.GL13423@riva.ucam.org>
Date: Mon, 7 Sep 2009 19:49:03 +0200
Message-ID: <d7ead6de0909071049pb769bedva31e3a38219f07ae@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	debian-boot@lists.debian.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Mon, 07 Sep 2009 17:49:11 -0000

On Mon, Sep 7, 2009 at 11:30 AM, Colin Watson<cjwatson@ubuntu.com> wrote:
> os-prober mounts filesystems using Linux's filesystem drivers. This of
> course means that we have to go to special lengths to avoid replaying
> journals (we don't yet, but we should), we have to load huge piles of
> filesystem modules, etc.
>
> Today's crazy idea was to implement a FUSE wrapper for grub-fstest,
> thereby providing a read-only filesystem mount using GRUB's filesystem
> drivers. There would be lots of things you probably wouldn't be able to
> do this way, but it would be enough to support os-prober (which could of
> course only use this optionally, but even so).
>
> I can't decide whether or not this is a terrible idea, so I'm sending
> mail in case somebody thinks it's a good idea and wants to run with it.
> :-)
>
Actually I had this idea before but haven't had any time to implement
or think more about it. This would be useful for massive multi-OS
environment since fuse is available on many platforms but many of FS
drivers aren't. Implementing fuse wrapper for grub fs drivers is
useful. However I'm not sure if it should go to main repository - this
project isn't really about booting. I think that it's useful but
should be a separate "spin-off" project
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


