Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJ8v2-00019V-7n
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 11:27:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJ8v0-00017q-7H
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:27:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJ8ux-00015d-U5
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:27:49 -0400
Received: from [199.232.76.173] (port=58357 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJ8ux-00015V-PZ
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:27:47 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:61632)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KJ8ux-0002GZ-Bc
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:27:47 -0400
Received: from fz (e180023049.adsl.alicedsl.de [85.180.23.49])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KJ8uj1pNw-0000W6; Wed, 16 Jul 2008 17:27:33 +0200
Message-ID: <C1915CE4533B47129A352F88C937B29F@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <20080702142245.GA21064@thorin><1215027160.9353.125.camel@localhost>
	<20080703140211.GA19341@thorin><1215104875.8123.23.camel@localhost>
	<20080704000829.GE4074@thorin><1215135163.26019.44.camel@localhost>
	<20080704142125.GC2663@thorin><1215182702.26019.130.camel@localhost>
	<20080704185723.GB32625@thorin><1215204095.26019.142.camel@localhost>
	<20080705120757.GA1647@thorin><1215282973.26019.183.camel@localhost>
	<1216220945.13612.13.camel@localhost>
Date: Wed, 16 Jul 2008 17:27:28 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 8bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX18xkm851vCkKPwB4LFnew/4tvYRknvXuLPHk2I
	5nzPfnyS/sHDsPmnOcVoHxZZyuYjUp11H/2WGPHy41pNYmZssi
	qvjnyR5AipxhYCzs9nzyjnmtdTYJHmg
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Wed, 16 Jul 2008 15:27:50 -0000

From: "JavierMartín" <lordhabbit@gmail.com>
Sent: Wednesday, July 16, 2008 5:09 PM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: Re: grub-probe detects ext4 wronly as ext2

> I see the ext4 patch was checked in recently. Can the "forbid-incompat"
> patch with the new, specific error messages be committed too then? I'm
> submitting an updated version (i.e. against the current HEAD) because
> new lines were added.
>
> PS: does the ext4 patch add support for META_BG? it should be added to
> the list of supported incompat features then.

I don't know what this META_BG is but even the ext2 kernel driver supports 
it [0]
Maybe the list of flags have a bit changed so I'm so nice and give you even 
a git link to the current ext4.h in Linus' official git tree [1]
You'll probably mean FLEX_BG :)

I didn't take a deep look at the changes between the first patch from Bean 
and the last one which he commited.
But for me it's now working fine with whole / on ext4 made with the final 
e2fsprogs 1.41 in Debian unstable,
with flex_bg,extents and uninit_bg from the INCOMPAT list, so flex_bg and 
uninit_bg should be added to your list which are ignored/supported

Maybe it's just luck for me that it works now with uninit_bg and flex_bg, 
the best would be if other people would test it

[0] 
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=include/linux/ext2_fs.h;hb=HEAD
[1] 
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=fs/ext4/ext4.h;hb=HEAD 



