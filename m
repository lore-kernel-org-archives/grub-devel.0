Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgIjN-000410-Kb
	for mharc-grub-devel@gnu.org; Sun, 08 Mar 2009 09:07:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgIjK-00040o-Pd
	for grub-devel@gnu.org; Sun, 08 Mar 2009 09:07:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgIjJ-00040b-2J
	for grub-devel@gnu.org; Sun, 08 Mar 2009 09:07:46 -0400
Received: from [199.232.76.173] (port=45778 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgIjI-00040Y-SR
	for grub-devel@gnu.org; Sun, 08 Mar 2009 09:07:44 -0400
Received: from aybabtu.com ([69.60.117.155]:59949)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LgIjI-0002dV-7u
	for grub-devel@gnu.org; Sun, 08 Mar 2009 09:07:44 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LgIbK-0004Ky-Q9
	for grub-devel@gnu.org; Sun, 08 Mar 2009 13:59:31 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LgIjF-0003c9-KO
	for grub-devel@gnu.org; Sun, 08 Mar 2009 14:07:41 +0100
Date: Sun, 8 Mar 2009 14:07:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090308130741.GD28707@thorin>
References: <ca0f59980903050940g5d728f04h292f30ab3dbd19c3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980903050940g5d728f04h292f30ab3dbd19c3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Unify rescue and normal commands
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
X-List-Received-Date: Sun, 08 Mar 2009 13:07:47 -0000

On Fri, Mar 06, 2009 at 01:40:36AM +0800, Bean wrote:
> Hi,
> 
> This patch unify the two command set, make them available in both
> rescue and normal mode.

Could you provide a bit of insight on what we archieve with this?  I assume
the idea is that a number of commands no longer need to drag normal.mod in,
which is useful for size constrained use cases (which ones do you have in
mind?).

Is there something else to this?  Does normal mode still work the same way?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


