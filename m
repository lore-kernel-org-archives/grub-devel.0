Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NA8w1-0003cC-Be
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2009 16:16:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NA8vz-0003bL-0d
	for grub-devel@gnu.org; Mon, 16 Nov 2009 16:16:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NA8vt-0003Yv-ER
	for grub-devel@gnu.org; Mon, 16 Nov 2009 16:16:26 -0500
Received: from [199.232.76.173] (port=41253 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NA8vt-0003Yf-4y
	for grub-devel@gnu.org; Mon, 16 Nov 2009 16:16:21 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43255 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NA8vs-0000EK-Oo
	for grub-devel@gnu.org; Mon, 16 Nov 2009 16:16:20 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NA8vn-00046J-MQ
	for grub-devel@gnu.org; Mon, 16 Nov 2009 22:16:15 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NA8vn-0001y1-30
	for grub-devel@gnu.org; Mon, 16 Nov 2009 22:16:15 +0100
Date: Mon, 16 Nov 2009 22:16:15 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091116211615.GA7541@thorin>
References: <4B015812.3040808@gmail.com> <20091116143510.GA25789@thorin>
	<4B01681A.9070302@gmail.com> <20091116182647.GA30919@thorin>
	<4B01AA4E.9010504@gmail.com> <20091116195906.GB31886@thorin>
	<4B01B3F0.2010001@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B01B3F0.2010001@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Import of libgcrypt 1.4.4 ciphers (was: Re: [PATCH] Cryptography)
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
X-List-Received-Date: Mon, 16 Nov 2009 21:16:27 -0000

On Mon, Nov 16, 2009 at 09:20:00PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> Robert Millan wrote:
> >
> > Ok.  Then in principle we wouldn't contemplate resyncing this file, right?
> Unless there will be a cryptographic or legal issue, no. PBKDF2 is a
> static standard

Alright.

> and ChangeLog doesn't mention anything that would result in a different
> import, except of the currently unused public-key cryptography files
> (and which will require adaptations in import_gcry.py to be handled) and
> unused files md.c/cipher.c included in import for reference.
> So I recommend importing 1.4.4

I imported ciphers from 1.4.4 in this branch:

  sftp://bzr.savannah.gnu.org/srv/bzr/grub/people/robertmh/libgcrypt

also, I integrated your import_gcry.py script with autogen.sh.  This way
auto-generated files don't have to be hosted in our repository.  If in
the future original libgcrypt files need modification, this can be committed
directly in lib/libgcrypt (provided that we coordinate with libgcrypt
maintainers to have those changes merged back, of course).

When you have confirmed that this seems correct to you, I'll write a
ChangeLog entry and merge in trunk.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


