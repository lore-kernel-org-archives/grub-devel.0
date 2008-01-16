Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JF5jE-000701-W2
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2008 05:42:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JF5jA-0006wb-T9
	for grub-devel@gnu.org; Wed, 16 Jan 2008 05:42:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JF5j8-0006tr-Bd
	for grub-devel@gnu.org; Wed, 16 Jan 2008 05:42:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JF5j7-0006t5-HW
	for grub-devel@gnu.org; Wed, 16 Jan 2008 05:42:33 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JF5j7-00066S-31
	for grub-devel@gnu.org; Wed, 16 Jan 2008 05:42:33 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JF5j3-0006nP-0i
	for grub-devel@gnu.org; Wed, 16 Jan 2008 11:42:32 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JF5hH-0002sZ-Sl
	for grub-devel@gnu.org; Wed, 16 Jan 2008 11:40:39 +0100
Date: Wed, 16 Jan 2008 11:40:39 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080116104039.GA10888@thorin>
References: <20080116031949.qvrrwl9868o4cwsc@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080116031949.qvrrwl9868o4cwsc@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Running GRUB under qemu on PowerPC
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
X-List-Received-Date: Wed, 16 Jan 2008 10:42:37 -0000

On Wed, Jan 16, 2008 at 03:19:49AM -0500, Pavel Roskin wrote:
> 
> The unresolved problem is that the "/memory/available" property is not  
> available.  I get the "grub rescue" prompt, but all commands fail with  
> "out of memory".

Does this mean all memory is ours to deal with as pleased?  :-)

I suggest you try poking it by trying to read all existing memory in your
address space.

> +  if (! grub_ieee1275_finddevice ("/rom/boot-rom", &bootrom)) {
> +    rc = grub_ieee1275_get_property (bootrom, "model",
> +				     tmp, sizeof (tmp), 0);
> +#define OHW "PPC Open Hack'Ware"
> +    if (rc >= 0 && !grub_strncmp (tmp, OHW, sizeof (OHW) - 1)) {
> +      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_BROKEN_OUTPUT);
> +      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_BROKEN_COLORS);
> +    }
> +  }
>  }

Please add a newline (and double-space indent) before '{'.

> -  /* Set the right fg and bg colors.  */
> -  grub_ofconsole_setcolorstate (GRUB_TERM_COLOR_NORMAL);
> +  if (! grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN_COLORS)) {

Same here.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


