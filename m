Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7V2F-00076W-G9
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 09:15:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7V2D-00075p-OQ
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:15:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7V28-00070U-Vx
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:15:57 -0500
Received: from [199.232.76.173] (port=54718 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7V28-000707-M0
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:15:52 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:33267 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N7V28-00032w-At
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:15:52 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7V26-0007HG-Vu
	for grub-devel@gnu.org; Mon, 09 Nov 2009 15:15:51 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7V26-0006ft-Ek
	for grub-devel@gnu.org; Mon, 09 Nov 2009 15:15:50 +0100
Date: Mon, 9 Nov 2009 15:15:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091109141550.GC19358@thorin>
References: <20091109010422.GA23417@thorin>
	<9dd6c8710911081808h3f66c2e8wf45d28b428947d9b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9dd6c8710911081808h3f66c2e8wf45d28b428947d9b@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Imminent bugfix release (1.97.1)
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
X-List-Received-Date: Mon, 09 Nov 2009 14:15:58 -0000

On Sun, Nov 08, 2009 at 06:08:39PM -0800, Jordan Uggla wrote:
> None of the .sh scripts ( autogen.sh and the scripts it uses ) are
> executable; I needed to "chmod 744 *.sh" before I could run
> ./autogen.sh successfully. After doing that make failed with an error
> in auth.c. This was with revision 1780. I've attached the output from
> ./configure and make.

This was fixed in trunk, but release_1_97 didn't have it.  I'll cherry-pick
that one...

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


