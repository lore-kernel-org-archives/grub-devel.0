Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItdaI-0005nV-Ne
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 01:24:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItdaG-0005jz-63
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:24:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItdaD-0005fa-P1
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:24:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItdaD-0005fG-Jj
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:24:41 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1ItdaD-0000Ob-2z
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:24:41 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1ItdaB-0005Fa-LR
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:24:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1ItdZw-0005fx-Cl
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:24:24 +0100
Date: Sun, 18 Nov 2007 07:24:24 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118062424.GC20719@thorin>
References: <473A0C32.5000001@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <473A0C32.5000001@t-online.de>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] mkdevicemap for Cygwin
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
X-List-Received-Date: Sun, 18 Nov 2007 06:24:44 -0000

On Tue, Nov 13, 2007 at 09:42:26PM +0100, Christian Franke wrote:
> +#elif defined(__CYGWIN__)
> +  /* Cygwin */
> +  sprintf (name, "/dev/fd%d", unit);

Cygwin has /dev now?  :-)

> +#ifndef __CYGWIN__
>  static void
>  get_ide_disk_name (char *name, int unit)
>  {
> @@ -213,6 +217,7 @@ get_ide_disk_name (char *name, int unit)
>    *name = 0;
>  #endif
>  }
> +#endif /* __CYGWIN__ */

> [...]

> +#ifndef __CYGWIN__    
>    /* IDE disks.  */
>    for (i = 0; i < 8; i++)
>      {
> @@ -431,6 +440,7 @@ make_device_map (const char *device_map,
>  	  num_hd++;
>  	}
>      }
> +#endif /* __CYGWIN__ */

Is the generic case (`*name = 0', then print that) good enough?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


