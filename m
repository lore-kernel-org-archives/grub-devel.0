Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYlAk-0007f7-7w
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 19:15:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60221)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1VYlAh-0007dI-Mm
	for grub-devel@gnu.org; Tue, 22 Oct 2013 19:15:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1VYlAg-0002F5-Hq
	for grub-devel@gnu.org; Tue, 22 Oct 2013 19:15:31 -0400
Received: from mail-bk0-x231.google.com ([2a00:1450:4008:c01::231]:48161)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1VYlAg-0002EL-9s
	for grub-devel@gnu.org; Tue, 22 Oct 2013 19:15:30 -0400
Received: by mail-bk0-f49.google.com with SMTP id w14so7731bkz.22
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 16:15:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=jQNrnbxs+6Xlwkq2vFSmc3sLQk0h5+oieRQtTgGLoJU=;
	b=TF3HJWzuMWmIvle1xNRsQSs1cv7aSS0+K0UNfv9lqvKreUtkDpj7sJzvgUYyX2ClL7
	4egacWpdbXpQ0SSMcKsdy4EVlN0lwHEoJv2Y/vEPmqMB420lOsIeu/134Zdn/abuJkXI
	9bT0rCpYCcE2u4HlXedanlHJdHH75URxyTAsosYCuY+oRP//aIkkRZIwEevKQF8bmNuI
	rrY2nWj/2ILLmQnH+CdiSVa4Qf6NZ+9jXzObjwEbbpInEP2WMyn4jF7iTK+lauXdVA3V
	L9zM7fj4/d3aX/q16MbQXFLKhyBgw9fVlAFVO6/ZbjRnJgBcl6WGsxWUVe730x/nR/QF
	ed+A==
X-Received: by 10.204.227.140 with SMTP id ja12mr3741973bkb.29.1382483728323; 
	Tue, 22 Oct 2013 16:15:28 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.205.43.131 with HTTP; Tue, 22 Oct 2013 16:15:08 -0700 (PDT)
In-Reply-To: <20131022191132.Horde.XcjG25ir309SZwYk2RxA69A@imap.linux.ibm.com>
References: <20131022191132.Horde.XcjG25ir309SZwYk2RxA69A@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Tue, 22 Oct 2013 21:15:08 -0200
Message-ID: <CABaM_XvLF0BCnR57k7tRMGoKfxkJenN08gn8DyKsj+iWiFcz=A@mail.gmail.com>
Subject: Re: New module added: load progress
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4008:c01::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Oct 2013 23:15:32 -0000

The correct link is:
http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=84a0e9699f8d3cd2900892e8fafca42cde09dbfb

On Tue, Oct 22, 2013 at 9:11 PM, Paulo Flabiano Smorigo/Brazil/IBM
<pfsmorigo@br.ibm.com> wrote:
> Hi All,
>
> After a couple of weeks of development and with a great help from Vladimir
> Serbinenko I committed today [1] the load progress module. The idea is to
> display the current status of a loading file in grub. It works both for
> local and remote files (network).
>
> An example of the progress module in action:
> ---
> Loading Linux...
>                              [ vmlinuz-3.6.10-4  16.47MiB  85%  4.49MiB/s ]
> ---
>
> Feel free to test and maybe send some feedbacks. icedphoenix will add the
> gfx support for the progress module soon.
>
> [1]
> http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=0d711431c713741a7e1d9c8c44a74d804855198e
>
> --
> Paulo Flabiano Smorigo
> Software Engineer
> Linux Technology Center - IBM Systems & Technology Group
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

