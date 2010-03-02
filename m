Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmYrR-0003lH-9U
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2010 15:38:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmYrP-0003k4-6c
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:38:31 -0500
Received: from [140.186.70.92] (port=39877 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmYrO-0003jU-FG
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:38:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1NmYrN-00064A-EC
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:38:30 -0500
Received: from gateway07.websitewelcome.com ([67.18.62.18]:59660)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1NmYrN-00063v-8G
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:38:29 -0500
Received: (qmail 13944 invoked from network); 2 Mar 2010 20:40:32 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway07.websitewelcome.com with SMTP; 2 Mar 2010 20:40:32 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Subject:Message-ID:X-Mailer:Mime-Version:Content-Type;
	b=iDrU307WwMFHik8iCvmuXMr/rekReL79qAIciKupb4xAC28kKx4SpB0f2LOwPxVDKS6vk0HtcdBS1Lo8kbAInXG7e8C4nE+iiObpisZpTp1RLX3aia+6UAlWQz2SeXcy;
Received: from spk.venturedesignservices.com ([65.61.115.34]:2741 helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>) id 1NmYrJ-0000cC-PC
	for grub-devel@gnu.org; Tue, 02 Mar 2010 14:38:25 -0600
Date: Tue, 2 Mar 2010 12:38:23 -0800
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20100302123823.338103b7@svelte>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/fQ6q_PSDODsvoUXJHKiwV5i";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Suggestion: concise summary as 1st line of commit message
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Mar 2010 20:38:31 -0000

--Sig_/fQ6q_PSDODsvoUXJHKiwV5i
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

I would like to suggest that the first line of all commit messages
consist of a brief summary (80 or fewer characters) of the commit.

This would make it a thousand times easier to see what changes are
actually taking place from the VCS log.  Currently you see things like:

2220: Colin Watson 2010-02-25 2010-02-25  Jordan Uggla  <jordan.ugg...
2219: Vladimir 'phcoder... 2010-02-24 2010-02-24  Vladimir Serbinen...
2218: Vladimir 'phcoder... 2010-02-24 2010-02-24  Vladimir Serbinen...
2217: Vladimir 'phcoder... 2010-02-24 Remove trailing spaces in ker...
2216: Colin Watson 2010-02-24 2010-02-24  Joey Korkames  <joey+list...
2215: Vladimir 'phcoder... 2010-02-22 2010-02-20  Vladimir Serbinen...
2214: carles 2010-02-20 2010-02-20  Carles Pina i Estany  <carles@p...
2213: Manoel Rebelo Abr... 2010-02-20 2010-02-20  Manoel Rebelo Abr...

Now there is exactly one revision in this log excerpt that you can
actually guess something about its content/purpose, revision 2217.
(This is probably just because no changelog entry was required, and so a
single line commit message was sufficient.)

It's important to have sufficient detail in the commit messages,
but I think that a concise summary as the first line, instead of
repeating the committer/author name (which is already part of the
commit metadata and is shown separately by all VCS tools) would be
tremendously helpful.

Are there any objections?

Regards,
Colin

--Sig_/fQ6q_PSDODsvoUXJHKiwV5i
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAkuNdz8ACgkQokx8fzcGbYf8NgCeN+8yR9iDDW1WDrjr8G5Bgpwh
QlYAnj4Nb70Bo9xt0HRzIB5TFUDjKYRj
=jclL
-----END PGP SIGNATURE-----

--Sig_/fQ6q_PSDODsvoUXJHKiwV5i--


