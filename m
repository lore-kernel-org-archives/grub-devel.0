Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtOmv-0000TP-PG
	for mharc-grub-devel@gnu.org; Tue, 06 May 2008 11:09:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtOmt-0000RI-Pg
	for grub-devel@gnu.org; Tue, 06 May 2008 11:09:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtOms-0000Q7-2e
	for grub-devel@gnu.org; Tue, 06 May 2008 11:09:03 -0400
Received: from [199.232.76.173] (port=36579 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtOmr-0000Py-UB
	for grub-devel@gnu.org; Tue, 06 May 2008 11:09:01 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JtOmr-0003RR-EE
	for grub-devel@gnu.org; Tue, 06 May 2008 11:09:01 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JtOmn-0002y7-Cl
	for grub-devel@gnu.org; Tue, 06 May 2008 17:09:00 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JtOm0-0006ZC-IH
	for grub-devel@gnu.org; Tue, 06 May 2008 17:08:08 +0200
Date: Tue, 6 May 2008 17:08:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080506150808.GE23773@thorin>
References: <fvk979$l9f$1@ger.gmane.org>
	<1209904920.2773.4.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1209904920.2773.4.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Question about menu.lst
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
X-List-Received-Date: Tue, 06 May 2008 15:09:04 -0000

On Sun, May 04, 2008 at 02:42:00PM +0200, Lubomir Rintel wrote:
> Actually, you might want to use UUID or LABEL of the file system instead
> of device file name.
> 
> You can get or set UUID or label with tune2fs like this:
> 
> # tune2fs -l /dev/sda1		(get information)
> # tune2fs -L root-fs /dev/sda1	(set label)

Would be cool if we had some way to probe for this in GRUB's "search" command.

This would make a lot of the current device.map headache disappear.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


