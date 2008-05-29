Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1eva-0004gU-E3
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 06:00:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1evY-0004fH-Qp
	for grub-devel@gnu.org; Thu, 29 May 2008 06:00:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1evW-0004cs-Dz
	for grub-devel@gnu.org; Thu, 29 May 2008 06:00:07 -0400
Received: from [199.232.76.173] (port=47313 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1evW-0004cj-A3
	for grub-devel@gnu.org; Thu, 29 May 2008 06:00:06 -0400
Received: from aybabtu.com ([69.60.117.155]:38957)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K1evV-0005Hv-QW
	for grub-devel@gnu.org; Thu, 29 May 2008 06:00:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K1evA-0000m6-DH
	for grub-devel@gnu.org; Thu, 29 May 2008 11:59:46 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K1ev6-0007PN-TR
	for grub-devel@gnu.org; Thu, 29 May 2008 11:59:40 +0200
Date: Thu, 29 May 2008 11:59:40 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080529095940.GB28156@thorin>
References: <ca0f59980805290109m2faa1efsba905c8a0c13ce3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980805290109m2faa1efsba905c8a0c13ce3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Sugguestion: separate input and output driver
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
X-List-Received-Date: Thu, 29 May 2008 10:00:09 -0000

On Thu, May 29, 2008 at 04:09:54PM +0800, Bean wrote:
> struct grub_input
> {
> }
> 
> +
> 
> struct grub_output
> {
> }

I suggest grub_term_input / grub_term_output, to avoid confusion with disk I/O.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


