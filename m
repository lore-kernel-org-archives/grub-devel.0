Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N40Ho-0008PY-J0
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2009 18:49:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N40Hn-0008PN-H2
	for grub-devel@gnu.org; Fri, 30 Oct 2009 18:49:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N40Hi-0008Nc-VP
	for grub-devel@gnu.org; Fri, 30 Oct 2009 18:49:35 -0400
Received: from [199.232.76.173] (port=49462 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N40Hi-0008NR-OX
	for grub-devel@gnu.org; Fri, 30 Oct 2009 18:49:30 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41629 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N40Hh-0004Mn-IX
	for grub-devel@gnu.org; Fri, 30 Oct 2009 18:49:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N40Ha-0003Ce-JR
	for grub-devel@gnu.org; Fri, 30 Oct 2009 23:49:27 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N40HQ-0008Sx-T4
	for grub-devel@gnu.org; Fri, 30 Oct 2009 23:49:12 +0100
Date: Fri, 30 Oct 2009 23:49:12 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091030224912.GB32482@thorin>
References: <20091029202000.61a00e31@shiva.selfip.org>
	<20091030184128.GA11320@thorin> <4AEB4383.4070604@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AEB4383.4070604@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: success booting hdt.c32 module with memdisk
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
X-List-Received-Date: Fri, 30 Oct 2009 22:49:35 -0000

On Fri, Oct 30, 2009 at 08:50:27PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> This isn't like a normal payload as far as I understand but more like
> grub modules

Ah, I see.  In that case, we could have some glue code (similar to the
lib-linux branch I'm working on).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


