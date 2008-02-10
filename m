Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOJJu-0008Ku-4x
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 16:02:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOJJs-0008IK-A1
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:02:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOJJq-0008Hy-S5
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:02:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOJJq-0008Hs-Mg
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:02:34 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOJJq-0006IZ-Bq
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:02:34 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOJJg-0003hT-IU
	for grub-devel@gnu.org; Sun, 10 Feb 2008 22:02:26 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOJHA-0001Q0-Ag
	for grub-devel@gnu.org; Sun, 10 Feb 2008 21:59:48 +0100
Date: Sun, 10 Feb 2008 21:59:48 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080210205948.GC4916@thorin>
References: <20080210130940.GA3879@thorin> <200802102113.01523.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200802102113.01523.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] implement menu_lock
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
X-List-Received-Date: Sun, 10 Feb 2008 21:02:36 -0000

On Sun, Feb 10, 2008 at 09:13:01PM +0100, Yoshinori K. Okuji wrote:
> On Sunday 10 February 2008 14:09, Robert Millan wrote:
> > Implement menu_lock.  This is a variable that locks the menu when set.
> >
> > It can be used by users to lock the menu, although there's no way to
> > authenticate users for unlocking it, yet (but the procedure would be
> > independant from this interface).
> 
> I think this should be named differently. "menu_lock" sounds like freezing a 
> menu, but you also disable entering into the command line.
> 
> In GRUB Legacy, I used a variable "auth" to define the state of authorization 
> (you can have a look at stage2/stage2.c). Was it so bad?

I didn't see this;  it was inspired in the "lock" command in GRUB Legacy.  But
since it only applies to menu, and doesn't lock anything else, I thought
"menu_lock" would be a good choice.

Since our default state is not to lock the menu, and that would match with
non-existance of the variable, I think the meaning of the variable should be
to lock the menu when set.  If we make it mean the opposite, e.g. auth=1,
what do we do when the variable is not set?

You can observe I've been instructed by your advice not to implement ad-hoc
features, so I tried to avoid some generic "lock" command that would handle
multiple things depending on the context.  With my proposed scheme, we provide
the primitives and user can do just about anything.

She can even implement different authorization levels.  For example:

set menu_lock=1

menuentry "Unlock the menu" {
  echo -n "Password: "
  read password
  if test $password=grubrocks ; then
    unset menu_lock
  fi
}

menuentry "Anyone can boot this" {
  multiboot /foo
}

menuentry "Only users who unlocked the menu can boot this" {
  if ! test $menu_lock=1 ; then
    multiboot /bar
 fi
}

menuentry "Only a few selected ones can boot this" {
  echo -n "Password: "
  read password
  if test $password=grubisawesome ; then
    multiboot /baz
  fi
}


-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


