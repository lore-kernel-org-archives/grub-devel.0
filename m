Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWAJl-0000Lm-UT
	for mharc-grub-devel@gnu.org; Thu, 21 Aug 2008 09:35:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWAJj-0000KN-L6
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:35:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWAJi-0000JP-D1
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:35:11 -0400
Received: from [199.232.76.173] (port=34918 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWAJi-0000JJ-6k
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:35:10 -0400
Received: from aybabtu.com ([69.60.117.155]:52018)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KWAJh-0008CQ-R6
	for grub-devel@gnu.org; Thu, 21 Aug 2008 09:35:10 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KWAAm-0004fN-GW
	for grub-devel@gnu.org; Thu, 21 Aug 2008 15:25:56 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KWAIR-0004oY-Ez
	for grub-devel@gnu.org; Thu, 21 Aug 2008 15:33:51 +0200
Date: Thu, 21 Aug 2008 15:33:51 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080821133351.GC15727@thorin>
References: <20080820221055.GA23693@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080820221055.GA23693@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Page up/down keys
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
X-List-Received-Date: Thu, 21 Aug 2008 13:35:11 -0000

On Thu, Aug 21, 2008 at 12:10:55AM +0200, Carles Pina i Estany wrote:
> 
> Hello,
> 
> As we talked (Robert and me) in another thread, I'm thinking to add
> support for Page Up/Down keys in Grub menu (if here, in the mailing
> list, think that it's fine).
> 
> My suggestion for the exact behaviour is mainly the same that vim is
> using. If you want to test how it would look in a menu, get a xterm,
> resize to 6 rows (and many columns as you want) and execute:
> 
> seq 100 | vim -

Some idea to avoid the bikesheding: how about following the behaviour that
is simpler/cleaner to implement and/or results in less code size? :-)

> I would add only one thing: pressing "many times" PageUp would move the
> active line to the first position (vim is not doing it). So, when the
> active line is on the first page and the user press PgUp one more time
> it would move te cursor to the top.

Sounds pretty reasonable to me.  I wonder why vim (neither emacs) don't do
this by default.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


