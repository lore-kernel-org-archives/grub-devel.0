Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OPDHZ-0006TO-PR
	for mharc-grub-devel@gnu.org; Thu, 17 Jun 2010 07:29:17 -0400
Received: from [140.186.70.92] (port=45144 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OPDHV-0006Qj-0x
	for grub-devel@gnu.org; Thu, 17 Jun 2010 07:29:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OPDHT-0005bi-R3
	for grub-devel@gnu.org; Thu, 17 Jun 2010 07:29:12 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:45592)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OPDHT-0005bH-HU
	for grub-devel@gnu.org; Thu, 17 Jun 2010 07:29:11 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OPDHS-0004cp-78
	for grub-devel@gnu.org; Thu, 17 Jun 2010 11:29:10 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OPDHR-0006lk-00; Thu, 17 Jun 2010 12:29:09 +0100
Date: Thu, 17 Jun 2010 12:29:09 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100617112908.GG21862@riva.ucam.org>
References: <4C15044D.9050608@gmail.com> <20100614113702.GN21862@riva.ucam.org>
	<AANLkTinXsnLZJrIZfaFPtt5JmKPwWPoi6cIw5s8do8T3@mail.gmail.com>
	<20100614132536.GO21862@riva.ucam.org>
	<20100614150251.GA19053@riva.ucam.org> <4C1651BF.9010306@gmail.com>
	<20100614164310.GQ21862@riva.ucam.org> <4C166306.2030405@gmail.com>
	<20100615112111.GW21862@riva.ucam.org> <4C19708F.8000006@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C19708F.8000006@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Which partitioning schemes should be supported by GRUB?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 17 Jun 2010 11:29:14 -0000

On Thu, Jun 17, 2010 at 02:47:11AM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 06/15/2010 01:21 PM, Colin Watson wrote:
> > On Mon, Jun 14, 2010 at 07:12:38PM +0200, Grégoire Sutre wrote:
> >> On 06/14/2010 18:43, Colin Watson wrote:
> >>> Do you have any suggestions on how to deal with that?  I'm not familiar
> >>> with multiboot and need guidance.
> >>
> >> A possible solution would be to use the multiboot-command line.  AFAIK,
> >> the boot_device field of the multiboot information structure is supposed
> >> to pass this kind of partition information, but you cannot specify the
> >> partmaps in this field, hence its interpretation is ambiguous.
> >
> > That would potentially allow a user to override things, but doesn't help
> > with users who don't change their configuration.  Unless the user
> > explicitly configures things, boot_device is all we've got.
> 
> Apparently multiboot part has revealed to be a bit more tricky due to
> heterogenity. Go ahead with non-multiboot part, I'll review multiboot
> part separately (need to think about it a bit)

OK, thanks.  I've committed the non-multiboot part as per
http://lists.gnu.org/archive/html/grub-devel/2010-06/msg00093.html.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

