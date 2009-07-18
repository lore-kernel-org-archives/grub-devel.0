Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSEZ0-0008F9-PS
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 14:23:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSEYy-0008Ct-Jg
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:23:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSEYt-0008A6-Vi
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:23:12 -0400
Received: from [199.232.76.173] (port=49216 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSEYt-00089x-Pf
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:23:07 -0400
Received: from aybabtu.com ([69.60.117.155]:32942)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSEYt-0004JM-DB
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:23:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSDTS-00034o-Gs
	for grub-devel@gnu.org; Sat, 18 Jul 2009 19:13:27 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSEYk-0003UA-Un
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:22:58 +0200
Date: Sat, 18 Jul 2009 20:22:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718182258.GD8867@thorin>
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
	<20090716034715.29978.53910.stgit@ct.roinet.com>
	<d7ead6de0907180817m4f36e2c3oafb3f420f5c4f1b8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907180817m4f36e2c3oafb3f420f5c4f1b8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH 2/2] RFT: Remove ABS macro from boot/i386/pc/boot.S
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
X-List-Received-Date: Sat, 18 Jul 2009 18:23:13 -0000

On Sat, Jul 18, 2009 at 05:17:10PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Thu, Jul 16, 2009 at 5:47 AM, Pavel Roskin<proski@gnu.org> wrote:
> > ChangeLog:
> >
> >        * boot/i386/pc/boot.S: Remove ABS macro, it's useless now.
> Could you wait before committing this patch? I'm currently making
> grub2 compiling with gcc 2.95 supplied as a possibility (another one
> is gcc 4.x) with haiku. The fixes are mostly also fixes for bad style.
> Once I've finished I'll test this patch with gcc 2.95 to see if it
> generates any problem with old systems

What kind of changes does this require?  gcc 2.95 is ten years old.  I don't
see a problem with supporting it if it comes really cheap, but I wouldn't
like having to live with a set of kludges if it's only for the sake of
keeping an old gcc around.

Aside from this, maybe someone should tell the Haiku folks that it won't
cost them a dime in license fees to upgrade their gcc sometime :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


