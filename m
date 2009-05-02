Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0GCu-0001ub-4B
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 10:28:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0GCs-0001tl-Io
	for grub-devel@gnu.org; Sat, 02 May 2009 10:28:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0GCn-0001oh-Q9
	for grub-devel@gnu.org; Sat, 02 May 2009 10:28:45 -0400
Received: from [199.232.76.173] (port=60231 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0GCn-0001oc-KE
	for grub-devel@gnu.org; Sat, 02 May 2009 10:28:41 -0400
Received: from aybabtu.com ([69.60.117.155]:44336)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M0GCn-0000tu-Bv
	for grub-devel@gnu.org; Sat, 02 May 2009 10:28:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M0FzW-0001wC-Jy
	for grub-devel@gnu.org; Sat, 02 May 2009 16:14:59 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M0GCk-0007cE-LH
	for grub-devel@gnu.org; Sat, 02 May 2009 16:28:38 +0200
Date: Sat, 2 May 2009 16:28:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090502142838.GG28362@thorin>
References: <20090429.182853.74953994.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090429.182853.74953994.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH]: Missing newline at end of file.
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
X-List-Received-Date: Sat, 02 May 2009 14:28:46 -0000

On Wed, Apr 29, 2009 at 06:28:53PM -0700, David Miller wrote:
> diff --git a/normal/command.c b/normal/command.c
> index 863d45f..3296515 100644
> --- a/normal/command.c
> +++ b/normal/command.c
> @@ -67,4 +67,4 @@ grub_command_execute (char *cmdline, int interactive)
>      grub_set_more (0);
>  
>    return ret;
> -}
> \ No newline at end of file
> +}

Hi David,

For such trivial/obvious changes just check in right away, no need to
trouble yourself sending patches etc ;-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


