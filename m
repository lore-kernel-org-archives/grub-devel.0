Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md2UX-0007HW-4U
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 09:43:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md2UT-0007GT-2W
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:43:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md2UN-0007FQ-Vq
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:43:11 -0400
Received: from [199.232.76.173] (port=43196 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md2UL-0007F9-1T
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:43:06 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60094 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Md2UK-000243-EX
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:43:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2UI-0005cW-Ll
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:43:02 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2UI-0000Jt-2R
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:43:02 +0200
Date: Mon, 17 Aug 2009 15:43:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090817134302.GI32551@thorin>
References: <d7ead6de0908150747k30600a00kc07aaf3a475d546e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908150747k30600a00kc07aaf3a475d546e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] save around 100 bytes on core.img by inlining small
	misc.c functions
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
X-List-Received-Date: Mon, 17 Aug 2009 13:43:14 -0000

On Sat, Aug 15, 2009 at 04:47:32PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> +static inline char *
> +grub_strncat (char *dest, const char *src, int c)
> +{
> +  char *p = dest;
> +
> +  while (*p)
> +    p++;
> +
> +  while ((*p = *src) != '\0' && c--)
> +    {
> +      p++;
> +      src++;
> +    }
> +
> +  *p = '\0';
> +
> +  return dest;
> +}

Some of them (like this one) are surprisingly big.  Did you test them
separately?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


