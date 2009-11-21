Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBpwg-0002sV-Tm
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 08:24:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBpwd-0002qs-Jh
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:24:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBpwZ-0002mf-5A
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:24:07 -0500
Received: from [199.232.76.173] (port=50121 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBpwY-0002mU-Ua
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:24:02 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:39835 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NBpwY-00041H-8u
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:24:02 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBpwX-0001AD-1O
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:24:01 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBpwW-0002gz-0i
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:24:00 +0100
Date: Sat, 21 Nov 2009 14:24:00 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091121132400.GB17544@thorin>
References: <20091119222257.GA1189@pina.cat> <20091120133620.GA5413@thorin>
	<4B07D189.7000302@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B07D189.7000302@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-mkrescue and hard links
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
X-List-Received-Date: Sat, 21 Nov 2009 13:24:08 -0000

On Sat, Nov 21, 2009 at 12:39:53PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Why do you need copying at all? mkisofs supports taking source files
> from multiple directories:

You're right.  I remove the hardlink hack then.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


