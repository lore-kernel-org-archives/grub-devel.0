Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JM0l9-0008Ui-5J
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 07:49:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JM0l7-0008UO-Am
	for grub-devel@gnu.org; Mon, 04 Feb 2008 07:49:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JM0l5-0008U0-P8
	for grub-devel@gnu.org; Mon, 04 Feb 2008 07:49:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JM0l5-0008Tx-Iy
	for grub-devel@gnu.org; Mon, 04 Feb 2008 07:49:11 -0500
Received: from wa-out-1112.google.com ([209.85.146.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tsahmarco@gmail.com>) id 1JM0l5-0002Ob-9p
	for grub-devel@gnu.org; Mon, 04 Feb 2008 07:49:11 -0500
Received: by wa-out-1112.google.com with SMTP id k34so2301065wah.10
	for <grub-devel@gnu.org>; Mon, 04 Feb 2008 04:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=q1AkFuGovBngj3jm53h3EJi1C2PqjLXUs76Qrkbx0sg=;
	b=vBI9zlW6P58tei/W8UXOLEStniEU3sQ3IlZ1QVDULvf+P4XfOHVJJlDF8TMdfTknhbdSyiSAIWyDiaLivSv/98TjTLn9rrBxNgUcIu4ucpvwpql1xJG36mthYUwqSQaDOHUlLCQVf+wvy6JWCpG8hif+wXWOkpL0pgdd0xpZWms=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=wCMhxqKZlBqbHRSlVx6ApSgbs2VoarG9ocEzpPZowPeffqZkiVLxFlqXYoOQWE7VXSJaos7o859B74hwZI6F7M8CAzGxek5cy4IdqSbRt+bkucw+KioXwOMwIZA0iVc2QXT1OpfNYwojsgL/IHdT3gjKWmeXuB6ZsOMVKg/B1OU=
Received: by 10.114.78.1 with SMTP id a1mr6842036wab.102.1202129346208;
	Mon, 04 Feb 2008 04:49:06 -0800 (PST)
Received: by 10.114.201.16 with HTTP; Mon, 4 Feb 2008 04:49:06 -0800 (PST)
Message-ID: <23dcc150802040449j4a16b107nba544a5846e1ba7c@mail.gmail.com>
Date: Mon, 4 Feb 2008 14:49:06 +0200
From: "tsah marco" <tsahmarco@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>, rmh@aybabtu.com
In-Reply-To: <20080130220347.GC6731@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <23dcc150801260648i32e06160k4c1d46af85ab3bd5@mail.gmail.com>
	<23dcc150801260658u1b81dd13w9ff3eb2b8ca55ea3@mail.gmail.com>
	<20080126170546.GB3482@thorin>
	<23dcc150801301310h3c720cb3g8aee7831cd0dd1ab@mail.gmail.com>
	<20080130220347.GC6731@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Cc: 
Subject: Re: install grub problem with scsi usb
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
X-List-Received-Date: Mon, 04 Feb 2008 12:49:13 -0000

thanks Robert,

what is CVS and were can i find it ?

thanks tsah

On Jan 31, 2008 12:03 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Jan 30, 2008 at 11:10:41PM +0200, tsah marco wrote:
> > i download the grub1.95.tar.gz
> > and tar it .
> > ./configure
> > make install
> >
> > is  it the right way to install grub ?
>
> CVS is preferred.  1.95 is very old now.
>
> --
>
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call=85 if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Tsah
Marco
Cel - 972-54-5414357
Home - 972-774240642
Fax - 972-77-4240642


