Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVtnd-00060s-K8
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVtnZ-0005xh-24
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVtnT-0005ty-1T
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:23 -0400
Received: from [199.232.76.173] (port=40407 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVtnS-0005tX-CW
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:18 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47910 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MVtnQ-0007j5-VW
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:17 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVtn3-0001DX-TD
	for grub-devel@gnu.org; Tue, 28 Jul 2009 21:00:54 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVrEP-00009h-7r
	for grub-devel@gnu.org; Tue, 28 Jul 2009 20:16:57 +0200
Date: Tue, 28 Jul 2009 20:16:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090728181657.GL32726@thorin>
References: <d7ead6de0907280340i14dde52dtc99a91ca2729f6a3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907280340i14dde52dtc99a91ca2729f6a3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Support Apple partition map with sector size different
	from 512 bytes.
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
X-List-Received-Date: Tue, 28 Jul 2009 21:01:25 -0000

On Tue, Jul 28, 2009 at 12:40:32PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> --- a/partmap/apple.c
> +++ b/partmap/apple.c
> @@ -30,6 +30,7 @@ struct grub_apple_header
>    /* The magic number to identify the partition map, it should have
>       the value `0x4552'.  */
>    grub_uint16_t magic;
> +  grub_uint16_t blocksize;
>  };

Did you confirm that the presence of this member is not version-dependant?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


