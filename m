Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAhXr-0008DB-PZ
	for mharc-grub-devel@gnu.org; Sun, 31 May 2009 05:41:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAhXn-0008Ax-JA
	for grub-devel@gnu.org; Sun, 31 May 2009 05:41:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAhXk-00087P-0E
	for grub-devel@gnu.org; Sun, 31 May 2009 05:41:31 -0400
Received: from [199.232.76.173] (port=34719 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAhXj-00086t-Eq
	for grub-devel@gnu.org; Sun, 31 May 2009 05:41:27 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:36788)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAhXj-0008PF-2g
	for grub-devel@gnu.org; Sun, 31 May 2009 05:41:27 -0400
Received: by fxm17 with SMTP id 17so7752016fxm.42
	for <grub-devel@gnu.org>; Sun, 31 May 2009 02:41:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=alE3QoCjOU8VafBCnZNjCJK0721Zg5IjVKU+4NCfWZI=;
	b=vaYoo0OJaj2V9/SbO86sJ+Wt/p2BIRLnRjPlb6weGeXHajlG4BbAq8e8XB+ikZEzol
	g6ghCymjIFcr+kQ/6sbWlM7xyRIFyivsovWaBl68NBpG18G9p5f6zftRgwTSrJqXiOgP
	AqdchT566ZambVXzqswRFv6HWABH32LGBk96E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=joke2pa9bzWwTP3qHofzEbBZKjvPM7ESwmPWLap/4STkZx94brlh+Dz0ixYvUMuXhO
	efP80h5/QCY8bX/VIdB7b6/202RzcqaBHg0VVV9+1OefL/9UlXUNGNKqHa7SDXvYdHTO
	0619RPi33ZxSi66L4Z2ncKXKjRU4E2f58oq44=
MIME-Version: 1.0
Received: by 10.204.116.69 with SMTP id l5mr4404229bkq.102.1243762886151; Sun, 
	31 May 2009 02:41:26 -0700 (PDT)
In-Reply-To: <20090208134953.00aef328@gibibit.com>
References: <20090208134953.00aef328@gibibit.com>
Date: Sun, 31 May 2009 11:41:26 +0200
Message-ID: <d7ead6de0905310241q718f3b81p464c57e24568dc3d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Colin D Bennett <colin@gibibit.com>
Subject: Re: [PATCH] Faster text rendering by optimizing font glyph lookup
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
X-List-Received-Date: Sun, 31 May 2009 09:41:31 -0000

On Sun, Feb 8, 2009 at 11:49 PM, Colin D Bennett <colin@gibibit.com> wrote:
> This patch greatly=97*tremendously*, even, if higher-numbered Unicode
> characters are used=97speeds up retrieving a glyph for a particular
> Unicode character. =A0This makes text rendering in general much faster.
>
> My text benchmark shows the new text rendering speed is somewhere from
> 2.6x to 31x of the previous speed. =A0Basically, PFF2 font files are now
> required to have the character index ordered in ascending order of code
> point.
>
> Fonts created by 'grub-mkfont' already satisfy this requirement. =A0Fonts
> created by my old Java 'fonttool' do not, and cannot be used any longer.
>
> The font loader verifies that fonts fulfill the character ordering
> requirement, refusing to load invalid fonts, but the primary change is
> in the 'find_glyph()' function, which now uses a binary search rather
> than a linear search to find the glyph.
There were no oppositions to this patch and it still applies cleanly
(except Changelog). If it's ok with you I'll commit this patch
>
> Regards,
> Colin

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


