Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUpbW-0001kh-CK
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 17:16:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUpbU-0001kc-R8
	for grub-devel@gnu.org; Sun, 17 Aug 2008 17:16:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUpbS-0001kQ-Gr
	for grub-devel@gnu.org; Sun, 17 Aug 2008 17:15:59 -0400
Received: from [199.232.76.173] (port=52170 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUpbS-0001kN-AI
	for grub-devel@gnu.org; Sun, 17 Aug 2008 17:15:58 -0400
Received: from aybabtu.com ([69.60.117.155]:45792)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUpbS-0008Ul-4B
	for grub-devel@gnu.org; Sun, 17 Aug 2008 17:15:58 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUpSr-0008Ga-Td
	for grub-devel@gnu.org; Sun, 17 Aug 2008 23:07:08 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUpa1-0001yW-NL
	for grub-devel@gnu.org; Sun, 17 Aug 2008 23:14:29 +0200
Date: Sun, 17 Aug 2008 23:14:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080817211429.GA7481@thorin>
References: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: precision formatting in grub_printf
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
X-List-Received-Date: Sun, 17 Aug 2008 21:16:01 -0000

On Sun, Aug 17, 2008 at 11:28:38PM +0530, Deepak Vankadaru wrote:
> Hi
> 
> I have implemented precision formatting support in grub_printf. Following is
> the diff (of kern/misc.c)

Thanks!

Could you please send this in unified diff format?  ('diff -u', or
just 'svn diff')

Also, are there any places in the code where this could be used, or where
you intend to use it?  We are careful when adding new code in the kernel,
because of size constraints.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


