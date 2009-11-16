Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NA6Hz-000361-PV
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2009 13:26:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NA6Hx-00034m-Hu
	for grub-devel@gnu.org; Mon, 16 Nov 2009 13:26:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NA6Ht-00031z-3U
	for grub-devel@gnu.org; Mon, 16 Nov 2009 13:26:57 -0500
Received: from [199.232.76.173] (port=35088 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NA6Hs-00031l-Mt
	for grub-devel@gnu.org; Mon, 16 Nov 2009 13:26:52 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:48884 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NA6Hs-00081L-Ao
	for grub-devel@gnu.org; Mon, 16 Nov 2009 13:26:52 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NA6Ho-0003X7-AC
	for grub-devel@gnu.org; Mon, 16 Nov 2009 19:26:48 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NA6Hn-00083n-Bm
	for grub-devel@gnu.org; Mon, 16 Nov 2009 19:26:47 +0100
Date: Mon, 16 Nov 2009 19:26:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091116182647.GA30919@thorin>
References: <4B015812.3040808@gmail.com> <20091116143510.GA25789@thorin>
	<4B01681A.9070302@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B01681A.9070302@gmail.com>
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
X-List-Received-Date: Mon, 16 Nov 2009 18:26:57 -0000

On Mon, Nov 16, 2009 at 03:56:26PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> 2) Adaptation to the lack of gnulib abstraction layer on top of gcrypt

It seems that the usual way of importing gc-pbkdf2-sha1.c is by linking it
with gc-gnulib.c or gc-libgcrypt.c.  Is this option problematic?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


