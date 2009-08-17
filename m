Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md2Me-0004LB-50
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 09:35:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md2Mc-0004Ke-MB
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:35:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md2MY-0004HI-1i
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:35:06 -0400
Received: from [199.232.76.173] (port=59858 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md2MX-0004HC-QY
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:35:01 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:51557 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Md2MX-0000h1-AD
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:35:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2MV-0005VQ-Lk
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:34:59 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2MU-0000AF-Vo
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:34:58 +0200
Date: Mon, 17 Aug 2009 15:34:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090817133458.GG32551@thorin>
References: <d7ead6de0908141048q5a0c2e87xd559cde27eb1f3c4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908141048q5a0c2e87xd559cde27eb1f3c4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFT, PATCH] Fix file->offset handling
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
X-List-Received-Date: Mon, 17 Aug 2009 13:35:06 -0000

On Fri, Aug 14, 2009 at 07:48:40PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> diff --git a/kern/file.c b/kern/file.c
> index 9b56b88..85092b8 100644
> --- a/kern/file.c
> +++ b/kern/file.c
> @@ -112,6 +112,12 @@ grub_file_read (grub_file_t file, void *buf, grub_size_t len)
>  {
>    grub_ssize_t res;
>  
> +  if (file->offset > file->size)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_RANGE, "Bad offset");
> +      return -1;
> +    }

This could be a bit more descriptive (e.g. "Offset exceeds file size"), maybe
even indicate the sizes and/or filename.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


