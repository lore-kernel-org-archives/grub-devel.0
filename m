Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB8P8-00048W-NS
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 10:22:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB8P6-00044H-0d
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:22:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB8P0-0003xK-5r
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:22:18 -0400
Received: from [199.232.76.173] (port=43015 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB8Oz-0003x1-Ow
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:22:13 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:33803)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MB8Oz-0001yE-94
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:22:13 -0400
Received: by bwz5 with SMTP id 5so8322788bwz.42
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 07:22:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=tJkFmYAkBRj1B26FB6LNE0clOvjmF9VgCiL3Hz3OPcw=;
	b=D2wO8UE7BpH1MPI5ccu84hcXI5LUfDsv6kIkh2ooqlobkRnbz7cVRF0nuNJlkq1m2Y
	3hFEN7d2cmogSR4odh8xkue6BM9+IP5vw+MjEFRl968TS43v1VaBJD1ydz34y9KxUNpi
	XXuFUgKY4BfOj+JV4qm9On8+MQb/hRjIPQj6Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=h33Svp7+YhJKsppaayvfMXkY1R1TlACyrqcwUQz7FEoOQNKjXfIugPLKJsqtFGr9c5
	dsuvdrfvenOXMRl7XbCYSyTlknyM7GhXOhe4mwJHpLCiA7d53o4qfOmQvuGXiWivD1Kv
	n1cDm9V9o6u1kehcPb1LeFZ2ftwq7ygTLUKv8=
MIME-Version: 1.0
Received: by 10.204.55.1 with SMTP id s1mr5784857bkg.132.1243866132177; Mon, 
	01 Jun 2009 07:22:12 -0700 (PDT)
In-Reply-To: <1243863443.11160.10.camel@mj>
References: <1243863443.11160.10.camel@mj>
Date: Mon, 1 Jun 2009 16:22:12 +0200
Message-ID: <d7ead6de0906010722r77ccc56fw9931ccc6e234fbba@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2009 14:22:20 -0000

On Mon, Jun 1, 2009 at 3:37 PM, Pavel Roskin <proski@gnu.org> wrote:
> Hello!
>
> It looks like savannah.gnu.org has suffered a data loss. =A0The last vali=
d
> backup is for April. =A0Please see http://savannah.gnu.org/ for details.
>
> My git mirror git://repo.or.cz/grub2.git should be up-to-date, as it was
> mirrored by a cron job twice an hour.
>
> Since now having a repository affects out effectiveness, we may opt to
> switch to a git repository. =A0The git service is down now, but the statu=
s
> report says it will be restarted soon:
> http://lists.gnu.org/archive/html/savannah-users/2009-05/msg00023.html
I say we should go for git. It would safeguard us from possible future
problems with savannah as we can easily switch between different git
mirrors. Additionally the main argument not to switch to git was that
it doesn't give much benefit considering the effort. Now when it's
more effort to have a complete svn rather than git I think git is
better solution
>
> Alternatively, we could convert the git repository at repo.or.cz to
> Subversion.
>
> --
> Regards,
> Pavel Roskin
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


