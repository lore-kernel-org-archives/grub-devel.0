Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJqlk-000074-PZ
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 08:44:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJqlj-000069-3C
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:44:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJqlh-00004z-45
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:44:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJqlg-0008WN-QJ
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:44:52 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJqlg-00076t-N0
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:44:52 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJqla-0001TI-8t
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:44:46 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJqk7-0000TI-LW
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:43:15 +0100
Date: Tue, 29 Jan 2008 14:43:15 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129134315.GD27435@thorin>
References: <511f47f50801290358o5e94d94cpd548ecf737447ef9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <511f47f50801290358o5e94d94cpd548ecf737447ef9@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Menu.lst doesn't get updated with grub 1.95+20071101-1 release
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
X-List-Received-Date: Tue, 29 Jan 2008 13:44:55 -0000

On Tue, Jan 29, 2008 at 05:28:45PM +0530, shirish wrote:
> Hi all,
> This might be no longer the matter at head but since I've the issue
> hence posting the same. Might be a repost in which I'm sorry.
> 
>  I'm running grub 1.95+20071101-1 release on Hardy.
> 
> This is the pastebin of menu.lst http://pastebin.ca/877007
> 
> while this is the pastebin of grub.cfg http://pastebin.ca/877010
> 
> when I do sudo update-grub I get this :-
> 
> shirish@Mugglewille:~$ sudo update-grub
> [sudo] password for shirish:
> Updating /boot/grub/grub.cfg ...
> Found linux image: /boot/vmlinuz-2.6.24-5-generic
> Found initrd image: /boot/initrd.img-2.6.24-5-generic
> Found linux image: /boot/vmlinuz-2.6.24-4-generic
> Found initrd image: /boot/initrd.img-2.6.24-4-generic
> Found linux image: /boot/vmlinuz-2.6.24-2-generic
> Found initrd image: /boot/initrd.img-2.6.24-2-generic
> Found memtest86+ image: /boot/memtest86+.bin
> done
> 
> Now this doesn't effect menu.lst & unfortunately grub2 doesn't work
> (the menu doesn't work something to do with unifont.pff). So each time
> I've to manually add entries to /boot/grub/menu.lst to tell where the
> new kernels are.
> 
> Any ideas, suggestions other than installing grub 0.97 ?

GRUB 2 uses grub.cfg, not menu.lst.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


