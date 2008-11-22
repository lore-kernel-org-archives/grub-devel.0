Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L3yf4-0001kz-N9
	for mharc-grub-devel@gnu.org; Sat, 22 Nov 2008 15:00:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L3yf3-0001kI-Bl
	for grub-devel@gnu.org; Sat, 22 Nov 2008 15:00:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L3yf1-0001jC-IJ
	for grub-devel@gnu.org; Sat, 22 Nov 2008 15:00:56 -0500
Received: from [199.232.76.173] (port=45197 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L3yf1-0001j4-Ew
	for grub-devel@gnu.org; Sat, 22 Nov 2008 15:00:55 -0500
Received: from aybabtu.com ([69.60.117.155]:57555)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1L3yf1-0005DI-84
	for grub-devel@gnu.org; Sat, 22 Nov 2008 15:00:55 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1L3ycd-0004xS-SU
	for grub-devel@gnu.org; Sat, 22 Nov 2008 20:58:28 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1L3yeU-00027F-6Q
	for grub-devel@gnu.org; Sat, 22 Nov 2008 21:00:22 +0100
Date: Sat, 22 Nov 2008 21:00:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081122200022.GD7779@thorin>
References: <917276.21692.qm@web15701.mail.cnb.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <917276.21692.qm@web15701.mail.cnb.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: the order of the modules when create core image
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
X-List-Received-Date: Sat, 22 Nov 2008 20:00:57 -0000

On Mon, Nov 17, 2008 at 03:22:19PM +0800, yue315012-grub2@yahoo.com.cn wrote:
> Hi, all,
> I don't know which mail list should I send this question to, so I send to here. Hope somebody will help me.
> I create a MD raid0 in my VirtualBox that has two virtual disks (I create the Virtual PC according to my old PC.) Each disk has 2 partitions, one for raid, one for swap. no LVM on the raid0. and I want to use grub2 on it.
> I got the src from svn 2008-11-11. and compiled it successfully. But when I install it with 
> grub-install --modules=mdraid /dev/hda, the grub2 can't enter into normal mode. With ls command, it don't show the md1 device.
> So I changed the module order in grub-install when create core image, move the $module to after biosdisk, and install again, the it shows the md1device. 

Supporting this from user input is quite tricky.  Would be much better if it
can be auto-detected, like we do for LVM, etc.

What does "grub-probe -t abstraction /boot/grub" print?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


