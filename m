Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtGv3-0000ux-CK
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 03:49:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtGv2-0000uo-70
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:49:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtGuw-0000uR-ST
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:49:27 -0400
Received: from [199.232.76.173] (port=41496 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtGuw-0000uO-J5
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:49:22 -0400
Received: from wf-out-1314.google.com ([209.85.200.174]:35448)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtGuw-0006zV-8C
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:49:22 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1887556wfg.24
	for <grub-devel@gnu.org>; Mon, 13 Apr 2009 00:49:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=do0qKH7DkCZyOoay6andSH2co8RkrcvS4TPfG3iwTns=;
	b=PT5YyYVmr61Zi4SbDoiG//cVh+W3kB3YoGMEZXkNcwlpYpe0/z0lQmPt4XVVyuDTfY
	YHZYcvimYXxy1UDAJ3rFR1FoAz3YZyrZ9XQQPX0ixFdrJqXffN7qZMZj756BRBlkf6tG
	f6Uqf/cbb3RELhr5CT9+8IWRBg3DSkZQfzdeY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=G5HPPXZ36W0qRATfgpvlJy4CK4MKU2cBg5lLmrgfa5jKqnG5eVNeeQFsjbg7s1+rC5
	EuHRtfK8r9abGYrLGhlTl/s2HVbaNuiBNNu2Uo0CyH3O8knhTlLsyhfcWgVo4I0cuXC4
	OSyROzan4nEUQ3QYYEXM8filF26vxjAopY7Bc=
MIME-Version: 1.0
Received: by 10.142.230.11 with SMTP id c11mr2519931wfh.219.1239608960859; 
	Mon, 13 Apr 2009 00:49:20 -0700 (PDT)
In-Reply-To: <1239608625.3747.3.camel@fz.local>
References: <20090412.235354.211857775.davem@davemloft.net>
	<7abf96460904130040i4842c6earb0f1cc6929166ffa@mail.gmail.com>
	<1239608625.3747.3.camel@fz.local>
Date: Mon, 13 Apr 2009 17:49:20 +1000
Message-ID: <7abf96460904130049ja4f7b04r63827d5d509dcfd9@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH]: grub: Add Sun partition support to grub-probe and 
	grub-fstest.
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
X-List-Received-Date: Mon, 13 Apr 2009 07:49:28 -0000

Ah, I see.

Oh, thanks for clearing that up also, David.

Well, I'll make another topic soon, once I've gotten FreeBSDs 64-bit
kernel to boot directly from GRUB2, requesting support for ZFS.

Thanks,

Panarchy

On Mon, Apr 13, 2009 at 5:43 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Montag, den 13.04.2009, 17:40 +1000 schrieb Chip Panarchy:
>> Hello
>>
>> When you mention 'Sun Partition' what file-system are you specifying?
>>
>> ZFS?
>> UFS?
>>
>
> He surely meant Sun partition table format and not a filesystem. Grub2
> doestn't support ZFS
> Sun seems to have it's own partition table format just like pc (or
> msdos) /gpt/apple/amiga/acorn which grub2 supports.
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


