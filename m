Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JPOG1-0001ua-GT
	for mharc-grub-devel@gnu.org; Wed, 13 Feb 2008 15:31:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JPOG0-0001uM-3F
	for grub-devel@gnu.org; Wed, 13 Feb 2008 15:31:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JPOFr-0001tO-Gu
	for grub-devel@gnu.org; Wed, 13 Feb 2008 15:31:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JPOFr-0001tJ-Bq
	for grub-devel@gnu.org; Wed, 13 Feb 2008 15:30:55 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JPOFX-0000uO-Jr
	for grub-devel@gnu.org; Wed, 13 Feb 2008 15:30:55 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JPOFB-0001ZW-PW
	for grub-devel@gnu.org; Wed, 13 Feb 2008 20:30:13 +0000
Received: from adsl-69-234-191-77.dsl.irvnca.pacbell.net ([69.234.191.77])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 20:30:13 +0000
Received: from wa1ter by adsl-69-234-191-77.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 20:30:13 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Wed, 13 Feb 2008 12:31:09 -0800
Organization: none
Message-ID: <fovk0e$j4c$1@ger.gmane.org>
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>	<ca0f59980802110628n5813d59bq7bc204c42ca6166e@mail.gmail.com>	<ca0f59980802111245u20674c61h9435e19d3053c49a@mail.gmail.com>	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>	<1202766709.5108.7.camel@k9.localnet>
	<20080212111902.GC18073@thorin>	<ca0f59980802121047i1b482dacvb606b120fbdfc5b6@mail.gmail.com>	<20080212193650.GA3319@thorin>	<ca0f59980802130240nfa34e5fw8b02ddf297ea6c84@mail.gmail.com>	<fov95d$7sn$1@ger.gmane.org>
	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-191-77.dsl.irvnca.pacbell.net
User-Agent: Thunderbird 3.0a1pre (X11/2008021304)
In-Reply-To: <ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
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
X-List-Received-Date: Wed, 13 Feb 2008 20:31:04 -0000

Bean wrote:
> On Feb 14, 2008 1:25 AM, walt<wa1ter@myrealbox.com>  wrote:

>> ...
>> I'm wondering if you have commited all of your UFS/FFS patches to
>> cvs.  Seems like I'm seeing some old UFS problems that you fixed
>> once already(?).

> Is it possible that your build is not clean ? you can try to run make
> distclean and then configure and make, see if there is any difference.

Yes, I do that every time.  I'm betting that your source tree is not
the same as mine -- i.e. you have some patches I don't have.  Could
you perhaps put up a tarball of your working source tree so I can
compare it to mine?

> i'm also putting my compiled version at:
>
> http://grub4dos.sourceforge.net/grub2/g2ldr

Yes, this works perfectly except that I still can't read my openbsd
filesystem correctly.  I can list / but none of the subdirectories,
and I can't even read a small text file from /.  (I guess that also
means I can't properly read the directories in /).  Everything I try
gives me 'out of partition' or similar.

Progress! :o)





