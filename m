Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfnX-0002MW-Ib
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:40:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfnV-0002JF-8s
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:40:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfnQ-0002B2-Ab
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:40:08 -0400
Received: from [199.232.76.173] (port=36079 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfnQ-0002Ac-29
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:40:04 -0400
Received: from aybabtu.com ([69.60.117.155]:49040)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MTfnP-0002rH-MY
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:40:03 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTehd-00079n-9Z
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:30:01 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTfnM-0002Lt-Tt
	for grub-devel@gnu.org; Wed, 22 Jul 2009 19:40:00 +0200
Date: Wed, 22 Jul 2009 19:40:00 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090722174000.GJ8706@thorin>
References: <d7ead6de0907210603k86cf85er4daefb95915e9f22@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907210603k86cf85er4daefb95915e9f22@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] UUID support for UFS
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
X-List-Received-Date: Wed, 22 Jul 2009 17:40:10 -0000

On Tue, Jul 21, 2009 at 03:03:34PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> +  grub_uint32_t uuidhi;
> +  grub_uint32_t uuidlow;
> [...]
> +      grub_sprintf (*uuid, "%08lx%08lx",
> +		    (unsigned long) grub_le_to_cpu32 (data->sblock.uuidhi),
> +		    (unsigned long) grub_le_to_cpu32 (data->sblock.uuidlow));

Is this really being interpreted as mixed endian by other programs?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


