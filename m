Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMW1V-0000Ag-Fz
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 17:12:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMW1T-00009e-TR
	for grub-devel@gnu.org; Tue, 05 Feb 2008 17:12:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMW1S-00008e-6v
	for grub-devel@gnu.org; Tue, 05 Feb 2008 17:12:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMW1S-00008b-1h
	for grub-devel@gnu.org; Tue, 05 Feb 2008 17:12:10 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JMW1R-0000Qt-P6
	for grub-devel@gnu.org; Tue, 05 Feb 2008 17:12:09 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JMW1P-0000gd-7u
	for grub-devel@gnu.org; Tue, 05 Feb 2008 23:12:08 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JMVzj-00080L-6y
	for grub-devel@gnu.org; Tue, 05 Feb 2008 23:10:23 +0100
Date: Tue, 5 Feb 2008 23:10:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080205221023.GA30724@thorin>
References: <20071103230631.GA2875@boeglin.org> <87hcjuhzo8.fsf@xs4all.nl>
	<20071118181403.GA11941@boeglin.org>
	<20080123114331.GA27060@thorin>
	<20080205213929.GB21086@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080205213929.GB21086@boeglin.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 efi patches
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
X-List-Received-Date: Tue, 05 Feb 2008 22:12:12 -0000

On Tue, Feb 05, 2008 at 10:39:29PM +0100, Alexandre Boeglin wrote:
> Le mer 23 jan 2008 à 12:43:31 +0100, Robert Millan a écrit :
> > commands/ieee1275/halt.c looks like the same thing to me.  Perhaps it'd make
> > more sense to move that to commands/halt.c and use it as the "generic" version
> > of halt command?
> 
> Ok, is there any objection ?

Please post a patch first;  it'd be preferred if someone (maybe me!) tests it
on ieee1275 to make sure it didn't break anything.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


