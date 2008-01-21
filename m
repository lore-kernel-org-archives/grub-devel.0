Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH3nA-0006Jr-HL
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 16:02:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH3n8-0006IA-SD
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:02:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH3n6-0006H8-VI
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:02:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH3n6-0006H2-Q1
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:02:48 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JH3n6-0004Dh-6X
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:02:48 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JH3n5-0001Ba-0a
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:02:47 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JH3lY-0003z2-Gb
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:01:12 +0100
Date: Mon, 21 Jan 2008 22:01:12 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080121210112.GB15119@thorin>
References: <20080120142238.GA11485@thorin> <878x2j832u.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <878x2j832u.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] safety check in claim_heap()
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
X-List-Received-Date: Mon, 21 Jan 2008 21:02:51 -0000

On Mon, Jan 21, 2008 at 07:07:37PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> Hi,
> 
> > What do you think of adding this kind of checks?  I know it's not a
> > perfect safegard, but it can save your day in some situations (it helped
> > me during i386/ieee1275 port, when link address was 0x100000).
> 
> If this fixes the i386-ieee1275 port, this is fine to me.

It isn't currently needed by either of the i386-ieee1275 targets (qemu and
xo).

However, it was during an earlier stage of the port in which link address
was 0x100000 rather than 0x10000.

My question is whether it makes sense as a general safety check.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


