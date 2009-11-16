Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NA2fp-0004O0-AW
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2009 09:35:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NA2fn-0004Nt-Qi
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:35:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NA2fj-0004N4-T3
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:35:19 -0500
Received: from [199.232.76.173] (port=40024 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NA2fj-0004N1-NN
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:35:15 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:55438 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NA2fj-0006Xn-DU
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:35:15 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NA2fe-0002lR-PC
	for grub-devel@gnu.org; Mon, 16 Nov 2009 15:35:11 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NA2fe-0006lx-5J
	for grub-devel@gnu.org; Mon, 16 Nov 2009 15:35:10 +0100
Date: Mon, 16 Nov 2009 15:35:10 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091116143510.GA25789@thorin>
References: <4B015812.3040808@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B015812.3040808@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Cryptography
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
X-List-Received-Date: Mon, 16 Nov 2009 14:35:20 -0000

On Mon, Nov 16, 2009 at 02:48:02PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> 2) Ciphers and hashes are imported from libgcrypt. Actual import is
> automated and imported files are not included in the patch. To import do:
> python import_gcry.py <libgcrypt dir> .

Please don't merge the auto-import script.  I have to handle code imports
myself.

> PBKDF2 is imported from gnulib

Were any modifications needed?

> 5) Imported devmapper.mod by Simon Peter. Completely UNTESTED.
> [...]
> + * Copyright (C) 2007 Simon Peter <dn.tlp@gmx.net>

Did Simon write this code for GRUB?  I just checked, we have an assignment
for past and future changes from him.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


