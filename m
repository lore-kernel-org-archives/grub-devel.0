Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2kj2-0003q8-V6
	for mharc-grub-devel@gnu.org; Sun, 01 Jun 2008 06:23:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2kj1-0003oX-AU
	for grub-devel@gnu.org; Sun, 01 Jun 2008 06:23:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2kiz-0003nu-84
	for grub-devel@gnu.org; Sun, 01 Jun 2008 06:23:42 -0400
Received: from [199.232.76.173] (port=44969 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2kiz-0003np-1l
	for grub-devel@gnu.org; Sun, 01 Jun 2008 06:23:41 -0400
Received: from aybabtu.com ([69.60.117.155]:56879)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K2kiy-00047g-L9
	for grub-devel@gnu.org; Sun, 01 Jun 2008 06:23:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K2kiL-0002ad-SN
	for grub-devel@gnu.org; Sun, 01 Jun 2008 12:23:02 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K2kin-0000S8-0o
	for grub-devel@gnu.org; Sun, 01 Jun 2008 12:23:29 +0200
Date: Sun, 1 Jun 2008 12:23:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080601102329.GB1581@thorin>
References: <4840123A.5020003@isaac.cedarswampstudios.org>
	<20080530151837.GA7529@thorin>
	<48402600.8090805@isaac.cedarswampstudios.org>
	<ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>
	<48402B87.6060201@isaac.cedarswampstudios.org>
	<20080530192626.GA29768@thorin>
	<48406B3F.1070704@isaac.cedarswampstudios.org>
	<20080531093501.GA6619@thorin> <20080531094150.GC6619@thorin>
	<1212254022.2766.21.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1212254022.2766.21.camel@rd>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: rename partmap/pc.c? (Re: macbook EFI experiences)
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
X-List-Received-Date: Sun, 01 Jun 2008 10:23:43 -0000

On Sat, May 31, 2008 at 01:13:42PM -0400, Pavel Roskin wrote:
> On Sat, 2008-05-31 at 11:41 +0200, Robert Millan wrote:
> 
> > What would you all think about renaming to partmap/msdos.c ?
> 
> I don't like long names, as you might have noticed, but I think both
> "pc" and "msdos" fail to convey the purpose of the module.  If we are
> going to rename things, I would consider prefixing all partition table
> support modules in some way, e.g. pt_msdos, pt_apple, pt_gpt etc.

How about "part_" prefix?  It makes its meaning a bit clearer.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


