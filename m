Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3SMv-0005NY-6S
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 06:36:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3SMt-0005N3-EY
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:36:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3SMo-0005KX-Pv
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:36:34 -0400
Received: from [199.232.76.173] (port=39968 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3SMo-0005KQ-H0
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:36:30 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44933 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N3SMo-0004Ev-6C
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:36:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3SMk-0004Y0-8P
	for grub-devel@gnu.org; Thu, 29 Oct 2009 11:36:28 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3SMc-0002bt-9t
	for grub-devel@gnu.org; Thu, 29 Oct 2009 11:36:18 +0100
Date: Thu, 29 Oct 2009 11:36:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091029103618.GA10006@thorin>
References: <20091026161638.GA9371@thorin> <20091028231622.GA19287@thorin>
	<20091029101433.GA8145@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091029101433.GA8145@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Add -nostdinc to TARGET_CFLAGS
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
X-List-Received-Date: Thu, 29 Oct 2009 10:36:35 -0000

On Thu, Oct 29, 2009 at 11:14:33AM +0100, Robert Millan wrote:
> 
> It appears that -nostdinc also excludes GCC internal header directory (for
> e.g. stdarg.h), which I didn't expect.
> 
> Does someone know a clean way to resolve this?  A quick check at GCC
> command-line options didn't reveal a way to explicitly include that
> directory afterwards without knowing its path.
> 
> I.e. something similar to `gcc -print-file-name=libgcc.a`

Maybe with -isysroot=`pwd`/dummy instead of -nostdinc.

It's an ugly kludge, but the alternatives look even worse.

Does someone have a better idea?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


