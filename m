Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOJS5-0005DI-VD
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 16:11:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOJS4-0005DD-Er
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:11:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOJS2-0005Cz-Iq
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:11:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOJS2-0005Cw-Cr
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:11:02 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOJS1-0007lD-MC
	for grub-devel@gnu.org; Sun, 10 Feb 2008 16:11:02 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOJRs-0003iO-Ks
	for grub-devel@gnu.org; Sun, 10 Feb 2008 22:10:54 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOJPe-0001V9-D4
	for grub-devel@gnu.org; Sun, 10 Feb 2008 22:08:34 +0100
Date: Sun, 10 Feb 2008 22:08:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080210210834.GA5692@thorin>
References: <20080210130940.GA3879@thorin> <200802102113.01523.okuji@enbug.org>
	<20080210205948.GC4916@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080210205948.GC4916@thorin>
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
X-List-Received-Date: Sun, 10 Feb 2008 21:11:04 -0000

On Sun, Feb 10, 2008 at 09:59:48PM +0100, Robert Millan wrote:
> 
> menuentry "Only users who unlocked the menu can boot this" {
>   if ! test $menu_lock=1 ; then
>     multiboot /bar
>  fi
> }
> 
> menuentry "Only a few selected ones can boot this" {
>   echo -n "Password: "
>   read password
>   if test $password=grubisawesome ; then
>     multiboot /baz
>   fi
> }

Uhm, actually the titles are confusing, since the third one only makes sense for
users who can't unlock the menu (saving that, I think it still makes sense).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


