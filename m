Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSr7G-0003wf-0M
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 06:28:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSr7E-0003ud-4O
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:28:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSr7C-0003rJ-AM
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:28:35 -0400
Received: from [199.232.76.173] (port=52606 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSr7B-0003qm-Bf
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:28:33 -0400
Received: from aybabtu.com ([69.60.117.155]:58046)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSr79-0005m2-Ho
	for grub-devel@gnu.org; Tue, 12 Aug 2008 06:28:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSqz7-0001LN-6B
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:20:14 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSr5r-0000tZ-9d
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:27:11 +0200
Date: Tue, 12 Aug 2008 12:27:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080812102711.GA3080@thorin>
References: <ca0f59980808111838n49af5008p42dd044d0e8b18c9@mail.gmail.com>
	<20080812085731.GB381@thorin>
	<ca0f59980808120220n32b6ae7bj20ba0329b89980e4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808120220n32b6ae7bj20ba0329b89980e4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Idea: Use extended blocklist format to support installing to
	raid device.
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
X-List-Received-Date: Tue, 12 Aug 2008 10:28:36 -0000

On Tue, Aug 12, 2008 at 05:20:54PM +0800, Bean wrote:
> 
> Hi,
> 
> Right, but we can't get rid of it totally. For example, if they don't
> reserve enough space at the beginning of disk, there is no way to
> install grub2 without blocklist. And, some people may want to install
> to partition instead of mbr. blocklist is useful in small media as
> well, like floppy, which don't the luxury of mbr.

My point is that users shouldn't provide this kind of insane setups and
expect GRUB to work well in them.  Instead of jumping through hoops in order
to support them no matter what, I find it perfectly reasonable that we refuse
to do it.

To me, this sounds like a slippery slope.  Users come requesting support for
all sort of weird setups all the time (I remember a recent thread from someone
who wanted to boot right away from LVM without partition table).  GRUB is
free software, so everyone can adjust it to their needs, but when we implement
the code to support one of these setups, we're basically promising to support
it in the future, deal with user problems and bug fixes.  This shouldn't be
treated lightly IMHO.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


