Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSqvt-00075M-Gd
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 06:16:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSqvm-00071m-0b
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:16:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSqvh-0006xB-GA
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:16:43 -0400
Received: from [199.232.76.173] (port=52303 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSqvg-0006wp-JZ
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:16:40 -0400
Received: from aybabtu.com ([69.60.117.155]:40017)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSqvg-0004IR-82
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:16:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSqng-0001EF-MQ
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:08:25 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSquP-0000nY-D4
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:15:21 +0200
Date: Tue, 12 Aug 2008 12:15:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080812101521.GA3022@thorin>
References: <ca0f59980808111403k6de00ae8gea8634d098449b85@mail.gmail.com>
	<20080811213240.GF6883@thorin>
	<ca0f59980808111827m46c952c0t35f87e773de8ad32@mail.gmail.com>
	<20080812085213.GA381@thorin>
	<ca0f59980808120238r1d5d398axc69efab1f1eadb62@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808120238r1d5d398axc69efab1f1eadb62@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Idea: use menu hook to implement the savedefault command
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
X-List-Received-Date: Tue, 12 Aug 2008 10:16:48 -0000

On Tue, Aug 12, 2008 at 05:38:16PM +0800, Bean wrote:
> On Tue, Aug 12, 2008 at 4:52 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > Notice there's already an implementation of a lock command:
> >
> >  http://www.mail-archive.com/grub-devel@gnu.org/msg05350.html
> >
> > which, I think, even without password it would satisfy most of the users who
> > want lock/password.  I recommend you read that thread before venturing into
> > implement it (Okuji didn't like my initial proposal, and I run out of time
> > to find/implement another approach).
> 
> Hi,
> 
> I notice an issue with that implementation. For example, if
> menu_lock=1, how do you unlock it ? Remember that "Unlock the menu" is
> an menu item as well, so you can't get to it in the first place,
> unless you also specify text of menu somewhere, or use another
> variable, for example:
> 
> set menu_lock=1
> set menu_unlock_menu=Unlock the menu
> 
> Besides, we might need to fine tune auth with scripting, like
> protecting only some of the commands.

My idea was to implement unlock in scripting.  So you could do something like:

menuentry unlock {
	echo Password:
	read user_pass
	if [ $user_pass = foo ] ; then
		unset menu_lock
	fi
}

but Okuji had some objections to this (see the thread I pasted)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


