Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgI88-0000cx-Ew
	for mharc-grub-devel@gnu.org; Sun, 08 Mar 2009 08:29:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgI86-0000cQ-Nb
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:29:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgI83-0000b7-FV
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:29:18 -0400
Received: from [199.232.76.173] (port=58438 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgI83-0000b1-88
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:29:15 -0400
Received: from aybabtu.com ([69.60.117.155]:43512)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LgI82-0005tH-Rh
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:29:15 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LgHzu-0004Ij-CB
	for grub-devel@gnu.org; Sun, 08 Mar 2009 13:20:53 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LgI7l-0007So-OM
	for grub-devel@gnu.org; Sun, 08 Mar 2009 13:28:57 +0100
Date: Sun, 8 Mar 2009 13:28:57 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090308122857.GA28676@thorin>
References: <ca0f59980903050940g5d728f04h292f30ab3dbd19c3@mail.gmail.com>
	<ca0f59980903070925w29ea04d5se67a3dce8241ae6d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980903070925w29ea04d5se67a3dce8241ae6d@mail.gmail.com>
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
X-List-Received-Date: Sun, 08 Mar 2009 12:29:18 -0000

On Sun, Mar 08, 2009 at 01:25:37AM +0800, Bean wrote:
> Hi,
> 
> This is an update version of the patch:
> 
> 1, Add new base class grub_prio_list, which represent a named list
> with priority parameter:
> 
> struct
> {
>   next;
>   name;
>   prio;
> }
> 
> The list would be sorted by name, then by priority, it would ensure
> that first one found is of the highest priority.
> 
> Now grub_command is a subclass of grub_prio_list, and use its function
> to insert/remove items.
> 
> grub_list -> grub_named_list -> grub_prio_list -> grub_command.
> 
> 2, sync with svn r2021
> 
> 3, Misc bug fixes.

Could you send patches as inline attachments?  It's cumbersome to review them
when they're inside a zip file.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


