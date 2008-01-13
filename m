Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE9IG-0004y3-MH
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE9IF-0004vI-86
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE9ID-0004rY-KI
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE9ID-0004rL-El
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:53 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JE9ID-0003i8-4c
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:53 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JE9I7-0006n0-1c
	for grub-devel@gnu.org; Sun, 13 Jan 2008 21:18:47 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JE9Gc-00068K-1C
	for grub-devel@gnu.org; Sun, 13 Jan 2008 21:17:14 +0100
Date: Sun, 13 Jan 2008 21:17:14 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080113201714.GB23454@thorin>
References: <20080113200606.GA23059@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080113200606.GA23059@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] restrict parsing of `available'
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
X-List-Received-Date: Sun, 13 Jan 2008 20:18:55 -0000

On Sun, Jan 13, 2008 at 09:06:06PM +0100, Robert Millan wrote:
> +  grub_size_t available_size;

Actually, this would be grub_ssize_t.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


