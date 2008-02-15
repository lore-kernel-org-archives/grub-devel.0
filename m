Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQ0cr-0003Ru-Og
	for mharc-grub-devel@gnu.org; Fri, 15 Feb 2008 08:29:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQ0cp-0003R2-Gx
	for grub-devel@gnu.org; Fri, 15 Feb 2008 08:29:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQ0cm-0003Pe-O6
	for grub-devel@gnu.org; Fri, 15 Feb 2008 08:29:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQ0cm-0003PY-FB
	for grub-devel@gnu.org; Fri, 15 Feb 2008 08:29:08 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JQ0cm-0007Mv-Ax
	for grub-devel@gnu.org; Fri, 15 Feb 2008 08:29:08 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JQ0ce-0008OB-Qj
	for grub-devel@gnu.org; Fri, 15 Feb 2008 13:29:00 +0000
Received: from adsl-69-234-212-241.dsl.irvnca.pacbell.net ([69.234.212.241])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 15 Feb 2008 13:29:00 +0000
Received: from wa1ter by adsl-69-234-212-241.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 15 Feb 2008 13:29:00 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Fri, 15 Feb 2008 05:29:53 -0800
Organization: none
Message-ID: <fp442l$dpl$1@ger.gmane.org>
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>	<1202766709.5108.7.camel@k9.localnet>
	<20080212111902.GC18073@thorin>	<ca0f59980802121047i1b482dacvb606b120fbdfc5b6@mail.gmail.com>	<20080212193650.GA3319@thorin>	<ca0f59980802130240nfa34e5fw8b02ddf297ea6c84@mail.gmail.com>	<fov95d$7sn$1@ger.gmane.org>	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>	<fovk0e$j4c$1@ger.gmane.org>
	<ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-212-241.dsl.irvnca.pacbell.net
User-Agent: Thunderbird 3.0a1pre (X11/2008021503)
In-Reply-To: <ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Fri, 15 Feb 2008 13:29:11 -0000

Bean wrote:
> On Feb 14, 2008 4:31 AM, walt<wa1ter@myrealbox.com>  wrote:
>> Yes, this works perfectly except that I still can't read my openbsd
>> filesystem correctly.  I can list / but none of the subdirectories,
>> and I can't even read a small text file from /.  (I guess that also
>> means I can't properly read the directories in /).  Everything I try
>> gives me 'out of partition' or similar.
>>
>> Progress! :o)
>
> In that case, it should be a fs problem, what's the disk layout, how
> big is your ufs partition ? It could be handy if you can make a small
> image that produce similar results.

I made a small openbsd image to send you, but it works perfectly with
your g2ldr so there's no point in sending it :o)  I think that problem
is not worth your time or mine.

I still have the bigger problem that my grub2 doesn't work like your
g2ldr.  My version still halts with 'broken magic' or reboots instantly
when I type 'boot'.  These are bugs that I was seeing several weeks
ago and you already fixed them once, but now they are back again.

I still think that a patch or two never got committed to cvs, but I
don't know which one(s).  Could you try applying your bsd.diff and
bsd_2.diff to current cvs sources and see if it works for you?

Here is what I do:

Apply the two patches to a clean cvs tree.
./autogen.sh  [because you patched an rmk file]
mkdir build
cd build
../configure && make
rm ata.mod
./grub-mkimage -d . -o grub2 *.mod

Then I use grub legacy to boot grub2 as the 'kernel'.

Do you see any problems with the above?  Does it work properly for
you?

Thanks, Bean!






