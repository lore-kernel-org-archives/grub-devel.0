Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EX3gQ-0000XH-Au
	for mharc-grub-devel@gnu.org; Tue, 01 Nov 2005 16:28:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EX3gM-0000We-Eq
	for grub-devel@gnu.org; Tue, 01 Nov 2005 16:28:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EX3gK-0000Sw-Os
	for grub-devel@gnu.org; Tue, 01 Nov 2005 16:28:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EX3gK-0000Si-Kr
	for grub-devel@gnu.org; Tue, 01 Nov 2005 16:28:36 -0500
Received: from [217.12.11.34] (helo=smtp003.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EX3gK-0004yz-Ib
	for grub-devel@gnu.org; Tue, 01 Nov 2005 16:28:36 -0500
Received: (qmail 11571 invoked from network); 1 Nov 2005 21:28:35 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type;
	b=KMaXCDT7wiRViHNNz3xH78T/ZjzzTss43rZdBWp5z8ytQuAiBxa8HIZFKBdQukgdFfObpZW5Pa7fbbStYm/SOgFZ0CHWHWk+Qyvw4rSp4+gnVBiEl0dgVjSl/GHuOPtKH1JfcmebHovSqLkxwWqGkaIXitSeiNM7o2avKZYksaI=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@82.127.130.153 with
	plain)
	by smtp003.mail.ukl.yahoo.com with SMTP; 1 Nov 2005 21:28:35 -0000
Message-ID: <4367DDFE.3020705@yahoo.fr>
Date: Tue, 01 Nov 2005 22:28:30 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20051101141232.GH9525@bouh.residence.ens-lyon.fr>	<4367AB0D.4010006@yahoo.fr>	<20051101180110.GA9525@bouh.residence.ens-lyon.fr>
	<200511012053.43297.okuji@enbug.org>
In-Reply-To: <200511012053.43297.okuji@enbug.org>
X-Enigmail-Version: 0.93.0.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigE1AEA489FAD2147C05D9499B"
Subject: Re: [GRUB1] Accessibility: Add beep support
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
X-List-Received-Date: Tue, 01 Nov 2005 21:28:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE1AEA489FAD2147C05D9499B
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 7bit

Yoshinori K. Okuji wrote:
> It is funny that something written only for fun can be very useful.

Sadly I think nobody will find my framebuffer Mandelbrot of any use ;) .
I think I'll add (f)scanf functions in a "library" module as you
suggested, so tunes can be passed as arguments in a human (or
voice-synthesis) readable form.

Might be something like :

play tempo tone duration [tone duration [...]]
and
play file

I don't know much about the music conventions/standards, I'll dig a bit
so I can make something once for all and quickly discoverable.

About grub 1 policy, yes I meant my patch would be for grub 2.

Vincent Pelletier

--------------enigE1AEA489FAD2147C05D9499B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQFDZ94CFEQoKRQyjtURAqnVAJwN3USf5KA3RT7tOC6RQU4bLKVAlQCfcBle
7qo2a6KK1Aa7JNU2yMsU2EA=
=0Ho+
-----END PGP SIGNATURE-----

--------------enigE1AEA489FAD2147C05D9499B--

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



