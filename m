Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCEM0-0003oU-3j
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 08:18:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCELy-0003lY-8V
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:18:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCELw-0003k0-Un
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:18:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCELw-0003jg-MP
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:18:48 -0500
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JCELw-0006KX-Fq
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:18:48 -0500
Received: by py-out-1112.google.com with SMTP id u52so10673904pyb.1
	for <grub-devel@gnu.org>; Tue, 08 Jan 2008 05:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=s31yYtBP50cqXUu5Vf86fjOZFy8wT4LDgAORqkUCIAE=;
	b=wUmt5kdVJqvzHmGILSwViIG+VOcTVc7sFBEYMvX0etvAHJ33Xi3DeoEdaavH23wZfW5Eo4Z8Spso5QnD32BEHaQZ7TRwFuBMelrl6vYhfNUHlCz6n8ZYkjTx2RTBGnfOCzhZhZRsP8wUMf4ERp9Q4taptLWGaglwRuvJTdoXTCQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=NselpUkYthd1Eg+44DJIvt3jxL0a/p93I3lSkWrigsbiLZzdUCCMYLfPzZt2m1ues+c42HElHugD7iyNpwhuxl8NpGkn7TQMPOm9IsZmdBL+ifdf2vT74Tk6nhjpDWBtj7YFpgsWstt2/nHymF3eCAUGRLxwrVKC6pOi8idbOvw=
Received: by 10.35.106.1 with SMTP id i1mr4204399pym.62.1199798327392;
	Tue, 08 Jan 2008 05:18:47 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Tue, 8 Jan 2008 05:18:47 -0800 (PST)
Message-ID: <ca0f59980801080518r4836d7fahee1d610726a323a4@mail.gmail.com>
Date: Tue, 8 Jan 2008 21:18:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080108131433.GB12216@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<20080108131433.GB12216@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 13:18:50 -0000

On Jan 8, 2008 9:14 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> On Tue, Jan 08, 2008 at 09:06:41PM +0800, Bean wrote:
> > On Jan 8, 2008 9:00 PM, Martin Braure de Calignon <braurede@free.fr> wrote:
> > >
> > > On mar, 2008-01-08 at 13:13 +0100, Robert Millan wrote:
> > > > Ok, so you have fonts.  What are the color settings?  (run "set" and check
> > > > for menu_color_* variables)
> > > set gives the following output :
> > > ?=1
> >
> > Here is the problem ! Some command return error code, then the script
> > is not parsed correctly. this problem can be fixed by my parser patch.
>
> Ugh.. I forgot about that one.  Will you check it in soon?

should i wait for macro to check it first ?

-- 
Bean


