Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZPsj-0002WI-IK
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 08:48:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZPsh-0002VI-HX
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:48:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZPsf-0002TD-Li
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:48:43 -0400
Received: from [199.232.76.173] (port=41317 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZPsf-0002T1-Dh
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:48:41 -0400
Received: from aybabtu.com ([69.60.117.155]:58554)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZPse-0002u4-PO
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:48:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KZPim-000719-V1
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:38:29 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KZPrF-0001kT-QQ
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:47:13 +0200
Date: Sat, 30 Aug 2008 14:47:13 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080830124713.GL16775@thorin>
References: <ca0f59980808291207t2e6b5d0ax4fe71a04f5fdb6bc@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808291207t2e6b5d0ax4fe71a04f5fdb6bc@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Case insensitive filename for NTFS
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
X-List-Received-Date: Sat, 30 Aug 2008 12:48:43 -0000

On Sat, Aug 30, 2008 at 03:07:21AM +0800, Bean wrote:
> Hi,
> 
> This patch allow case insensitive filename in Win32 and DOS namespace.
> Names in POSIX namespace would still be case sensitive. It also remove
> names in the DOS namespace, as they will reappear in Win32 namespace.

Nice work :-)

> --- a/fs/fshelp.c
> +++ b/fs/fshelp.c
> @@ -80,7 +80,13 @@ grub_fshelp_find_file (const char *path, grub_fshelp_node_t rootnode,
>  				    enum grub_fshelp_filetype filetype,
>  				    grub_fshelp_node_t node)
>  	{
> -	  if (type == GRUB_FSHELP_UNKNOWN || grub_strcmp (name, filename))
> +          int case_insensitive = (filetype & GRUB_FSHELP_CASE_INSENSITIVE);
> +
> +          filetype &= ~GRUB_FSHELP_CASE_INSENSITIVE;
> +	  if (filetype == GRUB_FSHELP_UNKNOWN ||
> +              (grub_strcmp (name, filename) &&
> +               (! case_insensitive ||
> +                grub_strncasecmp (name, filename, LONG_MAX))))

Since `case_insensitive' is only used once, maybe we could skip this
variable?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


