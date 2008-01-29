Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJmpO-00073H-Em
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 04:32:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJmpN-00072f-E9
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:32:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJmpI-0006ye-7r
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:32:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJmpH-0006yO-Q9
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:32:19 -0500
Received: from rv-out-0910.google.com ([209.85.198.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJmpH-0008Lv-3A
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:32:19 -0500
Received: by rv-out-0910.google.com with SMTP id c27so3021217rvf.6
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 01:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=MCnl6hnkbfMaEIisfE8nmaynrtKCNlL3tH6lyZWPdOE=;
	b=VPbS1+xdqKyIeiCaYQLA0fzLZts/qwo/ZiOgk7+nhRo7NRTKb/qm/o1+B4VLFa9+uC+LywUOseGtOdVNCo8LEzVUNM3an4SFe2Z0W2aG31CYUb55OXZocySulej7dY268/8pVFfrGcSU1btktAjVercpIzlEFGfup/REaljj1Dw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CsqRsxsho57sNYUKdJHQFCUPZCwpEA2SueXVNhU13JAeaeyFgSrpe92XgP+o1qyXB9L2RVUnfF60oqqvL8SrANvb3XZkXO2qGZpkNNp9ZVXJ1nWeoc0zoLkiL6xzXHJAbzgu0qZuOkyQ4Zt1A0oSlUHiZ87kNNJ920uLxNLHuBI=
Received: by 10.140.147.18 with SMTP id u18mr4227486rvd.202.1201599135722;
	Tue, 29 Jan 2008 01:32:15 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Tue, 29 Jan 2008 01:32:15 -0800 (PST)
Message-ID: <ca0f59980801290132s7514c9fexdb8fa812cc95124f@mail.gmail.com>
Date: Tue, 29 Jan 2008 17:32:15 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080129091932.GH30048@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <5cc84b460801281910v5fb8ac79pda9491c57b5cc585@mail.gmail.com>
	<87fxwhc9uv.fsf@xs4all.nl> <20080129085932.GB30048@thorin>
	<87fxwhatda.fsf@xs4all.nl> <20080129091932.GH30048@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: eltorito support ..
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
X-List-Received-Date: Tue, 29 Jan 2008 09:32:25 -0000

On Jan 29, 2008 5:19 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Jan 29, 2008 at 10:11:45AM +0100, Marco Gerards wrote:
> > Robert Millan <rmh@aybabtu.com> writes:
> >
> > > On Tue, Jan 29, 2008 at 09:30:16AM +0100, Marco Gerards wrote:
> > >> Kalamatee <kalamatee@gmail.com> writes:
> > >>
> > >> Hi,
> > >>
> > >> > I read in previous mails that eltorito support would be getting worked on
> > >> > for the summer of code projects, and that it should be getting merged into
> > >> > the grub2 codebase at somepoint.
> > >> >
> > >> > Im just wondering what is the current situation with this? Is there any
> > >> > timeline when it will be completed?
> > >>
> > >> Actually, I have no idea...  Alex Roman worked on this.  Perhaps you
> > >> can contact him?  The code is on the GSoC projects page.  Robert tried
> > >> to get it to work, but IIRC there were problems.
> > >
> > > I think using the ata driver would be a better approach.  When our driver
> > > doesn't "taint" bios-based CD access, we could merge the eltorito loader from
> > > GSoC codebase, without having to solve the problems in biosdisk CD access.
> >
> > I prefer both.  Not all CDROM drives are ATA drives.
>
> But we are likely to get USB support this summer :-)
>
> Besides, unlike floppy or disk boot, code size is not that much of an issue
> for cdrom boot.

i think biosdisk support for cd access shouldn't be too difficult,
there is similar code in grub legacy.

-- 
Bean


