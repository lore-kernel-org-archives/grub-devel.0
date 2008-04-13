Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jl7Bu-0002Zr-7I
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 14:44:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jl7Bs-0002Ys-5P
	for grub-devel@gnu.org; Sun, 13 Apr 2008 14:44:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jl7Bn-0002X3-Gr
	for grub-devel@gnu.org; Sun, 13 Apr 2008 14:44:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jl7Bn-0002Wx-Bz
	for grub-devel@gnu.org; Sun, 13 Apr 2008 14:44:31 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jl7Bm-0001xl-VK
	for grub-devel@gnu.org; Sun, 13 Apr 2008 14:44:31 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jl7Bj-000790-EE
	for grub-devel@gnu.org; Sun, 13 Apr 2008 20:44:28 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jl7BO-0002Wx-Jj
	for grub-devel@gnu.org; Sun, 13 Apr 2008 20:44:06 +0200
Date: Sun, 13 Apr 2008 20:44:06 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080413184406.GB9480@thorin>
References: <D9ABFF67D4DD4866BF5E002A7BDEA530@JerryPC>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <D9ABFF67D4DD4866BF5E002A7BDEA530@JerryPC>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB2 and Multiboot?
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
X-List-Received-Date: Sun, 13 Apr 2008 18:44:36 -0000

On Fri, Apr 11, 2008 at 01:55:57PM -0600, Julian Salazar wrote:
> 
> Also, I'm really interested in the GRUB2 project, and I've noticed a
> staggering lack of documentation for it. I'd be perfectly willing to help
> write a manual of some kind for GRUB2, so how could I go about doing that?

Sorry that I can't answer about your multiboot question, hopefuly someone else
can.

About the manual, we have the skeleton of it in CVS, but it's not being
installed by the makefiles because it needs a lot of cleanup.  There was
someone else who planned to work on it, IIRC, but if you can help too that's
welcome of course.

The most significant issue right now is removing or updating all parts that
are specific to GRUB Legacy.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


