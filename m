Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUp64-0005wn-8p
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 16:43:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUp62-0005wL-Oj
	for grub-devel@gnu.org; Sun, 17 Aug 2008 16:43:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUp61-0005w0-Uc
	for grub-devel@gnu.org; Sun, 17 Aug 2008 16:43:30 -0400
Received: from [199.232.76.173] (port=55426 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUp61-0005vs-M7
	for grub-devel@gnu.org; Sun, 17 Aug 2008 16:43:29 -0400
Received: from aybabtu.com ([69.60.117.155]:59875)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUp61-0007l2-3Z
	for grub-devel@gnu.org; Sun, 17 Aug 2008 16:43:29 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUoxR-0008Fb-UF
	for grub-devel@gnu.org; Sun, 17 Aug 2008 22:34:39 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUp4b-0000Vr-8B
	for grub-devel@gnu.org; Sun, 17 Aug 2008 22:42:01 +0200
Date: Sun, 17 Aug 2008 22:42:01 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080817204201.GA1940@thorin>
References: <20080817203538.GA27181@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080817203538.GA27181@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] cleanup in EFI Linux loader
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
X-List-Received-Date: Sun, 17 Aug 2008 20:43:31 -0000

On Sun, Aug 17, 2008 at 10:35:38PM +0200, Robert Millan wrote:
> -  grub_printf ("   [Linux-EFI, setup=0x%x, size=0x%x]\n",
> +  grub_printf ("   [Linux, setup=0x%x, size=0x%x]\n",

I looked at the other Linux loaders, and to be consistent this would have to
be "Linux-bzImage" instead.  I propose using that then.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


