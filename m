Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJ7Q1-0000zy-Ju
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 08:19:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJ7Q0-0000zs-4X
	for grub-devel@gnu.org; Sun, 27 Jan 2008 08:19:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJ7Py-0000yt-It
	for grub-devel@gnu.org; Sun, 27 Jan 2008 08:19:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJ7Py-0000yq-FY
	for grub-devel@gnu.org; Sun, 27 Jan 2008 08:19:26 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJ7Py-0002dr-6R
	for grub-devel@gnu.org; Sun, 27 Jan 2008 08:19:26 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJ7Pr-0005QB-WA
	for grub-devel@gnu.org; Sun, 27 Jan 2008 14:19:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJ7OH-0005MP-1X
	for grub-devel@gnu.org; Sun, 27 Jan 2008 14:17:41 +0100
Date: Sun, 27 Jan 2008 14:17:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080127131740.GA20484@thorin>
References: <1199785721.1236.38.camel@peder.flower>
	<1199877716.12433.6.camel@peder.flower>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1199877716.12433.6.camel@peder.flower>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: lvm does not work when included in core.img [FIXED]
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
X-List-Received-Date: Sun, 27 Jan 2008 13:19:28 -0000

On Wed, Jan 09, 2008 at 12:21:56PM +0100, Jan Nieuwenhuizen wrote:
> Jan Nieuwenhuizen writes:
> 
> >     grub-mkimage --output=/boot/grub/core.img lvm ext2 pc gpt biosdisk
> >     grub-setup --root-device='(lvmraid-lvm0)' '(hd0)'
> 
> For the record: lvm should be last, ie
> 
>    grub-mkimage --output=/boot/grub/core.img ext2 pc gpt biosdisk lvm
> 
> works for me [pc gpt] is optional, but quite handy if you have non-lvm
> partitions around.

Hi Jan,

I can't get the layout you described using debian-installer.  Please can you
tell me how to reproduce your problem?  Which layout do I have to setup, etc.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


