Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtTRp-0004f7-3U
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 18:48:57 -0400
Received: from [140.186.70.92] (port=51242 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtTRm-0004eo-8T
	for grub-devel@gnu.org; Wed, 08 Sep 2010 18:48:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1OtTRk-0001YJ-Tw
	for grub-devel@gnu.org; Wed, 08 Sep 2010 18:48:54 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:63281)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1OtTRk-0001Y9-QT
	for grub-devel@gnu.org; Wed, 08 Sep 2010 18:48:52 -0400
Received: by gxk9 with SMTP id 9so459999gxk.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 15:48:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=2o2dNFRKtICEJKqe3kx8iD36vByW9i6ZJNS39kDUIQo=;
	b=OKM+IAuYRpW0672mbr3p2DwfS1m6kHeFVY2wlYQ9AVYiKJUIBIOzsX+R2pyxOxnlcE
	LdkjJMhTC0JMnZ75mWrIHgwGs+WGYAoJKLuaUT4tPsmZyO0svjxlmenykIxjM35GdCnR
	tsgm3ca4ZsYdSpMjrqqKn8sdSkPvmH7AkaFMA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=ZuUepUiYEd0QajA7Ua6ggNEJUoVmuYaDmSipLFpYmT9Q1Ui9HSQyQSn2rUQsPflNOX
	OAKvl0DU9DpWZdNa3bueHmGlAtLahf04Buy0Lednww217Aaeqtv5UtsFuFqDd86FppKF
	b028bmYMIIxnE5RM6BZvIhiuZf6XbooyCFAMc=
Received: by 10.101.170.3 with SMTP id x3mr640665ano.142.1283986131612;
	Wed, 08 Sep 2010 15:48:51 -0700 (PDT)
Received: from localhost ([187.47.157.20])
	by mx.google.com with ESMTPS id q7sm674875anf.6.2010.09.08.15.48.47
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 08 Sep 2010 15:48:51 -0700 (PDT)
Date: Wed, 8 Sep 2010 19:48:58 -0300
From: Teresa e Junior <teresaejunior@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20100908194858.5d281700@gmail.com>
In-Reply-To: <4C87AB87.2070508@googlemail.com>
References: <20100907234220.54cf8040@gmail.com>
	<4C87AB87.2070508@googlemail.com>
X-Mailer: Claws Mail 3.7.6 (GTK+ 2.20.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Sep 2010 22:48:55 -0000

On Wed, 08 Sep 2010 17:28:07 +0200
Andreas Born <futur.andy@googlemail.com> wrote:

> Hi,
> 
> we're building our LiveCD with Grub2. You can have a look at the
> config files we use/generate here: 
> http://salix.svn.sourceforge.net/viewvc/salix/salix-live/trunk/livegrub2/
> The other live stuff in general is here: 
> http://salix.svn.sourceforge.net/viewvc/salix/salix-live/trunk/
> For the buildscript look here (scroll towards the end for the grub2 
> related stuff): 
> http://salix.svn.sourceforge.net/viewvc/salix/salix-live/trunk/build-salixlive.sh?revision=1638
> 
> There are some issues though:
>   - Black border displayed around the initial splash screen (maybe
> fixed in trunk, haven't read so on the maillist)
>   - Starting Grub2 fails on my pretty new desktop (the only such
> report as far as I'm concerned)
>   - Graphics are pretty slow
> 
> Andreas
> 
> Am 08.09.2010 04:42, schrieb Teresa e Junior:
> > Hello, GRUB developers!
> >
> > I'm fighting to replace isolinux with GRUB2 in the Live System I'm
> > about to release. I already got the CD to boot with GRUB2,
> > generating the ISO with grub-mkrescue. I think there must be some
> > smarter way to do this, but I can't find out.
> >
> > But due to some features I need (not the eyecandy), I noticed the CD
> > only boots without gfx support (which is the most important for me).
> >
> > I already tried using --modules="linux ext2 fshelp ls boot pc
> > coreui vbe png jpeg gettext gfxmode" without any success. Tried
> > some burg-mkisofs and xorriso commands, but I believe I miss
> > something. Typing `configfile /grub.cfg' won't help either.
> >
> > Your help will be very appreciated, for we've been struggling for
> > not a few hours!
> >
> > Teresa e Junior
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >    
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

Thank you, very helpful!

